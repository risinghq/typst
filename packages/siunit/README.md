# siunit

Numbers and units for people who know LaTeX's
[siunitx](https://ctan.org/pkg/siunitx). `num`, `unit` and `qty` read siunitx
input, both `\meter\per\second` and `m/s`, and print Typst math. Input the
package cannot read stops the compilation with the reason. It covers part of
siunitx: there are no table columns, angles or complex numbers. Requires Typst
0.15 or later.

## Install

The package installs into Typst's `@local` namespace. On Linux:

```sh
dir="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages/local/siunit/0.1.0"
mkdir -p "$dir"
curl -sSfL https://github.com/risinghq/typst/releases/download/siunit-0.1.0/package.tar.gz |
  tar -xz -C "$dir" --strip-components=1
```

On macOS use `dir="$HOME/Library/Application Support/typst/packages/local/siunit/0.1.0"`.

## Example

```typst
#import "@local/siunit:0.1.0": num, qty, qtyrange, unit

#num("1.234(5)e3")

#qty("9.8", "m/s^2")

#unit(`\kilo\gram\metre\per\second\squared`)

#qtyrange(1, 5, "m")
```

Write macros as raw text, between backticks. In a Typst string, `\n` and `\t`
are control characters.

## Features

- `num`, `unit`, `qty`, `numlist`, `qtylist`, `numrange`, `qtyrange`,
  `numproduct`, `qtyproduct`, and the older names `SI` and `si`.
- Uncertainties, exponents, comparators, digit grouping, and rounding to places
  or figures.
- SI units and prefixes, units of your own, and divisions as powers, fractions
  or a slash.
- The decimal marker and the words of ranges and lists follow the text language
  in English, Spanish, Portuguese, French, German and Italian.
- `sisetup` sets options with their siunitx names for part of a document.

## Links

- [Coming from siunitx](docs/migrating.md): commands, options and input.
- [Example](example.typ)
