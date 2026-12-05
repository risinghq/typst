// 1.25 The cycloid traced by a rolling circle
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let r = 1.2
  // The point `P` after the circle has rolled through `t`, with y downward.
  let cycloid(t) = (r * (t.rad() - calc.sin(t)), -r * (1 - calc.cos(t)))
  let center(t) = (r * t.rad(), -r)

  plane-axes((0, 10), (0, -3.6), labels: ($X$, $y$))
  line(..trace(cycloid, 0deg, 415deg), stroke: (dash: "dashed", thickness: 1.1pt))

  for t in (0deg, 180deg, 360deg) {
    circle(center(t), radius: r, stroke: 1.1pt)
    line((r * t.rad(), 0), (r * t.rad(), -2 * r))
    particle(cycloid(t))
  }

  // How far the circle has turned, at each of the three positions.
  line(center(0deg), (rel: (130deg, r)))
  arc(center(0deg), radius: 0.55, start: 90deg, stop: 130deg, anchor: "origin")
  content((-0.28, -0.35), $theta$)
  content((-0.55, -0.85), $R$, anchor: "east", padding: 0)
  content((0, -1.75), $theta = 0$, anchor: "east", padding: 0.12)
  let turned = (end: "stealth", fill: black, scale: 0.6)
  arc(center(180deg), radius: 0.45, start: 90deg, stop: 270deg, anchor: "origin", mark: turned)
  content((rel: (-0.5, 0), to: center(180deg)), $theta = pi$, anchor: "east", padding: 0.05)
  arc(center(360deg), radius: 0.45, start: 90deg, stop: 440deg, anchor: "origin", mark: turned)
  content((rel: (r, 0.25), to: center(360deg)), $theta = 2 pi$, anchor: "west")

  content((0, 0.15), $(0, 0)$, anchor: "south-east")
  content((0.1, 0.15), $P$, anchor: "south-west")
  content((rel: (0, -0.18), to: cycloid(180deg)), $P$, anchor: "north")
  content((rel: (0, 0.18), to: cycloid(360deg)), $P$, anchor: "south")
})
