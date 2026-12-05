// 5.25 Nutation and precession of a top: three kinds of path
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": cone
#import "../../lib/euler.typ": scaled, viewer

#set page(width: auto, height: auto, margin: 4mm)

#let radius = 2.8
// The turning angles of the nutation.
#let (first, second) = (34deg, 62deg)
#let elevation = 22deg
#let view = viewer(azimuth: 0deg, elevation: elevation)
#let on-sphere(lean, turned) = scaled(radius, (
  calc.sin(lean) * calc.cos(turned),
  calc.sin(lean) * calc.sin(turned),
  calc.cos(lean),
))
#let in-front(point) = point.at(0) * calc.cos(elevation) + point.at(2) * calc.sin(elevation) > 0

// The path of the axis over `loops` nutations in one turn. `swing` is the part
// of the mean precession rate that the nutation takes back at `first`: below 1
// the precession never stops, at 1 it stops there, above 1 it turns back.
#let path(swing, loops: 6) = range(601).map(i => {
  let t = i / 600 * 360deg
  let lean = (first + second) / 2 - (second - first) / 2 * calc.cos(loops * t)
  let turned = t - swing / loops * calc.sin(loops * t) * 1rad
  on-sphere(lean, turned)
})

#cetz.canvas({
  import cetz.draw: *

  // Strokes a path on the sphere. `hidden` paints the part the sphere hides.
  let trace(points, paint, width, hidden: none) = {
    let start = 0
    for i in range(1, points.len()) {
      if i == points.len() - 1 or in-front(points.at(i)) != in-front(points.at(start)) {
        let shown = if in-front(points.at(start)) { paint } else { hidden }
        if shown != none { line(..points.slice(start, i + 1).map(view), stroke: shown + width) }
        start = i
      }
    }
  }

  let panel(swing) = {
    arc((0, 0), start: 0deg, stop: 180deg, radius: radius, anchor: "origin", stroke: 0.6pt)
    arc((0, 0), start: 180deg, stop: 360deg, radius: radius, anchor: "origin", stroke: (dash: "dashed", thickness: 0.5pt))
    line((0, 0), view((0, 0, radius + 0.7)), stroke: (dash: "dashed", thickness: 0.5pt))
    content(view((0, 0, radius + 0.7)), $z$, anchor: "south", padding: 0.08)
    cone((-0.55, 0.85), 1.5, 0.45, 0.15, paint: luma(190))
    for lean in (first, second) {
      trace(range(121).map(i => on-sphere(lean, i * 3deg)), luma(110), 0.5pt, hidden: luma(200))
    }
    let points = path(swing)
    trace(points, black, 0.9pt)
    for i in (550, 590, 25, 50, 95) {
      if in-front(points.at(i)) {
        mark(view(points.at(i)), view(points.at(i + 4)), symbol: "stealth", fill: black, scale: 0.7)
      }
    }
    for (lean, label) in ((first, $theta_1$), (second, $theta_2$)) {
      content(view(on-sphere(lean, 90deg)), label, anchor: "south-west", padding: 0.12)
    }
    arc((0, 0.2), start: 245deg, stop: 300deg, radius: (2.1, 0.95), anchor: "origin", stroke: 0.6pt, mark: (end: "stealth", fill: black))
    content((0.55, -1.15), $dot(phi)$)
  }

  for (i, swing) in (0, 2.2, 1.0).enumerate() {
    group({
      set-origin((i * 7, 0))
      panel(swing)
    })
  }
})
