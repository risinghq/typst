// 3.36 A beam of particles incident on a target at f
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (height, length, impact) = (1.1, 2.3, 0.96)

  circle((0, 0), radius: (0.32, height))
  for y in (-0.96, -0.72, -0.48, -0.24, 0.24, 0.48, 0.72, 0.96) {
    vector((0, y), (length, y))
  }
  line((0, 0), (4.9, 0), stroke: 1.6pt)
  line((4.9, -1.5), (5.9, -1), (5.9, 1.65), (4.9, 1.15), close: true, fill: luma(200), stroke: 0.6pt)
  line((5.9, 0), (7.7, 0), stroke: 1.6pt)
  particle((7.7, 0), radius: 0.16, fill: gray)
  content((7.7, 0), $f$, anchor: "north-west", padding: 0.18)

  line((3.7, 0), (3.7, impact), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.6))
  line((3.52, impact), (3.88, impact), stroke: 0.5pt)
  content((3.7, impact / 2), $b$, anchor: "west", padding: 0.12)
  content((0.6, height), $bold(v)_0$, anchor: "south", padding: 0.1)
})
