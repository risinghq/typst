// 3.34 Scattering in a repulsive potential V(r)
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (impact, deflection) = (1, 40deg)
  let largest = (180deg - deflection) / 2
  let e = 1 / calc.cos(largest)
  // The asymptotes cross on the axis of symmetry, `center` away from the focus.
  let center = impact / calc.sin(largest)
  let q = center / e * (e * e - 1)
  let cross = (center * calc.cos(largest), impact)
  let along(origin, angle, length) = (
    origin.at(0) + length * calc.cos(angle),
    origin.at(1) + length * calc.sin(angle),
  )
  // The orbit about the focus, with its axis turned to `largest`.
  let orbit(angle) = {
    let (x, y) = conic(-q, -e, angle - largest)
    let r = calc.sqrt(x * x + y * y)
    (r * calc.cos(angle), r * calc.sin(angle))
  }
  let (incoming, outgoing) = (orbit(8.5deg), orbit(131.5deg))

  line((-3.4, 0), (7, 0), stroke: 1pt)
  line(along(cross, 180deg, 3.4), (7, impact), stroke: dashed)
  line(cross, along(cross, 180deg - deflection, 6.6), stroke: dashed)
  vector((0, 0), along((0, 0), largest, 4.6), label: $x$)
  line(..trace(orbit, 8.5deg, 131.5deg, samples: 120), stroke: 1.4pt)

  turn(cross, 1.2, 0deg, largest)
  turn(cross, 1.35, largest, 180deg - deflection)
  content(along(cross, largest / 2, 1.5), $theta_"max"$, anchor: "south-west", padding: 0.02)
  content(along(cross, 105deg, 1.65), $theta_"max"$, anchor: "south", padding: 0.02)
  turn(cross, 2.1, 180deg, 180deg - deflection)
  content(along(cross, 160deg, 2.4), $chi$, anchor: "east", padding: 0.02)

  vector((rel: (0, 0.35), to: incoming), (rel: (-1.1, 0.38), to: incoming), label: $bold(v)_0$, anchor: "south")
  particle(incoming, radius: 0.15, fill: gray)
  content(incoming, $m$, anchor: "south-west", padding: 0.2)
  vector(outgoing, (rel: (-0.9, 0.82), to: outgoing), label: $bold(v)_f$, anchor: "west")
  particle(outgoing, radius: 0.15, fill: gray)
  content(outgoing, $m$, anchor: "north-east", padding: 0.22)

  line((5.6, 0), (5.6, impact), stroke: 0.5pt, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.5))
  content((5.6, impact / 2), $b$, anchor: "west", padding: 0.12)
  content((0, 0), $M$ + [ (focus)], anchor: "north", padding: 0.18)
  content((3.6, impact), [asymptote], anchor: "north", padding: 0.18)
  content(
    (rel: (-0.2, -0.25), to: along(cross, 180deg - deflection, 3.6)),
    std.rotate(deflection, reflow: true)[asymptote],
  )
})
