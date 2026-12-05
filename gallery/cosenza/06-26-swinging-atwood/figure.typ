// 6.26 An Atwood machine with two degrees of freedom, r and θ
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": extent

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *
  let wheel = 0.35
  let hub = (0, 0)
  let swing = 33deg
  let length = 3.2
  // The rope leaves the left of the wheel vertically and its upper right along
  // the swinging side.
  let leave = (wheel * calc.cos(swing), wheel * calc.sin(swing))
  let bob = (leave.at(0) + length * calc.sin(swing), leave.at(1) - length * calc.cos(swing))
  let weight = (-wheel, -4.4)

  line((-wheel, 0), weight)
  line(leave, bob)
  circle(hub, radius: wheel, fill: luma(160))
  circle(hub, radius: 0.14, fill: white)
  particle(weight, radius: 0.15, label: $m_2$)
  particle(bob, radius: 0.15)
  content(bob, $m_1$, anchor: "south-west", padding: 0.2)
  content((leave, 45%, bob), $r$, anchor: "south-west", padding: 0.08)

  // The angle from the vertical through the departure point.
  let drop = (leave.at(0), -3)
  line(leave, drop, stroke: dashed)
  turn(leave, 1.7, -90deg, -90deg + swing, label: $theta$, gap: -0.45)
  arc(leave, start: -72deg, stop: -32deg, radius: length + 0.55, anchor: "origin", mark: (symbol: "stealth", fill: black, scale: 0.7))
  extent((-wheel - 0.55, -5), (-wheel - 0.55, -3.8))
})
