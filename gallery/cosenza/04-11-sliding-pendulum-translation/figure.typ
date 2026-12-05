// 4.11 Sliding pendulum: translation mode
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (support, bob) = ((0, 0), (0, -2.8))
  line((-2.8, 0), (3.2, 0), stroke: 0.5pt + luma(130))
  line(support, bob, stroke: 1.2pt)
  particle(support, radius: 0.28)
  particle(bob, radius: 0.28)
  vector((0, 0.55), (0.95, 0.55))
  content((0.45, 0.65), $a_1$, anchor: "south")
  content(bob, $a_2 = 0$, anchor: "west", padding: 0.45)
})
