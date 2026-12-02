#import "../../vietphys.typ": *
#import "@preview/cetz:0.3.3": canvas, draw
#import "hinh-ve.typ": vong-tron, col-primary, col-blue, col-red, col-orange, col-green, col-gray, dash-line

#let co-loi-giai = (
  sys.inputs.at("teacher", default: "false") == "true"
    or sys.inputs.at("mode", default: "student") == "teacher"
    or sys.inputs.at("loi-giai", default: "khong") == "co"
)

#let sbt-question-gap = 6pt
#let sbt-stem-gap = 7pt
#let sbt-header-gap = 23pt
#let sbt-writing-line-gap = 1.8em
#let sbt-writing-top-gap = 16pt
#let sbt-instruction-gap = 14pt
#let sbt-tf-row-padding = 7pt
#let sbt-title-font = "Rounded Mplus 1c"

#let sbt-instructions = vp-instructions
#let sbt-chuong = vp-workbook-chapter.with(font: sbt-title-font)
#let sbt-bai = vp-workbook-lesson.with(font: sbt-title-font, new-page: false)

#let sbt-header = vp-manual-header-fancy(
  title: "BÀI TẬP VẬT LÍ 12",
  subtitle: "LUYỆN TẬP THEO CHỦ ĐỀ",
  icon: "atom",
  compact: true,
  title-size: 12pt,
  subtitle-size: 8pt,
  chapter-size: 10pt,
  icon-size: 18pt,
  title-gap: 4pt,
  bottom-padding: 4pt,
  chapter-label: "CHƯƠNG III",
)

#let sbt-footer = vp-footer-shuriken(
  title: "Học Kage",
  slogan: "Level up your knowledge",
  compact: true,
  title-size: 12pt,
  slogan-size: 10pt,
  page-size: 9pt,
  badge-size: 27pt,
)

#show: vp-workbook.with(
  title: "BÀI TẬP VẬT LÍ 12",
  header: sbt-header,
  footer: sbt-footer,
  page: (
    font: "Times New Roman",
    font-size: 14pt,
    margin: (x: 2cm, top: 2cm, bottom: 1.6cm),
    header-ascent: sbt-header-gap,
    footer-descent: 6pt,
    leading: 0.55em,
  ),
  questions: (
    show-solutions: co-loi-giai,
    show-answers: co-loi-giai,
    q-spacing: sbt-question-gap,
    stem-spacing: sbt-stem-gap,
    line-spacing: sbt-writing-line-gap,
    lines-above: sbt-writing-top-gap,
    instruction-gap: sbt-instruction-gap,
    tf-inset: (x: 5pt, y: sbt-tf-row-padding),
  ),
)

#set list(spacing: 0.9em)

// ============================================================
// CÁC HÀM HÌNH MINH HỌA CeTZ (Câu 1 - Câu 10)
// ============================================================
#let ink = rgb("#1e293b")
#let red-b = rgb("#e45858")
#let mui(c) = (end: "stealth", fill: c, length: 0.16cm, width: 0.11cm)

// Vẽ cung tròn bằng đa giác lấy mẫu để tránh lỗi nét chéo của CeTZ 0.3.3
#let cung-tron(center, r, start-deg, stop-deg, n: 24, ..style) = {
  let (cx, cy) = center
  let a0 = start-deg * calc.pi / 180
  let a1 = stop-deg * calc.pi / 180
  let pts = range(n + 1).map(i => {
    let a = a0 + (a1 - a0) * i / n
    (cx + r * calc.cos(a), cy + r * calc.sin(a))
  })
  draw.line(..pts, ..style)
}

#let ve-lo-xo-ngang(x1, x2, y, n: 6, amp: 0.12) = {
  let lead = 0.22
  let span = x2 - x1 - 2 * lead
  let pts = ((x1, y), (x1 + lead, y))
  for i in range(n) {
    pts.push((x1 + lead + (i + 0.25) * span / n, y + amp))
    pts.push((x1 + lead + (i + 0.75) * span / n, y - amp))
  }
  pts.push((x2 - lead, y))
  pts.push((x2, y))
  draw.line(..pts, stroke: 0.85pt + ink)
}

// Câu 1: Thí nghiệm thanh quét cơ bản (có điện trở R, điện kế G, lực kéo và vận tốc)
#let hinh-tcd-01() = scale(82%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Hai ray song song và nhánh trái mắc nối tiếp điện trở R với điện kế G
    line((0.55, 0.3), (4.35, 0.3), stroke: 1.1pt + ink)
    line((0.55, 2.3), (4.35, 2.3), stroke: 1.1pt + ink)
    line((0.55, 0.3), (0.55, 0.56), stroke: 1.1pt + ink)
    line((0.55, 1.12), (0.55, 1.44), stroke: 1.1pt + ink)
    line((0.55, 2.00), (0.55, 2.3), stroke: 1.1pt + ink)

    // Điện trở R
    rect((0.37, 0.56), (0.73, 1.12), fill: white, stroke: 0.9pt + ink)
    content((0.55, 0.84), text(size: 8pt)[$R$])

    // Điện kế G (vòng tròn + cung chia độ + kim chỉ lệch)
    vong-tron((0.55, 1.72), 0.28, fill: white, stroke: 0.9pt + ink)
    cung-tron((0.55, 1.62), 0.20, 42, 138, stroke: 0.6pt + col-gray)
    line((0.55, 1.62), (0.67, 1.84), stroke: 0.85pt + col-red, mark: (end: "stealth", fill: col-red, length: 0.09cm, width: 0.06cm))
    content((0.15, 1.72), text(size: 8.5pt)[$G$], anchor: "east")

    // Từ trường B hướng thẳng đứng xuống dưới (dấu ×)
    for x in (1.2, 1.85, 3.7) {
      for y in (0.72, 1.88) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.2, 1.3), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN trượt sang phải
    rect((2.35, 0.14), (2.55, 2.46), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.45, 2.66), [$M$])
    content((2.45, -0.06), [$N$])

    // Kích thước khoảng cách hai ray l
    line((4.1, 0.3), (4.1, 2.3), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.11cm, width: 0.08cm))
    content((4.28, 1.3), [$l$], anchor: "west")

    // Lực kéo và vận tốc v
    line((2.55, 1.56), (3.55, 1.56), stroke: 1.0pt + col-orange, mark: mui(col-orange))
    content((3.05, 1.78), text(fill: col-orange, size: 8pt)[$arrow(F)_"kéo"$])
    line((2.55, 1.0), (3.40, 1.0), stroke: 1.0pt + col-blue, mark: mui(col-blue))
    content((2.98, 0.78), text(fill: col-blue, size: 8.5pt)[$arrow(v)$])
  })
]

// Câu 2: Thí nghiệm thanh quét với nguồn điện có sẵn
#let hinh-tcd-02() = scale(82%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Mạch bên trên: điện trở R
    line((0.55, 2.2), (1.45, 2.2), stroke: 1.1pt + ink)
    line((2.15, 2.2), (4.35, 2.2), stroke: 1.1pt + ink)
    rect((1.45, 2.02), (2.15, 2.38), fill: white, stroke: 0.9pt + ink)
    content((1.8, 2.2), text(size: 8pt)[$R$])

    // Ray dưới và nhánh trái chứa nguồn (E0, r) + khóa K
    line((0.55, 0.3), (4.35, 0.3), stroke: 1.1pt + ink)
    line((0.55, 2.2), (0.55, 1.48), stroke: 1.1pt + ink)
    line((0.55, 1.18), (0.55, 0.84), stroke: 1.1pt + ink)
    // Nguồn (E0, r): bản dương ở trên, bản âm ở dưới
    line((0.30, 1.48), (0.80, 1.48), stroke: 1.1pt + ink)
    line((0.42, 1.18), (0.68, 1.18), stroke: 1.9pt + ink)
    content((0.20, 1.56), text(size: 7.5pt)[$+$])
    content((0.20, 1.10), text(size: 7.5pt)[$-$])
    content((0.88, 1.34), text(size: 7.5pt)[$E_0, r$], anchor: "west")

    // Khóa K
    line((0.55, 0.84), (0.55, 0.68), stroke: 1.1pt + ink)
    line((0.55, 0.68), (0.84, 0.45), stroke: 1.0pt + ink)
    vong-tron((0.55, 0.68), 0.04, fill: white, stroke: 0.7pt + ink)
    vong-tron((0.55, 0.38), 0.04, fill: white, stroke: 0.7pt + ink)
    line((0.55, 0.38), (0.55, 0.3), stroke: 1.1pt + ink)
    content((0.92, 0.56), text(size: 8pt)[$K$], anchor: "west")

    // Từ trường B thẳng đứng (dấu ×)
    for x in (1.75, 2.35, 3.65) {
      for y in (0.72, 1.72) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.75, 1.25), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN khối lượng m và lực từ F khi đóng K
    rect((2.80, 0.14), (3.00, 2.36), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.90, 2.56), [$M$])
    content((2.90, -0.05), [$N$])
    content((2.65, 1.25), text(size: 8pt)[$m$], anchor: "east")

    line((3.00, 1.25), (3.85, 1.25), stroke: 1.0pt + col-orange, mark: mui(col-orange))
    content((3.42, 1.47), text(fill: col-orange, size: 8.5pt)[$arrow(F)$])

    // Kích thước khoảng cách l
    line((4.12, 0.3), (4.12, 2.2), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.11cm, width: 0.08cm))
    content((4.28, 1.25), [$l$], anchor: "west")
  })
]

// Câu 3: Thanh rơi thẳng đứng trong từ trường ngang (ray dài xuống dưới + 2 vạch chia cố định)
#let hinh-tcd-03() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Khung hai ray dẫn thẳng đứng liên tục từ đỉnh y = 3.28 xuống tận đáy y = 0.15
    line((0.85, 3.28), (2.95, 3.28), stroke: 1.1pt + ink)
    line((0.85, 3.28), (0.85, 0.15), stroke: 1.1pt + ink)
    line((2.95, 3.28), (2.95, 0.15), stroke: 1.1pt + ink)

    // Vùng từ trường B nằm ngang vuông góc mặt phẳng rơi (dấu ×)
    for x in (1.3, 1.9, 2.5) {
      for y in (1.42, 2.78) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.9, 3.04), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN khối lượng m, chiều dài l, điện trở R đang rơi xuống
    rect((0.70, 2.02), (3.10, 2.22), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((0.55, 2.12), [$M$], anchor: "east")
    content((3.24, 2.12), [$N$], anchor: "west")
    content((1.9, 2.46), text(size: 8pt)[$m, l, R$])

    // Vectơ vận tốc rơi và gia tốc trọng trường g (đặt lệch phải khỏi N)
    line((1.9, 2.02), (1.9, 1.44), stroke: 1.0pt + col-blue, mark: mui(col-blue))
    content((2.06, 1.72), text(fill: col-blue)[$arrow(v)$], anchor: "west")

    line((3.72, 2.58), (3.72, 1.86), stroke: 0.85pt + ink, mark: mui(ink))
    content((3.86, 2.22), [$arrow(g)$], anchor: "west")

    // Hai vạch chia cố định để đo thời gian rơi đều (khớp ý c)
    line((0.72, 1.05), (0.96, 1.05), stroke: 1.0pt + col-primary)
    line((2.84, 1.05), (3.08, 1.05), stroke: 1.0pt + col-primary)
    line((0.96, 1.05), (2.84, 1.05), stroke: (paint: col-primary, thickness: 0.55pt, dash: "dashed"))
    content((0.62, 1.05), text(size: 7.5pt, fill: col-primary)[Vạch 1], anchor: "east")

    line((0.72, 0.45), (0.96, 0.45), stroke: 1.0pt + col-primary)
    line((2.84, 0.45), (3.08, 0.45), stroke: 1.0pt + col-primary)
    line((0.96, 0.45), (2.84, 0.45), stroke: (paint: col-primary, thickness: 0.55pt, dash: "dashed"))
    content((0.62, 0.45), text(size: 7.5pt, fill: col-primary)[Vạch 2], anchor: "east")
  })
]

// Câu 4: Thí nghiệm thanh quét trên mặt phẳng nghiêng (điện trở R xoay dọc theo cạnh nghiêng a0--b0)
#let hinh-tcd-04() = scale(80%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Hai thanh ray đặt trên mặt phẳng nghiêng góc alpha = 30 độ so với phương ngang
    let a0 = (0.45, 2.25)
    let a1 = (3.45, 0.52)
    let dx = 1.05
    let dy = 0.62
    let b0 = (a0.at(0) + dx, a0.at(1) + dy)
    let b1 = (a1.at(0) + dx, a1.at(1) + dy)

    // Hình chiếu chân mặt phẳng nghiêng thể hiện góc alpha rõ ràng
    line(a0, a1, b1, b0, close: true, fill: rgb("#f8fafc"), stroke: none)
    line((0.45, 0.52), a1, stroke: (paint: col-gray, thickness: 0.75pt, dash: "dashed"))
    line((0.45, 0.52), a0, stroke: (paint: col-gray, thickness: 0.65pt, dash: "dashed"))
    cung-tron(a1, 1.10, 150, 180, stroke: 0.8pt + col-orange)
    content((2.68, 0.70), text(size: 8pt, fill: col-orange)[$alpha$])

    // Hai ray song song
    line(a0, a1, stroke: 1.1pt + ink)
    line(b0, b1, stroke: 1.1pt + ink)

    // Điện trở R ở đỉnh ray xoay song song theo đoạn nối a0 -- b0
    let lab = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / lab
    let uy = dy / lab
    let nx = -uy
    let ny = ux
    let mid-top = ((a0.at(0) + b0.at(0)) / 2, (a0.at(1) + b0.at(1)) / 2)
    let hl = 0.30
    let hw = 0.13
    let r-in = (mid-top.at(0) - hl * ux, mid-top.at(1) - hl * uy)
    let r-out = (mid-top.at(0) + hl * ux, mid-top.at(1) + hl * uy)
    line(a0, r-in, stroke: 1.05pt + ink)
    line(r-out, b0, stroke: 1.05pt + ink)
    let p1 = (r-in.at(0) - hw * nx, r-in.at(1) - hw * ny)
    let p2 = (r-out.at(0) - hw * nx, r-out.at(1) - hw * ny)
    let p3 = (r-out.at(0) + hw * nx, r-out.at(1) + hw * ny)
    let p4 = (r-in.at(0) + hw * nx, r-in.at(1) + hw * ny)
    line(p1, p2, p3, p4, close: true, fill: white, stroke: 0.9pt + ink)
    content(mid-top, text(size: 7.5pt)[$R$])

    // Kích thước khoảng cách hai ray l ở đầu dưới (a1 -- b1)
    let offx = 0.14
    let offy = -0.08
    line((a1.at(0) + offx, a1.at(1) + offy), (b1.at(0) + offx, b1.at(1) + offy), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.10cm, width: 0.07cm))
    content(((a1.at(0) + b1.at(0)) / 2 + 0.28, (a1.at(1) + b1.at(1)) / 2 - 0.16), text(size: 8pt)[$l$])

    // Thanh MN trượt dọc xuống trên hai ray tại t = 0.54
    let t = 0.54
    let m = (a0.at(0) + t * (a1.at(0) - a0.at(0)), a0.at(1) + t * (a1.at(1) - a0.at(1)))
    let n = (m.at(0) + dx, m.at(1) + dy)
    line((m.at(0) - 0.08 * ux, m.at(1) - 0.08 * uy), (n.at(0) + 0.08 * ux, n.at(1) + 0.08 * uy), stroke: 2.3pt + col-primary)
    content((m.at(0) - 0.22, m.at(1) - 0.16), [$M$])
    content((n.at(0) + 0.18, n.at(1) + 0.22), [$N$])

    // Từ trường đều B hướng thẳng đứng LÊN TRÊN
    for (px, py) in ((1.60, 1.72), (3.00, 1.35), (3.92, 1.15)) {
      line((px, py), (px, py + 0.95), stroke: 0.8pt + red-b, mark: mui(red-b))
    }
    content((4.18, 2.02), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Vận tốc trượt xuống dọc ray
    let pm = ((m.at(0) + n.at(0)) / 2, (m.at(1) + n.at(1)) / 2)
    let rdx = a1.at(0) - a0.at(0)
    let rdy = a1.at(1) - a0.at(1)
    let rlen = calc.sqrt(rdx * rdx + rdy * rdy)
    line(pm, (pm.at(0) + 0.85 * rdx / rlen, pm.at(1) + 0.85 * rdy / rlen), stroke: 1.0pt + col-blue, mark: mui(col-blue))
    content((pm.at(0) + 0.72 * rdx / rlen - 0.06, pm.at(1) + 0.72 * rdy / rlen - 0.20), text(fill: col-blue)[$arrow(v)$])
  })
]

// Câu 5: Thí nghiệm đo lực từ bằng lực kế (có đầy đủ lực kế, vùng từ trường nam châm điện, nguồn DC và biến trở)
#let hinh-tcd-05() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Giá treo cố định và móc treo lực kế
    line((1.25, 3.62), (2.95, 3.62), stroke: 1.2pt + ink)
    line((2.1, 3.62), (2.1, 3.35), stroke: 0.85pt + ink)

    // Lực kế nhạy (thân, lò xo nhỏ, vạch chia và kim chỉ)
    rect((1.68, 2.40), (2.52, 3.35), fill: rgb("#f8fafc"), stroke: 0.9pt + ink, radius: 0.08)
    line((2.1, 3.25), (2.02, 3.16), (2.18, 3.07), (2.02, 2.98), (2.18, 2.89), (2.1, 2.80), stroke: 0.65pt + col-gray)
    line((2.1, 2.80), (2.1, 2.50), stroke: 0.7pt + col-gray)
    for vy in (2.55, 2.65, 2.75) {
      line((1.84, vy), (1.96, vy), stroke: 0.5pt + col-gray)
    }
    line((1.86, 2.66), (2.34, 2.66), stroke: 1.1pt + col-red)
    content((2.66, 2.88), text(size: 8pt)[Lực kế], anchor: "west")

    // Hai dây treo cách điện mảnh nối xuống thanh dẫn AB
    line((2.1, 2.40), (2.1, 2.22), stroke: 0.8pt + ink)
    line((2.1, 2.22), (1.02, 1.54), stroke: 0.75pt + ink)
    line((2.1, 2.22), (3.18, 1.54), stroke: 0.75pt + ink)

    // Vùng từ trường đều B của nam châm điện (dấu ×)
    rect((0.95, 0.92), (3.25, 1.98), fill: rgb("#fef2f2").transparentize(40%), stroke: (paint: col-gray, thickness: 0.65pt, dash: "dashed"))
    for x in (1.25, 1.82, 2.38, 2.95) {
      for y in (1.12, 1.78) {
        content((x, y), text(fill: red-b, size: 8pt)[#sym.times])
      }
    }
    content((3.42, 1.86), text(fill: red-b, size: 8.5pt)[$arrow(B)$], anchor: "west")

    // Thanh dẫn AB và dòng điện I
    rect((0.68, 1.38), (3.52, 1.54), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((0.54, 1.62), [$A$], anchor: "east")
    content((3.66, 1.62), [$B$], anchor: "west")
    line((1.62, 1.46), (2.58, 1.46), stroke: 1.0pt + col-blue, mark: mui(col-blue))
    content((2.1, 1.68), text(fill: col-blue, size: 8pt)[$I$])

    // Mạch ngoài nối từ hai đầu A, B tới nguồn DC và biến trở
    line((0.68, 1.46), (0.35, 1.46), (0.35, 0.35), (1.18, 0.35), stroke: 0.95pt + ink)
    // Nguồn một chiều
    line((1.18, 0.14), (1.18, 0.56), stroke: 1.05pt + ink)
    line((1.38, 0.24), (1.38, 0.46), stroke: 1.85pt + ink)
    content((1.06, 0.62), text(size: 7pt)[$+$])
    content((1.48, 0.62), text(size: 7pt)[$-$])
    content((1.28, -0.02), text(size: 7.5pt)[Nguồn])

    line((1.38, 0.35), (2.30, 0.35), stroke: 0.95pt + ink)
    // Biến trở (hộp điện trở có con chạy mũi tên)
    rect((2.30, 0.20), (3.08, 0.50), fill: white, stroke: 0.85pt + ink)
    line((2.69, 0.72), (2.69, 0.50), stroke: 0.85pt + col-primary, mark: (end: "stealth", fill: col-primary, length: 0.11cm, width: 0.08cm))
    line((2.69, 0.72), (3.25, 0.72), (3.25, 0.35), stroke: 0.85pt + ink)
    content((2.69, -0.02), text(size: 7.5pt)[Biến trở])

    line((3.08, 0.35), (3.85, 0.35), (3.85, 1.46), (3.52, 1.46), stroke: 0.95pt + ink)
  })
]

// Câu 6: Thí nghiệm thanh quét với tụ điện C (có kích thước l, chuyển động đều chỉ vẽ v vì I = 0)
#let hinh-tcd-06() = scale(82%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Hai ray song song nối tụ điện C ở đầu trái
    line((0.55, 0.35), (0.55, 1.1), stroke: 1.1pt + ink)
    line((0.55, 1.4), (0.55, 2.15), stroke: 1.1pt + ink)
    line((0.27, 1.4), (0.83, 1.4), stroke: 1.5pt + ink)
    line((0.27, 1.1), (0.83, 1.1), stroke: 1.5pt + ink)
    content((0.18, 1.25), text(size: 8.5pt)[$C$], anchor: "east")

    line((0.55, 2.15), (4.35, 2.15), stroke: 1.1pt + ink)
    line((0.55, 0.35), (4.35, 0.35), stroke: 1.1pt + ink)

    // Từ trường B thẳng đứng (dấu ×)
    for x in (1.2, 1.85, 3.65) {
      for y in (0.75, 1.75) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.2, 1.25), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN trượt sang phải
    rect((2.35, 0.18), (2.55, 2.32), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.45, 2.52), [$M$])
    content((2.45, -0.02), [$N$])
    content((2.18, 1.25), text(size: 8pt)[$m$], anchor: "east")

    // Vận tốc v
    line((2.55, 1.25), (3.40, 1.25), stroke: 1.0pt + col-blue, mark: mui(col-blue))
    content((2.98, 1.48), text(fill: col-blue)[$arrow(v)$])

    // Kích thước khoảng cách l
    line((4.12, 0.35), (4.12, 2.15), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.11cm, width: 0.08cm))
    content((4.28, 1.25), [$l$], anchor: "west")
  })
]

// Câu 7: Thí nghiệm thanh quét có ma sát – cảm biến lực
#let hinh-tcd-07() = scale(76%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Hai ray song song nối điện trở R ở trái
    line((0.5, 0.35), (0.5, 0.9), stroke: 1.1pt + ink)
    line((0.5, 1.6), (0.5, 2.15), stroke: 1.1pt + ink)
    rect((0.32, 0.9), (0.68, 1.6), fill: white, stroke: 0.9pt + ink)
    content((0.5, 1.25), text(size: 8pt)[$R$])
    line((0.5, 2.15), (3.95, 2.15), stroke: 1.1pt + ink)
    line((0.5, 0.35), (3.95, 0.35), stroke: 1.1pt + ink)

    // Kích thước khoảng cách hai ray l ở khoảng trống bên trái
    line((1.02, 0.35), (1.02, 2.15), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.10cm, width: 0.07cm))
    content((0.90, 1.25), [$l$], anchor: "east")

    // Từ trường B (dấu ×)
    for x in (1.58, 3.10) {
      for y in (0.72, 1.78) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.58, 1.25), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN (khối lượng m, hệ số ma sát mu tại tiếp xúc với ray)
    rect((2.38, 0.18), (2.58, 2.32), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.48, 2.52), [$M$])
    content((2.48, -0.02), [$N$])
    content((2.72, 0.78), text(size: 7.5pt)[$m, mu$], anchor: "west")

    // Mũi tên lực ma sát nhỏ ngược chiều chuyển động tại hai ray
    line((2.38, 2.02), (1.98, 2.02), stroke: 0.75pt + col-red, mark: (end: "stealth", fill: col-red, length: 0.10cm, width: 0.07cm))
    line((2.38, 0.48), (1.98, 0.48), stroke: 0.75pt + col-red, mark: (end: "stealth", fill: col-red, length: 0.10cm, width: 0.07cm))

    // Cảm biến lực kéo sang phải
    line((2.58, 1.25), (3.38, 1.25), stroke: 0.9pt + ink)
    rect((3.38, 0.88), (4.48, 1.62), fill: rgb("#f8fafc"), stroke: 0.85pt + col-primary, radius: 0.08)
    content((3.93, 1.25), align(center, text(size: 7pt, fill: col-primary)[Cảm biến \ lực]))
    line((4.48, 1.25), (5.25, 1.25), stroke: 1.1pt + col-orange, mark: mui(col-orange))
    content((4.86, 1.52), text(fill: col-orange)[$arrow(F)_"kéo"$])

    // Vận tốc v của thanh
    line((2.68, 1.80), (3.42, 1.80), stroke: 0.95pt + col-blue, mark: mui(col-blue))
    content((3.05, 1.99), text(fill: col-blue, size: 8pt)[$arrow(v)$])
  })
]

// Câu 8: Thí nghiệm thanh quét với nam châm điện (thay đổi B, đo lực kéo F tại vận tốc v)
#let hinh-tcd-08() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Vùng nam châm điện tạo từ trường B điều chỉnh được
    rect((0.95, 0.14), (3.85, 2.48), fill: rgb("#fef2f2").transparentize(55%), stroke: (paint: col-gray, thickness: 0.7pt, dash: "dashed"), radius: 0.1)
    content((2.4, 3.04), text(size: 7.5pt, fill: col-primary)[Từ trường $arrow(B)$ thay đổi (Nam châm điện)])

    // Hai ray và điện trở R
    line((0.5, 0.45), (0.5, 0.98), stroke: 1.1pt + ink)
    line((0.5, 1.62), (0.5, 2.15), stroke: 1.1pt + ink)
    rect((0.32, 0.98), (0.68, 1.62), fill: white, stroke: 0.9pt + ink)
    content((0.5, 1.3), text(size: 8pt)[$R$])
    line((0.5, 2.15), (4.35, 2.15), stroke: 1.1pt + ink)
    line((0.5, 0.45), (4.35, 0.45), stroke: 1.1pt + ink)

    // Dấu × và ký hiệu B
    for x in (1.25, 1.8, 3.55) {
      for y in (0.8, 1.8) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.25, 1.3), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN, lực kéo F và vận tốc v
    rect((2.35, 0.28), (2.55, 2.32), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.45, 2.68), [$M$])
    content((2.45, -0.06), [$N$])
    line((2.55, 1.56), (3.42, 1.56), stroke: 1.0pt + col-orange, mark: mui(col-orange))
    content((2.98, 1.78), text(fill: col-orange, size: 8pt)[$arrow(F)_"kéo"$])
    line((2.55, 1.02), (3.32, 1.02), stroke: 0.95pt + col-blue, mark: mui(col-blue))
    content((2.94, 0.80), text(fill: col-blue, size: 8.5pt)[$arrow(v)$])

    // Kích thước khoảng cách l
    line((4.12, 0.45), (4.12, 2.15), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.11cm, width: 0.08cm))
    content((4.28, 1.3), [$l$], anchor: "west")
  })
]

// Câu 9: Thanh quét và định luật bảo toàn năng lượng (thêm kích thước l, nhãn m, tách rõ nhãn)
#let hinh-tcd-09() = scale(82%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Hai ray nối điện trở R
    line((0.5, 0.35), (0.5, 0.9), stroke: 1.1pt + ink)
    line((0.5, 1.6), (0.5, 2.15), stroke: 1.1pt + ink)
    rect((0.32, 0.9), (0.68, 1.6), fill: rgb("#fff7ed"), stroke: 0.9pt + col-orange)
    content((0.5, 1.25), text(size: 8pt)[$R$])
    line((0.5, 2.15), (4.35, 2.15), stroke: 1.1pt + ink)
    line((0.5, 0.35), (4.35, 0.35), stroke: 1.1pt + ink)

    // Từ trường B (dấu ×)
    for x in (1.15, 1.75, 3.65) {
      for y in (0.75, 1.75) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((1.15, 1.25), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN khối lượng m
    rect((2.25, 0.18), (2.45, 2.32), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.35, 2.52), [$M$])
    content((2.35, -0.02), [$N$])
    content((2.10, 1.25), text(size: 8pt)[$m$], anchor: "east")

    // Lực kéo F và vận tốc v sang phải
    line((2.45, 1.54), (3.32, 1.54), stroke: 1.05pt + col-orange, mark: mui(col-orange))
    content((2.88, 1.76), text(fill: col-orange)[$arrow(F)$])
    line((2.45, 0.98), (3.22, 0.98), stroke: 0.95pt + col-blue, mark: mui(col-blue))
    content((2.84, 0.76), text(fill: col-blue)[$arrow(v)$])

    // Kích thước khoảng cách l
    line((4.12, 0.35), (4.12, 2.15), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.11cm, width: 0.08cm))
    content((4.28, 1.25), [$l$], anchor: "west")
  })
]

// Câu 10: Thanh quét gắn lò xo – dao động tắt dần (ray liền tới gối cách điện bên trái, tách rõ m, B, l, x0)
#let hinh-tcd-10() = scale(78%, reflow: true)[
  #set text(font: "Times New Roman", size: 8.5pt)
  #canvas(length: 1cm, {
    import draw: *
    // Vách cố định bên trái và hai gối đỡ cách điện cho hai ray
    line((0.25, 0.15), (0.25, 2.35), stroke: 1.3pt + ink)
    for y in (0.3, 0.6, 0.9, 1.2, 1.5, 1.8, 2.1, 2.3) {
      line((0.25, y), (0.12, y - 0.12), stroke: 0.5pt + ink)
    }
    rect((0.25, 2.06), (0.42, 2.24), fill: rgb("#e2e8f0"), stroke: 0.7pt + ink)
    rect((0.25, 0.26), (0.42, 0.44), fill: rgb("#e2e8f0"), stroke: 0.7pt + ink)

    // Hai ray song song từ gối cách điện tới điện trở R ở đầu phải
    line((0.42, 2.15), (4.72, 2.15), stroke: 1.1pt + ink)
    line((0.42, 0.35), (4.72, 0.35), stroke: 1.1pt + ink)
    line((4.72, 0.35), (4.72, 0.9), stroke: 1.1pt + ink)
    line((4.72, 1.6), (4.72, 2.15), stroke: 1.1pt + ink)
    rect((4.54, 0.9), (4.90, 1.6), fill: white, stroke: 0.9pt + ink)
    content((4.72, 1.25), text(size: 8pt)[$R$])

    // Lò xo k gắn từ vách cố định đến thanh MN
    ve-lo-xo-ngang(0.25, 2.70, 1.25)
    content((1.22, 1.56), text(size: 8.5pt)[$k$])

    // Vị trí cân bằng O (nét đứt)
    line((2.05, -0.34), (2.05, 2.40), stroke: dash-line)
    content((2.05, 2.58), text(size: 8pt, fill: col-gray)[$O$])

    // Từ trường B (dấu ×) đặt xa lò xo
    for x in (1.55, 3.62) {
      for y in (0.68, 1.82) {
        content((x, y), text(fill: red-b, size: 8.5pt)[#sym.times])
      }
    }
    content((3.62, 1.25), text(fill: red-b, size: 9pt)[$arrow(B)$])

    // Thanh MN kéo lệch sang phải một đoạn x0
    rect((2.70, 0.18), (2.90, 2.32), fill: rgb("#cbd5e1"), stroke: 0.9pt + ink)
    content((2.80, 2.54), [$M$])
    content((3.04, 0.02), [$N$], anchor: "west")
    content((3.02, 1.72), text(size: 8pt)[$m$], anchor: "west")

    // Kích thước x0 đặt bên dưới ray để không chồng lên lò xo
    line((2.80, 0.18), (2.80, -0.34), stroke: dash-line)
    line((2.05, -0.22), (2.80, -0.22), stroke: 0.7pt + col-blue, mark: (start: "stealth", end: "stealth", fill: col-blue, length: 0.11cm, width: 0.08cm))
    content((2.42, -0.44), text(size: 8pt, fill: col-blue)[$x_0$])

    // Kích thước khoảng cách l
    line((4.18, 0.35), (4.18, 2.15), stroke: 0.6pt + col-gray, mark: (start: "stealth", end: "stealth", fill: col-gray, length: 0.10cm, width: 0.07cm))
    content((4.30, 1.25), [$l$], anchor: "west")
  })
]

#sbt-bai(
  num: "2",
  title: "Bài tập Đúng / Sai: Thanh dẫn chuyển động trong từ trường",
  subtitle: "Trắc nghiệm Đúng / Sai (10 câu — 40 lệnh hỏi)",
)

= Bài tập thí nghiệm thanh dẫn chuyển động trong từ trường
#sbt-instructions[Xác định mỗi phát biểu a), b), c), d) là đúng hay sai.]

// Câu 1
#vp-question(
  [
    *Thí nghiệm thanh quét cơ bản.* Hai thanh ray dẫn điện song song, cách nhau $l = 30 thin "cm"$, đặt nằm ngang trong vùng từ trường đều $B = "0,4" thin "T"$ hướng thẳng đứng xuống dưới. Thanh kim loại $M N$ trượt trên hai ray, nối với điện trở $R = "1,2" thin Omega$. Kéo thanh $M N$ chuyển động đều sang phải với $v = 2 thin "m/s"$. Bỏ qua điện trở thanh ray và thanh $M N$.
  ],
  type: "tf",
  image: hinh-tcd-01(),
  image-side: "right",
  image-ratio: 0.42,
  statements: (
    [Suất điện động cảm ứng xuất hiện trong thanh $M N$ có độ lớn $"0,24" thin "V"$.],
    [Để kiểm chứng chiều dòng điện cảm ứng phù hợp với định luật Lenz, ta có thể đổi chiều chuyển động của thanh và quan sát chiều lệch của kim điện kế; nếu kim lệch ngược lại thì kết quả phù hợp với dự đoán của định luật Lenz.],
    [Nếu giữ nguyên vận tốc nhưng tăng khoảng cách hai ray lên gấp đôi, công suất tỏa nhiệt trên điện trở tăng gấp $4$ lần.],
    [Để chứng minh rằng lực từ tác dụng lên thanh ngược chiều chuyển động, ta chỉ cần đo độ lớn lực kéo khi thanh chuyển động đều rồi so sánh với tính toán lý thuyết; kết quả trùng khớp chứng tỏ chiều lực từ ngược chiều chuyển động.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* $epsilon.alt = B l v = "0,4" times "0,3" times 2 = "0,24" thin "V"$.
    - *b) Đúng:* Đổi chiều chuyển động làm đổi chiều biến thiên từ thông nên đổi chiều dòng cảm ứng và đổi chiều kim điện kế.
    - *c) Đúng:* $epsilon.alt prop l$, $P = frac(epsilon.alt^2, R) prop l^2$ nên khi $l$ tăng gấp đôi thì $P$ tăng gấp $4$ lần.
    - *d) Sai:* Đo độ lớn lực kéo không xác định được chiều lực từ; muốn xác định chiều phải quan sát thanh bị hãm lại khi thả không kéo hoặc dùng lực kế có dấu.
  ],
)

// Câu 2
#vp-question(
  [
    *Thí nghiệm thanh quét với nguồn điện có sẵn.* Hai thanh ray song song cách nhau $l = 20 thin "cm"$ đặt nằm ngang trong từ trường đều $B = "0,5" thin "T"$ thẳng đứng. Thanh $M N$ khối lượng $m = 10 thin "g"$ trượt không ma sát trên ray. Mạch nối với nguồn $E_0 = 6 thin "V"$, điện trở trong $r = "0,5" thin Omega$ và điện trở $R = "2,5" thin Omega$ mắc nối tiếp. Đóng khóa $K$, thanh bắt đầu chuyển động.
  ],
  type: "tf",
  image: hinh-tcd-02(),
  image-side: "right",
  image-ratio: 0.42,
  statements: (
    [Ngay khi đóng khóa $K$, lực từ tác dụng lên thanh có độ lớn $"0,2" thin "N"$.],
    [Thanh $M N$ sẽ chuyển động nhanh dần đều vì lực từ không đổi trong suốt quá trình.],
    [Khi thanh đạt vận tốc ổn định, suất điện động cảm ứng trong thanh cân bằng với suất điện động của nguồn và dòng điện trong mạch bằng không.],
    [Nếu thay nguồn điện bằng một điện trở $R_0$ và kéo thanh chuyển động đều với vận tốc $v$, công suất cơ học cần thiết tỉ lệ nghịch với điện trở toàn mạch.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - *a) Đúng:* Ngay lúc đầu thanh đứng yên ($epsilon.alt_c = 0$): $I_0 = frac(E_0, R + r) = frac(6, "2,5" + "0,5") = 2 thin "A" arrow.r.double F = B I_0 l = "0,5" times 2 times "0,2" = "0,2" thin "N"$.
    - *b) Sai:* Khi thanh chuyển động, suất điện động cảm ứng $epsilon.alt_c$ ngược chiều nguồn $E_0$ làm cường độ dòng điện $I$ giảm, kéo theo lực từ $F$ giảm và gia tốc giảm, không phải nhanh dần đều.
    - *c) Đúng:* Khi đạt vận tốc cực đại ổn định $v_max$: $epsilon.alt_c = E_0 arrow.r.double I = 0$.
    - *d) Đúng:* $P = F v = frac(B^2 l^2 v^2, R_0 + R) prop frac(1, R_"tổng")$.
  ],
)

// Câu 3
#vp-question(
  [
    *Thí nghiệm thanh rơi trong từ trường (vận tốc giới hạn).* Một thanh kim loại $M N$ khối lượng $m$, chiều dài $l$, điện trở $R$, được thả rơi thẳng đứng trong từ trường đều $B$ nằm ngang, vuông góc với thanh. Hai đầu thanh nối với nhau qua chính điện trở $R$. Bỏ qua lực cản không khí.
  ],
  type: "tf",
  image: hinh-tcd-03(),
  image-side: "right",
  image-ratio: 0.40,
  statements: (
    [Trong quá trình rơi, thanh đạt vận tốc giới hạn khi lực từ cân bằng với trọng lực.],
    [Vận tốc giới hạn được xác định bởi $v = frac(m g R, B^2 l^2)$.],
    [Để kiểm chứng sự phụ thuộc của vận tốc giới hạn vào từ trường, ta có thể thay đổi $B$ (thay nam châm) và đo thời gian thanh rơi qua hai vạch chia cách nhau một khoảng cố định; nếu thời gian tăng khi $B$ tăng thì phù hợp với dự đoán lý thuyết.],
    [Nếu thay thanh có điện trở lớn hơn (cùng kích thước, khối lượng), vận tốc giới hạn sẽ giảm.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* Khi tốc độ tăng, lực từ hướng lên tăng dần đến khi $F_t = P = m g$ thì thanh rơi đều với vận tốc giới hạn.
    - *b) Đúng:* Từ cân bằng $m g = frac(B^2 l^2 v, R) arrow.r.double v = frac(m g R, B^2 l^2)$.
    - *c) Đúng:* Khi $B$ tăng thì vận tốc giới hạn giảm, nên thời gian rơi qua hai vạch cố định sẽ tăng.
    - *d) Sai:* Vì $v prop R$ nên khi điện trở $R$ tăng thì vận tốc giới hạn $v$ tăng, không giảm.
  ],
)

// Câu 4
#vp-question(
  [
    *Thí nghiệm thanh quét trên mặt phẳng nghiêng.* Hai thanh ray song song cách nhau $l = "0,5" thin "m"$, đặt nghiêng góc $alpha = 30^degree$ so với mặt phẳng ngang. Từ trường đều $B = "0,2" thin "T"$ hướng thẳng đứng lên trên. Thanh $M N$ khối lượng $m = 100 thin "g"$ trượt không ma sát trên ray, nối với điện trở $R = "0,4" thin Omega$. Lấy $g = 10 thin "m/s"^2$. Thả thanh không vận tốc đầu.
  ],
  type: "tf",
  image: hinh-tcd-04(),
  image-side: "right",
  image-ratio: 0.42,
  statements: (
    [Thanh trượt xuống dọc theo ray và trong mạch xuất hiện dòng điện cảm ứng.],
    [Thành phần trọng lực kéo thanh xuống dọc theo ray có độ lớn $"0,5" thin "N"$.],
    [Khi thanh đạt vận tốc không đổi, lực từ tác dụng lên thanh có thành phần dọc theo ray bằng $"0,5" thin "N"$ và hướng lên trên dọc theo ray.],
    [Vận tốc không đổi của thanh được tính bởi $v = frac(m g R sin alpha, B^2 l^2 cos^2 alpha)$.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "Đ"),
  sol: [
    - *a) Đúng:* Khi thanh trượt xuống, từ thông qua mạch biến thiên nên xuất hiện dòng điện cảm ứng.
    - *b) Đúng:* $P_x = m g sin alpha = "0,1" times 10 times sin 30^degree = "0,5" thin "N"$.
    - *c) Đúng:* Khi chuyển động thẳng đều, tổng lực dọc theo ray bằng $0$ nên thành phần lực từ dọc ray hướng lên trên và cân bằng với $P_x = "0,5" thin "N"$.
    - *d) Đúng:* Từ thông thay đổi theo diện tích chiếu vuông góc: $epsilon.alt = B l v cos alpha$, $I = frac(epsilon.alt, R)$, lực từ $arrow(F)_t$ nằm ngang có độ lớn $F_t = B I l$, thành phần dọc ray là $F_t cos alpha$. Cân bằng: $m g sin alpha = F_t cos alpha = frac(B^2 l^2 v cos^2 alpha, R) arrow.r.double v = frac(m g R sin alpha, B^2 l^2 cos^2 alpha)$.
  ],
)

// Câu 5
#vp-question(
  [
    *Thí nghiệm đo lực từ bằng lực kế.* Một thanh dẫn $A B$ được treo vào lực kế nhạy (độ chia nhỏ nhất $"0,01" thin "N"$). Thanh nằm ngang trong từ trường đều của nam châm điện, vuông góc với đường sức từ. Hai đầu thanh nối với nguồn qua biến trở. Khi chưa có dòng điện, lực kế chỉ $"0,20" thin "N"$. Khi cho dòng $I = "0,5" thin "A"$ chạy qua, lực kế chỉ $"0,15" thin "N"$.
  ],
  type: "tf",
  image: hinh-tcd-05(),
  image-side: "right",
  image-ratio: 0.40,
  statements: (
    [Lực từ tác dụng lên thanh có độ lớn $"0,05" thin "N"$ và hướng thẳng đứng lên trên.],
    [Để xác định chiều lực từ, ta có thể đảo chiều dòng điện và quan sát số chỉ lực kế; nếu số chỉ tăng lên (lớn hơn $"0,20" thin "N"$) thì lực từ đã đổi chiều. Đây là thao tác kiểm chứng chiều lực từ.],
    [Nếu tăng cường độ dòng điện lên $1 thin "A"$ (giữ nguyên từ trường và chiều dài thanh), số chỉ lực kế sẽ là $"0,10" thin "N"$.],
    [Thí nghiệm này chứng minh rằng lực từ tỉ lệ nghịch với cường độ dòng điện.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* Độ giảm số chỉ lực kế là $Delta F = "0,20" - "0,15" = "0,05" thin "N"$, chứng tỏ lực từ hướng thẳng đứng lên trên đỡ bớt thanh.
    - *b) Đúng:* Đảo chiều dòng điện làm lực từ hướng xuống nên số chỉ lực kế trở thành $P + F_t > "0,20" thin "N"$.
    - *c) Đúng:* $F = B I l prop I arrow.r.double$ khi $I$ tăng gấp đôi lên $1 thin "A"$ thì $F = "0,10" thin "N" arrow.r.double$ lực kế chỉ $"0,20" - "0,10" = "0,10" thin "N"$.
    - *d) Sai:* Lực từ tỉ lệ thuận với $I$ ($F prop I$), đồng thời một phép đo đơn lẻ chỉ kiểm chứng chứ không chứng minh được quy luật vật lí.
  ],
)

// Câu 6
#vp-question(
  [
    *Thí nghiệm thanh quét với tụ điện.* Hai thanh ray song song cách nhau $l = "0,4" thin "m"$ đặt nằm ngang trong từ trường đều $B = "0,5" thin "T"$ thẳng đứng. Thanh $M N$ khối lượng $m = 20 thin "g"$ trượt không ma sát trên ray. Mạch gồm tụ điện $C = 10 thin mu"F"$ mắc nối tiếp với thanh. Kéo thanh chuyển động đều với $v = "0,5" thin "m/s"$.
  ],
  type: "tf",
  image: hinh-tcd-06(),
  image-side: "right",
  image-ratio: 0.42,
  statements: (
    [Suất điện động cảm ứng trong thanh là $"0,1" thin "V"$ và tụ được tích điện đến hiệu điện thế $"0,1" thin "V"$.],
    [Điện tích trên tụ là $10^(-6) thin "C"$.],
    [Nếu thanh chuyển động nhanh dần đều với gia tốc $a$, cường độ dòng điện trong mạch là $I = C B l a$ và không đổi trong suốt quá trình.],
    [Khi thanh chuyển động đều, công suất cơ học cần thiết để kéo thanh tỉ lệ với bình phương vận tốc vì có dòng điện cảm ứng chạy qua mạch.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* $epsilon.alt = B l v = "0,5" times "0,4" times "0,5" = "0,1" thin "V"$.
    - *b) Đúng:* $Q = C U = 10 dot 10^(-6) times "0,1" = 10^(-6) thin "C"$.
    - *c) Đúng:* $Q = C B l v arrow.r.double I = frac(d Q, d t) = C B l frac(d v, d t) = C B l a$ (hằng số khi $a$ không đổi).
    - *d) Sai:* Khi thanh chuyển động đều, $v$ không đổi nên $Q$ không đổi $arrow.r.double I = 0$, không có lực từ tác dụng lên thanh nên không cần công suất cơ học để kéo thanh (do bỏ qua ma sát).
  ],
)

// Câu 7
#vp-question(
  [
    *Thí nghiệm thanh quét có ma sát – cảm biến lực.* Hai thanh ray song song cách nhau $l = 25 thin "cm"$ đặt nằm ngang trong từ trường đều $B = "0,8" thin "T"$ thẳng đứng. Thanh $M N$ khối lượng $m = 50 thin "g"$ trượt trên ray với hệ số ma sát $mu = "0,1"$. Mạch nối với điện trở $R = "0,5" thin Omega$. Lấy $g = 10 thin "m/s"^2$. Kéo thanh chuyển động đều với $v = 2 thin "m/s"$. Dùng cảm biến lực ghi lại lực kéo.
  ],
  type: "tf",
  image: hinh-tcd-07(),
  image-side: "right",
  image-ratio: 0.44,
  statements: (
    [Lực từ tác dụng lên thanh có độ lớn $"0,32" thin "N"$.],
    [Lực kéo cần thiết để thanh chuyển động đều là $"0,16" thin "N"$.],
    [Để kiểm chứng mối quan hệ $F_t prop v$, ta giữ nguyên $B$, $l$, $R$, thay đổi $v$, đo lực kéo ở mỗi vận tốc; sau đó trừ đi lực ma sát (đo được khi không có từ trường) để suy ra $F_t$. Đây là phương pháp kiểm chứng gián tiếp.],
    [Nếu ngắt mạch điện (hở mạch), lực kéo cần thiết để thanh chuyển động đều sẽ giảm đi vì không còn lực từ.],
  ),
  ans-tf: ("S", "S", "Đ", "Đ"),
  sol: [
    - *a) Sai:* $epsilon.alt = "0,8" times "0,25" times 2 = "0,4" thin "V"$; $I = frac("0,4", "0,5") = "0,8" thin "A"$; $F_t = B I l = "0,8" times "0,8" times "0,25" = "0,16" thin "N" eq.not "0,32" thin "N"$.
    - *b) Sai:* Lực ma sát $F_"ms" = mu m g = "0,1" times "0,05" times 10 = "0,05" thin "N" arrow.r.double F_"kéo" = F_t + F_"ms" = "0,16" + "0,05" = "0,21" thin "N" eq.not "0,16" thin "N"$.
    - *c) Đúng:* Từ đo lực kéo toàn phần trừ đi lực ma sát nền là phép xác định gián tiếp lực từ $F_t$.
    - *d) Đúng:* Khi hở mạch thì $I = 0 arrow.r.double F_t = 0$, chỉ cần lực kéo thắng ma sát bằng $"0,05" thin "N"$.
  ],
)

// Câu 8
#vp-question(
  [
    *Thí nghiệm thanh quét với nam châm điện (thay đổi $B$).* Hai thanh ray song song cách nhau $l = "0,3" thin "m"$ đặt nằm ngang. Nam châm điện tạo từ trường đều $B$ vuông góc với mặt phẳng ray. Thanh $M N$ nối với điện trở $R = 2 thin Omega$. Kéo thanh chuyển động đều với $v = "1,5" thin "m/s"$. Thay đổi dòng điện qua nam châm điện để thay đổi $B$, đo lực kéo cần thiết (bỏ qua ma sát).
  ],
  type: "tf",
  image: hinh-tcd-08(),
  image-side: "right",
  image-ratio: 0.42,
  statements: (
    [Khi $B = "0,2" thin "T"$, lực kéo cần thiết là $"2,7" thin "mN"$.],
    [Khi tăng $B$ lên gấp đôi, lực kéo cần thiết tăng gấp $4$ lần.],
    [Đồ thị biểu diễn sự phụ thuộc của lực kéo vào $B$ là một đường thẳng đi qua gốc tọa độ.],
    [Để chứng minh $F prop B^2$, ta đo $F$ tại nhiều giá trị $B$ khác nhau và vẽ đồ thị $F$ theo $B^2$; nếu đồ thị là đường thẳng đi qua gốc tọa độ thì kết quả phù hợp với dự đoán lý thuyết. Thao tác này gọi là kiểm chứng định lượng hệ thức.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [
    Ta có $F = frac(B^2 l^2 v, R) = frac("0,3"^2 times "1,5", 2) B^2 = "0,0675" B^2$.
    - *a) Đúng:* Với $B = "0,2" thin "T"$: $F = "0,0675" times "0,2"^2 = "2,7" dot 10^(-3) thin "N" = "2,7" thin "mN"$.
    - *b) Đúng:* Vì $F prop B^2$ nên khi $B$ tăng gấp đôi thì $F$ tăng gấp $4$ lần.
    - *c) Sai:* Đồ thị $F$ theo $B$ là đường parabol, không phải đường thẳng.
    - *d) Đúng:* Tuyến tính hóa bằng cách vẽ $F$ theo $B^2$ giúp kiểm chứng định lượng sự phụ thuộc bậc hai.
  ],
)

// Câu 9
#vp-question(
  [
    *Thí nghiệm thanh quét và định luật bảo toàn năng lượng.* Hai thanh ray song song cách nhau $l = "0,5" thin "m"$ đặt nằm ngang trong từ trường đều $B = "0,4" thin "T"$ thẳng đứng. Thanh $M N$ khối lượng $m = "0,1" thin "kg"$, điện trở toàn mạch $R = "0,8" thin Omega$. Kéo thanh chuyển động đều với $v = 1 thin "m/s"$ bằng một lực không đổi. Bỏ qua ma sát.
  ],
  type: "tf",
  image: hinh-tcd-09(),
  image-side: "right",
  image-ratio: 0.42,
  statements: (
    [Công suất tỏa nhiệt trên điện trở là $"0,04" thin "W"$.],
    [Công suất cơ học của lực kéo là $"0,05" thin "W"$ và bằng công suất tỏa nhiệt trên điện trở.],
    [Nếu kéo thanh với vận tốc $2 thin "m/s"$, công suất tỏa nhiệt tăng gấp đôi.],
    [Thí nghiệm này có thể dùng để kiểm chứng định luật bảo toàn và chuyển hóa năng lượng: đo đồng thời công suất cơ học đưa vào và nhiệt lượng tỏa ra trên điện trở trong cùng một khoảng thời gian, rồi so sánh hai giá trị thu được.],
  ),
  ans-tf: ("S", "Đ", "S", "Đ"),
  sol: [
    - *a) Sai:* $epsilon.alt = B l v = "0,4" times "0,5" times 1 = "0,2" thin "V" arrow.r.double P_"nhiệt" = frac(epsilon.alt^2, R) = frac("0,2"^2, "0,8") = "0,05" thin "W" eq.not "0,04" thin "W"$.
    - *b) Đúng:* Lực kéo $F = frac(B^2 l^2 v, R) = "0,05" thin "N" arrow.r.double P_"cơ" = F v = "0,05" thin "W" = P_"nhiệt"$.
    - *c) Sai:* Vì $P = frac(B^2 l^2 v^2, R) prop v^2$, khi $v$ tăng gấp đôi thì công suất tỏa nhiệt tăng gấp $4$ lần.
    - *d) Đúng:* Đây là thí nghiệm điển hình kiểm chứng sự chuyển hóa công cơ học thành nhiệt năng theo định luật bảo toàn năng lượng.
  ],
)

// Câu 10
#vp-question(
  [
    *Thí nghiệm thanh quét gắn lò xo – dao động tắt dần.* Hai thanh ray song song cách nhau $l = "0,2" thin "m"$ đặt nằm ngang trong từ trường đều $B = "0,5" thin "T"$ thẳng đứng. Thanh $M N$ khối lượng $m = 10 thin "g"$ trượt không ma sát trên ray. Một đầu thanh gắn với lò xo có độ cứng $k = 10 thin "N/m"$ (lò xo song song với ray). Mạch điện có điện trở $R = "0,5" thin Omega$. Kéo thanh lệch khỏi vị trí cân bằng $x_0 = 5 thin "cm"$ rồi thả nhẹ.
  ],
  type: "tf",
  image: hinh-tcd-10(),
  image-side: "right",
  image-ratio: 0.44,
  statements: (
    [Khi thanh dao động, trong mạch xuất hiện dòng điện cảm ứng xoay chiều.],
    [Dao động của thanh là dao động tắt dần vì có sự chuyển hóa cơ năng thành điện năng (nhiệt) trên điện trở.],
    [Để kiểm chứng vai trò của lực từ trong việc gây tắt dần, ta so sánh thời gian tắt dao động trong hai trường hợp: có từ trường và không có từ trường ($B = 0$). Nếu dao động tắt nhanh hơn khi có từ trường thì phù hợp với dự đoán.],
    [Nếu tăng điện trở mạch lên $R = 2 thin Omega$, dao động sẽ tắt dần nhanh hơn vì cường độ dòng điện cảm ứng tăng.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* Vận tốc của thanh đổi chiều tuần hoàn nên suất điện động cảm ứng và dòng điện cảm ứng đổi chiều liên tục (dòng xoay chiều).
    - *b) Đúng:* Lực từ luôn ngược chiều chuyển động làm tiêu hao cơ năng thành nhiệt năng trên $R$, khiến dao động tắt dần.
    - *c) Đúng:* Đây là phép đối chứng giữa hai trường hợp $B eq.not 0$ và $B = 0$ để xác nhận vai trò hãm của lực từ.
    - *d) Sai:* Khi $R$ tăng, cường độ dòng điện $I = frac(B l v, R)$ giảm nên lực từ $F_t = B I l$ giảm, làm dao động tắt dần *chậm hơn* (không phải nhanh hơn).
  ],
)

#if co-loi-giai [
  #block(breakable: false)[
    #v(14pt)
    = Bảng đáp án tổng hợp (10 câu lớn — 40 lệnh hỏi)

    #align(center)[
      #text(size: 10.5pt)[
        #table(
          columns: (32pt, 20pt, 20pt, 20pt, 20pt, 10pt, 32pt, 20pt, 20pt, 20pt, 20pt),
          align: center + horizon,
          stroke: 0.5pt + rgb("#cbd5e1"),
          fill: (col, row) => if row == 0 { rgb("#e0f2fe") } else if col == 5 { rgb("#f1f5f9") } else { none },
          [*Câu*], [*a*], [*b*], [*c*], [*d*], [], [*Câu*], [*a*], [*b*], [*c*], [*d*],
          [*1*], [Đ], [Đ], [Đ], [S], [], [*6*], [Đ], [Đ], [Đ], [S],
          [*2*], [Đ], [S], [Đ], [Đ], [], [*7*], [S], [S], [Đ], [Đ],
          [*3*], [Đ], [Đ], [Đ], [S], [], [*8*], [Đ], [Đ], [S], [Đ],
          [*4*], [Đ], [Đ], [Đ], [Đ], [], [*9*], [S], [Đ], [S], [Đ],
          [*5*], [Đ], [Đ], [Đ], [S], [], [*10*], [Đ], [Đ], [Đ], [S],
        )
      ]
    ]
  ]
]
