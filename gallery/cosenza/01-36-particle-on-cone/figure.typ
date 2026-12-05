// 1.36 A particle on an inverted cone
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 1.3cm, {
  import cetz.draw: *

  let view = projection(40deg, 16deg)
  let origin = (0, 0, 0)
  let half-angle = 33deg
  let top = 3.4
  let phi-angle = 70deg
  let z = 2.6
  let (ux, uy) = (calc.cos(phi-angle), calc.sin(phi-angle))
  let r = z * calc.tan(half-angle)
  let mass = (r * ux, r * uy, z)
  let foot = (r * ux, r * uy, 0)
  let dashed = (dash: "dashed", thickness: 0.6pt)

  axes(view, (4.4, 3.8, 4.4))
  let rim = top * calc.tan(half-angle)
  line(..orbit(view, (0, 0, top), (rim, 0, 0), (0, rim, 0)))
  // The sides touch the rim where it is widest on the page.
  for side in (rim, -rim) {
    line(view(origin), (side, view((0, 0, top)).at(1)))
  }

  line(view(origin), view(mass))
  line(view((0, 0, z)), view(mass), stroke: dashed)
  line(view(origin), view(foot), view(mass), stroke: dashed)
  line(view((r * ux, 0, 0)), view(foot), view((0, r * uy, 0)), stroke: dashed)
  particle(view(mass), label: $m$)
  content((view((0, 0, z)), 55%, view(mass)), $r$, anchor: "south", padding: 0.08)
  content((view(origin), 74%, view(mass)), $R$, anchor: "south-east", padding: 0.03)

  let a = 1
  line(..orbit(view, origin, (0, 0, a), (a * ux, a * uy, 0), to: half-angle))
  content(view((0.27 * ux, 0.27 * uy, 1.28)), $alpha$)
  let b = 1.1
  line(..orbit(view, origin, (b, 0, 0), (0, b, 0), to: phi-angle))
  content((rel: (0, -0.32), to: view((b * 0.8, b * 0.65, 0))), $phi$)

  let level(p) = view(p).at(1)
  line((2.9, level(foot)), (2.5, level(foot)), stroke: 0.5pt)
  dimension((2.7, level(mass)), (2.7, level(foot)), $z$)
})
