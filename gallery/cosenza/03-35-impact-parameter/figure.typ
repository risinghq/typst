// 3.35 The impact parameter
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let particle-at = (5, 2.4)
  let (x, y) = particle-at
  let angle = calc.atan2(x, y)

  line((0, 0), (x, 0), particle-at, stroke: 1.2pt)
  line((0, 0), particle-at, stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.9))
  vector(particle-at, (rel: (1.7, 1.7 * y / x), to: particle-at))
  line((x, y), (x + 1.9, y), stroke: 0.6pt)
  vector((x, y), (x - 1.6, y))
  content((x - 0.35, y), $bold(v)_0$, anchor: "south", padding: 0.12)
  for origin in ((0, 0), particle-at) {
    turn(origin, 1, 0deg, angle)
    content((rel: (angle / 2, 1.25), to: origin), $alpha$)
  }
  content(((0, 0), 52%, particle-at), $r$, anchor: "south-east", padding: 0.1)
  content((x, y / 2), $b = r sin alpha$, anchor: "west", padding: 0.15)
  content((0, 0), $f$, anchor: "north", padding: 0.12)
})
