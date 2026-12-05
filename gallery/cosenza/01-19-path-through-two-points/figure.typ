// 1.19 A function through two fixed points
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let first = (0.9, 1.6)
  let second = (4.6, 3.6)

  plane-axes((0, 5.4), (0, 4.5))
  guides(first, x: $x_1$, y: $y_1$)
  guides(second, x: $x_2$, y: $y_2$)
  catmull(
    first,
    (1.5, 2.25),
    (2.3, 2.3),
    (2.8, 1.95),
    (4.1, 2.7),
    second,
    stroke: 1.2pt,
  )
  content((3.2, 2.75), $y(x)$, anchor: "south")
  content(first, $(x_1, y_1)$, anchor: "north-west", padding: 0.1)
  content(second, $(x_2, y_2)$, anchor: "west", padding: 0.12)
})
