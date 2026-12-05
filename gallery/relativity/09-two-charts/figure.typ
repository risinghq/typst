// The same events in two coordinate systems
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": particle, trace, vector
#import "../../lib/wave.typ": wavy

#set page(width: auto, height: auto, margin: 4mm)
#set text(size: 9pt)

// Coordinates `(x, t)` run over the square `[0, side]`.
#let side = 6
#let half-turn(c) = c / side * 180deg

// The second chart. Both sine factors vanish on the boundary, so the chart maps
// the square onto itself.
#let second((x, t)) = (
  x - 0.8 * calc.sin(half-turn(x)) * calc.sin(2 * half-turn(t)),
  t + 0.7 * calc.sin(half-turn(t)) * calc.sin(half-turn(x)),
)

#let particles = (
  t => 0.9 + 0.12 * t,
  t => 2.1 + 0.02 * t * t,
  t => 5.2 - 0.33 * t,
)
// each light signal as the events where it enters and leaves the square.
#let signals = (((0, 1.3), (4.7, 6)), ((3.6, 0), (6, 2.4)), ((6, 0.9), (0.9, 6)))

#let from = (2.1 + 0.02 * 1.4 * 1.4, 1.4)
#let to = (3.4, 2)

#let pair(a, b) = $(#str(calc.round(a, digits: 2)), thick #str(calc.round(b, digits: 2)))$

#let panel(origin, chart, names) = {
  import cetz.draw: *
  let (x-name, t-name) = names
  group({
    set-origin(origin)
    for k in range(1, side) {
      line((k, 0), (k, side), stroke: 0.3pt + luma(205))
      line((0, k), (side, k), stroke: 0.3pt + luma(205))
    }
    for k in range(side + 1) {
      content((k, 0), $#k$, anchor: "north", padding: 0.1)
      content((0, k), $#k$, anchor: "east", padding: 0.1)
    }
    rect((0, 0), (side, side), stroke: 0.5pt)
    content((side / 2, -0.55), x-name, anchor: "north")
    content((-0.55, side / 2), t-name, anchor: "east")

    for (start, end) in signals {
      let path = trace(s => chart((
        start.at(0) + s * (end.at(0) - start.at(0)),
        start.at(1) + s * (end.at(1) - start.at(1)),
      )), 0, 1)
      line(..wavy(path), stroke: 0.5pt)
    }
    for world in particles {
      line(..trace(t => chart((world(t), t)), 0, side), stroke: 1.2pt)
    }

    let (p, q) = (chart(from), chart(to))
    vector(p, q)
    content((p, 55%, q), box(fill: white, inset: 2.5pt, $xi$), anchor: "south-east", padding: 0.1)
    particle(p, radius: 0.09)
    particle(q, radius: 0.09)
    content(p, box(fill: white, inset: 1.5pt, $cal(P)$), anchor: "north-west", padding: 0.12)
    content(q, box(fill: white, inset: 1.5pt, $cal(Q)$), anchor: "south-west", padding: 0.12)

    let (dx, dt) = (q.at(0) - p.at(0), q.at(1) - p.at(1))
    content(
      (side / 2, -1.2),
      anchor: "north",
      align(center, stack(
        spacing: 7pt,
        $cal(P) = #pair(p.at(1), p.at(0)), quad cal(Q) = #pair(q.at(1), q.at(0))$,
        $xi = cal(Q) - cal(P) = #pair(dt, dx)$,
      )),
    )
  })
}

#cetz.canvas(length: 1cm, {
  panel((0, 0), p => p, ($x^1$, $x^0$))
  panel((8.4, 0), second, ($macron(x)^1$, $macron(x)^0$))
})
