// 6.20 Action-angle variables and a trajectory on a torus, for two degrees of freedom
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (major, minor) = (3.4, 1.15)
#let elevation = 27deg
#let view = projection(-90deg, elevation)
// The unit vector from the scene to the camera of `view`.
#let sight = (0, -calc.cos(elevation), calc.sin(elevation))

#let dot(a, b) = a.zip(b).map(((x, y)) => x * y).sum()
#let normal(u, v) = (calc.cos(v) * calc.cos(u), calc.cos(v) * calc.sin(u), calc.sin(v))
#let surface(u, v) = {
  let radius = major + minor * calc.cos(v)
  (radius * calc.cos(u), radius * calc.sin(u), minor * calc.sin(v))
}

// The wedge between the two ends is left open to show a cross section.
#let (first, last) = (-40deg, 270deg)
#let around = 86
#let across = 32

#let tiles = range(around).map(i => {
  let u = first + (last - first) * i / around
  let next = first + (last - first) * (i + 1) / around
  range(across).map(j => {
    let v = 360deg * j / across
    let above = 360deg * (j + 1) / across
    let corners = (surface(u, v), surface(next, v), surface(next, above), surface(u, above))
    (
      depth: corners.map(c => dot(c, sight)).sum() / 4,
      points: corners.map(view),
      paint: oklch(87%, 0.085, 130deg - 110deg * calc.sin(v + 180deg / across)),
      stroke: luma(120) + 0.25pt,
    )
  })
}).flatten()

// The trajectory winds `winding` times around the tube per turn of the torus.
#let winding = 7
#let steps = 420
#let track = range(steps).map(i => {
  let at(k) = {
    let u = first + (last - first) * k / steps
    (u, winding * u + 40deg)
  }
  let (u, v) = at(i + 0.5)
  if dot(normal(u, v), sight) < 0 { return none }
  let ends = (at(i), at(i + 1)).map(((a, b)) => surface(a, b))
  (
    depth: dot(surface(u, v), sight) + 0.22,
    points: ends.map(view),
    paint: none,
    stroke: (paint: rgb("#1818c8"), thickness: 1.6pt, cap: "round"),
  )
}).filter(s => s != none)

#cetz.canvas({
  import cetz.draw: *
  for piece in (tiles + track).sorted(key: p => p.depth) {
    if piece.paint == none {
      line(..piece.points, stroke: piece.stroke)
    } else {
      line(..piece.points, close: true, fill: piece.paint, stroke: piece.stroke)
    }
  }

  // The open end, with the angle and radius of each circle.
  let u = first
  let center = (major * calc.cos(u), major * calc.sin(u), 0)
  line(..trace(v => view(surface(u, v)), 0deg, 360deg), close: true, fill: white)
  let hub = view((0, 0, 0))
  let middle = view(center)
  let reference = view((2 * calc.cos(6deg), 2 * calc.sin(6deg), 0))
  line(hub, middle)
  line(hub, reference)
  line(
    ..trace(a => view((0.75 * calc.cos(a), 0.75 * calc.sin(a), 0)), u, 6deg, samples: 24),
    mark: (end: "straight", scale: 0.6),
  )
  content(view((1.3 * calc.cos(-18deg), 1.3 * calc.sin(-18deg), 0)), $phi_2$)
  content((hub, 55%, middle), $J_2$, anchor: "north-east", padding: 0.08)

  let spoke(v, length: 1) = view(surface(u, v).zip(center).map(((p, c)) => c + length * (p - c)))
  line(middle, spoke(0deg))
  line(middle, spoke(80deg))
  line(..trace(v => spoke(v, length: 0.45), 0deg, 80deg, samples: 24), mark: (end: "straight", scale: 0.6))
  content(spoke(42deg, length: 0.72), $phi_1$)
  content((middle, 60%, spoke(0deg)), $J_1$, anchor: "north", padding: 0.12)
})
