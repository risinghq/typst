// A bound orbit around a Schwarzschild black hole
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": callout, dashed, trace
#import "../../lib/ode.typ": rk4

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 0.22cm, {
  import cetz.draw: *

  // lengths are in units of M. The orbit has semi-latus rectum p and
  // eccentricity e, so its turning points are p / (1 + e) and p / (1 - e).
  let (p, e) = (11, 0.45)
  let (near, far) = (p / (1 + e), p / (1 - e))
  // the squared angular momentum of those turning points.
  let momentum = p * p / (p - 3 - e * e)
  // u = 1 / r obeys u'' + u = 1 / L^2 + 3 u^2 in the polar angle.
  let rate(((u, slope))) = (slope, 1 / momentum - u + 3 * u * u)
  let step = 0.02
  let states = rk4(rate, (1 / near, 0), step, 900)
  let path = states.enumerate().map(((i, state)) => {
    let (r, angle) = (1 / state.first(), i * step * 1rad)
    (r * calc.cos(angle), r * calc.sin(angle))
  })

  for r in (near, far) {
    circle((0, 0), radius: r, stroke: dashed + (paint: luma(150)))
  }
  line(..path, stroke: 0.8pt)
  circle((0, 0), radius: 2, fill: black)
  circle(path.first(), radius: 0.45, fill: black)

  // each return of u to its maximum is the next periapsis.
  let turns = range(1, states.len()).filter(i => states.at(i - 1).last() > 0 and states.at(i).last() <= 0)
  let advanced = turns.first() * step * 1rad - 360deg
  let ray(angle, r) = (r * calc.cos(angle), r * calc.sin(angle))
  for angle in (0deg, advanced) {
    line((0, 0), ray(angle, far + 3), stroke: 0.4pt)
  }
  line(..trace(a => ray(a, far + 1.5), 0deg, advanced), mark: (end: ">", fill: black), stroke: 0.6pt)
  content(ray(advanced / 2, far + 1.5), $Delta phi$, anchor: "south", padding: 0.5)
  callout((-14, -19), ray(225deg, 2), [horizon, $r = 2 M$], anchor: "north")
  content((0, -far - 5), $display((dif^2 u) / (dif phi^2) + u = M / L^2 + 3 M u^2), quad u = 1 \/ r$, anchor: "north")
})
