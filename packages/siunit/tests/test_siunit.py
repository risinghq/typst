"""Compiles `siunit` calls and compares their pixels with hand-written Typst math."""

import io
import shutil
import subprocess
from pathlib import Path

import pytest
from PIL import Image, ImageChops

PACKAGE = Path(__file__).parents[1]
PREAMBLE = '#import "lib.typ": *\n#set page(width: auto, height: auto, margin: 2mm)\n'


@pytest.fixture
def package(tmp_path: Path) -> Path:
    shutil.copy(PACKAGE / "lib.typ", tmp_path)
    shutil.copytree(PACKAGE / "src", tmp_path / "src")
    return tmp_path


def compile_typst(package: Path, source: str) -> subprocess.CompletedProcess[bytes]:
    document = package / "document.typ"
    document.write_text(PREAMBLE + source, encoding="utf-8")
    return subprocess.run(
        ["typst", "compile", "--format", "png", "--ppi", "600", str(document), "-"],
        capture_output=True,
    )


def render(package: Path, source: str) -> bytes:
    result = compile_typst(package, source)
    assert result.returncode == 0, result.stderr.decode()
    return result.stdout


def assert_same_page(actual: bytes, expected: bytes):
    pages = [Image.open(io.BytesIO(png)).convert("L") for png in (actual, expected)]
    assert pages[0].size == pages[1].size
    # Equal layouts reached by different float sums round a pixel by one grey level.
    assert max(ImageChops.difference(*pages).tobytes()) <= 1


# Each expected value is the Typst math a reader would write by hand.
EQUIVALENT = [
    ('#num("12345.67890")', "$12 thin 345.678 thin 90$"),
    ('#num("1234.5678")', "$1234.5678$"),
    ('#num("-1.5e3")', "$-1.5 times 10^3$"),
    ('#num("-2.5E-12")', "$-2.5 times 10^(-12)$"),
    ('#num("e5")', "$10^5$"),
    ('#num("1,5")', "$1.5$"),
    ('#num(".5")', "$0.5$"),
    ('#num("5.")', "$5$"),
    ('#num("+3")', "$3$"),
    ('#num("1.234(5)")', "$1.234(5)$"),
    ("#num(`1.234 \\pm 0.005`)", "$1.234(5)$"),
    ('#num("1.234+-0.005", uncertainty-mode: "separate")', "$1.234 med plus.minus med 0.005$"),
    ('#num("9.995", round-mode: "places")', "$10.00$"),
    ('#num("5", round-mode: "places")', "$5.00$"),
    ('#num("0.0012345", round-mode: "figures")', "$0.0012$"),
    ('#num("-0.001", round-mode: "places")', "$0.00$"),
    ('#num("<=10")', '$class("normal", <=) 10$'),
    ('#qty("9.8", "m/s^2")', '$9.8 thin upright("m")\\/upright("s")^2$'),
    (
        "#qty(9.8, `\\meter\\per\\second\\squared`)",
        '$9.8 thin upright("m") thin upright("s")^(-2)$',
    ),
    ('#unit(`\\per\\second`, per-mode: "symbol")', '$1\\/upright("s")$'),
    (
        '#unit("J/(mol K)", per-mode: "fraction")',
        '$upright("J")/(upright("mol") thin upright("K"))$',
    ),
    ("#unit(`\\kilogram\\metre`)", '$upright("kg") thin upright("m")$'),
    ('#unit("kg.m*s^{-2}")', '$upright("kg") thin upright("m") thin upright("s")^(-2)$'),
    ('#qty(90, "°")', "$90 degree$"),
    ('#qty(25, "℃")', '$25 thin upright("°C")$'),
    ('#qty("1.2(1)", "m")', '$1.2(1) thin upright("m")$'),
    (
        '#qty("1.2(1)e3", "m", uncertainty-mode: "separate")',
        '$(1.2 med plus.minus med 0.1) med times med 10^3 thin upright("m")$',
    ),
    ('#SI("3", "m")', '#qty("3", "m")'),
    ('#si("m")', '#unit("m")'),
    ('#qtyrange(1, 5, "m")', '$1 thin upright("m")$ to $5 thin upright("m")$'),
    ('#qtyrange(1, 5, "m", range-units: "single")', '$1$ to $5 thin upright("m")$'),
    ('#qtyrange(1, 5, "m", range-units: "bracket")', '$(1$ to $5) thin upright("m")$'),
    ('#qtylist("1;2", "m")', '$1 thin upright("m")$ and $2 thin upright("m")$'),
    ("#numlist((1, 2, 3))", "$1$, $2$ and $3$"),
    ('#qtyproduct("2 x 3", "m")', '$2 thin upright("m") med times med 3 thin upright("m")$'),
    ('#numproduct("2 × 3")', "$2 med times med 3$"),  # noqa: RUF001
    ('#set text(lang: "es")\n#num("1.5")', '#set text(lang: "es")\n$1 class("normal", \\,) 5$'),
    ('#set text(lang: "es", region: "PE")\n#numrange(1, 2)', '#set text(lang: "es")\n$1$ a $2$'),
    (
        '#set text(lang: "ja")\n#num("1.5", output-decimal-marker: ".")',
        '#set text(lang: "ja")\n$1.5$',
    ),
    ('#show: sisetup.with(units: (jansky: "Jy"))\n#unit(`\\milli\\jansky`)', '$upright("mJy")$'),
    (
        '#sisetup(per-mode: "power")[#unit("m/s")] #unit("m/s")',
        '$upright("m") thin upright("s")^(-1)$ $upright("m")\\/upright("s")$',
    ),
]


@pytest.mark.parametrize(("call", "math"), EQUIVALENT)
def test_renders_like_hand_written_math(package: Path, call: str, math: str):
    assert_same_page(render(package, call), render(package, math))


def test_accepts_every_spelling_of_micro(package: Path):
    expected = render(package, '$upright("µm")$')

    for call in ('#unit("µm")', '#unit("μm")', "#unit(`\\micro\\metre`)"):
        assert_same_page(render(package, call), expected)


@pytest.mark.parametrize(
    ("call", "message"),
    [
        ('#unit("um")', "unknown unit `um`"),
        ('#unit("m/s K")', "after a divisor is ambiguous"),
        ('#unit("/s")', "`/` has nothing to divide"),
        ("#unit(`\\metr`)", "unknown macro \\metr"),
        ("#unit(`\\kilo`)", "it ends without a unit"),
        ('#unit("\\newton")', "write macros as raw text"),
        ('#num("12a")', "cannot read the number `12a`"),
        ('#num("1.234(12.5)")', "cannot read the number"),
        ('#num("1.2+-0.05")', "more decimal places than the value"),
        ('#num("1.2(1)", round-mode: "places")', "cannot round a number that has an uncertainty"),
        ('#num(1, per_mode: "power")', "unknown option `per_mode`"),
        ('#num(1, per-mode: "slash")', "`per-mode` takes"),
        ('#set text(lang: "ja")\n#num("1.5")', "set output-decimal-marker"),
        ('#numlist("1")', "need at least two numbers"),
    ],
)
def test_rejects_input_it_cannot_read(package: Path, call: str, message: str):
    result = compile_typst(package, call)

    assert result.returncode != 0
    assert message in result.stderr.decode()


@pytest.mark.parametrize(
    "call",
    [
        'qty(`123456.123456 \\pm 0.1e10`, "m/s", uncertainty-mode: "separate")',
        'num("<=-123456.5")',
        'qty("1234567", "kg m s^-2")',
    ],
)
def test_keeps_a_quantity_on_one_line(package: Path, call: str):
    source = f"""#context assert.eq(
  measure(block(width: 1pt, {call})).height,
  measure({call}).height,
)"""

    render(package, source)
