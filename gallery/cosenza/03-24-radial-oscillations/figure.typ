// 3.24 Radial oscillations about a circular orbit
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (mean, amplitude, lobes, crest) = (2.8, 0.42, 6, 10deg)
  let radius(angle) = mean + amplitude * calc.cos(lobes * (angle - crest))
  let at(angle, r) = (r * calc.cos(angle), r * calc.sin(angle))
  let trough = crest - 90deg

  circle((0, 0), radius: mean, stroke: dashed)
  line(..trace(t => at(t, radius(t)), 0deg, 360deg, samples: 240), close: true, stroke: 1pt)
  particle((0, 0), radius: 0.04)

  line((0, 0), at(118deg, mean), stroke: dotted)
  content(at(118deg, 0.55 * mean), $r_0$, anchor: "north-east", padding: 0.08)
  line((0, 0), at(crest, radius(crest)))
  content(at(crest, 0.55 * mean), $r_"max"$, anchor: "south", padding: 0.18)
  line((0, 0), at(trough, radius(trough)))
  content(at(trough, 0.55 * mean), $r_"min"$, anchor: "west", padding: 0.15)
})
