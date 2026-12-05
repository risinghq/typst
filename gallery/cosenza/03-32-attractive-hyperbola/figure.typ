// 3.32 Hyperbolic orbit for V(r) = -k/r
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let e = 1.5
  // Distance from the focus to the point where the asymptotes cross.
  let center = 3.2
  let q = center / e * (e * e - 1)
  let largest = calc.acos(-1 / e)
  let slope = calc.tan(180deg - largest)
  let asymptote(x, sign) = (x, sign * slope * (x - center))

  plane-axes((-1.4, 8.3), (-4.4, 4.8))
  for sign in (1, -1) {
    line(asymptote(-0.7, sign), asymptote(6.7, sign), stroke: 0.6pt)
    content(
      (rel: (0.22, -sign * 0.2), to: asymptote(5.7, sign)),
      std.rotate(-sign * (180deg - largest), reflow: true)[asymptote],
    )
    turn((center, 0), 1.25, 0deg, sign * largest)
  }
  line(..trace(angle => conic(q, e, angle), -104deg, 104deg, samples: 120), stroke: 1.4pt)

  for sign in (1, -1) {
    content((rel: (sign * 82deg, 1.65), to: (center, 0)), $theta_"max"$)
  }
  turn((center, 0), 0.5, 180deg - largest, largest, label: $chi$, gap: 0.3)

  cetz.decorations.brace((-0.2, 0.05), (-0.2, q - 0.05), name: "latus")
  content("latus.content", $q$)
  line((0, 0), conic(q, e, 48deg), stroke: 0.7pt)
  turn((0, 0), 0.4, 0deg, 48deg)
  content((0.5, 0.22), $theta$, anchor: "west", padding: 0.03)
  content((0, 0), $f$, anchor: "north-east", padding: 0.12)
  content((q / (1 + e) / 2, 0), $r_"min"$, anchor: "north", padding: 0.15)
})
