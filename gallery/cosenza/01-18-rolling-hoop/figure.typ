// 1.18 Hoop rolling without slipping
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = projection(20deg, 22deg)
  let heading = 62deg
  let radius = 1.3
  let along = (calc.cos(heading), calc.sin(heading), 0)
  let contact = along.map(c => 4.4 * c)
  let center = (contact.at(0), contact.at(1), radius)
  let origin = view((0, 0, 0))

  vector(origin, view((0, 6.2, 0)), label: $y$)
  vector(origin, view((5.2, 0, 0)), label: $x$, anchor: "south-east")
  vector(origin, view((0, 0, 3.2)), label: $z$, anchor: "east")

  // The point of the hoop's plane at an angle from its lowest point, towards
  // the origin.
  let spoke(angle, reach) = view((
    center.at(0) - reach * calc.sin(angle) * along.at(0),
    center.at(1) - reach * calc.sin(angle) * along.at(1),
    radius - reach * calc.cos(angle),
  ))

  line(origin, view(contact))
  line(..orbit(view, center, along.map(c => radius * c), (0, 0, radius)))
  line(view(contact), view(center), spoke(55deg, radius))
  vector(view(contact), view(along.map(c => 6 * c)), label: $bold(v)$, anchor: "south-west")
  content(view(contact), $P$, anchor: "north", padding: 0.15)
  content((view(contact), 82%, view(center)), $R$, anchor: "west", padding: 0.08)
  line(..range(0, 12).map(i => spoke(i * 5deg, 0.35 * radius)))
  content(spoke(27deg, 0.64 * radius), $phi$)

  line(..orbit(view, (0, 0, 0), (1.1, 0, 0), (0, 1.1, 0), from: 0deg, to: heading))
  content(view((1.65 * calc.cos(30deg), 1.65 * calc.sin(30deg), 0)), $theta$)

  // The same hoop seen face on, with the arc it has rolled.
  let face = (10, 0.2)
  let big = 1.8
  let hub = (face.at(0), face.at(1))
  let end(angle) = (hub.at(0) + big * calc.cos(angle), hub.at(1) + big * calc.sin(angle))
  circle(hub, radius: big)
  line((7.4, face.at(1) - big), (12.6, face.at(1) - big))
  line(hub, end(-120deg))
  line(hub, end(-60deg))
  arc(
    (hub.at(0) + 0.55 * calc.cos(-120deg), hub.at(1) + 0.55 * calc.sin(-120deg)),
    start: -120deg,
    stop: -60deg,
    radius: 0.55,
  )
  content((hub.at(0), hub.at(1) - 0.8), $d phi$)
  arc(
    (hub.at(0) + 1.25 * calc.cos(120deg), hub.at(1) + 1.25 * calc.sin(120deg)),
    start: 120deg,
    stop: 60deg,
    radius: 1.25,
    mark: (end: "stealth", fill: black, scale: 0.7),
  )
  content((hub.at(0), hub.at(1) + 1.45), $d s$)
  content((hub.at(0) - 0.65, hub.at(1) - 0.7), $R$, anchor: "east")
  content((face.at(0), face.at(1) - big - 0.1), $P$, anchor: "north")
})
