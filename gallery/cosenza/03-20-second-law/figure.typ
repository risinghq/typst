// 3.20 Kepler's second law: equal areas in equal times
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": eccentric-anomaly

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, e) = (4.5, 0.6)
  let b = a * calc.sqrt(1 - e * e)
  let sun = (a * e, 0)
  // Positions with the ellipse centered at the origin, by time past perihelion.
  let at-time(mean) = {
    let anomaly = eccentric-anomaly(mean, e)
    (a * calc.cos(anomaly), b * calc.sin(anomaly))
  }
  let interval = 30deg

  circle((0, 0), radius: (a, b), stroke: 1pt)
  for middle in (-8deg, 86deg, 180deg) {
    let (from, to) = (middle - interval / 2, middle + interval / 2)
    line(sun, ..trace(at-time, from, to, samples: 32), close: true, fill: rgb("#9cc3e6"), stroke: 0.6pt)
    for end in (from, to) {
      particle(at-time(end), radius: 0.07)
    }
  }
  circle(sun, radius: 0.28, fill: rgb("#f5c518"), stroke: none)

  let label(at, body) = content(at, box(fill: rgb("#9cc3e6"), inset: 1pt, body))
  label((a * 0.78, -0.55), $A$)
  label((-0.1, b * 0.6), $A$)
  content((-a * 0.55, 0), $A$, anchor: "south", padding: 0.02)

  content((a + 0.35, -0.2), $t$, anchor: "west")
  content((a * 0.72, -b - 0.1), [faster], anchor: "north-west")
  content((-a - 0.3, 0), $t$, anchor: "east")
  content((-a * 0.8, -b - 0.1), [slower], anchor: "north-east")
  content((at-time(86deg).at(0), b + 0.3), $t$, anchor: "south")
})
