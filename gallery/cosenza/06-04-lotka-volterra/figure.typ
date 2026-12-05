// 6.4 Phase space of the Lotka-Volterra model for prey c and predators z
#import "@preview/lilaq:0.6.0" as lq
#import "../../lib/ode.typ": rk4

#set page(width: auto, height: auto, margin: 4mm)

#let (alpha-rate, beta-rate, gamma-rate, delta-rate) = (1, 0.005, 0.54, 0.0054)
#let states = rk4(
  ((c, z)) => (alpha-rate * c - beta-rate * c * z, -gamma-rate * z + delta-rate * c * z),
  (375, 200),
  0.02,
  600,
)

#lq.diagram(
  width: 7cm,
  height: 7cm,
  xlabel: $c$,
  ylabel: $z$,
  xlim: (0, 400),
  ylim: (0, 600),
  lq.plot(states.map(s => s.at(0)), states.map(s => s.at(1)), mark: none, stroke: 1.6pt + rgb("#b59b00")),
  lq.plot((100,), (200,), mark: "o", stroke: none, color: black),
  lq.place(100, 200, align: left + bottom, pad(left: 3pt, bottom: 3pt, $(c^*, z^*)$)),
)
