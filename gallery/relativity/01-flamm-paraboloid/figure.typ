// Flamm's paraboloid, the equatorial space of a Schwarzschild black hole
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": projection, trace
#import "../../lib/surface.typ": surface, toward

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 0.55cm, {
  import cetz.draw: *

  let (azimuth, elevation) = (-90deg, 22deg)
  let view = projection(azimuth, elevation)
  // lengths are in units of M.
  let (throat, rim, rings, spokes) = (2, 10, 8, 36)
  let height(r) = 2 * calc.sqrt(2 * (r - throat))
  let point(r, a) = (r * calc.cos(a), r * calc.sin(a), height(r))
  // quadratic spacing keeps the rings even where the throat is steep.
  let radii = range(rings + 1).map(i => throat + (rim - throat) * calc.pow(i / rings, 2))
  let angles = range(spokes + 1).map(j => j * 360deg / spokes)

  surface(view, toward(azimuth, elevation), point, radii, angles)
  line(..trace(a => view(point(throat, a)), 180deg, 360deg), stroke: 1.4pt)
  content((5, -1.5), $z(r) = sqrt(8 M (r - 2 M))$, anchor: "west")
  line((-5, -4.3), view(point(throat, 250deg)), stroke: 0.4pt)
  content((-5, -4.3), [throat, $r = 2 M$], anchor: "north-east", padding: 2pt)
})
