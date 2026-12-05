// 5.11 A ring
#import "@preview/cetz:0.5.3"
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (rx, ry) = (2.3, 0.65)

#cetz.canvas({
  import cetz.draw: *
  let end = (rx * calc.cos(-55deg), ry * calc.sin(-55deg))

  circle((0, 0), radius: (rx, ry), stroke: 1.2pt)
  principal-axes()
  line((0, 0), end, stroke: 0.6pt)
  content(end, $R$, anchor: "north", padding: 0.15)
  content((-rx, 0.45), $M$, anchor: "south-east", padding: 0.05)
})
