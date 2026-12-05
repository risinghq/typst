# Inclined plane

TikZ, redone with [CeTZ](https://github.com/cetz-package/cetz).
[LaTeX](latex.tex), [Typst](figure.typ).

| LaTeX | Typst |
| --- | --- |
| ![inclined plane in TikZ](latex.png) | ![inclined plane in CeTZ](figure.png) |

- The TikZ `angles` and `quotes` libraries become `cetz.angle.angle`.
- `node[above]` becomes `content(..., anchor: "south")`: the anchor names the
  side of the label that touches the point.
