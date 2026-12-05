// 2.9 Simple pendulum with amplitude theta zero
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let length = 3.6
  let (now, amplitude) = (33deg, 61deg)

  vector((0, -4.1), (0, 1.1), label: $y$, anchor: "east")
  vector(origin, (5.2, 0), label: $x$, anchor: "north")
  line(..trace(t => hanging(origin, length, t), 0deg, amplitude), stroke: dashed)
  for swing in (now, amplitude) {
    let bob = hanging(origin, length, swing)
    line(origin, bob, stroke: 1pt)
    particle(bob, radius: 0.22)
  }
  turn(origin, 1.35, -90deg, -90deg + now)
  turn(origin, 1.9, -90deg, -90deg + amplitude)
  content((0.4, -1.65), $theta$)
  content((1.65, -1.65), $theta_0$)
})
