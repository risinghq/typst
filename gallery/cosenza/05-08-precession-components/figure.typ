// 5.8 Components of the precession velocity on the body axes
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/euler.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (precession, nutation, rotation) = (55deg, 50deg, 45deg)
#let radius = 3
#let rate = 3.4
#let view = viewer()
#let red = rgb("#b3150c")

#cetz.canvas({
  import cetz.draw: *

  let frame = body-frame(precession, nutation, rotation)
  let (node, across) = (frame.node, frame.across)
  let at(direction, length) = view(scaled(length, direction))
  let ray(direction, length, label, anchor) = {
    vector((0, 0), at(direction, length), label: label, anchor: anchor)
  }
  let arrow(to, thickness: 1.2pt) = line((0, 0), to, stroke: red + thickness, mark: (end: "stealth", fill: red))
  let angle(u, v, to, r, label, gap: 0.22) = {
    line(..arc-points(view, u, v, r, to: to), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.6))
    content(view(scaled(r + gap, swing(u, v, 0.5 * to))), label)
  }

  line(..arc-points(view, node, across, radius), close: true, fill: luma(232), stroke: 0.6pt)
  line((0, 0), at(z, rate + 1), stroke: red + 0.6pt)
  content(at(z, rate + 1), $z$, anchor: "south", padding: 0.08)

  ray(frame.x1, radius + 0.5, $x_1$, "north-west")
  ray(frame.x2, radius + 0.5, $x_2$, "south")
  ray(frame.x3, radius + 1.1, $x_3$, "south-east")
  line((0, 0), at(node, radius + 0.7), stroke: (dash: "dash-dotted", thickness: 0.6pt))
  content(at(node, radius + 0.7), $N$, anchor: "north-west", padding: 0.08)

  let tip = at(z, rate)
  let along = at(frame.x3, rate * calc.cos(nutation))
  let flat = at(across, rate * calc.sin(nutation))
  line(along, tip, flat, stroke: (paint: red, dash: "dashed", thickness: 0.8pt))
  arrow(tip)
  arrow(along, thickness: 0.8pt)
  arrow(flat, thickness: 0.8pt)
  arrow(at(node, 2.2))
  content(tip, $dot(phi)$, anchor: "south-west", padding: 0.1)
  content((along, 50%, tip), $dot(phi) sin theta$, anchor: "south-east", padding: 0.12)
  content(flat, $dot(phi) sin theta$, anchor: "west", padding: 0.15)
  content(along, $dot(phi)_3 = dot(phi) cos theta$, anchor: "north-east", padding: 0.15)
  content(at(node, 2.2), $dot(theta)$, anchor: "south-west", padding: 0.12)

  let tilt = swing(z, scaled(-1, swing(x, y, precession + 90deg)), 90deg)
  angle(z, tilt, nutation, 0.75, $theta$)
  angle(node, across, rotation, 1.25, $psi$)
  angle(across, scaled(-1, node), rotation, 1.7, $psi$)
  content(view(add(scaled(-0.45, node), scaled(-1.7, across))), [plane $(x_1, x_2)$])

  // The plane of x1 and x2, seen from x3.
  group({
    translate((6.2, -1.2))
    let flat = rotation
    let on(angle, r) = (r * calc.cos(angle), r * calc.sin(angle))
    let speed = 3.1
    let tip = on(90deg - flat, speed)
    vector((0, 0), (4, 0), label: $x_1$)
    vector((0, 0), (0, 4), label: $x_2$, anchor: "south")
    line((0, 0), on(-flat, 3.8), stroke: (dash: "dash-dotted", thickness: 0.6pt))
    content(on(-flat, 3.8), $N$, anchor: "west", padding: 0.1)
    line((0, tip.at(1)), tip, (tip.at(0), 0), stroke: dotted)
    line((0, 0), tip, stroke: (paint: red, dash: "dashed", thickness: 0.8pt), mark: (end: "stealth", fill: red))
    line((0, 0), on(-flat, 2.4), stroke: red + 1.2pt, mark: (end: "stealth", fill: red))
    line(on(-flat, 0.3), (rel: on(90deg - flat, 0.3)), on(90deg - flat, 0.3), stroke: 0.5pt)
    content(tip, $dot(phi) sin theta$, anchor: "south-west", padding: 0.08)
    content(on(-flat, 2.4), $dot(theta)$, anchor: "north-east", padding: 0.12)
    content((tip.at(0), tip.at(1) / 2), $dot(phi)_2$, anchor: "west", padding: 0.12)
    content((tip.at(0) / 2, tip.at(1)), $dot(phi)_1$, anchor: "south", padding: 0.12)
    turn((0, 0), 1.25, 0deg, -flat, label: $psi$, gap: 0.28)
    turn((0, 0), 1.7, 90deg, 90deg - flat, label: $psi$, gap: 0.28)
  })
})
