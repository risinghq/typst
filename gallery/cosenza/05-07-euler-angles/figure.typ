// 5.7 Euler angles
#import "@preview/cetz:0.5.3"

#set page(width: auto, height: auto, margin: 4mm)

#let (azimuth, elevation) = (15deg, 20deg)
#let (phi-angle, theta-angle, psi-angle) = (55deg, 50deg, 50deg)
#let radius = 3

// Orthographic view of a point in space onto the page.
#let view((x, y, z)) = (
  -calc.sin(azimuth) * x + calc.cos(azimuth) * y,
  -calc.sin(elevation) * (calc.cos(azimuth) * x + calc.sin(azimuth) * y) + calc.cos(elevation) * z,
)
#let scaled(k, v) = v.map(c => k * c)
// The point at `angle` on the circle spanned by the unit vectors `u` and `v`.
#let turn(u, v, angle) = u.zip(v).map(((a, b)) => a * calc.cos(angle) + b * calc.sin(angle))

#let (x, y, z) = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
#let node = turn(x, y, phi-angle)
#let x3 = (
  calc.sin(phi-angle) * calc.sin(theta-angle),
  -calc.cos(phi-angle) * calc.sin(theta-angle),
  calc.cos(theta-angle),
)
// In the tilted plane, a quarter turn from the line of nodes.
#let across = (
  -calc.sin(phi-angle) * calc.cos(theta-angle),
  calc.cos(phi-angle) * calc.cos(theta-angle),
  calc.sin(theta-angle),
)
#let x1 = turn(node, across, psi-angle)
#let x2 = turn(node, across, psi-angle + 90deg)

#let (fixed, body, nodal) = (rgb("#1f6fb2"), rgb("#b3362b"), rgb("#1d7a46"))

#cetz.canvas({
  import cetz.draw: *

  let points(u, v, from, to, r) = range(61).map(i => view(scaled(r, turn(u, v, from + (to - from) * i / 60))))

  let disc(u, v, from, to, colour) = {
    let rim = points(u, v, from, to, radius)
    line(..rim, close: true, stroke: none, fill: colour.lighten(88%).transparentize(25%))
    line(..rim, stroke: colour + 0.9pt)
  }

  let axis(direction, length, colour, label, anchor, back: 0) = {
    line(
      view(scaled(-back * radius, direction)),
      view(scaled(length * radius, direction)),
      stroke: colour + 0.9pt,
      mark: (end: "stealth", fill: colour),
      name: "axis",
    )
    content("axis.end", text(colour, label), anchor: anchor, padding: 0.1)
  }

  let arc-between(u, v, to, r, label) = {
    line(..points(u, v, 0deg, to, r * radius), mark: (end: "stealth", fill: black, scale: 0.7))
    content(view(scaled((r + 0.16) * radius, turn(u, v, 0.45 * to))), label)
  }

  // Seen from above, the half of the tilted disc under the horizontal plane is
  // behind it and the other half is in front, so painting in this order is exact.
  disc(node, across, 180deg, 360deg, body)
  disc(x, y, 0deg, 360deg, fixed)
  axis(x, 1.55, fixed, $x$, "north-east")
  axis(y, 1.35, fixed, $y$, "west")
  disc(node, across, 0deg, 180deg, body)

  axis(z, 1.35, fixed, $z$, "south")
  axis(x1, 1.3, body, $x_1$, "south-west")
  axis(x2, 1.3, body, $x_2$, "south")
  axis(x3, 1.35, body, $x_3$, "south-east")
  axis(node, 1.45, nodal, $N$, "north-west", back: 1.15)

  // The unit vector a quarter turn from z towards x3.
  let tilt = x3.zip(z).map(((a, b)) => (a - b * calc.cos(theta-angle)) / calc.sin(theta-angle))
  arc-between(x, y, phi-angle, 0.34, $phi$)
  arc-between(node, across, psi-angle, 0.45, $psi$)
  arc-between(z, tilt, theta-angle, 0.42, $theta$)

  content(view(scaled(1.15 * radius, z)), $dot(phi)$, anchor: "west", padding: 0.15)
  content(view(scaled(1.22 * radius, node)), $dot(theta)$, anchor: "north-east", padding: 0.15)
  content(view(scaled(1.05 * radius, x3)), $dot(psi)$, anchor: "south-west", padding: 0.12)

  circle((0, 0), radius: 0.06, fill: black)
  content((-0.62, -0.26), text(0.85em)[CM])
})
