// 3.15 Parameters of the elliptic orbit
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, e) = (4, 0.7)
  let q = a * (1 - e * e)
  let b = a * calc.sqrt(1 - e * e)
  let center = -a * e
  let (near, far) = (a * (1 - e), a * (1 + e))
  let arrow = (end: "stealth", fill: black, scale: 0.6)

  plane-axes((-far - 0.6, near + 0.8), (-b - 0.4, b + 1.4))
  circle((center, 0), radius: (a, b), stroke: 1.4pt)
  content((0, 0), $0$, anchor: "north-east", padding: 0.12)

  let p = conic(q, e, 140deg)
  line((0, 0), p, (2 * center, 0), stroke: 0.5pt)
  particle(p, radius: 0.06, fill: white)
  content(p, $P$, anchor: "south", padding: 0.2)

  line((-0.05, 0.3), (-far, 0.3), stroke: 0.5pt, mark: arrow)
  content((center - 0.9, 0.3), box(fill: white, inset: 1.5pt, $r_"max"$))
  vector((0, 0), conic(q, e, 58deg), label: $r$, at: 75%, anchor: "south-east", padding: 0.06)
  turn((0, 0), 0.55, 0deg, 58deg, label: $theta$, gap: 0.22)
  cetz.decorations.brace((near, -0.12), (0.05, -0.12), amplitude: 0.22, name: "near")
  content("near.content", $r_"min"$, anchor: "north", padding: -0.05)

  line((center, -b), (center, b), stroke: 0.5pt)
  content((center, -b / 2), $b$, anchor: "west", padding: 0.12)

  let base = -b - 0.35
  line((near, 0.9), (near, base - 0.2), stroke: 0.5pt)
  line((center, -b), (center, base - 0.2), stroke: 0.5pt)
  line((center, base), (near, base), stroke: 0.5pt, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.6))
  content((center + 0.75 * a, base), box(fill: white, inset: 2pt, $a$))
  cetz.decorations.brace((0, base - 0.2), (center, base - 0.2), name: "offset")
  content("offset.content", $a - r_"min" = a e$, anchor: "north", padding: -0.05)
})
