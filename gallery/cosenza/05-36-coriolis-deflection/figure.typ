// 5.36 Deflection of a projectile on the Earth by the Coriolis effect
#import "@preview/cetz:0.5.3"

#set page(width: auto, height: auto, margin: 4mm)

#let sea = rgb("#bcd3dc")
#let ink = rgb("#1c2f5e")
#let track = rgb("#b3127a")
#let radius = 1.5

#cetz.canvas({
  import cetz.draw: *

  // A globe with a track from `start` to `end` that bends through `bend`.
  let globe(at, start, bend, end, named: false) = group({
    set-origin(at)
    line((0, radius), (0, radius + 0.45), stroke: ink + 1pt)
    line((0, -radius), (0, -radius - 0.45), stroke: ink + 1pt)
    circle((0, 0), radius: radius, fill: sea, stroke: ink + 0.9pt)
    arc((0, -0.25), start: 180deg, stop: 360deg, radius: (radius * 0.986, 0.35), anchor: "origin", stroke: ink + 0.8pt)
    arc((0, radius + 0.24), start: 120deg, stop: 420deg, radius: (0.27, 0.1), anchor: "origin", stroke: track + 0.9pt, mark: (end: "stealth", fill: track, scale: 0.6))
    bezier(start, end, bend, stroke: track + 1.6pt, mark: (end: "stealth", fill: track))
    if named {
      let name(position, letter, anchor) = content(position, text(ink, weight: "bold", letter), anchor: anchor, padding: 0.1)
      name((0, radius + 0.5), [N], "south")
      name((0, -radius - 0.5), [S], "north")
      name((-radius, 0), [W], "east")
      name((radius, 0), [E], "west")
    }
  })

  // Northern hemisphere on the left, southern on the right. A track turns to
  // the right of its motion in the north and to the left in the south.
  globe((0, 0), (0, 0.05), (0, 0.8), (0.55, 1.15), named: true)
  globe((0, -4.8), (0, 1.15), (0, 0.4), (-0.55, 0.05))
  globe((7, 0), (0, -0.35), (0, -0.9), (0.5, -1.3), named: true)
  globe((7, -4.8), (0, -1.3), (0, -0.7), (-0.5, -0.35))
  line((3.5, 2.3), (3.5, -6.6), stroke: ink + 1pt)
})
