// Every function draws inside `cetz.canvas`. Points that a shape computes from
// are `(x, y)` number pairs; `vector` also takes any CeTZ coordinate.

#import "@preview/cetz:0.5.3"

#let _add((x, y), (dx, dy)) = (x + dx, y + dy)

/// The strokes of construction lines: `line(a, b, stroke: dashed)`.
#let dashed = (dash: "dashed", thickness: 0.6pt)
#let dotted = (dash: "dotted", thickness: 0.7pt)

/// An arrowed arc about `center` from the angle `from` to the angle `to`, for a
/// rotation in the plane. The label sits `gap` outside the fraction `at` of the
/// arc.
#let turn(center, radius, from, to, label: none, at: 50%, gap: 0.3) = {
  import cetz.draw: arc, content
  arc(
    center,
    radius: radius,
    start: from,
    stop: to,
    anchor: "origin",
    mark: (end: "stealth", fill: black, scale: 0.7),
  )
  if label != none {
    content((rel: (from + (to - from) * (at / 100%), radius + gap), to: center), label)
  }
}

/// An arrow from `from` to `to`. `label` sits at the fraction `at` of the way,
/// and `anchor` names the side of the label that faces that point.
#let vector(from, to, label: none, at: 100%, anchor: "west", padding: 0.1) = {
  import cetz.draw: content, line
  line(from, to, mark: (end: "stealth", fill: black, scale: 0.8))
  if label != none {
    content((from, at, to), label, anchor: anchor, padding: padding)
  }
}

/// A measured length: a bar at `from`, an arrow head at `to` and the label on
/// the middle of the line.
#let dimension(from, to, label) = {
  import cetz.draw: content, line
  line(from, to, mark: (start: "|", end: "stealth", fill: black, scale: 0.7))
  content(
    (from, 50%, to),
    box(fill: white, inset: 1.5pt, label),
  )
}

/// A coil spring from `from` to `to`, with straight leads of length `lead`.
/// `radius` is half the coil's height.
#let spring(from, to, coils: 8, radius: 0.2, lead: 0.15, stroke: 0.7pt) = {
  import cetz.draw: line
  let (dx, dy) = (to.at(0) - from.at(0), to.at(1) - from.at(1))
  let length = calc.sqrt(dx * dx + dy * dy)
  let point(along, across) = _add(from, (
    (along * dx - across * dy) / length,
    (along * dy + across * dx) / length,
  ))
  let span = length - 2 * lead
  // Wider than the advance per turn, so each turn closes into a loop.
  let reach = 0.7 * span / coils
  let samples = 24 * coils
  let coil = range(samples + 1).map(i => {
    let turn = i / samples * coils * 360deg
    point(
      lead + i / samples * span + reach / 2 * (1 - calc.cos(turn)),
      radius * calc.sin(turn),
    )
  })
  line(from, ..coil, to, stroke: stroke)
}

/// A labelled block of mass centered on `center`.
#let mass-block(center, size, label: none, fill: white) = {
  import cetz.draw: content, rect
  let (width, height) = size
  rect(
    _add(center, (-width / 2, -height / 2)),
    _add(center, (width / 2, height / 2)),
    fill: fill,
  )
  if label != none {
    content(center, label)
  }
}

/// A pulley wheel with its axle.
#let pulley(center, radius, fill: white) = {
  import cetz.draw: circle
  circle(center, radius: radius, fill: fill)
  circle(center, radius: 0.04, fill: black)
}

/// An orthographic camera. The result maps a point `(x, y, z)` to the page,
/// with +z up. `azimuth` turns the camera from the +x axis toward +y, and
/// `elevation` lifts it above the xy plane.
#let projection(azimuth, elevation) = ((x, y, z)) => (
  -calc.sin(azimuth) * x + calc.cos(azimuth) * y,
  -calc.sin(elevation) * (calc.cos(azimuth) * x + calc.sin(azimuth) * y)
    + calc.cos(elevation) * z,
)

/// The textbook's slanted view: y to the right, z up, and x down and to the
/// left at `angle` below the horizontal, shortened by `depth`.
#let oblique(angle: 45deg, depth: 0.7) = ((x, y, z)) => (
  y - depth * calc.cos(angle) * x,
  z - depth * calc.sin(angle) * x,
)

/// The three axes of a `view` from the origin, each as long as its entry in
/// `lengths`.
#let axes(view, lengths, labels: ($x$, $y$, $z$)) = {
  let ends = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
    .zip(lengths)
    .map(((unit, length)) => view(unit.map(c => c * length)))
  for (end, label, side) in ends.zip(labels, ("north-east", "west", "south")) {
    vector(view((0, 0, 0)), end, label: label, anchor: side)
  }
}

/// A point mass: a dot with an optional label beside it. `anchor` names the
/// side of the label that faces the dot.
#let particle(center, label: none, anchor: "west", radius: 0.08, fill: black) = {
  import cetz.draw: circle, content
  circle(center, radius: radius, fill: fill)
  if label != none {
    content(center, label, anchor: anchor, padding: radius + 0.08)
  }
}

/// The points `point(t)` for `t` from `from` to `to`. Pass them to `line` as
/// `..trace(...)`.
#let trace(point, from, to, samples: 72) = {
  range(samples + 1).map(i => point(from + (to - from) * (i / samples)))
}

/// Page points along an ellipse in space, `center + u cos t + v sin t` for `t`
/// from `from` to `to`. Pass them to `line` as `..orbit(...)`.
#let orbit(view, center, u, v, from: 0deg, to: 360deg, samples: 72) = {
  let point(t) = view(
    range(3).map(k => center.at(k) + u.at(k) * calc.cos(t) + v.at(k) * calc.sin(t)),
  )
  trace(point, from, to, samples: samples)
}

/// The two axes of a plane figure. `x` and `y` are the `(tail, head)`
/// coordinates of each axis, so a `y` that ends below its tail points down.
#let plane-axes(x, y, labels: ($x$, $y$)) = {
  let (left, right) = x
  let (tail, head) = y
  vector((left, 0), (right, 0), label: labels.at(0))
  vector(
    (0, tail),
    (0, head),
    label: labels.at(1),
    anchor: if head > tail { "south" } else { "east" },
  )
}

/// Dotted lines from `point` to both plane axes. Each label sits at the foot of
/// its line, across the axis from `point`.
#let guides(point, x: none, y: none) = {
  import cetz.draw: content, line
  let (across, up) = point
  line((across, 0), point, (0, up), stroke: dotted)
  if x != none {
    content((across, 0), x, anchor: if up < 0 { "south" } else { "north" }, padding: 0.12)
  }
  if y != none {
    content((0, up), y, anchor: if across < 0 { "west" } else { "east" }, padding: 0.12)
  }
}

/// A curved arrow around a vertical axis through `center`, for a rotation.
#let spin(center, radius, label: none) = {
  import cetz.draw: content, line
  let point(t) = _add(center, (radius * calc.cos(t), 0.35 * radius * calc.sin(t)))
  line(..trace(point, 160deg, 385deg), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.6))
  if label != none {
    content(point(360deg), label, anchor: "west", padding: 0.15)
  }
}

/// A label at `from` with a short arrow to the thing it names at `to`.
/// `anchor` names the side of the label that faces the arrow.
#let callout(from, to, label, anchor: "south") = {
  import cetz.draw: content, line
  line(from, to, stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.5))
  content(from, label, anchor: anchor, padding: 0.06)
}

/// A wide filled arrow, as textbooks draw the acceleration of a frame.
#let block-arrow(from, to, width: 0.2, head: 0.4, fill: luma(175)) = {
  import cetz.draw: line
  let (dx, dy) = (to.at(0) - from.at(0), to.at(1) - from.at(1))
  let length = calc.sqrt(dx * dx + dy * dy)
  let point(along, across) = _add(from, (
    (along * dx - across * dy) / length,
    (along * dy + across * dx) / length,
  ))
  let neck = length - head
  line(
    point(0, width / 2),
    point(neck, width / 2),
    point(neck, width),
    point(length, 0),
    point(neck, -width),
    point(neck, -width / 2),
    point(0, -width / 2),
    close: true,
    fill: fill,
  )
}

#let _hatch = tiling(size: (3pt, 3pt), {
  place(line(start: (0pt, 3pt), end: (3pt, 0pt), stroke: 0.4pt + luma(110)))
})

/// A floor from `from` rightward over `length`, shaded underneath.
#let ground(from, length, depth: 0.28) = {
  import cetz.draw: line, rect
  let end = _add(from, (length, 0))
  rect(from, _add(end, (0, -depth)), stroke: none, fill: _hatch)
  line(from, end)
}

/// A box on wheels. `origin` is its lower left corner. `wheels` gives each
/// axle's distance from the left edge; the axles hang `drop` below the box, so
/// the wheels touch the floor at `origin.y - drop - radius`.
#let cart(origin, size, wheels: (), radius: 0.7, drop: 0.3) = {
  import cetz.draw: circle, rect
  let axles = wheels.map(x => _add(origin, (x, -drop)))
  for axle in axles {
    circle(axle, radius: radius, fill: white)
  }
  rect(origin, _add(origin, size), fill: white)
  for axle in axles {
    circle(axle, radius: 0.08, fill: rgb("#cfe3e8"))
  }
}

/// The point `length` away from `pivot`, at `swing` from the downward vertical,
/// positive toward +x.
#let hanging(pivot, length, swing) = {
  _add(pivot, (length * calc.sin(swing), -length * calc.cos(swing)))
}

/// A bob on a string, at the `swing` that `hanging` measures. The group `name` has the anchors `pivot`, `bob` and `rest`, where
/// `rest` is the bob's position at `swing: 0deg`.
#let pendulum(
  pivot,
  length,
  swing,
  radius: 0.08,
  label: none,
  reference: true,
  name: "pendulum",
) = {
  import cetz.draw: anchor, circle, group, line
  let bob = hanging(pivot, length, swing)
  let rest = _add(pivot, (0, -length))
  group(name: name, {
    anchor("pivot", pivot)
    anchor("bob", bob)
    anchor("rest", rest)
    if reference {
      // Short enough that the ghost bob still reads as a circle.
      let ghost = (dash: (1.4pt, 1pt), thickness: 0.6pt)
      line(pivot, _add(rest, (0, radius)), stroke: ghost)
      circle(rest, radius: radius, stroke: ghost)
    }
    line(pivot, bob)
    circle(bob, radius: radius, fill: luma(130))
    if label != none {
      // `angle` sweeps counterclockwise from its first arm to its second.
      let (first, second) = if swing < 0deg { (bob, rest) } else { (rest, bob) }
      cetz.angle.angle(
        pivot,
        first,
        second,
        radius: length * 0.55,
        label: label,
        label-radius: 68%,
      )
    }
  })
}

/// An upright rocket. `base` is the bottom center of the hull; the nozzle hangs
/// below it. The group `name` has the anchors `nose`, `nozzle` and `side`.
#let rocket(
  base,
  width: 0.65,
  height: 2.1,
  nose: 0.33,
  nozzle: 0.5,
  fill: luma(230),
  name: "rocket",
) = {
  import cetz.draw: anchor, group, line
  let at(x, y) = _add(base, (x, y))
  let half = width / 2
  group(name: name, {
    anchor("nose", at(0, height))
    anchor("nozzle", at(0, -nozzle))
    anchor("side", at(half, height / 2))
    line(
      at(-half, 0),
      at(half, 0),
      at(half, height - nose),
      at(0, height),
      at(-half, height - nose),
      close: true,
      fill: fill,
    )
    line(
      at(-width * 0.2, 0),
      at(width * 0.2, 0),
      at(width * 0.38, -nozzle),
      at(-width * 0.38, -nozzle),
      close: true,
      fill: fill,
    )
  })
}

/// A small hexagonal lump of mass, such as expelled propellant.
#let pellet(center, radius: 0.18, fill: luma(190)) = {
  import cetz.draw: polygon
  polygon(center, 6, radius: radius, angle: 90deg, fill: fill)
}
