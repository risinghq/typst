// 5.32 Rotation of the angular velocity in the fixed and in the body frame
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": beside, section

#set page(width: auto, height: auto, margin: 4mm)

#let omega = (1.7, 3.4)
#let x3 = (3, 2.9)

#cetz.canvas({
  import cetz.draw: *
  let axis(tip, label, anchor) = {
    line((0, 0), tip, stroke: luma(90) + 0.7pt)
    content(tip, label, anchor: anchor, padding: 0.1)
  }
  // The angle between Omega and each cone axis gives the two half-openings,
  // so the cones touch along Omega.
  let reach = calc.sqrt(omega.map(c => c * c).sum())
  let solid(direction, paint) = {
    let length = calc.sqrt(direction.map(c => c * c).sum())
    let along = (omega.at(0) * direction.at(0) + omega.at(1) * direction.at(1)) / length
    let wide = calc.sqrt(reach * reach - along * along)
    let place = beside(direction)
    line(
      (0, 0),
      ..section(direction, along, wide, 0.32 * wide, from: -180deg, to: 0deg),
      close: true,
      fill: gradient.linear(paint.darken(20%), white, paint.darken(35%)),
      stroke: luma(120) + 0.5pt,
    )
    line(..section(direction, along, wide, 0.32 * wide), close: true, fill: paint, stroke: luma(120) + 0.5pt)
  }
  solid(x3, luma(215))
  solid((0, 1), luma(190))

  axis((-2.6, -1.5), $x$, "north-east")
  axis((4.6, -0.15), $y$, "west")
  axis((0, 3.4), [], "south")
  axis((-2.7, 2.2), $x_2$, "east")
  axis((2.3, 0.35), $x_1$, "west")
  axis((4.2, 4.06), $x_3$, "south-west")

  line((0, 3.4), (0, 4.9), stroke: 1.6pt, mark: (end: "stealth", fill: black))
  content((0, 4.9), $z$, anchor: "south", padding: 0.1)
  content((0, 4.4), $bold(l)$, anchor: "east", padding: 0.15)
  vector((0, 0), (2.35, 4.7), label: $bold(Omega)$, anchor: "south")
  for (direction, along) in (((0, 1), 3.4), (x3, 3.5)) {
    line(..section(direction, along, 0.5, 0.18, from: 230deg, to: 340deg), stroke: 0.8pt, mark: (end: "stealth", fill: black))
  }
})
