// A.3 Length contraction
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/frames.typ": frame, velocity

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (left, right, height) = (0.5, 2.3, 0.65)

  frame((0, 0), [S], lengths: (4, 3.8, 2.4))
  frame((3.6, 1.3), [S'], labels: ($x'$, $y'$, $z'$), name: $O'$, lengths: (3.8, 3.8, 1.2))
  velocity((3.6, 3.1), 1.4)
  rect((left, height - 0.08), (right, height + 0.08), fill: luma(190), stroke: 0.5pt)
  content(((left + right) / 2, height + 0.1), $L_0$, anchor: "south", padding: 0.08)
  for (x, label) in ((left, $x_1$), (right, $x_2$)) {
    line((x, 0), (x, height - 0.08), stroke: dotted)
    content((x, 0), label, anchor: "north", padding: 0.12)
  }
})
