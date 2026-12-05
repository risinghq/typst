// 3.9 Effective potential for a harmonic central force
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/potential.typ": potential-axes, root, turning

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (stiffness, barrier, energy) = (0.12, 3, 2.2)
  let spring-term(r) = stiffness * r * r
  let centrifugal(r) = barrier / (r * r)
  let effective(r) = spring-term(r) + centrifugal(r)
  let bottom = calc.pow(barrier / stiffness, 0.25)
  let excess(r) = effective(r) - energy
  let (near, far) = (root(excess, 0.5, bottom), root(excess, bottom, 6))

  rect((near, -0.1), (far, 0.1), fill: luma(180), stroke: none)
  potential-axes(7.4, -0.5, 5.2, label: $U$)
  content((0, 0), $0$, anchor: "east", padding: 0.12)
  line(..trace(r => (r, spring-term(r)), 0, 6.2), stroke: dashed)
  line(..trace(r => (r, centrifugal(r)), 0.8, 6.2, samples: 120), stroke: dashed)
  line(..trace(r => (r, effective(r)), 0.83, 6, samples: 120), stroke: 1.4pt)
  line((0, energy), (6, energy), stroke: 0.5pt)
  content((6, energy), $E$, anchor: "west", padding: 0.1)
  turning(near, energy, label: $r_"min"$)
  turning(far, energy, label: $r_"max"$)
  content((6, effective(6)), $V_"ef"$, anchor: "south-east", padding: 0.2)
  callout((5.9, 2.9), (5.05, spring-term(5.05)), $1/2 k r^2$, anchor: "west")
  callout((4.4, 0.8), (3.2, centrifugal(3.2)),$l^2 \/ 2 mu r^2$, anchor: "west")
})
