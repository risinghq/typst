// 6.24 The orbits of the particle on a cylinder in the planes (z, p_z) and (θ, p_θ)
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let (top, momentum) = (3, 2.3)
  plane-axes((-1.4, 4.6), (-2.9, 3.6), labels: ($z$, $p_z$))
  let orbit(p) = (top * (1 - calc.pow(p / momentum, 2)), p)
  line(..trace(orbit, momentum, -momentum), stroke: 1.2pt)
  line((0, -momentum), (0, momentum), stroke: 1.2pt)
  let head(from, to) = line(from, to, stroke: none, mark: (end: "stealth", fill: black))
  head(orbit(1.45), orbit(1.25))
  head(orbit(-1.25), orbit(-1.45))
  head((0, 0.8), (0, 1.1))
  content((0, momentum), $p_z^*$, anchor: "east", padding: 0.15)
  content((0, -momentum), $-p_z^*$, anchor: "east", padding: 0.15)
  content((0, 0), $0$, anchor: "north-east", padding: 0.1)
  content((top, 0), $h$, anchor: "south-east", padding: 0.12)

  group({
    set-origin((6.6, -1.2))
    plane-axes((0, 4.8), (0, 3.7), labels: ($theta$, $p_theta$))
    let turn-end = 3.7
    line((0, 2.4), (turn-end, 2.4), stroke: 1.2pt)
    head((1.8, 2.4), (2.1, 2.4))
    line((turn-end, 0), (turn-end, 2.4), stroke: dashed)
    content((0, 0), $0$, anchor: "north", padding: 0.15)
    content((turn-end, 0), $2 pi$, anchor: "north", padding: 0.15)
  })
})
