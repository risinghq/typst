"""Read the glyphs and painted paths of a PDF, in page points with the origin top left."""

# pypdfium2 ships no types for most of its API. This module is the boundary with it.
# pyright: reportUnknownMemberType=false, reportUnknownVariableType=false
# pyright: reportUnknownArgumentType=false

from collections.abc import Callable, Iterator
from ctypes import addressof, byref, c_float, c_int, c_uint
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import pypdfium2 as pdfium
import pypdfium2.raw as raw

CURVE_STEPS = 16
INK_SCALE = 8
INK_ALPHA = 64
# A fill this solid leaves a stroke under it too faint to compete with a label.
HIDING_ALPHA = 153

Point = tuple[float, float]
Segment = tuple[Point, Point]
Flip = Callable[[float, float], Point]


@dataclass(frozen=True)
class Box:
    left: float
    top: float
    right: float
    bottom: float

    @classmethod
    def around(cls, points: list[Point]) -> "Box":
        xs, ys = zip(*points, strict=True)
        return cls(min(xs), min(ys), max(xs), max(ys))

    @property
    def area(self) -> float:
        return max(0.0, self.right - self.left) * max(0.0, self.bottom - self.top)

    def union(self, other: "Box") -> "Box":
        return Box(
            min(self.left, other.left),
            min(self.top, other.top),
            max(self.right, other.right),
            max(self.bottom, other.bottom),
        )

    def intersection(self, other: "Box") -> "Box":
        return Box(
            max(self.left, other.left),
            max(self.top, other.top),
            min(self.right, other.right),
            min(self.bottom, other.bottom),
        )

    def covers(self, other: "Box") -> bool:
        return (
            self.left <= other.left
            and self.top <= other.top
            and self.right >= other.right
            and self.bottom >= other.bottom
        )


@dataclass(frozen=True)
class Glyph:
    text: str
    box: Box
    order: int


@dataclass(frozen=True)
class Shape:
    segments: tuple[Segment, ...]
    box: Box
    stroked: bool
    hiding_fill: bool
    order: int


@dataclass(frozen=True)
class Page:
    width: float
    height: float
    glyphs: tuple[Glyph, ...]
    paths: tuple[Shape, ...]
    # The pixels one text object paints inside a box, valid while the page is being read.
    ink: Callable[[int, Box], frozenset[int]]


def read_pages(pdf: Path) -> Iterator[Page]:
    document = pdfium.PdfDocument(pdf)
    try:
        for page in document:
            yield _read_page(page)
    finally:
        document.close()


def pixel_area(pixels: int) -> float:
    return pixels / INK_SCALE**2


def _read_page(page: pdfium.PdfPage) -> Page:
    left, bottom, right, top = page.get_bbox()

    def flip(x: float, y: float) -> Point:
        return (x - left, top - y)

    runs: dict[int, int] = {}
    paths: list[Shape] = []
    objects = list(page.get_objects(max_depth=32))
    for order, obj in enumerate(objects):
        kind = raw.FPDFPageObj_GetType(obj.raw)
        if kind == raw.FPDF_PAGEOBJ_TEXT:
            runs[_address(obj.raw)] = order
        elif kind == raw.FPDF_PAGEOBJ_PATH:
            path = _read_path(obj, order, flip)
            if path:
                paths.append(path)

    textpage = page.get_textpage()
    glyphs = tuple(_read_glyphs(textpage, runs, flip))
    width, height = right - left, top - bottom

    def ink(order: int, box: Box) -> frozenset[int]:
        for index, obj in enumerate(objects):
            if raw.FPDFPageObj_GetType(obj.raw) != raw.FPDF_PAGEOBJ_FORM:
                raw.FPDFPageObj_SetIsActive(obj.raw, index == order)
        crop = (box.left, height - box.bottom, width - box.right, box.top)
        bitmap = page.render(
            scale=INK_SCALE, crop=crop, fill_color=(255, 255, 255, 0), maybe_alpha=True
        )
        alpha = bytes(bitmap.buffer)[3::4]
        return frozenset(i for i, value in enumerate(alpha) if value > INK_ALPHA)

    return Page(width, height, glyphs, tuple(paths), ink)


def _read_glyphs(textpage: pdfium.PdfTextPage, runs: dict[int, int], flip: Flip) -> Iterator[Glyph]:
    index = 0
    count = textpage.count_chars()
    while index < count:
        code = raw.FPDFText_GetUnicode(textpage.raw, index)
        width = 1
        # pdfium reports a character outside the BMP as its two UTF-16 surrogates.
        if 0xD800 <= code < 0xDC00 and index + 1 < count:
            low = raw.FPDFText_GetUnicode(textpage.raw, index + 1)
            code = 0x10000 + ((code - 0xD800) << 10) + (low - 0xDC00)
            width = 2

        text = chr(code)
        obj = raw.FPDFText_GetTextObject(textpage.raw, index)
        if obj and not text.isspace():
            left, bottom, right, top = textpage.get_charbox(index)
            box = Box.around([flip(left, bottom), flip(right, top)])
            order = runs[_address(obj)]
            if box.area > 0:
                yield Glyph(text, box, order)
        index += width


def _read_path(obj: pdfium.PdfObject, order: int, flip: Flip) -> Shape | None:
    fill_mode, stroke = c_int(), c_int()
    raw.FPDFPath_GetDrawMode(obj.raw, byref(fill_mode), byref(stroke))
    filled = fill_mode.value != raw.FPDF_FILLMODE_NONE
    if not filled and not stroke.value:
        return None

    matrices = [obj.get_matrix()]
    parent = obj.container
    while parent is not None:
        matrices.append(parent.get_matrix())
        parent = parent.container

    def place(x: float, y: float) -> Point:
        for matrix in matrices:
            x, y = matrix.on_point(x, y)
        return flip(x, y)

    segments: list[Segment] = []
    points: list[Point] = []
    start = current = (0.0, 0.0)
    controls: list[Point] = []
    for index in range(raw.FPDFPath_CountSegments(obj.raw)):
        segment = raw.FPDFPath_GetPathSegment(obj.raw, index)
        x, y = c_float(), c_float()
        raw.FPDFPathSegment_GetPoint(segment, byref(x), byref(y))
        point = place(x.value, y.value)
        points.append(point)
        kind = raw.FPDFPathSegment_GetType(segment)
        if kind == raw.FPDF_SEGMENT_MOVETO:
            start = current = point
        elif kind == raw.FPDF_SEGMENT_LINETO:
            segments.append((current, point))
            current = point
        else:
            controls.append(point)
            if len(controls) < 3:
                continue
            segments.extend(_flatten(current, *controls))
            current = controls[-1]
            controls = []
        if raw.FPDFPathSegment_GetClose(segment):
            segments.append((current, start))
            current = start

    if not points:
        return None
    hiding = filled and _fill_alpha(obj) >= HIDING_ALPHA
    return Shape(tuple(segments), Box.around(points), bool(stroke.value), hiding, order)


def _flatten(a: Point, b: Point, c: Point, d: Point) -> Iterator[Segment]:
    previous = a
    for step in range(1, CURVE_STEPS + 1):
        t = step / CURVE_STEPS
        weights = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t**2 * (1 - t), t**3)
        point = (
            sum(w * p[0] for w, p in zip(weights, (a, b, c, d), strict=True)),
            sum(w * p[1] for w, p in zip(weights, (a, b, c, d), strict=True)),
        )
        yield previous, point
        previous = point


def _fill_alpha(obj: pdfium.PdfObject) -> int:
    red, green, blue, alpha = c_uint(), c_uint(), c_uint(), c_uint()
    if not raw.FPDFPageObj_GetFillColor(
        obj.raw, byref(red), byref(green), byref(blue), byref(alpha)
    ):
        return 0
    return alpha.value


def _address(pointer: Any) -> int:
    return addressof(pointer.contents)
