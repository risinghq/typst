// 3.5 Coordinates of the motion of the reduced mass
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let body = (4, 0)
  let start = (0.9, -0.82)

  line((0.2, 1.25), (6.2, 1.25), (2.5, -1.5), (-3.5, -1.5), stroke: 1.2pt)
  vector((0, 0), (0, 2.8))
  content((0, 2.65), $bold(l)$, anchor: "west", padding: 0.15)

  let path = (paint: black, thickness: 1.2pt, dash: "dashed")
  bezier((-3.2, -0.55), body, (-0.8, -1.05), (4, -0.9), stroke: path)
  bezier(body, (-0.5, 0.9), (4, 0.65), (1.8, 0.95), stroke: path)
  line((-0.5, 0.9), (-0.8, 0.9), mark: (end: "stealth", fill: black))

  vector((0, 0), body)
  content((2.3, 0), $bold(r)(t)$, anchor: "south", padding: 0.12)
  vector((0, 0), start)
  content(((0, 0), 60%, start), $r_0$, anchor: "north-east", padding: 0.06)
  arc-through((1.25, 0), (1.18, -0.34), (0.88, -0.79), stroke: 0.6pt, mark: (start: "stealth", fill: black, scale: 0.6))
  content((1.45, -0.32), $theta$, anchor: "west", padding: 0.05)

  circle(body, radius: 0.14, fill: luma(165), stroke: 0.6pt)
  content(body, $mu$, anchor: "south-west", padding: 0.2)
})
