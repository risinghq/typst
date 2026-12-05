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
| `mise run siunit` | Package [`siunit`](../packages/siunit) and compile its example from the archive. |
| `mise run fix` | Apply safe lint fixes and format. |
| `mise run render` | Rebuild the gallery images and [index](../gallery/README.md) after a change to a figure. |

A change to a rule comes with a test in
[`test_cli.py`](../tools/figlint/tests/test_cli.py): a small figure that the rule must
report or must accept.

A new gallery entry is a directory `gallery/<group>/<name>/` with `figure.typ`
and its rendered image. The first line of `figure.typ` is `// <title>`.
`mise run render` builds the image and adds it to the index. A figure with a
LaTeX original also has `latex.tex`, its image, and a `README.md` that shows
both.

Open a pull request against `master`.

A fix to pgfbox rendering, parsing or round trips comes with a test through its
public Typst interface in [`tests/`](../packages/pgfbox/tests).

A change to what siunit prints comes with a case in
[`test_siunit.py`](../packages/siunit/tests/test_siunit.py): a call and the
hand-written math it must match.

A pushed tag `figlint-VERSION`, with the version in
[`pyproject.toml`](../tools/figlint/pyproject.toml), publishes the wheel as a
GitHub release. A pushed tag `mechanics-VERSION`, `pgfbox-VERSION` or
`siunit-VERSION`, with the version in that package's `typst.toml`, publishes its
archive.
