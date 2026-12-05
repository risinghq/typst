// 5.14 Parallel axes through the centre and the end of a rod
#import "@preview/cetz:0.5.3"
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (rx, ry, half) = (0.25, 0.09, 2.3)

#cetz.canvas({
  import cetz.draw: *

  cylinder(rx, ry, half, cap: luma(130))
  principal-axes(out: (-3.0, -1.6), up: 3.5)
  line((-3.0, -half), (3.6, -half), stroke: (dash: "dashed", thickness: 0.7pt), mark: (end: "stealth", fill: black))
  content((3.6, -half), $x'_2$, anchor: "west", padding: 0.12)
  extent((rx + 0.35, -half), (rx + 0.35, 0))
  content((rx + 0.35, -half / 2), $a = L \/ 2$, anchor: "west", padding: 0.12)
})
