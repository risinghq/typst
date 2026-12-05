// 5.28 Path of the axis of the Kovalevskaya top
#import "@preview/cetz:0.5.3"
#import "../../lib/top.typ": axis-tips, globe, heavy-top

#set page(width: auto, height: auto, margin: 4mm)

// I11 = I22 = 2 I33 with the centre of mass on x1. The book gives no values.
#let states = heavy-top((2, 2, 1), (1, 0, 0), 4, (0, 0.6, 3), 1.2, 0.02, 6000)

#cetz.canvas(globe(axis-tips(states)))
