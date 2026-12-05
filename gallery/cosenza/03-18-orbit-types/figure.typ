// 3.18 The four Kepler orbits with the same perihelion
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let near = 1.5
  // Fixing the perihelion fixes q = (1 + e) near.
  let orbit(e) = angle => conic((1 + e) * near, e, angle)
  let ellipse = 0.6
  let far = near * (1 + ellipse) / (1 - ellipse)

  plane-axes((-7.2, 3), (-4.6, 5.2))
  circle((0, 0), radius: near)
  line(..trace(orbit(ellipse), 0deg, 360deg, samples: 160), close: true)
  line(..trace(orbit(1), -112deg, 112deg, samples: 120))
  line(..trace(orbit(2), -88deg, 88deg, samples: 120))
  content((0, 0), $f$, anchor: "north-east", padding: 0.12)
  line((near - far, -0.12), (near - far, 0.12))
  content((near - far, 0), $f'$, anchor: "north", padding: 0.2)

  vector((0, 0), (48deg, near), label: $r$, at: 60%, anchor: "south-east", padding: 0.06)
  turn((0, 0), 0.55, 0deg, 48deg, label: $theta$, gap: 0.2)

  content((-0.8, 0.8), box(fill: white, inset: 1pt, align(center)[circle \ $e = 0$]), anchor: "east")
  content((-4.2, 3.9), align(center)[$E < 0$ \ $0 < e < 1$ \ ellipse])
  callout((-3.6, -4.1), orbit(1)(-104deg), align(center)[parabola \ $e = 1$ \ $E = 0$], anchor: "east")
  callout((3, -3.1), orbit(2)(-66deg), align(center)[$e > 1$ ($E > 0$) \ hyperbola], anchor: "west")
})
