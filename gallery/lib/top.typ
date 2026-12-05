// A heavy top with a fixed point, and the path of its axis on a sphere.
#import "@preview/cetz:0.5.3"
#import "euler.typ": add, scaled, viewer, x, y, z
#import "ode.typ": rk4

#let _cross((a, b, c), (p, q, r)) = (b * r - c * q, c * p - a * r, a * q - b * p)

// The states of a top from the principal rates `spin`, leaning `lean` from the
// vertical about x2. `inertia` holds the principal moments, `arm` is the centre
// of mass in the body frame and `weight` is m g. A state is the three principal
// rates and then x1, x2 and x3 in the fixed frame.
#let heavy-top(inertia, arm, weight, spin, lean, dt, steps) = {
  let (i1, i2, i3) = inertia
  let rate(state) = {
    let (a, b, c, ..frame) = state
    let (e1, e2, e3) = (frame.slice(0, 3), frame.slice(3, 6), frame.slice(6, 9))
    let torque = _cross(arm, scaled(-weight, (e1.at(2), e2.at(2), e3.at(2))))
    (
      ((i2 - i3) * b * c + torque.at(0)) / i1,
      ((i3 - i1) * c * a + torque.at(1)) / i2,
      ((i1 - i2) * a * b + torque.at(2)) / i3,
      ..add(scaled(c, e2), scaled(-b, e3)),
      ..add(scaled(a, e3), scaled(-c, e1)),
      ..add(scaled(b, e1), scaled(-a, e2)),
    )
  }
  let e1 = (calc.cos(lean), 0, calc.sin(lean))
  let e3 = (-calc.sin(lean), 0, calc.cos(lean))
  rk4(rate, (..spin, ..e1, ..y, ..e3), dt, steps)
}

// The tip of the x3 axis, a unit vector, in each state.
#let axis-tips(states) = states.map(state => state.slice(9, 12))

// A sphere of `radius` seen from `elevation`, with `tips` joined on it. The part
// behind the sphere is faint.
#let globe(tips, radius: 2.8, elevation: 14deg) = {
  import cetz.draw: *
  let view = viewer(azimuth: 0deg, elevation: elevation)
  let front(p) = p.at(0) * calc.cos(elevation) + p.at(2) * calc.sin(elevation) > 0
  circle((0, 0), radius: radius, stroke: 0.9pt)
  let start = 0
  for i in range(1, tips.len()) {
    if i == tips.len() - 1 or front(tips.at(i)) != front(tips.at(start)) {
      line(
        ..tips.slice(start, i + 1).map(p => view(scaled(radius, p))),
        stroke: (if front(tips.at(start)) { luma(40) } else { luma(185) }) + 0.35pt,
      )
      start = i
    }
  }
}
