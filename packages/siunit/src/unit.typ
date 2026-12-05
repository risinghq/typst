// Reads a unit into factors `(symbol, power, per, space)`. `slashed` records
// that the input wrote a division with `/`.

#import "input.typ": text-of
#import "tables.typ": aliases, prefixes, symbol-only, units

#let _factor(symbol, space, power: none, per: false) = (
  symbol: symbol,
  space: space,
  power: power,
  per: per,
)

#let _power(text, source) = {
  let value = text.replace("−", "-").trim()
  assert(
    value.match(regex("^-?\\d+(\\.\\d+)?$")) != none,
    message: "cannot read the power `" + text + "` in the unit `" + source + "`",
  )
  value
}

// siunitx macros: `\kilo\meter\per\second\squared`.
#let _parse-macros(source, tables) = {
  let fail(reason) = panic("cannot read the unit `" + source + "`: " + reason)
  let token = regex("\\\\([A-Za-z]+)(?:\\{([^{}]*)\\})?")
  let between = source.replace(token, "").replace(regex("[\\s.~]"), "")
  if between != "" { fail("`" + between + "` is mixed with unit macros") }
  let factors = ()
  let (prefix, power, per) = (none, none, false)
  for found in source.matches(token) {
    let (name, argument) = found.captures
    if argument != none and name not in ("tothe", "raiseto") {
      fail("\\" + name + " takes no argument")
    }
    if name in ("tothe", "raiseto") and argument == none {
      fail("\\" + name + " needs a power in braces")
    }
    if name == "per" {
      if per or prefix != none or power != none { fail("\\per must come before the unit") }
      per = true
    } else if name in ("square", "cubic", "raiseto") {
      if power != none or prefix != none { fail("\\" + name + " must come before the prefix") }
      power = if name == "square" { "2" } else if name == "cubic" { "3" } else {
        _power(argument, source)
      }
    } else if name in ("squared", "cubed", "tothe") {
      if factors == () or prefix != none or power != none or per {
        fail("\\" + name + " must follow a unit")
      }
      if factors.last().power != none { fail("a unit has two powers") }
      factors.last().power = if name == "squared" { "2" } else if name == "cubed" { "3" } else {
        _power(argument, source)
      }
    } else if name in tables.units {
      let unit = tables.units.at(name)
      if prefix != none and not unit.prefix { fail("\\" + name + " takes no prefix") }
      let symbol = if prefix == none { unit.symbol } else { prefix + unit.symbol }
      factors.push(_factor(symbol, unit.space or prefix != none, power: power, per: per))
      (prefix, power, per) = (none, none, false)
    } else if name in tables.prefixes {
      if prefix != none { fail("a unit has two prefixes") }
      prefix = tables.prefixes.at(name)
    } else {
      fail("unknown macro \\" + name)
    }
  }
  if prefix != none or power != none or per { fail("it ends without a unit") }
  if factors == () { fail("it names no unit") }
  (factors: factors, slashed: false)
}

// A symbol such as `s`, `km` or `µΩ`.
#let _resolve(symbol, tables) = {
  let by-symbol = symbol-only
  for unit in tables.units.values() { by-symbol.insert(unit.symbol, unit) }
  if symbol in by-symbol {
    let unit = by-symbol.at(symbol)
    return _factor(symbol, unit.space)
  }
  for prefix in tables.prefixes.values() {
    if not symbol.starts-with(prefix) { continue }
    let rest = symbol.slice(prefix.len())
    if rest in by-symbol and by-symbol.at(rest).prefix { return _factor(symbol, true) }
  }
  none
}

// Symbols with `.`, `~`, `*` or spaces between factors, `^` powers and `/`.
#let _parse-symbols(source, tables) = {
  let hint = if source.match(regex("[\\n\\r\\t]")) == none { "" } else {
    ". In a string `\\n`, `\\r` and `\\t` are control characters: write macros as raw text"
  }
  let fail(reason) = panic("cannot read the unit `" + source + "`: " + reason + hint)
  let token = regex("[\\s.~*·]+|/|\\(|\\)|\\^\\{[^{}]*\\}|\\^[\\-−]?\\d+(?:\\.\\d+)?|[^\\s.~*·/()^{}]+")
  let tokens = source.matches(token).map(found => found.text)
  if tokens.join(default: "") != source { fail("a `^` or a brace is incomplete") }
  let factors = ()
  // `divide` waits for the divisor of a `/`. `closed` follows a divisor, where
  // another factor would be ambiguous.
  let (divide, grouped, closed, slashed, powered) = (false, false, false, false, true)
  for item in tokens {
    if item.match(regex("^[\\s.~*·]+$")) != none {
      powered = true
    } else if item == "/" {
      if divide or grouped { fail("`/` is misplaced") }
      if factors == () and not slashed and source.trim().starts-with("/") {
        fail("`/` has nothing to divide. Write `1/s` or `s^-1`")
      }
      (divide, closed, slashed, powered) = (true, false, true, true)
    } else if item == "(" {
      if not divide { fail("brackets only group a divisor") }
      (divide, grouped) = (false, true)
    } else if item == ")" {
      if not grouped or factors == () or not factors.last().per { fail("`)` is misplaced") }
      (grouped, closed, powered) = (false, true, true)
    } else if item.starts-with("^") {
      if powered { fail("`" + item + "` does not follow a unit") }
      factors.last().power = _power(item.slice(1).trim(regex("[{}]")), source)
      powered = true
    } else if item == "1" and factors == () and not slashed {
      powered = true
    } else {
      if closed { fail("`" + item + "` after a divisor is ambiguous. Write `a/(b c)` or `a c/b`") }
      let factor = _resolve(item, tables)
      if factor == none { fail("unknown unit `" + item + "`") }
      factor.per = divide or grouped
      factors.push(factor)
      closed = divide
      (divide, powered) = (false, false)
    }
  }
  if divide or grouped { fail("the divisor is incomplete") }
  if factors == () { fail("it names no unit") }
  (factors: factors, slashed: slashed)
}

#let _custom-unit(name, spec) = {
  if type(spec) == str { return (symbol: spec, prefix: true, space: true) }
  assert(
    type(spec) == dictionary and "symbol" in spec
      and spec.keys().all(key => key in ("symbol", "prefix", "space")),
    message: "the unit `" + name + "` needs a symbol, and takes only `prefix` and `space`",
  )
  (prefix: true, space: true) + spec
}

/// Reads a unit written with siunitx macros or with symbols. `custom-units` and
/// `custom-prefixes` map names to symbols.
#let parse-unit(value, custom-units: (:), custom-prefixes: (:)) = {
  let source = text-of(value, "a unit")
  let tables = (units: units, prefixes: prefixes + custom-prefixes)
  for (name, spec) in custom-units { tables.units.insert(name, _custom-unit(name, spec)) }
  let normal = source.replace("\\,", " ").replace("\\cdot", ".").replace("\\%", "%")
  if normal.contains("\\") { return _parse-macros(normal, tables) }
  for (from, to) in aliases { normal = normal.replace(from, to) }
  _parse-symbols(normal, tables)
}
