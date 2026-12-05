// The normal modes of the linear triatomic molecule.
#import "@preview/cetz:0.5.3"
#import "../../packages/mechanics/lib.typ": particle, vector

/// The three atoms with their masses above and amplitudes below. `above` and
/// `below` give the direction of an arrow beside each atom: -1, 1, or 0 for
/// none. Draw it inside `cetz.canvas`; the atoms sit at x 0, 2.6 and 5.2.
#let molecule(above: (0, 0, 0), below: (0, 0, 0)) = {
  import cetz.draw: content, line
  let xs = (0, 2.6, 5.2)
  let arrow(x, y, direction) = {
    if direction != 0 {
      vector((x - 0.4 * direction, y), (x + 0.4 * direction, y))
    }
  }
  line((0, 0), (5.2, 0), stroke: 0.5pt + luma(110))
  for (i, x) in xs.enumerate() {
    particle((x, 0), radius: 0.17)
    content((x, 0.3), ($m$, $M$, $m$).at(i), anchor: "south")
    content((x, -1.05), $bold(a_#(i + 1))$)
    arrow(x, 0.95, above.at(i))
    arrow(x, -0.55, below.at(i))
  }
}
