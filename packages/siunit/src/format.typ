// Builds math content from parsed numbers and units. Every function needs a
// context, for the language.

#import "locale.typ": decimal-marker
#import "number.typ": round-number

// siunitx keeps a quantity on one line, so signs are spaced by hand instead of
// as operators that may break.
#let _thin = h(1em / 6, weak: false)
#let _medium = h(2em / 9, weak: false)
#let _plain(body) = math.class("normal", body)
#let _between(symbol) = _medium + _plain(symbol) + _medium
#let _or-thin(space) = if space == auto { _thin } else { space }
// The sign is its own element: Typst sets a string such as "−3" as text, which
// misses the script glyphs of the math font.
#let _signed(value) = if value.starts-with("-") {
  _plain(sym.minus) + _plain(value.slice(1))
} else {
  _plain(value)
}
#let opening = _plain("(")
#let closing = _plain(")")
#let bracket(body) = opening + body + closing

#let _grouped(digits, from-left, settings) = {
  if digits.len() < settings.group-minimum-digits { return _plain(digits) }
  let head = if from-left { 0 } else { calc.rem(digits.len(), 3) }
  let groups = if head == 0 { () } else { (digits.slice(0, head),) }
  for start in range(head, digits.len(), step: 3) {
    groups.push(digits.slice(start, calc.min(start + 3, digits.len())))
  }
  groups.map(_plain).join(_or-thin(settings.group-separator))
}

#let _digits(integer, decimals, settings) = {
  let group(digits, side) = if settings.group-digits in ("all", side) {
    _grouped(digits, side == "decimal", settings)
  } else {
    _plain(digits)
  }
  if decimals == "" { return group(integer, "integer") }
  let marker = if settings.output-decimal-marker == auto {
    decimal-marker(text.lang, text.region)
  } else {
    settings.output-decimal-marker
  }
  group(integer, "integer") + _plain(marker) + group(decimals, "decimal")
}

#let _compact((integer, decimals), settings) = {
  if integer.trim("0") != "" and decimals != "" { return _digits(integer, decimals, settings) }
  let digits = (integer + decimals).trim("0", at: start)
  _plain(if digits == "" { "0" } else { digits })
}

/// A parsed number. `in-quantity` brackets a separate uncertainty, which a unit
/// would otherwise bind to alone.
#let number-body(number, settings, in-quantity: false) = {
  let number = round-number(number, settings.round-mode, settings.round-precision)
  let lead = if number.comparator != none { _plain(number.comparator) }
  if number.sign != none and (number.sign != "+" or settings.retain-explicit-plus) {
    lead += _signed(number.sign)
  }
  let power = if number.exponent != none {
    let value = number.exponent.trim("+", at: start)
    let negative = value.starts-with("-")
    let magnitude = value.trim("-", at: start).trim("0", at: start)
    if magnitude != "" {
      math.attach(_plain("10"), t: _signed((if negative { "-" } else { "" }) + magnitude))
    } else if number.integer == none {
      math.attach(_plain("10"), t: _plain("0"))
    }
  }
  if number.integer == none { return lead + power }
  let unity = number.integer == "1" and number.decimal == "" and number.uncertainty == none
  if power != none and unity and not settings.print-unity-mantissa { return lead + power }
  let body = _digits(number.integer, number.decimal, settings)
  let separate = number.uncertainty != none and settings.uncertainty-mode == "separate"
  if separate {
    body += _between(sym.plus.minus) + _digits(..number.uncertainty, settings)
  } else if number.uncertainty != none {
    body += bracket(_compact(number.uncertainty, settings))
  }
  if separate and (in-quantity or power != none) { body = bracket(body) }
  if power != none { body += _between(settings.exponent-product) + power }
  lead + body
}

#let _negated(power) = {
  let value = if power == none { "1" } else { power }
  if value.starts-with("-") { value.slice(1) } else { "-" + value }
}

#let _factor(factor, power) = {
  let symbol = math.upright(factor.symbol)
  if power == none { _plain(symbol) } else {
    math.attach(_plain(symbol), t: _signed(power))
  }
}

/// A parsed unit, laid out by `per-mode`. `auto` keeps the way it was written.
#let unit-body(unit, settings) = {
  let mode = if settings.per-mode != auto { settings.per-mode } else if unit.slashed {
    "symbol"
  } else {
    "power"
  }
  let product(factors) = factors.join(_or-thin(settings.inter-unit-product))
  let divisors = unit.factors.filter(factor => factor.per)
  if mode == "power" or divisors == () {
    return product(unit.factors.map(factor => _factor(
      factor,
      if factor.per { _negated(factor.power) } else { factor.power },
    )))
  }
  let over = unit.factors.filter(factor => not factor.per)
  let top = if over == () { _plain("1") } else {
    product(over.map(factor => _factor(factor, factor.power)))
  }
  let bottom = product(divisors.map(factor => _factor(factor, factor.power)))
  if mode == "fraction" { return math.frac(top, bottom) }
  if divisors.len() > 1 and settings.bracket-unit-denominator { bottom = bracket(bottom) }
  top + _plain("/") + bottom
}

/// A number body followed by its unit.
#let quantity-body(number, unit, settings) = {
  let space = if unit.factors.first().space { _or-thin(settings.quantity-product) }
  number + space + unit-body(unit, settings)
}

#let product-sign(settings) = _between(settings.product-symbol)

#let equation(body) = math.equation(block: false, body)
