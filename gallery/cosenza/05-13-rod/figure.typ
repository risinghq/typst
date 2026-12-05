// 5.13 A rod of length L
#import "@preview/cetz:0.5.3"
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (rx, ry, half) = (0.25, 0.09, 2.3)

#cetz.canvas({
  import cetz.draw: *

  cylinder(rx, ry, half, cap: luma(130))
  principal-axes(out: (-3.0, -1.6), up: 3.5)
  extent((-rx - 0.35, -half), (-rx - 0.35, half))
  content((-rx - 0.35, 0.8), $L$, anchor: "east", padding: 0.12)
  content((rx, 0), text(0.85em)[CM], anchor: "north-west", padding: 0.12)
})
