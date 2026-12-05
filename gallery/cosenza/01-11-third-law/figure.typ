// 1.11 The weak and strong forms of Newton's third law
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (i, j) = ((0, 1.8), (2.8, 0))

  content((1, 3), [débil])
  line(i, j, stroke: 0.6pt)
  vector(i, (2, 1.8))
  vector(j, (0.8, 0))
  content((1.5, 1.7), $bold(F)_(j i)$, anchor: "north")
  content((1, -0.12), $bold(F)_(i j)$, anchor: "north")
  particle(i, radius: 0.13)
  particle(j, radius: 0.13)
  content((-0.1, 1.95), $m_i$, anchor: "south-east")
  content((2.9, -0.15), $m_j$, anchor: "north-west")

  group({
    translate((4.4, 0.2))
    content((1.9, 2.8), [fuerte])
    line(i, j, stroke: 0.6pt)
    // Along the line that joins the particles.
    vector(i, (i, 34%, j))
    vector(j, (j, 34%, i))
    content((0.3, 1.95), $bold(F)_(j i)$, anchor: "west")
    content((3, 0), $bold(F)_(i j)$, anchor: "west")
    particle(i, radius: 0.13)
    particle(j, radius: 0.13)
    content((-0.18, 1.85), $m_i$, anchor: "east")
    content((2.7, -0.15), $m_j$, anchor: "north-east")
  })
})
