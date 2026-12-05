// 5.23 The torque points along the change of angular momentum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (rx, ry) = (2.3, 0.75)
#let on-ring(angle) = (rx * calc.cos(angle), ry * calc.sin(angle))

#cetz.canvas({
  import cetz.draw: *
  let apex = (0.2, -3.8)
  let now = on-ring(188deg)
  let later = on-ring(262deg)

  circle((0, 0), radius: (rx, ry), stroke: (dash: "dashed", thickness: 0.8pt))
  for angle in (90deg, -22deg) {
    mark(on-ring(angle), on-ring(angle + 8deg), symbol: "stealth", fill: black)
  }
  vector(apex, now)
  content((apex, 62%, now), $bold(l)(t)$, anchor: "east", padding: 0.12)
  vector(apex, later)
  content((apex, 55%, later), $bold(l)(t + d t)$, anchor: "west", padding: 0.12)
  line(now, later, stroke: red + 1.8pt, mark: (end: "stealth", fill: red))
  content((now, 55%, later), $d bold(l)$, anchor: "south-west", padding: 0.08)
})
