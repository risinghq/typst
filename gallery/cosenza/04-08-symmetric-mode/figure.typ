// 4.8 Triatomic molecule: symmetric stretching mode
#import "@preview/cetz:0.5.3"
#import "../../lib/molecule.typ": molecule

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  molecule(above: (-1, 0, 1), below: (1, 0, -1))
})
