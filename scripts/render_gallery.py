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
        if (figure / "latex.tex").exists():
            _render_latex(figure)


def _render_typst(figure: Path) -> None:
    # Figures import packages from this checkout, so the root is the repository.
    command = ["typst", "compile", "--root", str(GALLERY.parent), "--ppi", str(PPI)]
    subprocess.run([*command, "figure.typ", "figure.png"], cwd=figure, check=True)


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
