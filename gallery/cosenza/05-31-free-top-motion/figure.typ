// 5.31 Free motion of a top
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": beside, cone, section, swirl

#set page(width: auto, height: auto, margin: 4mm)

#let x3 = (4, 3.4)
#let tip = (2.3, 3.6)

#cetz.canvas({
  import cetz.draw: *
  let axis(end, label, anchor) = {
    line((0, 0), end, mark: (end: "stealth", fill: black))
    content(end, label, anchor: anchor, padding: 0.1)
  }
  cone(x3, 2.4, 0.9, 0.35)
  axis((0, 4.9), $z$, "west")
  axis((-3.4, 0), $x_1$, "north")
  axis((2.4, -2.1), $x_2$, "north-west")
  axis(x3, $x_3$, "south-west")
  content((0, 4.9), $bold(l)$, anchor: "east", padding: 0.15)
  vector((0, 0), tip, label: $bold(Omega)$, anchor: "south-west")

  // The circle that Omega sweeps around l.
  let height = tip.at(1)
  circle((0, height), radius: (tip.at(0), 0.55), stroke: (dash: "dotted", thickness: 0.9pt))
  for (turned, ahead) in ((60deg, 68deg), (130deg, 138deg), (230deg, 238deg), (310deg, 318deg)) {
    let at(a) = (tip.at(0) * calc.cos(a), height + 0.55 * calc.sin(a))
    mark(at(turned), at(ahead), symbol: "stealth", fill: black, scale: 0.7)
  }
  content((-0.35, 3.15), $dot(phi)$, anchor: "north-east", padding: 0.05)

  // The circle that Omega sweeps around x3.
  let length = calc.sqrt(x3.map(c => c * c).sum())
  let along = (tip.at(0) * x3.at(0) + tip.at(1) * x3.at(1)) / length
  let aside = (tip.at(0) * x3.at(1) - tip.at(1) * x3.at(0)) / length
  let wide = calc.abs(aside)
  line(..section(x3, along, wide, 0.35), close: true, stroke: (dash: "dashed", thickness: 0.6pt))
  swirl(x3, along + 0.75, 0.45, 0.18)
  content(beside(x3)(along + 0.75, 0.55), $omega = dot(psi)$, anchor: "north-west", padding: 0.05)

  let foot = beside(x3)(along, 0)
  line(tip, foot, stroke: dotted)
  line((0, height), tip, stroke: dashed)
  circle(foot, radius: 0.06, fill: black)
  content(foot, $Omega_3$, anchor: "north-west", padding: 0.14)

  turn((0, 0), 2.5, 90deg, calc.atan2(..x3), label: $theta$, gap: 0.3)

  // The part of Omega across x3, which turns in the plane of x1 and x2.
  let flat = (0.75, -1.25)
  vector((0, 0), flat)
  line(flat, (1.43, -1.25), stroke: dotted)
  line(flat, (-0.75, 0), stroke: dotted)
  content((-0.75, 0), $Omega_1$, anchor: "south", padding: 0.12)
  content((1.43, -1.25), $Omega_2$, anchor: "south-west", padding: 0.08)
  arc((0, 0), start: 180deg, stop: 301deg, radius: 0.75, anchor: "origin", stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.7))
  content((-0.55, -0.7), $omega t$, anchor: "north-east", padding: 0.05)
})
