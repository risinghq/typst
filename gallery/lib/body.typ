// A rigid body of no particular shape and the coordinate frames drawn on it.
#import "@preview/cetz:0.5.3"

// A smooth closed outline through `points`.
#let lump(points, paint: none) = {
  import cetz.draw: *
  merge-path(close: true, stroke: 0.6pt, fill: paint, catmull(..points, points.first(), tension: 0.5))
}

// Thick axes from `origin`, one for each `(tip, label, anchor)`.
#let triad(origin, ..axes) = {
  import cetz.draw: *
  for (tip, label, anchor) in axes.pos() {
    line(origin, tip, stroke: 1.5pt, mark: (end: "stealth", fill: black, scale: 0.8))
    content(tip, label, anchor: anchor, padding: 0.1)
  }
}

// The principal axes of a body of revolution about x3, with x1 towards the
// viewer.
#let principal-axes(out: (-2.8, -1.5), right: 3.6, up: 3.2) = triad(
  (0, 0),
  (out, $x_1$, "east"),
  ((right, 0), $x_2$, "north"),
  ((0, up), $x_3$, "east"),
)

// An upright cylinder of height `2 * half` centred on the origin.
#let cylinder(rx, ry, half, cap: none) = {
  import cetz.draw: *
  let base = (0, -half)
  arc(base, start: 180deg, stop: 360deg, radius: (rx, ry), anchor: "origin")
  arc(base, start: 0deg, stop: 180deg, radius: (rx, ry), anchor: "origin", stroke: (dash: "dashed", thickness: 0.5pt))
  line((-rx, -half), (-rx, half))
  line((rx, -half), (rx, half))
  circle((0, half), radius: (rx, ry), fill: cap)
}

// The size of a body between two points, with an arrow head at each end.
#let extent(from, to) = {
  import cetz.draw: *
  line(from, to, stroke: 0.7pt, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.7))
}

// The map to a point `along` the page direction `axis` from the origin and
// `aside` from it, to the right of that direction.
#let beside(axis) = {
  let length = calc.sqrt(axis.map(c => c * c).sum())
  let (u, v) = axis.map(c => c / length)
  (along, aside) => (along * u + aside * v, along * v - aside * u)
}

// The ellipse around `axis` at `along`, seen almost edge on, or the part of it
// between the angles `from` and `to`.
#let section(axis, along, wide, deep, from: 0deg, to: 360deg) = range(49).map(i => {
  let a = from + (to - from) * (i / 48)
  beside(axis)(along + deep * calc.sin(a), wide * calc.cos(a))
})

// A cone with its apex at the origin that opens along `axis` to a face `length`
// away.
#let cone(axis, length, wide, deep, paint: white) = {
  import cetz.draw: *
  let place = beside(axis)
  line((0, 0), place(length, -wide), place(length, wide), close: true, fill: paint, stroke: 0.9pt)
  line(..section(axis, length, wide, deep), close: true, fill: white, stroke: 0.9pt)
}

// An arrow that circles `axis` at `along`.
#let swirl(axis, along, wide, deep) = {
  import cetz.draw: *
  line(..section(axis, along, wide, deep, from: 200deg, to: 340deg), stroke: 0.6pt, mark: (end: "stealth", fill: black))
}

// The laboratory frame of the figures that place a body in it.
#let laboratory() = {
  import cetz.draw: *
  triad(
    (0, 0),
    ((0, 4.4), $z$, "east"),
    ((4.8, 0), $y$, "north"),
    ((-3.2, -1.7), $x$, "south"),
  )
  content((0, 0), $O$, anchor: "north", padding: 0.12)
}

// The body that sits in the laboratory frame, with its centre of mass at `cm`.
#let body-in-laboratory = (
  (1.55, 3.2),
  (1.75, 4.15),
  (2.5, 4.45),
  (3.2, 4.4),
  (4.0, 4.3),
  (4.25, 3.6),
  (4.15, 2.4),
  (3.7, 1.55),
  (2.9, 1.2),
  (2.15, 1.35),
  (2.0, 1.9),
  (1.65, 2.35),
)
#let cm = (3.0, 2.1)
#let body-axes = (
  ((2.25, 0.5), $x_1$, "north-west"),
  ((4.8, 3.2), $x_2$, "west"),
  ((1.75, 3.9), $x_3$, "east"),
)
