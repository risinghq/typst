// 1.32 The generalized coordinate of a simple pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let bob = hanging(origin, 2.6, 38deg)

  plane-axes((-0.4, 3.2), (-2.8, 0.8))
  guides(bob)
  line(origin, bob)
  cetz.angle.angle(origin, (0, -1), bob, radius: 0.8, label: $theta$, label-radius: 70%)
  content((origin, 55%, bob), $l$, anchor: "south-west", padding: 0.08)
  particle(bob, label: $m$, anchor: "north-west", radius: 0.14)
})
