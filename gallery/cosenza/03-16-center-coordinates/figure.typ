// 3.16 Cartesian coordinates with the origin at the center of the ellipse
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, b) = (3.4, 1.35)
  let focus = 1.7

  circle((0, 0), radius: (a, b), stroke: 1.4pt)
  vector((-a - 0.5, 0), (a + 0.8, 0))
  content((a + 0.8, 0), align(center)[$x$ \ $x'$], anchor: "north", padding: 0.15)
  vector((0, -b - 0.35), (0, b + 1.6), label: $y'$, anchor: "east")
  line(
    (focus, -b - 0.35),
    (focus, b + 1.7),
    stroke: 1.2pt,
    mark: (end: "stealth", fill: black, scale: 0.8),
  )
  content((focus, b + 1.6), $y$, anchor: "east", padding: 0.15)
  content((0, 0), $0'$, anchor: "north-east", padding: 0.12)
  content((focus, 0), $0$, anchor: "south-east", padding: 0.12)
  content((focus, 0), $f$, anchor: "north-east", padding: 0.12)
  cetz.decorations.brace((focus, -b - 0.45), (0, -b - 0.45), name: "offset")
  content("offset.content", $a e$, anchor: "north", padding: -0.05)
})
