// 3.14 Energy levels in the Kepler effective potential
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/potential.typ": potential-axes, root, turning

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (barrier, k) = (3.4, 4.5)
  let effective(r) = barrier / (r * r) - k / r
  let bottom = 2 * barrier / k
  let bound = -0.8

  potential-axes(9.4, -2.2, 3.2)
  content((0, 0), $0$, anchor: "east", padding: 0.15)
  line(..trace(r => (r, effective(r)), 0.55, 8.6, samples: 160), stroke: 1.4pt)
  for (energy, label, side) in (
    (1, $E > 0$, "south"),
    (bound, $E < 0$, "north"),
    (effective(bottom), $E = -mu k^2 \/ 2 l^2$, "north"),
  ) {
    line((0, energy), (8.6, energy), stroke: 0.5pt)
    content((7.2, energy), label, anchor: side, padding: 0.1)
  }
  content((5, 0), $E = 0$, anchor: "south", padding: 0.1)
  turning(bottom, effective(bottom), label: $r_0$)
  let level(r) = effective(r) - bound
  turning(root(level, 0.6, bottom), bound)
  turning(root(level, bottom, 8), bound)
})
