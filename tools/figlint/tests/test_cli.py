import json
import subprocess
from pathlib import Path

import pytest

PAGE = "#set page(width: 6cm, height: 4cm, margin: 0pt)\n"
LINE = "#place(line(start: (1cm, 2cm), end: (5cm, 2cm)))\n"


def figlint(tmp_path: Path, source: str, *flags: str) -> subprocess.CompletedProcess[str]:
    figure = tmp_path / "figure.typ"
    figure.write_text(PAGE + source)
    return subprocess.run(["figlint", str(figure), *flags], capture_output=True, text=True)


def rules(tmp_path: Path, source: str) -> set[tuple[str, str]]:
    result = figlint(tmp_path, source, "--json")
    assert result.returncode in (0, 1), result.stderr
    return {(f["rule"], f["text"]) for f in json.loads(result.stdout)}


def test_reports_a_line_through_a_label(tmp_path: Path):
    result = figlint(tmp_path, LINE + "#place(dx: 2cm, dy: 1.9cm)[mass]\n")

    assert result.returncode == 1
    assert "stroke-through-text 'mass'" in result.stdout


def test_reports_a_curve_through_a_label(tmp_path: Path):
    circle = "#place(dx: 1cm, dy: 1cm, circle(radius: 1cm))\n"
    label = "#place(dx: 1.9cm, dy: 0.9cm)[x]\n"

    assert rules(tmp_path, circle + label) == {("stroke-through-text", "x")}


def test_reports_a_math_symbol_outside_the_basic_plane(tmp_path: Path):
    assert rules(tmp_path, LINE + "#place(dx: 2cm, dy: 1.85cm)[$m$]\n") == {
        ("stroke-through-text", "𝑚")
    }


def test_ignores_a_stroke_hidden_behind_an_opaque_label(tmp_path: Path):
    label = "#place(dx: 2cm, dy: 1.73cm, box(fill: white, inset: 3pt)[mass])\n"

    assert rules(tmp_path, LINE + label) == set()


def test_reports_a_stroke_drawn_over_an_opaque_label(tmp_path: Path):
    label = "#place(dx: 2cm, dy: 1.73cm, box(fill: white, inset: 3pt)[mass])\n"

    assert ("stroke-through-text", "mass") in rules(tmp_path, label + LINE)


@pytest.mark.parametrize("stroke", ["none", "1pt"])
def test_reports_a_filled_shape_drawn_over_a_label(tmp_path: Path, stroke: str):
    label = "#place(dx: 2cm, dy: 1cm)[mass]\n"
    cover = f"#place(dx: 1.8cm, dy: 0.8cm, rect(width: 2cm, height: 1cm, fill: blue, stroke: {stroke}))\n"

    assert rules(tmp_path, label + cover) == {("hidden-text", "mass")}


def test_ignores_a_see_through_shape_drawn_over_a_label(tmp_path: Path):
    label = "#place(dx: 2cm, dy: 1cm)[mass]\n"
    veil = "#place(dx: 1.8cm, dy: 0.8cm, rect(width: 2cm, height: 1cm, fill: blue.transparentize(70%)))\n"

    assert rules(tmp_path, label + veil) == set()


def test_ignores_a_filled_shape_beside_a_label_inside_its_box(tmp_path: Path):
    label = "#place(dx: 2cm, dy: 1cm)[x]\n"
    # A triangle whose bounding box covers the label while its area stays clear of it.
    triangle = (
        "#place(dx: 1cm, dy: 0.5cm, polygon(fill: black, (0cm, 0cm), (0cm, 3cm), (3cm, 3cm)))\n"
    )

    assert rules(tmp_path, label + triangle) == set()


def test_reports_two_labels_on_top_of_each_other(tmp_path: Path):
    labels = "#place(dx: 2cm, dy: 1cm)[force]\n#place(dx: 2.1cm, dy: 1.05cm)[mass]\n"

    assert {rule for rule, _ in rules(tmp_path, labels)} == {"text-overlap"}


def test_reports_a_label_past_the_page_edge(tmp_path: Path):
    assert rules(tmp_path, "#place(dx: 5.7cm, dy: 1cm)[WWW]\n") == {("clipped-text", "WWW")}


@pytest.mark.parametrize(
    "math",
    [
        "$ integral_0^oo e^(-x^2) dif x = sqrt(pi) / 2 $",
        "$ mat(1, 0, 0; 0, 1, 0; 0, 0, 1; 0, 0, 0) vec(arrow(x), hat(y), tilde(z), dot(w)) $",
        "$ lr({ sum_(n=1)^N (a_n + b^n_i) / sqrt(1 + 1 / (1 + x^2)) }) != overline(A B) $",
        "$ f'(x) = lim_(h -> 0) (f(x + h) - f(x)) / h, quad underbrace(1 + 2, 3) $",
    ],
)
def test_accepts_typeset_math(tmp_path: Path, math: str):
    assert rules(tmp_path, f"#set text(size: 9pt)\n{math}\n") == set()


def test_a_figure_that_does_not_compile_fails_with_the_compiler_message(tmp_path: Path):
    result = figlint(tmp_path, "#nope\n")

    assert result.returncode == 2
    assert "unknown variable: nope" in result.stderr


@pytest.mark.parametrize(
    "source",
    [
        "#let mu = (1, 2)\n$mu$\n",
        "#let (x, theta) = (1, 46deg)\n$r_theta$\n",
        "#let label(psi) = $psi$\n#label(2)\n",
        "#for eta in (1, 2) [$eta$]\n",
    ],
)
def test_reports_a_greek_letter_that_a_binding_replaces(tmp_path: Path, source: str):
    assert "shadowed-symbol" in {rule for rule, _ in rules(tmp_path, source)}


def test_accepts_a_greek_name_used_only_as_code(tmp_path: Path):
    source = '#let theta = 40deg\n// $theta$\n#place(dx: 1cm, dy: 1cm, rotate(theta)[$#theta$ $"theta"$])\n'

    assert "shadowed-symbol" not in {rule for rule, _ in rules(tmp_path, source)}


def test_a_missing_pdf_fails(tmp_path: Path):
    result = subprocess.run(
        ["figlint", str(tmp_path / "absent.pdf")], capture_output=True, text=True
    )

    assert result.returncode == 2
    assert "absent.pdf" in result.stderr


def test_ignores_a_stroke_behind_a_mostly_opaque_label(tmp_path: Path):
    label = "#place(dx: 2cm, dy: 1.73cm, box(fill: white.transparentize(30%), inset: 3pt)[mass])\n"

    assert rules(tmp_path, LINE + label) == set()
