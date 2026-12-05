// 3.21 Mass against orbit radius for exoplanets and the solar system
#import "@preview/lilaq:0.6.0" as lq

#set page(width: auto, height: auto, margin: 4mm)

// `planets.json` holds `[radius, mass]` pairs read off the dots of the book
// figure (Physics Today, May 2009, p. 46).
#let planets = json("planets.json")
#let solar = (
  V: (0.72, 0.82),
  E: (1.0, 1.0),
  M: (1.52, 0.11),
  J: (5.2, 318),
  S: (9.55, 95),
  N: (19.2, 15),
  U: (30.1, 17),
)

#let dots(points, color, label, size: 4pt) = lq.plot(
  points.map(p => p.first()),
  points.map(p => p.last()),
  stroke: none,
  mark: "o",
  mark-size: size,
  color: color,
  label: label,
)

#lq.diagram(
  width: 12cm,
  height: 8cm,
  xscale: "log",
  yscale: "log",
  xlim: (0.02, 200),
  ylim: (0.1, 10000),
  xlabel: [Equivalent orbit radius $R_"E"$ (AU$slash sqrt(L_dot.o)$)],
  ylabel: [Planet mass ($M_plus.o$)],
  legend: (position: bottom + right),
  dots(planets.doppler, black, [Doppler]),
  dots(planets.transit, rgb("#00a651"), [Transit]),
  dots(planets.microlensing, rgb("#00aeef"), [Microlensing]),
  dots(planets.imaging, rgb("#ed1c24"), [Direct imaging]),
  dots(solar.values(), rgb("#ffcb05"), [Solar system], size: 7pt),
  ..solar.pairs().map(((name, at)) => {
    // V has E on its right, so its letter goes on its left.
    let offset = if name == "V" { (right: 19pt, top: 5pt) } else { (left: 15pt, bottom: 13pt) }
    lq.place(..at, pad(..offset, name), align: center)
  }),
)
