// 3.8 Effective potential for V(r) = -k/r
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/potential.typ": potential-axes, root, turning

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (barrier, k) = (4.86, 5.4)
  let centrifugal(r) = barrier / (r * r)
  let attraction(r) = -k / r
  let effective(r) = centrifugal(r) + attraction(r)
  let bottom = 2 * barrier / k

  potential-axes(9, -3.2, 3.9)
  content((0, 0), $0$, anchor: "east", padding: 0.12)
  line(..trace(r => (r, centrifugal(r)), 1.22, 8.2, samples: 120), stroke: dashed)
  line(..trace(r => (r, attraction(r)), 1.9, 8.2, samples: 120), stroke: dashed)
  line(..trace(r => (r, effective(r)), 0.65, 8.2, samples: 160), stroke: 1.4pt)
  callout((2.5, 2.3), (1.55, centrifugal(1.55)), $l^2 \/ 2 mu r^2$, anchor: "west")
  callout((3, -2.5), (2.35, attraction(2.35)), $V = -k \/ r$, anchor: "west")
  content((7.8, effective(7.8)), $V_"ef"$, anchor: "south", padding: 0.08)

  for (energy, at, label) in ((1.3, 7, $E_1 > 0$), (-0.8, 4.8, $E_3 < 0$), (effective(bottom), 7, $E_4$)) {
    line((0, energy), (7, energy), stroke: 0.5pt)
    content((at, energy), label, anchor: "south-east", padding: 0.08)
  }
  content((7.4, 0), $E_2 = 0$, anchor: "south", padding: 0.12)
  turning(bottom, effective(bottom), label: $r_0$)
  let level(r) = effective(r) + 0.8
  turning(root(level, 0.7, bottom), -0.8)
  turning(root(level, bottom, 8), -0.8)
})
