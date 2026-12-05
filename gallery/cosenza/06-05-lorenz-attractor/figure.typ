// 6.5 Lorenz attractor
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/ode.typ": rk4

#set page(width: auto, height: auto, margin: 4mm)
#set text(size: 8pt)

#let (a, b, r) = (10, 8 / 3, 28)
#let states = rk4(
  ((x, y, z)) => (a * (y - x), x * (r - z) - y, x * y - b * z),
  (1, 1, 20),
  0.008,
  4000,
)

#let camera = projection(-50deg, 24deg)
#let view((x, y, z)) = camera((x / 8, y / 10, z / 9))
#let (xs, ys, zs) = ((-20, 20), (-30, 30), (0, 50))

#cetz.canvas({
  import cetz.draw: *
  let edge(from, to, paint: luma(200)) = line(view(from), view(to), stroke: paint + 0.4pt)

  // The three faces of the box behind the curve.
  for x in range(-20, 21, step: 10) {
    edge((x, ys.at(0), 0), (x, ys.at(1), 0))
    edge((x, ys.at(1), 0), (x, ys.at(1), 50))
  }
  for y in range(-30, 31, step: 10) {
    edge((xs.at(0), y, 0), (xs.at(1), y, 0))
    edge((xs.at(0), y, 0), (xs.at(0), y, 50))
  }
  for z in range(0, 51, step: 10) {
    edge((xs.at(0), ys.at(0), z), (xs.at(0), ys.at(1), z))
    edge((xs.at(0), ys.at(1), z), (xs.at(1), ys.at(1), z))
  }

  line(..states.map(view), stroke: rgb("#1c2fa0") + 0.35pt)

  edge((xs.at(0), ys.at(0), 0), (xs.at(1), ys.at(0), 0), paint: black)
  edge((xs.at(1), ys.at(0), 0), (xs.at(1), ys.at(1), 0), paint: black)
  edge((xs.at(0), ys.at(0), 0), (xs.at(0), ys.at(0), 50), paint: black)
  for x in range(-20, 21, step: 10) {
    content(view((x, -33, 0)), $#x$, anchor: "north-east", padding: 0.02)
  }
  for y in range(-30, 31, step: 15) {
    content(view((23, y, 0)), $#y$, anchor: "north-west", padding: 0.02)
  }
  for z in range(10, 51, step: 10) {
    content(view((-20, -30, z)), $#z$, anchor: "east", padding: 0.12)
  }
  content(view((0, -45, 0)), $x$)
  content(view((36, 0, 0)), $y$)
  content((rel: (-0.8, 0), to: view((-20, -30, 25))), $z$)
})
