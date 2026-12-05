// A torsion balance that compares how gold and aluminium fall toward the Sun
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": block-arrow, callout, dashed, particle, plane-axes, projection, trace, vector
#import "../../lib/solid.typ": cylinder, prism
#import "../../lib/space.typ": add, dot, sub, times
#import "../../lib/surface.typ": toward

#set page(width: auto, height: auto, margin: 4mm)
#set text(size: 9pt)

#let (azimuth, elevation) = (-72deg, 24deg)
#let quartz = rgb("#dce9f2")
#let gold = rgb("#e3b23c")
#let aluminium = luma(215)
#let beam-ink = rgb("#b03a2e")

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (view, eye) = (projection(azimuth, elevation), toward(azimuth, elevation))
  let corner(angle, r, z: 0) = (r * calc.cos(angle), r * calc.sin(angle), z)
  // the gold mass hangs at the corner nearest the eye.
  let angles = (-90deg, 30deg, 150deg)
  let (outer, inner) = (3.2, 2.45)
  let depth(p) = dot(p, eye)

  let knot = (0, 0, 2.9)
  let clamp = (0, 0, 5)

  // each corner's mass on its stub, far corners first.
  for angle in angles.sorted(key: a => depth(corner(a, outer))) {
    let top = corner(angle, outer - 0.35)
    let foot = add(top, (0, 0, -1.65))
    line(view(top), view(add(foot, (0, 0, 0.9))), stroke: 0.6pt)
    cylinder(view, eye, foot, 0.42, 0.9, fill: if angle == -90deg { gold } else { aluminium })
    content(view(add(foot, (0, 0, 0.38))), if angle == -90deg [Au] else [Al])
  }

  // the frame: one bar along each side of the triangle.
  let bars = range(3).map(i => {
    let (a, b) = (angles.at(i), angles.at(calc.rem(i + 1, 3)))
    (corner(a, outer, z: -0.14), corner(b, outer, z: -0.14), corner(b, inner, z: -0.14), corner(a, inner, z: -0.14))
  })
  for bar in bars.sorted(key: bar => depth(add(bar.at(0), bar.at(1)))) {
    prism(view, eye, bar, (0, 0, 0.14), fill: quartz)
  }

  for angle in angles {
    line(view(corner(angle, (outer + inner) / 2)), view(knot), stroke: 0.4pt)
  }
  line(view(knot), view(clamp), stroke: 0.9pt)
  particle(view(knot), radius: 0.05)
  prism(view, eye, ((-0.5, -0.5, 5), (0.5, -0.5, 5), (0.5, 0.5, 5), (-0.5, 0.5, 5)), (0, 0, 0.25), fill: luma(180))

  // the optical lever: a mirror on the fiber returns the lamp's beam.
  let mirror = (0, 0, 1.7)
  prism(view, eye, ((-0.28, -0.06, 1.42), (0.28, -0.06, 1.42), (0.28, -0.06, 1.98), (-0.28, -0.06, 1.98)), (0, 0.1, 0), fill: rgb("#bcd9ea"))
  let lamp = (3.4, -3, 2.5)
  let detector = (4.2, -1.4, 2.5)
  for end in (lamp, detector) {
    line(view(add(mirror, (0, -0.06, 0))), view(end), stroke: 0.8pt + beam-ink)
  }
  for end in (lamp, detector) {
    let low = add(end, (-0.25, -0.25, -0.25))
    prism(view, eye, (low, add(low, (0.5, 0, 0)), add(low, (0.5, 0.5, 0)), add(low, (0, 0.5, 0))), (0, 0, 0.5), fill: luma(200))
  }
  content(view(add(detector, (0, 0, 0.45))), [photomultiplier], anchor: "south")
  content(view(lamp), [lamp and slit], anchor: "west", padding: 0.45)

  // the Sun is along -x at this hour; it pulls every mass the same way.
  let sunward = (-1.05, 0, 0)
  for angle in angles {
    let from = add(corner(angle, outer - 0.35), (0, 0, -1.9))
    vector(view(from), view(add(from, sunward)))
    let name = if angle == -90deg { $a_"Au"$ } else { $a_"Al"$ }
    content(view(add(from, sunward)), name, anchor: "north-east", padding: 0.06)
  }

  callout((-4.6, 4.1), view((0, 0, 4.1)), [fused-quartz fiber], anchor: "east")
  callout((-4.6, 2.2), view((0, 0.05, 1.8)), [mirror], anchor: "east")
  callout((-4.6, 0.9), view(corner(210deg, 1.42)), [quartz triangle], anchor: "east")

  // the plan view: the Sun's direction turns once a day in the laboratory.
  group({
    set-origin((10, 3.1))
    let radius = 1.25
    circle((0, 0), radius: radius, stroke: dashed)
    let at(a, r: radius) = (r * calc.cos(a), r * calc.sin(a))
    line(..angles.map(a => at(a)), close: true, fill: quartz)
    for a in angles {
      circle(at(a), radius: 0.22, fill: if a == -90deg { gold } else { aluminium })
    }
    for (side, hour) in ((1, [Sun at 6 h]), (-1, [Sun at 18 h])) {
      block-arrow((side * 1.65, 0), (side * 2.55, 0))
      content((side * 2.1, -0.35), hour, anchor: "north")
    }
    content((0, 1.65), [seen from above], anchor: "south")
    content((0, -1.7), [the Sun pulls with $0.59 thin "cm/s"^2$], anchor: "north")
  })

  // the signal: a difference of accelerations would twist the fiber daily.
  group({
    set-origin((7.9, -1.4))
    let (width, height) = (4.3, 1.1)
    plane-axes((0, width + 0.5), (-height - 0.2, height + 0.4), labels: ($t$, [torque]))
    let hour(h) = h / 24 * width
    for h in (6, 12, 18, 24) {
      line((hour(h), -0.07), (hour(h), 0.07))
      content((hour(h), -height - 0.25), [#h h], anchor: "north")
    }
    line(..trace(h => (hour(h), height * calc.sin(h / 24 * 360deg)), 0, 24), stroke: dashed + (paint: beam-ink))
    line((0, 0), (width, 0), stroke: 1.4pt)
    content(
      (width / 2, -height - 0.85),
      anchor: "north",
      align(center)[#text(beam-ink)[dashed:] expected if $a_"Au" != a_"Al"$\ solid: observed, no daily twist],
    )
  })
})
