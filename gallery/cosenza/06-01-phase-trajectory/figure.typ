// 6.1 Trajectory in phase space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  plane-axes((0, 5.6), (0, 4.4), labels: ($q_i$, $p_i$))
  let start = (1.3, 0.95)
  let end = (4.3, 3.4)
  hobby(start, (1.85, 1.35), (2.6, 2.45), (3.35, 2.35), end, stroke: 1.1pt, mark: (end: "stealth", fill: black))
  particle(start)
  particle(end)
  content(start, $(q_i (0), p_i (0))$, anchor: "north", padding: 0.2)
  content(end, $(q_i (t), p_i (t))$, anchor: "south", padding: 0.2)
})
