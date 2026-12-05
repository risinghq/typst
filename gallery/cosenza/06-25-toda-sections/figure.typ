// 6.25 Sections x = 0 of the Toda lattice trajectories in the plane (y, p_y)
#import "@preview/lilaq:0.6.0" as lq

#set page(width: auto, height: auto, margin: 4mm)

// The value of p_x² that H = E leaves at x = 0, negative where (y, p_y) is
// out of reach.
#let room(energy, y, py) = 2 * (energy + 1 / 8) - py * py - (2 * calc.exp(2 * y) + calc.exp(-4 * y)) / 12

// The second invariant at x = 0 is I = p_x × cofactor.
#let cofactor(energy, y, py) = 8 * room(energy, y, py) - 24 * py * py + 2 * calc.exp(2 * y) - 2 * calc.exp(-4 * y)

// I² where I has the sign `side`, negative elsewhere. A contour of it at c² is
// the level I = side × c, and it stays inside the accessible region. I² is
// linear across the boundary, where I itself is too steep to interpolate.
#let squared(energy, side, y, py) = {
  let square = room(energy, y, py)
  let factor = cofactor(energy, y, py)
  let sized = square * factor * factor
  if side * factor > 0 { sized } else { -calc.abs(sized) }
}

#let section(energy, y-range, py-max, fractions) = {
  let (low, high) = y-range
  let ys = lq.linspace(low, high, num: 300)
  let pys = lq.linspace(-py-max, py-max, num: 321)
  // The size of I at the center of the section.
  let scale = calc.sqrt(room(energy, 0, 0)) * cofactor(energy, 0, 0)
  let levels = fractions.map(f => calc.pow(f * scale, 2))
  // The edge of the accessible region, where p_x = 0.
  let edge = lq.linspace(low, high, num: 600).filter(y => room(energy, y, 0) > 0)
  let reach = edge.map(y => calc.sqrt(room(energy, y, 0)))
  let outline-y = edge + edge.rev() + (edge.first(),)
  let outline-p = reach + reach.rev().map(p => -p) + (reach.first(),)
  lq.diagram(
    width: 5.4cm,
    height: 7cm,
    xlabel: $y$,
    ylabel: $p_y$,
    title: $E = #energy$,
    xlim: y-range,
    ylim: (-py-max, py-max),
    ..(-1, 1).map(side => lq.contour(ys, pys, (y, py) => squared(energy, side, y, py), levels: levels, map: (black, black), stroke: 0.7pt)),
    lq.plot(outline-y, outline-p, mark: none, stroke: black + 1pt),
  )
}

#grid(
  columns: 2,
  column-gutter: 8mm,
  section(1, (-1, 1.5), 1.6, (0.05, 0.2, 0.4, 0.62, 0.82, 0.96)),
  section(256, (-2.4, 4.4), 25, (0.03, 0.12, 0.3, 0.55, 0.8, 0.97)),
)
