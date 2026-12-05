// 6.3 The curve H(q, p) = constant of a harmonic oscillator in its phase space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let (wide, tall) = (2.4, 1.8)
  let at(t) = (wide * calc.cos(t), tall * calc.sin(t))
  plane-axes((-3.4, 3.6), (-2.5, 2.8), labels: ($q$, $p$))
  circle((0, 0), radius: (wide, tall), stroke: 1pt)
  // The point turns clockwise, since dq/dt = p/m.
  for t in (45deg, 135deg, 225deg, 315deg) {
    line(..trace(at, t + 4deg, t - 4deg, samples: 4), stroke: 1pt, mark: (end: "stealth", fill: black))
  }
  content((0, 0), $0$, anchor: "north-east", padding: 0.1)
  callout((2.7, 2), at(28deg), $H(q, p)$)
})
