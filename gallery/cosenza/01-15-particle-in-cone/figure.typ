// 1.15 Particle inside a vertical cone
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let eye = 22deg
  let view = projection(eye, 17deg)
  let (height, radius) = (3, 2)
  let azimuth = 64deg
  let particle = (radius * 0.85 * calc.cos(azimuth), radius * 0.85 * calc.sin(azimuth), height * 0.85)
  let foot = (particle.at(0), particle.at(1), 0)
  let top = (0, 0, height)
  let dashed = (dash: "dashed", thickness: 0.6pt)
  let origin = view((0, 0, 0))

  vector(view((0, -2.3, 0)), view((0, 3.2, 0)), label: $Y$, anchor: "south")
  vector(origin, view((3.6, 0, 0)), label: $X$, anchor: "east")
  vector(origin, view((0, 0, 4.2)), label: $Z$, anchor: "east")

  line(..orbit(view, top, (radius, 0, 0), (0, radius, 0)))
  // The silhouette touches the rim where the view ray grazes the cone.
  for side in (-1, 1) {
    let graze = eye + side * 90deg
    line(origin, view((radius * calc.cos(graze), radius * calc.sin(graze), height)))
  }

  line(view(top), view(particle), stroke: dashed)
  line(view(particle), view(foot), origin, stroke: dashed)
  line(view((particle.at(0), 0, 0)), view(foot), view((0, particle.at(1), 0)), stroke: dashed)
  circle(view(particle), radius: 0.11, fill: black)
  content((rel: (-0.08, -0.14), to: view(particle)), $m$, anchor: "north-east")
  content((view(top), 50%, view(particle)), $bold(r)$, anchor: "south-west")

  let slant = calc.atan2(view(particle).at(1), view(particle).at(0))
  arc((0, 0.9), start: 90deg, stop: 90deg - slant, radius: 0.9)
  content((0.22, 1.18), $alpha$)

  line(..orbit(view, (0, 0, 0), (0.9, 0, 0), (0, 0.9, 0), from: 0deg, to: azimuth))
  content(
    view((0.9 * calc.cos(30deg), 0.9 * calc.sin(30deg), 0)),
    $phi$,
    anchor: "north",
    padding: 0.14,
  )
})
