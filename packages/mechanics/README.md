# mechanics

[CeTZ](https://github.com/cetz-package/cetz) shapes for classical mechanics
figures: ground, carts, pendulums, springs, pulleys, rockets, vectors and a
camera for 3D sketches. Requires Typst 0.15 or later.

## Install

The package installs into Typst's `@local` namespace. On Linux:

```sh
dir="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages/local/mechanics/0.2.0"
mkdir -p "$dir"
curl -sSfL https://github.com/risinghq/typst/releases/download/mechanics-0.2.0/package.tar.gz |
  tar -xz -C "$dir" --strip-components=1
```

On macOS use `dir="$HOME/Library/Application Support/typst/packages/local/mechanics/0.2.0"`.

## Example

```typst
#import "@preview/cetz:0.5.3"
#import "@local/mechanics:0.2.0": block-arrow, cart, ground, pendulum

#cetz.canvas({
  ground((-1, -1), 6)
  cart((0, 0), (4, 2.4), wheels: (0.9, 3.1))
  block-arrow((3.7, 1.2), (5.2, 1.2))
  pendulum((2.4, 2.4), 1.5, -30deg, label: $theta$)
})
```

Import names one by one. `#import "@preview/cetz:0.5.3"` plus
`import cetz.draw: *` inside the canvas gives the plain CeTZ calls next to
these.

## Shapes

| Function | Draws | Anchors |
| --- | --- | --- |
| `vector(from, to)` | An arrow with an optional `label` at the fraction `at`. | |
| `block-arrow(from, to)` | A wide filled arrow. | |
| `ground(from, length)` | A floor with a shaded underside. | |
| `cart(origin, size)` | A box on wheels at the offsets in `wheels`. | |
| `pendulum(pivot, length, swing)` | A bob on a string, its rest position and the angle between them. | `pivot`, `bob`, `rest` |
| `rocket(base)` | An upright rocket with a nozzle. | `nose`, `nozzle`, `side` |
| `pellet(center)` | A hexagonal lump of mass. | |
| `dimension(from, to, label)` | A measured length with the label on its middle. | |
| `spring(from, to)` | A coil spring between two points. | |
| `mass-block(center, size)` | A block of mass with an optional `label`. | |
| `pulley(center, radius)` | A wheel and its axle. | |
| `particle(center)` | A dot with an optional `label`. | |
| `axes(view, lengths)` | The three labelled axes of a 3D view. | |
| `plane-axes(x, y)` | The two axes of a plane figure, each from `(tail, head)`. | |
| `guides(point)` | Dotted lines from a point to both axes, with labels `x` and `y`. | |
| `callout(from, to, label)` | A label with a short arrow to what it names. | |
| `spin(center, radius)` | A curved arrow around a vertical axis. | |
| `turn(center, radius, from, to)` | An arrowed arc between two angles, with an optional `label`. | |

`dashed` and `dotted` are the strokes of construction lines, as in
`line(a, b, stroke: dashed)`.
[Figure 1.40](../../gallery/cosenza/01-40-rotating-support/figure.typ) uses
`dashed` and `turn`.

`trace(point, from, to)` samples a function into points, for
`line(..trace(...))`.
[Figure 1.25](../../gallery/cosenza/01-25-cycloid/figure.typ) draws a cycloid
with it. `hanging(pivot, length, swing)` returns the point at that swing from the
downward vertical.
[Figure 1.37](../../gallery/cosenza/01-37-double-pendulum/figure.typ) chains two
of them.

A view is a function from a point `(x, y, z)` to the page. `oblique()` is the
textbook's slanted view, and `projection(azimuth, elevation)` is an
orthographic camera. `orbit(view, center, u, v)` returns the page points of an
ellipse in space, for `line(..orbit(...))`.
[Figure 1.2](../../gallery/cosenza/01-02-position-vector/figure.typ) and
[figure 1.16](../../gallery/cosenza/01-16-rotating-hoop/figure.typ) show them.

Anchors belong to the group that `name` sets, such as `"pendulum.bob"`.
[`lib.typ`](lib.typ) documents each argument. The
[gallery](https://github.com/risinghq/typst/tree/master/gallery) shows whole
figures.
