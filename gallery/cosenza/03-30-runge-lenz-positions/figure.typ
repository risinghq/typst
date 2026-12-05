// 3.30 The Laplace-Runge-Lenz vector at four points of the orbit
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/conic.typ": conic
#import "../../lib/runge-lenz.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let (a, e, k) = (5, 0.6, 2.4)
  let q = a * (1 - e * e)
  let top = calc.acos(-e)

  line(..trace(t => conic(q, e, t), 0deg, 360deg, samples: 240), close: true, stroke: 1pt)
  particle((0, 0), radius: 0.08)

  for theta in (top, 180deg, 0deg, -90deg) {
    let p = conic(q, e, theta)
    let (x, y) = p
    let collinear = theta == 0deg or theta == 180deg
    // Along the major axis the three arrows share a line; blue moves aside.
    let lift = if collinear { 0.14 } else { 0 }
    let g = (x + k * calc.cos(theta), y + k * calc.sin(theta))
    let (gx, gy) = g
    let t = (gx + k * e, gy)
    let (tx, ty) = t

    vector((0, 0), p)
    content(
      ((0, 0), 60%, p),
      $bold(r)$,
      anchor: if theta == top { "east" } else if theta == -90deg { "east" } else { "north" },
      padding: 0.15,
    )
    arrow-in(radial, p, g)
    arrow-in(lenz, g, t)
    arrow-in(momentum, (x, y + lift), (tx, ty + lift))
    particle(p, radius: 0.07)

    let sides = if theta == top {
      ("east", "south", "west")
    } else if theta == -90deg {
      ("east", "north", "west")
    } else if theta == 180deg {
      ("north", "south", "south")
    } else {
      ("north", "north", "south")
    }
    content((p, 55%, g), text(radial, $m k hat(bold(r))$), anchor: sides.at(0), padding: 0.14)
    content((g, 60%, t), text(lenz, $bold(A)$), anchor: sides.at(1), padding: 0.14)
    content(((x, y + lift), 55%, (tx, ty + lift)), text(momentum, $bold(p) times bold(l)$), anchor: sides.at(2), padding: 0.14)
  }
})
