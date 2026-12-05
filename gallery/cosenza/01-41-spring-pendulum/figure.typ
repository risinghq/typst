// 1.41 A pendulum on a spring
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let bob = hanging(origin, 3.8, 17deg)

  // A negative depth shades the upper side, as for a ceiling.
  ground((-2, 0), 4, depth: -0.3)
  vector((0, 0.3), (0, 1.1), label: $y$, anchor: "south")
  vector((2, 0), (2.7, 0), label: $x$)
  line(origin, (0, -4.2), stroke: (dash: "dotted", thickness: 0.7pt))
  spring(origin, bob, coils: 7, radius: 0.18, lead: 1)
  cetz.angle.angle(origin, (0, -1), bob, radius: 3, label: $theta$, label-radius: 112%)
  content((rel: (0.25, 0), to: (origin, 50%, bob)), $r$, anchor: "west")
  particle(bob, label: $m$, radius: 0.14)
})
