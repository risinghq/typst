# figlint

```sh
figlint figure.typ other.pdf
```

```
figure.typ:1: stroke-through-text 'mass' at (71.1, 67.7) pt
```

Each line names the file, the page, the rule, the text and the top left corner
of that text, in points from the top left of the page. A clean run prints
nothing.

## Options

| Option | Effect |
| --- | --- |
| `--root DIR` | Passed to `typst compile` as the project root. |
| `--json` | Print an array of findings. |

A `.pdf` file is read as it is. Any other file is compiled with
`typst compile`.

```json
[{"file": "figure.typ", "rule": "stroke-through-text", "page": 1,
  "text": "mass",
  "box": {"left": 71.1, "top": 67.7, "right": 92.7, "bottom": 72.7}}]
```

## Rules

| Rule | Reports |
| --- | --- |
| `stroke-through-text` | A stroked line or curve passes through the box of a glyph. A mostly opaque fill painted between the stroke and the text hides the stroke. |
| `hidden-text` | A mostly opaque fill painted after a glyph covers at least a quarter of its ink. |
| `text-overlap` | Glyphs of two separately drawn runs of text paint the same pixels. |
| `clipped-text` | A glyph reaches past the page edge. |
| `shadowed-symbol` | A binding replaces a Greek letter that math uses. |

`shadowed-symbol` reads the source of a `.typ` file. It reports a Greek letter
name used in math when a `let`, a parameter or a loop in the same file binds that
name, because the math then shows the bound value. It ignores scope and imports.
Its lines read `figure.typ: line 9: shadowed-symbol 'mu'`, and its JSON objects
hold `rule`, `line` and `text`.

`stroke-through-text` tests the glyph's box, not its outline. A stroke through
an empty corner of a box is reported too.

figlint reads text and vector paths. It does not read text or lines inside a
raster image.

## Exit codes

| Code | Meaning |
| --- | --- |
| 0 | No findings. |
| 1 | Findings. |
| 2 | A file did not compile or could not be read, or the command line is wrong. |
