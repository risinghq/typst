// 4.12 Sliding pendulum: opposed mode
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  // The two extremes: the support moves one way as the bob swings the other.
  for (center, side) in ((0, 1), (6.4, -1)) {
    let support = (center, 0)
    let bob = hanging(support, 3.4, -35deg * side)
    line((center - 2.6, 0), (center + 2.6, 0), stroke: 0.5pt + luma(130))
    line(support, hanging(support, 3.2, 0deg), stroke: dashed)
    line(support, bob, stroke: 1.4pt)
    particle(support, radius: 0.24)
    particle(bob, radius: 0.24)
    vector((center - 0.45 * side, 0.55), (center + 0.45 * side, 0.55))
    content((center, 0.65), $a_1$, anchor: "south")
    turn(support, 1.35, -90deg, -90deg - 35deg * side)
    content(hanging(support, 1.8, -17deg * side), $a_2$)
  }
})
