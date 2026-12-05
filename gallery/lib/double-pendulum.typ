// The double pendulum of Cosenza's equations 2.97 and 2.98, shared by the
// figures that plot it. A state is `(theta1, theta2, omega1, omega2)` in
// radians and seconds.

#import "ode.typ": rk4

#let _g = 9.81

/// The time derivative of a state, for masses `m1`, `m2` on rods `l1`, `l2`.
#let rate(m1: 1, m2: 1, l1: 1, l2: 1) = ((a, b, u, v)) => {
  let big = 1 + m1 / m2
  let (s, c) = (calc.sin(a - b), calc.cos(a - b))
  let denominator = big - c * c
  (
    u,
    v,
    (_g * (calc.sin(b) * c - big * calc.sin(a)) - (l2 * v * v + l1 * u * u * c) * s)
      / (l1 * denominator),
    // The book prints a minus before the last product; energy is conserved
    // only with this plus.
    (_g * big * (calc.sin(a) * c - calc.sin(b)) + (big * l1 * u * u + l2 * v * v * c) * s)
      / (l2 * denominator),
  )
}

/// The total energy of a state, with the potential zero at the pivot.
#let energy(m1: 1, m2: 1, l1: 1, l2: 1) = ((a, b, u, v)) => (
  (m1 + m2) * l1 * l1 * u * u / 2
    + m2 * l2 * l2 * v * v / 2
    + m2 * l1 * l2 * u * v * calc.cos(a - b)
    - (m1 + m2) * _g * l1 * calc.cos(a)
    - m2 * _g * l2 * calc.cos(b)
)

/// The states from rest at the angles `theta1` and `theta2`, `dt` apart for
/// `duration` seconds.
#let swing(theta1, theta2, duration, dt: 0.002) = {
  rk4(rate(), (theta1, theta2, 0, 0), dt, int(calc.round(duration / dt)))
}
