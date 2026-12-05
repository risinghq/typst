// Covering a sphere with two coordinate patches
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": projection, trace
#import "../../lib/space.typ": add, dot, sub, times
#import "../../lib/surface.typ": toward

#set page(width: auto, height: auto, margin: 4mm)
#set text(size: 9pt)

#let north-ink = rgb("#1f5f99")
#let south-ink = rgb("#b03a2e")
// the latitude where each patch of the last panel stops, past the equator.
#let reach = 23.4deg

#let at(latitude, longitude) = (
  calc.cos(latitude) * calc.cos(longitude),
  calc.cos(latitude) * calc.sin(longitude),
  calc.sin(latitude),
)

// The point where the line from the pole `(0, 0, -side)` to the point
// `(u, v, side)` of the opposite tangent plane meets the unit sphere.
#let stereo(u, v, side: 1) = {
  let k = 4 / (u * u + v * v + 4)
  (k * u, k * v, side * (2 * k - 1))
}

// The runs of consecutive samples of `points` that satisfy `keep`.
#let runs(points, keep) = {
  let (done, run) = ((), ())
  for p in points {
    if keep(p) {
      run.push(p)
    } else {
      done.push(run)
      run = ()
    }
  }
  done.push(run)
  done.filter(r => r.len() > 1)
}

// The part of a curve on the sphere that faces the eye and lies inside `keep`.
#let on-sphere(view, eye, points, keep: p => true, stroke: 0.5pt) = {
  import cetz.draw: line
  for run in runs(points, p => dot(p, eye) >= -0.001 and keep(p)) {
    line(..run.map(view), stroke: stroke)
  }
}

// The images of the plane's grid lines, `u` or `v` constant.
#let grid-images(side) = {
  let lines = ()
  for k in range(-6, 7) {
    let c = k * 0.8
    // samples crowd toward the middle, where the image moves fastest.
    let far = trace(s => 2 * calc.tan(s), -88deg, 88deg, samples: 240)
    lines.push(far.map(s => stereo(c, s, side: side)))
    lines.push(far.map(s => stereo(s, c, side: side)))
  }
  lines
}

#let caption(body) = {
  import cetz.draw: content
  content((0, -1.35), anchor: "north", align(center, body))
}

#cetz.canvas(length: 2.1cm, {
  import cetz.draw: *

  group({
    let (azimuth, elevation) = (20deg, 28deg)
    let (view, eye) = (projection(azimuth, elevation), toward(azimuth, elevation))
    circle((0, 0), radius: 1, stroke: 0.7pt)
    for k in range(18) {
      on-sphere(view, eye, trace(a => at(a, k * 20deg), -90deg, 90deg))
    }
    for k in range(-5, 6) {
      on-sphere(view, eye, trace(a => at(k * 15deg, a), 0deg, 360deg, samples: 144))
    }
    caption[latitude and longitude:\ singular at both poles]
  })

  group({
    set-origin((3.9, 0))
    // seen from below the equator, so the south pole shows and the sphere
    // stands in front of the plane.
    let (azimuth, elevation) = (16deg, -24deg)
    let (view, eye) = (projection(azimuth, elevation), toward(azimuth, elevation))
    let half = 1.6
    let corner(u, v) = view((u, v, 1))
    line(corner(-half, -half), corner(half, -half), corner(half, half), corner(-half, half), close: true, stroke: 0.5pt)
    for k in range(-1, 2) {
      let c = k * 0.8
      line(corner(c, -half), corner(c, half), stroke: 0.5pt)
      line(corner(-half, c), corner(half, c), stroke: 0.5pt)
    }
    circle((0, 0), radius: 1, fill: white, stroke: 0.7pt)
    for image in grid-images(1) {
      on-sphere(view, eye, image)
    }
    let (u, v) = (-1.6, 0.8)
    let (pole, on, flat) = ((0, 0, -1), stereo(u, v), (u, v, 1))
    line(view(pole), view(on), stroke: (dash: "dotted", thickness: 1.2pt))
    line(view(on), view(flat), stroke: 1.2pt)
    for p in (pole, on, flat) {
      circle(view(p), radius: 0.035, fill: black)
    }
    caption[the tangent plane's grid, projected\ from the south pole: singular there only]
  })

  group({
    set-origin((7.8, 0))
    let (azimuth, elevation) = (20deg, 12deg)
    let (view, eye) = (projection(azimuth, elevation), toward(azimuth, elevation))
    // the front of the parallel at `latitude`, from the left limb to the right.
    let parallel-front(latitude) = {
      // on the limb `cos(longitude - azimuth) = -tan(latitude) tan(elevation)`.
      let half = calc.acos(-calc.tan(latitude) * calc.tan(elevation))
      trace(a => view(at(latitude, a)), azimuth - half, azimuth + half)
    }
    let lower = parallel-front(-reach)
    let upper = parallel-front(reach)
    circle((0, 0), radius: 1, stroke: none, fill: white)
    // the overlap is the band between the two bounding parallels.
    let limb(from, to) = {
      let angle(p) = calc.atan2(p.at(0), p.at(1))
      // the short way round, also across the cut of `atan2`.
      let turn = angle(to) - angle(from)
      if turn > 180deg { turn -= 360deg }
      if turn < -180deg { turn += 360deg }
      trace(a => (calc.cos(a), calc.sin(a)), angle(from), angle(from) + turn, samples: 16)
    }
    line(
      ..lower,
      ..limb(lower.last(), upper.last()),
      ..upper.rev(),
      ..limb(upper.first(), lower.first()),
      close: true,
      stroke: none,
      fill: luma(225),
    )
    for image in grid-images(1) {
      on-sphere(view, eye, image, keep: p => p.at(2) >= calc.sin(-reach), stroke: 0.5pt + north-ink)
    }
    for image in grid-images(-1) {
      on-sphere(view, eye, image, keep: p => p.at(2) <= calc.sin(reach), stroke: (paint: south-ink, thickness: 0.5pt, dash: "densely-dashed"))
    }
    line(..lower, stroke: 1pt + north-ink)
    line(..upper, stroke: 1pt + south-ink)
    circle((0, 0), radius: 1, stroke: 0.7pt)
    caption[two patches, #text(north-ink)[north] and #text(south-ink)[south],\ overlapping between $plus.minus 23.4 degree$]
  })
})
