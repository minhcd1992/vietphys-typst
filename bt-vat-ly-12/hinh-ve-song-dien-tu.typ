#import "@preview/cetz:0.3.3": canvas, draw
#import "hinh-ve.typ": vong-tron, col-primary, col-blue, col-red, col-orange, col-green, col-gray, dash-line

// Hình vẽ cho file 30-cau-d-s-song-dien-tu-01.typ (tiền tố hinh-sdt- để tránh trùng tên với hinh-cau-XX)

#let ink = rgb("#1e293b")
#let col-e = rgb("#0284c7") // điện trường
#let col-b = rgb("#dc2626") // từ trường

#let mui(c) = (end: "stealth", fill: c, length: 0.18cm, width: 0.13cm)

// Điểm của một đường sin y = y0 + amp*sin(2*pi*(x - x0)/lam + phase) trên [x0, x1]
#let diem-sin(x0, x1, y0, amp, lam, phase: 0, n: 80) = range(n + 1).map(i => {
  let x = x0 + (x1 - x0) * i / n
  (x, y0 + amp * calc.sin(2 * calc.pi * (x - x0) / lam + phase))
})

// Đường kích thước có mũi tên hai đầu
#let kich-thuoc(a, b, nhan, offset: (0, 0.22), c: ink) = {
  draw.line(a, b, stroke: 0.6pt + c, mark: (start: "stealth", end: "stealth", fill: c, length: 0.14cm, width: 0.1cm))
  let m = ((a.at(0) + b.at(0)) / 2 + offset.at(0), (a.at(1) + b.at(1)) / 2 + offset.at(1))
  draw.content(m, text(fill: c)[#nhan])
}

// ============================================================
// Câu 5: Tụ điện trong mạch xoay chiều — dòng điện dẫn và dòng điện dịch
// ============================================================
#let hinh-sdt-05() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Dây dẫn
    line((0, 1.5), (1.8, 1.5), stroke: 0.9pt + ink)
    line((2.6, 1.5), (4.4, 1.5), stroke: 0.9pt + ink)
    line((0, 1.5), (0, -0.4), (1.8, -0.4), stroke: 0.9pt + ink)
    line((2.6, -0.4), (4.4, -0.4), (4.4, 1.5), stroke: 0.9pt + ink)

    // Nguồn xoay chiều
    vong-tron((2.2, -0.4), 0.38, fill: white, stroke: 0.9pt + ink)
    line(..diem-sin(1.95, 2.45, -0.4, 0.14, 0.5), stroke: 0.8pt + ink)

    // Hai bản tụ
    line((1.8, 0.55), (1.8, 2.45), stroke: 2pt + ink)
    line((2.6, 0.55), (2.6, 2.45), stroke: 2pt + ink)

    // Điện trường biến thiên giữa hai bản
    for y in (0.8, 1.2, 1.8, 2.2) {
      line((1.88, y), (2.52, y), stroke: 0.6pt + col-e, mark: mui(col-e))
    }
    content((2.2, 3.0), text(fill: col-e)[$arrow(E)(t)$])

    // Từ trường xoáy bao quanh vùng giữa hai bản
    vong-tron((2.2, 1.5), (0.24, 1.1), stroke: (paint: col-b, thickness: 0.7pt, dash: "dashed"))
    line((2.43, 1.62), (2.43, 1.42), stroke: 0.7pt + col-b, mark: mui(col-b))
    content((3.05, 2.45), text(fill: col-b)[$arrow(B)$])

    // Dòng điện dẫn trên dây
    line((0.55, 1.5), (1.15, 1.5), stroke: 1.1pt + col-orange, mark: mui(col-orange))
    line((3.25, 1.5), (3.85, 1.5), stroke: 1.1pt + col-orange, mark: mui(col-orange))
    content((0.85, 1.8), text(fill: col-orange)[$i$])
    content((3.55, 1.8), text(fill: col-orange)[$i$])
    content((2.2, 0.12), text(size: 8pt)[$i_d$])
  })
]

// ============================================================
// Câu 9: Sóng điện từ truyền thẳng đứng từ dưới lên qua điểm M
// ============================================================
#let hinh-sdt-09() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *
    let e = (1.6, 0)
    let n = (0.8, 0.55)
    let p(a, b) = (a * e.at(0) + b * n.at(0), a * e.at(1) + b * n.at(1))

    // Mặt đất
    line(p(-1, -1), p(1, -1), p(1, 1), p(-1, 1), close: true, fill: rgb("#ecfdf5"), stroke: 0.7pt + col-green)

    // Hai trục Đông – Tây, Bắc – Nam
    line(p(-1, 0), p(1, 0), stroke: dash-line)
    line(p(0, -1), p(0, 1), stroke: dash-line)
    content(p(1.3, 0), [Đông])
    content(p(-1.28, 0), [Tây])
    content(p(0, 1.28), [Bắc])
    content(p(0, -1.3), [Nam])

    // Phương truyền sóng
    line((0, 0), (0, 2.3), stroke: 1.2pt + col-green, mark: mui(col-green))
    content((0.35, 2.15), text(fill: col-green)[$arrow(v)$])
    circle((0, 0), radius: 0.06, fill: ink, stroke: none)
    content((0.28, -0.2), [$M$])
  })
]

// ============================================================
// Câu 10: Súng bắn tốc độ phát sóng theo phương ngang từ Tây sang Đông
// ============================================================
#let hinh-sdt-10() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Mặt đường
    line((-0.3, 0.3), (7.4, 0.3), stroke: 0.8pt + col-gray)

    // Súng bắn tốc độ
    rect((0.1, 1.25), (1.05, 1.75), fill: rgb("#334155"), stroke: 0.7pt + ink, radius: 0.06)
    line((0.35, 1.25), (0.25, 0.65), (0.5, 0.65), (0.62, 1.25), close: true, fill: rgb("#475569"), stroke: 0.7pt + ink)
    rect((1.05, 1.35), (1.25, 1.65), fill: rgb("#94a3b8"), stroke: 0.6pt + ink)

    // Chùm sóng
    line(..diem-sin(1.35, 5.0, 1.5, 0.12, 0.45), stroke: 0.8pt + col-primary)
    line((4.6, 1.5), (5.2, 1.5), stroke: 1pt + col-primary, mark: mui(col-primary))

    // Ô tô
    rect((5.35, 0.55), (7.2, 1.15), fill: rgb("#fee2e2"), stroke: 0.7pt + ink, radius: 0.1)
    line((5.75, 1.15), (6.0, 1.55), (6.75, 1.55), (6.95, 1.15), stroke: 0.7pt + ink, fill: rgb("#fee2e2"))
    vong-tron((5.8, 0.52), 0.2, fill: ink, stroke: none)
    vong-tron((6.8, 0.52), 0.2, fill: ink, stroke: none)

    // Điểm P
    circle((3.1, 1.5), radius: 0.06, fill: ink, stroke: none)
    content((3.1, 1.9), [$P$])

    // Hệ trục định hướng (Đông – Bắc – Trên)
    let o = (3.9, 2.3)
    line(o, (o.at(0) + 0.8, o.at(1)), stroke: 0.8pt + ink, mark: mui(ink))
    line(o, (o.at(0), o.at(1) + 0.8), stroke: 0.8pt + ink, mark: mui(ink))
    line(o, (o.at(0) + 0.45, o.at(1) + 0.35), stroke: 0.8pt + ink, mark: mui(ink))
    content((o.at(0) + 1.15, o.at(1)), [Đông])
    content((o.at(0), o.at(1) + 1.0), [Trên])
    content((o.at(0) + 0.75, o.at(1) + 0.5), [Bắc])
  })
]

// ============================================================
// Câu 11: Hai điểm M, N trên cùng một phương truyền sóng
// ============================================================
#let hinh-sdt-11() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    line((-0.2, 0), (5.6, 0), stroke: 0.8pt + ink, mark: mui(ink))
    content((5.6, -0.3), [$x$])
    line(..diem-sin(0, 5.2, 0, 0.55, 2.0), stroke: 0.9pt + col-e)
    content((0.45, 0.85), text(fill: col-e)[$E$])

    // Nguồn
    circle((0, 0), radius: 0.08, fill: col-orange, stroke: none)
    content((0, -0.35), [Nguồn])

    for (x, ten) in ((1.3, $M$), (3.9, $N$)) {
      line((x, -0.7), (x, 0.7), stroke: dash-line)
      circle((x, 0), radius: 0.06, fill: ink, stroke: none)
      content((x + 0.2, -0.25), ten)
    }
    kich-thuoc((1.3, -0.95), (3.9, -0.95), [$d$], offset: (0, -0.22))
    line((4.4, 0.95), (5.3, 0.95), stroke: 1pt + col-green, mark: mui(col-green))
    content((4.85, 1.2), text(fill: col-green)[$arrow(v)$])
  })
]

// ============================================================
// Câu 12: Đồ thị E(x) và B(x) dọc theo phương truyền sóng tại thời điểm t
// ============================================================
#let hinh-sdt-12() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *
    let lam = 3.4
    let x-max = 6.8
    let ea = 1.1
    let ba = 1.0
    let dz = (-0.3, -0.42) // hướng trục z (ra phía trước mặt phẳng hình)
    let s(x) = calc.sin(2 * calc.pi * x / lam)
    let b-pt(x) = (x + dz.at(0) * ba * s(x), dz.at(1) * ba * s(x))

    // Các vạch chiếu
    for i in range(35) {
      let x = i * 0.2
      line((x, 0), (x, ea * s(x)), stroke: 0.35pt + col-e.transparentize(45%))
      line((x, 0), b-pt(x), stroke: 0.35pt + col-b.transparentize(45%))
    }

    // Các trục
    line((0, -1.35), (0, 1.6), stroke: 0.7pt + ink, mark: mui(ink))
    line((0, 0), (-dz.at(0) * 1.2, -dz.at(1) * 1.2), stroke: 0.6pt + ink)
    line((0, 0), (dz.at(0) * 1.6, dz.at(1) * 1.6), stroke: 0.7pt + ink, mark: mui(ink))
    line((-0.2, 0), (7.4, 0), stroke: 0.8pt + ink, mark: mui(ink))
    content((7.4, -0.28), [$x$])
    content((0.3, 1.55), text(fill: col-e)[$E$])
    content((dz.at(0) * 1.6 - 0.2, dz.at(1) * 1.6 - 0.15), text(fill: col-b)[$B$])

    // Hai đường sin
    line(..range(97).map(i => { let x = x-max * i / 96; (x, ea * s(x)) }), stroke: 1.1pt + col-e)
    line(..range(97).map(i => b-pt(x-max * i / 96)), stroke: 1.1pt + col-b)

    // Bước sóng
    line((lam / 4, ea), (lam / 4, 1.55), stroke: dash-line)
    line((lam / 4 + lam, ea), (lam / 4 + lam, 1.55), stroke: dash-line)
    kich-thuoc((lam / 4, 1.5), (lam / 4 + lam, 1.5), [$lambda$])

    line((6.2, 1.2), (7.2, 1.2), stroke: 1pt + col-green, mark: mui(col-green))
    content((6.7, 1.45), text(fill: col-green)[$arrow(v)$])
  })
]

// ============================================================
// Câu 14: Sóng điện từ phản xạ trên tấm kim loại phẳng
// ============================================================
#let hinh-sdt-14() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Tấm kim loại
    rect((4.6, -0.3), (4.9, 2.5), fill: rgb("#cbd5e1"), stroke: 0.8pt + ink)
    for i in range(10) {
      let y = -0.3 + i * 0.3
      line((4.9, y), (5.15, y + 0.25), stroke: 0.5pt + ink)
    }
    content((4.75, 2.8), [Kim loại])

    // Sóng tới
    line(..diem-sin(0, 4.0, 1.75, 0.3, 1.2), stroke: 1pt + col-e)
    line((2.6, 2.4), (3.6, 2.4), stroke: 1pt + col-green, mark: mui(col-green))
    content((1.5, 2.4), [Sóng tới])

    // Sóng phản xạ
    line(..diem-sin(0.6, 4.6, 0.45, 0.3, 1.2), stroke: (paint: col-e, thickness: 1pt, dash: "dashed"))
    line((3.6, -0.2), (2.6, -0.2), stroke: 1pt + col-green, mark: mui(col-green))
    content((1.35, -0.2), [Sóng phản xạ])
  })
]

// ============================================================
// Câu 26: Radar kiểm soát không lưu và máy bay
// ============================================================
#let hinh-sdt-26() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    line((-0.4, 0), (7.0, 0), stroke: 0.8pt + col-gray)

    // Trạm radar
    line((0.4, 0), (0.55, 0.9), (0.7, 0), stroke: 0.9pt + ink)
    line(
      ..range(13).map(i => {
        let a = calc.pi * (0.75 + i / 12)
        (0.55 + 0.45 * calc.cos(a + calc.pi * 0.5), 1.25 + 0.45 * calc.sin(a + calc.pi * 0.5))
      }),
      stroke: 1.2pt + ink,
    )
    content((0.55, -0.3), [Radar])

    // Máy bay
    let ox = 6.0
    let oy = 2.6
    line((ox - 0.9, oy), (ox + 0.6, oy + 0.08), (ox + 0.75, oy - 0.06), (ox - 0.9, oy - 0.16), close: true, fill: rgb("#e2e8f0"), stroke: 0.7pt + ink)
    line((ox - 0.15, oy - 0.04), (ox + 0.25, oy - 0.55), (ox + 0.4, oy - 0.55), (ox + 0.15, oy - 0.06), close: true, fill: rgb("#cbd5e1"), stroke: 0.6pt + ink)
    line((ox + 0.45, oy + 0.04), (ox + 0.7, oy + 0.42), (ox + 0.8, oy + 0.42), (ox + 0.72, oy), close: true, fill: rgb("#cbd5e1"), stroke: 0.6pt + ink)
    line((ox - 0.2, oy + 0.65), (ox - 1.1, oy + 0.65), stroke: 0.9pt + col-green, mark: mui(col-green))
    content((ox - 0.65, oy + 0.9), text(fill: col-green)[$arrow(v)$])

    // Xung đi và xung phản xạ
    line((0.85, 1.45), (5.0, 2.6), stroke: 0.9pt + col-orange, mark: mui(col-orange))
    line((5.0, 2.38), (0.95, 1.23), stroke: (paint: col-primary, thickness: 0.9pt, dash: "dashed"), mark: mui(col-primary))
    content((2.6, 2.4), text(fill: col-orange)[xung phát])
    content((3.4, 1.55), text(fill: col-primary)[xung phản xạ])
  })
]

// ============================================================
// Câu 27: Truyền tín hiệu qua vệ tinh địa tĩnh
// ============================================================
#let hinh-sdt-27() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *
    let r = 1.3
    let pt(a) = (r * calc.cos(a), r * calc.sin(a))

    // Trái Đất
    vong-tron((0, 0), r, fill: rgb("#dbeafe"), stroke: 0.9pt + col-primary)
    content((0, -0.2), text(fill: col-primary)[Trái Đất])

    // Quỹ đạo địa tĩnh (một phần)
    line(
      ..range(31).map(i => {
        let a = calc.pi * (0.33 + 0.34 * i / 30)
        (3.6 * calc.cos(a), 3.6 * calc.sin(a) - 0.2)
      }),
      stroke: dash-line,
    )

    // Vệ tinh
    let sat = (0, 3.4)
    rect((-0.15, 3.25), (0.15, 3.55), fill: rgb("#fde68a"), stroke: 0.7pt + ink)
    rect((-0.75, 3.33), (-0.2, 3.47), fill: rgb("#93c5fd"), stroke: 0.5pt + ink)
    rect((0.2, 3.33), (0.75, 3.47), fill: rgb("#93c5fd"), stroke: 0.5pt + ink)
    content((0, 3.85), [Vinasat-1])

    let hn = pt(calc.pi * 0.6)
    let hcm = pt(calc.pi * 0.4)
    circle(hn, radius: 0.06, fill: col-red, stroke: none)
    circle(hcm, radius: 0.06, fill: col-red, stroke: none)
    content((hn.at(0) - 0.75, hn.at(1) + 0.02), [Hà Nội])
    content((hcm.at(0) + 0.8, hcm.at(1) + 0.02), [TP.HCM])

    line(hn, (-0.12, 3.2), stroke: 0.9pt + col-orange, mark: mui(col-orange))
    line((0.12, 3.2), hcm, stroke: 0.9pt + col-orange, mark: mui(col-orange))

    // Độ cao h
    kich-thuoc((1.75, 1.32), (1.75, 3.25), [$h$], offset: (0.22, 0))
  })
]

// ============================================================
// Câu 28: Mạch chọn sóng LC với tụ xoay
// ============================================================
#let hinh-sdt-28() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Anten
    line((0, 2.0), (0, 3.0), stroke: 0.9pt + ink)
    line((-0.35, 3.0), (0, 2.6), (0.35, 3.0), stroke: 0.9pt + ink)

    // Khung mạch
    line((0, 2.0), (2.4, 2.0), (2.4, 1.45), stroke: 0.9pt + ink)
    line((2.4, 1.05), (2.4, 0), (0, 0), stroke: 0.9pt + ink)
    line((0, 2.0), (0, 1.75), stroke: 0.9pt + ink)
    line((0, 0.25), (0, 0), stroke: 0.9pt + ink)

    // Cuộn cảm L (các vòng dây)
    for k in range(5) {
      let y0 = 1.75 - k * 0.3
      line(
        ..range(13).map(i => {
          let a = calc.pi * (0.5 - i / 12)
          (0.15 * calc.cos(a), y0 - 0.15 + 0.15 * calc.sin(a))
        }),
        stroke: 0.9pt + ink,
      )
    }
    content((-0.45, 1.0), [$L$])

    // Tụ xoay C
    line((2.1, 1.45), (2.7, 1.45), stroke: 1.6pt + ink)
    line((2.1, 1.05), (2.7, 1.05), stroke: 1.6pt + ink)
    line((1.95, 0.8), (2.9, 1.75), stroke: 0.7pt + col-orange, mark: mui(col-orange))
    content((3.15, 1.25), [$C$])

    // Nối đất
    line((1.2, 0), (1.2, -0.3), stroke: 0.9pt + ink)
    line((0.95, -0.3), (1.45, -0.3), stroke: 0.9pt + ink)
    line((1.03, -0.4), (1.37, -0.4), stroke: 0.8pt + ink)
    line((1.12, -0.5), (1.28, -0.5), stroke: 0.7pt + ink)
  })
]

// ============================================================
// Câu 29: Nguồn phát sóng đẳng hướng
// ============================================================
#let hinh-sdt-29() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    for r in (0.7, 1.35, 2.0) {
      vong-tron((0, 0), r, n: 72, stroke: (paint: col-primary.transparentize(30%), thickness: 0.6pt, dash: "dashed"))
    }
    for k in range(8) {
      let a = calc.pi * (0.125 + k / 4)
      line((0.25 * calc.cos(a), 0.25 * calc.sin(a)), (2.35 * calc.cos(a), 2.35 * calc.sin(a)), stroke: 0.6pt + col-orange, mark: mui(col-orange))
    }
    circle((0, 0), radius: 0.12, fill: col-red, stroke: none)
    content((0.05, -0.32), [$P$])

    // Bán kính R
    line((0, 0), (2.0, 0), stroke: 0.8pt + ink)
    content((1.0, 0.2), [$R$])
    circle((2.0, 0), radius: 0.06, fill: ink, stroke: none)
    content((2.35, -0.2), [$I$])
  })
]
