// siunitx quantities
#import "../../../packages/siunit/lib.typ": *

#set page(width: auto, height: auto, margin: 4mm)

#stack(
  spacing: 0.8em,
  num("12345.67890"),
  num("1.234(5)e-3"),
  qty("1.2(1)e3", `\metre`, uncertainty-mode: "separate"),
  qty("9.81", `\metre\per\second\squared`),
  qty("6.674e-11", `\newton\metre\squared\per\kilogram\squared`),
  qty("299792458", `\metre\per\second`, per-mode: "symbol"),
  unit(`\joule\per\mole\per\kelvin`, per-mode: "fraction"),
  [#qty(90, `\degree`), #qty(25, `\degreeCelsius`), #qty(5, `\percent`)],
  qtyrange(1, 5, `\metre`),
  qtylist("1;2;3", `\kilo\gram`),
  qtyproduct("2 x 3", `\metre`, product-units: "bracket"),
)
