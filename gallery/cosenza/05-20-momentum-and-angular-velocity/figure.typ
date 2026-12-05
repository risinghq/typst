// 5.20 Angular momentum and angular velocity of a rigid body
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

// The symmetry axis of the body and the direction across it.
#let (ux, uy) = (0.6, 0.8)
#let place(along, aside) = (along * ux - aside * uy, along * uy + aside * ux)
#let (bottom, mouth, wide) = (-2.2, 1.3, 1.05)

#cetz.canvas({
  import cetz.draw: *
  let profile(s) = place(bottom + (mouth - bottom) * calc.pow(calc.abs(s), 2.4), wide * s)
  let (low-x, low-y) = place(bottom, 0)

  circle((low-x + 0.35, low-y), radius: (2, 0.55), fill: luma(215), stroke: none)
  line(..range(-30, 31).map(i => profile(i / 30)), fill: white, stroke: 0.7pt)
  line(
    ..range(49).map(i => place(mouth + 0.34 * calc.sin(i * 7.5deg), wide * calc.cos(i * 7.5deg))),
    fill: luma(245),
    stroke: 0.7pt,
  )
  line(place(bottom, 0), (0, 0))
  vector((0, 0), place(3.5, 0), label: $x_3$, anchor: "west")
  vector((0, 0), (-0.15, 3.1), label: $bold(Omega)$, anchor: "south")
  vector((0, 0), (-1.9, 2.4), label: $bold(ell)$, anchor: "east")
  circle((0, 0), radius: 0.06, fill: black)
})
