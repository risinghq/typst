# Euler angles

A rigid body's axes against fixed axes, after figure 5.7 of M. Cosenza,
*Mecánica Clásica*. Both sources are drawn from the rotation formulas, in TikZ
and CeTZ. [LaTeX](latex.tex), [Typst](figure.typ).

| LaTeX | Typst |
| --- | --- |
| ![Euler angles in TikZ](latex.png) | ![Euler angles in CeTZ](figure.png) |

- Typst projects points with a function, `view`. TikZ sets the `x`, `y` and `z`
  unit vectors.
- Vector arithmetic is plain array code in Typst. TikZ needs `\pgfmathsetmacro`
  for each component.
- Hidden surfaces come from paint order: the tilted disc's lower half, the
  horizontal disc, then the upper half. The three angles are the constants at the
  top of each source.
