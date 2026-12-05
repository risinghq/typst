// Options keep their siunitx names. `sisetup` holds them for a stretch of the
// document, and a call overrides them.

#let defaults = (
  output-decimal-marker: auto,
  group-digits: "all",
  group-minimum-digits: 5,
  group-separator: auto,
  exponent-product: sym.times,
  print-unity-mantissa: true,
  retain-explicit-plus: false,
  uncertainty-mode: "compact",
  round-mode: "none",
  round-precision: 2,
  per-mode: auto,
  bracket-unit-denominator: true,
  inter-unit-product: auto,
  quantity-product: auto,
  range-phrase: auto,
  range-units: "repeat",
  list-separator: ", ",
  list-final-separator: auto,
  list-pair-separator: auto,
  list-units: "repeat",
  product-symbol: sym.times,
  product-units: "repeat",
  units: (:),
  prefixes: (:),
)

#let _choices = (
  group-digits: ("all", "integer", "decimal", "none"),
  uncertainty-mode: ("compact", "separate"),
  round-mode: ("none", "places", "figures"),
  per-mode: (auto, "power", "fraction", "symbol"),
  range-units: ("repeat", "bracket", "single"),
  list-units: ("repeat", "bracket", "single"),
  product-units: ("repeat", "bracket", "single"),
)

#let _check(options) = {
  for (name, value) in options {
    assert(name in defaults, message: "unknown option `" + name + "`")
    if name in _choices {
      assert(
        value in _choices.at(name),
        message: "`" + name + "` takes " + _choices.at(name).map(repr).join(", ")
          + ", not " + repr(value),
      )
    }
  }
  options
}

// Custom units and prefixes add up across scopes. Every other option replaces.
#let _merge(base, options) = {
  let merged = base + options
  for name in ("units", "prefixes") {
    merged.insert(name, base.at(name) + options.at(name, default: (:)))
  }
  merged
}

#let _scopes = state("siunit-settings", (defaults,))

/// Applies options to `body`, as in `#show: sisetup.with(per-mode: "symbol")`.
#let sisetup(..options, body) = {
  assert(options.pos() == (), message: "sisetup takes named options and a body")
  let named = _check(options.named())
  _scopes.update(scopes => scopes + (_merge(scopes.last(), named),))
  body
  _scopes.update(scopes => scopes.slice(0, -1))
}

/// The options in force here. Needs a context.
#let current(options) = {
  assert(options.pos() == (), message: "unexpected argument " + repr(options.pos()))
  _merge(_scopes.get().last(), _check(options.named()))
}
