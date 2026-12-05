// 5.3 Angular velocity about an axis through the centre of mass
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let point = (3.65, 3.45)
  let tip = (2.6, 4.2)

  lump(body-in-laboratory, paint: luma(240))
  laboratory()
  triad(cm, ..body-axes)
  line(cm, (cm, -55%, tip), stroke: (dash: "dashed", thickness: 0.6pt))
  vector(cm, tip)
  content(tip, $bold(Omega)$, anchor: "west", padding: 0.12)
  spin(cm.zip(tip).map(((a, b)) => a + 0.62 * (b - a)), 0.32)
  vector(cm, point)
  particle(point, label: $P$, anchor: "south", radius: 0.09, fill: luma(100))
  content((cm, 60%, point), $bold(r)$, anchor: "west", padding: 0.12)
  content(cm, text(0.85em)[CM], anchor: "north-west", padding: 0.18)
})
