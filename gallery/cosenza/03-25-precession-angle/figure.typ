// 3.25 Precession angle over one radial period
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": rosette

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (outer, inner, period) = (3.8, 1.15, 290deg)
  let e = (outer - inner) / (outer + inner)
  let orbit(angle) = rosette(outer * (1 - e), e, 360deg / period, angle)
  let at(angle, r) = (angle, r)
  let shift = period - 360deg

  circle((0, 0), radius: outer)
  circle((0, 0), radius: inner)
  line(..trace(orbit, 0deg, 3 * period, samples: 480), stroke: 1.4pt)
  for angle in (62deg, 232deg, 352deg, 515deg, 640deg, 800deg) {
    line(orbit(angle - 3deg), orbit(angle + 3deg), stroke: none, mark: (end: "straight", stroke: 1.2pt, scale: 1.4))
  }

  for angle in (0deg, shift) {
    line((0, 0), at(angle, outer + 0.8), stroke: dashed)
  }
  arc(
    (0, 0),
    radius: outer + 0.45,
    start: shift,
    stop: 0deg,
    anchor: "origin",
    stroke: 0.6pt,
    mark: (symbol: "straight", scale: 0.8),
  )
  content(at(shift / 2, outer + 0.55), $Delta theta$, anchor: "north-west", padding: 0.08)

  line((0, 0), at(168deg, inner))
  content(at(168deg, inner), $r_"min"$, anchor: "south-east", padding: 0.08)
  line((0, 0), at(218deg, outer))
  content(at(218deg, outer), $r_"max"$, anchor: "north-east", padding: 0.1)
})
