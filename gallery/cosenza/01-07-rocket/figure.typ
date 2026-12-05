// 1.7 Rocket in vertical motion
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  line((2.15, 0), (2.15, 5.1), mark: (end: "straight", scale: 1.6))
  content((2.15, 5.2), $bold(y)$, anchor: "south")

  content((0, 4.8), $bold(t)$)
  rocket((0, 0.5), name: "before")
  vector("before.nose", (0, 3.7), label: $bold(v)$, at: 50%)
  content((rel: (0.25, 0), to: "before.side"), $bold(m)$, anchor: "west")

  content((4.35, 4.8), $bold(t + d t)$)
  rocket((4.35, 0.5), name: "after")
  pellet((4.35, 0.75), radius: 0.15, fill: white)
  vector("after.nose", (4.35, 3.95), label: $bold(v + d v)$, at: 50%)
  content((rel: (0.25, 0), to: "after.side"), $bold(m - d m_p)$, anchor: "west")

  vector((4.35, -0.82), (4.35, -0.22), label: $bold(u)$, at: 70%)
  pellet((4.35, -1.02))
  content((4.65, -1.02), $bold(d m_p)$, anchor: "west")
})
