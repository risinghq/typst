// 3.38 Rutherford's experiment
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (axis, path) = (0.9, 2.1)
  let bend = (4.2, path)
  let exit = (6.5, path + 1.7)

  rect((-0.3, 0), (8.4, 4.1), fill: luma(195), stroke: none)
  line((-0.15, axis), (8.25, axis), stroke: dashed)
  line((0.3, path), (3.1, path))
  bezier((3.1, path), (4.9, path + 0.52), bend, stroke: 1pt)
  line((4.9, path + 0.52), exit, mark: (end: "stealth", fill: black, scale: 0.7))
  line(bend, (6.9, path), stroke: dotted)
  turn(bend, 1.5, 0deg, calc.atan2(0.7, 0.52))
  content((6, path + 0.45), $chi$, anchor: "west", padding: 0.05)

  for offset in (0.12, -0.12) {
    particle((0.2, path + offset), radius: 0.09, fill: blue.darken(30%))
  }
  content((0.2, path + 0.25), $+2$, anchor: "south", padding: 0.05)
  particle((4.2, axis), radius: 0.18, fill: yellow)
  content((4.2, axis - 0.2), $+Z e$, anchor: "north", padding: 0.08)
  line((1.5, axis), (1.5, path), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.6))
  content((1.5, (axis + path) / 2), $b$, anchor: "west", padding: 0.15)
})
