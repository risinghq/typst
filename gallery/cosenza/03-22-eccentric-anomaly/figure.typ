// 3.22 Definition of the eccentric anomaly
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, e, anomaly) = (4, 0.66, 46deg)
  let b = a * calc.sqrt(1 - e * e)
  let center = (-a * e, 0)
  let q = (center.at(0) + a * calc.cos(anomaly), a * calc.sin(anomaly))
  let p = (q.at(0), b * calc.sin(anomaly))
  let polar = calc.atan2(p.at(0), p.at(1))
  let arrows = (start: "stealth", end: "stealth", fill: black, scale: 0.6)

  circle(center, radius: a, stroke: 1.1pt)
  circle(center, radius: (a, b), stroke: 1.1pt)
  vector((center.at(0) - a, 0), (a - a * e + 1, 0))
  content((a - a * e + 1, 0), $x$, anchor: "north", padding: 0.15)
  vector((0, 0), (0, a + 0.5), label: $y$, anchor: "east")
  content((0, 0), $0$, anchor: "south-east", padding: 0.1)

  line(center, q, stroke: 0.6pt)
  content((center, 70%, q), $a$, anchor: "south-east", padding: 0.08)
  line(q, (q.at(0), 0), stroke: 0.5pt)
  particle(q, radius: 0.05)
  content(q, $Q$, anchor: "south-west", padding: 0.12)
  particle(p, radius: 0.05)
  content(p, $P$, anchor: "west", padding: 0.14)

  vector((0, 0), p)
  content(((0, 0), 75%, p), $r$, anchor: "east", padding: 0.1)
  turn((0, 0), 0.4, 0deg, polar)
  content((0.5, 0.35), $theta$, anchor: "west", padding: 0.05)
  turn(center, 0.7, 0deg, anomaly, label: $psi$, gap: 0.25)

  line(center, (center.at(0), b), stroke: 0.5pt, mark: arrows)
  content((center.at(0), b / 2), $b$, anchor: "east", padding: 0.12)
  line((center.at(0) - a, -0.3), (center.at(0), -0.3), stroke: 0.5pt, mark: arrows)
  content((center.at(0) - a / 2, -0.3), $a$, anchor: "north", padding: 0.1)
  line((center.at(0), -0.3), (0, -0.3), stroke: 0.5pt, mark: arrows)
  content((center.at(0) / 2, -0.3), $a e$, anchor: "north", padding: 0.1)
})
