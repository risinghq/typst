// Parallel transport around an octant of a sphere
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": dashed, projection, trace, vector

#set page(width: auto, height: auto, margin: 4mm)

#let add(a, b) = a.zip(b).map(((p, q)) => p + q)
#let times(s, a) = a.map(c => s * c)
#let dot(a, b) = a.zip(b).map(((p, q)) => p * q).sum()
#let cross((a, b, c), (d, e, f)) = (b * f - c * e, c * d - a * f, a * e - b * d)

// Parallel transport along a great circle rotates a vector with the point, about
// the normal of the circle.
#let about(v, axis, angle) = add(
  add(times(calc.cos(angle), v), times(calc.sin(angle), cross(axis, v))),
  times(dot(axis, v) * (1 - calc.cos(angle)), axis),
)

#cetz.canvas(length: 3cm, {
  import cetz.draw: *

  let view = projection(45deg, 28deg)
  let corners = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
  let samples = 3
  let sides = range(3).map(i => {
    let (from, to) = (corners.at(i), corners.at(calc.rem(i + 1, 3)))
    let normal = cross(from, to)
    let length = calc.norm(..normal)
    (
      from: from,
      axis: times(1 / length, normal),
      // `calc.atan2` takes the x component first.
      angle: calc.atan2(dot(from, to), length),
    )
  })

  circle((0, 0), radius: 1, stroke: 0.6pt)
  line(..trace(a => view((calc.cos(a), calc.sin(a), 0)), -45deg, 135deg), stroke: 0.5pt + luma(120))
  line(..trace(a => view((calc.cos(a), calc.sin(a), 0)), 135deg, 315deg), stroke: dashed)
  for side in sides {
    line(
      ..trace(a => view(about(side.from, side.axis, a)), 0deg, side.angle),
      stroke: 1.3pt,
    )
  }

  let home = corners.first()
  let start = (0, 0, 1)
  let carried = start
  for side in sides {
    // the first sample of the first side is `start`, drawn here with the rest.
    for k in range(samples) {
      let along = side.angle * k / samples
      let point = about(side.from, side.axis, along)
      let tip = add(point, times(0.32, about(carried, side.axis, along)))
      vector(view(point), view(tip))
    }
    carried = about(carried, side.axis, side.angle)
  }
  let end = add(home, times(0.32, carried))
  set-style(stroke: (paint: rgb("#b03a2e")), mark: (fill: rgb("#b03a2e")))
  vector(view(home), view(end))
  set-style(stroke: (paint: black), mark: (fill: black))

  let turned = calc.acos(dot(start, carried))
  let swept(a, r) = view(add(home, add(times(r * calc.cos(a), start), times(r * calc.sin(a), carried))))
  line(..trace(a => swept(a, 0.17), 0deg, turned), stroke: 0.5pt)
  content(swept(turned / 2, 0.26), $alpha$)

  content(view(home), $A$, anchor: "north-east", padding: 0.07)
  content(view(corners.at(1)), $B$, anchor: "north-west", padding: 0.07)
  content(view(corners.at(2)), $N$, anchor: "north", padding: 0.09)
  content((0, -1.25), $display(alpha = "enclosed area" / R^2 = pi / 2)$)
})
