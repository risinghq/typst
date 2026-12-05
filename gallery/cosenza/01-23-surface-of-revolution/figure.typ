// 1.23 A surface of revolution about the y axis
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  // Radius and height of the narrow end, the area element and the wide end.
  let (x1, low) = (0.9, 0.7)
  let (x, mid) = (2.5, 2.7)
  let (x2, high) = (2.8, 4.2)
  // Height of a horizontal circle's ellipse per unit of radius.
  let tilt = 0.17
  let ring(radius, height, ..style) = circle(
    (0, height),
    radius: (radius, radius * tilt),
    ..style,
  )

  ring(x, mid, fill: luma(100))
  ring(x - 0.22, mid, fill: white)
  ring(x2, high)
  // The lower rim shows only its near half.
  line(
    ..trace(t => (x1 * calc.cos(t), low + x1 * tilt * calc.sin(t)), 180deg, 360deg),
  )
  for side in (1, -1) {
    bezier((side * x1, low), (side * x, mid), (side * x1, 1.9), (side * 1.4, 2.0))
    bezier((side * x, mid), (side * x2, high), (side * 2.7, 3.2), (side * 2.6, 3.7))
  }

  plane-axes((-4.1, 4.2), (0, 5.4), labels: ($X$, $Y$))
  for (radius, height, label) in ((x1, low, $x_1$), (x2, high, $x_2$)) {
    line((radius, height), (radius, 0), stroke: (dash: "dashed", thickness: 0.6pt))
    content((radius, 0), label, anchor: "north", padding: 0.12)
  }
  line((0, mid), (x, mid), mark: (end: "stealth", fill: black, scale: 0.6))
  content((0.65, mid), $x$, anchor: "south", padding: 0.05)
  line((x - 0.08, mid - 0.28), (x + 0.04, mid + 0.18), stroke: 2pt + rgb("#b03a2e"))
  content((x + 0.42, mid), $d S$, anchor: "west")
  callout((-3.1, 2.1), (-2.35, 2.62), $d A$, anchor: "east")
  content((1.5, 1.55), box(fill: white, inset: 1.5pt, $y(x)$), anchor: "west")
})
