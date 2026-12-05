// 3.13 Semi-latus rectum and perihelion of a Kepler orbit
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (q, e) = (1.9, 0.5)
  let orbit(angle) = conic(q, e, angle)

  plane-axes((-3.6, 3.8), (-2.8, 3.3))
  content((0, 0), $0$, anchor: "north-east", padding: 0.12)
  line(..trace(orbit, -105deg, 105deg, samples: 120), stroke: (thickness: 1.4pt, dash: "dashed"))
  cetz.decorations.brace((-0.3, 0.05), (-0.3, q - 0.05), name: "latus")
  content("latus.content", $q$)
  vector((0, 0), orbit(52deg), label: $r$, at: 55%, anchor: "south-east", padding: 0.08)
  turn((0, 0), 0.65, 0deg, 52deg, label: $theta$, gap: 0.25)
  content((orbit(0deg).at(0) / 2, 0), $r_"min"$, anchor: "north", padding: 0.15)
})
