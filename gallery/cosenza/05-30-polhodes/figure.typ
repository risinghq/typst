// 5.30 Motion of the angular momentum of a free asymmetric body, seen from it
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/euler.typ": scaled, viewer

#set page(width: auto, height: auto, margin: 4mm)

// The semi-axes sqrt(2 E I) of the energy ellipsoid along x1, x2 and x3.
#let (a1, a2, a3) = (1.9, 2.5, 4.0)
#let (azimuth, elevation) = (14deg, 18deg)
#let view = viewer(azimuth: azimuth, elevation: elevation)
// x3 runs to the right, x1 up and x2 towards the viewer.
#let place((l1, l2, l3)) = view((l2, l3, l1))
#let front((l1, l2, l3)) = (
  l2 / (a2 * a2) * calc.cos(elevation) * calc.cos(azimuth)
    + l3 / (a3 * a3) * calc.cos(elevation) * calc.sin(azimuth)
    + l1 / (a1 * a1) * calc.sin(elevation)
) > 0

// The curve where the sphere of radius `size` cuts the ellipsoid, around x1
// (`axis` 0) or around x3 (`axis` 2), on the side `side`.
#let polhode(size, axis, side) = {
  let semi = (a1, a2, a3)
  let (first, second) = if axis == 0 { (1, 2) } else { (0, 1) }
  let weight(i) = 1 / calc.pow(semi.at(i), 2) - 1 / calc.pow(semi.at(axis), 2)
  let rest = 1 - size * size / calc.pow(semi.at(axis), 2)
  range(181).map(k => {
    let point = (0, 0, 0)
    point.at(first) = calc.sqrt(rest / weight(first)) * calc.cos(k * 2deg)
    point.at(second) = calc.sqrt(rest / weight(second)) * calc.sin(k * 2deg)
    let taken = calc.pow(point.at(first), 2) + calc.pow(point.at(second), 2)
    point.at(axis) = side * calc.sqrt(size * size - taken)
    point
  })
}

// A section of the ellipsoid by the plane where component `zero` vanishes.
#let equator(zero) = range(181).map(k => {
  let point = (0, 0, 0)
  let (first, second) = range(3).filter(i => i != zero)
  point.at(first) = (a1, a2, a3).at(first) * calc.cos(k * 2deg)
  point.at(second) = (a1, a2, a3).at(second) * calc.sin(k * 2deg)
  point
})

#cetz.canvas({
  import cetz.draw: *

  let curve(points, width) = {
    for i in range(points.len() - 1) {
      let (p, q) = (points.at(i), points.at(i + 1))
      if front(p) {
        line(place(p), place(q), stroke: (thickness: width, cap: "round"))
      } else if calc.rem(i, 4) < 2 {
        line(place(p), place(q), stroke: luma(130) + width * 0.7)
      }
    }
  }

  // The outline is where the line of sight grazes the ellipsoid.
  let sight = (
    calc.sin(elevation),
    calc.cos(elevation) * calc.cos(azimuth),
    calc.cos(elevation) * calc.sin(azimuth),
  )
  let silhouette = {
    let semi = (a1, a2, a3)
    let normal = sight.zip(semi).map(((s, a)) => s / a)
    let length = calc.sqrt(normal.map(c => c * c).sum())
    let (n1, n2, n3) = normal.map(c => c / length)
    let base = calc.sqrt(n1 * n1 + n2 * n2)
    let u = (-n2 / base, n1 / base, 0)
    let v = (-n3 * n1 / base, -n3 * n2 / base, base)
    range(181).map(k => semi.enumerate().map(((i, a)) => a * (u.at(i) * calc.cos(k * 2deg) + v.at(i) * calc.sin(k * 2deg))))
  }
  line(..silhouette.map(place), stroke: 0.9pt)
  curve(equator(0), 0.5pt)
  curve(equator(2), 0.5pt)

  let (inner, outer) = (2.05, 2.25)
  for size in (inner, outer) { curve(polhode(size, 0, 1), 0.9pt) }
  for size in (3.7, 3.88) { curve(polhode(size, 2, -1), 0.9pt) }

  let axis(index, length, label, anchor) = {
    let along(k) = range(3).map(i => if i == index { k } else { 0 })
    let surface = (a1, a2, a3).at(index)
    line(place(along(-surface * 1.3)), place(along(0)), stroke: luma(130) + 0.6pt)
    line(place(along(0)), place(along(surface)), stroke: luma(130) + 0.6pt)
    line(place(along(surface)), place(along(length)), mark: (end: "stealth", fill: black))
    content(place(along(length)), label, anchor: anchor, padding: 0.1)
  }
  axis(0, 2.9, $x_1$, "west")
  axis(1, 6.8, $x_2$, "north-east")
  axis(2, 5.2, $x_3$, "south")

  let tip = polhode(outer, 0, 1).at(125)
  vector((0, 0), place(tip))
  content((place(tip), 40%, (0, 0)), $bold(l)$, anchor: "east", padding: 0.1)
})
