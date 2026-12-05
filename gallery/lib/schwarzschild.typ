// Coordinates of the Schwarzschild solution. Lengths and times are in units of M.

/// Kruskal's `(X, T)` of the event at radius `r` and time `t`. `r > 2` gives the
/// right exterior and `r < 2` the black hole.
#let kruskal(r, t) = {
  let size = calc.sqrt(calc.abs(r / 2 - 1)) * calc.exp(r / 4)
  let (along, across) = (size * calc.cosh(t / 4), size * calc.sinh(t / 4))
  if r > 2 { (along, across) } else { (across, along) }
}

/// The Penrose diagram's point of Kruskal's `(X, T)`. Each null coordinate
/// `T - X` and `T + X` is compressed by the arctangent, so light still moves at
/// 45 degrees. Both singularities land on horizontal lines.
#let penrose((x, t)) = {
  let u = calc.atan(t - x).rad()
  let v = calc.atan(t + x).rad()
  (v - u, v + u)
}
