// Opaque surfaces for an orthographic camera.

#import "@preview/cetz:0.5.3"

/// The unit vector from the origin toward the eye of the camera that
/// `mechanics.projection` builds from the same angles.
#let toward(azimuth, elevation) = (
  calc.cos(elevation) * calc.cos(azimuth),
  calc.cos(elevation) * calc.sin(azimuth),
  calc.sin(elevation),
)

#let _dot(a, b) = a.zip(b).map(((p, q)) => p * q).sum()

/// The surface `point(u, v)` as a mesh with cell boundaries at `us` and `vs`.
/// `view` maps a point in space to the page and `eye` is its `toward`. Cells are
/// painted from far to near, so nearer cells hide the lines behind them. `fine`
/// is the number of segments along each cell edge.
#let surface(view, eye, point, us, vs, fine: 4, fill: white, stroke: 0.4pt + luma(90)) = {
  import cetz.draw: line
  let between((a, b), k) = a + (b - a) * k / fine
  let cells = ()
  for u in us.windows(2) {
    for v in vs.windows(2) {
      let along = range(fine + 1)
      let rim = (
        along.map(k => point(u.first(), between(v, k)))
          + along.map(k => point(between(u, k), v.last()))
          + along.rev().map(k => point(u.last(), between(v, k)))
          + along.rev().map(k => point(between(u, k), v.first()))
      )
      let middle = point(between(u, fine / 2), between(v, fine / 2))
      cells.push((depth: _dot(middle, eye), rim: rim.map(view)))
    }
  }
  // each cell strokes its whole rim, or a neighbour's fill thins the shared edge.
  for cell in cells.sorted(key: cell => cell.depth) {
    line(..cell.rim, close: true, fill: fill, stroke: stroke)
  }
}
