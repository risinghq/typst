// 5.5 Euler angles φ, θ and ψ
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/euler.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (precession, nutation, rotation) = (50deg, 52deg, 55deg)
#let radius = 2.5
#let view = viewer()

#cetz.canvas({
  import cetz.draw: *

  let disc(u, v, from, to, fill) = {
    let rim = arc-points(view, u, v, radius, from: from, to: to)
    line(..rim, close: true, stroke: none, fill: fill)
    line(..rim, stroke: 0.8pt)
  }
  let ray(direction, length, label, anchor) = {
    line((0, 0), view(scaled(length * radius, direction)), stroke: 0.6pt)
    content(view(scaled(length * radius, direction)), label, anchor: anchor, padding: 0.08)
  }
  let angle(u, v, to, r, label, at: 50%, gap: 0.2) = {
    line(
      ..arc-points(view, u, v, r * radius, to: to),
      stroke: 0.6pt,
      mark: (end: "stealth", fill: black, scale: 0.6),
    )
    content(view(scaled(r * radius + gap, swing(u, v, to * (at / 100%)))), label)
  }

  let panel(origin, name, lean, twist, below: -3.3) = group({
    translate(origin)
    let frame = body-frame(precession, lean, twist)
    let (node, across) = (frame.node, frame.across)
    let tilted = lean != 0deg
    // The half of the tilted disc under the horizontal plane is behind it.
    if tilted { disc(node, across, 180deg, 360deg, luma(150)) }
    disc(x, y, 0deg, 360deg, white)
    ray(x, 1.25, $x$, "north-east")
    ray(y, 1.1, $y$, "west")
    if tilted { disc(node, across, 0deg, 180deg, luma(235)) }
    line((0, 0), view(scaled(1.15 * radius, z)), stroke: 0.6pt)
    content(view(scaled(1.15 * radius, z)), $z$, anchor: "south", padding: 0.08)
    if tilted {
      ray(frame.x3, 1.3, $x_3$, "south-east")
      let tilt = swing(z, scaled(-1, swing(x, y, precession + 90deg)), 90deg)
      angle(z, tilt, lean, 0.85, $theta$, gap: 0.3)
    } else {
      content(view(scaled(0.85 * radius, z)), $x_3$, anchor: "west", padding: 0.15)
    }
    line((0, 0), view(scaled(1.3 * radius, node)), stroke: 0.6pt)
    angle(x, y, precession, 0.42, $phi$, gap: 0.55)
    if twist == 0deg {
      let first = if tilted { $N, x_1$ } else { $x_1, N$ }
      content(view(scaled(1.3 * radius, node)), first, anchor: "north-west", padding: 0.06)
      ray(frame.x2, 1.05, $x_2$, "south-west")
    } else {
      content(view(scaled(1.3 * radius, node)), $N$, anchor: "north-west", padding: 0.06)
      ray(frame.x1, 1, $x_1$, "south-west")
      ray(frame.x2, 1.05, $x_2$, "south")
      angle(node, across, twist, 0.55, $psi$, gap: 0.3)
    }
    content((0, below), name)
  })

  panel((0, 5.6), [(a)], 0deg, 0deg, below: -1.9)
  panel((-4, 0), [(b)], nutation, 0deg)
  panel((4, 0), [(c)], nutation, rotation)
})
