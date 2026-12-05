// A.1 Galilean transformation between inertial frames
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/frames.typ": frame

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let o = (0, 0)
  let moved = (2.9, 1.45)
  let point = (4.5, 3.75)

  frame(o, [S])
  frame(moved, [S'], labels: ($x'$, $y'$, $z'$), name: $O'$, lengths: (3.4, 3.4, 1.2))
  let arrow = (end: "stealth", fill: luma(100), scale: 0.7)
  for (from, to) in ((o, point), (o, moved), (moved, point)) {
    line(from, to, stroke: 0.5pt + luma(100), mark: arrow)
  }
  content((o, 55%, point), $bold(r)$, anchor: "south-east", padding: 0.06)
  content((o, 62%, moved), $bold(v) t$, anchor: "south-east", padding: 0.04)
  content((moved, 55%, point), $bold(r)'$, anchor: "west", padding: 0.14)
})
