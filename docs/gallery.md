# Gallery

Each directory in [`gallery/`](../gallery) holds a Typst source and its image.
A figure with a LaTeX original also holds that source and its image.

```sh
mise run figures   # lint every Typst figure
mise run render    # rebuild the images
```

## Inclined plane

TikZ, redone with [CeTZ](https://github.com/cetz-package/cetz).
[LaTeX](../gallery/inclined-plane/latex.tex),
[Typst](../gallery/inclined-plane/figure.typ).

| LaTeX | Typst |
| --- | --- |
| ![inclined plane in TikZ](../gallery/inclined-plane/latex.png) | ![inclined plane in CeTZ](../gallery/inclined-plane/figure.png) |

- The TikZ `angles` and `quotes` libraries become `cetz.angle.angle`.
- `node[above]` becomes `content(..., anchor: "south")`: the anchor names the
  side of the label that touches the point.

## RLC circuit

circuitikz, redone with [zap](https://codeberg.org/grangelouis/zap).
[LaTeX](../gallery/rlc-circuit/latex.tex),
[Typst](../gallery/rlc-circuit/figure.typ).

| LaTeX | Typst |
| --- | --- |
| ![RLC circuit in circuitikz](../gallery/rlc-circuit/latex.png) | ![RLC circuit in zap](../gallery/rlc-circuit/figure.png) |

- circuitikz's `american` option becomes `variant: "ieee"`.
- A component is a call with two end points instead of a `to[...]` segment.

## Euler angles

A rigid body's axes against fixed axes, after figure 5.7 of M. Cosenza,
*Mecánica Clásica*. Both sources are drawn from the rotation formulas, in TikZ
and CeTZ.
[LaTeX](../gallery/euler-angles/latex.tex),
[Typst](../gallery/euler-angles/figure.typ).

| LaTeX | Typst |
| --- | --- |
| ![Euler angles in TikZ](../gallery/euler-angles/latex.png) | ![Euler angles in CeTZ](../gallery/euler-angles/figure.png) |

- Typst projects points with a function, `view`. TikZ sets the `x`, `y` and `z`
  unit vectors.
- Vector arithmetic is plain array code in Typst. TikZ needs `\pgfmathsetmacro`
  for each component.
- Hidden surfaces come from paint order: the tilted disc's lower half, the
  horizontal disc, then the upper half. The three angles are the constants at the
  top of each source.

## Pendulum in an accelerating frame

Redrawn with [`mechanics`](../packages/mechanics) after figure 1.4 of
M. Cosenza, *Mecánica Clásica*.
[Typst](../gallery/accelerating-pendulum/figure.typ).

![a pendulum inside an accelerating cart](../gallery/accelerating-pendulum/figure.png)

## Rocket

Redrawn with [`mechanics`](../packages/mechanics) after figure 1.7 of the same
book. [Typst](../gallery/rocket/figure.typ).

![a rocket at two instants, expelling propellant](../gallery/rocket/figure.png)

## Quantum identities

The LaTeX `physics` package, redone with
[physica](https://github.com/Leedehai/typst-physics).
[LaTeX](../gallery/quantum-identities/latex.tex),
[Typst](../gallery/quantum-identities/figure.typ).

| LaTeX | Typst |
| --- | --- |
| ![quantum identities in LaTeX](../gallery/quantum-identities/latex.png) | ![quantum identities in Typst](../gallery/quantum-identities/figure.png) |

| LaTeX | Typst |
| --- | --- |
| `\comm{\hat x}{\hat p}` | `[hat(x), hat(p)]` |
| `\Tr` | `op("Tr")` |
| `\phi` | `phi.alt` |
| `\hbar` | `planck` |
| `\pdv{\psi}{t}` | `pdv(psi, t)` |
| `\dyad{\psi}` | `ketbra(psi)` |
| `\eval{...}_{x=0}` | `evaluated(...)_(x = 0)` |
