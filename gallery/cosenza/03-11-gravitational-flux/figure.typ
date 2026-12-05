// 3.11 Flux of the gravitational field and the solid angle of an area element
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let red = rgb("#c00000")
  let element = rgb("#d5f0f0")
  let arrow(from, to, paint: black) = line(from, to, stroke: 0.9pt + paint, mark: (end: "stealth", fill: paint, scale: 0.7))

  // Left: a closed surface around the mass.
  merge-path(
    close: true,
    fill: gradient.linear(luma(235), luma(135), angle: 30deg),
    stroke: 0.7pt,
    {
      bezier((0, 0.9), (1.7, 2.9), (0.1, 1.8), (0.8, 2.6))
      bezier((1.7, 2.9), (4.4, 3.2), (2.6, 3.2), (3.8, 3.6))
      bezier((4.4, 3.2), (4.7, 1), (4.9, 2.8), (5.1, 1.6))
      bezier((4.7, 1), (1.8, 0), (4.2, 0.2), (3, 0))
      bezier((1.8, 0), (0, 0.9), (0.8, 0), (0, 0.4))
    },
  )
  content((0.75, 2.75), $S$, anchor: "south-east", padding: 0.08)
  content((1, 1.1), $sans(V)$)
  let mass = (2.45, 1.45)
  let patch = (3.65, 3.17)
  line(mass, patch, stroke: dashed)
  line((3.4, 3.07), (3.9, 3.09), (3.84, 3.31), (3.42, 3.29), close: true, fill: element, stroke: 0.6pt)
  arrow(patch, (mass, 55%, patch))
  content((mass, 52%, patch), $r$, anchor: "south-east", padding: 0.1)
  content((mass, 68%, patch), $bold(g)$, anchor: "north-west", padding: 0.14)
  arrow(patch, (3.8, 4.6))
  content((3.8, 4.6), $hat(bold(n))$, anchor: "east", padding: 0.12)
  arrow(patch, (4.65, 4.5), paint: red)
  content((4.65, 4.35), $hat(bold(r))$, anchor: "west", padding: 0.12)
  content((3.4, 3.3), $d A$, anchor: "south-east", padding: 0.06)
  particle(mass, radius: 0.18)
  content(mass, $m$, anchor: "south-east", padding: 0.24)

  // Right: the cone that the element subtends at the mass.
  let source = (7.4, 0.2)
  let target = (11, 3.1)
  line(source, (9.85, 3.35), stroke: 0.4pt + gray)
  line(source, (11.35, 1.95), stroke: 0.4pt + gray)
  circle((9.05, 1.52), radius: (0.18, 0.4), angle: 38deg, fill: luma(180), stroke: 0.5pt)
  group({
    rotate(38deg, origin: (10.6, 2.65))
    circle((10.6, 2.65), radius: (0.3, 0.9), fill: luma(165), stroke: 0.5pt)
  })
  line(source, (10.5, 2.7), stroke: 0.6pt)
  line((10.5, 2.7), target, stroke: dashed)
  line((9.85, 3.4), (12, 3.25), (11.8, 2.6), (9.7, 2.78), close: true, fill: element.transparentize(30%), stroke: 0.5pt)
  content((11.35, 2.95), $d A$)
  arrow(target, (11.05, 4.9))
  content((11.05, 4.65), $hat(bold(n))$, anchor: "east", padding: 0.14)
  arrow(target, (12.5, 4.1), paint: red)
  content((12.5, 4.1), $hat(bold(r))$, anchor: "west", padding: 0.12)
  arc-through((11.03, 3.85), (11.38, 3.78), (11.63, 3.52), stroke: 0.4pt)
  content((11.45, 3.85), $theta$, anchor: "south-west", padding: 0.04)
  arc-through((11.25, 2.65), (11.2, 2.3), (10.98, 2.12), stroke: dotted)
  content((11.3, 2.2), $theta$, anchor: "west", padding: 0.06)
  content((9.3, 2), $r$, anchor: "south-east", padding: 0.06)
  line((10.9, 1.2), (10.65, 2.2), stroke: 0.4pt, mark: (end: "stealth", fill: black, scale: 0.6))
  content((10.9, 1.2), $d A cos theta$, anchor: "north", padding: 0.08)
  line((9, 0.45), (9.1, 1.2), stroke: 0.4pt, mark: (end: "stealth", fill: black, scale: 0.6))
  content((9, 0.45), $d Omega$, anchor: "north", padding: 0.08)
  particle(source, radius: 0.18)
  content(source, $m$, anchor: "south-east", padding: 0.24)
})
