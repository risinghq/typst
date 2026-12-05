// 1.10 System of N particles
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique()
  let origin = view((0, 0, 0))
  let first = (1.5, 3.9)
  let second = (5.9, 2.8)
  let mass = (1.5, 1.7)

  axes(view, (3.6, 6.8, 4.9))
  vector(origin, first)
  vector(origin, second)
  vector(origin, mass)
  vector(first, second)
  content((origin, 60%, first), $bold(r)_i$, anchor: "east", padding: 0.12)
  content((origin, 62%, second), $bold(r)_j$, anchor: "north-west", padding: 0.1)
  content((origin, 92%, mass), $bold(R)$, anchor: "south-east", padding: 0.08)
  content((2.65, 3.8), $bold(r)_(i j) = bold(r)_j - bold(r)_i$, anchor: "south-west", padding: 0)

  particle(first)
  content((rel: (0, 0.2), to: first), $m_i$, anchor: "south")
  particle(second, label: $m_j$)
  particle(mass, label: $M$, fill: white, radius: 0.1)
  for point in (
    (3, 4.75),
    (4.7, 4.65),
    (0.5, 3.35),
    (2.4, 3.25),
    (1.8, 2.75),
    (4.35, 2.75),
    (1.8, 0.65),
    (4.8, 1.35),
    (6, 1.25),
  ) {
    particle(point)
  }
})
