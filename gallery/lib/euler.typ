// Euler angles in an orthographic view. Vectors are `(x, y, z)` arrays in the
// fixed frame.

#let (x, y, z) = ((1, 0, 0), (0, 1, 0), (0, 0, 1))

// The map from a point in space to the page, seen from `azimuth` around z and
// `elevation` above the plane z = 0.
#let viewer(azimuth: 15deg, elevation: 20deg) = ((a, b, c)) => (
  -calc.sin(azimuth) * a + calc.cos(azimuth) * b,
  -calc.sin(elevation) * (calc.cos(azimuth) * a + calc.sin(azimuth) * b) + calc.cos(elevation) * c,
)

#let scaled(k, v) = v.map(c => k * c)
#let add(a, b) = a.zip(b).map(((p, q)) => p + q)

// The point at `angle` on the circle spanned by the unit vectors `u` and `v`.
#let swing(u, v, angle) = add(scaled(calc.cos(angle), u), scaled(calc.sin(angle), v))

// The body frame for precession `phi`, nutation `theta` and rotation `psi`.
// `node` is the line of nodes. `across` lies a quarter turn from it in the plane
// of x1 and x2.
#let body-frame(phi, theta, psi) = {
  let node = swing(x, y, phi)
  let ahead = swing(x, y, phi + 90deg)
  let across = swing(ahead, z, theta)
  (
    node: node,
    across: across,
    x1: swing(node, across, psi),
    x2: swing(node, across, psi + 90deg),
    x3: swing(z, scaled(-1, ahead), theta),
  )
}

// Page points on the arc of radius `r` from `from` to `to` in the plane of `u`
// and `v`.
#let arc-points(view, u, v, r, from: 0deg, to: 360deg, samples: 60) = range(samples + 1).map(i => view(
  scaled(r, swing(u, v, from + (to - from) * (i / samples))),
))
