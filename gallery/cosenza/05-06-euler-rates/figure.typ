// 5.6 Euler angles and their angular velocities
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/euler.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (precession, nutation, rotation) = (55deg, 50deg, 40deg)
#let radius = 2.2
#let view = viewer()
#let body = rgb("#c3261c")

#cetz.canvas({
  import cetz.draw: *

  let disc(u, v, from, to, fill) = {
    let rim = arc-points(view, u, v, radius, from: from, to: to)
    line(..rim, close: true, stroke: none, fill: fill)
    line(..rim, stroke: 0.6pt)
  }
  let ray(direction, length, colour: black, back: 0) = line(
    view(scaled(-back * radius, direction)),
    view(scaled(length * radius, direction)),
    stroke: colour + 1.1pt,
  )
  let name(direction, length, label, anchor) = content(
    view(scaled(length * radius, direction)),
    label,
    anchor: anchor,
    padding: 0.1,
  )
  let angle(u, v, to, r, label, gap: 0.25) = {
    line(..arc-points(view, u, v, r * radius, to: to), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.6))
    content(view(scaled(r * radius + gap, swing(u, v, 0.5 * to))), label)
  }
  // A turn about `axis`, right-handed for `axis` = u × v, and the arrow of its
  // angular velocity beside the axis.
  let rate(axis, u, v, along, label, anchor: "west") = {
    let points = arc-points(view, u, v, 0.22 * radius, from: 40deg, to: 340deg)
    line(
      ..points.map(p => {
        let (a, b) = view(scaled(along * radius, axis))
        (p.at(0) + a, p.at(1) + b)
      }),
      stroke: rgb("#1d8a34") + 2.4pt,
      mark: (end: "stealth", fill: rgb("#1d8a34"), scale: 0.7),
    )
    let (from, to) = (view(scaled((along - 0.18) * radius, axis)), view(scaled((along + 0.22) * radius, axis)))
    let (dx, dy) = (to.at(0) - from.at(0), to.at(1) - from.at(1))
    let length = calc.sqrt(dx * dx + dy * dy)
    let aside((a, b)) = (a + 0.65 * dy / length, b - 0.65 * dx / length)
    vector(aside(from), aside(to), label: label, at: 55%, anchor: anchor, padding: 0.12)
  }

  let tilted = body-frame(precession, nutation, 0deg)
  let spun = body-frame(precession, nutation, rotation)
  let (node, across) = (tilted.node, tilted.across)
  let ahead = swing(x, y, precession + 90deg)

  group({
    disc(x, y, 0deg, 360deg, luma(220))
    ray(x, 1.5)
    ray(y, 1.35)
    ray(z, 1.4)
    ray(node, 1.2, colour: body)
    ray(ahead, 1.2, colour: body)
    angle(x, y, precession, 0.95, $phi$, gap: 0.6)
    angle(y, scaled(-1, x), precession, 1.1, $phi$)
    name(z, 1.4, $z$, "south-east")
    rate(z, x, y, 1.05, $dot(phi)$)
    content((1.9, 2.9), [(a)])
  })

  group({
    translate((7, 0))
    disc(node, across, 180deg, 360deg, luma(150))
    disc(x, y, 0deg, 360deg, luma(220))
    ray(y, 1.25)
    disc(node, across, 0deg, 180deg, luma(150))
    ray(z, 1.35)
    ray(tilted.x3, 1.4, colour: body)
    ray(across, 1.15, colour: body)
    ray(node, 1.6)
    let tilt = swing(z, scaled(-1, ahead), 90deg)
    angle(z, tilt, nutation, 1.25, $theta$)
    angle(ahead, z, nutation, 1.12, $theta$, gap: 0.4)
    name(node, 1.6, $x_1, N$, "south-west")
    rate(node, across, tilted.x3, 1.2, $dot(theta)$, anchor: "north-east")
    content((1.9, 2.9), [(b)])
  })

  group({
    translate((13.5, 0))
    disc(node, across, 0deg, 360deg, luma(150))
    ray(tilted.x3, 1.5, back: 1)
    ray(node, 1.4, back: 0.2)
    ray(across, 1.2)
    ray(spun.x1, 1, colour: body)
    ray(spun.x2, 1, colour: body)
    angle(node, across, rotation, 1.2, $psi$)
    angle(across, scaled(-1, node), rotation, 1.1, $psi$, gap: 0.45)
    name(tilted.x3, 1.5, $x_3$, "south-east")
    name(node, 1.4, $N$, "north")
    rate(tilted.x3, node, across, 1.1, $dot(psi)$, anchor: "south-west")
    content((1.9, 2.9), [(c)])
  })
})
