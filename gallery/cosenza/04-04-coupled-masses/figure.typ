// 4.4 Two masses joined by horizontal springs
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/chain.typ": balls, measure, springs

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let wall = 9.4
  let rest = (3.1, 6.3)
  let moved = (4.7, 7.6)
  let lower = -3.4

  for y in (0, lower) {
    for x in (0, wall) {
      line((x, y - 0.5), (x, y + 0.5), stroke: 2pt + luma(90))
    }
  }
  for x in (0, wall) {
    line((x, -0.5), (x, if x == 0 { lower - 1.8 } else { -0.5 }), stroke: 0.5pt)
  }
  for (from, to) in rest.zip(moved) {
    line((from, -0.3), (from, -2.6), stroke: dotted)
    line((to, lower + 0.3), (to, -2.2), stroke: dotted)
  }

  springs(0, (0, ..rest, wall))
  balls(0, rest)
  vector((wall, 0), (wall + 0.7, 0))
  content((wall + 0.7, 0), $x$, anchor: "south", padding: 0.15)
  for x in (1.55, 4.7, 7.85) {
    content((x, 0.3), $k$, anchor: "south")
  }
  for x in rest {
    content((x, 0.3), $m$, anchor: "south")
  }
  measure(0, rest.at(0), -0.85, $x_01$)
  measure(..rest, -0.85, $l$, both: true)
  measure(0, rest.at(1), -1.5, $x_02$)

  measure(rest.at(0), moved.at(0), -2.4, $eta_1$)
  measure(rest.at(1), moved.at(1), -2.4, $eta_2$)
  springs(lower, (0, ..moved, wall))
  balls(lower, moved)
  measure(0, moved.at(0), lower - 0.85, $x_1$)
  measure(..moved, lower - 0.85, $l'$, both: true)
  measure(0, moved.at(1), lower - 1.5, $x_2$)
})
