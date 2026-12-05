// 6.9 Evolution of an ensemble in phase space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let path-paint = rgb("#b01070")

#cetz.canvas({
  import cetz.draw: *
  axes(oblique(angle: 55deg), (5.4, 5.8, 4.6), labels: ($x_1$, $x_2$, $x_3$))

  catmull((0.35, 1.9), (0.8, 2.6), (1.6, 2.35), (2.1, 1.75), (1.9, 0.95), (1.25, 0.65), (1.05, 1.1), (0.4, 1.25), close: true)
  catmull((3.1, 3.35), (4, 3.65), (4.35, 4.5), (4.7, 4.55), (4.85, 3.85), (5.5, 3.55), (5.1, 3.1), (5.6, 2.2), (4.8, 2.45), (3.9, 2), (3.55, 2.5), (4.2, 2.9), (3.7, 3.15), close: true)

  let flow(from, bend, to) = {
    bezier(from, to, bend, stroke: path-paint + 0.7pt, mark: (end: "stealth", fill: path-paint))
    particle(from, radius: 0.05, fill: path-paint)
  }
  flow((0.75, 2), (2.8, 2.35), (4.55, 3.85))
  flow((0.9, 1.65), (3.1, 1.75), (4.6, 3.35))
  flow((1.25, 1.05), (3.4, 0.8), (4.3, 2.4))

  content((0.75, 2.85), $Gamma(t)$, anchor: "south", padding: 0.08)
  content((4.9, 4.65), $Gamma(t + d t)$, anchor: "south-west", padding: 0.05)
  content((1.25, 1.1), $bold(x)(t)$, anchor: "south", padding: 0.12)
  content((4.45, 2.4), $bold(x)(t + d t)$, anchor: "north-west", padding: 0.3)
})
