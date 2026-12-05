// 6.16 A trajectory q_i(t) through the points q_i(t_1) and q_i(t_2)
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  plane-axes((0, 6.4), (0, 5), labels: ($t$, $q_i$))
  let start = (0.9, 1.5)
  let crest = (2.95, 2.95)
  let end = (4.9, 3.75)
  hobby(start, (1.55, 1.8), (2.15, 2.75), crest, (3.8, 2.8), end, stroke: 1.2pt, mark: (end: "stealth", fill: black))
  particle(start)
  particle(end)
  content(start, $q_i (t_1)$, anchor: "north", padding: 0.2)
  content(end, $q_i (t_2)$, anchor: "south", padding: 0.2)
  content((2, 4.1), $q_i (t)$, name: "name")
  bezier("name.east", (2.95, 3.12), (3.2, 4.1), stroke: 0.6pt, mark: (end: "straight"))
})
