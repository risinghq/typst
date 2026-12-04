# pypdfium2 ships no types for most of its API.
# pyright: reportUnknownMemberType=false, reportUnknownVariableType=false

import subprocess
import tempfile
from pathlib import Path

import pypdfium2 as pdfium

GALLERY = Path(__file__).resolve().parent.parent / "gallery"
PPI = 150
POINTS_PER_INCH = 72


def main() -> None:
    for figure in sorted(GALLERY.iterdir()):
        _render_typst(figure)
        _render_latex(figure)


def _render_typst(figure: Path) -> None:
    command = ["typst", "compile", "--ppi", str(PPI), "figure.typ", "figure.png"]
    subprocess.run(command, cwd=figure, check=True)


def _render_latex(figure: Path) -> None:
    with tempfile.TemporaryDirectory() as directory:
        subprocess.run(["tectonic", "-o", directory, figure / "latex.tex"], check=True)
        document = pdfium.PdfDocument(Path(directory) / "latex.pdf")
        # pypdfium2 types scale as int; it takes any positive number.
        bitmap = document[0].render(scale=PPI / POINTS_PER_INCH)  # pyright: ignore[reportArgumentType]
        bitmap.to_pil().save(figure / "latex.png")
        document.close()


if __name__ == "__main__":
    main()
