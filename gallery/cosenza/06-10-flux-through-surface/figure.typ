// 6.10 Flow of trajectories through a surface S that encloses a volume Γ
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let velocity = rgb("#b8200c")

#cetz.canvas({
  import cetz.draw: *
  catmull((0, 0.7), (1.2, 1.7), (3.2, 2.5), (4.9, 2.45), (5.3, 1.7), (4.6, 0.4), (2.6, 0), (0.7, 0.1), close: true, stroke: rgb("#5a4a80") + 0.8pt)
  for dot in ((0.8, 0.8), (1.45, 0.75), (1.75, 1.15), (2.05, 1.05), (1.95, 0.6), (2.3, 0.85), (2.75, 1.15), (2.3, 1.7), (3.2, 2), (4, 2.05), (2.55, 0.35)) {
    particle(dot, radius: 0.075)
  }
  hobby((2.3, 1.7), (3.4, 1.55), (4.45, 1.15), stroke: dashed)
  line((4.2, 0.85), (4.4, 1.65), (4.9, 1.75), (4.7, 0.95), close: true, fill: luma(185), stroke: 0.6pt)
  let element = (4.55, 1.3)
  vector(element, (6.1, 1.3))
  content((6.1, 1.3), $d bold(a)$, anchor: "south", padding: 0.15)
  let tip = (5.75, 0.6)
  line(element, tip, stroke: velocity + 1.2pt, mark: (end: "stealth", fill: velocity))
  line(tip, (6.35, 0), stroke: 0.5pt)
  content(tip, $(d bold(x))/(d t)$, anchor: "south-west", padding: (left: 0.3, bottom: -0.35))
  content((0.9, 1.9), $S$, anchor: "south-east", padding: 0.05)
  content((3.4, 0.75), $Gamma$)
})
