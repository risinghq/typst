// 5.27 The Kovalevskaya top: the centre of mass and its height
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": beside
#import "../../lib/euler.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#let (fixed, body, nodal) = (rgb("#1f6fb2"), rgb("#b3362b"), rgb("#1d7a46"))
#let (phi-angle, theta-angle, psi-angle) = (60deg, 55deg, 55deg)
#let radius = 3.5
#let view = viewer()
#let (node, across, x1, x2, x3) = body-frame(phi-angle, theta-angle, psi-angle)

#cetz.canvas({
  import cetz.draw: *
  let axis(tip, paint, label, anchor) = {
    line((0, 0), tip, stroke: paint + 0.8pt, mark: (end: "stealth", fill: paint))
    content(tip, text(paint, label), anchor: anchor, padding: 0.1)
  }

  group({
    let d = (1.35, 0.9)
    line(
      (0.35, 1.8), (1.6, 1.95), (2.55, 1.05), (2.4, -0.45), (1.25, -1.25), (0.05, -0.8), (-0.45, 0.5),
      close: true,
      fill: luma(235),
      stroke: luma(120) + 0.6pt,
    )
    line(
      ..range(49).map(i => beside(d)(0.8 + 2.4 * calc.cos(i * 7.5deg), 0.42 * calc.sin(i * 7.5deg))),
      fill: luma(180).transparentize(35%),
      stroke: luma(120) + 0.6pt,
    )
    axis((0, 3.5), fixed, $z$, "south")
    axis((4, 0), fixed, $y$, "west")
    axis((-1.9, -2.3), fixed, $x$, "north-east")
    axis((-1.6, 2.5), body, $x_3$, "south-east")
    line((0, 0), d, stroke: 1.6pt, mark: (end: "stealth", fill: black))
    content((d, 55%, (0, 0)), $bold(d)$, anchor: "south-east", padding: 0.12)
    circle(d, radius: 0.07, fill: black)
    content(d, text(0.8em)[cm], anchor: "south-west", padding: 0.12)
    vector(d, (rel: (0, -2.4), to: d))
    content((rel: (0, -2.4), to: d), $m g$, anchor: "west", padding: 0.12)
    content((0, 0), $O$, anchor: "north-west", padding: 0.1)
  })

  group({
    set-origin((10.2, 0.4))
    let rim(u, v, paint, from: 0deg, to: 360deg) = line(..arc-points(view, u, v, radius, from: from, to: to), stroke: paint + 0.9pt)
    let toward(direction, length, paint, label, anchor) = axis(view(scaled(length * radius, direction)), paint, label, anchor)
    let arc-between(u, v, to, r, label, at: 0.5) = {
      line(..arc-points(view, u, v, r * radius, to: to), mark: (end: "stealth", fill: black, scale: 0.7))
      content(view(scaled((r + 0.11) * radius, swing(u, v, at * to))), label)
    }
    let height = x1.at(2)
    let cm = view(scaled(0.55 * radius, x1))
    let above = view(scaled(0.55 * radius * height, z))
    let below = view(scaled(0.55 * radius, add(x1, scaled(-height, z))))

    rim(x, y, rgb("#2a8fa8"))
    rim(node, across, rgb("#9a5a50"))
    line(view(scaled(-radius, node)), (0, 0), stroke: nodal + 0.8pt)
    toward(x, 1.3, fixed, $x$, "north-east")
    toward(y, 1.3, fixed, $y$, "west")
    toward(z, 1.4, fixed, $z$, "south")
    toward(x1, 1.4, body, $x_1$, "north-west")
    toward(x2, 1.25, body, $x_2$, "south-west")
    toward(x3, 1.35, body, $x_3$, "south-east")
    toward(node, 1.4, nodal, $N$, "north-west")

    line(above, cm, below, stroke: dashed)
    line((0, 0), above, stroke: 1.8pt, mark: (end: "stealth", fill: black))
    content(above, $hat(bold(z))$, anchor: "south-east", padding: 0.08)
    line((0, 0), cm, stroke: 1.6pt, mark: (end: "stealth", fill: black))
    content((cm, 45%, (0, 0)), $bold(d)$, anchor: "south", padding: 0.1)
    circle(cm, radius: 0.07, fill: black)
    content(cm, text(0.8em)[cm], anchor: "north-west", padding: 0.12)

    let tilt = scaled(1 / calc.sin(theta-angle), add(x3, scaled(-calc.cos(theta-angle), z)))
    arc-between(x, y, phi-angle, 0.28, $phi$)
    arc-between(node, across, psi-angle, 0.46, $psi$)
    arc-between(z, tilt, theta-angle, 0.34, $theta$, at: 0.72)
  })
})
