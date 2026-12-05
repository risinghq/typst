// 4.6 Linear triatomic model of the CO2 molecule
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/chain.typ": balls, measure, springs

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let rest = (1.4, 4.4, 7.4)
  let moved = (2.4, 6.4, 8.9)
  let lower = -4

  line((0, 0.4), (0, lower - 2.2), stroke: 0.5pt)
  line((0, 0), (rest.at(0), 0))
  vector((rest.at(2), 0), (8.8, 0), label: $x$)
  for (from, to) in rest.zip(moved) {
    line((from, -0.3), (from, -3.2), stroke: dotted)
    line((to, lower + 0.3), (to, -3), stroke: dotted)
  }

  springs(0, rest)
  balls(0, rest)
  for (x, label) in rest.zip(($m$, $M$, $m$)) {
    content((x, 0.3), label, anchor: "south")
  }
  for x in (2.9, 5.9) {
    content((x, 0.3), $k$, anchor: "south")
  }
  measure(rest.at(0), rest.at(1), -0.6, $l$, both: true)
  measure(rest.at(1), rest.at(2), -0.6, $l$, both: true)
  for (x, y, label) in rest.zip((-1, -1.55, -2.1), ($x_01$, $x_02$, $x_03$)) {
    measure(0, x, y, label)
  }

  for (from, to, label) in rest.zip(moved, ($eta_1$, $eta_2$, $eta_3$)) {
    measure(from, to, -3.1, label)
  }
  springs(lower, moved)
  balls(lower, moved)
  measure(moved.at(0), moved.at(1), lower - 0.6, $l_1$, both: true)
  measure(moved.at(1), moved.at(2), lower - 0.6, $l_2$, both: true)
  for (x, y, label) in moved.zip((-1, -1.55, -2.1), ($x_1$, $x_2$, $x_3$)) {
    measure(0, x, lower + y, label)
  }
})
