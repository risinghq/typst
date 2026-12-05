// 1.2 Position of a particle in Cartesian coordinates
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique()
  let (x, y, z) = (1.8, 2.8, 3.4)
  let point = view((x, y, z))
  let foot = view((x, y, 0))
  let origin = view((0, 0, 0))
  let dotted = (dash: "dotted", thickness: 0.7pt)

  axes(view, (4, 4.3, 4.6))
  line(view((0, 0, z)), point, foot, origin, stroke: dotted)
  line(view((x, 0, 0)), foot, view((0, y, 0)), stroke: dotted)

  vector(origin, point)
  content((origin, 48%, point), $bold(r)$, anchor: "south-east", padding: 0.1)
  particle(point, fill: luma(120))
  content((rel: (0.05, 0.15), to: point), $m$, anchor: "south-west")
  content((rel: (0.15, -0.1), to: point), $(x, y, z)$, anchor: "north-west")
  content(origin, $O$, anchor: "east", padding: 0.15)
})
