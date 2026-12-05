// 5.9 Different frames fixed in a rigid body
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let moved = (2.5, 2.5)
  let point = (4.55, 3.2)

  lump(
    (
      (-1.5, 0.9),
      (-0.9, 1.9),
      (0.4, 2.55),
      (1.9, 3.35),
      (3.3, 3.65),
      (4.9, 3.5),
      (5.3, 2.5),
      (4.6, 1.6),
      (3.2, 1.1),
      (2.1, 0.0),
      (0.7, -0.95),
      (-0.8, -0.8),
      (-1.0, 0.1),
    ),
    paint: luma(240),
  )
  triad(
    (0, 0),
    ((-2.6, -1.35), $x_1$, "east"),
    ((3.4, 0), $x_2$, "north"),
    ((0, 2.9), $x_3$, "east"),
  )
  triad(
    moved,
    ((1.05, 1.75), $x'_1$, "east"),
    ((4.4, 2.5), $x'_2$, "north"),
    ((2.5, 4.35), $x'_3$, "east"),
  )
  vector((0, 0), moved)
  vector((0, 0), point)
  vector(moved, point)
  particle(point, label: $P$, anchor: "west", radius: 0.06)
  content(((0, 0), 55%, moved), $bold(a)$, anchor: "south-east", padding: 0.08)
  content(((0, 0), 55%, point), $bold(r)$, anchor: "north-west", padding: 0.08)
  content((moved, 50%, point), $bold(r)'$, anchor: "south", padding: 0.12)
  content(moved, $O'$, anchor: "south-east", padding: 0.1)
  content((0, 0), text(0.85em)[CM], anchor: "north-west", padding: 0.12)
})
