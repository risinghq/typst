// 3.4 Polar coordinates on the plane of motion, perpendicular to l
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique(angle: 22deg, depth: 1)
  let on(x, y) = view((x, y, 0))
  let (reach, width) = (2.6, 4.2)
  let body = (1.2, 2)
  let ahead = (0.1, 3.7)

  line(on(-reach, -width), on(reach, -width), on(reach, width), on(-reach, width), close: true)
  line(on(-reach, 0), on(0, 0))
  line(on(0, -width), on(0, 0))
  vector(on(0, 0), on(reach + 1.2, 0), label: $x$, anchor: "east")
  vector(on(0, 0), on(0, width + 1), label: $y$, anchor: "south")
  vector((0, 0), (0, 3.6), label: $bold(l)$, anchor: "east")
  line((-0.25, on(0.27, 0).at(1)), (-0.25, 0.25), (0, 0.35), stroke: 0.5pt)

  vector(on(0, 0), on(..body))
  content((on(0, 0), 62%, on(..body)), $bold(r)$, anchor: "south-west", padding: 0.08)
  line(on(body.at(0), -0.2), on(..body), stroke: dashed)
  line(on(..body), on(..ahead), stroke: dashed)
  vector(on(..body), (on(..body), 62%, on(..ahead)))
  content((on(..body), 55%, on(..ahead)), $bold(p)$, anchor: "north-west", padding: 0.1)
  particle(on(..body), radius: 0.07)
  content(on(..body), $mu$, anchor: "north", padding: 0.18)

  arc-through(on(1.1, 0), on(0.95, 0.65), on(0.62, 1.03), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.6))
  content(on(1.55, 0.7), $theta$, anchor: "north", padding: 0.02)
})
