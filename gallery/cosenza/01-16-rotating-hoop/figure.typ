// 1.16 Particle on a rotating hoop
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let view = projection(20deg, 18deg)
  let radius = 2.3
  let (phi-angle, polar) = (65deg, 40deg)
  // The unit vector of the hoop's horizontal diameter.
  let across = (calc.cos(phi-angle), calc.sin(phi-angle), 0)
  let on-hoop = radius * calc.sin(polar)
  let particle = (on-hoop * across.at(0), on-hoop * across.at(1), radius * calc.cos(polar))
  let foot = (particle.at(0), particle.at(1), 0)
  let origin = view((0, 0, 0))
  let faint = 0.5pt + luma(120)
  let tip = (end: "stealth", fill: black, scale: 0.8)

  line(
    ..((-2.6, -3), (2.6, -3), (2.6, 3), (-2.6, 3)).map(((x, y)) => view((x, y, 0))),
    close: true,
    stroke: faint,
  )
  circle(origin, radius: radius, stroke: (dash: "dotted", thickness: 0.6pt))
  line(
    ..orbit(view, (0, 0, 0), across.map(c => radius * c), (0, 0, radius)),
    stroke: 1.4pt,
  )

  vector(origin, view((0, 4.6, 0)), label: $y$)
  vector(origin, view((5.4, 0, 0)), label: $x$, anchor: "east")
  vector(view((0, 0, -3)), view((0, 0, 3.7)), label: $z$, anchor: "east")

  line(origin, view(particle))
  line(view((0, 0, particle.at(2))), view(particle), view(foot), origin, stroke: faint)
  circle(view(particle), radius: 0.12, fill: luma(120))
  content((rel: (0.2, 0.05), to: view(particle)), $m$, anchor: "west")
  content((origin, 55%, view(particle)), $a$, anchor: "north-west", padding: 0.08)

  line(..orbit(view, (0, 0, 0), (0, 0, 0.9), across.map(c => 0.9 * c), from: 0deg, to: polar))
  content((0.28, 1.2), $theta$)
  line(
    ..orbit(view, (0, 0, 0), (0.9, 0, 0), (0, 0.9, 0), from: 0deg, to: phi-angle),
    mark: tip,
  )
  content((0.25, -0.65), $phi = omega t$)

  for height in (2.95, -2.75) {
    line(
      ..orbit(view, (0, 0, height), (0.7, 0, 0), (0, 0.7, 0), from: -50deg, to: 220deg),
      mark: tip,
    )
  }
  content((0.85, 2.75), $omega$, anchor: "west")
})
