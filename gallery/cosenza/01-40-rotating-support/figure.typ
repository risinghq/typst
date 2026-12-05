// 1.40 A pendulum whose support moves around a circle
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let a = 2
  let phi-angle = 52deg
  let support = (a * calc.cos(phi-angle), a * calc.sin(phi-angle))
  let bob = hanging(support, 4, 22deg)
  let below = (support.at(0), -0.4)

  plane-axes((-2.8, 3.8), (-3, 3.2))
  circle(origin, radius: a, stroke: 1.1pt)
  guides(bob, x: $x$, y: $y$)
  line(support, below, stroke: (dash: "dashed", thickness: 0.6pt))
  line(origin, support)
  line(support, bob, stroke: 1.1pt)
  content((origin, 55%, support), $a$, anchor: "south-east", padding: 0.08)
  cetz.angle.angle(origin, (1, 0), support, radius: 0.55, label: $phi$, label-radius: 150%)
  cetz.angle.angle(support, below, bob, radius: 1, label: $theta$, label-radius: 130%)
  content((support, 70%, bob), $l$, anchor: "west", padding: 0.12)
  arc(
    origin,
    radius: a + 0.35,
    start: 32deg,
    stop: 72deg,
    anchor: "origin",
    mark: (end: "stealth", fill: black, scale: 0.7),
  )
  content((38deg, a + 0.65), $omega$)
  particle(support, radius: 0.06)
  particle(bob, label: $m$, radius: 0.14)
})
