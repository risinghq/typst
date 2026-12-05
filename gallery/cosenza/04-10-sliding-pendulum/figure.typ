// 4.10 Pendulum with a horizontally sliding support
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/chain.typ": measure

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let support = (2.4, 0)
  let bob = hanging(support, 3.2, 34deg)
  let (x, y) = bob

  vector((0, -3.8), (0, 1.1), label: $y$, anchor: "south")
  vector((0, 0), (5.8, 0), label: $x$)
  line(support, hanging(support, 3.6, 0deg), stroke: dashed)
  line(support, bob, stroke: 1pt)
  measure(0, support.at(0), -0.65, $x_1$)
  measure(0, x - 0.17, y, $x_2$)
  line((x, 0), (x, y + 0.17), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.5))
  content((x, -1.1), $y_2$, anchor: "west", padding: 0.12)
  cetz.angle.angle(support, hanging(support, 1, 0deg), bob, radius: 1.35)
  content((2.78, -1.65), $theta$)
  content((support, 62%, bob), $l$, anchor: "south-west", padding: 0.08)
  particle(support, radius: 0.17)
  particle(bob, radius: 0.17)
  content(support, $m_1$, anchor: "south-west", padding: 0.18)
  content(bob, $m_2$, anchor: "north", padding: 0.3)
})
