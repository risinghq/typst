// The Kruskal diagram of the Schwarzschild solution
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": dashed, trace
#import "../../lib/schwarzschild.typ": kruskal

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  let side = 3
  let quadrants = ((1, 1), (-1, 1), (1, -1), (-1, -1))
  // a point inside the frame, mirrored into the quadrant given by two signs.
  let branch(points, (sx, st)) = {
    let inside = points.filter(((x, t)) => calc.abs(x) <= side and calc.abs(t) <= side)
    if inside.len() > 1 { line(..inside.map(((x, t)) => (sx * x, st * t)), stroke: 0.4pt + luma(130)) }
  }

  for r in (1.2, 2.8, 3.4, 4) {
    let curve = trace(t => kruskal(r, t), -12, 12, samples: 600)
    for signs in quadrants { branch(curve, signs) }
  }
  // constant t outside is a ray through the bifurcation point.
  for t in (-4, -2, 0, 2, 4) {
    let slope = calc.tanh(t / 4)
    line((0, 0), (side, side * slope), stroke: dashed + (paint: luma(170)))
    line((0, 0), (-side, side * slope), stroke: dashed + (paint: luma(170)))
  }

  for sign in (1, -1) {
    line((-side, -sign * side), (side, sign * side), stroke: 1.2pt)
    let reach = calc.sqrt(side * side - 1)
    zigzag(
      line(..trace(x => (x, sign * calc.sqrt(1 + x * x)), -reach, reach, samples: 120)),
      amplitude: 0.09,
      segment-length: 0.16,
      stroke: 0.7pt,
    )
  }

  line((-side - 0.3, 0), (side + 0.4, 0), mark: (end: ">", fill: black), stroke: 0.5pt)
  line((0, -side - 0.2), (0, side + 0.4), mark: (end: ">", fill: black), stroke: 0.5pt)
  content((side + 0.4, 0), $X$, anchor: "west", padding: 0.08)
  content((0, side + 0.4), $T$, anchor: "south", padding: 0.08)

  let tag(at, body, anchor: "center") = content(
    at,
    box(fill: white, inset: 2pt, body),
    anchor: anchor,
  )
  tag((2.1, 0.45), [I])
  tag((0.25, 0.68), [II])
  tag((-2.1, 0.45), [III])
  tag((0.25, -0.68), [IV])
  tag((side, side), $r = 2 M$, anchor: "south-west")
  tag((1.7, 2.45), $r = 0$, anchor: "center")
  tag((-1.7, -2.45), $r = 0$, anchor: "center")
})
