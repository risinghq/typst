// 1.38 A pendulum on a sliding support
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let support = (2.4, 0)
  let bob = hanging(support, 3, 40deg)
  let (x2, y2) = bob
  let dashed = (dash: "dashed", thickness: 0.6pt)
  let low = y2 - 0.7

  plane-axes((-0.5, 5.6), (-3.4, 1))
  line(support, (support.at(0), low - 0.3), stroke: dashed)
  line((x2, 0), (x2, low - 0.3), stroke: dashed)
  line(support, bob)
  cetz.angle.angle(support, (support.at(0), -1), bob, radius: 1, label: $theta$, label-radius: 70%)

  dimension((0, -0.6), (support.at(0), -0.6), $x_1$)
  dimension((0, y2), (x2 - 0.14, y2), $x_2$)
  vector((support.at(0), low), (x2, low))
  content(((support.at(0) + x2) / 2, low), $l sin theta$, anchor: "north", padding: 0.12)
  content((0, y2), $y_2$, anchor: "east", padding: 0.12)
  particle(support, label: $m_1$, anchor: "south-east", radius: 0.13)
  particle(bob, label: $m_2$, anchor: "west", radius: 0.13)
})
