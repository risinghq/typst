// 2.8 Potential energy of a harmonic oscillator with total energy E
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let energy = 2.4
  let turning = 1.7
  let value(x) = energy * calc.pow(x / turning, 2)

  vector((-2.4, 0), (2.5, 0), label: $x$)
  vector((0, 0), (0, 4.2), label: $V(x)$, anchor: "south")
  line(..trace(x => (x, value(x)), -2.2, 2.2), stroke: dotted)
  line((-2.4, energy), (2.4, energy), stroke: 0.5pt + luma(110))
  content((0, energy), $E$, anchor: "south-west", padding: 0.1)
  for (x, label) in ((-turning, $x_1$), (turning, $x_2$)) {
    line((x, 0), (x, energy), stroke: dotted)
    content((x, 0), label, anchor: "north", padding: 0.12)
  }
})
