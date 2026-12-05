// 2.5 Chaos in the double pendulum: two nearby starts
#import "@preview/lilaq:0.6.0" as lq
#import "../../lib/double-pendulum.typ": swing

#set page(width: auto, height: auto, margin: 4mm)

// Both runs start from rest; the second starts 0.001 rad further on both rods.
// The book gives no starting angles.
#let start = 2.1
#let runs = (0, 0.001).map(offset => swing(start + offset, start + offset, 20))
#let samples = range(0, runs.first().len(), step: 5)

// An angle in degrees, wrapped to [-180, 180).
#let wrapped(angle) = calc.rem-euclid(angle * 180 / calc.pi + 180, 360) - 180

// The curve of one angle, cut wherever it wraps so no line crosses the plot.
#let pieces(states, index) = {
  let result = ()
  let piece = ()
  for i in samples {
    let point = (i * 0.002, wrapped(states.at(i).at(index)))
    if piece.len() > 0 and calc.abs(point.at(1) - piece.last().at(1)) > 180 {
      result.push(piece)
      piece = ()
    }
    piece.push(point)
  }
  result.push(piece)
  result
}

#let panel(index, ylabel, xlabel: none) = lq.diagram(
  width: 12cm,
  height: 3.6cm,
  xlim: (0, 20),
  ylim: (-200, 200),
  xlabel: xlabel,
  ylabel: ylabel,
  ..runs
    .zip((blue, red))
    .map(((states, color)) => pieces(states, index).map(piece => lq.plot(
      piece.map(p => p.first()),
      piece.map(p => p.last()),
      mark: none,
      stroke: 0.6pt + color,
    )))
    .flatten(),
)

#panel(0, $theta_1$ + [ (°)])

#panel(1, $theta_2$ + [ (°)], xlabel: $t$ + [ (s)])
