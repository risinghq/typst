// 3.2 Positions relative to the center of mass
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (first, second, center) = ((0, 2.2), (5, 0), (2, 1.32))

  vector(center, first, label: $bold(r)'_1$, at: 50%, anchor: "south-west")
  vector(center, second, label: $bold(r)'_2$, at: 50%, anchor: "south-west")
  particle(first, label: $m_1$, anchor: "east")
  particle(second, label: $m_2$, anchor: "west")
  let (x, y) = center
  line((x - 0.12, y - 0.12), (x + 0.12, y + 0.12))
  line((x - 0.12, y + 0.12), (x + 0.12, y - 0.12))
  content(center, [CM], anchor: "north-east", padding: 0.2)
})
