// Conic orbits q / r = 1 + e cos(angle) with a focus at the origin.

/// The point at `angle` of the conic with semi-latus rectum `q` and
/// eccentricity `e`. A negative `q` and `e` give the repulsive hyperbola.
#let conic(q, e, angle) = {
  let r = q / (1 + e * calc.cos(angle))
  (r * calc.cos(angle), r * calc.sin(angle))
}

/// The point at `angle` of a precessing orbit that has an apocenter at
/// `apocenter` and `k` radial periods per turn.
#let rosette(q, e, k, angle, apocenter: 0deg) = {
  let r = q / (1 - e * calc.cos(k * (angle - apocenter)))
  (r * calc.cos(angle), r * calc.sin(angle))
}

/// The eccentric anomaly at the mean anomaly `mean`, both angles. The time
/// since perihelion is proportional to the mean anomaly.
#let eccentric-anomaly(mean, e) = {
  let target = mean.rad()
  let value = target
  for _ in range(30) {
    value -= (value - e * calc.sin(value) - target) / (1 - e * calc.cos(value))
  }
  value * 1rad
}
