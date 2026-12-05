// 1.42 A pendulum on a rotating support
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique()
  let origin = (0, 0)
  let bob = hanging(origin, 3.4, 38deg)

  rect((-0.3, -0.3), (0.3, 1.4), radius: (south: 0.3), fill: luma(200))
  axes(view, (3.4, 3.6, 2.4))
  line(origin, (0, -2.4))
  line(origin, bob)
  pulley(origin, 0.18, fill: luma(200))
  spin((0, 1.8), 0.8, label: $omega$)
  cetz.angle.angle(origin, (0, -1), bob, radius: 1.1, label: $theta$, label-radius: 130%)
  content((origin, 60%, bob), $l$, anchor: "south-west", padding: 0.1)
  particle(bob, label: $m$, radius: 0.14, fill: luma(130))
})
