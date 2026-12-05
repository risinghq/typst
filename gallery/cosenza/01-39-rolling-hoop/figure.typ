// 1.39 A hoop rolling down an incline
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let slope = 22deg
  let radius = 0.85
  let length = 6.4
  let bottom = (6, 0)
  // The point `along` up the plane from its foot, and `above` it.
  let at(along, above) = (
    bottom.at(0) - along * calc.cos(slope) + above * calc.sin(slope),
    along * calc.sin(slope) + above * calc.cos(slope),
  )
  let rolled = 3.5
  let contact = at(rolled, 0)
  let center = at(rolled, radius)
  let dotted = (dash: "dotted", thickness: 0.7pt)

  line((at(length, 0).at(0), 0), bottom)
  line(at(length, 0), bottom)
  for end in (length, 0) {
    line(at(end, 0), at(end, radius), stroke: dotted)
  }
  circle(center, radius: radius)
  vector(at(length, radius), center, label: $x$, at: 45%, anchor: "south-west", padding: 0.08)
  vector(center, at(0, radius), label: $l - x$, at: 50%, anchor: "south-west", padding: 0.08)
  content(at(length, radius), $O$, anchor: "south-east", padding: 0.08)
  particle(center, radius: 0.05)

  // The marked radius has turned `theta` from the one that touches the plane.
  line(center, contact, stroke: dotted)
  line(center, (rel: (236deg - slope, radius), to: center))
  arc(center, radius: 0.38, start: 236deg - slope, stop: 270deg - slope, anchor: "origin")
  content((rel: (253deg - slope, 0.62), to: center), $theta$)

  line(contact, (contact.at(0), 0), stroke: dotted)
  content((contact.at(0), contact.at(1) / 2), $h$, anchor: "east", padding: 0.12)
  cetz.angle.angle(bottom, at(1, 0), (0, 0), radius: 1.4, label: $alpha$, label-radius: 75%)
})
