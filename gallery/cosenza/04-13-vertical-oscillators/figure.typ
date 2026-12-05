// 4.13 Two vertically coupled harmonic oscillators
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  let rest = (-1.7, -3.4)
  let moved = (-2.6, -5.1)
  let stretched = 4.6

  // A length measured downward from `top`. `at` moves the label off a line that
  // crosses the middle.
  let drop(x, top, bottom, label, at: auto) = {
    vector((x, top), (x, bottom))
    let height = if at == auto { (top + bottom) / 2 } else { at }
    content((x, height), label, anchor: "west", padding: 0.1)
  }

  for (x, left, right, heights) in ((0, -0.8, 2.8, rest), (stretched, -1.4, 3.4, moved)) {
    ground((x + left, 0), right - left, depth: -0.28)
    vector((x, 0), (x, 1), label: $y$, anchor: "east")
    spring((x, 0), (x, heights.at(0)), coils: 5, radius: 0.22, lead: 0.2)
    spring((x, heights.at(0)), (x, heights.at(1)), coils: 5, radius: 0.22, lead: 0.2)
    for y in heights {
      particle((x, y), radius: 0.17)
    }
  }
  for (i, (high, low)) in rest.zip(moved).enumerate() {
    line((0, high), (stretched + 1.2, high), stroke: dashed)
    line((stretched - 0.8, low), (stretched + 3.4, low))
    drop(stretched + 1.2, high, low, $eta_#(i + 1)$)
    content((0, high), $m_#(i + 1)$, anchor: "east", padding: 0.3)
    content((0, (high + (0, rest.at(0)).at(i)) / 2), $k$, anchor: "east", padding: 0.35)
  }
  drop(1.1, 0, rest.at(0), $y_10$)
  drop(2.2, 0, rest.at(1), $y_20$, at: -2.5)
  drop(stretched + 2, 0, moved.at(0), $y_1$)
  drop(stretched + 3.2, 0, moved.at(1), $y_2$, at: -3.9)
})
