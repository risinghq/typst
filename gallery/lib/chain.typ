// Masses on a line joined by springs, with the lengths measured under them.
#import "@preview/cetz:0.5.3"
#import "../../packages/mechanics/lib.typ": spring

/// Springs between each pair of neighbors in `stops` along the height `y`.
#let springs(y, stops) = {
  for (from, to) in stops.slice(0, -1).zip(stops.slice(1)) {
    spring((from, y), (to, y), coils: 8, radius: 0.18, lead: 0.3, stroke: 0.5pt)
  }
}

/// The balls at `xs` along the height `y`.
#let balls(y, xs) = {
  import cetz.draw: circle
  for x in xs {
    circle((x, y), radius: 0.26, fill: luma(150), stroke: 0.5pt)
  }
}

/// The length from `from` to `to` at the height `y`, with an arrow head at `to`,
/// and one at `from` too when `both` is true.
#let measure(from, to, y, label, both: false) = {
  import cetz.draw: content, line
  line(
    (from, y),
    (to, y),
    stroke: 0.5pt,
    mark: (start: if both { "stealth" }, end: "stealth", fill: black, scale: 0.5),
  )
  // Bounds edges make the white box cover descenders such as the tail of eta.
  content(((from + to) / 2, y), {
    set text(top-edge: "bounds", bottom-edge: "bounds")
    box(fill: white, inset: 1.5pt, label)
  })
}
