// 5.4 Precession, nutation and spin of a spinning top
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let height = 5
#let (rx, ry) = (2.2, 0.62)
#let (blue, red, green) = (rgb("#1f5fb0"), rgb("#c3261c"), rgb("#1d8a34"))
// The path of the top of the axis: precession around the ring and nutation
// across it.
#let path(a) = (rx * calc.cos(a), height + ry * calc.sin(a) + 0.2 * calc.sin(14 * a))
#let lean = 160deg

#cetz.canvas({
  import cetz.draw: *
  let tip = path(lean)
  let length = calc.sqrt(tip.at(0) * tip.at(0) + tip.at(1) * tip.at(1))
  let (ux, uy) = (tip.at(0) / length, tip.at(1) / length)
  // A point `along` the symmetry axis and `aside` from it.
  let body(along, aside) = (along * ux - aside * uy, along * uy + aside * ux)

  line((0, 0), (0, height + 1.9), stroke: (dash: "dash-dotted", thickness: 0.6pt))
  content((0, height + 1.9), $z$, anchor: "south", padding: 0.1)
  line(..range(361).map(i => path(i * 1deg)), stroke: 0.6pt)

  line((0, 0), body(2.8, 1.15), body(2.8, -1.15), close: true, fill: rgb("#f2a33a"), stroke: 0.7pt)
  merge-path(
    close: true,
    fill: rgb("#f8c477"),
    stroke: 0.7pt,
    line(..range(61).map(i => body(2.8 + 0.34 * calc.sin(i * 6deg), 1.15 * calc.cos(i * 6deg)))),
  )
  vector((0, 0), body(length + 1.5, 0), label: $x_3$, anchor: "south-east")
  line(
    ..range(41).map(i => {
      let a = 40deg + 280deg * (i / 40)
      body(4.2 + 0.2 * calc.sin(a), 0.55 * calc.cos(a))
    }),
    stroke: green + 1pt,
    mark: (end: "stealth", fill: green),
  )
  content(body(4.2, 0.55), text(green, $psi$), anchor: "north-east", padding: 0.18)

  line(..range(31).map(i => {
    let a = 215deg + 75deg * (i / 30)
    (1.25 * rx * calc.cos(a), height + 1.9 * ry * calc.sin(a))
  }), stroke: blue + 1pt, mark: (end: "stealth", fill: blue))
  content((-1.5, height - 1.35), text(blue, $phi$), anchor: "north", padding: 0.1)
  line(
    (rel: (0, -0.45), to: path(35deg)),
    (rel: (0, 0.65), to: path(35deg)),
    stroke: red + 1pt,
    mark: (start: "stealth", end: "stealth", fill: red),
  )
  content((rel: (0.1, 0.65), to: path(35deg)), text(red, $theta$), anchor: "south-west", padding: 0.08)

  content((2.5, height + 1.5), text(blue)[#strong[P]recession], anchor: "west")
  content((2.5, height - 0.9), text(red)[#strong[N]utation], anchor: "west")
  content((1.0, 1.9), text(green)[#strong[R]otation (spin)], anchor: "west")
})
