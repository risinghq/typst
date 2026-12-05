// 2.7 A potential and the intervals that energy E allows
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let energy = 3
  // The extrema of the curve. Half a cosine joins each pair, so every one of
  // them has a level tangent and the turning points have a closed form.
  let (start, well, hill, tail) = ((0, 3.35), (1.6, 1.8), (4.2, 3.9), (9, 0.7))
  let segments = ((start, well), (well, hill), (hill, tail))
  let curve(((a, low), (b, high))) = trace(
    s => (a + (b - a) * s, low + (high - low) * (1 - calc.cos(s * 180deg)) / 2),
    0,
    1,
  )
  let crossing(((a, low), (b, high))) = {
    a + (b - a) * (calc.acos(1 - 2 * (energy - low) / (high - low)) / 180deg)
  }
  let (x1, x2, x3) = segments.map(crossing)

  rect((x1, -0.1), (x2, 0.1), fill: luma(190), stroke: none)
  rect((x3, -0.1), (8.9, 0.1), fill: luma(190), stroke: none)
  vector((-0.2, 0), (9.4, 0), label: $x$, anchor: "north")
  vector((0, -0.4), (0, 4.6))
  line((-0.1, energy), (8.9, energy), stroke: 0.5pt)
  content((7.8, energy), $E$, anchor: "south", padding: 0.12)
  content((0, energy), $V(x)$, anchor: "east", padding: 0.15)
  line(..segments.map(curve).join(), stroke: 1.3pt)

  for (x, label) in ((x1, $x_1$), (x2, $x_2$), (x3, $x_3$)) {
    line((x, 0), (x, energy), stroke: dashed)
    content((x, -0.15), label, anchor: "north")
  }
  for ((x, top), label) in ((well, $x_o$), (hill, $x'_o$)) {
    line((x, 0), (x, top), stroke: dotted)
    content((x, -0.15), label, anchor: "north")
  }
  content(((x1 + x2) / 2, -0.75), [finite periodic motion], anchor: "north")
  content(((x3 + 9) / 2, -0.75), [infinite motion], anchor: "north")
})
