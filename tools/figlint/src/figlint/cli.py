import argparse
import json
import subprocess
import sys
import tempfile
from dataclasses import asdict
from pathlib import Path

import pypdfium2 as pdfium

from figlint.page import read_pages
from figlint.rules import Finding, check_page

FINDINGS, FAILED = 1, 2


class CompileError(Exception):
    pass


def main() -> None:
    parser = argparse.ArgumentParser(
        prog="figlint", description="Find overlapping, crossed and clipped labels in figures."
    )
    parser.add_argument("files", nargs="+", type=Path, help="Typst or PDF files")
    parser.add_argument("--root", type=Path, help="Typst project root")
    parser.add_argument("--json", action="store_true", help="print findings as JSON")
    args = parser.parse_args()

    results: list[tuple[Path, Finding]] = []
    for file in args.files:
        try:
            results.extend((file, finding) for finding in lint(file, args.root))
        except (CompileError, OSError, pdfium.PdfiumError) as error:
            print(f"figlint: {file}: {error}", file=sys.stderr)
            sys.exit(FAILED)

    if args.json:
        print(json.dumps([{"file": str(f), **asdict(x)} for f, x in results], ensure_ascii=False))
    else:
        for file, x in results:
            where = f"({x.box.left:.1f}, {x.box.top:.1f})"
            print(f"{file}:{x.page}: {x.rule} {x.text!r} at {where} pt")
    sys.exit(FINDINGS if results else 0)


def lint(file: Path, root: Path | None) -> list[Finding]:
    if file.suffix == ".pdf":
        return _check(file)
    with tempfile.TemporaryDirectory() as directory:
        pdf = Path(directory) / "figure.pdf"
        _compile(file, pdf, root)
        return _check(pdf)


def _compile(source: Path, pdf: Path, root: Path | None) -> None:
    command = ["typst", "compile", str(source), str(pdf)]
    if root:
        command += ["--root", str(root)]
    result = subprocess.run(command, capture_output=True, text=True)
    if result.returncode:
        raise CompileError(result.stderr.strip())


def _check(pdf: Path) -> list[Finding]:
    return [
        finding
        for number, page in enumerate(read_pages(pdf), start=1)
        for finding in check_page(page, number)
    ]
