// 1.17 Simple pulley (Atwood machine)
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let radius = 1
  let (left, right) = (1.5, 3.5)
  let (first, second) = (-3.2, -2.4)

  vector((-0.4, 0), (5.6, 0), label: $X$)
  vector((0, -4.2), (0, 0.9), label: $Y$, anchor: "south")

  pulley((2.5, 0), radius)
  line((left, 0), (right, 0), stroke: (dash: "dotted"))
  line((2.5, 0), (rel: (50deg, radius)))
  content((2.62, 0.5), $R$, anchor: "east")

  line((left, 0), (left, first + 0.4))
  line((right, 0), (right, second + 0.4))
  mass-block((left, first), (0.95, 0.8), label: $m_1$)
  mass-block((right, second), (0.95, 0.8), label: $m_2$)

  dimension((0.6, 0), (0.6, first), $Y_1$)
  dimension((4.5, 0), (4.5, second), $Y_2$)
})
