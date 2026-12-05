// 5.16 An ellipsoid turning about two perpendicular axes
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (a, b) = (3.6, 1.5)
// Half-widths of the horizontal and vertical sections seen almost edge on.
#let (flat, thin) = (0.34, 0.38)

#cetz.canvas({
  import cetz.draw: *
  let hidden = (dash: "dashed", thickness: 1pt)
  let section(radius, from, to, ..style) = arc((0, 0), start: from, stop: to, radius: radius, anchor: "origin", ..style)

  circle((0, 0), radius: (a, b), stroke: 1.2pt)
  section((a, flat), 180deg, 360deg, stroke: 1.2pt)
  section((a, flat), 0deg, 180deg, stroke: hidden)
  section((thin, b), 90deg, 270deg, stroke: 1.2pt)
  section((thin, b), -90deg, 90deg, stroke: hidden)

  vector((-a - 0.8, 0), (a + 1.4, 0))
  vector((0, -b - 1.5), (0, b + 1.5))
  vector((0, 0), (1.45, 0.85))
  content((1.45, 0.85), $x_1$, anchor: "west", padding: 0.08)
  vector((0, 0), (-1.05, 0.85))
  content((-1.05, 0.85), $x_2$, anchor: "east", padding: 0.1)

  content((-a - 0.5, 0), $A$, anchor: "south", padding: 0.15)
  content((a + 0.2, 0.12), $B$, anchor: "south-west", padding: 0.06)
  content((a + 1.4, 0), $x_3$, anchor: "north", padding: 0.15)
  content((0, b + 1.1), $D$, anchor: "east", padding: 0.15)
  content((0, -b - 0.3), $C$, anchor: "east", padding: 0.15)

  let turning = (stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.7))
  arc((a + 0.85, 0), start: -140deg, stop: 140deg, radius: (0.18, 0.46), anchor: "origin", ..turning)
  content((a + 0.85, 0.46), $omega$, anchor: "south", padding: 0.1)
  arc((0, -b - 0.85), start: 130deg, stop: 410deg, radius: (0.48, 0.17), anchor: "origin", ..turning)
  content((0.48, -b - 0.85), $nu$, anchor: "west", padding: 0.1)
})
