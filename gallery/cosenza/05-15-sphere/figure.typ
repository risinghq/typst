// 5.15 A spherical rigid body
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let radius = 2

#cetz.canvas({
  import cetz.draw: *
  let end = (radius * calc.cos(30deg), radius * calc.sin(30deg))

  circle(
    (0, 0),
    radius: radius,
    stroke: 0.5pt,
    fill: gradient.radial(white, luma(100), center: (66%, 30%), focal-center: (66%, 30%), radius: 90%),
  )
  vector((0, 0), (0, 3.1), label: $x_3$, anchor: "west")
  vector((0, 0), (3.3, 0), label: $x_2$, anchor: "north")
  vector((0, 0), (-2.3, -2.4), label: $x_1$, anchor: "east")
  line((0, 0), end, stroke: 0.6pt)
  content(((0, 0), 55%, end), $R$, anchor: "south-east", padding: 0.08)
})
