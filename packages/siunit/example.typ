#import "lib.typ": *

#set page(width: 11cm, height: auto, margin: 5mm)

#table(
  columns: 2,
  [`num("12345.67890")`], num("12345.67890"),
  [`num("-1.5e3")`], num("-1.5e3"),
  [`num("1.234 \pm 0.005")`], num(`1.234 \pm 0.005`),
  [`qty("1.2(1)e3", "m", uncertainty-mode: "separate")`],
  qty("1.2(1)e3", "m", uncertainty-mode: "separate"),
  [`qty("9.8", "m/s^2")`], qty("9.8", "m/s^2"),
  [``` qty(9.8, `\meter\per\second\squared`) ```], qty(9.8, `\meter\per\second\squared`),
  [`unit("J/(mol K)", per-mode: "fraction")`], unit("J/(mol K)", per-mode: "fraction"),
  [`unit("kg.µm/s^2")`], unit("kg.µm/s^2"),
  [`qty(90, "°")`, `qty(25, "°C")`], [#qty(90, "°") #qty(25, "°C") #qty(25, "%")],
  [`qtyrange(1, 5, "m")`], qtyrange(1, 5, "m"),
  [`qtylist("1;2;3", "m", list-units: "bracket")`], qtylist("1;2;3", "m", list-units: "bracket"),
  [`qtyproduct("2 x 3", "m")`], qtyproduct("2 x 3", "m"),
  [`num("<=10")`, `num("e5")`], [#num("<=10") #num("e5") #num("0.0012345", round-mode: "figures")],
  [in math], $E = #qty("1.5", "kg") c^2, x_(#qty(1, "m"))$,
  [`lang: "es", region: "PE"`], [#set text(lang: "es", region: "PE"); #qtyrange("1.5", "5", "m")],
  [`lang: "es", region: "VE"`], [#set text(lang: "es", region: "VE"); #qtylist("1.5;2;3", "m")],
)

#show: sisetup.with(per-mode: "symbol", units: (jansky: "Jy"))
#unit(`\milli\jansky\per\second`) #unit("mJy s^-1")
