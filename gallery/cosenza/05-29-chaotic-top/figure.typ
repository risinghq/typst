// 5.29 Chaotic motion of an asymmetric top
#import "@preview/cetz:0.5.3"
#import "@preview/lilaq:0.6.0" as lq
#import "../../lib/top.typ": axis-tips, globe, heavy-top

#set page(width: auto, height: auto, margin: 4mm)

// Principal moments (3, 2, 1) with the centre of mass on x3. The book gives no
// values.
#let step = 0.005
#let run(first) = heavy-top((3, 2, 1), (0, 0, 1), 50, (first, 1, 3), 1.2, step, 3000)
#let (base, nudged) = (run(1), run(1 + 1e-6))
#let times = range(base.len()).map(i => i * step)

#let history(values, label, bound, tag) = lq.diagram(
  width: 6cm,
  height: 4cm,
  xlim: (0, 15),
  ylim: (-bound, bound),
  xlabel: $t$,
  ylabel: label,
  title: tag,
  lq.plot(times, values, mark: none, stroke: 0.5pt + black),
)

#let rates = base.map(state => state.first())

#grid(
  columns: 2,
  gutter: 8mm,
  align: center,
  history(rates, $Omega_1$, 10, [(a)]),
  history(nudged.zip(rates).map(((state, value)) => state.first() - value), $Delta Omega_1$, 20, [(b)]),
  grid.cell(colspan: 2, stack(spacing: 3mm, [(c)], cetz.canvas(globe(axis-tips(base))))),
)
