// 1.28 Refraction of light
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let source = (-2.6, 2.2)
  let target = (1.1, -2.9)

  rect((-2.8, 0), (2.8, -3.1), fill: luma(230), stroke: none)
  plane-axes((-2.8, 2.9), (-2.8, 3))
  for (from, to) in ((source, origin), (origin, target)) {
    line(from, to)
    // An arrow head part of the way along the ray.
    mark((from, 55%, to), to, symbol: ">", scale: 0.9)
  }
  cetz.angle.angle(origin, (0, 1), source, radius: 0.8, label: $theta_1$, label-radius: 145%)
  cetz.angle.angle(origin, (0, -1), target, radius: 1.3, label: $theta_2$, label-radius: 130%)

  particle(source)
  particle(target)
  content(source, $1$, anchor: "south", padding: 0.18)
  content(target, $2$, anchor: "west", padding: 0.2)
  content((1.8, 0.55), $n_1$)
  content((1.8, -0.55), $n_2$)
})
