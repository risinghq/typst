// Wavy lines along any path, for light signals.

/// Points along the polyline `path`, displaced sideways by a sine of its length.
/// The wave count is whole, so both ends of the result lie on the path.
#let wavy(path, amplitude: 0.05, wavelength: 0.22, samples: 12) = {
  let pieces = path.windows(2).map((((a, b), (c, d))) => (
    from: (a, b),
    step: (c - a, d - b),
    length: calc.norm(c - a, d - b),
  ))
  let total = pieces.map(piece => piece.length).sum()
  let waves = calc.max(1, int(calc.round(total / wavelength)))
  let count = waves * samples
  let (index, before) = (0, 0)
  let points = ()
  for i in range(count + 1) {
    let along = total * i / count
    while index < pieces.len() - 1 and along > before + pieces.at(index).length {
      before += pieces.at(index).length
      index += 1
    }
    let ((x, y), (dx, dy), length) = pieces.at(index).values()
    let part = (along - before) / length
    let side = amplitude * calc.sin(i / samples * 360deg)
    points.push((x + part * dx - side * dy / length, y + part * dy + side * dx / length))
  }
  points
}
