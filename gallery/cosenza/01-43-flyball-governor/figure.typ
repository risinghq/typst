// 1.43 A flyball governor
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let a = 2.6
  let swing = 45deg
  let right = hanging(origin, a, swing)
  let left = hanging(origin, a, -swing)
  let low = (0, 2 * right.at(1))

  // The horizontal plane through `O`.
  line((-2.4, 0), (3.9, 0), (2.5, -1.3), (-3.8, -1.3), close: true, stroke: 0.5pt + luma(120))
  vector(origin, (3.9, 0), label: $x$, anchor: "south")
  vector(origin, (-2.8, -0.95), label: $z$, anchor: "south-east")
  vector(origin, (0, 1.8), label: $y$, anchor: "south")
  line(origin, low, stroke: (dash: "dashed", thickness: 1pt))
  line(low, (rel: (0, -1.5), to: low), stroke: 1.2pt)
  line(origin, right, low, left, close: true, stroke: 1.4pt)

  for (from, to, side) in (
    (origin, left, "south-east"),
    (origin, right, "south-west"),
    (left, low, "north-east"),
    (right, low, "north-west"),
  ) {
    content((from, 55%, to), $a$, anchor: side, padding: 0.1)
  }
  cetz.angle.angle(origin, (0, -1), right, radius: 1, label: $theta$, label-radius: 70%)
  content(origin, $O$, anchor: "south-east", padding: 0.12)
  spin((0, 0.9), 0.8, label: $omega$)
  spin((0, low.at(1) - 0.95), 0.8)
  particle(left, label: $m_1$, anchor: "east", radius: 0.16)
  particle(right, label: $m_1$, radius: 0.16)
  particle(low, label: $m_2$, anchor: "north-east", radius: 0.16)
})
