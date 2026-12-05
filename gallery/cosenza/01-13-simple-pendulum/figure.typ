// 1.13 Simple pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let length = 3.2
  let swing = 40deg
  let bob = (length * calc.sin(swing), -length * calc.cos(swing))

  vector((-0.5, 0), (4.2, 0), label: $x$)
  vector((0, -3.8), (0, 0.9), label: $y$, anchor: "south")
  arc((0, -length), start: -90deg, stop: 0deg, radius: length, stroke: (dash: "dotted"))

  line((0, 0), bob, stroke: 1pt)
  circle(bob, radius: 0.2, fill: black)
  content((rel: (0, -0.35), to: bob), $m$, anchor: "north-west")
  content(((0, 0), 52%, bob), $l$, anchor: "south-west", padding: 0.12)

  arc((0, -1), start: -90deg, delta: swing, radius: 1)
  content((-70deg, 1.4), $theta$)
})
