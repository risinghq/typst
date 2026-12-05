// Plots of an effective potential: a coordinate to the right and energy upward.
#import "@preview/cetz:0.5.3"
#import "../../packages/mechanics/lib.typ": dashed, vector

/// The point between `low` and `high` where `f` changes sign.
#let root(f, low, high) = {
  let rising = f(high) > f(low)
  for _ in range(40) {
    let middle = (low + high) / 2
    if (f(middle) > 0) == rising { high = middle } else { low = middle }
  }
  (low + high) / 2
}

/// The energy axis from `bottom` to `top` and the axis of `coordinate` out to
/// `right`.
#let potential-axes(right, bottom, top, label: $V_"ef"$, coordinate: $r$) = {
  import cetz.draw: content
  vector((0, bottom), (0, top))
  content((0, top - 0.35), label, anchor: "east", padding: 0.12)
  vector((0, 0), (right, 0))
  content((right, 0), coordinate, anchor: "north", padding: 0.15)
}

/// A dashed drop from the point at `r` and `energy` to the r axis, with the
/// label across the axis from that point.
#let turning(r, energy, label: none) = {
  import cetz.draw: content, line
  line((r, 0), (r, energy), stroke: dashed)
  if label != none {
    content((r, 0), label, anchor: if energy > 0 { "north" } else { "south" }, padding: 0.12)
  }
}
