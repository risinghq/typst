// 6.21 Orbits of a harmonic oscillator in (q, p) and in action-angle variables
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let sizes = (0.8, 1.45, 2.1, 2.75)
  for size in sizes {
    circle((0, 0), radius: (size, 0.6 * size))
  }
  plane-axes((-3.4, 3.5), (-2.2, 2.4), labels: ($q$, $p$))
  content((sizes.first(), 0), $q_"max"$, anchor: "south-east", padding: 0.07)

  group({
    set-origin((5, -1.7))
    plane-axes((0, 5.6), (0, 4.1), labels: ($phi$, $J$))
    let turn-end = 4.9
    for level in (0.9, 2, 3.1) {
      line((0, level), (turn-end, level))
    }
    line((turn-end, 0), (turn-end, 3.7), stroke: 0.6pt)
    content((0, 0), $0$, anchor: "north", padding: 0.15)
    content((turn-end, 0), $2 pi$, anchor: "north", padding: 0.15)
  })
})
