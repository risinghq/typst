// 1.33 Spherical coordinates of a particle
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique()
  let origin = (0, 0, 0)
  let (x, y, z) = (2, 2.5, 3)
  let across = calc.sqrt(x * x + y * y)
  let theta-angle = calc.atan2(z, across)
  let phi-angle = calc.atan2(x, y)
  let particle-at = view((x, y, z))
  let foot = view((x, y, 0))
  let dashed = (dash: "dashed", thickness: 0.6pt)

  axes(view, (3.6, 3.8, 3.8))
  line(view((x, 0, 0)), foot, view((0, y, 0)), stroke: dashed)
  line(view(origin), foot, particle-at, view((0, 0, z)), stroke: dashed)
  vector(view(origin), particle-at, label: $r$, at: 62%, anchor: "south-east")
  particle(particle-at, label: $m$)

  // `theta` turns from the z axis, `phi` from the x axis.
  let (a, b) = (1, 0.9)
  line(..orbit(view, origin, (0, 0, a), (a * x / across, a * y / across, 0), to: theta-angle))
  content(view((0.25 * a, 0.3 * a, 1.25 * a)), $theta$)
  line(..orbit(view, origin, (b, 0, 0), (0, b, 0), to: phi-angle))
  content((rel: (0.05, -0.28), to: view((b * 0.9, b * 0.55, 0))), $phi$)
})
