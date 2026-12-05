// 5.22 A top whose lowest point is fixed
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": beside, cone, swirl

#set page(width: auto, height: auto, margin: 4mm)

#let magenta = rgb("#b3165f")
#let x3 = (-2.5, 3.6)

#cetz.canvas({
  import cetz.draw: *
  let axis(tip, paint, label, anchor) = {
    line((0, 0), tip, stroke: paint + 0.8pt, mark: (end: "stealth", fill: paint))
    content(tip, label, anchor: anchor, padding: 0.1)
  }
  let weight(point, drop) = {
    vector(point, (rel: (0, -drop), to: point))
    content((rel: (0, -drop), to: point), $m g$, anchor: "south-east", padding: 0.08)
  }
  let centre = beside(x3)(1.7, 0)

  group({
    line((-2.8, -0.08), (3, -0.08), stroke: luma(150) + 3pt)
    line((-2.8, 0), (3, 0), stroke: 1pt)
    cone(x3, 2.7, 0.8, 0.3, paint: gradient.linear(luma(120), luma(235)))
    axis((0, 5.1), black, $z$, "south")
    axis(x3, magenta, $x_3$, "south-east")
    let height = x3.at(1)
    circle((0, height), radius: (-x3.at(0), 0.42), stroke: (paint: magenta, dash: "dashed", thickness: 0.7pt))
    mark((0.45, height - 0.42), (0.75, height - 0.42), symbol: "stealth", fill: magenta, stroke: magenta)
    mark((-0.35, height + 0.42), (-0.65, height + 0.42), symbol: "stealth", fill: magenta, stroke: magenta)
    swirl(x3, 3.4, 0.45, 0.18)
    line((0, 0), centre, stroke: 1.6pt, mark: (end: "stealth", fill: black))
    content((rel: (0.45, -0.65), to: centre), $bold(d)$, anchor: "west", padding: 0.08)
    circle(centre, radius: 0.07, fill: black)
    content(centre, text(0.8em)[cm], anchor: "south-west", padding: 0.12)
    weight(centre, 1.2)
    content((0, 0), $O$, anchor: "south-west", padding: 0.14)
  })

  group({
    set-origin((8.2, 0))
    line(
      ..range(49).map(i => beside((3.6, 2.4))(2.9 * calc.cos(i * 7.5deg), 1.0 * calc.sin(i * 7.5deg))),
      fill: luma(245),
      stroke: 0.6pt,
    )
    cone(x3, 2.4, 0.65, 0.26)
    axis((0, 4.5), luma(90), $z$, "south")
    axis((4.1, 0), luma(90), $y$, "west")
    axis((-1.8, -2.6), luma(90), $x$, "north-east")
    axis((3.2, -1.15), magenta, $x_1$, "north-west")
    axis((3.7, 2.45), magenta, $x_2$, "west")
    axis(x3, magenta, $x_3$, "south-east")

    let node = (0.75, -2.7)
    line((0, 0), node, stroke: dashed)
    content(node, $N$, anchor: "north", padding: 0.1)
    let (from-x, from-node, from-x1) = (
      calc.atan2(-1.8, -2.6),
      calc.atan2(node.at(0), node.at(1)),
      calc.atan2(3.2, -1.15),
    )
    turn((0, 0), 1.35, from-x, from-node, label: $phi$, gap: 0.35)
    turn((0, 0), 1.65, from-node, from-x1, label: $psi$, gap: 0.3)
    turn((0, 0), 3.1, 90deg, calc.atan2(x3.at(0), x3.at(1)), label: $theta$, at: 45%, gap: 0.3)

    arc((0, 3.85), start: 200deg, stop: 340deg, radius: (0.55, 0.18), anchor: "origin", stroke: 0.6pt, mark: (end: "stealth", fill: black))
    content((-0.35, 3.95), $dot(phi)$, anchor: "south-east", padding: 0.08)
    swirl(x3, 3.75, 0.45, 0.18)
    content(beside(x3)(3.7, -0.55), $dot(psi)$, anchor: "north-east", padding: 0.06)
    swirl(node, 2.15, 0.42, 0.16)
    content(beside(node)(2.2, -0.55), $dot(theta)$, anchor: "west", padding: 0.08)

    let centre = beside(x3)(1.45, 0)
    circle(centre, radius: 0.07, fill: black)
    weight(centre, 1.2)
    content((-0.4, -0.1), $O$)
  })
})
