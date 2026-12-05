// 2.4 Coordinates and chaotic motion of the double pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/double-pendulum.typ": swing

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let red = rgb("#f2105a")
  let top = (0, 0)
  let first = hanging(top, 2.6, 24deg)
  let second = hanging(first, 3, 57deg)

  for (pivot, length) in ((top, 1.4), (first, 1.4)) {
    line(pivot, hanging(pivot, length, 0deg), stroke: 0.5pt + luma(110))
  }
  line(top, first, second, stroke: 1pt)
  particle(top, radius: 0.14)
  particle(first, radius: 0.2, fill: red)
  particle(second, radius: 0.24, fill: red)
  content((0.2, -1.05), $theta_1$)
  content((rel: (0.3, -0.85), to: first), $theta_2$)
  content((top, 50%, first), $l_1$, anchor: "south-west", padding: 0.1)
  content((first, 50%, second), $l_2$, anchor: "south-west", padding: 0.1)
  content(first, $m_1$, anchor: "north-east", padding: 0.22)
  content(second, $m_2$, anchor: "north", padding: 0.35)

  // The right panel traces the second bob over 90 s, both rods 1 long.
  group({
    set-origin((7.6, -2))
    rect((-2.9, -2.8), (2.9, 2.3), fill: luma(190), stroke: none)
    let scale = 1.3
    let bobs(state) = {
      let (a, b, ..) = state
      let one = hanging((0, 0), scale, a * 1rad)
      (one, hanging(one, scale, b * 1rad))
    }
    let states = swing(1.9, 1.9, 90, dt: 0.005)
    line(..states.chunks(6).map(chunk => bobs(chunk.first()).last()), stroke: 0.25pt + white)
    let (one, two) = bobs(states.at(150))
    line((0, 0), one, two, stroke: 0.7pt)
    particle(one, radius: 0.08)
    particle(two, radius: 0.1)
  })
})
