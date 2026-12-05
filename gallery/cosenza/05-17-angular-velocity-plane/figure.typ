// 5.17 The angular velocity ν in the (x1, x2) plane
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let tip = (2.7, 2.7)
  let (tx, ty) = tip

  vector((0, 0), (4.6, 0), label: $x_1$, anchor: "north")
  vector((0, 0), (0, 3.9), label: $x_2$, anchor: "east")
  line((0, ty), tip, (tx, 0), stroke: dashed)
  line((0, 0), (-1.5, -1.5), stroke: dashed)
  vector((0, 0), tip, label: $bold(nu)$, anchor: "south-west")
  turn((0, 0), 1.1, 0deg, 45deg, label: $omega t$, gap: 0.45)
  content((tx / 2, 0), $Omega_1$, anchor: "north", padding: 0.15)
  content((0, ty / 2), $Omega_2$, anchor: "east", padding: 0.15)
  content((0.62 * tx, 0.62 * ty), $D$, anchor: "south-east", padding: 0.08)
  content((-1.5, -1.5), $C$, anchor: "north-east", padding: 0.08)
})
