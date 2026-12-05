// 4.3 A potential of two coordinates and its equilibrium
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (axis, bottom, depth) = (3.4, 1, 3.6)
  let equilibrium = (axis, -2.2)
  // Half the width of the bowl at the height `y`.
  let half(y) = 3 * calc.pow(calc.max((y - bottom) / depth, 0), 0.45)
  // The meridian that leaves the axis by the fraction `share` of that width.
  let meridian(share) = trace(
    t => {
      let y = bottom + depth * t * t
      (axis + share * half(y), y - 0.12 * half(y) * calc.sqrt(1 - share * share))
    },
    0,
    1,
  )

  vector((0, 0), (0, 5), label: $V(q_1, q_2)$, anchor: "east")
  vector((0, 0), (7, 0), label: $q_1$, anchor: "south")
  vector((0, 0), (-2.8, -2.8), label: $q_2$, anchor: "east")
  line(..meridian(-1))
  line(..meridian(1))
  line(..meridian(-0.35))
  line(..meridian(0.45), stroke: dashed)
  circle((axis, bottom + depth), radius: (half(bottom + depth), 0.36))
  for y in (3.2, 1.9) {
    let size = (half(y), 0.12 * half(y))
    arc((axis, y), radius: size, start: 180deg, stop: 360deg, anchor: "origin")
    arc((axis, y), radius: size, start: 0deg, stop: 180deg, anchor: "origin", stroke: dashed)
  }

  line((axis, bottom), equilibrium, stroke: dashed)
  line((-2.2, -2.2), equilibrium, (5.6, 0), stroke: dashed)
  circle(equilibrium, radius: (0.9, 0.4), stroke: dashed)
  particle(equilibrium, radius: 0.13)
  content((5.6, 0), $q_01$, anchor: "south-east", padding: 0.1)
  content((-2.2, -2.2), $q_02$, anchor: "south-east", padding: 0.1)
  content((4.35, -2.2), $(q_01, q_02)$, anchor: "west", padding: 0.1)
})
