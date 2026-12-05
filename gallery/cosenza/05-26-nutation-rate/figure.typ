// 5.26 Nutation rate of a symmetric top against time
#import "@preview/lilaq:0.6.0" as lq
#import "../../lib/ode.typ": rk4

#set page(width: auto, height: auto, margin: 4mm)

// A fast top with I11 = 1. The book gives no values.
#let (weight, spin) = (20, 16)
#let vertical = spin * calc.cos(1.0)
// The state is (theta, rate of theta); the rate follows -dV/dtheta of Eq. 5.143.
#let rate(state) = {
  let (lean, speed) = state
  let excess = vertical - spin * calc.cos(lean)
  let sine = calc.sin(lean)
  let slope = excess * spin / sine - excess * excess * calc.cos(lean) / calc.pow(sine, 3) - weight * sine
  (speed, -slope)
}
#let step = 0.005
#let states = rk4(rate, (1.45, 0), step, 3000)

#lq.diagram(
  width: 12cm,
  height: 4.5cm,
  xlim: (0, 15),
  ylim: (-10, 10),
  xlabel: $t$,
  ylabel: $dot(theta)$,
  lq.plot(
    range(states.len()).map(i => i * step),
    states.map(state => state.at(1)),
    mark: none,
    stroke: 0.5pt + black,
  ),
)
