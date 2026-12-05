// RLC circuit
#import "@preview/cetz:0.5.2"
#import "@preview/zap:0.6.0"

#set page(width: auto, height: auto, margin: 4mm)

#zap.circuit({
  import zap: *

  cetz.draw.set-style(zap: (variant: "ieee"))
  vsource("v", (0, 0), (0, 3), label: $V_s$)
  resistor("r", (0, 3), (3, 3), label: $R$)
  inductor("l", (3, 3), (6, 3), label: $L$)
  capacitor("c", (6, 3), (6, 0), label: $C$)
  wire((6, 0), (0, 0))
})
