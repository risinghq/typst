// 3.37 Scattering into the solid angle dΩ
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let radius = 3.4
  let (near, far) = (50deg, 66deg)
  let on(angle, r: radius) = (r * calc.cos(angle), r * calc.sin(angle))
  // The smaller impact parameter scatters through the larger angle.
  let (inner, outer) = (0.55, 0.85)
  let (left, edge, rx) = (-3.7, on(far).at(0), 0.42)
  let arrows = (start: "stealth", end: "stealth", fill: black, scale: 0.5)

  rect((-4.5, -4.2), (5.2, 4.2), fill: rgb("#fdeac4"), stroke: none)
  arc((0, 0), radius: radius, start: -85deg, stop: 118deg, anchor: "origin", stroke: 0.7pt)

  let (front, back) = (on(far), on(near))
  circle((back.at(0), 0), radius: (rx, back.at(1)), fill: luma(205), stroke: 0.6pt)
  line(front, back, (back.at(0), -back.at(1)), (front.at(0), -front.at(1)), fill: luma(205), stroke: none)
  line(front, back, stroke: 0.6pt)
  line((front.at(0), -front.at(1)), (back.at(0), -back.at(1)), stroke: 0.6pt)
  circle((edge, 0), radius: (rx, front.at(1)), fill: luma(150), stroke: 0.6pt)
  circle((edge, 0), radius: (0.17, 2.3), fill: rgb("#fdeac4"), stroke: 0.6pt)

  line((-4.2, 0), (4.4, 0), stroke: (dash: "dash-dotted", thickness: 0.6pt))
  circle((-2.5, 0), radius: (0.16, outer), stroke: 0.6pt)
  circle((-2.5, 0), radius: (0.11, inner), stroke: 0.6pt)
  for (impact, angle) in ((inner, far), (outer, near)) {
    let end = on(angle)
    bezier((left, impact), end, (0, impact), (rel: (-1.5 * calc.cos(angle), -1.5 * calc.sin(angle)), to: end), stroke: 0.7pt)
    line((0, 0), end, stroke: dashed)
  }
  turn((0, 0), 0.65, 0deg, (near + far) / 2)
  content((0.62, 0.42), $chi$, anchor: "west", padding: 0.05)

  arc((0, 0), radius: radius + 0.18, start: near, stop: far, anchor: "origin", stroke: 0.5pt, mark: arrows)
  content(on((near + far) / 2, r: radius + 0.28), $d chi$, anchor: "south-west", padding: 0.02)

  let height = on((near + far) / 2).at(1)
  line((on((near + far) / 2).at(0), height), (4.3, height), stroke: 0.5pt)
  line((4.1, 0), (4.1, height), stroke: 0.5pt, mark: arrows)
  content((4.15, height / 2), std.rotate(90deg, reflow: true)[$r sin chi$], anchor: "west", padding: 0.1)

  line((-3.3, 0), (-3.3, inner), stroke: 0.5pt, mark: arrows)
  content((-3.45, inner / 2), $b$, anchor: "east", padding: 0.05)
  vector((-3.3, outer + 0.45), (-3.3, outer))
  content((-3.3, outer + 0.45), $d b$, anchor: "south", padding: 0.08)

  callout((-1.2, -1.5), (edge - 0.1, -2.75), $d Omega$, anchor: "south-east")
  callout((3.2, -3.55), (2.05, -2.55), $d A$, anchor: "north-west")
})
