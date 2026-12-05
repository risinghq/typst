// 1.34 A particle in the uniform gravitational field
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let start = (1.2, 1.2)
  // Initial slope, and the curvature that lands the particle at `end`.
  let slope = 1.4
  let end = 5.4
  let curve = (start.at(1) + slope * (end - start.at(0))) / calc.pow(end - start.at(0), 2)
  let path(x) = {
    let run = x - start.at(0)
    (x, start.at(1) + slope * run - curve * run * run)
  }
  let (vx, vy) = (1.1, 1.1 * slope)

  plane-axes((0, 6.2), (0, 3.8))
  guides(start, x: $x_0$, y: $y_0$)
  line(..trace(path, start.at(0), end), stroke: 1.2pt + rgb("#2e7d32"))
  vector(start, (rel: (vx, 0), to: start), label: $v_(0 x)$, anchor: "north", at: 80%)
  vector(start, (rel: (0, vy), to: start), label: $v_(0 y)$, anchor: "east")
  vector(start, (rel: (0.65 * vx, 0.65 * vy), to: start))
  cetz.angle.angle(
    start,
    (rel: (1, 0), to: start),
    (rel: (1, slope), to: start),
    radius: 0.45,
    label: $theta$,
    label-radius: 145%,
  )
  particle((end, 0))
})
