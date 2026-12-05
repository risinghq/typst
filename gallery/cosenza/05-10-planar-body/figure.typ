// 5.10 A flat body in the (x1, x2) plane
#import "@preview/cetz:0.5.3"
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  lump(
    ((-2.2, -0.35), (-1.2, 0.55), (0.2, 0.75), (1.4, 1.05), (2.5, 0.6), (2.3, -0.2), (1.0, -0.55), (0.1, -1.0), (-1.3, -0.95)),
    paint: luma(225),
  )
  triad(
    (0, 0),
    ((-2.7, -1.5), $x_1$, "east"),
    ((3.4, 0), $x_2$, "north"),
    ((0, 2.5), $x_3$, "east"),
  )
  circle((0, 0), radius: 0.07, fill: black)
  content((0, 0), text(0.85em)[CM], anchor: "north-west", padding: 0.12)
})
