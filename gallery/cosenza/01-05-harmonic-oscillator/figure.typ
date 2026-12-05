// 1.5 Simple harmonic oscillator
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  line((0, 1.6), (0, 0), (6.6, 0), mark: (end: "stealth", fill: black, scale: 0.8))
  content((0, -0.1), $0$, anchor: "north")
  content((6.7, 0), $x$, anchor: "west")

  spring((0, 0.5), (3.7, 0.5), coils: 8, radius: 0.36, stroke: 0.7pt + rgb("#3a6ea5"))
  mass-block((4.2, 0.51), (1, 1), fill: rgb("#c96f2b"))
  content((1.85, 1.15), $bold(k)$, anchor: "south")
  content((4.2, 1.15), $bold(m)$, anchor: "south")
})
