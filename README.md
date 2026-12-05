# typst

Typst tooling for people who come from LaTeX: physics and TikZ figures redone in
Typst, [`pgfbox`](packages/pgfbox), a package that imports TikZ and PGF figures,
[`mechanics`](packages/mechanics), shapes for classical mechanics figures,
[`siunit`](packages/siunit), numbers and units from siunitx input, and
`figlint`, a linter that finds labels a figure draws over, stacks, hides or
clips.

## Install

`figlint` needs [uv](https://docs.astral.sh/uv/) and, for `.typ` input,
[Typst](https://github.com/typst/typst) on `PATH`.

```sh
uv tool install https://github.com/risinghq/typst/releases/download/figlint-0.2.0/figlint-0.2.0-py3-none-any.whl
```

## Example

```sh
printf '#line(length: 4cm)\n#place(dy: -0.5em)[mass]\n' > figure.typ
figlint figure.typ
```

```
figure.typ:1: stroke-through-text 'mass' at (71.1, 67.7) pt
```

## Features

- Reports text crossed by a line or curve, text covered by a filled shape, glyphs
  from separate labels printed over each other, and text past the page edge.
- Reads Typst sources and PDF files, including LaTeX output.
- Prints JSON with page coordinates for scripts and coding agents.
- [`pgfbox`](packages/pgfbox) draws existing TikZ, PGF and SVG figures in Typst
  with native labels. Its README has its own install command.
- [`mechanics`](packages/mechanics) draws ground, carts, pendulums, rockets and
  vectors on a CeTZ canvas. Its README has its own install command.
- [`siunit`](packages/siunit) prints numbers and units from siunitx commands'
  input. Its README has its own install command.
- A [gallery](gallery/README.md) shows textbook figures redrawn in Typst,
  general relativity figures drawn from their equations, and LaTeX originals
  next to Typst versions.

## Links

- [Manual](docs/readme.md)
- [Contributing](.github/contributing.md)
- [MIT license](LICENSE)
