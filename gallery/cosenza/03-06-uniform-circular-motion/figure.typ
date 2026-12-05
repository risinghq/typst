// 3.6 Uniform circular motion
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (wide, tall, angle) = (4.2, 1.05, -52deg)
  let m = (wide * calc.cos(angle), tall * calc.sin(angle))
  let (x, y) = m
  let tangent = (-wide * calc.sin(angle), tall * calc.cos(angle))
  let along(vector, length) = {
    let (dx, dy) = vector
    let norm = calc.sqrt(dx * dx + dy * dy)
    (dx / norm * length, dy / norm * length)
  }
  let (ux, uy) = along(tangent, 0.34)
  let (ix, iy) = along((-x, -y), 0.46)
  let tip = (x + along(tangent, 2.4).at(0), y + along(tangent, 2.4).at(1))

  circle((0, 0), radius: (wide, tall), stroke: 1.2pt)
  vector((0, 0), (0, 2.8))
  spin((0, 1.7), 0.4, label: $omega$)

  vector((0, 0), m)
  content(((0, 0), 55%, m), $r$, anchor: "north-east", padding: 0.1)
  vector(m, tip, label: $bold(v)$, anchor: "south")
  line((x + ix, y + iy), (x + ix + ux, y + iy + uy), (x + ux, y + uy), stroke: 0.5pt)
  circle(m, radius: 0.16, fill: luma(130), stroke: 0.6pt)
  content(m, $m$, anchor: "north", padding: 0.28)
})
