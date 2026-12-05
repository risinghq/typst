// 6.7 Trajectories that the uniqueness theorem forbids in phase space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let head = (end: "stealth", fill: black)
  let path(..points) = hobby(..points, stroke: 1pt)
  // An arrow head on a path, from `from` toward `to`.
  let heading(from, to) = line(from, to, stroke: none, mark: head)
  let panel(at, body) = group({
    set-origin((at, 0))
    plane-axes((0, 3.6), (0, 3.3), labels: ($x_1$, $x_2$))
    body
  })

  // Two trajectories leave one point.
  panel(0, {
    let start = (0.7, 2)
    path(start, (1.7, 2.05), (2.9, 2.5))
    path(start, (1.5, 1.45), (2, 0.85), (2.8, 0.6))
    heading((1.1, 1.98), (1.45, 2))
    heading((1.35, 1.58), (1.62, 1.33))
    particle(start)
    content(start, $bold(x)(0)$, anchor: "south", padding: 0.22)
  })

  // Two trajectories cross.
  panel(5, {
    let (high, low) = ((0.7, 2.75), (0.7, 0.65))
    path(high, (1.5, 2.2), (2.3, 1.35), (3.2, 1.3))
    path(low, (1.7, 0.75), (2.6, 1.35), (3.2, 2.1))
    heading((1.25, 2.42), (1.55, 2.15))
    heading((1.05, 0.64), (1.45, 0.69))
    heading((2.75, 1.52), (3.02, 1.85))
    heading((2.75, 1.27), (3.05, 1.27))
    particle(high)
    particle(low)
    content(high, $bold(x)(0)$, anchor: "south-west", padding: 0.12)
    content(low, $bold(x)'(0)$, anchor: "south-west", padding: 0.16)
  })

  // A trajectory crosses itself.
  panel(10, {
    let start = (0.8, 2.5)
    path(start, (1.7, 2.1), (2.3, 1.3), (1.6, 0.85), (1.15, 1.3), (1.8, 1.95), (3.1, 2))
    heading((1.2, 2.35), (1.52, 2.21))
    heading((2.28, 1.45), (2.31, 1.2))
    heading((1.17, 1.2), (1.2, 1.45))
    heading((2.65, 2.06), (3, 2.01))
    particle(start)
    content(start, $bold(x)(0)$, anchor: "south", padding: 0.22)
  })
})
