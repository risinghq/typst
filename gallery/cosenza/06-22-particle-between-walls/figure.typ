// 6.22 A particle bouncing between two parallel walls, in space and in (q, p)
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": extent

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let (gap, half) = (3.4, 1.6)
  for (edge, outward) in ((0, -0.3), (gap, 0.3)) {
    rect((edge, -half), (edge + outward, half), fill: luma(190), stroke: 0.6pt)
    line((edge, -half), (edge, half), stroke: 1.6pt)
  }
  particle((1.3, 0.25), radius: 0.13, fill: luma(130))
  vector((1.65, 0.25), (2.7, 0.25), label: $bold(v)$, at: 50%, anchor: "south", padding: 0.12)
  vector((2.7, -0.55), (1.65, -0.55))
  extent((0, -1.35), (gap, -1.35))
  content((gap / 2, -1.35), $L$, frame: "rect", fill: white, stroke: none, padding: 0.1)

  group({
    set-origin((6, 0))
    let (length, momentum) = (3.1, 1.05)
    plane-axes((0, length + 0.9),(-1.6, 1.9), labels: ($q$, $p$))
    let corners = ((0, momentum), (length, momentum), (length, -momentum), (0, -momentum))
    for (from, to) in corners.zip(corners.slice(1) + corners.slice(0, 1)) {
      line(from, to, stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 0.7))
    }
    content((0, momentum), $m v$, anchor: "east", padding: 0.12)
    content((0, 0), $0$, anchor: "east", padding: 0.12)
    content((0, -momentum), $-m v$, anchor: "east", padding: 0.12)
    content((length, 0), $L$, anchor: "south-east", padding: 0.1)
  })
})
