// 2.3 Infinitesimal rotation of a position vector
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let origin = (0, 0)
  let center = (0, 3.4)
  let (wide, tall) = (3, 0.8)
  let rim(t) = (wide * calc.cos(t), center.at(1) + tall * calc.sin(t))
  let before = rim(-62deg)
  let after = rim(-10deg)

  line(..trace(rim, 0deg, 360deg), stroke: (dash: "dashed", thickness: 1.2pt))
  vector(origin, (0, 5), label: $delta bold(phi)$, anchor: "east")
  line(center, before)
  line(center, after)
  vector(before, after)
  content((2.68, 2.72), $delta bold(r)$, anchor: "west")
  vector(origin, before)
  line(origin, after)
  particle(before)
  particle(after)

  content((origin, 52%, before), $bold(r)$, anchor: "south-east", padding: 0.06)
  content((origin, 45%, after), $bold(r) + delta bold(r)$, anchor: "north-west", padding: 0.06)
  content((0, 1.9), $z$, anchor: "east", padding: 0.15)
  content(origin, $0$, anchor: "north-east", padding: 0.08)
  cetz.angle.angle(origin, before, center, radius: 1, label: $theta$, label-radius: 128%, mark: (start: "stealth", fill: black, scale: 0.5))
  cetz.angle.angle(center, before, after, radius: 1.05, mark: (end: "stealth", fill: black, scale: 0.5))
  content((1.4, 3.13), $delta phi$)
})
