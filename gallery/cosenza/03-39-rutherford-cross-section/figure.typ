// 3.39 Rutherford cross section against the scattering angle
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  // One page unit across is one radian; the height is csc^4(chi/2), scaled.
  let scale = 0.55
  let section(angle) = scale / calc.pow(calc.sin(angle / 2), 4)
  let point(radians) = (radians, section(radians * 1rad))
  let limit = 7.4
  let edge = 2 * calc.asin(calc.pow(scale / (limit - 0.4), 0.25)).rad()
  let full = 2 * calc.pi

  vector((0, 0), (7.6, 0))
  content((7.6, 0), $chi$, anchor: "north", padding: 0.15)
  vector((0, 0), (0, limit + 0.3))
  content((0, limit / 2), $sigma(chi)$, anchor: "east", padding: 0.15)
  line(..trace(point, edge, calc.pi, samples: 120), stroke: 1.4pt)
  line(..trace(point, calc.pi, full - edge, samples: 120), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  line((0, scale), (calc.pi, scale), (calc.pi, 0), stroke: 0.5pt)
  line((full, 0), (full, limit), stroke: (paint: luma(110), thickness: 0.5pt, dash: "dashed"))
  for (at, label) in ((calc.pi / 2, $pi \/ 2$), (calc.pi, $pi$), (full, $2 pi$)) {
    line((at, -0.08), (at, 0.08), stroke: 0.5pt)
    content((at, -0.08), label, anchor: "north", padding: 0.1)
  }
})
