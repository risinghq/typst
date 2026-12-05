// 3.19 Area swept by the position vector in the time dt
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let radius(angle) = 6.2 - 2.4 * (angle / 90deg)
  let path(angle) = (angle, radius(angle))
  let (start, stop) = (34deg, 50deg)
  let polar(angle) = (radius(angle) * calc.cos(angle), radius(angle) * calc.sin(angle))

  plane-axes((-0.6, 7), (-0.6, 5))
  content((0, 0), $0$, anchor: "north-east", padding: 0.12)
  line((0, 0), ..trace(polar, start, stop, samples: 12), close: true, fill: luma(200), stroke: none)
  line(..trace(polar, 8deg, 76deg), stroke: 1.2pt)
  vector((0, 0), polar(start), label: $arrow(r)(t)$, at: 62%, anchor: "north-west", padding: 0.05)
  vector((0, 0), polar(stop), label: $arrow(r)(t + d t)$, at: 66%, anchor: "south-east", padding: 0.08)
  content(((start + stop) / 2, 4.2), $d A$)
  turn((0, 0), 1.3, start, stop, label: $d theta$, gap: 0.4)
  callout((4.9, 3.9), (stop - 8deg, radius(stop - 8deg)), $r d theta$, anchor: "south-west")
})
