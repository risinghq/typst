// 3.7 Radial and angular motion
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": rosette

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (outer, inner, apocenter) = (3.6, 1.1, 210deg)
  let e = (outer - inner) / (outer + inner)
  let orbit(angle) = rosette(outer * (1 - e), e, 0.75, angle, apocenter: apocenter)

  circle((0, 0), radius: outer, stroke: dashed)
  line(..trace(orbit, 165deg, 1118deg, samples: 420), stroke: 1.1pt)
  for angle in (180deg, 262deg, 640deg, 720deg, 940deg) {
    line(orbit(angle - 3deg), orbit(angle + 3deg), stroke: none, mark: (end: "straight", stroke: 1.1pt, scale: 1.4))
  }
  line(orbit(1112deg), orbit(1118deg), stroke: 1.1pt, mark: (end: "straight", scale: 1.4))

  line((0, 0), (0, outer))
  content((0, 0.72 * outer), $r_"max"$, anchor: "east", padding: 0.1)
  line((0, 0), (apocenter, inner))
  content((apocenter, 0.5 * inner), $r_"min"$, anchor: "north-west", padding: 0.04)

  arc(
    (0, 0),
    radius: outer + 0.4,
    start: -52deg,
    stop: -28deg,
    anchor: "origin",
    stroke: 1pt,
    mark: (end: "stealth", fill: black),
  )
  content((-40deg, outer + 0.55), align(center)[$theta$ always\ increases], anchor: "north-west", padding: 0.05)
})
