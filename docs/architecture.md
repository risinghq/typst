# Architecture

One run of `figlint figure.typ`:

1. [`cli.py`](../src/figlint/cli.py) compiles the source to a PDF in a
   temporary directory.
2. [`page.py`](../src/figlint/page.py) reads each page with pdfium into a
   `Page`: glyphs and painted paths, each with its box and paint order, in
   points from the top left.
3. [`rules.py`](../src/figlint/rules.py) judges the `Page` and returns one
   `Finding` per rule and run of text.
4. `cli.py` prints the findings and sets the exit code.

Only `page.py` calls pdfium for page content. `Page.ink` renders one text object
on its own, so `rules.py` can compare the pixels two runs of text paint.

[`tests/test_cli.py`](../tests/test_cli.py) compiles small Typst figures and
runs the command on them. [`scripts/render_gallery.py`](../scripts/render_gallery.py)
rebuilds the [gallery](gallery.md) images.
