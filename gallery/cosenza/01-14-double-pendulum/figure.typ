// 1.14 Double pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let dashed = (dash: "dashed", thickness: 0.5pt)
  let first = (2.2, -2.7)
  let second = (5, -3.5)

  vector((-1.8, 0), (6.2, 0), label: $x$)
  vector((0, -4.4), (0, 1.5), label: $y$, anchor: "south")

  line((first.at(0), 0.7), first, (-1, first.at(1)), stroke: dashed)
  line((second.at(0), 1.2), second, (-1.8, second.at(1)), stroke: dashed)
  line(first, (first.at(0), -4.1), stroke: dashed)

  dimension((0, 0.45), (first.at(0), 0.45), $x_1$)
  dimension((0, 1.1), (second.at(0), 1.1), $x_2$)
  dimension((-0.5, 0), (-0.5, first.at(1)), $y_1$)
  dimension((-1.4, 0), (-1.4, second.at(1)), $y_2$)

  line((0, 0), first, second)
  circle(first, radius: 0.16, fill: black)
  circle(second, radius: 0.16, fill: black)
  content((rel: (0.15, 0.1), to: first), $m_1$, anchor: "south-west")
  content((rel: (0.2, -0.1), to: second), $m_2$, anchor: "north-west")
  content(((0, 0), 48%, first), $l_1$, anchor: "south-west", padding: 0.12)
  content((first, 55%, second), $l_2$, anchor: "south-west", padding: 0.12)

  let lean(from, to) = calc.atan2(to.at(0) - from.at(0), to.at(1) - from.at(1))
  arc((0, -0.8), start: -90deg, stop: lean((0, 0), first), radius: 0.8)
  content((-70deg, 1.15), $theta_1$)
  arc(
    (rel: (0, -0.45), to: first),
    start: -90deg,
    stop: lean(first, second),
    radius: 0.45,
  )
  content((rel: (0.46, -0.53), to: first), $theta_2$)
})
