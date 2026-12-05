// A ring of free particles as a gravitational wave passes
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": dotted, trace

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // the strain is far larger than any real wave's, so that it can be seen.
  let strain = 0.5
  let (column, row) = (2.7, 3)
  let phases = (0deg, 90deg, 180deg, 270deg, 360deg)
  // the proper displacement of a particle at (x, y), to first order in the strain,
  // for a wave moving along z.
  let polarizations = (
    ($h_+$, (x, y, h) => (x + h * x / 2, y - h * y / 2)),
    ($h_times$, (x, y, h) => (x + h * y / 2, y + h * x / 2)),
  )

  for (i, (name, displaced)) in polarizations.enumerate() {
    let height = -i * row
    content((-1.7, height), name)
    for (j, phase) in phases.enumerate() {
      let h = strain * calc.sin(phase)
      let place(a) = {
        let (x, y) = displaced(calc.cos(a), calc.sin(a), h)
        (j * column + x, height + y)
      }
      line(..trace(a => (j * column + calc.cos(a), height + calc.sin(a)), 0deg, 360deg), stroke: dotted + (paint: luma(150)))
      line(..trace(place, 0deg, 360deg), stroke: 0.5pt)
      for k in range(12) {
        circle(place(k * 30deg), radius: 0.075, fill: black)
      }
    }
  }
  for (j, label) in ($0$, $pi \/ 2$, $pi$, $3 pi \/ 2$, $2 pi$).enumerate() {
    content((j * column, 1.75), $omega t = label$)
  }
})
