// 1.20 A varied path between the same two points
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let first = (0.9, 1.7)
  let second = (4.6, 3.8)

  plane-axes((0, 5.6), (0, 4.8))
  for (point, label) in ((first, $x_1$), (second, $x_2$)) {
    guides(point)
    content((point.at(0), 0), label, anchor: "north", padding: 0.12)
  }
  catmull(
    first,
    (1.5, 2.3),
    (2.3, 2.35),
    (2.9, 2.1),
    (4.1, 2.8),
    second,
    stroke: 1.4pt,
  )
  catmull(first, (1.35, 3.25), (2.4, 3.65), (3.6, 3.25), second, stroke: 0.5pt)
  bezier((0.9, 0), (4.6, 0), (1.8, 1.0), (3.7, 1.0))

  content((2.9, 2.5), $y(x)$, anchor: "south-east", padding: 0)
  content((1.9, 0.85), $eta(x)$, anchor: "south")
  callout((0.55, 4.45), (1.6, 3.45), $y(x, alpha) = y(x) + alpha eta(x)$, anchor: "south-west")
  callout((4.7, 1.9), (3.8, 2.5), $delta I = 0$, anchor: "west")
})
