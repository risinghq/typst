// 5.12 A cylinder
#import "@preview/cetz:0.5.3"
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (rx, ry, half) = (1.5, 0.38, 2.1)

#cetz.canvas({
  import cetz.draw: *

  cylinder(rx, ry, half)
  principal-axes(out: (-3.2, -1.7), up: 3.5)
  line((0, half), (-rx, half), stroke: 0.6pt, mark: (end: "stealth", fill: black))
  content((-rx / 2, half + ry), $R$, anchor: "south", padding: 0.1)
  extent((rx + 0.45, -half), (rx + 0.45, half))
  content((rx + 0.45, 0.9), $h$, anchor: "west", padding: 0.12)
  content((0, 0), text(0.85em)[CM], anchor: "south-east", padding: 0.1)
})
