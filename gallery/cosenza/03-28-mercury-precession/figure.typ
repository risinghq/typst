// 3.28 Precession of the orbit of Mercury
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, e) = (4, 0.46)
  let q = a * (1 - e * e)
  // The point at the true anomaly `anomaly` of the orbit whose perihelion
  // lies toward `perihelion` from the Sun.
  let orbit(perihelion) = anomaly => {
    let (x, y) = conic(q, e, anomaly)
    (
      x * calc.cos(perihelion) - y * calc.sin(perihelion),
      x * calc.sin(perihelion) + y * calc.cos(perihelion),
    )
  }
  let paint = rgb("#3b3f7a")
  let (first, second, third) = (180deg, 212deg, 246deg)
  let here = 112deg
  let planet = orbit(third)(here)

  line(..trace(orbit(first), 0deg, 360deg, samples: 180), close: true, stroke: 0.7pt + paint)
  line(..trace(orbit(second), 0deg, 360deg, samples: 180), close: true, stroke: 0.7pt + paint)
  line(..trace(orbit(third), 0deg, here), stroke: 0.7pt + paint.lighten(40%))

  for (perihelion, label) in ((first, $p_1$), (second, $p_2$), (third, $p_3$)) {
    let near = orbit(perihelion)(0deg)
    let out = (perihelion, q / (1 + e) + 0.9)
    line(near, out, stroke: 0.6pt)
    particle(near, radius: 0.06)
    particle(out, radius: 0.06)
    content(out, label, anchor: "east", padding: 0.18)
  }

  circle((0, 0), radius: 0.34, fill: rgb("#f5a623"), stroke: 1.5pt + rgb("#f8d24a"))
  content((0, -0.4), [Sun], anchor: "north", padding: 0.05)
  let (x, y) = planet
  vector(planet, (x + 0.62, y + 0.62))
  circle(planet, radius: 0.28, fill: rgb("#7a1f5c"), stroke: none)
  content((x - 0.1, y + 0.3), [Mercury], anchor: "south-east", padding: 0.05)

  content(orbit(first)(262deg), text(paint)[Orbit 1], anchor: "north", padding: 0.22)
  content(orbit(second)(236deg), text(paint)[Orbit 2], anchor: "north-west", padding: 0.12)
  content(orbit(third)(62deg), text(paint)[Orbit 3], anchor: "south-east", padding: 0.12)
})
