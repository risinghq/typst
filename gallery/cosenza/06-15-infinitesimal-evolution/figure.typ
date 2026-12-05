// 6.15 Infinitesimal evolution in phase space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let point = rgb("#9ab8f0")

#cetz.canvas({
  import cetz.draw: *
  plane-axes((0, 5), (0, 4.2), labels: ($q_i$, $p_i$))
  let start = (0.8, 1.15)
  let end = (3.9, 3.35)
  bezier(start, end, (2.9, 1.15), (1.8, 3.35), stroke: luma(130) + 1.3pt, mark: (end: "stealth", fill: luma(130)))
  particle(start, fill: point)
  particle(end, fill: point)
  content(start, $(q_i (t_0), p_i (t_0))$, anchor: "north-west", padding: (top: 0.2, left: -0.3))
  content(end, $(q_i (t_0 + d t), p_i (t_0 + d t))$, anchor: "south", padding: 0.2)
})
