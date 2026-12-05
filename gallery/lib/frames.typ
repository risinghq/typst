// The reference frames of the relativity figures.
#import "@preview/cetz:0.5.3"
#import "../../packages/mechanics/lib.typ": vector

/// A frame with `y` up, `x` right and `z` toward the reader from `origin`.
/// `lengths` holds the length of each axis. `tag` is boxed beside the top of the
/// y axis, on the side `tag-side` of -1 or 1. `name` labels the origin.
#let frame(
  origin,
  tag,
  lengths: (3.4, 3, 1.8),
  labels: ($x$, $y$, $z$),
  name: $O$,
  tag-side: -1,
) = {
  import cetz.draw: content
  let (x, y) = origin
  let (right, up, out) = lengths
  let reach = out * calc.cos(45deg)
  vector(origin, (x + right, y), label: labels.at(0))
  vector(origin, (x, y + up), label: labels.at(1), anchor: "south")
  vector(origin, (x - reach, y - reach), label: labels.at(2), anchor: "north-west", padding: 0.05)
  content(
    (x, y + up - 0.45),
    box(stroke: 0.5pt, inset: 3pt, text(font: "New Computer Modern Sans", tag)),
    anchor: if tag-side < 0 { "east" } else { "west" },
  )
  if name != none {
    content(origin, name, anchor: "south-east", padding: 0.1)
  }
}

/// The velocity of a frame, as a colored arrow from `from` to the right.
#let velocity(from, length, label: $bold(v)$) = {
  import cetz.draw: content, line
  let (x, y) = from
  let color = rgb("#c2185b")
  line(from, (x + length, y), stroke: color, mark: (end: "stealth", fill: color, scale: 0.8))
  content((x + length / 2, y), label, anchor: "south", padding: 0.1)
}
