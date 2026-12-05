// 4.1 Small displacement about a stable equilibrium
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (low, equilibrium, displacement) = (1.2, 4.4, 0.9)
  let right(d) = (equilibrium + d, low + 0.9 * d * d)

  vector((-0.4, 0), (8.2, 0))
  content((7.9, 0), $q$, anchor: "north", padding: 0.15)
  vector((0, -0.5), (0, 4.7))
  content((0, 3.9), $V_"ef" (q)$, anchor: "east", padding: 0.15)
  bezier((0.4, 4.1), (equilibrium, low), (2.2, 5.2), (2.2, low))
  line(..trace(right, 0, 1.65))
  bezier(right(1.65), (6.75, 4.2), (6.22, 4.15), (6.45, 4.3))
  line((0, low), (equilibrium, low), (equilibrium, 0))
  let top = 2.55
  line((equilibrium, low), (equilibrium, top), stroke: dashed)
  line((equilibrium + displacement, -0.35), (equilibrium + displacement, top), stroke: dashed)
  line(
    (equilibrium, top - 0.2),
    (equilibrium + displacement, top - 0.2),
    stroke: dashed,
    mark: (end: "stealth", fill: black, scale: 0.6),
  )
  content((equilibrium + displacement / 2, top - 0.1), $eta$, anchor: "south", padding: 0.08)
  content((equilibrium, 0), $q_0$, anchor: "north", padding: 0.15)
  content((equilibrium + displacement, 0.35), $q = q_0 + eta$, anchor: "west", padding: 0.12)
})
