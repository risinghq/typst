// 6.12 An ensemble in the phase space of a dissipative and a conservative system
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let hatch = tiling(size: (3pt, 3pt), std.place(std.line(start: (0pt, 3pt), end: (3pt, 0pt), stroke: 0.6pt)))
  let head(from, to) = line(from, to, stroke: none, mark: (end: "stealth", fill: black, scale: 0.8))

  // Spirals that fall into the attractor at the origin.
  let spiral(arm, u) = {
    let radius = 2.4 * u
    let angle = arm * 72deg + 100deg * u
    (radius * calc.cos(angle), radius * calc.sin(angle))
  }
  // The strip between two neighbouring trajectories narrows toward the attractor.
  let strip(from, to) = {
    let beside(u) = {
      let (x, y) = spiral(3, u)
      let angle = 3 * 72deg + 100deg * u + 17deg
      let radius = calc.sqrt(x * x + y * y)
      (radius * calc.cos(angle), radius * calc.sin(angle))
    }
    line(..trace(u => spiral(3, u), from, to, samples: 8), ..trace(beside, to, from, samples: 8), close: true, fill: hatch, stroke: 0.6pt)
  }
  strip(0.62, 0.8)
  strip(0.22, 0.35)
  for arm in range(5) {
    line(..trace(u => spiral(arm, u), 0, 1))
    head(spiral(arm, 0.93), spiral(arm, 0.86))
  }
  particle((0, 0))

  // Closed orbits, with one element at two instants.
  group({
    set-origin((7, 0))
    let ring(k, t) = (k * 1.45 * calc.cos(t), k * 0.75 * calc.sin(t))
    let element(from, to) = line(..trace(t => ring(1.65, t), from, to, samples: 8), ..trace(t => ring(1.25, t), to, from, samples: 8), close: true, fill: hatch, stroke: 0.6pt)
    element(80deg, 100deg)
    element(-10deg, 10deg)
    for k in (0.45, 0.85, 1.25, 1.65) {
      circle((0, 0), radius: (k * 1.45, k * 0.75))
      head(ring(k, 205deg), ring(k, 190deg))
    }
    particle((0, 0))
  })
})
