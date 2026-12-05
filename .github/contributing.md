# Contributing

[mise](https://mise.jdx.dev) installs the tools [`mise.toml`](../mise.toml)
pins.

```sh
mise install
mise exec -- uv sync --locked
mise run check
```

| Task | Effect |
| --- | --- |
| `mise run check` | Lint, typecheck, test, lint the gallery and build the packages. |
| `mise run mechanics` | Package [`mechanics`](../packages/mechanics) and compile its example from the archive. |
| `mise run pgfbox` | Build, package and test [`pgfbox`](../packages/pgfbox). |
| `mise run fix` | Apply safe lint fixes and format. |
| `mise run render` | Rebuild the gallery images after a change to a figure. |

A change to a rule comes with a test in
[`test_cli.py`](../tools/figlint/tests/test_cli.py): a small figure that the rule must
report or must accept.

A new gallery entry is a directory with `figure.typ`, its rendered image, and a
section in [`docs/gallery.md`](../docs/gallery.md). Add `latex.tex` and its
image when the figure has a LaTeX original.

Open a pull request against `master`.

A fix to pgfbox rendering, parsing or round trips comes with a test through its
public Typst interface in [`tests/`](../packages/pgfbox/tests).

A pushed tag `figlint-VERSION`, with the version in
[`pyproject.toml`](../tools/figlint/pyproject.toml), publishes the wheel as a
GitHub release. A pushed tag `mechanics-VERSION` or `pgfbox-VERSION`, with the
version in that package's `typst.toml`, publishes its archive.
