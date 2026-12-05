// Vectors in space as arrays of numbers.

#let add(a, b) = a.zip(b).map(((p, q)) => p + q)
#let sub(a, b) = a.zip(b).map(((p, q)) => p - q)
#let times(s, a) = a.map(c => s * c)
#let dot(a, b) = a.zip(b).map(((p, q)) => p * q).sum()
#let cross((a, b, c), (d, e, f)) = (b * f - c * e, c * d - a * f, a * e - b * d)

/// `v` turned by `angle` about the unit vector `axis`.
#let about(v, axis, angle) = add(
  add(times(calc.cos(angle), v), times(calc.sin(angle), cross(axis, v))),
  times(dot(axis, v) * (1 - calc.cos(angle)), axis),
)
