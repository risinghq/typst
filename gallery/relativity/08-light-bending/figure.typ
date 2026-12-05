// Light rays passing a Schwarzschild black hole
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": callout, dashed
#import "../../lib/ode.typ": rk4

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 0.3cm, {
  import cetz.draw: *

  // lengths are in units of M. A ray with impact parameter b arrives from the
  // right, and u = 1 / r obeys u'' + u = 3 u^2 in the polar angle.
  let critical = 3 * calc.sqrt(3)
  let (left, right, high) = (-18, 18, 15)
  let step = 0.01
  let ray(b) = {
    let states = rk4(((u, slope)) => (slope, 3 * u * u - u), (0, 1 / b), step, 1100)
    let points = ()
    let inside = false
    for (i, (u, _)) in states.enumerate().slice(1) {
      // the ray has escaped to infinity or crossed the horizon.
      if u <= 0 or u >= 0.5 { break }
      let angle = i * step * 1rad
      let (x, y) = (calc.cos(angle) / u, calc.sin(angle) / u)
      if x >= left and x <= right and calc.abs(y) <= high {
        points.push((x, y))
        inside = true
      } else if inside { break }
    }
    points
  }

  circle((0, 0), radius: 3, stroke: dashed)
  circle((0, 0), radius: 2, fill: black)

  for b in (2.5, 3.8, 7, 9.5, 12) {
    line(..ray(b), stroke: 0.6pt, mark: (end: ">", fill: black))
    content((right, b), $b = #str(b) M$, anchor: "west", padding: 0.3)
  }
  line(..ray(critical + 0.002), stroke: 1.2pt + rgb("#b03a2e"))
  content((right, critical), $b approx 3 sqrt(3) M$, anchor: "west", padding: 0.3)
  callout((9, -7), (3 * calc.cos(-40deg), 3 * calc.sin(-40deg)), [photon sphere, $r = 3 M$], anchor: "north")
})
