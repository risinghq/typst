// siunitx-style numbers and units. Options take their siunitx names: see
// `src/settings.typ`.

#import "src/format.typ": (
  bracket, closing, equation, number-body, opening, product-sign, quantity-body, unit-body,
)
#import "src/input.typ": text-of
#import "src/locale.typ": list-word, range-phrase
#import "src/number.typ": parse-number
#import "src/settings.typ": current, sisetup
#import "src/unit.typ": parse-unit

#let _unit(value, settings) = parse-unit(
  value,
  custom-units: settings.units,
  custom-prefixes: settings.prefixes,
)

#let _number(value, settings) = number-body(parse-number(value), settings)

#let _quantity(value, unit, settings) = quantity-body(
  number-body(parse-number(value), settings, in-quantity: true),
  unit,
  settings,
)

/// A number: `num("1.234(5)e3")`.
#let num(value, ..options) = context equation(_number(value, current(options)))

/// A unit: `unit("m/s^2")`.
#let unit(value, ..options) = context {
  let settings = current(options)
  equation(unit-body(_unit(value, settings), settings))
}

/// A number with its unit: `qty("9.8", "m/s^2")`.
#let qty(value, units, ..options) = context {
  let settings = current(options)
  equation(_quantity(value, _unit(units, settings), settings))
}

// Items of a list or product: an array, or text split by `separator`.
#let _items(values, separator) = {
  let items = if type(values) == array { values } else {
    text-of(values, "a list").split(separator)
  }
  assert(items.len() > 1, message: "need at least two numbers, got " + repr(values))
  items
}

#let _listed(items, settings) = {
  let pair = items.len() == 2
  let option = if pair { "list-pair-separator" } else { "list-final-separator" }
  let last = settings.at(option)
  if last == auto { last = list-word(text.lang, option) }
  items.slice(0, -1).join(settings.list-separator) + last + items.last()
}

#let _ranged(items, settings) = {
  let phrase = settings.range-phrase
  if phrase == auto { phrase = range-phrase(text.lang) }
  items.join(phrase)
}

// Puts the unit on every item, once after a bracket around the items, or once
// after the last one.
#let _combine(values, units, mode, join, settings) = {
  let unit = _unit(units, settings)
  let items = values.map(value => number-body(parse-number(value), settings, in-quantity: true))
  if mode == "bracket" {
    items.first() = opening + items.first()
    items.last() += closing
  }
  let with-unit(item) = quantity-body(item, unit, settings)
  items = if mode == "repeat" { items.map(with-unit) } else {
    items.slice(0, -1) + (with-unit(items.last()),)
  }
  join(items.map(equation))
}

/// A list: `numlist("1;2;3")` or `numlist((1, 2, 3))`.
#let numlist(values, ..options) = context {
  let settings = current(options)
  _listed(_items(values, ";").map(value => equation(_number(value, settings))), settings)
}

/// A list with one unit: `qtylist("1;2;3", "m")`.
#let qtylist(values, units, ..options) = context {
  let settings = current(options)
  _combine(
    _items(values, ";"),
    units,
    settings.list-units,
    items => _listed(items, settings),
    settings,
  )
}

/// A range: `numrange(1, 5)`.
#let numrange(from, to, ..options) = context {
  let settings = current(options)
  _ranged((from, to).map(value => equation(_number(value, settings))), settings)
}

/// A range with one unit: `qtyrange(1, 5, "m")`.
#let qtyrange(from, to, units, ..options) = context {
  let settings = current(options)
  _combine((from, to), units, settings.range-units, items => _ranged(items, settings), settings)
}

#let _factors(values) = _items(
  if type(values) == array { values } else {
    text-of(values, "a product").replace("\\times", "x").replace("×", "x")
  },
  "x",
)

/// A product: `numproduct("2 x 3")`.
#let numproduct(values, ..options) = context {
  let settings = current(options)
  equation(_factors(values).map(value => _number(value, settings)).join(product-sign(settings)))
}

/// A product with one unit: `qtyproduct("2 x 3", "m")`.
#let qtyproduct(values, units, ..options) = context {
  let settings = current(options)
  let join(items) = items.join(product-sign(settings))
  let unit = _unit(units, settings)
  let numbers = _factors(values).map(value => number-body(
    parse-number(value),
    settings,
    in-quantity: true,
  ))
  let mode = settings.product-units
  equation(if mode == "repeat" {
    join(numbers.map(number => quantity-body(number, unit, settings)))
  } else if mode == "bracket" {
    quantity-body(bracket(join(numbers)), unit, settings)
  } else {
    quantity-body(join(numbers), unit, settings)
  })
}

// The names of siunitx version 2.
#let SI = qty
#let si = unit
