// 5.19 The frame in which the angular momentum of a rigid body is defined
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let point = (1.35, 1.0)

  lump(
    ((-1.9, 0.6), (-1.3, 1.3), (-0.3, 1.8), (1.2, 2.0), (2.5, 1.7), (2.8, 0.8), (2.2, -0.2), (1.2, -1.5), (0.0, -1.6), (-1.2, -0.9)),
    paint: luma(240),
  )
  principal-axes(out: (-2.2, -2.5), right: 4, up: 3.2)
  vector((0, 0), point, label: $bold(r)_j$, anchor: "west")
  content((0, 0), text(0.85em)[CM], anchor: "north-west", padding: 0.12)
})
