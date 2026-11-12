// Trang bìa — phong cách điện từ học, màu theo bộ nhận diện HCMUE (#124874, #CF373D).
// Họa tiết vẽ bằng CeTZ: đường sức lưỡng cực (tích phân số), sóng điện từ, từ trường dây dẫn.
#import "@preview/cetz:0.5.2": canvas, draw

#let xanh = rgb("124874")
#let xanh-dam = rgb("0a2840")
#let do = rgb("CF373D")
#let do-sang = rgb("ee5a60")
#let xanh-nhat = rgb("a9cdee")
#let trang(a) = rgb(255, 255, 255, a)
#let sans = ("Segoe UI", "Arial")
#let serif = ("Times New Roman",)

// Đường sức của hệ điện tích điểm: đi theo E từ điện tích dương, dừng ở điện tích âm hoặc mép trang.
#let _duong-suc(ds, nguon, goc, buoc: 1.0, n: 900) = {
  let (x0, y0, _) = nguon
  for a in goc {
    let p = (x0 + 3 * calc.cos(a), y0 + 3 * calc.sin(a))
    let pts = (p,)
    for i in range(n) {
      let (ex, ey) = (0.0, 0.0)
      for (cx, cy, q) in ds {
        let (dx, dy) = (p.at(0) - cx, p.at(1) - cy)
        let r2 = dx * dx + dy * dy
        let r3 = r2 * calc.sqrt(r2)
        ex += q * dx / r3
        ey += q * dy / r3
      }
      let e = calc.sqrt(ex * ex + ey * ey)
      p = (p.at(0) + buoc * ex / e, p.at(1) + buoc * ey / e)
      if p.at(0) < 0 or p.at(0) > 210 or p.at(1) < 0 or p.at(1) > 297 { break }
      pts.push(p)
      if ds.any(c => c.at(2) < 0 and calc.pow(p.at(0) - c.at(0), 2) + calc.pow(p.at(1) - c.at(1), 2) < 9) { break }
    }
    draw.line(..pts, stroke: 0.5pt + trang(55))
  }
}

#let _hoa-tiet = canvas(length: 1mm, {
  import draw: *
  rect((0, 0), (210, 297), stroke: none)

  // Lưỡng cực điện giữa phần đầu trang và tiêu đề.
  let duong = (122, 225, 1)
  let am = (178, 225, -1)
  _duong-suc((duong, am), duong, range(18).map(i => i * 20deg + 10deg))
  for (c, ten, mau) in ((duong, $+$, do), (am, $-$, xanh-nhat)) {
    circle((c.at(0), c.at(1)), radius: 9, fill: trang(14), stroke: none)
    circle((c.at(0), c.at(1)), radius: 4.2, fill: mau, stroke: 0.8pt + white)
    content((c.at(0), c.at(1)), text(fill: white, size: 13pt, weight: "bold", ten))
  }

  // Từ trường của dòng điện thẳng vuông góc trang (đi vào trang).
  let w = (184, 150)
  for (r, a) in ((7, 90), (13, 70), (20, 52), (28, 36), (37, 24)) {
    circle(w, radius: r, stroke: (paint: trang(a), thickness: 0.6pt, dash: "dashed"))
    let g = 150deg
    let p = (w.at(0) + r * calc.cos(g), w.at(1) + r * calc.sin(g))
    // Dòng đi vào trang → B quay cùng chiều kim đồng hồ.
    line(p, (p.at(0) + 2.2 * calc.sin(g), p.at(1) - 2.2 * calc.cos(g)), stroke: 0.6pt + trang(a), mark: (
      end: "stealth",
      fill: trang(a),
      scale: 0.5,
    ))
  }
  circle(w, radius: 3, fill: xanh-dam, stroke: 0.8pt + white)
  content(w, text(fill: white, size: 8pt, $times$))

  // Sóng điện từ phẳng, chiếu xiên 3D (theo kiểu TikZ 3d: x = (215°), y = (90°), z = (-8°)).
  // x (vẽ chéo xuống trái) hướng ra phía người xem, y hướng lên, z (sang phải) là phương truyền.
  // Hướng thực trong không gian: x̂ = ra khỏi trang, ŷ = lên, ẑ = phải ⇒ x̂ × ŷ = −ẑ (hệ nghịch).
  // Vì vậy E = E0 sin(kz) ŷ, B = +B0 sin(kz) x̂ cho E × B ∝ ŷ × x̂ = +ẑ, cùng chiều truyền sóng.
  // Kiểm tra quy tắc tay phải tại đỉnh đầu tiên: E hướng lên, B hướng ra phía người xem → E × B sang phải.
  let O = (22, 143.5)
  let ex = (7 * calc.cos(215deg), 7 * calc.sin(215deg))
  let ey = (0, 7)
  let ez = (9.6 * calc.cos(-8deg), 9.6 * calc.sin(-8deg))
  let P(x, y, z) = (
    O.at(0) + x * ex.at(0) + y * ey.at(0) + z * ez.at(0),
    O.at(1) + x * ex.at(1) + y * ey.at(1) + z * ez.at(1),
  )
  let zmax = 12 // ba bước sóng, λ = 4 đơn vị
  let f(z) = calc.sin(calc.pi * z / 2)
  let zs = range(241).map(i => i * zmax / 240)
  let mui-nho(c) = (end: "stealth", fill: c, scale: 0.32)
  let mat-song(diem, mau) = {
    line(..zs.map(diem), P(0, 0, zmax), P(0, 0, 0), close: true, fill: mau.transparentize(78%), stroke: none)
    for i in range(1, 4 * zmax) {
      let z = i / 4
      if calc.abs(f(z)) > 0.2 {
        line(P(0, 0, z), diem(z), stroke: 0.45pt + mau.transparentize(15%), mark: mui-nho(mau))
      }
    }
    line(..zs.map(diem), stroke: 1.2pt + mau)
  }

  // Trục dao động của E (y) và B (x).
  line(P(0, -1.3, 0), P(0, 1.5, 0), stroke: 0.6pt + trang(160), mark: (end: "stealth", fill: trang(160), scale: 0.5))
  content(P(0, 1.38, -0.12), anchor: "east", text(fill: do-sang, size: 9.5pt, $arrow(E)$))
  line(P(-1.3, 0, 0), P(1.9, 0, 0), stroke: 0.6pt + trang(160), mark: (end: "stealth", fill: trang(160), scale: 0.5))
  content(P(2.25, 0, 0), text(fill: xanh-nhat, size: 9.5pt, $arrow(B)$))

  mat-song(z => P(0, f(z), z), do-sang)
  mat-song(z => P(f(z), 0, z), xanh-nhat)

  // Phương truyền.
  line(P(0, 0, 0), P(0, 0, 13.3), stroke: 0.8pt + trang(200), mark: (end: "stealth", fill: trang(200), scale: 0.6))
  content(P(0, 0, 13.55), anchor: "west", text(fill: trang(210), size: 9pt, $arrow(v)$))

  // Bước sóng λ giữa hai đáy liên tiếp của E.
  let (z1, z2, yl) = (3, 7, -1.35)
  for z in (z1, z2) { line(P(0, -1, z), P(0, yl - 0.12, z), stroke: 0.4pt + trang(120)) }
  line(P(0, yl, z1), P(0, yl, z2), stroke: 0.5pt + trang(190), mark: (start: "stealth", end: "stealth", fill: trang(190), scale: 0.35))
  content(P(0, yl - 0.4, (z1 + z2) / 2), text(fill: trang(210), size: 9pt, $lambda$))

  // Sọc chéo theo motif bộ nhận diện.
  for (x, w2, mau) in ((150, 9, trang(230)), (163, 12, do), (179, 6, trang(230)), (189, 25, xanh)) {
    line((x, 0), (x + w2, 0), (x + w2 + 14, 14), (x + 14, 14), close: true, fill: mau, stroke: none)
  }
})

#let _the(so, ten, ky-hieu, mau) = box(
  width: 100%,
  height: 25mm,
  fill: trang(20),
  stroke: 0.6pt + trang(70),
  radius: 4pt,
  inset: (x: 9pt, y: 8pt),
)[
  #place(top + right, text(size: 15pt, fill: mau, ky-hieu))
  #box(width: 16pt, height: 2.5pt, fill: mau, radius: 1pt)
  #v(1pt)
  #text(font: sans, weight: "bold", size: 22pt, so)#text(font: sans, size: 9pt)[#h(2pt)bài] \
  #text(font: sans, size: 8.5pt, fill: xanh-nhat, ten)
]

#let trang-bia(
  sinh-vien: "Chung Diệu Minh",
  mssv: "51.01.102.011",
  lop: "K51 SPLY",
  tai-lieu: ([Thầy Phạm Nguyễn Thành Vinh], [Cô Trương Đặng Hoài Thu]),
  thoi-gian: "Tháng 11/2026",
  loi-giai: true,
) = page(
  paper: "a4",
  margin: 0pt,
  header: none,
  footer: none,
  background: {
    rect(width: 100%, height: 100%, fill: gradient.linear(xanh-dam, xanh, rgb("16578a"), angle: 300deg))
    place(top + left, dx: 85mm, dy: 25mm, circle(radius: 60mm, fill: gradient.radial(trang(28), trang(0))))
  },
)[
  #set text(fill: white, font: serif)
  #set par(justify: false, leading: 0.45em)
  #place(top + left, _hoa-tiet)

  // Đầu trang: logo + tên trường.
  #place(top + left, dx: 16mm, dy: 14mm, grid(
    columns: (auto, auto),
    column-gutter: 5mm,
    align: horizon,
    image("hinh/logo-hcmue.png", height: 23mm),
    [
      #text(size: 13.5pt, weight: "bold")[TRƯỜNG ĐẠI HỌC SƯ PHẠM \ THÀNH PHỐ HỒ CHÍ MINH]
      #v(-2pt)
      #line(length: 68mm, stroke: 0.8pt + white)
      #v(-4pt)
      #text(size: 10pt, weight: "bold", fill: do-sang)[Ho Chi Minh City University of Education]
    ],
  ))
  #place(top + right, dx: -16mm, dy: 17mm, align(right, text(size: 10pt, style: "italic", fill: trang(210))[
    Chất lượng – Sáng tạo – Nhân văn \
    #text(font: sans, style: "normal", size: 8pt, tracking: 1.5pt, fill: xanh-nhat)[KHOA VẬT LÝ]
  ]))
  #place(top + left, dx: 16mm, dy: 44mm, line(length: 178mm, stroke: 0.5pt + trang(70)))

  // Tiêu đề.
  #place(top + left, dx: 16mm, dy: 93mm, stack(
    dir: ttb,
    spacing: 4mm,
    [#box(width: 10mm, height: 2pt, fill: do-sang, baseline: -3pt)#h(3mm)#text(
        font: sans,
        size: 10pt,
        tracking: 3pt,
        fill: xanh-nhat,
        weight: "semibold",
      )[HỌC PHẦN]],
    5mm,
    text(
      font: sans,
      weight: "black",
      size: 50pt,
      tracking: -0.5pt,
      top-edge: "bounds",
      bottom-edge: "bounds",
    )[ĐIỆN TỪ HỌC],
    4.5mm,
    box(fill: do, inset: (x: 9pt, y: 6pt), radius: 2pt, text(
      font: sans,
      weight: "bold",
      size: 13pt,
      tracking: 1pt,
    )[BÀI TẬP]),
    text(
      size: 13pt,
      style: "italic",
      fill: trang(220),
    )[#if loi-giai [Đề bài và lời giải chi tiết] else [Bản đề bài] · 36 bài · 4 phần],
  ))

  // Hệ phương trình Maxwell.
  #place(top + left, dx: 16mm, dy: 177.5mm, text(size: 10pt, fill: trang(170))[
    $nabla dot arrow(E) = rho/epsilon_0$ #h(5mm) $nabla dot arrow(B) = 0$ #h(5mm)
    $nabla times arrow(E) = -(partial arrow(B))/(partial t)$ #h(5mm)
    $nabla times arrow(B) = mu_0 arrow(J) + mu_0 epsilon_0 (partial arrow(E))/(partial t)$
  ])

  // Bốn phần.
  #place(top + left, dx: 16mm, dy: 189mm, block(width: 178mm, grid(
    columns: (1fr,) * 4,
    column-gutter: 4mm,
    _the("20", [Tĩnh điện học], $arrow(E)$, do-sang),
    _the("6", [Dòng điện không đổi], $I$, xanh-nhat),
    _the("6", [Từ trường], $arrow(B)$, do-sang),
    _the("4", [Cảm ứng điện từ], $cal(E)$, xanh-nhat),
  )))

  // Thông tin sinh viên.
  #place(top + left, dx: 16mm, dy: 222mm, block(
    width: 178mm,
    fill: white,
    radius: 5pt,
    inset: (x: 14pt, y: 13pt),
    clip: true,
  )[
    #set text(fill: xanh-dam)
    #place(top + left, dx: -14pt, dy: -13pt, rect(width: 4pt, height: 200pt, fill: do, stroke: none))
    #grid(
      columns: (1fr, 0.6pt, 1fr),
      column-gutter: 12pt,
      [
        #text(font: sans, size: 8pt, weight: "bold", tracking: 1.5pt, fill: do)[SINH VIÊN THỰC HIỆN]
        #v(1mm)
        #text(size: 17pt, weight: "bold", fill: xanh)[#sinh-vien]
        #v(0.5mm)
        #text(size: 11pt)[MSSV: #mssv \ Lớp: #lop]
      ],
      rect(width: 0.6pt, height: 26mm, fill: luma(80%), stroke: none),
      [
        #text(font: sans, size: 8pt, weight: "bold", tracking: 1.5pt, fill: do)[BIÊN SOẠN THEO TÀI LIỆU CỦA]
        #v(1mm)
        #set text(size: 11.5pt)
        #for t in tai-lieu [#t \ ]
        #text(size: 9.5pt, style: "italic", fill: luma(35%))[Bài tập học phần Điện từ học, Khoa Vật lý]
      ],
    )
  ])

  #place(bottom + left, dx: 16mm, dy: -18mm, text(
    font: sans,
    size: 9pt,
    tracking: 1pt,
    fill: trang(200),
  )[TP. HỒ CHÍ MINH · #upper(thoi-gian)])
]
