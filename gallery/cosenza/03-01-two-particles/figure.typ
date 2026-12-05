// 3.1 Positions of two particles and of their center of mass
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (first, second) = ((1.5, 3), (4.8, 1.8))
  let center = (first, 35%, second)

  axes(oblique(angle: 28deg, depth: 1), (4.6, 5.6, 4.4), labels: ($X$, $Y$, $Z$))
  content((0, 0), $0$, anchor: "north", padding: 0.18)

  vector((0, 0), first, label: $bold(r)_1$, at: 52%, anchor: "east")
  vector((0, 0), second, label: $bold(r)_2$, at: 60%, anchor: "north-west")
  vector((0, 0), center, label: $bold(R)$, at: 55%, anchor: "north-west")
  vector(first, second)
  content((first, 68%, second), $bold(r) = bold(r)_2 - bold(r)_1$, anchor: "south-west", padding: 0.1)

  particle(first, label: $m_1$, anchor: "south-east", radius: 0.06)
  particle(second, label: $m_2$, anchor: "west", radius: 0.06)
  content(center, [CM], anchor: "south-west", padding: 0.08)
})
