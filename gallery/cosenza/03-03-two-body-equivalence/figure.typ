// 3.3 Equivalence of the two-body problem with one particle
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (first, second) = ((1.4, 2), (4.4, 0.7))
  let center = first.zip(second).map(((a, b)) => a + 0.35 * (b - a))

  vector((0, 0), first, label: $bold(r)_1$, at: 55%, anchor: "east")
  vector((0, 0), second, label: $bold(r)_2$, at: 55%, anchor: "north")
  vector(first, second, label: $bold(r)(t)$, at: 62%, anchor: "south-west")
  particle((0, 0), label: $0$, anchor: "north-east", radius: 0.06)
  particle(first, label: $m_1$, anchor: "south-east")
  particle(second, label: $m_2$, anchor: "west")
  let (x, y) = center
  line((x - 0.1, y - 0.1), (x + 0.1, y + 0.1), stroke: 0.6pt)
  line((x - 0.1, y + 0.1), (x + 0.1, y - 0.1), stroke: 0.6pt)
  content(center, [CM], anchor: "south-west", padding: 0.14)

  merge-path(
    close: true,
    fill: gradient.linear(luma(90), luma(215)),
    stroke: none,
    line((5.7, 0.9), (6.5, 0.9), (6.5, 0.5), (7.2, 1.2), (6.5, 1.9), (6.5, 1.5), (5.7, 1.5)),
  )

  let origin = (8, 2.2)
  let body = (10.4, 0.8)
  vector(origin, body, label: $bold(r)(t)$, at: 55%, anchor: "south-west")
  particle(origin, label: $0'$, anchor: "south", radius: 0.09)
  particle(body, radius: 0.09)
  content(body, $mu$, anchor: "north-west", padding: 0.18)
  let head = (end: "straight", stroke: 0.8pt, scale: 1.2)
  bezier((8.9, -0.2), body, (9.6, -0.1), (10.1, 0.5))
  bezier(body, (11.4, 2.3), (10.9, 1.3), (10.2, 2.3))
  line((9.45, -0.04), (9.6, 0.03), stroke: none, mark: head)
  line((10.9, 2.17), (11.1, 2.24), stroke: none, mark: head)
})
