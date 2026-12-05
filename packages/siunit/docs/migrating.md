# Coming from siunitx

| siunitx | siunit |
| --- | --- |
| `\num{1.234(5)}` | `#num("1.234(5)")` |
| `\unit{\metre\per\second}` | ``#unit(`\metre\per\second`)`` |
| `\qty{9.8}{m/s^2}` | `#qty("9.8", "m/s^2")` |
| `\numlist{1;2;3}` | `#numlist("1;2;3")` |
| `\qtyrange{1}{5}{\metre}` | ``#qtyrange(1, 5, `\metre`)`` |
| `\qtyproduct{2 x 3}{\metre}` | ``#qtyproduct("2 x 3", `\metre`)`` |
| `\SI`, `\si` | `#SI`, `#si` |
| `\qty[per-mode=symbol]{1}{m/s}` | `#qty(1, "m/s", per-mode: "symbol")` |
| `\sisetup{per-mode=symbol}` | `#show: sisetup.with(per-mode: "symbol")` |
| `\DeclareSIUnit\jansky{Jy}` | `#show: sisetup.with(units: (jansky: "Jy"))` |

`sisetup(per-mode: "symbol")[...]` applies options to the bracketed content
only.

## Input

Numbers are strings, raw text, or Typst numbers. A Typst number drops trailing
zeros: write `"1.50"` to keep them. A comma or a point marks the decimals.

Units take one of two forms:

- Macros, as raw text: `` `\kilo\gram\per\second\squared` ``.
- Symbols: `"kg.m/s^2"`. Separate factors with a space, `.`, `*` or `~`.
  `u` is not `µ`: write `"µm"` or `` `\micro\metre` ``.

A `/` divides by the next unit or bracketed group. `"J/(mol K)"` is accepted.
`"J/mol K"` is an error.

## Options

Pass an option to one call, or to `sisetup`. An unknown name or value is an
error.

| Option | Default | Values |
| --- | --- | --- |
| `output-decimal-marker` | `auto`: by text language and region | text |
| `group-digits` | `"all"` | `"all"`, `"integer"`, `"decimal"`, `"none"` |
| `group-minimum-digits` | `5` | number |
| `group-separator` | `auto`: thin space | content |
| `exponent-product` | `sym.times` | symbol |
| `print-unity-mantissa` | `true` | `false` prints `1e3` as 10³ |
| `retain-explicit-plus` | `false` | boolean |
| `uncertainty-mode` | `"compact"` | `"compact"`, `"separate"` |
| `round-mode` | `"none"` | `"none"`, `"places"`, `"figures"` |
| `round-precision` | `2` | number |
| `per-mode` | `auto`: a slash if the input has one, else powers | `auto`, `"power"`, `"fraction"`, `"symbol"` |
| `bracket-unit-denominator` | `true` | boolean |
| `inter-unit-product` | `auto`: thin space | content |
| `quantity-product` | `auto`: thin space | content |
| `range-phrase` | `auto`: by text language | text |
| `range-units` | `"repeat"` | `"repeat"`, `"bracket"`, `"single"` |
| `list-separator` | `", "` | text |
| `list-final-separator` | `auto`: by text language | text |
| `list-pair-separator` | `auto`: by text language | text |
| `list-units` | `"repeat"` | `"repeat"`, `"bracket"`, `"single"` |
| `product-symbol` | `sym.times` | symbol |
| `product-units` | `"repeat"` | `"repeat"`, `"bracket"`, `"single"` |
| `units` | none | names to symbols, or to `(symbol:, prefix:, space:)` |
| `prefixes` | none | names to symbols |

## Differences

- siunitx prints `\unit{m/s}` as written whatever `per-mode` says. Here
  `per-mode` applies to it, and `auto` keeps the slash.
- siunitx's default `per-mode` prints `\metre\per\second` as m s⁻¹. `auto`
  does the same.
- Rounding a number that has an uncertainty is an error.
- A language without defaults needs `output-decimal-marker`, `range-phrase` and
  the list separators. [`locale.typ`](../src/locale.typ) lists the languages.
