// 3.10 Effective potential for V(r) = -k/r^3 below its maximum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/potential.typ": potential-axes, root, turning

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (barrier, k, energy) = (15.55, 18.66, 0.9)
  let centrifugal(r) = barrier / (r * r)
  let attraction(r) = -k / (r * r * r)
  let effective(r) = centrifugal(r) + attraction(r)
  let summit = 1.5 * k / barrier
  let excess(r) = effective(r) - energy
  let (inner, outer) = (root(excess, 1, summit), root(excess, summit, 8))

  for (from, to) in ((0, inner), (outer, 8)) {
    rect((from, -0.1), (to, 0.1), fill: luma(180), stroke: none)
  }
  potential-axes(8.8, -3.4, 4.6)
  content((0, 0), $0$, anchor: "east", padding: 0.12)
  line(..trace(r => (r, centrifugal(r)), 2, 8, samples: 120), stroke: dashed)
  line(..trace(r => (r, attraction(r)), 1.78, 8, samples: 120), stroke: dashed)
  line(..trace(r => (r, effective(r)), 0.99, 8, samples: 200), stroke: 1.4pt)
  line((0, energy), (7.4, energy), stroke: 0.5pt)
  content((7.4, energy), $E_2$, anchor: "south", padding: 0.1)
  line((0, effective(summit)), (3.2, effective(summit)), stroke: 0.5pt)
  content((3.2, effective(summit)), $E_1 = V_"ef" ("max")$, anchor: "west", padding: 0.1)
  turning(inner, energy)
  turning(outer, energy)
  content((inner, 0), $r_1$, anchor: "north-west", padding: 0.18)
  content((outer, 0), $r_2$, anchor: "north-east", padding: 0.18)
  callout((3, 3.2), (2.4, centrifugal(2.4)), $l^2 \/ 2 mu r^2$, anchor: "west")
  callout((3.4, -2.2), (2.35, attraction(2.35)), $-k \/ r^3$, anchor: "west")
  content((5.9, effective(5.9)), $V_"ef"$, anchor: "south-west", padding: 0.1)
})
