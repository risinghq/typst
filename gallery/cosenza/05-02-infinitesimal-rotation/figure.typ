// 5.2 Infinitesimal rotation of a point of a rigid body
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let height = 4
#let (rx, ry) = (2.8, 0.7)
#let step = 70deg
#let on-rim(angle) = (rx * calc.cos(angle), height + ry * calc.sin(angle))

#cetz.canvas({
  import cetz.draw: *
  let apex = (0, 0)
  let centre = (0, height)
  let (p, q) = (on-rim(0deg), on-rim(-step))

  circle(centre, radius: (rx, ry), stroke: dashed)
  line(apex, (-rx, height), stroke: dashed)
  line(apex, p)
  line(apex, q)
  line(centre, p, stroke: 0.6pt)
  line(centre, q, stroke: 0.6pt)
  vector(centre, (0, height + 1.8), label: $bold(Omega)$, anchor: "west")
  line(apex, centre, stroke: (dash: "dash-dotted", thickness: 0.6pt))
  line(
    ..range(25).map(i => on-rim(-step * (i / 24))),
    stroke: rgb("#c3261c") + 1.8pt,
    mark: (end: "stealth", fill: rgb("#c3261c")),
  )
  line(
    ..range(25).map(i => {
      let a = -step * (i / 24)
      (0.3 * rx * calc.cos(a), height + 0.3 * rx * ry / rx * calc.sin(a) * 1.0)
    }),
    stroke: 0.6pt,
  )
  content((-0.15, height - 0.25), $d phi$, anchor: "east")
  particle(p, label: $P$, anchor: "west", radius: 0.07)
  particle(q, radius: 0.07)
  content(on-rim(-step / 2), $d bold(r)$, anchor: "north-west", padding: 0.12)
  content((apex, 55%, p), $bold(r)$, anchor: "north-west", padding: 0.1)
  content((centre, 50%, p), $r sin theta$, anchor: "south", padding: 0.12)
  let side = calc.atan2(rx, height)
  turn(apex, 1.1, 90deg, side, label: $theta$, at: 78%, gap: 0.55)
  circle(apex, radius: 0.07, fill: black)
  content(apex, text(0.85em)[CM], anchor: "north", padding: 0.15)
})
