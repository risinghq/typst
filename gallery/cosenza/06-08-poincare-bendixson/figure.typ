// 6.8 Poincaré-Bendixson theorem: a fixed point, a closed orbit and a limit cycle
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let ink = rgb("#232a8c")

#cetz.canvas({
  import cetz.draw: *
  let curve = ink + 0.9pt
  let head(from, to) = line(from, to, stroke: none, mark: (end: "stealth", fill: ink))
  let start(at) = {
    particle(at, fill: ink)
    content(at, $P$, anchor: "east", padding: 0.18)
  }

  // From P to a fixed point.
  hobby((0, 2.2), (0, 1.2), (0.25, 0.6), (0.9, 0.55), stroke: curve)
  head((0, 1.85), (0, 1.5))
  circle((1, 0.55), radius: 0.1, stroke: curve)
  start((0, 2.2))

  // P on a closed orbit.
  circle((3.8, 1.5), radius: (0.6, 1.6), stroke: curve)
  head((4.4, 1.35), (4.4, 1.7))
  start((3.2, 1.5))

  // From P into a limit cycle.
  hobby((6.2, 2.2), (6.2, 1.3), (6.38, 0.75), (6.9, 0.2), stroke: curve)
  head((6.2, 1.85), (6.2, 1.5))
  circle((6.9, 0.7), radius: 0.5, stroke: curve)
  head((7.2, 1.1), (6.95, 1.2))
  start((6.2, 2.2))
})
