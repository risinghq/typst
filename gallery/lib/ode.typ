// Numerical integration for the figures that plot a trajectory.

#let _step(state, slope, h) = state.zip(slope).map(((value, rate)) => value + h * rate)

/// The states of `y' = rate(y)` from `initial`, by classical Runge-Kutta with
/// time step `dt`. `y` is an array of numbers. The result holds `steps + 1`
/// states, `dt` apart.
#let rk4(rate, initial, dt, steps) = {
  let states = (initial,)
  let state = initial
  for _ in range(steps) {
    let a = rate(state)
    let b = rate(_step(state, a, dt / 2))
    let c = rate(_step(state, b, dt / 2))
    let d = rate(_step(state, c, dt))
    let mean = range(state.len()).map(i => (a.at(i) + 2 * b.at(i) + 2 * c.at(i) + d.at(i)) / 6)
    state = _step(state, mean, dt)
    states.push(state)
  }
  states
}
