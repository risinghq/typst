// 3.29 Angle of the Laplace-Runge-Lenz vector
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic
#import "../../lib/runge-lenz.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, e) = (4, 0.6)
  let q = a * (1 - e * e)
  let swept = 118deg
  let p = conic(q, e, swept)
  let (x, y) = p
  let out = (x + 1.5 * calc.cos(swept), y + 1.5 * calc.sin(swept))
  let arc-color = rgb("#b0127a")

  line(..trace(t => conic(q, e, t), 0deg, 360deg, samples: 240), close: true, stroke: 1pt)
  line((-a * (1 + e), 0), (a * (1 - e), 0), stroke: 0.4pt + gray)
  particle((0, 0), radius: 0.07)

  vector((0, 0), p)
  content(((0, 0), 55%, p), $bold(r)$, anchor: "east", padding: 0.15)
  arrow-in(radial, p, out, label: $m k hat(bold(r))$, anchor: "south")
  arrow-in(lenz, p, (x + 2.1, y), label: $bold(A)$)
  arrow-in(lenz, (0, 0), (a * (1 - e) + 1.2, 0), label: $bold(A)$)
  particle(p, radius: 0.07)

  for center in ((0, 0), p) {
    arc(center, radius: 0.55, start: 0deg, stop: swept, anchor: "origin", stroke: 0.8pt + arc-color)
    let (cx, cy) = center
    content((cx + 0.7 * calc.cos(50deg), cy + 0.7 * calc.sin(50deg)), text(arc-color, $theta$), anchor: "south-west", padding: 0.02)
  }
})
