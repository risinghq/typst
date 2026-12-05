# Architecture

| Directory | Holds |
| --- | --- |
| [`packages/mechanics/`](../packages/mechanics) | The Typst package of CeTZ shapes for mechanics figures. |
| [`packages/pgfbox/`](../packages/pgfbox) | The Typst package that imports PGF, TikZ and SVG, written in Rust. |
| [`packages/siunit/`](../packages/siunit) | The Typst package that prints numbers and units from siunitx input. |
| [`tools/figlint/`](../tools/figlint) | The figure linter, a Python package. |
| [`gallery/`](../gallery) | Figures in Typst and LaTeX. |
| [`scripts/`](../scripts) | Repository scripts. |

The root [`pyproject.toml`](../pyproject.toml) is a uv workspace. It holds the
development dependencies and the lint, type and test settings.

## siunit

One call of `qty("9.8", "m/s^2")`:

1. [`lib.typ`](../packages/siunit/lib.typ) holds the public functions and reads
   the settings in force from
   [`settings.typ`](../packages/siunit/src/settings.typ).
2. [`number.typ`](../packages/siunit/src/number.typ) parses the number into its
   parts. [`unit.typ`](../packages/siunit/src/unit.typ) parses the unit into
   factors, with the names in [`tables.typ`](../packages/siunit/src/tables.typ).
3. [`format.typ`](../packages/siunit/src/format.typ) builds the math content.
   [`locale.typ`](../packages/siunit/src/locale.typ) holds what follows the text
   language.

## figlint

One run of `figlint figure.typ`:

1. [`cli.py`](../tools/figlint/src/figlint/cli.py) compiles the source to a PDF
   in a temporary directory. [`source.py`](../tools/figlint/src/figlint/source.py)
   judges the source text.
2. [`page.py`](../tools/figlint/src/figlint/page.py) reads each page with pdfium
   into a `Page`: glyphs and painted paths, each with its box and paint order, in
   points from the top left.
3. [`rules.py`](../tools/figlint/src/figlint/rules.py) judges the `Page` and
   returns one `Finding` per rule and run of text.
4. `cli.py` prints the findings and sets the exit code.

Only `page.py` calls pdfium for page content. `Page.ink` renders one text object
on its own, so `rules.py` can compare the pixels two runs of text paint.

[`test_cli.py`](../tools/figlint/tests/test_cli.py) compiles small Typst figures
and runs the command on them.

## gallery

Each figure is a `gallery/<group>/<name>/figure.typ` beside its rendered image.
Figures that plot a trajectory integrate it with
[`ode.typ`](../gallery/lib/ode.typ). The double pendulum's equations are in
[`double-pendulum.typ`](../gallery/lib/double-pendulum.typ). Figures that
repeat one drawing share it from `gallery/lib/`:
[`frames.typ`](../gallery/lib/frames.typ) for reference frames,
[`chain.typ`](../gallery/lib/chain.typ) for masses and springs on a line,
[`molecule.typ`](../gallery/lib/molecule.typ) for the modes of a linear
molecule, [`conic.typ`](../gallery/lib/conic.typ) for conic and precessing
orbits, [`potential.typ`](../gallery/lib/potential.typ) for effective potential
plots, [`runge-lenz.typ`](../gallery/lib/runge-lenz.typ) for the Runge-Lenz
vector, [`body.typ`](../gallery/lib/body.typ) for rigid bodies and their axes,
[`euler.typ`](../gallery/lib/euler.typ) for Euler angles in an oblique view,
[`top.typ`](../gallery/lib/top.typ) for the equations of a heavy top,
[`space.typ`](../gallery/lib/space.typ) for vectors in space,
[`surface.typ`](../gallery/lib/surface.typ) for opaque surfaces,
[`solid.typ`](../gallery/lib/solid.typ) for prisms and cylinders,
[`wave.typ`](../gallery/lib/wave.typ) for wavy lines, and
[`schwarzschild.typ`](../gallery/lib/schwarzschild.typ) for Kruskal and Penrose
coordinates.
[`render_gallery.py`](../scripts/render_gallery.py) rebuilds the gallery images
and generates [`gallery/README.md`](../gallery/README.md).
