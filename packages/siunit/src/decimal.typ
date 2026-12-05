// Rounding on digit strings. Floats cannot hold the trailing zeros and long
// mantissas that a measured value carries.

#let _increment(digits) = {
  let kept = digits.trim("9", at: end)
  let zeros = "0" * (digits.len() - kept.len())
  if kept == "" { return "1" + zeros }
  kept.slice(0, -1) + str(int(kept.last()) + 1) + zeros
}

/// Rounds half up to `precision` decimal places or significant figures, and
/// pads with zeros to that precision. Returns `(integer, decimal)`.
#let round-digits(integer, decimal, mode, precision) = {
  let digits = integer + decimal
  let first = digits.len() - digits.trim("0", at: start).len()
  if mode == "figures" and first == digits.len() { return (integer, decimal) }
  let kept = if mode == "places" { integer.len() + precision } else { first + precision }
  let places = kept - integer.len()
  if kept >= digits.len() {
    return (integer, decimal + "0" * (kept - digits.len()))
  }
  let head = digits.slice(0, kept)
  if int(digits.at(kept)) >= 5 { head = _increment(head) }
  let carried = head.len() > kept
  let length = integer.len() + int(carried)
  // A carry into a new digit adds a significant figure, which a decimal gives up.
  if carried and mode == "figures" and places > 0 {
    head = head.slice(0, -1)
    places -= 1
  }
  if places <= 0 { return (head + "0" * (length - head.len()), "") }
  (head.slice(0, length), head.slice(length))
}
