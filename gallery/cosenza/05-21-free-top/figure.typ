// 5.21 Rotation of a free top
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": beside, section, swirl

#set page(width: auto, height: auto, margin: 4mm)

#let (magenta, green) = (rgb("#b3165f"), rgb("#1d8a34"))
#let x3 = (-2.4, 3.6)
#let omega = (-1.5, 4.9)

#cetz.canvas({
  import cetz.draw: *
  let place = beside(x3)
  // A dashed circle around the vertical, with its sense of travel in front and
  // behind.
  let precession(height, rx, ry, paint) = {
    circle((0, height), radius: (rx, ry), stroke: (paint: paint, dash: "dashed", thickness: 0.7pt))
    mark((0.45, height - ry), (0.75, height - ry), symbol: "stealth", fill: paint, stroke: paint)
    mark((-0.35, height + ry), (-0.65, height + ry), symbol: "stealth", fill: paint, stroke: paint)
  }
  let axis(tip, paint) = line((0, 0), tip, stroke: paint + 0.8pt, mark: (end: "stealth", fill: paint))

  circle((0, 0), radius: (3, 0.85), fill: luma(220), stroke: 0.6pt)
  line(..section(x3, 0, 3, 0.8), fill: luma(248), stroke: 0.6pt)
  line(place(-1.8, 0), place(1.4, -0.85), place(1.4, 0.85), close: true, fill: white, stroke: 1pt)
  line(..section(x3, 1.4, 0.85, 0.32), fill: white, stroke: 1pt)

  axis(x3, magenta)
  content(x3, $x_3$, anchor: "south-east", padding: 0.08)
  axis((4.2, 2.8), magenta)
  content((4.2, 2.8), $x_2$, anchor: "west", padding: 0.1)
  axis((3.3, -1.7), magenta)
  content((3.3, -1.7), $x_1$, anchor: "north-west", padding: 0.08)
  axis(omega, green)
  content(omega, $bold(Omega)$, anchor: "south-east", padding: 0.12)
  vector((0, 0), (0, 5.7))
  content((0, 5.7), $bold(l)$, anchor: "south", padding: 0.1)
  content((0, 5.35), $z$, anchor: "west", padding: 0.1)

  precession(x3.at(1), -x3.at(0), 0.42, magenta)
  precession(omega.at(1), -omega.at(0), 0.26, green)
  content((1.2, 3.0), $dot(phi)$, anchor: "north", padding: 0.12)
  turn((0, 0), 2.45, 90deg, calc.atan2(x3.at(0), x3.at(1)), label: $theta$, at: 78%, gap: 0.3)
  swirl(x3, 3.1, 0.5, 0.2)
  content(place(3.1, -0.62), $dot(psi)$, anchor: "north-east", padding: 0.08)
})
