// 1.8 Trajectory of a particle subject to a force
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique()
  let origin = view((0, 0, 0))
  let first = (1.7, 3.9)
  let here = (3.3, 2.75)
  let second = (5.2, 1.8)

  axes(view, (4.6, 4.8, 4.5))
  vector(origin, first)
  vector(origin, second)
  content((origin, 70%, first), $bold(r)_1$, anchor: "east", padding: 0.12)
  content((origin, 62%, second), $bold(r)_2$, anchor: "north-west", padding: 0.1)

  // Both curves leave `here` along the tangent `d bold(s)`.
  bezier(first, here, (2.6, 4.7), (2.75, 3.15))
  bezier(here, second, (3.85, 2.35), (4.6, 2.1))
  vector(here, (5.6, 2.75), label: $bold(F)$, at: 70%, anchor: "south")
  vector(here, (4.25, 2.06))
  content((3.55, 2.4), $d bold(s)$, anchor: "north-east", padding: 0.05)
  particle(here, radius: 0.12)
})
