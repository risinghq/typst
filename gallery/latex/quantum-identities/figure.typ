// Quantum identities
#import "@preview/physica:0.9.8": *

#set page(width: 11cm, height: auto, margin: 4mm)

$ [hat(x), hat(p)] = i planck wide braket(phi.alt, psi) = integral phi.alt^*(x) psi(x) dd(x) $
$ i planck pdv(psi, t) = - planck^2 / (2 m) laplacian psi + V psi $
$ rho = ketbra(psi) wide expval(A) = op("Tr")(rho A) wide evaluated(dv(f, x))_(x = 0) $
