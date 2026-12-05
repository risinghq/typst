// 5.1 Coordinate systems for a rigid body
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let point = (3.05, 3.9)

  lump(body-in-laboratory, paint: luma(240))
  laboratory()
  triad(cm, ..body-axes)
  vector((0, 0), point)
  vector((0, 0), cm)
  vector(cm, point)
  particle(point, label: $P$, anchor: "west", radius: 0.09, fill: luma(100))
  content(((0, 0), 52%, point), $bold(R)$, anchor: "south-east", padding: 0.1)
  content(((0, 0), 36%, cm), $bold(R)_"cm"$, anchor: "north-west", padding: 0.12)
  content((cm, 45%, point), $bold(r)$, anchor: "west", padding: 0.1)
  content(cm, text(0.85em)[CM], anchor: "north-west", padding: 0.12)
})
