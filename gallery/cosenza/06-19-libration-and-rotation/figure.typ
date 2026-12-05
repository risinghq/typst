// 6.19 Libration, rotation, and both in the phase space of a simple pendulum
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": extent

#set page(width: auto, height: auto, margin: 4mm)

#cetz.canvas({
  import cetz.draw: *

  // (a) A closed orbit.
  group({
    set-origin((0, 5.2))
    plane-axes((0, 4.4), (0, 3.4), labels: ($q_i$, $p_i$))
    line(..trace(t => (2.1 + 1.4 * calc.cos(t), 1.65 + (1.1 - 0.12 * calc.cos(t)) * calc.sin(t)), 0deg, 360deg), close: true)
    content((3.9, 3.2), [*(a)*])
  })

  // (b) A momentum that repeats each time q advances by one period.
  group({
    set-origin((5.6, 5.2))
    plane-axes((0, 4.8), (0, 3.4), labels: ($q_i$, $p_i$))
    let period = 1.9
    let momentum(q) = {
      let u = (q - 0.4) / period * 360deg
      1.65 + 0.8 * calc.cos(u) + 0.45 * calc.cos(2 * u - 20deg)
    }
    line(..trace(q => (q, momentum(q)), 0.4, 4.5, samples: 160))
    for q in (0.4, 0.4 + period) {
      line((q, 0), (q, 3.2), stroke: dashed)
    }
    extent((0.4, 0.28), (0.4 + period, 0.28))
    content((0.4 + period / 2, 0.28), $q_i^0$, frame: "rect", fill: white, stroke: none, padding: 0.06)
    content((4.35, 3.2), [*(b)*])
  })

  // (c) Level curves of H = p²/2 - cos q.
  group({
    set-origin((2.7, 1.5))
    let (along, up) = (0.42, 0.6)
    let (left, right) = (-2 * calc.pi, 5.2 * calc.pi)
    let page(q, p) = (along * q, up * p)

    // Librations about the stable points, clipped to the drawn range of q.
    for energy in (-0.9, -0.6, -0.1, 0.55) {
      let k = calc.sqrt((energy + 1) / 2)
      for (center, from, to) in ((-2, 0deg, 180deg), (0, 0deg, 360deg), (2, 0deg, 360deg), (4, 0deg, 360deg)) {
        line(
          ..trace(
            t => page(center * calc.pi + 2 * calc.asin(k * calc.sin(t)).rad(), 2 * k * calc.cos(t)),
            from,
            to,
          ),
        )
      }
    }
    // The separatrix at E = 1 and two rotations above it, in both directions.
    for sign in (1, -1) {
      line(..trace(q => page(q, sign * 2 * calc.cos(q / 2)), left, right, samples: 240))
      for energy in (1.6, 2.7) {
        line(..trace(q => page(q, sign * calc.sqrt(2 * (energy + calc.cos(q)))), left, right, samples: 240))
      }
    }
    plane-axes((along * left - 0.2, along * right + 0.4), (-1.9, 2.1), labels: ($q$, $p$))
    content((along * right + 0.3, 1.8), [*(c)*])
  })
})
