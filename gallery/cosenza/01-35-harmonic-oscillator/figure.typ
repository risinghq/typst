// 1.35 A simple harmonic oscillator
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (width, height) = (1.4, 0.7)
  let x = 3.2
  let middle = height / 2

  plane-axes((0, 5.2), (-0.8, 1.6), labels: (none, none))
  spring((0, middle), (x - width / 2, middle), coils: 6, radius: 0.24)
  mass-block((x, middle), (width, height), label: $m$)
  content((1.25, height), $k$, anchor: "south", padding: 0.08)
  content((0, 0), $0$, anchor: "east", padding: 0.12)
  line((x, 0), (x, -0.7), stroke: (dash: "dotted", thickness: 0.7pt))
  dimension((0, -0.5), (x, -0.5), $x$)
})
