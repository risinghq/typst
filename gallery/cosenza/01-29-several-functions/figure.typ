// 1.29 Two functions of x as one path in space
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  // Space is `(x, y2, y1)`, so `y1` points up.
  let view = oblique(depth: 1)
  let (x1, x2) = (1, 2.8)
  // The path from point 1 to point 2, with `s` from 0 to 1. `alpha` is the
  // size of the variation, which vanishes at both ends.
  let path(s, alpha) = {
    let bump = calc.sin(180deg * s)
    (
      x1 + (x2 - x1) * s,
      1.7 + 3.4 * s + 0.2 * calc.sin(360deg * s) + 0.9 * alpha * bump,
      2.7 + 0.8 * s + 0.4 * calc.sin(360deg * s) + 1.1 * alpha * bump,
    )
  }
  let in-space(p) = p
  let on-floor((x, y, z)) = (x, y, 0)
  let on-wall((x, y, z)) = (x, 0, z)
  let dotted = (dash: "dotted", thickness: 0.7pt)

  axes(view, (3.9, 6.4, 4.8), labels: ($x$, $y_2$, $y_1$))
  for (project, true-stroke) in ((in-space, 1.5pt), (on-floor, 0.7pt), (on-wall, 0.7pt)) {
    let curve(alpha) = trace(s => view(project(path(s, alpha))), 0, 1)
    line(..curve(0), stroke: true-stroke)
    line(..curve(0.9), stroke: dotted)
  }
  for s in (0, 1) {
    let p = path(s, 0)
    line(view(p), view(on-floor(p)), view((p.at(0), 0, 0)), stroke: dotted)
    line(view(p), view(on-wall(p)), view((p.at(0), 0, 0)), stroke: dotted)
    line(view(on-floor(p)), view((0, p.at(1), 0)), stroke: dotted)
  }

  particle(view(path(0, 0)))
  particle(view(path(1, 0)))
  content(view(path(0, 0)), $1$, anchor: "north-east", padding: 0.1)
  content(view(path(1, 0)), $2$, anchor: "south-west", padding: 0.12)
  content(view((x1, 0, 0)), $x_1$, anchor: "north-west", padding: 0.08)
  content(view((x2, 0, 0)), $x_2$, anchor: "north-west", padding: 0.08)
  callout((3.4, 1.0), view(path(0.6, 0)), $delta I = 0$, anchor: "north-west")
  content(
    (rel: (0.08, -0.4), to: view(on-wall(path(1, 0)))),
    $y_1(x)$,
    anchor: "north-west",
    padding: 0.05,
  )
  content(view(on-wall(path(0.35, 0.9))), $y_1(x, alpha)$, anchor: "south-east", padding: 0.08)
  content(view(on-floor(path(0.55, 0))), $y_2(x)$, anchor: "north-east", padding: 0.08)
  content(view(on-floor(path(0.3, 0.9))), $y_2(x, alpha)$, anchor: "south-west", padding: 0.12)
})
