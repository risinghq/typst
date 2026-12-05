// 3.27 Closed orbit with a precession angle of a third of a turn
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": rosette

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (outer, inner, mean, apocenter) = (3.8, 1.1, 2.4, 30deg)
  let e = (outer - inner) / (outer + inner)
  let orbit(angle) = rosette(outer * (1 - e), e, 3, angle, apocenter: apocenter)
  let at(angle, r) = (angle, r)

  circle((0, 0), radius: outer, stroke: dashed)
  circle((0, 0), radius: inner, stroke: dashed)
  circle((0, 0), radius: mean, stroke: 0.5pt)
  line(..trace(orbit, 0deg, 360deg, samples: 360), close: true, stroke: 1.4pt)

  line((0, 0), at(apocenter, outer + 0.8))
  content(at(apocenter, outer + 0.8), $r_"max"$, anchor: "south-west", padding: 0.08)
  line((0, 0), at(-36deg, mean))
  content(at(-36deg, mean * 0.65), $r_0$, anchor: "south-west", padding: 0.06)
  line((0, 0), at(180deg, inner))
  content(at(180deg, inner / 2), $r_"min"$, anchor: "south", padding: 0.12)

  line((0, -outer), (0, -outer - 0.7))
  arc(
    (0, 0),
    radius: outer + 0.45,
    start: apocenter - 120deg,
    stop: apocenter,
    anchor: "origin",
    stroke: 0.6pt,
    mark: (symbol: "straight", scale: 0.8),
  )
  content(at(-32deg, outer + 0.55), $Delta theta$, anchor: "north-west", padding: 0.06)
})
