#import "../../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . du-an/tai-lieu-hsg/tinh-dien.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/tinh-dien.typ (bản đề bài cho học sinh)
#let hien-loi-giai = sys.inputs.at("loi-giai", default: "co") != "khong"

#let hsg-page = (
  paper: "a4",
  font: "Times New Roman",
  font-size: 11.5pt,
  margin: (x: 19mm, top: 22mm, bottom: 20mm),
  leading: 0.78em,
  header-ascent: 10pt,
  footer-descent: 10pt,
  theme-preset: "ocean",
  hierarchy: "standalone",
  heading-theme: vp-heading-theme-modern.with(
    font: "Arial",
    paragraph-indent: 0pt,
    numbering: none,
  ),
)

#let hsg-questions = (
  show-solutions: false,
  show-answers: false,
  show-levels: false,
  show-sources: false,
  q-spacing: 11pt,
  stem-spacing: 6pt,
)

#let hsg-header = vp-header(
  left-text: "BỒI DƯỠNG HSG VẬT LÝ",
  center-text: "CHUYÊN ĐỀ: TĨNH ĐIỆN HỌC",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Bồi dưỡng HSG Vật lý — Tĩnh điện học",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Tĩnh điện học — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Tĩnh điện học — Bồi dưỡng Học sinh giỏi Vật lý",
  author: "Vietphys",
)
#set par(justify: true, spacing: 0.95em)
#set list(spacing: 0.75em)
#set enum(spacing: 0.75em)
#show figure: set block(breakable: false)

// Hiển thị tích phân và phân thức trong dòng ở dạng đầy đủ chiều cao (display style)
#show math.equation.where(block: false): math.display

// ============================================================================
// BỘ HÌNH VẼ CETZ — PHẦN I (LÝ THUYẾT)
// Quy ước: x sang phải, y lên trên. Không đặt tên biến trùng ký hiệu toán (alpha, phi, theta, dot...).
// ============================================================================

// Hình 1: vòng tích điện đều (nhìn nghiêng), điểm M trên trục: các thành phần ngang triệt tiêu từng cặp.
#let hinh-vong() = vp-canvas(length: 1.34cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let R = 1.5
  draw.line((0, -0.9), (0, 3.4), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dash-dotted"))
  draw.circle(O, radius: (R, 0.42), stroke: 1.6pt + colors.red)
  for a in (0deg, 60deg, 120deg, 180deg, 240deg, 300deg) {
    let p = (R * calc.cos(a), 0.42 * calc.sin(a))
    draw.content(p, text(fill: colors.red, size: 7pt, weight: "bold")[+])
  }
  let M = (0, 2.2)
  let A = (R, 0)
  let B = (-R, 0)
  draw.line(A, M, stroke: 0.6pt + luma(40%))
  draw.line(B, M, stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dotted"))
  let u1 = unit(A, M)
  let u2 = unit(B, M)
  vector(M, add(M, u1, s: 1.0), label: $d bold(E)$, kind: "efield", width: 1.2pt, pos: "west")
  vector(M, add(M, u2, s: 1.0), label: $d bold(E)'$, kind: "efield", width: 1.0pt, faded: true, pos: "east")
  vector(M, add(M, (0, 1.0)), label: $bold(E)$, kind: "efield", width: 1.4pt, pos: "north")
  dot(M, label: $M$, pos: "east")
  dot(O, label: $O$, pos: "south-west")
  draw.line(O, A, stroke: 0.5pt + luma(35%))
  tag-segment(O, A, $R$, offset: -0.18)
  dimension((0, 0), (0, 2.2), $z$, offset: -0.35)
  tag-segment(A, M, $r$, offset: -0.2)
})

// Hình 2: ba mặt Gauss: (a) cầu quanh quả cầu tích điện; (b) trụ quanh dây dài; (c) hộp dẹt xuyên qua mặt phẳng.
#let hinh-gauss() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  // (a)
  let C = (0, 0)
  draw.circle(C, radius: 0.7, fill: fills.red, stroke: 0.8pt + colors.red)
  draw.circle(C, radius: 1.35, stroke: (paint: colors.blue, thickness: 0.9pt, dash: "dashed"))
  for a in (30deg, 150deg, 270deg) { vector(polar(1.35, a, origin: C), polar(1.85, a, origin: C), kind: "efield", width: 1pt) }
  draw.content((0, -2.05), text(size: 8.5pt)[(a) $4 pi r^2 E = Q slash epsilon_0$])
  // (b)
  let x0 = 3.6
  draw.line((x0, -1.5), (x0, 1.5), stroke: 2.2pt + colors.red)
  draw.circle((x0, 0.8), radius: (0.9, 0.22), stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  draw.circle((x0, -0.8), radius: (0.9, 0.22), stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  draw.line((x0 - 0.9, 0.8), (x0 - 0.9, -0.8), stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  draw.line((x0 + 0.9, 0.8), (x0 + 0.9, -0.8), stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  vector((x0 + 0.9, 0), (x0 + 1.45, 0), kind: "efield", width: 1pt)
  vector((x0 - 0.9, 0), (x0 - 1.45, 0), kind: "efield", width: 1pt)
  draw.content((x0, -2.05), text(size: 8.5pt)[(b) $2 pi r ell E = lambda ell slash epsilon_0$])
  // (c)
  let x1 = 7.2
  draw.line((x1 - 1.4, -1.0), (x1 + 0.6, -1.0), (x1 + 1.4, 1.0), (x1 - 0.6, 1.0), close: true, fill: fills.red, stroke: 0.6pt + colors.red)
  draw.rect((x1 - 0.35, -0.75), (x1 + 0.35, 0.75), stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  vector((x1, 0.75), (x1, 1.35), kind: "efield", width: 1pt)
  vector((x1, -0.75), (x1, -1.35), kind: "efield", width: 1pt)
  draw.content((x1, -2.05), text(size: 8.5pt)[(c) $2 E S = sigma S slash epsilon_0$])
})

// Hình 3: cường độ điện trường và điện thế của quả cầu đặc tích điện đều (bán kính R).
#let hinh-qua-cau-ev() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.3
  // E(r)
  axes(origin: (0, 0), x: (0, 4.4), y: (0, 2.2), x-label: $r$, y-label: $E$, origin-label: $O$)
  draw.line((0, 0), (R, 1.6), stroke: 1.3pt + colors.orange)
  plot(r => 1.6 * R * R / (r * r), domain: (R, 4.2), samples: 60, stroke: 1.3pt + colors.orange)
  draw.line((R, 0), (R, 1.6), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dotted"))
  tag((R, 0), $R$, pos: "south", gap: 0.08)
  draw.content((0.45, 1.3), text(size: 8pt)[$prop r$])
  draw.content((2.7, 0.85), text(size: 8pt)[$prop 1 slash r^2$])
  // V(r)
  let O2 = (5.6, 0)
  axes(origin: O2, x: (0, 4.4), y: (0, 2.2), x-label: $r$, y-label: $V$, origin-label: $O$)
  let V0 = 1.3
  plot(r => V0 * (3 - r * r / (R * R)) / 2, domain: (0, R), origin: O2, samples: 40, stroke: 1.3pt + colors.blue)
  plot(r => V0 * R / r, domain: (R, 4.2), origin: O2, samples: 60, stroke: 1.3pt + colors.blue)
  draw.line(add(O2, (R, 0)), add(O2, (R, V0)), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dotted"))
  tag(add(O2, (R, 0)), $R$, pos: "south", gap: 0.08)
  tag(add(O2, (0, 1.5 * V0)), $frac(3, 2) V_R$, pos: "west", gap: 0.08)
  tag(add(O2, (0, V0)), $V_R$, pos: "west", gap: 0.08)
  draw.line(O2, add(O2, (0, V0)), stroke: none)
  draw.line(add(O2, (0, V0)), add(O2, (R, V0)), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dotted"))
})

// Hình 4: đường sức của lưỡng cực điện (q ở trên, -q ở dưới), mômen lưỡng cực p hướng từ -q đến +q.
#let hinh-luong-cuc() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let cuc = (((0, 0.55), 1), ((0, -0.55), -1))
  let huong(p) = {
    let (ex, ey) = (0, 0)
    for (c, q) in cuc {
      let (dx, dy) = (p.at(0) - c.at(0), p.at(1) - c.at(1))
      let r3 = calc.pow(dx * dx + dy * dy, 1.5)
      ex += q * dx / r3
      ey += q * dy / r3
    }
    let l = calc.sqrt(ex * ex + ey * ey)
    (ex / l, ey / l)
  }
  let ngoai(p) = calc.abs(p.at(0)) > 2.3 or calc.abs(p.at(1)) > 2.2
  let do-tim(p0, s, dich) = {
    let h = 0.025
    let p = p0
    let pts = (p,)
    let bien = false
    for i in range(900) {
      let u = huong(p)
      let v = huong((p.at(0) + s * u.at(0) * h / 2, p.at(1) + s * u.at(1) * h / 2))
      p = (p.at(0) + s * v.at(0) * h, p.at(1) + s * v.at(1) * h)
      pts.push(p)
      if ngoai(p) { bien = true; break }
      if cuc.any(((c, q)) => q == dich and dist(p, c) < 0.15) { break }
    }
    (pts, bien)
  }
  let ve(pts, nguoc) = {
    draw.line(..pts, stroke: (paint: pal.efield-line, thickness: 0.6pt, cap: "round"))
    let j = calc.min(calc.floor(pts.len() * 0.5), pts.len() - 2)
    let (a, b) = if nguoc { (pts.at(j + 1), pts.at(j)) } else { (pts.at(j), pts.at(j + 1)) }
    draw.line(a, b, stroke: 0.6pt + pal.efield-line, mark: head(pal.efield-line, size: 0.75))
  }
  let n = 14
  for (c, q) in cuc {
    for k in range(n) {
      let p0 = polar(0.18, (k + 0.5) * 360deg / n, origin: c)
      if q > 0 {
        let (pts, b) = do-tim(p0, 1, -1)
        ve(pts, false)
      } else {
        let (pts, b) = do-tim(p0, -1, 1)
        if b { ve(pts, true) }
      }
    }
  }
  charge((0, 0.55), sign: "+", radius: 0.18)
  charge((0, -0.55), sign: "-", radius: 0.18)
  vector((0.6, -0.45), (0.6, 0.45), label: $bold(p)$, color: colors.slate, width: 1.3pt, pos: "east")
})

// Hình 5: phần tử mặt vật dẫn: E = 0 bên trong, E = σ/ε0 ngay bên ngoài; lực trên phần tử do trường trung bình σ/(2ε0).
#let hinh-mat-dan() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((-2.4, -1.4), (2.4, 0), fill: luma(88%), stroke: none)
  draw.line((-2.4, 0), (2.4, 0), stroke: 1.2pt + colors.slate)
  for x in range(-5, 6) { draw.content((x * 0.42, 0.13), text(fill: colors.red, size: 7pt, weight: "bold")[+]) }
  draw.rect((-0.45, -0.55), (0.45, 0.55), stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  vector((1.4, 0.3), (1.4, 1.4), label: $E = sigma slash epsilon_0$, kind: "efield", width: 1.2pt, pos: "east")
  draw.content((1.6, -0.75), text(size: 8.5pt)[$E = 0$ (trong vật dẫn)])
  vector((-1.4, 0.3), (-1.4, 0.85), label: $frac(sigma, 2 epsilon_0)$, kind: "force", width: 1.2pt, pos: "west")
  draw.content((-1.6, 1.5), text(size: 8pt)[trường tác dụng lên phần tử])
})

// Hình 6: vỏ cầu dẫn trung hòa bao quanh điện tích q đặt lệch tâm: -q phân bố không đều ở mặt trong,
// +q phân bố đều ở mặt ngoài; trường bên ngoài như của điện tích điểm ở tâm.
#let hinh-vo-dan() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  draw.circle(O, radius: 1.6, fill: luma(80%), stroke: 0.9pt + colors.slate)
  draw.circle(O, radius: 1.15, fill: white, stroke: 0.9pt + colors.slate)
  let q = (0.5, 0.25)
  charge(q, sign: "+", radius: 0.16, label: $q$, pos: "south-east")
  // điện tích âm cảm ứng mặt trong: dày hơn ở phía gần q
  for a in range(0, 360, step: 20) {
    let ang = a * 1deg
    let p = polar(1.04, ang, origin: O)
    let gan = calc.cos(ang - 27deg)
    if gan > -0.3 or calc.rem(a, 40) == 0 { draw.content(p, text(fill: colors.blue, size: 7pt, weight: "bold")[−]) }
  }
  for a in range(0, 360, step: 30) { draw.content(polar(1.74, a * 1deg, origin: O), text(fill: colors.red, size: 7pt, weight: "bold")[+]) }
  for a in range(15, 360, step: 60) { vector(polar(1.9, a * 1deg, origin: O), polar(2.45, a * 1deg, origin: O), kind: "efield", width: 0.9pt) }
  dot(O, label: $O$, pos: "south-west")
})

// Hình 7: điện tích q cách mặt phẳng dẫn nối đất khoảng d; ảnh -q đối xứng qua mặt phẳng; đường sức vuông góc mặt dẫn.
#let hinh-anh-dien() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let d = 1.1
  draw.rect((-2.6, -2.2), (2.6, 0), fill: luma(88%), stroke: none)
  field-lines((((0, d), 1), ((0, -d), -1)), per-unit: 16, radius: 0.18, bound: 2.6, steps: 500, width: 0.6pt, draw-charges: false)
  draw.rect((-2.6, -2.25), (2.6, -0.02), fill: rgb(229, 231, 235, 85%), stroke: none)
  draw.line((-2.6, 0), (2.6, 0), stroke: 1.4pt + colors.slate)
  charge((0, d), sign: "+", radius: 0.18, label: $q$, pos: "east")
  draw.circle((0, -d), radius: 0.18, stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  draw.content((0, -d), text(fill: colors.blue, size: 8pt)[$-q$])
  draw.content((1.2, -d), text(fill: colors.blue, size: 8pt)[điện tích ảnh])
  dimension((-0.6, 0), (-0.6, d), $d$, offset: 0)
  dimension((-0.6, -d), (-0.6, 0), $d$, offset: 0)
  draw.content((-1.8, -0.35), text(size: 8pt)[$V = 0$])
})

// Hình 8: tụ phẳng (hai bản dài a, cách nhau d) có tấm điện môi ε đưa vào một đoạn x.
#let hinh-tu-dien-moi() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let a = 4.0
  let d = 1.2
  draw.rect((0, d), (a, d + 0.12), fill: luma(55%), stroke: none)
  draw.rect((0, -0.12), (a, 0), fill: luma(55%), stroke: none)
  draw.rect((-1.0, 0.02), (1.6, d - 0.02), fill: fills.amber, stroke: 0.8pt + colors.amber)
  draw.content((0.3, d / 2), $epsilon$)
  for x in (2.1, 2.7, 3.3, 3.85) { vector((x, d - 0.08), (x, 0.08), kind: "efield", width: 0.8pt) }
  for x in (0.5, 1.1) { vector((x, d - 0.08), (x, 0.08), kind: "efield", width: 0.5pt, faded: true) }
  dimension((0, -0.12), (1.6, -0.12), $x$, offset: -0.4)
  dimension((0, -0.12), (a, -0.12), $a$, offset: -0.85)
  dimension((a, 0), (a, d), $d$, offset: -0.35)
  force((-0.9, d + 0.45), (0.3, d + 0.45), label: $bold(F)_("đ")$, pos: "east")
  draw.content((4.9, d + 0.06), $+Q$)
  draw.content((4.9, -0.06), $-Q$)
})


// ---------------------------------------------------------------------------
// HÌNH VÍ DỤ
// ---------------------------------------------------------------------------

// Ví dụ 2: quả cầu tích điện đều mật độ ρ có khoang cầu lệch tâm; trường trong khoang đều, song song O O'.
#let hinh-khoang() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let O2 = (0.75, 0.2)
  draw.circle(O, radius: 1.8, fill: fills.red, stroke: 0.9pt + colors.red)
  draw.circle(O2, radius: 0.85, fill: white, stroke: 0.9pt + colors.red)
  let P = (0.55, -0.35)
  for (x, y) in ((0.35, 0.55), (0.85, 0.75), (1.05, -0.15)) {
    vector((x, y), (x + 0.42, y + 0.112), kind: "efield", width: 0.9pt)
  }
  vector(O, P, label: $bold(r)$, color: colors.slate, width: 0.9pt, at: 0.5, side: -1)
  vector(O2, P, label: $bold(r)'$, color: colors.green, width: 0.9pt, at: 0.55, side: 1)
  vector(O, O2, label: $bold(d)$, color: colors.blue, width: 1.1pt, at: 0.5, side: 1)
  dot(O, label: $O$, pos: "west")
  dot(O2, label: $O'$, pos: "north")
  dot(P, label: $P$, pos: "south")
  draw.content((-1.0, -1.0), text(size: 8.5pt)[$rho$])
})

// Ví dụ 3: vỏ cầu tích điện đều có một lỗ nhỏ; tại lỗ, E = σ/(2ε0).
#let hinh-lo-vo-cau() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let R = 1.5
  draw.arc(O, start: 96deg, stop: 444deg, radius: R, anchor: "origin", stroke: 2pt + colors.red)
  for a in range(0, 360, step: 30) {
    if a != 90 { draw.content(polar(R + 0.2, a * 1deg, origin: O), text(fill: colors.red, size: 7pt, weight: "bold")[+]) }
  }
  vector((0, R), (0, R + 0.6), label: $frac(sigma, 2 epsilon_0)$, kind: "efield", width: 1.3pt, pos: "east")
  vector(polar(R + 0.35, 30deg, origin: O), polar(R + 1.1, 30deg, origin: O), label: $frac(sigma, epsilon_0)$, kind: "efield", width: 1.1pt, pos: "east")
  draw.content((0.0, 0.0), text(size: 8.5pt)[$E = 0$])
})

// Ví dụ 4: điện tích q đặt rất sát một đỉnh, bên trong khối lập phương.
#let hinh-lap-phuong() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let a = 2.0
  let off = (0.9, 0.65)
  let F = ((0, 0), (a, 0), (a, a), (0, a))
  let B = F.map(p => add(p, off))
  draw.line(B.at(0), B.at(1), stroke: (paint: luma(50%), thickness: 0.6pt, dash: "dashed"))
  draw.line(B.at(0), B.at(3), stroke: (paint: luma(50%), thickness: 0.6pt, dash: "dashed"))
  draw.line(F.at(0), B.at(0), stroke: (paint: luma(50%), thickness: 0.6pt, dash: "dashed"))
  draw.line(..F, close: true, stroke: 0.9pt + colors.slate)
  draw.line(B.at(1), B.at(2), B.at(3), stroke: 0.9pt + colors.slate)
  for i in (1, 2, 3) { draw.line(F.at(i), B.at(i), stroke: 0.9pt + colors.slate) }
  draw.line(F.at(0), F.at(1), stroke: 0.9pt + colors.slate)
  charge((0.15, 0.15), sign: "+", radius: 0.12, label: $q$, pos: "north-east")
  dimension((0, 0), (a, 0), $a$, offset: -0.35)
})

// Ví dụ 7: hai quả cầu dẫn bán kính R1, R2 ở xa nhau, nối bằng dây dẫn mảnh.
#let hinh-hai-qua-cau() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.circle((0, 0), radius: 1.1, fill: fills.red, stroke: 0.9pt + colors.red)
  draw.circle((4.4, 0), radius: 0.4, fill: fills.red, stroke: 0.9pt + colors.red)
  draw.line((1.1, 0), (4.0, 0), stroke: 0.8pt + colors.slate)
  draw.content((0, 0), text(size: 8.5pt)[$R_1, Q_1$])
  draw.content((4.4, 0.75), text(size: 8.5pt)[$R_2, Q_2$])
  for a in range(0, 360, step: 45) { draw.content(polar(1.25, a * 1deg, origin: (0, 0)), text(fill: colors.red, size: 6.5pt, weight: "bold")[+]) }
  for a in range(0, 360, step: 45) { draw.content(polar(0.52, a * 1deg, origin: (4.4, 0)), text(fill: colors.red, size: 6.5pt, weight: "bold")[+]) }
})

// Ví dụ 9: hai bản tụ thẳng đứng nhúng vào chất lỏng điện môi; chất lỏng giữa hai bản dâng cao h.
#let hinh-chat-long() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((-1.8, 0), (2.4, 1.0), fill: fills.sky, stroke: none)
  draw.line((-1.8, 1.0), (-0.3, 1.0), stroke: 0.7pt + colors.blue)
  draw.line((0.9, 1.0), (2.4, 1.0), stroke: 0.7pt + colors.blue)
  draw.rect((-0.2, 1.0), (0.8, 2.0), fill: fills.sky, stroke: none)
  draw.line((-0.2, 2.0), (0.8, 2.0), stroke: 0.7pt + colors.blue)
  draw.rect((-0.32, 0.3), (-0.2, 3.0), fill: luma(55%), stroke: none)
  draw.rect((0.8, 0.3), (0.92, 3.0), fill: luma(55%), stroke: none)
  draw.line((-1.9, 0), (2.5, 0), stroke: 0.8pt)
  dimension((1.6, 1.0), (1.6, 2.0), $h$, offset: 0)
  draw.line((0.92, 2.0), (1.7, 2.0), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dotted"))
  dimension((-0.2, 3.25), (0.8, 3.25), $d$, offset: 0)
  draw.content((-1.2, 2.4), text(size: 8.5pt)[$U$])
  draw.content((-1.2, 0.5), text(size: 8.5pt)[$epsilon, rho$])
})

// Ví dụ 10: vỏ bán cầu tích điện đều, tâm O; trường tại O hướng ra xa vỏ (xuống).
#let hinh-ban-cau() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let R = 1.6
  draw.arc(O, start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: 2pt + colors.red)
  draw.line((-R - 0.3, 0), (R + 0.3, 0), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dash-dotted"))
  draw.line(O, (0, R + 0.4), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dash-dotted"))
  let th = 40deg
  let p = polar(R, 90deg - th, origin: O)
  draw.arc(O, start: 90deg - th - 6deg, stop: 90deg - th + 6deg, radius: R, anchor: "origin", stroke: 4pt + colors.orange)
  draw.line(p, O, stroke: 0.5pt + luma(40%))
  arc-mark(O, 0.5, 90deg - th, 90deg, label: $theta$, label-gap: 0.18)
  vector(O, add(O, unit(p, O), s: 0.9), label: $d bold(E)$, kind: "efield", width: 1.1pt, pos: "south-west")
  vector(O, (0, -1.1), label: $bold(E)$, kind: "efield", width: 1.4pt, pos: "east")
  dot(O, label: $O$, pos: "north-west")
  tag(p, $d S$, pos: "north-east", gap: 0.15)
})

// ---------------------------------------------------------------------------
// HÌNH BÀI TẬP
// ---------------------------------------------------------------------------

// Bài 2: hai quả cầu nhỏ tích điện treo bằng hai dây cùng độ dài vào một điểm.
#let hinh-bai-con-lac-dien() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  support((-0.6, 2.6), (0.6, 2.6), side: "up", n: 5)
  let P = (0, 2.6)
  let goc = 22deg
  let A = add(P, (-calc.sin(goc), -calc.cos(goc)), s: 2.2)
  let B = add(P, (calc.sin(goc), -calc.cos(goc)), s: 2.2)
  draw.line(P, A, stroke: 0.8pt + luma(30%))
  draw.line(P, B, stroke: 0.8pt + luma(30%))
  draw.line(P, (0, 0.2), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(P, 0.6, 270deg, 270deg + goc, label: $alpha$, label-gap: 0.18)
  charge(A, sign: "+", radius: 0.13, label: $q$, pos: "west")
  charge(B, sign: "+", radius: 0.13, label: $q$, pos: "east")
  tag-segment(P, A, $ell$, offset: 0.2)
})

// Bài 6: đường hầm thẳng xuyên qua tâm quả cầu tích điện đều; điện tích âm chuyển động trong hầm.
#let hinh-bai-duong-ham() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.5
  draw.circle((0, 0), radius: R, fill: fills.red, stroke: 0.9pt + colors.red)
  draw.rect((-R, -0.1), (R, 0.1), fill: white, stroke: 0.5pt + luma(50%))
  charge((0.7, 0), sign: "-", radius: 0.11, label: $-q$, pos: "north")
  dot((0, 0), label: $O$, pos: "south")
  dimension((0, 0), (0.7, 0), $x$, offset: -0.45)
  draw.content((-0.8, 0.75), $rho$)
})

// Bài 8: hai vỏ cầu dẫn đồng tâm bán kính a < b; vỏ ngoài nối đất.
#let hinh-bai-vo-cau() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  draw.circle(O, radius: 1.6, stroke: 1.6pt + colors.slate)
  draw.circle(O, radius: 0.8, stroke: 1.6pt + colors.red)
  draw.line(O, polar(0.8, 200deg, origin: O), stroke: 0.5pt + luma(35%))
  tag-segment(O, polar(0.8, 200deg, origin: O), $a$, offset: 0.16)
  draw.line(O, polar(1.6, 330deg, origin: O), stroke: 0.5pt + luma(35%))
  tag-segment(O, polar(1.6, 330deg, origin: O), $b$, offset: -0.18)
  dot(O, label: $O$, pos: "north")
  // dây nối đất
  draw.line((1.6, 0), (2.4, 0), (2.4, -0.9), stroke: 0.8pt)
  for (i, w) in ((0, 0.5), (1, 0.33), (2, 0.16)) { draw.line((2.4 - w / 2, -0.9 - i * 0.12), (2.4 + w / 2, -0.9 - i * 0.12), stroke: 0.8pt) }
})

// Bài 9: điện tích q cách tâm quả cầu dẫn nối đất (bán kính R) khoảng d; ảnh q' = -qR/d tại R²/d.
#let hinh-bai-anh-cau() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.2
  let d = 3.0
  draw.circle((0, 0), radius: R, fill: luma(85%), stroke: 0.9pt + colors.slate)
  dot((0, 0), label: $O$, pos: "south-west")
  charge((d, 0), sign: "+", radius: 0.14, label: $q$, pos: "north")
  let xi = R * R / d
  draw.circle((xi, 0), radius: 0.12, stroke: (paint: colors.blue, thickness: 0.8pt, dash: "dashed"))
  tag((xi, 0), text(fill: colors.blue)[$q'$], pos: "north", gap: 0.15)
  dimension((0, -R - 0.15), (d, -R - 0.15), $d$, offset: -0.3)
  dimension((0, 0.15), (xi, 0.15), $R^2 slash d$, offset: 0.3)
  draw.line((0, 0), polar(R, 220deg), stroke: 0.5pt + luma(35%))
  tag-segment((0, 0), polar(R, 220deg), $R$, offset: 0.16)
})

// Bài 10: hai tụ điện đã tích điện được nối với nhau qua khóa K.
#let hinh-bai-hai-tu() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  wire((0, 0), (0, 0.55))
  element((0, 0.55), (0, 1.45), kind: "capacitor", label: $C_1$, side: 1)
  wire((0, 1.45), (0, 2.0), (1.2, 2.0))
  draw.line((1.2, 2.0), (1.75, 2.3), stroke: 0.8pt)
  draw.circle((1.2, 2.0), radius: 0.04, fill: black)
  draw.circle((1.8, 2.0), radius: 0.04, fill: black)
  draw.content((1.5, 2.45), $K$)
  wire((1.8, 2.0), (3.0, 2.0), (3.0, 1.45))
  element((3.0, 1.45), (3.0, 0.55), kind: "capacitor", label: $C_2$, side: -1)
  wire((3.0, 0.55), (3.0, 0), (0, 0))
  draw.content((-0.75, 1.0), text(size: 8pt)[$U_1$])
  draw.content((3.75, 1.0), text(size: 8pt)[$U_2$])
})

// Bài 12: tụ phẳng có bản B di động gắn lò xo k; giữ hiệu điện thế U không đổi.
#let hinh-bai-tu-lo-xo() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((0, 0), (0.15, 2.0), fill: luma(55%), stroke: none)
  draw.rect((1.4, 0), (1.55, 2.0), fill: luma(55%), stroke: none)
  ground((3.6, -0.2), (3.6, 2.2), side: "right", border: false)
  draw.line((3.6, -0.2), (3.6, 2.2), stroke: 0.8pt)
  spring((1.55, 1.0), (3.6, 1.0), turns: 8)
  draw.content((2.55, 1.45), $k$)
  dimension((0.15, 2.25), (1.4, 2.25), $d_0 - x$, offset: 0)
  wire((0.07, 0), (0.07, -0.6), (0.4, -0.6))
  element((0.4, -0.6), (1.1, -0.6), kind: "battery", label: $U$, side: -1)
  wire((1.1, -0.6), (1.47, -0.6), (1.47, 0))
  draw.content((0.07, 2.25), text(size: 8pt)[$A$])
  draw.content((1.47, -0.15), text(size: 8pt)[])
})

// Bài 15: chuỗi vô hạn các điện tích +q, -q xen kẽ, cách đều nhau a.
#let hinh-bai-chuoi() = vp-canvas(length: 1.30cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.line((-0.6, 0), (6.6, 0), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  for i in range(7) {
    let s = if calc.rem(i, 2) == 0 { "+" } else { "-" }
    charge((i * 1.0, 0), sign: s, radius: 0.15)
  }
  dimension((0, -0.3), (1.0, -0.3), $a$, offset: -0.2)
  draw.content((-1.0, 0), $dots$)
  draw.content((7.0, 0), $dots$)
})


// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: TĨNH ĐIỆN HỌC]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Định luật Coulomb và nguyên lí chồng chất, định luật Gauss, điện thế, lưỡng cực điện, \
    năng lượng điện trường, vật dẫn cân bằng, phương pháp ảnh điện, tụ điện và điện môi
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// PHẦN I: CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI
// ============================================================================
= PHẦN I. CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI

Bài toán tĩnh điện ở trình độ học sinh giỏi hiếm khi đòi hỏi tích phân phức tạp; chìa khóa là *đối xứng* (định luật Gauss), *chồng chất* (ghép, khoét, lấy ảnh), *năng lượng* (công, áp suất tĩnh điện) và *các tính chất của vật dẫn* (đẳng thế, định lí duy nhất). Tài liệu tổng hợp từ Kevin Zhou (Electromagnetism I – II), Jaan Kalda (Electricity and Magnetism), E. Purcell, D. Griffiths và chuyên đề "Điện trường tĩnh trong chân không" bồi dưỡng trong nước. Kí hiệu $k = frac(1, 4 pi epsilon_0) approx 9 dot 10^9 thin "N" dot "m"^2 slash "C"^2$.

== 1. Định luật Coulomb và nguyên lí chồng chất

#vp-knowledge-box(
  type: "theorem",
  title: "Điện trường của điện tích điểm và của phân bố liên tục",
  color: vp-colors.primary,
  content: [
    1. *Định luật Coulomb:* $bold(F) = k frac(q_1 q_2, r^2) hat(bold(r))$; điện trường $bold(E) = bold(F) slash q$, của điện tích điểm $bold(E) = k frac(q, r^2) hat(bold(r))$. *Nguyên lí chồng chất:* điện trường của nhiều nguồn bằng tổng vectơ các điện trường thành phần.
    2. *Phân bố liên tục:* chia thành các phần tử $d q = lambda d ell = sigma d S = rho d V$ rồi cộng vectơ; luôn dùng *đối xứng* để loại các thành phần triệt tiêu trước khi tích phân.
       - Vòng bán kính $R$, điện tích $Q$, trên trục cách tâm $z$ (Hình 1): $E = frac(k Q z, (R^2 + z^2)^(3 slash 2))$, cực đại tại $z = R slash sqrt(2)$.
       - Đĩa bán kính $R$, mật độ $sigma$: $E = frac(sigma, 2 epsilon_0) (1 - frac(z, sqrt(z^2 + R^2)))$; mặt phẳng vô hạn: $E = frac(sigma, 2 epsilon_0)$.
       - Đoạn thẳng mật độ $lambda$, điểm cách đoạn thẳng $a$ nhìn hai đầu dưới các góc $theta_1$, $theta_2$ (đo từ pháp tuyến): $E_perp = frac(k lambda, a)(sin theta_1 + sin theta_2)$; dây vô hạn $E = frac(2 k lambda, a)$.
    3. *Mẹo góc khối:* mặt phẳng tích điện đều $sigma$ (hình dạng bất kì) gây ra tại điểm $M$ thành phần trường vuông góc với mặt bằng $frac(sigma, 4 pi epsilon_0) Omega$, với $Omega$ là góc khối mà mặt đó chắn khi nhìn từ $M$. Mặt phẳng vô hạn: $Omega = 2 pi$.
    4. *Định luật III Newton:* đôi khi tính lực của $B$ lên $A$ dễ hơn tính lực của $A$ lên $B$ (ví dụ lực giữa một điện tích và một vật có hình dạng phức tạp).
  ],
)

#vp-figure(
  hinh-vong(),
  caption: [Hình 1. Vòng tích điện đều: các thành phần vuông góc trục của từng cặp phần tử đối xứng triệt tiêu, chỉ còn thành phần dọc trục.],
)

== 2. Định luật Gauss

#vp-knowledge-box(
  type: "theorem",
  title: "Thông lượng điện trường qua mặt kín",
  color: rgb("#0f4c81"),
  content: [
    1. *Phát biểu:* $integral.cont bold(E) dot d bold(S) = frac(Q_("trong"), epsilon_0)$. Chỉ "giải" được trường khi có đối xứng cao, lúc đó chọn *mặt Gauss* trên đó $E$ không đổi hoặc vuông góc với pháp tuyến (Hình 2):
       #table(
         columns: (1fr, 1.4fr),
         stroke: 0.4pt + luma(75%),
         inset: 4pt,
         [Đối xứng cầu], [$E = Q_("trong")(r) slash (4 pi epsilon_0 r^2)$],
         [Đối xứng trụ (dây)], [$E = lambda slash (2 pi epsilon_0 r)$],
         [Đối xứng phẳng (mặt)], [$E = sigma slash (2 epsilon_0)$],
         [Quả cầu đặc mật độ $rho$, bên trong], [$bold(E) = rho bold(r) slash (3 epsilon_0)$],
       )
    2. *Chồng chất với Gauss:* khoang cầu lệch tâm trong quả cầu tích điện đều có trường *đều* $bold(E) = frac(rho, 3 epsilon_0) bold(d)$ ($bold(d)$ nối hai tâm) — coi khoang là quả cầu mật độ $-rho$ chồng lên.
    3. *Thông lượng qua mặt hở:* dùng đối xứng ghép nhiều mặt thành mặt kín. Ví dụ điện tích ở tâm khối lập phương: mỗi mặt nhận $frac(q, 6 epsilon_0)$; điện tích ở một đỉnh (ngay bên ngoài): ghép 8 khối lập phương, mỗi mặt không chứa đỉnh đó nhận $frac(q, 24 epsilon_0)$.
    4. *Dạng vi phân:* $nabla dot bold(E) = rho slash epsilon_0$. Hệ quả: đường sức chỉ bắt đầu ở điện tích dương, kết thúc ở điện tích âm.
  ],
)

#vp-figure(
  hinh-gauss(),
  caption: [Hình 2. Ba loại mặt Gauss: mặt cầu, mặt trụ và hộp dẹt xuyên qua mặt phẳng tích điện.],
)

== 3. Điện thế

#vp-knowledge-box(
  type: "theorem",
  title: "Thế năng, điện thế và quan hệ với điện trường",
  color: rgb("#0f4c81"),
  content: [
    1. *Điện thế* (gốc ở vô cùng): điện tích điểm $V = k frac(q, r)$; chồng chất *vô hướng* $V = sum k frac(q_i, r_i)$ — thường dễ tính hơn $bold(E)$. Công của lực điện $A_(M N) = q (V_M - V_N)$.
    2. *Quan hệ:* $bold(E) = -nabla V$, $E_x = -frac(d V, d x)$. Điện thế *giảm* dọc theo đường sức; đường sức vuông góc với mặt đẳng thế.
    3. *Quả cầu đặc tích điện đều* (Hình 3): $V(r) = frac(k Q, 2 R)(3 - frac(r^2, R^2))$ bên trong, $V = frac(k Q, r)$ bên ngoài; điện thế ở tâm bằng $frac(3, 2)$ điện thế ở mặt. *Vỏ cầu:* bên trong $V = frac(k Q, R)$ không đổi, $E = 0$.
    4. *Định lí Earnshaw:* một điện tích không thể ở trạng thái cân bằng *bền* chỉ dưới tác dụng của lực tĩnh điện của các điện tích khác (ở nơi không có điện tích, $V$ không thể có cực tiểu). Cân bằng bền chỉ có thể nhờ liên kết (dây, thanh, rãnh) hoặc các lực khác.
    5. *Phân tích thứ nguyên và tỉ lệ:* thế năng của một vật đồng dạng tích điện đều tỉ lệ với $frac(Q^2, L)$ — mẹo giải nhanh nhiều bài (ví dụ điện thế ở tâm và ở đỉnh khối lập phương).
  ],
)

#vp-figure(
  hinh-qua-cau-ev(),
  caption: [Hình 3. Quả cầu đặc tích điện đều: $E$ tăng tuyến tính bên trong, giảm theo $1 slash r^2$ bên ngoài; $V$ là parabol bên trong, nối trơn với $1 slash r$ bên ngoài.],
)

== 4. Lưỡng cực điện

#vp-knowledge-box(
  type: "theorem",
  title: "Trường của lưỡng cực và lưỡng cực trong điện trường",
  color: rgb("#0f4c81"),
  content: [
    1. *Mômen lưỡng cực* $bold(p) = q bold(d)$ (hướng từ $-q$ đến $+q$); tổng quát $bold(p) = sum q_i bold(r)_i$ cho hệ trung hòa.
    2. *Trường ở xa* ($r >> d$, góc $theta$ so với $bold(p)$, Hình 4):
       $ V = frac(k p cos theta, r^2), quad E_r = frac(2 k p cos theta, r^3), quad E_theta = frac(k p sin theta, r^3). $
       Trên trục $E = frac(2 k p, r^3)$; trên mặt trung trực $E = frac(k p, r^3)$, ngược chiều $bold(p)$. Trường lưỡng cực giảm theo $1 slash r^3$.
    3. *Lưỡng cực trong điện trường đều:* ngẫu lực $bold(tau) = bold(p) times bold(E)$, thế năng $U = -bold(p) dot bold(E)$; cân bằng bền khi $bold(p)$ cùng chiều $bold(E)$, dao động nhỏ với $omega = sqrt(p E slash I)$.
    4. *Trường không đều:* lưỡng cực chịu thêm lực $F_x = p_x frac(partial E, partial x) + dots$; lưỡng cực cùng chiều trường bị *hút vào vùng trường mạnh* — vì thế vật trung hòa (bị phân cực) bị vật tích điện hút.
  ],
)

#vp-figure(
  hinh-luong-cuc(),
  caption: [Hình 4. Đường sức của lưỡng cực điện; mômen lưỡng cực $bold(p)$ hướng từ điện tích âm sang điện tích dương.],
)

== 5. Năng lượng điện trường và áp suất tĩnh điện

#vp-knowledge-box(
  type: "theorem",
  title: "Năng lượng tương tác, mật độ năng lượng và lực lên mặt tích điện",
  color: rgb("#0f4c81"),
  content: [
    1. *Hệ điện tích điểm:* $W = sum_(i < j) k frac(q_i q_j, r_(i j)) = frac(1, 2) sum_i q_i V_i$, với $V_i$ là điện thế tại $q_i$ do *các điện tích khác* gây ra.
    2. *Mật độ năng lượng* $w = frac(epsilon_0 E^2, 2)$ — năng lượng "nằm trong trường". Vỏ cầu: $W = frac(Q^2, 8 pi epsilon_0 R)$; quả cầu đặc: $W = frac(3 Q^2, 20 pi epsilon_0 R)$.
    3. *Lực lên một mặt tích điện:* trường hai bên mặt là $E_1$, $E_2$ thì lực trên một đơn vị diện tích bằng $frac(sigma (E_1 + E_2), 2)$ — mặt chịu tác dụng của *trường trung bình* (phần tử tích điện không tự tác dụng lên chính nó). Với vật dẫn (Hình 5): $E_("trong") = 0$, $E_("ngoài") = sigma slash epsilon_0$, nên *áp suất tĩnh điện* hướng ra ngoài
       $ p = frac(sigma^2, 2 epsilon_0) = frac(epsilon_0 E^2, 2). $
    4. *Lực bằng đạo hàm năng lượng:* khi các vật dẫn cô lập ($Q$ không đổi) $F_x = -frac(partial W, partial x)|_Q$; khi nối với nguồn ($U$ không đổi) $F_x = +frac(partial W, partial x)|_U$ (nguồn cung cấp gấp đôi phần năng lượng tăng thêm).
  ],
)

#vp-figure(
  hinh-mat-dan(),
  caption: [Hình 5. Ngay bên ngoài vật dẫn $E = sigma slash epsilon_0$, bên trong $E = 0$; điện tích trên mặt chịu trường trung bình $sigma slash (2 epsilon_0)$.],
)

== 6. Vật dẫn cân bằng điện

#vp-knowledge-box(
  type: "theorem",
  title: "Đẳng thế, điện tích ở mặt ngoài và định lí duy nhất",
  color: rgb("#0f4c81"),
  content: [
    1. Ở trạng thái cân bằng: $bold(E) = bold(0)$ trong vật dẫn; vật dẫn là khối *đẳng thế*; điện tích chỉ phân bố ở mặt; ngay sát mặt $bold(E)$ vuông góc với mặt và $E = sigma slash epsilon_0$.
    2. *Hiệu ứng mũi nhọn:* hai quả cầu nối với nhau có $frac(Q_1, R_1) = frac(Q_2, R_2)$, nên $frac(sigma_1, sigma_2) = frac(R_2, R_1)$ — mật độ điện tích (và điện trường) lớn ở chỗ mặt cong nhiều.
    3. *Khoang rỗng trong vật dẫn* (Hình 6): nếu trong khoang có điện tích $q$ thì mặt trong khoang có $-q$ (phân bố tùy vị trí $q$), mặt ngoài có $+q$ (cộng điện tích riêng của vật) phân bố *không phụ thuộc* $q$ đặt ở đâu trong khoang. Khoang không chứa điện tích thì $E = 0$ trong khoang — *lồng Faraday*.
    4. *Định lí duy nhất:* khi đã cho điện thế (hoặc điện tích) của mỗi vật dẫn, có duy nhất một phân bố điện tích thỏa mãn. Vì vậy, đoán được một nghiệm thỏa mọi điều kiện là chắc chắn đúng — cơ sở của phương pháp ảnh điện.
    5. *Nối đất* là đặt điện thế bằng 0 (không phải điện tích bằng 0); điện tích của vật nối đất tự điều chỉnh để $V = 0$.
  ],
)

#vp-figure(
  hinh-vo-dan(),
  caption: [Hình 6. Vỏ dẫn trung hòa bao quanh điện tích $q$ đặt lệch tâm: mặt trong nhận $-q$ (tập trung về phía $q$), mặt ngoài nhận $+q$ phân bố đều; bên ngoài, trường như của điện tích điểm $q$ đặt tại tâm.],
)

== 7. Phương pháp ảnh điện

#vp-knowledge-box(
  type: "theorem",
  title: "Thay vật dẫn bằng các điện tích ảnh",
  color: rgb("#0f4c81"),
  content: [
    1. *Ý tưởng:* tìm một hệ điện tích "ảnh" đặt *ngoài* vùng khảo sát sao cho mặt vật dẫn có đúng điện thế cần có; theo định lí duy nhất, trường trong vùng khảo sát giống hệt.
    2. *Mặt phẳng dẫn nối đất* (Hình 7): ảnh $-q$ đối xứng qua mặt phẳng. Lực hút $F = frac(k q^2, (2 d)^2)$; mật độ điện tích cảm ứng $sigma(r) = -frac(q d, 2 pi (r^2 + d^2)^(3 slash 2))$, tổng bằng $-q$. *Chú ý:* công để kéo $q$ ra xa vô cùng là $frac(k q^2, 4 d)$ — chỉ bằng *một nửa* thế năng tương tác giữa $q$ và ảnh, vì ảnh di chuyển theo.
    3. *Quả cầu dẫn nối đất* bán kính $R$, điện tích $q$ cách tâm $d > R$: ảnh $q' = -frac(q R, d)$ tại điểm cách tâm $frac(R^2, d)$ trên đường nối tâm với $q$. Quả cầu cô lập trung hòa: thêm điện tích $-q'$ ở tâm.
    4. *Hai mặt phẳng dẫn vuông góc:* ba ảnh ($-q$, $-q$, $+q$). Với góc $pi slash n$ cần $2 n - 1$ ảnh.
  ],
)

#vp-figure(
  hinh-anh-dien(),
  caption: [Hình 7. Phía trên mặt phẳng dẫn, trường giống hệt trường của cặp $q$ và ảnh $-q$; các đường sức đều đến vuông góc với mặt dẫn.],
)

== 8. Tụ điện và điện môi

#vp-knowledge-box(
  type: "theorem",
  title: "Điện dung, năng lượng và lực trong tụ điện",
  color: rgb("#0f4c81"),
  content: [
    1. *Điện dung* $C = Q slash U$. Tụ phẳng $C = frac(epsilon epsilon_0 S, d)$; tụ cầu $C = 4 pi epsilon_0 frac(R_1 R_2, R_2 - R_1)$; tụ trụ $C = frac(2 pi epsilon_0 ell, ln(R_2 slash R_1))$; quả cầu cô lập $C = 4 pi epsilon_0 R$. Ghép song song $C = sum C_i$, nối tiếp $frac(1, C) = sum frac(1, C_i)$.
    2. *Năng lượng* $W = frac(1, 2) Q U = frac(1, 2) C U^2 = frac(Q^2, 2 C)$. *Lực hút giữa hai bản tụ phẳng:* $F = frac(Q^2, 2 epsilon_0 S) = frac(Q E, 2)$ — mỗi bản chịu trường của bản kia, bằng *một nửa* trường giữa hai bản.
    3. *Điện môi:* bị phân cực, xuất hiện điện tích liên kết trên mặt làm trường giảm $epsilon$ lần (với cùng điện tích tự do). Lớp điện môi song song với các bản: các lớp ghép nối tiếp; điện môi chiếm một phần diện tích: ghép song song.
    4. *Điện môi bị hút vào tụ* (Hình 8): với tụ phẳng chiều rộng $b$, $C(x) = frac(epsilon_0 b, d)[a + (epsilon - 1) x]$. Khi giữ $U$ không đổi:
       $ F = frac(U^2, 2) frac(d C, d x) = frac(epsilon_0 (epsilon - 1) b U^2, 2 d), $
       không phụ thuộc $x$. (Khi giữ $Q$ không đổi, $F = frac(Q^2, 2 C^2) frac(d C, d x)$ giảm dần.) Lực sinh ra do trường "rìa" ở mép tụ kéo các lưỡng cực của điện môi.
    5. *Nối hai tụ đã tích điện:* điện tích phân bố lại, luôn có năng lượng tỏa ra (nhiệt, bức xạ) dù dây dẫn không điện trở: $Delta W = frac(C_1 C_2 (U_1 - U_2)^2, 2 (C_1 + C_2))$.
  ],
)

#vp-figure(
  hinh-tu-dien-moi(),
  caption: [Hình 8. Tấm điện môi đưa vào tụ một đoạn $x$; lực điện $bold(F)_("đ")$ kéo tấm điện môi vào trong tụ.],
)

#vp-knowledge-box(
  type: "warning",
  title: "Bảng tra nhanh: dấu hiệu trong đề — công cụ nên dùng",
  content: [
    #table(
      columns: (1.25fr, 1fr),
      stroke: 0.4pt + luma(75%),
      inset: 5pt,
      [*Dấu hiệu*], [*Công cụ*],
      [Vòng, đĩa, đoạn dây, điểm trên trục], [Chồng chất + đối xứng (mục 1)],
      [Cầu, trụ, mặt phẳng; khoang, lỗ], [Gauss + chồng chất (mục 2)],
      [Hỏi công, vận tốc, điện thế ở tâm], [Điện thế vô hướng (mục 3)],
      [Phân tử, vật trung hòa bị hút, $r >> d$], [Lưỡng cực (mục 4)],
      [Lực lên mặt, nửa vỏ cầu, giọt tích điện], [Áp suất $sigma^2 slash (2 epsilon_0)$ (mục 5)],
      [Vật dẫn, nối đất, nối dây], [Đẳng thế, định lí duy nhất (mục 6)],
      [Điện tích gần mặt phẳng/cầu dẫn], [Ảnh điện (mục 7)],
      [Tụ, điện môi, lực giữa các bản], [Năng lượng $W(x)$ (mục 8)],
    )
  ],
)

#pagebreak()


// ============================================================================
// PHẦN II: BÀI TẬP VÍ DỤ MINH HỌA (10 VÍ DỤ CHO TỪNG PHƯƠNG PHÁP)
// ============================================================================
= PHẦN II. BÀI TẬP VÍ DỤ MINH HỌA

#vp-show-sol.update(true)
#vp-set-question-style(prefix: "Ví dụ", lines: 0)
#vp-q-counter.update(0)

// Ví dụ 1: Vòng tích điện và dao động trên trục
#vp-question(
  [*(Chồng chất — dao động nhỏ)* Một vòng mảnh bán kính $R$ tích điện đều $Q > 0$ (Hình 1). \
    a) Tìm cường độ điện trường tại điểm $M$ trên trục, cách tâm $z$. Tại đâu $E$ lớn nhất? \
    b) Một hạt khối lượng $m$, điện tích $-q$ chỉ chuyển động được dọc theo trục, được thả từ một điểm gần tâm. Chứng minh hạt dao động điều hòa và tìm chu kì.],
  type: "essay",
  sol: [
    a) Phần tử $d q$ gây ra $d E = frac(k d q, R^2 + z^2)$, hợp với trục góc có $cos = frac(z, sqrt(R^2 + z^2))$. Do đối xứng, các thành phần vuông góc trục triệt tiêu từng cặp:
    $ E = integral frac(k d q, R^2 + z^2) frac(z, sqrt(R^2 + z^2)) = frac(k Q z, (R^2 + z^2)^(3 slash 2)). $
    $frac(d E, d z) = 0 <=> (R^2 + z^2) - 3 z^2 = 0$, nên $E$ lớn nhất tại $z = frac(R, sqrt(2))$, $E_max = frac(2 k Q, 3 sqrt(3) R^2)$.

    b) Lực lên hạt hướng về tâm: $F = -q E = -frac(k Q q z, (R^2 + z^2)^(3 slash 2)) approx -frac(k Q q, R^3) z$ khi $|z| << R$. Đó là lực đàn hồi với $omega^2 = frac(k Q q, m R^3)$:
    $ T = 2 pi sqrt(frac(m R^3, k Q q)) = 2 pi sqrt(frac(4 pi epsilon_0 m R^3, Q q)). $
    (Nếu hạt tích điện dương, vị trí tâm là cân bằng bền theo phương ngang trong mặt vòng nhưng không bền dọc trục — đúng như định lí Earnshaw dự đoán: không thể bền theo mọi phương.)
  ],
)

// Ví dụ 2: Khoang lệch tâm
#vp-question(
  [*(Gauss + chồng chất)* Một quả cầu bán kính $R$ tích điện đều với mật độ $rho$; bên trong có một khoang hình cầu rỗng không chứa điện tích, tâm $O'$ cách tâm $O$ của quả cầu đoạn $d$ (hình). Chứng minh điện trường trong khoang là đều và tìm nó.
    #align(center, hinh-khoang())],
  type: "essay",
  sol: [
    Bên trong một quả cầu tích điện đều mật độ $rho$, định luật Gauss với mặt cầu bán kính $r$ cho $E dot 4 pi r^2 = frac(rho, epsilon_0) frac(4, 3) pi r^3$, tức $bold(E) = frac(rho, 3 epsilon_0) bold(r)$ ($bold(r)$ là vectơ từ tâm).

    Coi vật = quả cầu đặc mật độ $rho$ tâm $O$ + quả cầu nhỏ mật độ $-rho$ tâm $O'$. Tại điểm $P$ trong khoang, với $bold(r) = arrow(O P)$, $bold(r)' = arrow(O' P)$:
    $ bold(E) = frac(rho, 3 epsilon_0) bold(r) - frac(rho, 3 epsilon_0) bold(r)' = frac(rho, 3 epsilon_0) (bold(r) - bold(r)') = frac(rho, 3 epsilon_0) bold(d), $
    với $bold(d) = arrow(O O')$. Trường *đều*, song song với đường nối hai tâm, độ lớn $frac(rho d, 3 epsilon_0)$ — không phụ thuộc kích thước khoang.
  ],
)

// Ví dụ 3: Lỗ trên vỏ cầu và lực giữa hai bán cầu
#vp-question(
  [*(Áp suất tĩnh điện)* Một vỏ cầu mỏng bán kính $R$ tích điện đều với mật độ $sigma$. \
    a) Khoét một lỗ rất nhỏ trên vỏ. Tìm điện trường tại tâm lỗ. \
    b) Từ đó suy ra áp suất tĩnh điện lên vỏ và lực đẩy giữa hai nửa vỏ cầu (theo điện tích tổng $Q$).
    #align(center, hinh-lo-vo-cau())],
  type: "essay",
  sol: [
    a) Ngay bên ngoài vỏ $E = frac(sigma, epsilon_0)$, ngay bên trong $E = 0$. Một mảnh nhỏ của vỏ (gần như mặt phẳng) gây ra hai bên nó trường $frac(sigma, 2 epsilon_0)$ hướng ra xa mảnh. Gọi $bold(E)'$ là trường do *phần còn lại* của vỏ gây ra tại vị trí mảnh (trường này liên tục khi đi qua chỗ mảnh): ở ngoài $E' + frac(sigma, 2 epsilon_0) = frac(sigma, epsilon_0)$, ở trong $E' - frac(sigma, 2 epsilon_0) = 0$. Vậy $E' = frac(sigma, 2 epsilon_0)$, hướng ra ngoài — đó chính là trường tại tâm lỗ.

    b) Mảnh diện tích $d S$ chịu lực $sigma d S dot E' = frac(sigma^2, 2 epsilon_0) d S$: áp suất $p = frac(sigma^2, 2 epsilon_0)$ hướng ra ngoài. Lực lên nửa vỏ trên là tích phân thành phần thẳng đứng, bằng áp suất nhân *hình chiếu* của nửa vỏ lên mặt phẳng xích đạo:
    $ F = frac(sigma^2, 2 epsilon_0) pi R^2 = frac(Q^2, 32 pi epsilon_0 R^2), quad sigma = frac(Q, 4 pi R^2). $
  ],
)

// Ví dụ 4: Thông lượng qua mặt khối lập phương
#vp-question(
  [*(Thông lượng — ghép đối xứng)* Đặt điện tích điểm $q$ bên trong một khối lập phương, rất sát một đỉnh (hình). Tìm thông lượng điện trường qua mỗi mặt của khối lập phương.
    #align(center, hinh-lap-phuong())],
  type: "essay",
  sol: [
    *Ba mặt không chứa đỉnh đó.* Tưởng tượng $8$ khối lập phương giống hệt ghép lại thành khối lập phương cạnh $2 a$ có tâm tại $q$. Mặt ngoài của khối lớn gồm $6 times 4 = 24$ hình vuông nhỏ, bình đẳng với nhau đối với $q$; tổng thông lượng qua mặt ngoài là $frac(q, epsilon_0)$, nên mỗi hình vuông nhỏ nhận $frac(q, 24 epsilon_0)$. Ba mặt "xa" của khối ban đầu chính là ba hình vuông như vậy: mỗi mặt nhận
    $ Phi_("xa") = frac(q, 24 epsilon_0). $
    (Kết quả không đổi khi $q$ dịch một khoảng rất nhỏ vào trong khối.)

    *Ba mặt chứa đỉnh đó.* $q$ nằm *trong* khối nên tổng thông lượng qua 6 mặt bằng $frac(q, epsilon_0)$; theo đối xứng, mỗi mặt kề đỉnh nhận
    $ Phi_("kề") = frac(1, 3) (frac(q, epsilon_0) - frac(3 q, 24 epsilon_0)) = frac(7 q, 24 epsilon_0). $
  ],
)

// Ví dụ 5: Năng lượng quả cầu đặc
#vp-question(
  [*(Năng lượng tự có)* Tính năng lượng tĩnh điện của một quả cầu bán kính $R$ tích điện đều với điện tích $Q$ theo hai cách: (a) xây dựng quả cầu bằng cách đưa dần từng lớp mỏng từ vô cùng tới; (b) tích phân mật độ năng lượng điện trường. Áp dụng: ước lượng "bán kính cổ điển" của electron bằng cách cho năng lượng này bằng $m_e c^2$.],
  type: "essay",
  sol: [
    a) Khi quả cầu đã có bán kính $r$, điện tích $q(r) = Q frac(r^3, R^3)$, điện thế mặt ngoài $k frac(q, r)$. Đưa thêm lớp dày $d r$ với điện tích $d q = 3 Q frac(r^2, R^3) d r$ tốn công $d W = k frac(q(r), r) d q$:
    $ W = integral_0^R k frac(Q r^3 slash R^3, r) frac(3 Q r^2, R^3) d r = frac(3 k Q^2, R^6) integral_0^R r^4 d r = frac(3 k Q^2, 5 R) = frac(3 Q^2, 20 pi epsilon_0 R). $
    b) $W = integral frac(epsilon_0 E^2, 2) d V$ với $E = frac(k Q r, R^3)$ bên trong, $frac(k Q, r^2)$ bên ngoài:
    $ W = frac(epsilon_0, 2) [integral_0^R (frac(k Q r, R^3))^2 4 pi r^2 d r + integral_R^infinity (frac(k Q, r^2))^2 4 pi r^2 d r] = frac(k Q^2, 2 R) (frac(1, 5) + 1) = frac(3 k Q^2, 5 R). $
    Hai cách trùng nhau. *Electron:* $frac(3 k e^2, 5 r_e) approx m_e c^2$ cho $r_e approx 1,7 dot 10^(-15) thin "m"$ — cỡ kích thước hạt nhân (con số chỉ có ý nghĩa ước lượng).
  ],
)

// Ví dụ 6: Lưỡng cực và điện tích điểm
#vp-question(
  [*(Lưỡng cực)* Một lưỡng cực điện $bold(p)$ (gồm $plus.minus q_0$ cách nhau $d$) đặt cách điện tích điểm $Q$ một khoảng $r >> d$. \
    a) Tìm lực tương tác khi $bold(p)$ hướng dọc theo đường nối (về phía xa $Q$) và khi $bold(p)$ vuông góc với đường nối. \
    b) Lưỡng cực có mômen quán tính $I$ đối với tâm, được giữ cố định tâm trong điện trường đều $bold(E)$. Tìm chu kì dao động nhỏ quanh vị trí cân bằng bền.],
  type: "essay",
  sol: [
    a) Dễ hơn là tính lực của lưỡng cực lên $Q$ (định luật III).
    - $bold(p)$ dọc đường nối: $Q$ nằm trên trục lưỡng cực, trường tại $Q$ là $E = frac(2 k p, r^3)$ hướng dọc trục. Lực $F = frac(2 k p Q, r^3)$. Với $Q > 0$ và $bold(p)$ hướng ra xa $Q$ (điện tích âm của lưỡng cực ở gần $Q$): hai vật *hút nhau*.
    - $bold(p)$ vuông góc đường nối: $Q$ nằm trên mặt trung trực, $E = frac(k p, r^3)$ ngược chiều $bold(p)$; lực có độ lớn $frac(k p Q, r^3)$, *vuông góc* với đường nối.
    Lực giảm theo $frac(1, r^3)$ — nhanh hơn lực Coulomb một bậc.

    b) Cân bằng bền khi $bold(p)$ cùng chiều $bold(E)$. Lệch góc nhỏ $phi$: mômen phục hồi $tau = -p E sin phi approx -p E phi$, nên $I dot.double(phi) = -p E phi$:
    $ T = 2 pi sqrt(frac(I, p E)). $
  ],
)

// Ví dụ 7: Hai quả cầu dẫn nối dây — hiệu ứng mũi nhọn
#vp-question(
  [*(Vật dẫn — hiệu ứng mũi nhọn)* Hai quả cầu kim loại bán kính $R_1 > R_2$ đặt rất xa nhau, nối với nhau bằng một dây dẫn mảnh; tổng điện tích $Q$ (hình). Tìm điện tích, mật độ điện tích mặt và cường độ điện trường sát mặt mỗi quả cầu. Giải thích vì sao điện trường mạnh ở các mũi nhọn.
    #align(center, hinh-hai-qua-cau())],
  type: "essay",
  sol: [
    Hai quả cầu ở rất xa nhau nên điện thế mỗi quả gần như chỉ do điện tích của chính nó: $V_i = frac(k Q_i, R_i)$. Nối dây thì đẳng thế:
    $ frac(Q_1, R_1) = frac(Q_2, R_2) quad => quad Q_1 = frac(R_1, R_1 + R_2) Q, quad Q_2 = frac(R_2, R_1 + R_2) Q. $
    Mật độ $sigma_i = frac(Q_i, 4 pi R_i^2) prop frac(1, R_i)$ và trường sát mặt $E_i = frac(sigma_i, epsilon_0) = frac(V, R_i)$:
    $ frac(sigma_1, sigma_2) = frac(E_1, E_2) = frac(R_2, R_1) < 1. $
    Quả cầu nhỏ có *ít điện tích hơn* nhưng *mật độ và điện trường lớn hơn*. Một mũi nhọn giống như quả cầu rất nhỏ nối với vật dẫn: trường ở đó rất mạnh, có thể ion hóa không khí (phóng điện qua mũi nhọn — nguyên tắc cột thu lôi).
  ],
)

// Ví dụ 8: Điện tích trước mặt phẳng dẫn — ảnh điện
#vp-question(
  [*(Ảnh điện)* Điện tích điểm $q$ đặt cách mặt phẳng kim loại rộng vô hạn nối đất một khoảng $d$ (Hình 7). \
    a) Tìm lực tác dụng lên $q$. \
    b) Tìm mật độ điện tích cảm ứng trên mặt kim loại và chứng minh tổng điện tích cảm ứng bằng $-q$. \
    c) Tính công tối thiểu để đưa $q$ ra xa vô cùng.],
  type: "essay",
  sol: [
    Hệ gồm $q$ và ảnh $-q$ (đối xứng qua mặt phẳng) cho điện thế bằng 0 trên mặt phẳng; theo định lí duy nhất, trường phía trên mặt phẳng là trường của hệ này.

    a) $F = frac(k q^2, (2 d)^2) = frac(q^2, 16 pi epsilon_0 d^2)$, hút về phía mặt phẳng.

    b) Tại điểm trên mặt phẳng cách chân đường vuông góc $r$, hai điện tích cho trường vuông góc mặt phẳng $E = 2 frac(k q, r^2 + d^2) frac(d, sqrt(r^2 + d^2))$, hướng vào kim loại. $sigma = -epsilon_0 E$:
    $ sigma(r) = -frac(q d, 2 pi (r^2 + d^2)^(3 slash 2)), quad integral_0^infinity sigma 2 pi r thin d r = -q d integral_0^infinity frac(r thin d r, (r^2 + d^2)^(3 slash 2)) = -q d dot frac(1, d) = -q. $

    c) Khi $q$ ở khoảng cách $x$, lực hút $frac(k q^2, 4 x^2)$; công cần
    $ A = integral_d^infinity frac(k q^2, 4 x^2) d x = frac(k q^2, 4 d). $
    Không phải $frac(k q^2, 2 d)$ (thế năng của cặp $q$, $-q$): ảnh không phải điện tích thật, nó dịch chuyển theo $q$; năng lượng thật chỉ tồn tại ở nửa không gian phía trên — đúng một nửa.
  ],
)

// Ví dụ 9: Chất lỏng điện môi dâng lên giữa hai bản tụ
#vp-question(
  [*(Lực lên điện môi)* Hai bản kim loại phẳng song song, thẳng đứng, cách nhau $d$, được nhúng một phần vào chất lỏng điện môi (hằng số điện môi $epsilon$, khối lượng riêng $rho$) và nối với nguồn hiệu điện thế $U$ (hình). Chất lỏng giữa hai bản dâng cao hơn mặt chất lỏng bên ngoài một đoạn $h$. Tìm $h$. Áp dụng: $epsilon = 3$, $rho = 900 thin "kg/m"^3$, $d = 2 thin "mm"$, $U = 10 thin "kV"$.
    #align(center, hinh-chat-long())],
  type: "essay",
  sol: [
    Gọi $b$ là chiều rộng các bản. Khi mực chất lỏng giữa hai bản lên thêm $d y$, điện dung tăng $d C = frac(epsilon_0 (epsilon - 1) b, d) d y$. Với $U$ không đổi, lực điện kéo chất lỏng lên (mục 8):
    $ F = frac(U^2, 2) frac(d C, d y) = frac(epsilon_0 (epsilon - 1) b U^2, 2 d). $
    Lực này nâng cột chất lỏng tiết diện $b d$, cao $h$: $F = rho g b d h$, nên
    $ h = frac(epsilon_0 (epsilon - 1) U^2, 2 rho g d^2). $
    *Số:* $h = (8,85 dot 10^(-12) dot 2 dot 10^8)/(2 dot 900 dot 9,8 dot 4 dot 10^(-6)) approx 2,5 dot 10^(-2) thin "m" = 2,5 thin "cm"$. (Có thể dùng thí nghiệm này để đo hằng số điện môi của chất lỏng.)
  ],
)

// Ví dụ 10: Trường tại tâm vỏ bán cầu
#vp-question(
  [*(Tích phân với đối xứng)* Một vỏ bán cầu bán kính $R$ tích điện đều với mật độ $sigma$. Tìm điện trường tại tâm $O$ (hình). So sánh với trường do cả vỏ cầu (bằng 0) và giải thích.
    #align(center, hinh-ban-cau())],
  type: "essay",
  sol: [
    Phần tử $d S$ ở góc $theta$ so với trục đối xứng gây ra tại $O$ trường $d E = frac(k sigma d S, R^2)$ hướng từ $d S$ về $O$ (ra xa vỏ). Do đối xứng chỉ còn thành phần dọc trục: $d E_z = frac(k sigma, R^2) cos theta thin d S$. Với $d S = R^2 d Omega$ (góc khối):
    $ E = k sigma integral cos theta thin d Omega = k sigma integral_0^(pi slash 2) cos theta dot 2 pi sin theta thin d theta = k sigma pi = frac(sigma, 4 epsilon_0). $
    Trường hướng *ra xa* bán cầu (về phía nửa không có điện tích). Nửa còn lại của vỏ cầu cho trường cùng độ lớn, ngược chiều, nên cả vỏ cầu cho $E = 0$ tại tâm.

    *Nhận xét:* $integral cos theta thin d Omega$ là *diện tích hình chiếu* của mặt lên mặt phẳng vuông góc trục, chia cho $R^2$ (ở đây $pi R^2 slash R^2 = pi$) — cùng ý tưởng với lực lên nửa vỏ cầu ở Ví dụ 3.
  ],
)

#pagebreak()


// ============================================================================
// PHẦN III: BÀI TẬP VẬN DỤNG (15 BÀI TẬP CHỌN LỌC TỪ CƠ BẢN ĐẾN NÂNG CAO)
// ============================================================================
= PHẦN III. BÀI TẬP VẬN DỤNG

#vp-show-sol.update(false)
#vp-show-ans.update(false)
#vp-set-question-style(prefix: "Bài", lines: 0)
#vp-instructions(reset: true)[Vận dụng các phương pháp ở Phần I để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển). Luôn kiểm tra thứ nguyên và các trường hợp giới hạn ($r -> 0$, $r -> infinity$, vật thành điện tích điểm).]

// Bài 1
#vp-question(
  [Hai điện tích điểm $q > 0$ và $4 q$ đặt cố định tại $A$ và $B$ cách nhau $ell$. \
    a) Đặt điện tích thứ ba $Q$ ở đâu để $Q$ cân bằng? \
    b) Nếu cả ba điện tích đều tự do, $Q$ phải bằng bao nhiêu để cả hệ cân bằng? Cân bằng đó bền hay không bền?],
  type: "essay",
  sol: [
    a) $Q$ phải nằm trên đoạn $A B$ (ngoài đoạn thì hai lực cùng chiều). Gọi $x = A Q$: $frac(k q Q, x^2) = frac(k 4 q Q, (ell - x)^2)$, nên $ell - x = 2 x$, $x = frac(ell, 3)$ — với mọi giá trị và dấu của $Q$.

    b) Xét điện tích $q$ tại $A$: lực đẩy của $4 q$ phải cân bằng với lực hút của $Q$, nên $Q < 0$ và $frac(k q dot 4 q, ell^2) = frac(k q |Q|, (ell slash 3)^2)$, tức $Q = -frac(4 q, 9)$. Khi đó $4 q$ tại $B$ cũng tự cân bằng (do tổng lực trong hệ kín bằng 0).

    Cân bằng *không bền*: theo định lí Earnshaw, hệ điện tích điểm chỉ chịu lực tĩnh điện không thể cân bằng bền. Ví dụ dịch $Q$ một chút về phía $A$: lực hút của $q$ tăng nhanh hơn lực hút của $4 q$, $Q$ tiếp tục bị kéo về $A$.
  ],
)

// Bài 2
#vp-question(
  [Hai quả cầu nhỏ giống nhau, cùng khối lượng riêng $rho$, tích điện như nhau, treo vào một điểm bằng hai sợi dây mảnh cùng chiều dài; khi cân bằng mỗi dây hợp với phương thẳng đứng góc $alpha$ (hình). Nhúng cả hệ vào một chất lỏng điện môi có hằng số điện môi $epsilon$ và khối lượng riêng $rho_0$ thì thấy góc $alpha$ không đổi. Tìm $rho$.
    #align(center, hinh-bai-con-lac-dien())],
  type: "essay",
  sol: [
    *Trong không khí:* mỗi quả chịu trọng lực $rho V g$, lực Coulomb nằm ngang $F$ và lực căng; $tan alpha = frac(F, rho V g)$.

    *Trong chất lỏng* (cùng khoảng cách vì góc không đổi): lực điện giảm $epsilon$ lần, $F' = frac(F, epsilon)$; trọng lực trừ lực đẩy Acsimet còn $(rho - rho_0) V g$:
    $ tan alpha = frac(F, epsilon (rho - rho_0) V g). $
    So sánh: $rho = epsilon (rho - rho_0)$, nên
    $ rho = frac(epsilon rho_0, epsilon - 1). $
    Ví dụ dầu hỏa $epsilon = 2$: $rho = 2 rho_0$.
  ],
)

// Bài 3
#vp-question(
  [Một thanh mảnh dài $L$ tích điện đều với mật độ $lambda$. \
    a) Tìm điện trường tại điểm $M$ trên đường trung trực của thanh, cách thanh $a$. \
    b) Chứng minh "định lí cung tròn": điện trường do một đoạn thẳng tích điện đều $lambda$ gây ra tại điểm $M$ cách đường thẳng chứa nó một khoảng $a$ bằng điện trường do một cung tròn tâm $M$, bán kính $a$, cùng mật độ $lambda$, chắn cùng góc nhìn, gây ra tại $M$.],
  type: "essay",
  sol: [
    b) (Chứng minh trước.) Phần tử $d ell$ của thanh nhìn từ $M$ dưới góc $d theta$, ở khoảng cách $r = frac(a, cos theta)$ ($theta$ đo từ pháp tuyến). Vì $d ell = frac(a thin d theta, cos^2 theta)$:
    $ d E = frac(k lambda d ell, r^2) = frac(k lambda, a) d theta. $
    Đúng bằng trường của phần tử cung tròn bán kính $a$ chắn cùng góc $d theta$ (điện tích $lambda a d theta$, khoảng cách $a$), và cùng phương. Cộng lại: hai trường bằng nhau.

    a) Thanh nhìn từ $M$ dưới góc $2 theta_0$ với $sin theta_0 = frac(L slash 2, sqrt(a^2 + L^2 slash 4))$. Cung tròn tương ứng cho trường dọc trung trực:
    $ E = frac(k lambda, a) integral_(-theta_0)^(theta_0) cos theta thin d theta = frac(2 k lambda sin theta_0, a) = frac(k lambda L, a sqrt(a^2 + L^2 slash 4)). $
    Kiểm tra: $a >> L$ cho $frac(k lambda L, a^2)$ (điện tích điểm); $L -> infinity$ cho $frac(2 k lambda, a)$ (dây vô hạn).
  ],
)

// Bài 4
#vp-question(
  [Một đĩa tròn mỏng bán kính $R$ tích điện đều với mật độ $sigma$. Tìm điện trường tại điểm trên trục cách tâm $z$ bằng hai cách: tích phân trực tiếp (chia đĩa thành các vòng) và dùng mẹo góc khối. Kiểm tra hai giới hạn $z >> R$ và $z << R$.],
  type: "essay",
  sol: [
    *Cách 1:* vành bán kính $r$, rộng $d r$ có điện tích $sigma 2 pi r thin d r$, gây ra trên trục (Ví dụ 1) $d E = frac(k sigma 2 pi r z thin d r, (r^2 + z^2)^(3 slash 2))$:
    $ E = 2 pi k sigma z [-frac(1, sqrt(r^2 + z^2))]_0^R = frac(sigma, 2 epsilon_0) (1 - frac(z, sqrt(z^2 + R^2))). $
    *Cách 2:* đĩa chắn góc khối $Omega = 2 pi (1 - cos beta)$ với $cos beta = frac(z, sqrt(z^2 + R^2))$; $E = frac(sigma Omega, 4 pi epsilon_0)$ cho cùng kết quả.

    *Giới hạn:* $z << R$: $E -> frac(sigma, 2 epsilon_0)$ (mặt phẳng vô hạn). $z >> R$: $1 - frac(z, sqrt(z^2 + R^2)) approx frac(R^2, 2 z^2)$, nên $E approx frac(sigma pi R^2, 4 pi epsilon_0 z^2) = frac(k Q, z^2)$ (điện tích điểm).
  ],
)

// Bài 5
#vp-question(
  [*(BAUPC)* Chọn gốc điện thế ở vô cùng. \
    a) Một quả cầu đặc tích điện đều. Tìm tỉ số điện thế ở tâm và ở mặt quả cầu. \
    b) Một khối lập phương đặc tích điện đều. Tìm tỉ số điện thế ở tâm và ở một đỉnh, *không tích phân*.],
  type: "essay",
  sol: [
    a) Điện thế ở mặt $V_R = frac(k Q, R)$. Từ tâm ra mặt: $V_0 - V_R = integral_0^R frac(k Q r, R^3) d r = frac(k Q, 2 R)$. Vậy $frac(V_0, V_R) = frac(3, 2)$.

    b) *Phân tích thứ nguyên:* với mật độ $rho$ cố định, điện thế tại một đỉnh của khối lập phương cạnh $a$ có dạng $V_("đỉnh")(a) = c rho a^2$ (vì $V tilde frac(Q, a) tilde frac(rho a^3, a)$).
    *Chồng chất:* khối cạnh $a$ gồm $8$ khối cạnh $frac(a, 2)$, và tâm của khối lớn là một đỉnh chung của cả $8$ khối nhỏ:
    $ V_("tâm")(a) = 8 V_("đỉnh")(frac(a, 2)) = 8 c rho frac(a^2, 4) = 2 V_("đỉnh")(a). $
    Tỉ số bằng $2$.
  ],
)

// Bài 6
#vp-question(
  [Một quả cầu bán kính $R$ tích điện dương đều với mật độ $rho$; người ta khoan một đường hầm thẳng hẹp qua tâm (hình). Một hạt khối lượng $m$, điện tích $-q$ được thả không vận tốc đầu ở miệng hầm. Bỏ qua trọng lực. Mô tả chuyển động của hạt và tìm thời gian hạt đi tới miệng hầm bên kia. Tốc độ cực đại bằng bao nhiêu?
    #align(center, hinh-bai-duong-ham())],
  type: "essay",
  sol: [
    Đường hầm hẹp không làm thay đổi đáng kể điện trường. Bên trong quả cầu $bold(E) = frac(rho, 3 epsilon_0) bold(x)$, nên lực lên hạt $F = -frac(q rho, 3 epsilon_0) x$ — lực hồi phục tuyến tính: hạt dao động điều hòa với
    $ omega = sqrt(frac(q rho, 3 epsilon_0 m)), quad t = frac(T, 2) = pi sqrt(frac(3 epsilon_0 m, q rho)). $
    Thời gian không phụ thuộc vị trí thả (trong quả cầu) — giống "đường hầm hấp dẫn" xuyên Trái Đất. Tốc độ cực đại tại tâm: $v_max = omega R = R sqrt(frac(q rho, 3 epsilon_0 m))$.
  ],
)

// Bài 7
#vp-question(
  [Bốn điện tích điểm giống nhau $q$ (khối lượng $m$ mỗi hạt) được giữ ở bốn đỉnh một hình vuông cạnh $a$. \
    a) Tính công cần thiết để tạo nên hệ này từ các điện tích ở xa vô cùng. \
    b) Thả đồng thời cả bốn điện tích. Tìm tốc độ của mỗi hạt khi chúng ở rất xa nhau.],
  type: "essay",
  sol: [
    a) Có $4$ cặp cách nhau $a$ (cạnh) và $2$ cặp cách nhau $a sqrt(2)$ (đường chéo):
    $ W = k q^2 (frac(4, a) + frac(2, a sqrt(2))) = frac(k q^2, a) (4 + sqrt(2)) approx 5,41 frac(k q^2, a). $
    b) Do đối xứng, bốn hạt luôn ở bốn đỉnh một hình vuông nở dần và có cùng tốc độ. Toàn bộ thế năng chuyển thành động năng: $4 dot frac(1, 2) m v^2 = W$, nên
    $ v = sqrt(frac((4 + sqrt(2)) k q^2, 2 m a)). $
  ],
)

// Bài 8
#vp-question(
  [Hai vỏ cầu kim loại mỏng, đồng tâm, bán kính $a < b$ (hình). \
    a) Vỏ trong mang điện tích $q$, vỏ ngoài nối đất. Tìm điện tích trên mỗi mặt của vỏ ngoài, điện thế của vỏ trong và điện trường ở mọi nơi. \
    b) Bây giờ vỏ ngoài cô lập, mang điện tích $Q$; vỏ trong được nối đất (qua một lỗ nhỏ trên vỏ ngoài). Tìm điện tích của vỏ trong và điện thế của vỏ ngoài.
    #align(center, hinh-bai-vo-cau())],
  type: "essay",
  sol: [
    a) Trong lòng kim loại vỏ ngoài $E = 0$: theo Gauss, mặt trong vỏ ngoài mang $-q$. Vỏ ngoài nối đất ($V = 0$) nên mặt ngoài không mang điện (nếu có điện tích $Q'$ thì điện thế ở vô cùng và ở vỏ khác nhau). Điện trường: $E = 0$ với $r < a$ và $r > b$; $E = frac(k q, r^2)$ với $a < r < b$. Điện thế vỏ trong:
    $ V_a = k q (frac(1, a) - frac(1, b)). $
    (Hệ chính là một tụ cầu $C = frac(q, V_a) = frac(4 pi epsilon_0 a b, b - a)$.)

    b) Gọi $q'$ là điện tích vỏ trong. Điện thế vỏ trong do cả hai vỏ: $V_a = frac(k q', a) + frac(k Q, b) = 0$, nên
    $ q' = -frac(a, b) Q, quad V_b = frac(k (Q + q'), b) = frac(k Q, b) (1 - frac(a, b)). $
    Vỏ trong nối đất *không* có điện tích bằng 0 — nó hút điện tích từ đất để giữ $V = 0$.
  ],
)

// Bài 9
#vp-question(
  [Một điện tích điểm $q$ đặt cách tâm một quả cầu kim loại nối đất bán kính $R$ một khoảng $d > R$ (hình). \
    a) Chứng minh hệ gồm $q$ và điện tích ảnh $q' = -frac(q R, d)$ đặt trên đường nối tâm, cách tâm $frac(R^2, d)$ cho điện thế bằng 0 trên mặt cầu. \
    b) Tìm lực hút giữa điện tích và quả cầu. \
    c) Nếu quả cầu cô lập và trung hòa thì phải bổ sung thêm điện tích ảnh nào?
    #align(center, hinh-bai-anh-cau())],
  type: "essay",
  sol: [
    a) Điểm $P$ trên mặt cầu, $angle P O q = gamma$. Khoảng cách từ $P$ tới $q$: $r_1 = sqrt(R^2 + d^2 - 2 R d cos gamma)$; tới ảnh: $r_2 = sqrt(R^2 + frac(R^4, d^2) - 2 frac(R^3, d) cos gamma) = frac(R, d) r_1$. Vậy $frac(k q, r_1) + frac(k q', r_2) = frac(k q, r_1) - frac(k q R slash d, R r_1 slash d) = 0$ với mọi $gamma$.

    b) Khoảng cách giữa $q$ và ảnh: $d - frac(R^2, d) = frac(d^2 - R^2, d)$:
    $ F = frac(k q |q'|, (d - R^2 slash d)^2) = frac(k q^2 R d, (d^2 - R^2)^2). $
    Khi $d >> R$: $F approx frac(k q^2 R, d^3)$; khi $q$ rất sát mặt cầu ($d - R = delta << R$): $F approx frac(k q^2, 4 delta^2)$ — như mặt phẳng.

    c) Quả cầu trung hòa: thêm điện tích $-q' = frac(q R, d)$ đặt tại *tâm* (vẫn giữ mặt cầu đẳng thế, tổng điện tích bằng 0).
  ],
)

// Bài 10
#vp-question(
  [Tụ $C_1 = 2 thin mu"F"$ được tích điện đến $U_1 = 100 thin "V"$, tụ $C_2 = 3 thin mu"F"$ được tích điện đến $U_2 = 50 thin "V"$. Đóng khóa $K$ để nối các bản cùng dấu với nhau (hình). \
    a) Tìm hiệu điện thế cuối và nhiệt lượng tỏa ra. \
    b) Làm lại nếu nối các bản trái dấu với nhau. \
    c) Nhiệt lượng ở câu a có phụ thuộc điện trở dây nối không? Nếu dây không có điện trở thì năng lượng đi đâu?
    #align(center, hinh-bai-hai-tu())],
  type: "essay",
  sol: [
    a) Bảo toàn điện tích: $U = frac(C_1 U_1 + C_2 U_2, C_1 + C_2) = frac(200 + 150, 5) = 70 thin "V"$. Năng lượng giảm:
    $ Q_("nhiệt") = frac(C_1 C_2 (U_1 - U_2)^2, 2 (C_1 + C_2)) = frac(6 dot 10^(-12) dot 2500, 2 dot 5 dot 10^(-6)) = 1,5 dot 10^(-3) thin "J". $
    b) Nối trái dấu: $U = frac(C_1 U_1 - C_2 U_2, C_1 + C_2) = 10 thin "V"$; $Q_("nhiệt") = frac(C_1 C_2 (U_1 + U_2)^2, 2 (C_1 + C_2)) = 13,5 dot 10^(-3) thin "J"$.

    c) Không phụ thuộc điện trở — chỉ do bảo toàn điện tích và năng lượng (giống va chạm mềm: $frac(C_1 C_2, C_1 + C_2)$ đóng vai trò "khối lượng rút gọn"). Dây có điện trở nhỏ thì dòng lớn, tỏa nhiệt nhanh hơn nhưng tổng nhiệt như nhau. Nếu dây hoàn toàn không điện trở, mạch có độ tự cảm, điện tích dao động và năng lượng bị bức xạ thành sóng điện từ.
  ],
)

// Bài 11
#vp-question(
  [Một tụ phẳng diện tích bản $S$, khoảng cách hai bản $d$. Đưa vào giữa hai bản (song song với các bản) một tấm kim loại dày $t < d$. \
    a) Tìm điện dung mới. Vị trí của tấm có ảnh hưởng không? \
    b) Tìm công cần thiết để rút tấm kim loại ra nếu: (i) tụ đã ngắt khỏi nguồn, điện tích $Q$; (ii) tụ luôn nối với nguồn hiệu điện thế $U$. \
    c) Thay tấm kim loại bằng tấm điện môi cùng bề dày, hằng số điện môi $epsilon$. Tìm điện dung.],
  type: "essay",
  sol: [
    a) Tấm kim loại là khối đẳng thế, trong nó $E = 0$; hệ tương đương hai tụ nối tiếp có tổng khoảng cách $d - t$: $C' = frac(epsilon_0 S, d - t)$, không phụ thuộc vị trí tấm.

    b) (i) $Q$ không đổi: $A = W_("sau") - W_("trước") = frac(Q^2, 2) (frac(d, epsilon_0 S) - frac(d - t, epsilon_0 S)) = frac(Q^2 t, 2 epsilon_0 S) > 0$ — phải sinh công vì tấm bị hút vào tụ.

    (ii) $U$ không đổi: năng lượng tụ giảm $frac(U^2, 2)(C' - C)$, nhưng điện tích $U (C' - C)$ bị đẩy ngược về nguồn, nguồn nhận năng lượng $U^2 (C' - C)$. Công cần thiết:
    $ A = U^2 (C' - C) - frac(U^2, 2) (C' - C) = frac(U^2, 2) (C' - C) = frac(epsilon_0 S U^2 t, 2 d (d - t)). $
    c) Hai lớp nối tiếp (không khí dày $d - t$, điện môi dày $t$): $C'' = frac(epsilon_0 S, d - t + t slash epsilon)$. Giới hạn $epsilon -> infinity$ trở về trường hợp tấm kim loại.
  ],
)

// Bài 12
#vp-question(
  [Một tụ phẳng diện tích bản $S$, bản $A$ cố định, bản $B$ gắn vào lò xo độ cứng $k$; khi chưa tích điện, khoảng cách hai bản là $d_0$ (hình). Nối tụ với nguồn hiệu điện thế $U$ không đổi. \
    a) Viết điều kiện cân bằng cho độ dịch chuyển $x$ của bản $B$. \
    b) Chứng minh khi $U$ vượt quá một giá trị tới hạn $U_c$ thì không còn vị trí cân bằng (bản $B$ "sập" vào bản $A$). Tìm $U_c$ và độ dịch chuyển tương ứng.
    #align(center, hinh-bai-tu-lo-xo())],
  type: "essay",
  sol: [
    a) Lực hút giữa hai bản khi khoảng cách là $d_0 - x$: $F = frac(epsilon_0 S U^2, 2 (d_0 - x)^2)$. Cân bằng: $k x = frac(epsilon_0 S U^2, 2 (d_0 - x)^2)$, tức
    $ U^2 = frac(2 k, epsilon_0 S) x (d_0 - x)^2. $
    b) Hàm $f(x) = x (d_0 - x)^2$ trên $[0, d_0]$ có $f' = (d_0 - x)(d_0 - 3 x)$, đạt cực đại tại $x = frac(d_0, 3)$, $f_max = frac(4 d_0^3, 27)$. Nếu $U^2 > frac(2 k, epsilon_0 S) f_max$ thì phương trình vô nghiệm — lực điện luôn thắng lực đàn hồi:
    $ U_c = sqrt(frac(8 k d_0^3, 27 epsilon_0 S)), quad x_c = frac(d_0, 3). $
    Với $U < U_c$ có hai nghiệm; nghiệm $x < frac(d_0, 3)$ là cân bằng bền (độ cứng hiệu dụng $k - frac(epsilon_0 S U^2, (d_0 - x)^3) > 0$). Hiện tượng "pull-in" này là giới hạn hoạt động của các vi cơ cấu chấp hành tĩnh điện (MEMS).
  ],
)

// Bài 13
#vp-question(
  [*(Giới hạn Rayleigh)* Một giọt chất lỏng hình cầu bán kính $R$, hệ số căng mặt ngoài $gamma$, dẫn điện và tích điện $Q$. Áp suất phụ do căng mặt ngoài là $frac(2 gamma, R)$ (hướng vào trong). Tìm điện tích lớn nhất giọt có thể mang mà không bị vỡ (khi áp suất tĩnh điện vượt áp suất căng mặt ngoài). Áp dụng cho giọt nước $R = 1 thin "mm"$, $gamma = 0,072 thin "N/m"$.],
  type: "essay",
  sol: [
    Giọt dẫn điện nên điện tích nằm trên mặt với $sigma = frac(Q, 4 pi R^2)$, áp suất tĩnh điện $frac(sigma^2, 2 epsilon_0)$ hướng ra ngoài. Giọt bền khi
    $ frac(sigma^2, 2 epsilon_0) <= frac(2 gamma, R) quad <=> quad Q^2 <= 64 pi^2 epsilon_0 gamma R^3. $
    $ Q_max = 8 pi sqrt(epsilon_0 gamma R^3). $
    *Số:* $Q_max = 8 pi sqrt("8,85" dot 10^(-12) dot "0,072" dot 10^(-9)) approx 8 pi dot 2,5 dot 10^(-11) approx 6,3 dot 10^(-10) thin "C"$. Vượt giới hạn này, giọt phóng ra các tia nhỏ — nguyên lí của kĩ thuật phun điện (electrospray).
  ],
)

// Bài 14
#vp-question(
  [Hai lưỡng cực điện giống nhau, mômen $p$, đặt cách nhau $r$ (lớn so với kích thước lưỡng cực). Tìm thế năng tương tác và lực giữa chúng khi: (a) hai lưỡng cực nằm trên cùng một trục, cùng chiều; (b) đặt song song cạnh nhau, vuông góc với đường nối tâm, cùng chiều; (c) như (b) nhưng ngược chiều. Cấu hình nào bền?],
  type: "essay",
  sol: [
    Thế năng của lưỡng cực thứ hai trong trường của lưỡng cực thứ nhất: $U = -bold(p)_2 dot bold(E)_1$.

    a) Trên trục: $E_1 = frac(2 k p, r^3)$ cùng chiều $bold(p)$: $U = -frac(2 k p^2, r^3)$. Lực $F = -frac(d U, d r) = -frac(6 k p^2, r^4)$: *hút*, độ lớn $frac(6 k p^2, r^4)$.

    b) Trên mặt trung trực: $E_1 = frac(k p, r^3)$ *ngược* chiều $bold(p)$: $U = +frac(k p^2, r^3)$, lực đẩy $frac(3 k p^2, r^4)$.

    c) Ngược chiều: $U = -frac(k p^2, r^3)$, lực hút $frac(3 k p^2, r^4)$.

    Cấu hình (a) có thế năng thấp nhất — các lưỡng cực có xu hướng xếp "đầu nối đuôi" thành chuỗi (như trong chất điện lưu biến); cấu hình (b) không bền (chúng sẽ quay để trở thành (c)).
  ],
)

// Bài 15
#vp-question(
  [*(Hằng số Madelung một chiều)* Một chuỗi vô hạn các ion có điện tích lần lượt $+q$, $-q$ xen kẽ, cách đều nhau $a$ trên một đường thẳng (hình). \
    a) Tìm điện thế tại vị trí một ion $+q$ do tất cả các ion khác gây ra. \
    b) Tìm công tối thiểu để tách một ion ra xa vô cùng (các ion khác giữ cố định). \
    c) Tìm năng lượng liên kết tính trên một ion của cả chuỗi.
    #align(center, hinh-bai-chuoi())],
  type: "essay",
  sol: [
    a) Hai bên ion đang xét, ở khoảng cách $n a$ có hai ion điện tích $(-1)^n q$:
    $ V = 2 frac(k q, a) (-1 + frac(1, 2) - frac(1, 3) + frac(1, 4) - dots) = -frac(2 k q ln 2, a), $
    dùng $ln 2 = 1 - frac(1, 2) + frac(1, 3) - dots$

    b) Công tối thiểu bằng $-q V = frac(2 k q^2 ln 2, a) approx 1,39 frac(k q^2, a)$.

    c) Năng lượng của cả chuỗi $W = frac(1, 2) sum_i q_i V_i$ (thừa số $frac(1, 2)$ để mỗi cặp chỉ được tính một lần), nên năng lượng trên một ion $frac(1, 2) q V = -frac(k q^2 ln 2, a)$ — bằng *một nửa* công ở câu b. Hệ số $2 ln 2 approx 1,386$ là *hằng số Madelung* của mạng một chiều; trong tinh thể NaCl ba chiều, hằng số này bằng $1,748$.
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
