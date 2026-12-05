// 1.24 The brachistochrone problem
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let start = (0, 0)
  let end = (5.6, -3.7)

  plane-axes((0, 5.3), (0, -4.2), labels: ($X$, $Y$))
  catmull(
    start,
    (0.35, -0.85),
    (1.3, -1.1),
    (2.2, -1.3),
    (2.65, -2.2),
    (3.5, -2.75),
    (4.6, -2.9),
    end,
    stroke: 1.5pt,
    name: "path",
  )
  vector((2.2, -1.3), (3.5, -2.05), label: $bold(v)$, anchor: "south-west", padding: 0.02)
  vector((1.15, -1.8), (1.15, -2.9))
  content((1.25, -2.65), $bold(g)$, anchor: "west")
  content((4.45, -2.75), $y(x)$, anchor: "south")
  particle(start, radius: 0.11)
  particle(end, radius: 0.11)
  content(start, $1$, anchor: "north-east", padding: 0.18)
  content((0, 0.15), $(x_1, y_1)$, anchor: "south")
  content(end, $2$, anchor: "west", padding: 0.2)
  content((5.6, -3.9), $(x_2, y_2)$, anchor: "north")
})
