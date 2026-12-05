#import "decimal.typ": round-digits
#import "input.typ": text-of

// Longer macros come first, so `\le` does not eat the start of `\leq`.
#let _spellings = (
  ("\\approx", "≈"),
  ("\\sim", "∼"),
  ("\\leq", "≤"),
  ("\\geq", "≥"),
  ("\\le", "≤"),
  ("\\ge", "≥"),
  ("\\ll", "≪"),
  ("\\gg", "≫"),
  ("\\pm", "±"),
  ("\\mp", "∓"),
  ("<<", "≪"),
  (">>", "≫"),
  ("<=", "≤"),
  (">=", "≥"),
  ("+-", "±"),
  ("-+", "∓"),
  ("−", "-"),
  (",", "."),
)

#let _grammar = regex(
  "^([<>≤≥≪≫≈∼=])?([+\\-±∓])?(\\d*(?:\\.\\d*)?)"
    + "(?:\\((\\d+)\\)|±(\\d*\\.?\\d*))?(?:[eEdD]([+\\-]?\\d+))?$",
)

#let _split(mantissa) = {
  let parts = mantissa.split(".")
  let integer = parts.first()
  (if integer == "" { "0" } else { integer }, parts.at(1, default: ""))
}

/// Reads one number into its parts. Digits stay strings.
#let parse-number(value) = {
  let source = if type(value) in (int, float, decimal) { str(value) } else {
    text-of(value, "a number")
  }
  let normal = source
  for (from, to) in _spellings { normal = normal.replace(from, to) }
  normal = normal.replace(regex("[\\s{}]"), "")
  let found = normal.match(_grammar)
  let fail(reason) = panic("cannot read the number `" + source + "`" + reason)
  if found == none { fail("") }
  let (comparator, sign, mantissa, compact, absolute, exponent) = found.captures
  if mantissa == "." { fail(": it has no digits") }
  if mantissa == "" and (exponent == none or compact != none or absolute != none) {
    fail(": it has no digits")
  }
  let number = (
    comparator: comparator,
    sign: sign,
    integer: none,
    decimal: "",
    uncertainty: none,
    exponent: exponent,
  )
  if mantissa == "" { return number }
  let (integer, decimals) = _split(mantissa)
  number.integer = integer
  number.decimal = decimals
  // An uncertainty is held with as many decimals as its value.
  if compact != none {
    let padded = "0" * calc.max(decimals.len() + 1 - compact.len(), 0) + compact
    let cut = padded.len() - decimals.len()
    number.uncertainty = (padded.slice(0, cut), padded.slice(cut))
  }
  if absolute != none {
    if absolute in ("", ".") { fail(": the uncertainty has no digits") }
    let (whole, part) = _split(absolute)
    if part.len() > decimals.len() {
      fail(": the uncertainty has more decimal places than the value")
    }
    number.uncertainty = (whole, part + "0" * (decimals.len() - part.len()))
  }
  number
}

/// Applies `round-mode` and `round-precision`.
#let round-number(number, mode, precision) = {
  if mode == "none" or number.integer == none { return number }
  assert(number.uncertainty == none, message: "cannot round a number that has an uncertainty")
  assert(
    type(precision) == int and precision >= int(mode == "figures"),
    message: "round-precision " + repr(precision) + " is too small for round-mode " + mode,
  )
  let (integer, decimals) = round-digits(number.integer, number.decimal, mode, precision)
  if number.sign == "-" and (integer + decimals).trim("0") == "" { number.sign = none }
  number + (integer: integer, decimal: decimals)
}
