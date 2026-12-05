// 2.2 Infinitesimal translation in space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let before = (1.2, 2.6)
  let after = (3.3, 2.75)

  vector(origin, (0, 3.5), label: $z$, anchor: "south")
  vector(origin, (3.7, 0), label: $y$)
  vector(origin, (-1.6, -1.45), label: $x$, anchor: "north-east")

  vector(origin, before)
  vector(before, after, label: $delta bold(r)$, at: 50%, anchor: "south")
  vector(origin, after)
  content((origin, 58%, before), $bold(r)$, anchor: "south-east", padding: 0.08)
  content((origin, 55%, after), $bold(r)' = bold(r) + delta bold(r)$, anchor: "north-west", padding: 0.08)
  content(origin, $O$, anchor: "east", padding: 0.15)
})
