// 1.4 Pendulum in an accelerating frame
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  ground((-1.45, -1.04), 8.8)
  cart((0, 0), (5.85, 2.92), wheels: (1.32, 4.54), radius: 0.74)
  block-arrow((5.55, 1.55), (7.2, 1.55))
  content((6.45, 1.78), $upright(bold(a))$, anchor: "south")

  let origin = (1.02, 0.72)
  vector(origin, (1.02, 1.9), label: $y'$, anchor: "south")
  vector(origin, (2.2, 0.72), label: $x'$)
  vector(origin, (0.6, 0.15))

  pendulum((4.4, 2.92), 1.65, -33deg, label: $theta$, name: "p")
  vector(
    "p.bob",
    ("p.bob", 55%, "p.pivot"),
    label: $upright(bold(T))$,
    at: 75%,
    anchor: "south-east",
  )
  vector(
    "p.bob",
    (rel: (0, -0.8), to: "p.bob"),
    label: $m upright(bold(g))$,
    at: 60%,
  )
})
