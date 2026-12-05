#import "@local/pgfbox:0.1.2": pgfbox

#set page(width: auto, height: auto, margin: 12pt)

#figure(
  pgfbox("hydrogen.pgf", width: 8cm, height: 6cm, fit: "contain", resolve: p => path(p)),
  caption: [Hydrogen atom wavefunction probability densities $|psi_(n ell m)(r, theta, phi)|^2$.],
)
