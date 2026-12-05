// 3.23 Deviation from a circular orbit in an effective potential
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/potential.typ": potential-axes, root, turning

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  // The well is drawn in units of r and stretched across the page.
  let stretch = 1.8
  let (curvature, barrier, depth) = (0.3, 24, 7.4)
  let well(r) = curvature * r * r + barrier / (r * r) - depth
  let effective(x) = well(x / stretch)
  let bottom = stretch * calc.pow(barrier / curvature, 0.25)
  let shallow = effective(bottom) + 0.7
  let excess(x) = effective(x) - shallow
  let (near, far) = (root(excess, 3.2, bottom), root(excess, bottom, 9))
  let displaced = bottom + 0.55

  potential-axes(11, -3.8, 2.2)
  line(..trace(x => (x, effective(x)), 3.02, 9.9, samples: 140), stroke: 1.4pt)
  turning(near, shallow)
  turning(far, shallow)
  content((near, 0), $r_"min"$, anchor: "south-east", padding: 0.08)
  content((far, 0), $r_"max"$, anchor: "south-west", padding: 0.08)
  line((bottom, effective(bottom)), (bottom, 1.4), stroke: dashed)
  line((displaced, effective(displaced)), (displaced, 1.4), stroke: dashed)
  content((bottom, 0), $r_0$, anchor: "south-east", padding: 0.08)
  vector((bottom, 0.95), (displaced, 0.95))
  content(((bottom + displaced) / 2, 0.95), $eta$, anchor: "south", padding: 0.12)
  line((near, shallow), (far, shallow), stroke: dashed)
  line((0, effective(bottom)), (bottom, effective(bottom)), stroke: dashed)
  content((0, effective(bottom)), $V_"ef" ("min")$, anchor: "east", padding: 0.12)
})
