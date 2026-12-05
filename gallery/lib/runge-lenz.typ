// The vectors of the Laplace-Runge-Lenz figures and their colors.
#import "@preview/cetz:0.5.3"

#let lenz = rgb("#c4180c")
#let radial = rgb("#4a7a12")
#let momentum = rgb("#1426c9")

/// A colored arrow from `from` to `to`, with the label as in `vector`.
#let arrow-in(paint, from, to, label: none, at: 100%, anchor: "west") = {
  import cetz.draw: content, line
  line(from, to, stroke: 0.8pt + paint, mark: (end: "stealth", fill: paint, scale: 0.7))
  if label != none {
    content((from, at, to), text(paint, label), anchor: anchor, padding: 0.1)
  }
}
