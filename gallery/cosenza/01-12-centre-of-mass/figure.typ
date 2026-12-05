// 1.12 Position of a particle relative to the centre of mass
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = oblique()
  let origin = view((0, 0, 0))
  let mass = (1.3, 3.6)
  let centre = (3.7, 1.55)

  axes(view, (3, 6.2, 4.3))
  vector(origin, mass)
  vector(origin, centre)
  vector(centre, mass)
  content((origin, 70%, mass), $bold(r)_i$, anchor: "east", padding: 0.12)
  content((centre, 60%, mass), $bold(r)'_i$, anchor: "south-west", padding: 0.08)
  content((origin, 65%, centre), $bold(R)$, anchor: "north-west", padding: 0.08)
  particle(mass, fill: luma(120), radius: 0.12)
  content((rel: (0, 0.22), to: mass), $m_i$, anchor: "south")
  particle(centre, label: $C M$, fill: luma(120))
  content(origin, $O$, anchor: "east", padding: 0.15)
})
