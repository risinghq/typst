// 1.22 The shortest path between two points of a plane
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let first = (0.9, 1.6)
  let second = (4, 3.3)

  plane-axes((0, 4.9), (0, 4.1))
  guides(first, x: $x_1$, y: $y_1$)
  guides(second, x: $x_2$, y: $y_2$)
  bezier(first, second, (2.1, 1.75), (3.2, 2.4), name: "path")
  // The element of length, drawn beside the path.
  vector((2.85, 2.2), (3.55, 2.75))
  content((3.25, 2.4), $d s$, anchor: "north-west", padding: 0.08)
  callout((1.4, 2.25), (2.05, 1.95), $y(x)$, anchor: "south-east")
  particle(first)
  particle(second)
  content(first, $1$, anchor: "north-east", padding: 0.12)
  content(second, $2$, anchor: "south", padding: 0.15)
})
