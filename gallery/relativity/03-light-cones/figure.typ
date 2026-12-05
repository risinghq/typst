// Light cones tipping over at the horizon, in ingoing Eddington-Finkelstein coordinates
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": dashed, plane-axes, trace

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas(length: 0.9cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // lengths and times are in units of M, and t is v - r for the advanced time v.
  let horizon = 2
  let (width, top) = (9.5, 10)
  // outgoing light: t = r + 4 ln|r/2 - 1| + const. The parameter is that
  // logarithm, which spaces the samples evenly where a ray hugs the horizon.
  for shift in (-4, 0, 4, 8, 12, 16) {
    for (side, last) in ((-1, 0), (1, calc.ln(width / horizon - 1))) {
      let ray(w) = {
        let r = horizon * (1 + side * calc.exp(w))
        (r, r + 4 * w + shift)
      }
      let inside = trace(ray, -12, last, samples: 600).filter(((r, t)) => t >= 0 and t <= top)
      if inside.len() > 1 { line(..inside, stroke: 0.4pt + luma(150)) }
    }
  }
  for start in range(2, 20, step: 4) {
    line(
      (calc.max(0, start - top), calc.min(start, top)),
      (calc.min(width, start), calc.max(0, start - width)),
      stroke: dashed + (paint: luma(150)),
    )
  }

  line((horizon, 0), (horizon, top), stroke: 1.4pt)
  zigzag(line((0, 0), (0, top)), amplitude: 0.18, segment-length: 0.3, stroke: 0.8pt)

  let reach = 0.75
  for (r, t) in ((0.9, 5), (2, 7), (3.4, 5), (5.4, 7), (8, 4.5)) {
    // the future cone's edges run along (dr, dt) of ingoing and outgoing light.
    let edges = ((-1, 1), (r - horizon, r + horizon)).map(((dr, dt)) => {
      let length = calc.norm(dr, dt)
      (r + reach * dr / length, t + reach * dt / length)
    })
    line((r, t), ..edges, close: true, fill: rgb("#f2c14e"), stroke: 0.7pt)
    circle((r, t), radius: 0.07, fill: black)
  }

  line((0, 0), (width + 0.6, 0), mark: (end: ">", fill: black))
  line((0, 0), (-0.8, 0), stroke: 0pt)
  content((width + 0.6, 0), $r$, anchor: "west", padding: 0.12)
  line((width, 0), (width, top + 0.6), mark: (end: ">", fill: black), stroke: 0.5pt)
  content((width, top + 0.6), $t = v - r$, anchor: "south", padding: 0.12)
  content((0, top), [singularity $r = 0$], anchor: "south", padding: 0.15)
  content((horizon, 0), $r = 2 M$, anchor: "north", padding: 0.15)
  content((width / 2 + 1, -0.8), [solid: outgoing light #h(1.5em) dashed: ingoing light], anchor: "north")
})
