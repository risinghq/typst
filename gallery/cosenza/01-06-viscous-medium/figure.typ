// 1.6 Particle in a viscous medium
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  line((0, -0.2), (0, 0.2))
  content((-0.1, 0), $0$, anchor: "east")
  vector((0, 0), (5.4, 0), label: $bold(x)$)

  let particle = (2.8, 1)
  let open = (end: "straight", scale: 1.2)
  line(particle, (1.2, 1), mark: open)
  line(particle, (4, 1), mark: open)
  circle(particle, radius: 0.14, fill: luma(160))
  content((1.8, 1.12), $bold(F) = -alpha bold(v)$, anchor: "south")
  content((3.55, 0.88), $bold(v)$, anchor: "north")
})
