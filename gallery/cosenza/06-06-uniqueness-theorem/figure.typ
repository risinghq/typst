// 6.6 Uniqueness theorem in a three-dimensional phase space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  axes(oblique(angle: 55deg), (5, 4.4, 3.6), labels: ($x_1$, $x_2$, $x_3$))
  let first = (1.2, 3.3)
  let now = (2.9, 2.3)
  vector((0, 0), first)
  vector((0, 0), now)
  hobby(first, (1.7, 2.45), now, (3.4, 1.55), stroke: 1pt)
  line((1.62, 2.55), (1.78, 2.42), mark: (end: "stealth", fill: black))
  particle(first)
  particle(now)
  content(first, $bold(x)(0)$, anchor: "south-west", padding: 0.12)
  content(now, $bold(x)(t)$, anchor: "south", padding: 0.18)
  let tip = (4.35, 1.15)
  line(now, tip, stroke: rgb("#b0103a") + 0.9pt, mark: (end: "stealth", fill: rgb("#b0103a")))
  content(tip, $(d bold(x))/(d t) = bold(f)(bold(x))$, anchor: "south-west", padding: 0.2)
})
