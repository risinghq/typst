// 5.24 Effective potential for the nutation of a top
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/potential.typ": potential-axes, root, turning

#set page(width: auto, height: auto, margin: 4mm)

// Eq. 5.143 with I11 = m g d = l_z = 1 and l_3 = 1.6.
#let potential(angle) = calc.pow(1 - 1.6 * calc.cos(angle), 2) / (2 * calc.pow(calc.sin(angle), 2)) + calc.cos(angle)
#let energy = 1.7
// Page units for one radian and for one unit of energy.
#let (wide, tall) = (2.1, 1.5)

#cetz.canvas({
  import cetz.draw: *
  let angles = range(1, 1000).map(i => i / 1000 * calc.pi)
  let lowest = angles.sorted(key: potential).first()
  let first = root(a => potential(a) - energy, 0.2, lowest)
  let second = root(a => potential(a) - energy, lowest, 3.0)
  let at(angle, value) = (wide * angle, tall * value)
  let end = wide * calc.pi

  potential-axes(end + 0.8, -0.3, 5.2, label: $V_"ef" (theta)$, coordinate: $theta$)
  line((end, 0), (end, 5), stroke: 0.5pt)
  line((0, tall * energy), (end, tall * energy), stroke: red + 1pt)
  content((0, tall * energy), $E'$, anchor: "east", padding: 0.12)
  line(..angles.filter(a => potential(a) < 3.3).map(a => at(a, potential(a))), stroke: 1.5pt)
  turning(wide * first, tall * energy, label: $theta_1$)
  turning(wide * second, tall * energy, label: $theta_2$)
  line(at(lowest, 0), at(lowest, potential(lowest)), stroke: (dash: "dotted", thickness: 0.8pt))
  content(at(lowest, 0), $theta_0$, anchor: "north", padding: 0.12)
  content((0, 0), $0$, anchor: "north-east", padding: 0.1)
  content((end, 0), $pi$, anchor: "north", padding: 0.12)
})
