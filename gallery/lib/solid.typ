// Convex opaque solids for an orthographic camera. `view` maps a point in space
// to the page and `eye` is the unit vector toward the camera (`surface.toward`).
// A later solid paints over an earlier one, so draw them from far to near.

#import "@preview/cetz:0.5.3"
#import "space.typ": add, cross, dot, sub, times

#let _middle(points) = times(1 / points.len(), points.fold((0, 0, 0), add))

/// The convex prism that `base`, a planar polygon, sweeps along `rise`. Only the
/// faces turned toward the eye are drawn.
#let prism(view, eye, base, rise, fill: white, stroke: 0.6pt) = {
  import cetz.draw: line
  let top = base.map(p => add(p, rise))
  let sides = range(base.len()).map(i => {
    let j = calc.rem(i + 1, base.len())
    (base.at(i), base.at(j), top.at(j), top.at(i))
  })
  let center = _middle(base + top)
  for face in sides + (base, top) {
    let normal = cross(sub(face.at(1), face.at(0)), sub(face.at(2), face.at(0)))
    // the winding of `base` is free, so the normal is turned away from the center.
    if dot(normal, sub(_middle(face), center)) < 0 {
      normal = times(-1, normal)
    }
    if dot(normal, eye) > 1e-9 {
      line(..face.map(view), close: true, fill: fill, stroke: stroke)
    }
  }
}

/// An upright cylinder standing on `foot`, seen from above (`eye` has z > 0).
#let cylinder(view, eye, foot, radius, height, fill: white, stroke: 0.6pt) = {
  import cetz.draw: line
  // the angle of the eye about the axis; `calc.atan2` takes x first.
  let facing = calc.atan2(eye.at(0), eye.at(1))
  let rim(z, from, to) = range(37).map(k => {
    let a = from + (to - from) * k / 36
    view(add(foot, (radius * calc.cos(a), radius * calc.sin(a), z)))
  })
  line(
    ..rim(0, facing - 90deg, facing + 90deg),
    ..rim(height, facing + 90deg, facing - 90deg),
    close: true,
    fill: fill,
    stroke: stroke,
  )
  line(..rim(height, 0deg, 360deg), close: true, fill: fill, stroke: stroke)
}
