#import "@preview/cetz:0.3.3": canvas, draw

#let blue = rgb("1976d2")
#let orange = rgb("b45309")
#let green = rgb("2e7d32")
#let guide = (paint: luma(60%), thickness: 0.6pt, dash: "dashed")

#let arrow(start, end, label, anchor: "south", color: blue) = {
  draw.line(start, end, stroke: 1pt + color, mark: (end: ">"))
  draw.content(end, label, anchor: anchor)
}

// Hệ trục: gốc O, mũi tên trục hoành dài x-len, trục tung từ y-min đến y-len.
#let axes(x-len, y-len, x-label, y-label, y-min: 0) = {
  arrow((0, 0), (x-len, 0), x-label, anchor: "west", color: black)
  arrow((0, y-min), (0, y-len), y-label, color: black)
  draw.content((-0.15, -0.15), [O], anchor: "north-east")
}

// Vạch chia trục hoành, kèm đường gióng tới độ cao top (nếu khác 0).
#let tick-x(xx, label, top: 0, above: false) = {
  if top != 0 { draw.line((xx, 0), (xx, top), stroke: guide) }
  draw.line((xx, 0.06), (xx, -0.06), stroke: 0.6pt)
  draw.content((xx, if above { 0.12 } else { -0.15 }), label,
    anchor: if above { "south" } else { "north" })
}

// Vạch chia trục tung, kèm đường gióng tới hoành độ right (nếu khác 0).
#let tick-y(yy, label, right: 0) = {
  if right != 0 { draw.line((0, yy), (right, yy), stroke: guide) }
  draw.line((-0.06, yy), (0.06, yy), stroke: 0.6pt)
  draw.content((-0.15, yy), label, anchor: "east")
}

#let bai-18-hinh(id) = {
  set text(font: "Times New Roman", size: 10pt)
  canvas({
    import draw: *
    if id == "p-t-mcq1" {
      // Định tính: P = m a^2 t + b a^2 t^2 (đường cong) và riêng phần m a^2 t (nét đứt).
      axes(4.6, 3.1, [$t$], [$P$])
      let curve = range(41).map(i => (i / 10, 0.25 * i / 10 + 0.1 * calc.pow(i / 10, 2)))
      line(..curve, stroke: 1.3pt + blue)
      line((0, 0), (4, 1), stroke: (paint: orange, thickness: 1pt, dash: "dashed"))
      content((3.2, 2.45), text(fill: blue)[$P = m a^2 t + b a^2 t^2$], anchor: "east")
      content((4.05, 1), text(fill: orange)[$m a^2 t$], anchor: "west")
    } else if id == "f-v" {
      // F = 60000/v; tỉ lệ: x = 0,13 v (m/s), y = F/2000 (N).
      let to-x = speed => 0.13 * speed
      let to-y = force => force / 2000
      rect((0, 0), (to-x(10), to-y(6000)), fill: blue.lighten(88%), stroke: none)
      rect((0, 0), (to-x(30), to-y(2000)), fill: orange.lighten(85%), stroke: none)
      axes(5.6, 4, [$v$ (m/s)], [$F$ (N)])
      let curve = range(0, 33).map(i => {
        let speed = 8.5 + i
        (to-x(speed), to-y(60000 / speed))
      })
      line(..curve, stroke: 1.3pt + blue)
      tick-x(to-x(10), [10], top: to-y(6000))
      tick-x(to-x(30), [30], top: to-y(2000))
      tick-y(to-y(6000), [6000], right: to-x(10))
      tick-y(to-y(2000), [2000], right: to-x(30))
      for (speed, force, name) in ((10, 6000, "A"), (30, 2000, "B")) {
        circle((to-x(speed), to-y(force)), radius: 0.05, fill: black, stroke: none)
        content((to-x(speed) + 0.12, to-y(force) + 0.12), [#name], anchor: "south-west")
      }
    } else if id == "p-t-nang-ta" {
      // x = 3 t (s), y = P/1000 (W).
      let to-x = time => 3 * time
      let to-y = power => power / 1000
      axes(5.3, 3.2, [$t$ (s)], [$P$ (W)])
      line((0, 0), (to-x(0.8), to-y(2625)), stroke: 1.3pt + blue)
      line((to-x(0.8), to-y(1375)), (to-x(1.6), 0), stroke: 1.3pt + blue)
      line((to-x(0.8), to-y(2625)), (to-x(0.8), to-y(1375)), stroke: (paint: blue, thickness: 0.8pt, dash: "dotted"))
      circle((to-x(0.8), to-y(2625)), radius: 0.05, fill: blue, stroke: none)
      circle((to-x(0.8), to-y(1375)), radius: 0.05, fill: white, stroke: 0.8pt + blue)
      line((0, to-y(1000)), (to-x(1.6), to-y(1000)), stroke: (paint: orange, thickness: 1pt, dash: "dashed"))
      content((to-x(1.6) + 0.1, to-y(1000)), text(fill: orange)[$P_("tb")$], anchor: "west")
      tick-x(to-x(0.8), [0,8], top: 0)
      line((to-x(0.8), 0), (to-x(0.8), to-y(1375)), stroke: guide)
      tick-x(to-x(1.6), [1,6])
      tick-y(to-y(2625), [2625], right: to-x(0.8))
      tick-y(to-y(1375), [1375])
      tick-y(to-y(1000), [1000])
    } else if id == "sac-pin" {
      // x = t/10 (phút), y = P/100 (kW).
      axes(5.2, 3.1, [$t$ (phút)], [$P$ (kW)])
      line((0, 2.5), (2, 2.5), (4.5, 0.2), stroke: 1.3pt + blue)
      tick-x(2, [20], top: 2.5)
      tick-x(4.5, [45], top: 0.2)
      tick-y(2.5, [250])
      tick-y(0.2, [20], right: 4.5)
    } else if id == "f-s" {
      // x = s/12 (m), y = F/2000 (N).
      axes(5.6, 3.1, [$s$ (m)], [$F$ (N)])
      line((0, 2.5), (20 / 12, 2.5), (5, 0.5), stroke: 1.3pt + blue)
      tick-x(20 / 12, [20], top: 2.5)
      tick-x(5, [60], top: 0.5)
      tick-y(2.5, [5000])
      tick-y(0.5, [1000], right: 5)
    } else if id == "p-t-may-keo" {
      // x = t/12 (s), y = P/16 (kW).
      axes(5.6, 3.1, [$t$ (s)], [$P$ (kW)])
      let pts = ((0, 0), (10 / 12, 2.5), (40 / 12, 2.5), (5, 10 / 16))
      line(..pts, stroke: 1.3pt + blue)
      tick-x(10 / 12, [10], top: 2.5)
      tick-x(40 / 12, [40], top: 2.5)
      tick-x(5, [60], top: 10 / 16)
      tick-y(2.5, [40])
      tick-y(10 / 16, [10], right: 5)
      for (point, name) in ((pts.at(1), "A"), (pts.at(2), "B"), (pts.at(3), "C")) {
        circle(point, radius: 0.05, fill: black, stroke: none)
        content((point.at(0) + 0.06, point.at(1) + 0.1), [#name], anchor: "south-west")
      }
    } else if id == "thang-may" {
      line((-1.9, 4.25), (1.9, 4.25), stroke: 1pt)
      for i in range(10) {
        line((-1.8 + i * 0.4, 4.25), (-1.6 + i * 0.4, 4.45), stroke: 0.5pt)
      }
      line((0, 4.25), (0, 3.2), stroke: 1pt)
      // Lấy mẫu đường bao để tránh nét thừa của circle lớn trong CeTZ 0.3.3.
      let rim = range(73).map(i => (0.8 * calc.cos(i * 5deg), 3.2 + 0.8 * calc.sin(i * 5deg)))
      line(..rim, stroke: 1.2pt)
      circle((0, 3.2), radius: 0.06, fill: black, stroke: none)
      content((1.0, 3.55), [Puli dẫn động (động cơ)], anchor: "west")
      line((-0.8, 3.2), (-0.8, 1.5), stroke: 1pt)
      line((0.8, 3.2), (0.8, 2.1), stroke: 1pt)
      rect((-1.5, 0), (-0.1, 1.5), fill: luma(94%), stroke: 0.9pt)
      content((-0.8, 0.95), [Cabin])
      content((-0.8, 0.5), [$+$ tải])
      rect((0.55, 0.9), (1.05, 2.1), fill: luma(80%), stroke: 0.9pt)
      content((0.8, 0.75), [Đối trọng], anchor: "north")
      arrow((-1.85, 0.3), (-1.85, 1.3), [$bold(v)$], anchor: "south")
      arrow((1.4, 2.0), (1.4, 1.1), [$bold(v)$], anchor: "west")
    } else if id == "f-v-xe" {
      // x = v/8 (m/s), y = F/6 (kN).
      let to-x = speed => speed / 8
      let to-y = force => force / 6
      axes(5.6, 4.3, [$v$ (m/s)], [$F_k$ (kN)])
      line((0, to-y(14.4)), (to-x(25), to-y(14.4)), stroke: 1.3pt + blue)
      let curve = range(0, 31).map(i => {
        let speed = 25 + i / 2
        (to-x(speed), to-y(360 / speed))
      })
      line(..curve, stroke: 1.3pt + blue)
      let paradox = range(0, 21).map(i => {
        let speed = 15 + i / 2
        (to-x(speed), to-y(360 / speed))
      })
      line(..paradox, stroke: (paint: orange, thickness: 1pt, dash: "dashed"))
      content((2.4, 3.75), text(fill: orange)[$F = P_(max) slash v -> infinity$ khi $v -> 0$], anchor: "west")
      content((to-x(9), to-y(14.4) + 0.08), text(fill: blue)[$mu_n m g$], anchor: "south")
      content((to-x(33), to-y(360 / 33) + 0.1), text(fill: blue)[$F = P_(max) slash v$], anchor: "south-west")
      tick-x(to-x(25), [25], top: to-y(14.4))
      tick-x(to-x(40), [40], top: to-y(9))
      tick-y(to-y(14.4), [14,4])
      tick-y(to-y(9), [9], right: to-x(40))
    } else if id == "truc-thang" {
      line((-2.1, 2), (2.1, 2), stroke: 2pt)
      line((0, 2), (0, 1.6), stroke: 1.2pt)
      rect((-0.6, 0.9), (0.6, 1.6), radius: 0.25, fill: luma(92%), stroke: 0.9pt)
      line((-2.1, 2.35), (-0.05, 2.35), stroke: 0.7pt, mark: (start: ">", end: ">"))
      content((-1.05, 2.4), [$R$], anchor: "south")
      for xx in (-1.85, -1.25, 1.25, 1.85) {
        line((xx, 1.85), (xx, 0.6), stroke: 1pt + green, mark: (end: ">"))
      }
      content((-1.55, 0.5), text(fill: green)[$u$], anchor: "north")
      content((1.55, 0.5), text(fill: green)[$u$], anchor: "north")
      arrow((0, 2.05), (0, 3.0), [$bold(F)_("nâng")$])
      arrow((0, 0.9), (0, 0.15), [$M bold(g)$], anchor: "north", color: orange)
      content((0, -0.55), [Mô hình đĩa cánh quạt, không theo tỉ lệ])
    } else if id == "tich-nang" {
      line((0, 3.3), (0.3, 2.5), (1.7, 2.5), (2, 3.3), stroke: 1pt)
      line((0.11, 3.0), (0.3, 2.5), (1.7, 2.5), (1.89, 3.0), close: true,
        fill: blue.lighten(80%), stroke: none)
      content((1, 3.45), [Hồ trên], anchor: "south")
      line((4.2, 0.8), (4.5, 0), (5.9, 0), (6.2, 0.8), stroke: 1pt)
      line((4.31, 0.5), (4.5, 0), (5.9, 0), (6.09, 0.5), close: true,
        fill: blue.lighten(80%), stroke: none)
      content((5.2, 0.9), [Hồ dưới], anchor: "south")
      line((1.75, 2.62), (3.4, 0.62), stroke: 2.2pt + luma(45%))
      rect((3.3, 0.1), (4.0, 0.62), fill: luma(90%), stroke: 0.9pt)
      line((4.0, 0.3), (4.45, 0.3), stroke: 2.2pt + luma(45%))
      content((3.65, -0.05), [Tuabin – máy bơm], anchor: "north")
      line((2.5, 2.2), (2.9, 1.72), stroke: 0.9pt + blue, mark: (end: ">"))
      content((2.75, 2.05), text(fill: blue)[phát điện], anchor: "west")
      line((2.25, 1.4), (1.85, 1.88), stroke: 0.9pt + orange, mark: (end: ">"))
      content((2.1, 1.3), text(fill: orange)[bơm], anchor: "north-east")
      line((1.89, 3.0), (6.9, 3.0), stroke: guide)
      line((6.09, 0.5), (6.9, 0.5), stroke: guide)
      line((6.75, 0.5), (6.75, 3.0), stroke: 0.7pt, mark: (start: ">", end: ">"))
      content((6.85, 1.75), [$h$], anchor: "west")
    } else if id == "p-t-tau" {
      // Công suất cơ của động cơ; x = t/16 (s), y = 0,7 P (MW).
      let to-x = time => time / 16
      let to-y = power => 0.7 * power
      line((to-x(60), 0), (to-x(60), to-y(-2.2512)), (to-x(80), 0), close: true,
        fill: green.lighten(80%), stroke: none)
      axes(5.6, 2.8, [$t$ (s)], [$P$ (MW)], y-min: -1.9)
      line((0, 0), (to-x(20), to-y(3.3488)), stroke: 1.3pt + blue)
      line((to-x(20), to-y(0.5488)), (to-x(60), to-y(0.5488)), stroke: 1.3pt + blue)
      line((to-x(60), to-y(-2.2512)), (to-x(80), 0), stroke: 1.3pt + blue)
      line((to-x(20), to-y(3.3488)), (to-x(20), to-y(0.5488)), stroke: (paint: blue, thickness: 0.8pt, dash: "dotted"))
      line((to-x(60), to-y(0.5488)), (to-x(60), to-y(-2.2512)), stroke: (paint: blue, thickness: 0.8pt, dash: "dotted"))
      tick-x(to-x(20), [20])
      tick-x(to-x(60), [], above: true)
      content((to-x(60) + 0.05, 0.12), [60], anchor: "south-west")
      tick-x(to-x(80), [80], above: true)
      tick-y(to-y(3.3488), [3,35], right: to-x(20))
      tick-y(to-y(0.5488), [0,55])
      tick-y(to-y(-2.2512), [$-$2,25], right: to-x(60))
      content((to-x(70) + 0.15, to-y(-1.6)), text(fill: green)[hãm tái sinh], anchor: "west")
    } else if id == "thang-cuon" {
      let slope-angle = 30deg
      let top-x = 4.5 * calc.cos(slope-angle)
      let top-y = 4.5 * calc.sin(slope-angle)
      line((-1.0, 0), (0, 0), stroke: 1pt)
      line((top-x, top-y), (top-x + 1.1, top-y), stroke: 1pt)
      line((0, 0), (top-x, top-y), stroke: 1.4pt)
      line((0, 0), (1.6, 0), stroke: guide)
      content((1.05, 0.25), [$alpha$])
      content((-0.5, -0.15), [Tầng 1], anchor: "north")
      content((top-x + 0.55, top-y - 0.15), [Tầng 2], anchor: "north")
      content((top-x / 2 - 0.35, top-y / 2 + 0.3), [$L$], anchor: "south-east")
      let base-x = 1.3 * calc.cos(slope-angle) + 0.35 * calc.sin(slope-angle)
      let base-y = 1.3 * calc.sin(slope-angle) - 0.35 * calc.cos(slope-angle)
      arrow((base-x, base-y),
        (base-x + 1.2 * calc.cos(slope-angle), base-y + 1.2 * calc.sin(slope-angle)),
        [$bold(v)$], anchor: "north-west")
    } else {
      panic("Chưa có hình Bài 18: " + id)
    }
  })
}
