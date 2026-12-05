// 5.34 Frames of the gyrocompass: on the Earth and seen along x2
#import "@preview/cetz:0.5.3"
#import "../../../packages/mechanics/lib.typ": *
#import "../../lib/body.typ": beside

#set page(width: auto, height: auto, margin: 4mm)

#let latitude = 40deg
#let theta-angle = 45deg
#let force = rgb("#c01818")

#cetz.canvas({
  import cetz.draw: *
  let arrow(from, to, paint: black) = line(from, to, stroke: paint + 0.8pt, mark: (end: "stealth", fill: paint))
  let loop(center, rx, ry) = arc(center, start: 130deg, stop: 400deg, radius: (rx, ry), anchor: "origin", stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.6))

  // The Earth, its axis and the local frame at the instrument.
  group({
    let radius = 2.6
    let out = (calc.cos(latitude), calc.sin(latitude))
    let north = (-calc.sin(latitude), calc.cos(latitude))
    let site = out.map(c => radius * c)
    let from-site(a, b) = (site.at(0) + a * out.at(0) + b * north.at(0), site.at(1) + a * out.at(1) + b * north.at(1))
    circle((0, 0), radius: radius)
    line((-radius, 0), (radius, 0))
    content((-1.4, 0), [Equator], anchor: "north", padding: 0.12)
    arrow((0, 0), (0, 5.1))
    loop((0, 4.7), 0.35, 0.13)
    content((-0.45, 4.7), $nu$, anchor: "east", padding: 0.08)
    line((0, 0), site, stroke: dashed)
    turn((0, 0), 0.8, 0deg, latitude, label: $alpha$, gap: 0.28)

    // The tangent plane, seen obliquely.
    line((-0.15 + site.at(0), site.at(1) + 0.55), (rel: (1.15, 0)), (rel: (0.55, -1.15)), (rel: (-1.15, 0)), close: true, stroke: 1.2pt)
    line(from-site(0, -1.2), from-site(0, 0))
    // North meets the axis of the Earth above the pole.
    let meet = (0, radius / calc.sin(latitude))
    line(meet, from-site(0, 1.2), stroke: dashed)
    arrow(site, from-site(0, 2), paint: black)
    content(from-site(0, 2), $z$, anchor: "south-west", padding: 0.12)
    content(from-site(0, 1.25), $nu_z$, anchor: "south-west", padding: 0.14)
    arc(meet, start: 270deg, stop: 270deg + latitude, radius: 0.55, anchor: "origin", stroke: 0.6pt)
    content((rel: (0.3, -0.85), to: meet), $alpha$)
    arrow(site, (rel: (-1.7, 0), to: site))
    content((rel: (-1.5, 0), to: site), $x$, anchor: "south", padding: 0.1)
    line(site, from-site(2.7, 0), mark: (end: "stealth", fill: black))
    content(from-site(2.7, 0), $x_2$, anchor: "south", padding: 0.12)
    content(from-site(2.35, 0), $y$, anchor: "north-west", padding: 0.14)
    loop(from-site(1.55, 0), 0.22, 0.32)
    content(from-site(1.55, -0.75), $dot(theta)$)
    content(from-site(-1, 0), $nu_y$, anchor: "north-west", padding: 0.18)
  })

  // The disc seen edge on, from the x2 axis.
  group({
    set-origin((9.2, 1.6))
    let lean = 90deg + theta-angle
    let x3 = (calc.cos(lean), calc.sin(lean))
    let x1 = (-x3.at(1), x3.at(0)).map(c => -c)
    let along(direction, k) = direction.map(c => k * c)
    let height = 2.3

    line((0, -3.2), (0, 0))
    arrow((0, 0), (0, 3.4))
    content((0, 3.4), [N], anchor: "south-west", padding: 0.08)
    content((0, -3.2), [S], anchor: "north-west", padding: 0.08)
    arrow((3.5, 0), (-3.2, 0))
    content((-3.2, 0), $x$, anchor: "south-west", padding: 0.14)
    content((-3.35, 0), [W], anchor: "east", padding: 0.1)
    content((3.55, 0), [E], anchor: "west", padding: 0.1)
    content((0, 2.75), $z$, anchor: "east", padding: 0.15)
    line(along(x3, -3.2), (0, 0))
    arrow((0, 0), along(x3, 3.6))
    content(along(x3, 3.2), $x_3$, anchor: "north-east", padding: 0.1)
    line(along(x1, -3.4), (0, 0))
    arrow(along(x1, -2), along(x1, -3.4))
    content(along(x1, -3.4), $x_1$, anchor: "north-west", padding: 0.1)
    line((0, 0), along(x1, 3.2))

    // The disc lies along x1.
    let place = beside(x1)
    line(place(-1.15, -0.13), place(1.15, -0.13), place(1.15, 0.13), place(-1.15, 0.13), close: true, fill: luma(210), stroke: 1.2pt)

    let tip = (0, height)
    let on-x3 = along(x3, height * calc.cos(theta-angle))
    let on-x1 = along(x1, height * calc.sin(theta-angle))
    arrow((0, 0), tip, paint: force)
    arrow((0, 0), on-x3, paint: force)
    arrow((0, 0), on-x1, paint: force)
    line(on-x3, tip, on-x1, stroke: dashed)
    content(tip, $nu_z$, anchor: "south-west", padding: 0.12)
    content(along(x3, 1.2), $Omega_3$, anchor: "north-east", padding: 0.12)
    content(along(x1, 1.65), $Omega_1$, anchor: "north-west", padding: 0.22)
    turn((0, 0), 0.9, 90deg, lean, label: $theta$, at: 40%, gap: 0.35)
    let spin = along(x3, 2.75)
    arc(spin, start: 160deg, stop: 400deg, radius: 0.27, anchor: "origin", stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.6))
    content((rel: (0.25, 0.35), to: spin), $omega$, anchor: "south-west", padding: 0.05)
  })
})
