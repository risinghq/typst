// 5.33 Gyrocompass
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let shade(light, dark) = gradient.linear(dark, light, angle: 20deg)
  let panel(..corners) = line(..corners, close: true, stroke: 0.5pt, fill: shade(luma(235), luma(110)))
  // An arc that circles the axis through `center`, open on one side.
  let loop(center, rx, ry, from, to) = arc(center, start: from, stop: to, radius: (rx, ry), anchor: "origin", stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 0.8))

  panel((-4, -3), (-4, 0.7), (-2.6, 1.8), (-2.6, -1.9))
  panel((3.4, -3), (3.4, 0.7), (4.8, 1.8), (4.8, -1.9))
  line((-4, -3), (3.4, -3), (4.8, -1.9), (-2.6, -1.9), close: true, stroke: 0.5pt, fill: gradient.linear(black, luma(200), white))

  // The rod along x3 and the disc that spins on it.
  rect((-3.4, -0.09), (3.9, 0.09), stroke: 0.5pt, fill: white)
  circle((0, 0), radius: (0.75, 2), stroke: 1.4pt)
  line((-3.4, 0), (-5, 0), mark: (end: "stealth", fill: black))
  content((-4.7, 0), $x_3$, anchor: "north", padding: 0.15)
  line((0, -3.9), (0, 3.2), mark: (end: "stealth", fill: black))
  content((0, 2.65), $x_2$, anchor: "east", padding: 0.15)
  line((0.75, 0.55), (-1.7, -1.24), mark: (end: "stealth", fill: black))
  content((-1.75, -1.24), $x_1$, anchor: "east", padding: 0.12)

  loop((-2, 0), 0.38, 1, 320deg, 40deg - 1deg)
  loop((2.4, 0), 0.38, 1, 320deg, 40deg - 1deg)
  loop((0, 0), 0.32, 0.9, 320deg, 40deg - 1deg)
  content((2.6, 1.2), $omega$, anchor: "south-west")
  loop((0, -3.45), 0.65, 0.22, 120deg, 420deg)
  content((0.75, -3.45), $theta$, anchor: "west", padding: 0.1)
})
