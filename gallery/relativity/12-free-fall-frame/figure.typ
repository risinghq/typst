// A ball fired through aligned holes tests whether a frame is inertial
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": block-arrow, callout, dashed, particle, projection, trace
#import "../../lib/solid.typ": prism
#import "../../lib/surface.typ": toward

#set page(width: auto, height: auto, margin: 4mm)
#set text(size: 9pt)

// the camera looks from the side of increasing `x`, so painting in order of `x`
// puts nearer plates over farther ones.
#let (azimuth, elevation) = (-65deg, 18deg)
#let view = projection(azimuth, elevation)
#let eye = toward(azimuth, elevation)

#let plates = (0, 2.2, 4.4)
#let (half, top) = (1.4, 3)
// the height of the holes. The cannon is bolted to the first plate, so the ball
// starts at `x = 0`.
#let aim = 2.2
// `k` in the drop `k s²` after a horizontal distance `s`, at rest in gravity.
#let sag = 0.18
#let ball-ink = rgb("#b03a2e")

#let rim(x, radius) = trace(a => view((x, radius * calc.cos(a), aim + radius * calc.sin(a))), 0deg, 360deg, samples: 36)

#let cannon() = {
  import cetz.draw: line
  prism(view, eye, ((-1.3, -0.2, aim - 0.2), (0, -0.2, aim - 0.2), (0, 0.2, aim - 0.2), (-1.3, 0.2, aim - 0.2)), (0, 0, 0.4), fill: luma(190))
}

#let plate(x) = {
  prism(view, eye, ((x, -half, 0), (x, half, 0), (x, half, top), (x, -half, top)), (0.1, 0, 0), fill: rgb("#cfe3f0").transparentize(35%))
  import cetz.draw: line
  line(..rim(x + 0.1, 0.2), close: true, fill: white, stroke: 0.7pt)
}

#let rods(from, to) = {
  import cetz.draw: line
  for y in (half - 0.15, 0.15 - half) {
    for z in (0.15, top - 0.15) {
      line(view((from, y, z)), view((to, y, z)), stroke: 1.2pt + luma(110))
    }
  }
}

// The path of the ball, as a point for each horizontal distance `s` flown. A
// ball that meets the second plate off its hole comes back with 0.4 of its speed
// along `x`.
#let flight(falling) = {
  if falling {
    return s => (s, 0, aim)
  }
  let hit = plates.at(1)
  s => {
    let x = if s <= hit { s } else { hit - 0.4 * (s - hit) }
    (x, 0, aim - sag * s * s)
  }
}

// The part of the path between the faces of two neighbouring plates.
#let leg(path, from, to) = {
  import cetz.draw: line
  line(..trace(s => view(path(s)), from, to), stroke: 1pt + ball-ink)
}

#let strobe(path, stations) = {
  for s in stations {
    particle(view(path(s)), radius: 0.09, fill: ball-ink)
  }
}

#let pocket(x) = {
  import cetz.draw: line
  let tip = view((x + 0.85, 0, aim - 0.25))
  for (i, point) in rim(x + 0.1, 0.3).enumerate() {
    if calc.rem(i, 3) == 0 {
      line(point, tip, stroke: 0.3pt + luma(90))
    }
  }
  line(..rim(x + 0.1, 0.3), close: true, stroke: 0.7pt)
}

#let apparatus(falling) = {
  import cetz.draw: content, line
  let path = flight(falling)
  cannon()
  plate(plates.at(0))
  rods(plates.at(0) + 0.1, plates.at(1))
  if not falling {
    line(view((plates.at(0) + 0.1, 0, aim)), view((plates.at(1), 0, aim)), stroke: dashed)
  }
  leg(path, plates.at(0) + 0.1, plates.at(1))
  if falling {
    strobe(path, (0.8, 1.6))
  } else {
    // the rebound, until the ball reaches the floor of the frame.
    leg(path, plates.at(1), calc.sqrt(aim / sag))
    strobe(path, (0.8, 1.5, 2.9, calc.sqrt(aim / sag)))
  }
  plate(plates.at(1))
  rods(plates.at(1) + 0.1, plates.at(2))
  if falling {
    leg(path, plates.at(1) + 0.1, plates.at(2))
    strobe(path, (3.1, 3.8))
  } else {
    line(view((plates.at(1) + 0.1, 0, aim)), view((plates.at(2), 0, aim)), stroke: dashed)
  }
  plate(plates.at(2))
  // the caught ball lies inside the mesh.
  if falling {
    strobe(path, (plates.at(2) + 0.38,))
  }
  pocket(plates.at(2))
}

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  group({
    apparatus(true)
    for x in (0.4, 4) {
      let (px, py) = view((x, 0, 0))
      block-arrow((px, py - 0.35), (px, py - 1.25))
    }
    let (px, py) = view((2.2, 0, 0))
    content((px, py - 0.8), $bold(g)$)
    callout((-1.6, 3.9), view((-0.95, 0, aim + 0.2)), [spring cannon], anchor: "south")
    callout((1.6, 4.3), view((plates.at(0), 0, top)), [lucite plate], anchor: "south")
    callout((5.9, 0.1), view((plates.at(2) + 0.6, 0, aim - 0.3)), [mesh pocket], anchor: "north")
    content((2, -2.3), anchor: "north", align(center)[released: frame and ball fall together,\ and the ball crosses every hole in a straight line])
  })

  group({
    set-origin((9.4, 0))
    for x in (plates.at(0), plates.at(2)) {
      line(view((x + 0.05, 0, top)), view((x + 0.05, 0, top + 1.3)), stroke: 0.8pt)
    }
    let beam(x, z) = view((x + 0.05, 0, z))
    line(beam(-0.7, top + 1.3), beam(5.1, top + 1.3), stroke: 3pt + luma(110))
    apparatus(false)
    callout((5.7, 0.1), view((plates.at(1), 0, aim - sag * calc.pow(plates.at(1), 2))), [misses the\ second hole], anchor: "north")
    content((2, -2.3), anchor: "north", align(center)[hung at rest: the ball sags below the line\ of the holes (dashed), strikes and rebounds])
  })
})
