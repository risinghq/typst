// 1.37 A double pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let first = hanging(origin, 3, 38deg)
  let second = hanging(first, 2.6, 72deg)
  let below = (rel: (0, -1.2), to: first)

  plane-axes((-0.5, 5.4), (-4, 0.9))
  guides(first, x: $x_1$, y: $y_1$)
  guides(second, x: $x_2$, y: $y_2$)
  line(first, below, stroke: (dash: "dotted", thickness: 0.7pt))
  line(origin, first, second)
  cetz.angle.angle(origin, (0, -1), first, radius: 0.9, label: $theta_1$, label-radius: 70%)
  cetz.angle.angle(first, below, second, radius: 0.9, label: $theta_2$, label-radius: 65%)
  content((origin, 55%, first), $l_1$, anchor: "south-west", padding: 0.08)
  content((first, 55%, second), $l_2$, anchor: "south-west", padding: 0.05)
  particle(first, label: $m_1$, anchor: "south-west", radius: 0.13)
  particle(second, label: $m_2$, anchor: "north-west", radius: 0.13)
})
