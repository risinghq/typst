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
| `mise run check` | Lint, typecheck, test and lint the gallery. |
| `mise run fix` | Apply safe lint fixes and format. |
| `mise run render` | Rebuild the gallery images after a change to a figure. |

A change to a rule comes with a test in
[`tests/test_cli.py`](../tests/test_cli.py): a small figure that the rule must
report or must accept.

A new gallery entry is a directory with `latex.tex` and `figure.typ`, its two
rendered images, and a section in [`docs/gallery.md`](../docs/gallery.md).

Open a pull request against `master`.

A pushed tag equal to the version in [`pyproject.toml`](../pyproject.toml)
publishes the wheel as a GitHub release.
