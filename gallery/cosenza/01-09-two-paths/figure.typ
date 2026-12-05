// 1.9 Two paths between two points, and a closed contour
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let upper = ((0, 0), (0.1, 0.9), (0.9, 1.45), (2.2, 1.75), (3, 2.5))
  let lower = ((0, 0), (1.4, 0.05), (2.4, 0.45), (2.9, 1.35), (3, 2.5))
  // A path with an arrow head part of the way along it.
  let travel(points, at, name) = {
    catmull(..points, name: name)
    mark(
      (name: name, anchor: at),
      (name: name, anchor: at + 3%),
      symbol: ">",
      scale: 1.2,
    )
  }

  for (offset, closed) in ((0, false), (5.4, true)) {
    group({
      translate((offset, 0))
      travel(upper, 45%, "upper")
      // The closed contour runs back along the lower path.
      if closed {
        travel(lower.rev(), 55%, "lower")
        content((1.8, 0.95), $S$)
        content((2.4, 0.2), $bold(C)$, anchor: "north-west")
      } else {
        travel(lower, 55%, "lower")
        content((1.1, 1.65), $bold(A)$, anchor: "south")
        content((2.4, 0.2), $bold(B)$, anchor: "north-west")
      }
      particle((0, 0), radius: 0.11)
      particle((3, 2.5), radius: 0.11)
      content((-0.2, 0.15), $bold(1)$, anchor: "south-east")
      content((3.12, 2.65), $bold(2)$, anchor: "south-west")
    })
  }
})
