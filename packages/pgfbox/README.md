# panfig

Import PGF, TikZ, Matplotlib PGF, and SVG figures into Typst with native text
and math.

Labels and inline math are lifted into native Typst `text` and `math.equation`
elements so figures inherit your document fonts and work with normal `set` and
`show` rules. Vector geometry is coalesced into paint-ordered SVG layers, and
PGF/TikZ code that needs TeX runs in a bundled WebAssembly e-TeX engine. No TeX
installation is needed.

This is RisingHQ's build of [adamanteye/panfig](https://github.com/adamanteye/panfig)
0.1.0. It adds a `preamble` option for packages such as pgfplots and circuitikz,
and places TeX-typeset labels with real Computer Modern metrics. Requires Typst
0.15 or later.

## Install

The package installs into Typst's `@local` namespace. On Linux:

```sh
dir="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages/local/panfig/0.2.0"
mkdir -p "$dir"
curl -sSfL https://github.com/risinghq/panfig/releases/download/0.2.0/package.tar.gz |
  tar -xz -C "$dir" --strip-components=1
```

On macOS use `dir="$HOME/Library/Application Support/typst/packages/local/panfig/0.2.0"`.

## Usage

```typst
#import "@local/panfig:0.2.0": panfig

#panfig(`\begin{tikzpicture}\draw[->] (0,0) -- (2,0);\end{tikzpicture}`)
```

Load LaTeX packages with `preamble`:

```typst
#import "@local/panfig:0.2.0": panfig

#panfig(
  preamble: ```latex
  \usepackage{pgfplots}
  \pgfplotsset{compat=1.16}
  ```,
  ```tikz
  \begin{tikzpicture}
  \begin{axis}[xlabel=$x$, ylabel={$V(x)$}, domain=-2:2]
  \addplot {x^4/4 - x^2/2};
  \end{axis}
  \end{tikzpicture}
  ```,
)

#panfig(
  preamble: "\\usepackage{circuitikz}",
  ```tikz
  \begin{circuitikz}
  \draw (0,0) to[V, l=$V_s$] (0,3) to[R=$R$] (3,3) to[C=$C$] (3,0) -- (0,0);
  \end{circuitikz}
  ```,
)
```

Only the bundled TeX files are available. siunitx is not among them.

You can also pass the path to a figure in your project. For figures with
linked files, bind `resolve` in your document so panfig can find each file
relative to the figure. Give linked images their file extensions (for example,
`\includegraphics{plot.png}`). To try the Matplotlib example below, copy
`hydrogen.pgf` and its four PNGs into an `examples/` directory in your project.
The [complete example](examples/hydrogen.typ) uses these same files.

```typst
#import "@local/panfig:0.2.0": panfig
#let panfig = panfig.with(resolve: p => path(p))

#figure(
  panfig("examples/hydrogen.pgf", width: 8cm, height: 6cm, fit: "contain"),
  caption: [Hydrogen atom wavefunction probability densities],
)
```

Because lifted labels are ordinary Typst text, you can restyle or replace them
with a scoped `show` rule:

```typst
#import "@local/panfig:0.2.0": panfig

#{
  show "peak": [$E_"max"$]
  panfig(```svg
    <svg xmlns="http://www.w3.org/2000/svg" width="80pt" height="30pt">
      <path d="M5 25 Q40 0 75 25" fill="none" stroke="#35a" stroke-width="2"/>
      <text x="40" y="10" text-anchor="middle" font-size="10">peak</text>
    </svg>
  ```)
}
```

## API

```typst
panfig(
  source,
  format: auto,
  resolve: none,
  width: auto,
  height: auto,
  fit: "cover",
  preamble: none,
)
```

- `source`: a caller-relative filename, Typst `path`, raw block, source string, or `bytes`.
- `width` and `height` size the whole figure, including labels. As with Typst's [`image`](https://typst.app/docs/reference/visualize/image/), lengths and percentages resolve on their respective axes. A fractional height such as `1fr` takes a share of the remaining vertical space. With both dimensions set to `auto`, the drawing uses its natural size up to the available space.
- `fit` controls how the drawing fills an area with a different aspect ratio. The default `"cover"` centers and crops it to fill the area. Use `"contain"` to show the entire drawing with space on either side or above and below, or `"stretch"` to scale each axis independently.
- `format`: `auto` (default), `"pgf"` (aliases: `"tikz"`, `"tex"`, `"latex"`), or `"svg"`.
- `resolve`: optional caller-site path resolver (`resolve: p => path(p)`). Not needed for self-contained figures; bind `#let panfig = panfig.with(resolve: p => path(p))` when importing figures that reference external files via `\input` or `\includegraphics` across package or directory boundaries.
- `preamble`: LaTeX placed before `\begin{document}`, as a string or a raw block. PGF and TikZ input only. The figure then always goes through TeX.

## Development

```sh
mise install
mise exec -- make all check
```

A pushed tag equal to the version in `typst.toml` publishes a release.

## License

MIT. See [LICENSE](LICENSE) for project code. The bundled TeX runtime in
`latex.wasm` builds on [rust_tikz](https://crates.io/crates/rust_tikz/0.1.0)
([rust-tikz.LICENSE](rust-tikz.LICENSE)), LaTeX2e, mhchem, xstring and the other
TeX packages ([LPPL](https://www.latex-project.org/lppl/)), PGF/TikZ
([license](https://tikz.dev/license)), and the
[Computer Modern](https://ctan.org/pkg/cm) and
[AMS](https://ctan.org/pkg/amsfonts) font metrics.
