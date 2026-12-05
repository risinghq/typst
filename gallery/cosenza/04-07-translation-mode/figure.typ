// 4.7 Triatomic molecule: uniform translation
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/molecule.typ": molecule

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  molecule()
  block-arrow((2, 1.15), (3.4, 1.15), fill: luma(150))
  content((2.7, 1.45), [$bold(v) =$ const], anchor: "south")
  for x in (1.3, 3.9) {
    content((x, -1.05), $=$)
  }
})
