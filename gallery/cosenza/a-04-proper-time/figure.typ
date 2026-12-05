// A.4 Proper time between two events at one place
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/frames.typ": frame, velocity

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let place = 1.2
  let size = (3.4, 2.8, 1.7)

  // An event: a flash above the place where it happens.
  let flash(center) = {
    let points = range(16).map(i => {
      let radius = if calc.even(i) { 0.22 } else { 0.1 }
      let angle = i * 22.5deg
      (center.at(0) + radius * calc.cos(angle), center.at(1) + radius * calc.sin(angle))
    })
    line(..points, close: true, stroke: 0.5pt)
  }

  for (height, time) in ((4.4, $t_1$), (0, $t_2 > t_1$)) {
    frame((0, height), [S], lengths: size)
    let center = (place, height + 0.72)
    line((place, height), (place, height + 0.5), stroke: dotted)
    flash(center)
    content((place, height + 0.98), time, anchor: "south")
    content((place, height), $x$, anchor: "north", padding: 0.12)
  }
  frame((5.6, 2.2), [S'], labels: ($x'$, $y'$, $z'$), name: $O'$, lengths: (3, 3, 1.1))
  velocity((5.6, 3.75), 1.3)
})
