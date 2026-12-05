"""exercise resource resolution and diagnostics through the public Typst package."""

import json
import tomllib
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]


def check_fit(directory):
    entry = directory / "fit.typ"
    entry.write_text(r"""#import "/lib.typ": pgfbox
#set page(width: 64pt, height: 64pt, margin: 0pt)
#let drawing = ```svg
<svg xmlns="http://www.w3.org/2000/svg" width="80pt" height="40pt" viewBox="0 0 80 40">
  <path d="M0 0h80v40H0z" fill="red"/>
  <path d="M0 0h20v10H0z M60 30h20v10H60z" fill="blue"/>
</svg>
```
#for fit in ("cover", "contain", "stretch") {
  for render in (pgfbox, image) {
    page(render(bytes(drawing.text), width: 64pt, height: 64pt, fit: fit))
  }
}""")
    run(
        ["typst", "compile", "--root", ROOT, "--ppi", "72", entry, directory / "fit-{p}.png"],
        check=True,
    )
    for page in (1, 3, 5):
        assert (directory / f"fit-{page}.png").read_bytes() == (
            directory / f"fit-{page + 1}.png"
        ).read_bytes()


def check_tex_glyphs(directory):
    """compare labels that only TeX can typeset, one figure per page."""
    bodies = [
        # a font change inside a word, against the same characters boxed one by one.
        r"$-1.5$",
        r"$\hbox{$-$}\hbox{$1$}\hbox{$.$}\hbox{$5$}$",
        r"$x$",
        r"$\mathrm{x}$",
        # pgfplots tick labels reach the seven-point extension font.
        r"$\scriptstyle\sum$",
    ]
    pages = "\n#pagebreak()\n".join(
        '#pgfbox(preamble: "", "\\\\begin{pgfpicture}'
        "\\\\pgfpathrectangle{\\\\pgfpointorigin}{\\\\pgfqpoint{40bp}{20bp}}\\\\pgfusepath{use as bounding box}"
        + ("\\def\\body{" + body + "}").replace("\\", "\\\\")
        + '\\\\pgftext[at={\\\\pgfqpoint{20bp}{10bp}}]{\\\\body}\\\\end{pgfpicture}")'
        for body in bodies
    )
    entry = directory / "glyphs.typ"
    entry.write_text(
        '#import "/lib.typ": pgfbox\n#set page(width: 40pt, height: 20pt, margin: 0pt)\n' + pages
    )
    result = run(
        ["typst", "compile", "--root", ROOT, "--ppi", "288", entry, directory / "glyphs-{p}.png"],
        check=True,
        capture_output=True,
        text=True,
    )
    assert not result.stderr, result.stderr
    implicit, boxed, italic, upright = (
        (directory / f"glyphs-{p}.png").read_bytes() for p in range(1, 5)
    )

    assert implicit == boxed, "characters after a font change are misplaced"
    assert italic != upright, "math italic renders upright"


def check_tex_overflow(directory):
    """ink outside the TeX picture box stays visible and takes no layout space."""
    entry = directory / "overflow.typ"
    entry.write_text(r"""#import "/lib.typ": pgfbox
#set page(width: 80pt, height: 60pt, margin: 0pt)
#let drawing = pgfbox(preamble: "", "\\begin{pgfpicture}"
  + "\\pgfpathrectangle{\\pgfpointorigin}{\\pgfqpoint{40bp}{20bp}}\\pgfusepath{use as bounding box}"
  + "\\pgfpathrectangle{\\pgfqpoint{-8bp}{-8bp}}{\\pgfqpoint{56bp}{36bp}}\\pgfusepath{fill}"
  + "\\end{pgfpicture}")
#let mask = place(dx: 19pt, dy: 19pt, rect(width: 42pt, height: 22pt, fill: white))
#context assert.eq(measure(drawing), (width: 40pt, height: 20pt))
#place(dx: 20pt, dy: 20pt, drawing)
#mask
#pagebreak()
#mask""")
    run(
        ["typst", "compile", "--root", ROOT, "--ppi", "72", entry, directory / "overflow-{p}.png"],
        check=True,
    )
    drawn, blank = ((directory / f"overflow-{p}.png").read_bytes() for p in (1, 2))
    assert drawn != blank, "ink outside the TeX picture box is clipped"


def check_preamble(directory):
    """a macro from the preamble resolves, whether it is a string or a raw block."""
    entry = directory / "preamble.typ"
    entry.write_text(r"""#import "/lib.typ": pgfbox
#let figure = "\\begin{pgfpicture}\\pgftext{\\mark}\\end{pgfpicture}"
#pgfbox(figure, preamble: "\\def\\mark{ok}")
#pgfbox(figure, preamble: ```latex
\def\mark{ok}
```)""")
    run(["typst", "compile", "--root", ROOT, entry, directory / "preamble.pdf"], check=True)


def main():
    with TemporaryDirectory(dir=ROOT / "target") as work:
        directory = Path(work)
        check_fit(directory)
        check_tex_glyphs(directory)
        check_tex_overflow(directory)
        check_preamble(directory)
        entry = directory / "main.typ"
        # resolve the example's public package import to the current checkout.
        manifest = tomllib.loads((ROOT / "typst.toml").read_text())["package"]
        packages = directory / "packages"
        package = packages / "local" / manifest["name"] / manifest["version"]
        package.parent.mkdir(parents=True)
        package.symlink_to(ROOT, target_is_directory=True)
        deps = directory / "deps.json"
        run(
            [
                "typst",
                "compile",
                "--root",
                ROOT,
                "--package-path",
                packages,
                "--deps",
                deps,
                ROOT / "examples/hydrogen.typ",
                directory / "hydrogen.pdf",
            ],
            cwd=ROOT,
            check=True,
        )
        inputs = {(ROOT / p).resolve() for p in json.loads(deps.read_text())["inputs"]}
        assert {ROOT / f"examples/hydrogen-img{i}.png" for i in range(4)} <= inputs
        assert ROOT / "pgfbox.wasm" in inputs
        assert ROOT / "latex.wasm" not in inputs

        source = directory / "input.cetz"
        source.write_text("let x = 1")
        (directory / "img.svg").write_text('<svg width="-1pt" height="1pt"/>')
        cases = [
            ('#pgfbox("img.svg", preamble: "")', "preamble applies to PGF and TikZ input only"),
            (
                '#pgfbox("\\\\relax", preamble: [text])',
                "Pass preamble as a string or a raw code block",
            ),
            (r'#pgfbox("\\relax", preamble: "\\usepackage{absent}")', "absent.sty"),
            ('#pgfbox("input.cetz", load: (:))', "unexpected argument: load"),
            (
                '#pgfbox("input.cetz", labels: (:))',
                "unexpected argument: labels",
            ),
            ('#pgfbox("input.cetz")', "Use CeTZ canvases directly"),
            (
                r'#pgfbox("\\IfFileExists{opt.tex}{}{}\\undefinedcmd")',
                "Undefined control sequence",
            ),
            (
                r'#pgfbox("\\input{absent}", resolve: p => path(p))',
                "file not found",
            ),
            (
                r'#pgfbox("\\relax\\begin{pgfpicture}\\pgftext{\\includegraphics{img.svg}}\\end{pgfpicture}", '
                r"resolve: p => path(p))",
                "invalid intrinsic dimensions",
            ),
        ]
        for body, expected in cases:
            entry.write_text('#import "/lib.typ": pgfbox\n' + body)
            result = run(
                [
                    "typst",
                    "compile",
                    "--root",
                    ROOT,
                    entry,
                    directory / "main.pdf",
                ],
                capture_output=True,
                text=True,
            )
            if result.returncode == 0 or expected not in result.stderr:
                raise RuntimeError(f"{body}\nExpected {expected!r}, got {result.stderr}")
        source = directory / "input.svg"
        source.write_text('<svg xmlns="http://www.w3.org/2000/svg" width="2pt" height="3pt"/>')
        entry.write_text(
            '#import "/lib.typ": pgfbox\n#context assert.eq(measure(pgfbox("input.svg")), (width: 2pt, height: 3pt))'
        )
        run(
            [
                "typst",
                "compile",
                "--root",
                ROOT,
                entry,
                directory / "input.pdf",
            ],
            check=True,
        )
        warnings = [
            (
                r'#pgfbox("\\begin{pgfpicture}\\pgftext{\\fontspec{MissingPgfboxFont}Hi}\\end{pgfpicture}")',
                "unknown font family: missingpgfboxfont",
            ),
            (
                r'#pgfbox("\\begin{pgfpicture}\\def\\dyn{\\font\\f=absentfont10\\relax\\f Hi}\\pgftext{\\dyn}\\end{pgfpicture}")',
                "unknown font family: absentfont10",
            ),
        ]
        for body, expected in warnings:
            entry.write_text('#import "/lib.typ": pgfbox\n' + body)
            result = run(
                [
                    "typst",
                    "compile",
                    "--root",
                    ROOT,
                    entry,
                    directory / "warn.pdf",
                ],
                capture_output=True,
                text=True,
            )
            if result.returncode != 0 or expected not in result.stderr:
                raise RuntimeError(
                    f"{body}\nExpected warning {expected!r}, got rc={result.returncode}: {result.stderr}"
                )


if __name__ == "__main__":
    main()
