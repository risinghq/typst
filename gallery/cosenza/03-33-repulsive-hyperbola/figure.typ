// 3.33 Hyperbolic orbit for V(r) = k/r
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let e = 1.5
  // Distance from the focus to the point where the asymptotes cross.
  let center = 2.6
  let q = center / e * (e * e - 1)
  let largest = calc.acos(1 / e)
  let slope = calc.tan(largest)
  let asymptote(x, sign) = (x, sign * slope * (x - center))

  plane-axes((-1, 8.4), (-4.4, 4.8))
  for sign in (1, -1) {
    line(asymptote(center - 3.2, sign), asymptote(center + 3.4, sign), stroke: 0.6pt)
    content(
      (rel: (-0.22, sign * 0.2), to: asymptote(center + 2.5, sign)),
      std.rotate(-sign * largest, reflow: true)[asymptote],
    )
    turn((center, 0), 0.9, 0deg, sign * largest)
  }
  // A negative `q` and `e` give the branch that bends away from the focus.
  line(..trace(angle => conic(-q, -e, angle), -32deg, 32deg), stroke: 1.4pt)

  content((center + 0.95, 0.48), $theta_"max"$, anchor: "west", padding: 0.05)
  content((center + 0.95, -0.48), $theta_"max"$, anchor: "west", padding: 0.05)
  turn((center, 0), 1.15, largest, 180deg - largest)
  content((center + 0.35, 1.2), $chi$, anchor: "south-west", padding: 0.04)

  content((0, 0), $f$, anchor: "south-east", padding: 0.12)
  content((1.2, 0), $r_"min"$, anchor: "north", padding: 0.15)
})
