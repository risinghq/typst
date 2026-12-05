// 5.18 A cylinder rolling inside a cylinder, and its rolling condition
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (big, small) = (4, 1.05)
// The direction of the rolling cylinder from the axis of the large one.
#let place = 206deg
#let toward(angle, r) = (r * calc.cos(angle), r * calc.sin(angle))

#cetz.canvas({
  import cetz.draw: *
  let top = (0, 0)
  let cm = toward(place, big - small)
  let rim = toward(-38deg, big)
  let head = ((rel: toward(place + 90deg, 0.85), to: cm))

  arc(top, start: 180deg, stop: 360deg, radius: big + 0.06, anchor: "origin", stroke: luma(170) + 3pt)
  circle(cm, radius: small, stroke: 1.2pt)
  line(top, cm, stroke: 1.2pt)
  line(top, (0, -big), stroke: 1.2pt)
  vector(top, rim)
  content((top, 55%, rim), $R$, anchor: "south-west", padding: 0.08)
  turn(top, 1.15, 270deg, place, label: $phi$, gap: 0.35)
  content((top, 83%, cm), $a$, anchor: "south", padding: 0.14)
  vector(cm, head)
  content(head, $v_"cm"$, anchor: "east", padding: 0.1)
  circle(cm, radius: 0.06, fill: black)
  content(cm, text(0.75em)[CM], anchor: "south-east", padding: 0.12)
  arc(
    cm,
    start: 55deg,
    stop: -35deg,
    radius: small + 0.22,
    anchor: "origin",
    stroke: 0.6pt,
    mark: (end: "stealth", fill: black),
  )

  let centre = (7.4, -1.6)
  let radius = 2
  let (left, right) = (245deg, 295deg)
  let on-rim(angle) = (rel: toward(angle, radius), to: centre)
  circle(centre, radius: radius, stroke: 1.2pt)
  line(on-rim(left), centre, on-rim(right))
  vector(centre, (rel: (1.45, 0), to: centre), label: $v_"cm"$, anchor: "south")
  turn(centre, 0.95, left, right, label: $d psi$, gap: 0.4)
  content((centre, 65%, on-rim(left)), $a$, anchor: "east", padding: 0.1)
  content((rel: (0, -radius), to: centre), $d s = a thin d psi$, anchor: "north", padding: 0.18)
})
