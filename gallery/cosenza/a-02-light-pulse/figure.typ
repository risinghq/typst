// A.2 Light pulse emitted when the origins coincide
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/frames.typ": frame, velocity

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let o = (0, 0)
  let moved = (0.42, 0.12)
  let radius = 1.6

  circle(o, radius: radius)
  frame(o, [S], lengths: (3.6, 3.7, 2.4))
  frame(
    moved,
    [S'],
    labels: ($x'$, $y'$, $z'$),
    name: none,
    tag-side: 1,
    lengths: (5.6, 3.58, 1.25),
  )
  content((0.64, 0.45), $O'$)
  velocity((moved.at(0), 2.2), 1.5)
  vector(o, (radius * calc.cos(-48deg), radius * calc.sin(-48deg)))
  content((0.45, -0.95), $bold(r)$)
})
