// 6.23 A particle moving on a vertical cylinder and bouncing off the floor
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let radius = 2.3
#let tall = 5.4
#let squash = 0.32
// A point on the cylinder at the azimuth `a`, measured on the floor ellipse.
#let wall(a, z) = (radius * calc.cos(a), squash * radius * calc.sin(a) + z)

#cetz.canvas({
  import cetz.draw: *
  circle((0, tall), radius: (radius, squash * radius))
  arc((0, 0), start: 180deg, stop: 360deg, radius: (radius, squash * radius), anchor: "origin")
  arc((0, 0), start: 0deg, stop: 180deg, radius: (radius, squash * radius), anchor: "origin", stroke: dashed)
  for side in (-radius, radius) {
    line((side, 0), (side, tall))
  }

  // Successive bounces on the front of the cylinder. Each is a parabola in the
  // azimuth, as the angle advances uniformly in time.
  let peak = 2.9
  let (start, impact, end) = (180deg, 278deg, 360deg)
  let height(a, from, to) = {
    let u = (a - from) / (to - from)
    4 * peak * u * (1 - u)
  }
  for (from, to) in ((start, impact), (impact, end)) {
    line(..trace(a => wall(a, height(a, from, to)), from, to))
  }
  let crest = (start + impact) / 2
  line(wall(crest, 0), wall(crest, peak), stroke: dashed)
  content((wall(crest, 0), 62%, wall(crest, peak)), $h$, anchor: "west", padding: 0.1)

  let here = 298deg
  let body = wall(here, height(here, impact, end))
  line(wall(here, 0), wall(here, tall), stroke: dotted)
  vector(wall(here, 0), body, label: $z$, at: 40%, anchor: "east", padding: 0.1)
  particle(body, radius: 0.11, fill: luma(190))

  // The azimuth, shown on the top face.
  let hub = (0, tall)
  line(hub, wall(236deg, tall))
  line(hub, wall(here, tall))
  line(..trace(a => (0.38 * radius * calc.cos(a), 0.38 * squash * radius * calc.sin(a) + tall), 236deg, here), mark: (end: "straight", scale: 0.6))
  content((-0.05, tall - 0.7 * squash * radius), $theta$)
  content((hub, 55%, wall(here, tall)), $R$, anchor: "south-west", padding: 0.07)
})
