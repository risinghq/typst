// 4.5 Double pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let top = (0, 0)
  let first = hanging(top, 3, 40deg)
  let second = hanging(first, 2.7, 74deg)

  vector((0, -4.6), (0, 0.9), label: $y$, anchor: "east")
  vector(top, (4.8, 0), label: $x$, anchor: "south")
  line(first, hanging(first, 1.4, 0deg), stroke: dashed)
  line(top, first, second, stroke: 1pt)
  cetz.angle.angle(top, (0, -1), first, radius: 0.9)
  content((0.4, -1.2), $theta_1$)
  cetz.angle.angle(first, hanging(first, 1, 0deg), second, radius: 0.8)
  content((rel: (0.55, -0.98), to: first), $theta_2$)
  content((top, 55%, first), $l_1$, anchor: "south-west", padding: 0.1)
  content((first, 55%, second), $l_2$, anchor: "south-west", padding: 0.1)
  particle(first, radius: 0.2)
  particle(second, radius: 0.2)
  content(first, $m_1$, anchor: "south-west", padding: 0.22)
  content(second, $m_2$, anchor: "west", padding: 0.35)
})
