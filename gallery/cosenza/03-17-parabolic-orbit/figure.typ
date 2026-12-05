// 3.17 Parabolic orbit with its focus and directrix
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let q = 2.6
  let orbit(angle) = conic(q, 1, angle)
  let p = orbit(115deg)

  plane-axes((-3.4, 4.1), (-3.6, 4.5))
  line(..trace(orbit, -112deg, 120deg, samples: 160), stroke: 0.8pt)
  content((0, 0), $f$, anchor: "north-east", padding: 0.12)
  content((0, q), $q$, anchor: "north-east", padding: 0.18)

  line((q, -3.6), (q, 4.4), stroke: 0.5pt + luma(110))
  content((q, 1.3), std.rotate(90deg, reflow: true)[directrix], anchor: "west", padding: 0.1)

  particle(p, radius: 0.05)
  content(p, $P$, anchor: "south", padding: 0.15)
  line((0, 0), p, stroke: 0.5pt)
  content((p, 50%, (0, 0)), $d_1$, anchor: "north-east", padding: 0.08)
  line(p, (q, p.at(1)), stroke: 0.5pt)
  content((p.at(0) / 2 + q / 2 + 0.4, p.at(1)), box(fill: white, inset: 2pt, $d_2$))

  line((0, 0), orbit(60deg), stroke: 0.5pt)
  content(((0, 0), 62%, orbit(60deg)), $r$, anchor: "south-east", padding: 0.08)
  turn((0, 0), 0.65, 0deg, 60deg, label: $theta$, gap: 0.22)
  content((q / 4, 0), $r_"min"$, anchor: "north", padding: 0.15)

  line((0, -3.25), (q, -3.25), stroke: 0.5pt, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.6))
  content((q / 2, -3.25), {
    set text(top-edge: "bounds", bottom-edge: "bounds")
    box(fill: white, inset: 2pt, $q$)
  })
})
