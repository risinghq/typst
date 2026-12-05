// 2.6 Regular and chaotic motion of the spring pendulum
#import "@preview/cetz:0.5.3"
#import "@preview/lilaq:0.6.0" as lq
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/ode.typ": rk4

#set page(width: auto, height: auto, margin: 4mm)

// Equations 2.101 and 2.102. A state is `(r, theta, r', theta')`.
#let (g, length, stiffness) = (9.81, 1, 40)
#let rate((r, a, u, v)) = (
  u,
  v,
  r * v * v - stiffness * (r - length) + g * calc.cos(a),
  -(2 * u * v + g * calc.sin(a)) / r,
)
#let rest = length + g / stiffness

// The bob's path from rest at radius `r` and angle `a`, with `y` measured
// upward from the hanging equilibrium.
#let panel(title, r, a, duration) = {
  let states = rk4(rate, (r, a, 0, 0), 0.004, int(duration / 0.004)).chunks(4).map(c => c.first())
  lq.diagram(
    width: 6cm,
    height: 4.2cm,
    title: title,
    xlabel: $x$,
    ylabel: $y$,
    lq.plot(
      states.map(((r, a, ..)) => r * calc.sin(a)),
      states.map(((r, a, ..)) => rest - r * calc.cos(a)),
      mark: none,
      stroke: 0.4pt + blue,
    ),
  )
}

#align(center, cetz.canvas({
  import cetz.draw: *
  let origin = (0, 0)
  let bob = hanging(origin, 2.8, 16deg)
  ground((-1.5, 0), 3, depth: -0.25)
  vector((0, 0.25), (0, 0.9), label: $y$, anchor: "south")
  vector((1.5, 0), (2.1, 0), label: $x$)
  line(origin, (0, -3), stroke: dotted)
  spring(origin, bob, coils: 5, radius: 0.15, lead: 0.8)
  cetz.angle.angle(origin, (0, -1), bob, radius: 2.1)
  content((0.22, -2.45), $theta$)
  content((rel: (0.22, 0), to: (origin, 50%, bob)), $r$, anchor: "west")
  particle(bob, label: $m$, radius: 0.13)
}))

#grid(
  columns: 2,
  column-gutter: 8mm,
  panel([small $E$], rest, 0.5, 40),
  panel([large $E$], rest + 0.35, 1.9, 90),
)
