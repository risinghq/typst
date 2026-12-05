"""Judge one page. Strokes are tested against glyph boxes, fills and glyphs against glyph ink."""

from collections.abc import Iterable
from dataclasses import dataclass

from figlint.page import Box, Glyph, Page, Segment, pixel_area

# A stroke or neighbour that only grazes a glyph box is not a defect.
INSET_POINTS = 0.4
INSET_SHARE = 0.15
OVERLAP_AREA = 0.25
CLIP_TOLERANCE = 0.5
# The share of a glyph's ink a later fill must paint over to hide it.
HIDDEN_SHARE = 0.25


@dataclass(frozen=True)
class Finding:
    rule: str
    page: int
    text: str
    box: Box


def check_page(page: Page, number: int) -> list[Finding]:
    hits = [
        *(("stroke-through-text", g) for g in _crossed(page)),
        *(("hidden-text", g) for g in _hidden(page)),
        *(("text-overlap", g) for g in _overlapping(page)),
        *(("clipped-text", g) for g in _outside(page)),
    ]
    return _by_label(hits, number)


def _crossed(page: Page) -> Iterable[Glyph]:
    for glyph in page.glyphs:
        ink = _inset(glyph.box)
        # An opaque shape painted after a stroke and under the glyph hides that stroke.
        hidden_below = max(
            (
                s.order
                for s in page.paths
                if s.hiding_fill and s.order < glyph.order and s.box.covers(glyph.box)
            ),
            default=-1,
        )
        if any(
            shape.stroked
            and shape.order > hidden_below
            and any(_passes_through(segment, ink) for segment in shape.segments)
            for shape in page.paths
        ):
            yield glyph


def _hidden(page: Page) -> Iterable[Glyph]:
    for glyph in page.glyphs:
        later = [
            s
            for s in page.paths
            if s.hiding_fill and s.order > glyph.order and s.box.intersection(glyph.box).area > 0
        ]
        if not later:
            continue
        ink = page.ink(glyph.order, glyph.box)
        covered: set[int] = set()
        for shape in later:
            covered |= ink & page.ink(shape.order, glyph.box)
        if ink and len(covered) >= HIDDEN_SHARE * len(ink):
            yield glyph


def _overlapping(page: Page) -> Iterable[Glyph]:
    glyphs = sorted(page.glyphs, key=lambda g: g.box.left)
    for index, first in enumerate(glyphs):
        for second in glyphs[index + 1 :]:
            if second.box.left >= first.box.right:
                break
            if first.order == second.order:
                continue
            common = first.box.intersection(second.box)
            if common.area < OVERLAP_AREA:
                continue
            shared = page.ink(first.order, common) & page.ink(second.order, common)
            if pixel_area(len(shared)) >= OVERLAP_AREA:
                yield first
                yield second


def _outside(page: Page) -> Iterable[Glyph]:
    visible = Box(
        -CLIP_TOLERANCE, -CLIP_TOLERANCE, page.width + CLIP_TOLERANCE, page.height + CLIP_TOLERANCE
    )
    return (g for g in page.glyphs if not visible.covers(g.box))


def _by_label(hits: list[tuple[str, Glyph]], number: int) -> list[Finding]:
    labels: dict[tuple[str, int], dict[Glyph, None]] = {}
    for rule, glyph in hits:
        labels.setdefault((rule, glyph.order), {})[glyph] = None

    findings: list[Finding] = []
    for (rule, _), glyphs in labels.items():
        ordered = sorted(glyphs, key=lambda g: g.box.left)
        box = ordered[0].box
        for glyph in ordered[1:]:
            box = box.union(glyph.box)
        findings.append(Finding(rule, number, "".join(g.text for g in ordered), box))
    return findings


def _inset(box: Box) -> Box:
    dx = min(INSET_POINTS, INSET_SHARE * (box.right - box.left))
    dy = min(INSET_POINTS, INSET_SHARE * (box.bottom - box.top))
    return Box(box.left + dx, box.top + dy, box.right - dx, box.bottom - dy)


def _passes_through(segment: Segment, box: Box) -> bool:
    """Liang-Barsky: does some part of the segment lie inside the box?"""
    (x0, y0), (x1, y1) = segment
    dx, dy = x1 - x0, y1 - y0
    enter, leave = 0.0, 1.0
    for step, room in (
        (-dx, x0 - box.left),
        (dx, box.right - x0),
        (-dy, y0 - box.top),
        (dy, box.bottom - y0),
    ):
        if step == 0:
            if room < 0:
                return False
        elif step < 0:
            enter = max(enter, room / step)
        else:
            leave = min(leave, room / step)
    return enter < leave
