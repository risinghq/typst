// 4.2 Small oscillations of a particle on a cone
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let apex = (0, 0)
  let (rim, height) = (1.9, 3.2)
  let orbit-height = 2.1
  let radius = rim * orbit-height / height
  let foot = (radius, -0.6)

  line((-2.2, 1.7), (4.6, 1.7), (2, -1.6), (-4.8, -1.6), close: true)
  vector(apex, (0, 4.4), label: $z$, anchor: "east")
  line((-2.6, 0), apex)
  vector(apex, (2.8, 0), label: $y$, anchor: "south")
  line(apex, (0.9, 0.9))
  vector(apex, (-1.35, -1.35), label: $x$, anchor: "south-east")
  line((-rim, height), apex, (rim, height))
  circle((0, height), radius: (rim, 0.35))
  circle((0, orbit-height), radius: (radius, 0.22), stroke: dashed)
  line((0, orbit-height), (radius, orbit-height), stroke: 0.9pt)
  content((radius / 2, orbit-height + 0.2), $r_0$, anchor: "south", padding: 0.08)
  particle((radius, orbit-height))
  line((radius, orbit-height), foot, apex, stroke: dashed)
  // From the right generator round to the z axis.
  arc(apex, radius: 0.9, start: calc.atan2(rim, height), stop: 90deg, anchor: "origin")
  content((0.22, 1.12), $alpha$)
  arc(apex, radius: 0.55, start: 225deg, stop: 360deg + calc.atan2(..foot), anchor: "origin")
  content((0.18, -0.85), $theta$)
})
