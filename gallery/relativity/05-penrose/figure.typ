// The Penrose diagram of the extended Schwarzschild solution
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": trace
#import "../../lib/schwarzschild.typ": kruskal, penrose

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 1.7cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  let half = calc.pi / 2
  let corners = ((half, half), (2 * half, 0), (half, -half), (-half, -half), (-2 * half, 0), (-half, half))

  for r in (1.2, 2.4, 3.4, 5) {
    // times far enough that every curve reaches its corners.
    let curve = trace(t => kruskal(r, t), -40, 40, samples: 400)
    for (sx, st) in ((1, 1), (-1, 1), (1, -1), (-1, -1)) {
      line(..curve.map(((x, t)) => penrose((sx * x, st * t))), stroke: 0.4pt + luma(130))
    }
  }

  line((-half, -half), (half, half), stroke: 1.2pt)
  line((-half, half), (half, -half), stroke: 1.2pt)
  for edge in ((0, 1, 2), (3, 4, 5)) {
    line(..edge.map(i => corners.at(i)))
  }
  for t in (half, -half) {
    zigzag(line((-half, t), (half, t)), amplitude: 0.1, segment-length: 0.17, stroke: 0.7pt)
  }
  for corner in corners {
    circle(corner, radius: 0.04, fill: white)
  }

  content((1.9, 0), box(fill: white, inset: 2pt)[I])
  content((0.3, 1.05), box(fill: white, inset: 2pt)[II])
  content((-1.9, 0), box(fill: white, inset: 2pt)[III])
  content((0.3, -1.05), box(fill: white, inset: 2pt)[IV])
  content((0, half), $r = 0$, anchor: "south", padding: 0.14)
  content((0, -half), $r = 0$, anchor: "north", padding: 0.14)
  // `facing` is the side of each label that faces the diagram.
  for (sign, facing) in ((1, "west"), (-1, "east")) {
    content((sign * 3 * half / 2, half / 2), $cal(I)^+$, anchor: "south-" + facing, padding: 0.08)
    content((sign * 3 * half / 2, -half / 2), $cal(I)^-$, anchor: "north-" + facing, padding: 0.08)
    content((sign * 2 * half, 0), $i^0$, anchor: facing, padding: 0.12)
    content((sign * half, half), $i^+$, anchor: "south-" + facing, padding: 0.08)
    content((sign * half, -half), $i^-$, anchor: "north-" + facing, padding: 0.08)
  }
  content((-0.75, 0.75), box(fill: white, inset: 2pt, $r = 2 M$), angle: -45deg)
})
