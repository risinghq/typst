#import "@preview/cetz:0.5.3"
#import "@local/mechanics:0.1.0": block-arrow, cart, ground, pendulum

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  ground((-1, -1), 6)
  cart((0, 0), (4, 2.4), wheels: (0.9, 3.1))
  block-arrow((3.7, 1.2), (5.2, 1.2))
  pendulum((2.4, 2.4), 1.5, -30deg, label: $theta$)
})
