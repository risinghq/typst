// Inclined plane
#import "@preview/cetz:0.5.3"

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let th = 30deg
  let corner = (6, 6 * calc.tan(th))
  line((0, 0), (6, 0), corner, close: true)
  cetz.angle.angle((0, 0), (6, 0), corner, label: $theta$, radius: 1.2, label-radius: 135%)

  group({
    rotate(th, origin: (0, 0))
    rect((3, 0), (4.6, 1), fill: luma(235))
    let c = (3.8, 0.5)
    let force(to, label, anchor) = {
      line(c, (rel: to, to: c), mark: (end: "stealth", fill: black), name: "force")
      content("force.end", label, anchor: anchor, padding: 0.1)
    }
    force((0, 1.9), $arrow(N)$, "south")
    force((1.7, 0), $arrow(f)$, "west")
    force((-1.6 * calc.sin(th), -1.6 * calc.cos(th)), $m arrow(g)$, "north")
    circle(c, radius: 0.05, fill: black)
    content((3.3, 0.75), $m$)
  })
})
