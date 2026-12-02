#import "../../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . du-an/tai-lieu-hsg/bao-toan.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/bao-toan.typ (bản đề bài cho học sinh)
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
  center-text: "CHUYÊN ĐỀ: CÁC ĐỊNH LUẬT BẢO TOÀN",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Bồi dưỡng HSG Vật lý — Các định luật bảo toàn",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Các định luật bảo toàn — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Các định luật bảo toàn — Bồi dưỡng Học sinh giỏi Vật lý",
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
// Quy ước: x sang phải, y lên trên. Không đặt tên biến trùng ký hiệu toán (alpha, phi, theta...).
// ============================================================================

// Hình 1: lựu đạn nổ ở đỉnh quỹ đạo thành hai mảnh bằng nhau: tam giác động lượng p = p1 + p2.
#let hinh-no() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  // quỹ đạo trước khi nổ
  parametric(t => t, t => 2.2 - 0.2 * t * t, domain: (-3.0, 0), samples: 40, stroke: (paint: luma(55%), thickness: 0.7pt, dash: "dashed"))
  let O = (0, 2.2)
  draw.circle(O, radius: 0.12, fill: colors.slate, stroke: none)
  // tỉ lệ: 1 đơn vị = 10 kg.m/s
  let s = 0.1
  vector(O, add(O, (2.0 * 10 * s, 0)), label: $bold(p)$, kind: "momentum", width: 1.4pt, pos: "north")
  vector(O, add(O, (0, -20 * s)), label: $bold(p)_1$, kind: "momentum", width: 1.2pt, pos: "west")
  vector(add(O, (0, -20 * s)), add(O, (20 * s, 0)), label: $bold(p)_2$, kind: "momentum", width: 1.2pt, at: 0.5, side: -1)
  // hướng bay của mảnh 2
  draw.line(O, add(O, (1.4, 1.4)), stroke: (paint: colors.red, thickness: 0.9pt, dash: "dashed"), mark: head(colors.red, size: 0.7))
  draw.content(add(O, (1.75, 1.45)), text(fill: colors.red, size: 8.5pt)[mảnh 2])
  arc-mark(O, 0.6, 0deg, 45deg, label: $45 degree$, label-gap: 0.32)
})

// Hình 2: đồ thị thế năng: cực tiểu (bền), cực đại (không bền), các điểm quay lui với cơ năng E.
#let hinh-the-nang() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let U(x) = 1.3 - calc.exp(-calc.pow(x - 2, 2) / 0.5) + 0.9 * calc.exp(-calc.pow(x - 4, 2) / 0.4) + 0.12 * calc.pow(x - 3, 2)
  axes(origin: (0, 0), x: (0, 6.2), y: (0, 3.2), x-label: $x$, y-label: $U$, origin-label: $O$)
  plot(x => calc.min(U(x), 3.1), domain: (0.25, 5.75), samples: 120, stroke: 1.4pt + colors.blue)
  let E = 1.65
  draw.line((0, E), (6.0, E), stroke: (paint: colors.red, thickness: 0.9pt, dash: "dashed"))
  tag((6.0, E), text(fill: colors.red)[$E$], pos: "east", gap: 0.08)
  // các điểm quay lui: nghiệm của U(x) = E, tìm số
  let roots = ()
  let prev = U(0.25) - E
  for i in range(1, 551) {
    let x = 0.25 + i * 0.01
    let cur = U(x) - E
    if prev * cur < 0 { roots.push(x) }
    prev = cur
  }
  for (k, x) in roots.enumerate() {
    draw.line((x, 0), (x, E), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dotted"))
    draw.circle((x, E), radius: 0.06, fill: colors.red, stroke: none)
    tag((x, 0), $x_#(k + 1)$, pos: "south", gap: 0.08)
  }
  // cực tiểu tại x ~ 2.2 và cực đại cục bộ
  draw.content((2.0, 0.2), text(size: 8pt)[bền])
  draw.content((4.0, 2.6), text(size: 8pt)[không bền])
})

// Hình 3: định lí Koenig: vận tốc mỗi vật = vận tốc khối tâm + vận tốc đối với khối tâm.
#let hinh-koenig() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let A = (0, 0)
  let B = (3.2, 0.6)
  let C = lerp(A, B, 1 / 3)
  draw.circle(A, radius: 0.28, fill: fills.blue, stroke: 0.9pt + colors.blue)
  draw.circle(B, radius: 0.2, fill: fills.red, stroke: 0.9pt + colors.red)
  draw.content(A, text(size: 8pt)[$m_1$])
  draw.content(B, text(size: 8pt)[$m_2$])
  draw.line(A, B, stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.circle(C, radius: 0.06, fill: black)
  tag(C, $C$, pos: "south", gap: 0.12)
  let vc = (1.1, 0.9)
  velocity(C, add(C, vc), label: $bold(v)_C$, pos: "north")
  velocity(A, add(A, (0.2, 1.6)), label: $bold(v)_1$, pos: "west")
  vector(A, add(A, vc), kind: "velocity", faded: true, width: 1pt, dash: "dashed")
  vector(add(A, vc), add(A, (0.2, 1.6)), label: $bold(v)'_1$, kind: "accel", width: 1pt, at: 0.5, side: -1)
  velocity(B, add(B, (2.0, -0.3)), label: $bold(v)_2$, pos: "east")
  draw.content((1.8, -0.75), text(size: 8.5pt)[$K = frac(1, 2) M v_C^2 + sum frac(1, 2) m_i v_i'^2$])
})

// Hình 4: va chạm đàn hồi xuyên tâm: trong hệ khối tâm vận tốc mỗi vật chỉ đổi chiều.
#let hinh-va-cham() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let hang(y, nhan, u1, u2, l1, l2) = {
    draw.content((-0.5, y), anchor: "east", text(size: 8.5pt, nhan))
    let (x1, x2) = (0.4, 3.8)
    draw.circle((x1, y), radius: 0.3, fill: fills.blue, stroke: 0.9pt + colors.blue)
    draw.circle((x2, y), radius: 0.22, fill: fills.red, stroke: 0.9pt + colors.red)
    draw.content((x1, y), text(size: 7.5pt)[$m_1$])
    draw.content((x2, y), text(size: 7.5pt)[$m_2$])
    let s1 = if u1 > 0 { 1 } else { -1 }
    let s2 = if u2 > 0 { 1 } else { -1 }
    velocity((x1 + 0.3 * s1, y), (x1 + 0.3 * s1 + u1, y), label: l1, pos: "north")
    velocity((x2 + 0.22 * s2, y), (x2 + 0.22 * s2 + u2, y), label: l2, pos: "north")
  }
  hang(1.8, [Trước va chạm:], 0.6, -0.9, $bold(u)_1$, $bold(u)_2$)
  hang(0.6, [Sau va chạm:], -0.6, 0.9, $-bold(u)_1$, $-bold(u)_2$)
  draw.content((2.1, -0.25), text(size: 8.5pt)[Trong hệ khối tâm: $m_1 bold(u)_1 + m_2 bold(u)_2 = bold(0)$])
})

// Hình 5: vòng tròn động lượng cho va chạm đàn hồi, m2 đứng yên, m1 > m2: p = p1' + p2'.
#let hinh-vong-dong-luong() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let p = 4.2
  let k = 0.6
  // m1/(m1+m2) = 0.6 -> m1 = 1.5 m2
  let O = (0, 0)
  let P = (p, 0)
  let C = (k * p, 0)
  let rr = (1 - k) * p
  draw.circle(C, radius: rr, stroke: (paint: luma(45%), thickness: 0.7pt, dash: "dashed"))
  dot(C, label: none)
  let Q = add(C, (rr * calc.cos(120deg), rr * calc.sin(120deg)))
  vector(O, P, label: $bold(p)$, kind: "momentum", width: 1.3pt, pos: "east")
  vector(O, Q, label: $bold(p)'_1$, kind: "momentum", width: 1.2pt, at: 0.55, side: 1)
  vector(Q, P, label: $bold(p)'_2$, kind: "momentum", width: 1.2pt, at: 0.5, side: 1)
  // tiếp tuyến: góc lệch cực đại
  let tmax = calc.asin(rr / (k * p))
  draw.line(O, polar(4.4, tmax, origin: O), stroke: (paint: colors.red, thickness: 0.6pt, dash: "dotted"))
  arc-mark(O, 0.9, 0deg, tmax, label: $theta_max$, label-gap: 0.55)
  tag(C, $C'$, pos: "south", gap: 0.12)
  dimension(O, C, $frac(m_1, m_1 + m_2) p$, offset: -0.75)
})

// Hình 6: vật m2 chạy tới va vào lò xo gắn với m1 đang đứng yên; lò xo nén cực đại khi hai vật cùng vận tốc.
#let hinh-hai-vat-lo-xo() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.4, 0), (5.6, 0))
  mass((0.5, 0.35), w: 0.8, h: 0.7, label: $m_1$)
  spring((0.9, 0.35), (2.6, 0.35), turns: 7)
  mass((3.7, 0.35), w: 0.8, h: 0.7, label: $m_2$)
  velocity((4.1, 0.95), (3.1, 0.95), label: $bold(v)_0$, pos: "west")
  draw.content((1.75, 0.85), text(size: 8pt)[$k$])
  draw.content((2.6, -0.8), text(size: 8.5pt)[Nén cực đại: $v_1 = v_2 = v_C$, $frac(1, 2) k x_max^2 = frac(1, 2) mu v_0^2$])
})

// Hình 7: vật trên mặt bàn nhẵn nối dây luồn qua lỗ O; kéo dây làm r giảm, vật quay nhanh lên (L bảo toàn).
#let hinh-lo-ban() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  draw.circle(O, radius: (2.6, 1.0), fill: rgb(241, 245, 249), stroke: 0.6pt + luma(55%))
  draw.circle(O, radius: (2.0, 0.75), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.circle(O, radius: (1.0, 0.375), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.circle(O, radius: 0.07, fill: black)
  let A = (2.0, 0)
  let B = (1.0, 0)
  draw.line(O, A, stroke: 0.9pt + pal.rope)
  draw.line(O, (0, -1.8), stroke: 0.9pt + pal.rope)
  force((0, -1.4), (0, -2.0), label: $bold(F)$, pos: "east")
  draw.circle(A, radius: 0.12, fill: colors.red, stroke: none)
  draw.circle(B, radius: 0.12, fill: colors.red.lighten(40%), stroke: none)
  velocity(A, add(A, (0, 0.55)), label: $bold(v)_0$, pos: "east")
  velocity(B, add(B, (0, 1.1)), label: $bold(v)$, pos: "west")
  tag(A, $r_0$, pos: "south", gap: 0.15)
  tag(B, $r$, pos: "south", gap: 0.15)
  draw.content((3.6, 0.6), text(size: 8.5pt)[$m v r = m v_0 r_0$])
})

// Hình 8: giản đồ x–t của ba bi giống nhau va chạm đàn hồi: các đường thế giới như đi xuyên qua nhau.
#let hinh-x-t() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  axes(origin: (0, 0), x: (0, 4.6), y: (0, 3.3), x-label: $x$, y-label: $t$, origin-label: $O$)
  let ws = (((0.4, 0), (4.2, 3.0)), ((2.0, 0), (1.0, 3.0)), ((3.6, 0), (0.6, 3.0)))
  let cs = (colors.blue, colors.red, colors.green)
  for (i, (a, b)) in ws.enumerate() {
    draw.line(a, b, stroke: (paint: cs.at(i), thickness: 0.8pt, dash: "dashed"))
  }
  // giao điểm = va chạm
  let giao(p1, p2, q1, q2) = {
    let (x1, y1) = p1
    let (x2, y2) = p2
    let (x3, y3) = q1
    let (x4, y4) = q2
    let d = (x1 - x2) * (y3 - y4) - (y1 - y2) * (x3 - x4)
    let t = ((x1 - x3) * (y3 - y4) - (y1 - y3) * (x3 - x4)) / d
    (x1 + t * (x2 - x1), y1 + t * (y2 - y1))
  }
  for (i, j) in ((0, 1), (0, 2), (1, 2)) {
    let (a, b) = ws.at(i)
    let (c, d) = ws.at(j)
    draw.circle(giao(a, b, c, d), radius: 0.08, fill: black)
  }
  draw.content((2.3, 3.55), text(size: 8.5pt)[Ba bi: tối đa $3$ va chạm])
})


// ---------------------------------------------------------------------------
// HÌNH VÍ DỤ
// ---------------------------------------------------------------------------

// Ví dụ 2: thuyền dài l, hai người ở hai đầu đổi chỗ cho nhau.
#let hinh-thuyen() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((-0.8, -0.6), (5.6, 0.25), fill: fills.sky, stroke: none)
  for x in range(8) { draw.arc((-0.6 + x * 0.8, 0.25), start: 180deg, stop: 360deg, radius: (0.4, 0.06), anchor: "origin", stroke: 0.5pt + colors.blue) }
  draw.line((0, 0.6), (4.8, 0.6), (4.4, 0), (0.4, 0), close: true, fill: materials.wood, stroke: 0.8pt + rgb("#8b5a2b"))
  mass((0.4, 1.05), w: 0.4, h: 0.9, label: text(size: 7pt)[$m_1$], fill: fills.blue, stroke: 0.7pt + colors.blue)
  mass((4.4, 0.95), w: 0.36, h: 0.7, label: text(size: 7pt)[$m_2$], fill: fills.red, stroke: 0.7pt + colors.red)
  draw.bezier((0.6, 1.7), (4.2, 1.7), (1.8, 2.4), (3.0, 2.4), stroke: 0.6pt, mark: head(black, size: 0.6, start: true))
  dimension((0, 0.6), (4.8, 0.6), $ell$, offset: -1.55)
  draw.content((2.4, 0.3), text(size: 8pt)[$M$])
})

// Ví dụ 3: thế năng tương tác U(x) = -α/x + β/x² (α = 2, β = 1): cực tiểu tại x0 = 2β/α.
#let hinh-the-phan-tu() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let sy = 1.1
  let U(x) = -2 / x + 1 / (x * x)
  draw.line((0, 0), (5.4, 0), stroke: 0.6pt, mark: head(black, size: 0.6))
  draw.line((0, -1.5), (0, 2.0), stroke: 0.6pt, mark: head(black, size: 0.6))
  tag((5.4, 0), $x$, pos: "east", gap: 0.05)
  tag((0, 2.0), $U$, pos: "north", gap: 0.05)
  tag((0, 0), $O$, pos: "south-west", gap: 0.05)
  plot(x => calc.min(U(x) * sy, 1.9), domain: (0.42, 5.2), samples: 150, stroke: 1.4pt + colors.blue)
  draw.line((1.0, 0), (1.0, -sy), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dotted"))
  draw.line((0, -sy), (1.0, -sy), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dotted"))
  tag((1.0, 0), $x_0$, pos: "north", gap: 0.1)
  tag((0, -sy), $U_min$, pos: "west", gap: 0.08)
  draw.line((1.6, 0), (1.6, -sy), stroke: 0.5pt, mark: head(black, size: 0.5, start: true))
  draw.content((1.75, -0.55), anchor: "west", text(size: 8pt)[năng lượng phân li])
})

// Ví dụ 4: bóng tennis đặt trên bóng rổ, thả rơi từ độ cao h.
#let hinh-chong-bong() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let panel(cx, sau) = {
    ground((cx - 1.0, 0), (cx + 1.0, 0))
    let C1 = (cx, 0.6)
    draw.circle(C1, radius: 0.6, fill: fills.orange, stroke: 0.9pt + colors.orange)
    let C2 = (cx, 1.45)
    draw.circle(C2, radius: 0.25, fill: rgb("#d9f99d"), stroke: 0.9pt + colors.green)
    if sau {
      velocity((cx + 0.8, 0.4), (cx + 0.8, 1.0), label: $v$, pos: "east")
      velocity((cx + 0.45, 1.75), (cx + 0.45, 1.15), label: $v$, pos: "east")
    } else {
      velocity((cx + 0.8, 1.0), (cx + 0.8, 0.4), label: $v$, pos: "east")
      velocity((cx + 0.45, 1.75), (cx + 0.45, 1.15), label: $v$, pos: "east")
    }
  }
  panel(0, false)
  draw.content((0, -0.5), text(size: 8.5pt)[(a) ngay trước khi chạm đất])
  panel(3.6, true)
  draw.content((3.6, -0.5), text(size: 8.5pt)[(b) bóng rổ vừa nảy lên])
})

// Ví dụ 5: con lắc thử đạn — khối gỗ M treo hai dây, đạn m bay ngang cắm vào, hệ lên cao h.
#let hinh-con-lac-thu-dan() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  support((0.6, 3.0), (3.4, 3.0), side: "up", n: 10)
  let goc = 35deg
  for x0 in (1.4, 2.6) {
    draw.line((x0, 3.0), (x0, 1.0), stroke: 0.8pt + luma(30%))
    draw.line((x0, 3.0), add((x0, 3.0), (calc.sin(goc), -calc.cos(goc)), s: 2.0), stroke: (paint: luma(55%), thickness: 0.6pt, dash: "dashed"))
  }
  draw.rect((1.1, 0.4), (2.9, 1.0), fill: materials.wood, stroke: 0.8pt + rgb("#8b5a2b"))
  let dx = 2.0 * calc.sin(goc)
  let dy = 2.0 * (1 - calc.cos(goc))
  draw.rect((1.1 + dx, 0.4 + dy), (2.9 + dx, 1.0 + dy), stroke: (paint: rgb("#8b5a2b"), thickness: 0.7pt, dash: "dashed"))
  draw.circle((-0.3, 0.7), radius: 0.08, fill: colors.slate, stroke: none)
  velocity((-0.15, 0.7), (0.75, 0.7), label: $bold(v)$, pos: "north")
  dimension((4.0 + 0.0, 0.4), (4.0, 0.4 + dy), $h$, offset: 0)
  draw.line((2.9, 0.4), (4.1, 0.4), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dotted"))
  draw.line((2.9 + dx, 0.4 + dy), (4.1, 0.4 + dy), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dotted"))
  draw.content((2.0, 0.7), text(size: 8pt)[$M$])
  draw.content((-0.3, 0.35), text(size: 8pt)[$m$])
})

// Ví dụ 9: độ cao của bóng nảy theo thời gian với hệ số phục hồi e = 0,8.
#let hinh-bong-nay() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let e = 0.8
  let (sx, sy) = (1.1, 1.6)
  axes(origin: (0, 0), x: (0, 5.2), y: (0, 1.7), x-label: $t$, y-label: $y$, origin-label: $O$)
  let t0 = 0.5
  // rơi từ h = 1 lúc t = 0
  plot(t => (1 - (t / t0) * (t / t0)) * sy, domain: (0, t0), samples: 30, origin: (0, 0), scale: (sx, 1), stroke: 1.2pt + colors.red)
  let ts = t0
  let v = 1.0
  for n in range(1, 8) {
    v = v * e
    let T = 2 * t0 * v
    let a = ts
    plot(t => 4 * v * v * (t - a) * (a + T - t) / (T * T) * sy, domain: (a, a + T), samples: 30, scale: (sx, 1), stroke: 1.2pt + colors.red)
    ts = a + T
  }
  tag((0, sy), $h$, pos: "west", gap: 0.08)
  draw.line((0, sy * e * e), (2.3, sy * e * e), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dotted"))
  tag((0, sy * e * e), $e^2 h$, pos: "west", gap: 0.08)
})

// Ví dụ 10: ba quả cầu treo thẳng hàng; quả m1 được kéo lên độ cao h.
#let hinh-cradle() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  support((-0.6, 2.8), (3.6, 2.8), side: "up", n: 12)
  let c2 = (1.48, 0.8)
  let c3 = (1.48 + 0.4 + 0.55, 0.8)
  let c1r = (1.48 - 0.4 - 0.28, 0.8)
  for (c, r) in ((c2, 0.4), (c3, 0.55)) {
    draw.line((c.at(0), 2.8), (c.at(0), c.at(1) + r), stroke: 0.7pt + luma(30%))
  }
  draw.circle(c2, radius: 0.4, fill: fills.amber, stroke: 0.8pt + colors.amber)
  draw.circle(c3, radius: 0.55, fill: fills.orange, stroke: 0.8pt + colors.orange)
  let L = 2.8 - 0.8
  let goc = 38deg
  let piv = (c1r.at(0), 2.8)
  let c1 = add(piv, (-calc.sin(goc), -calc.cos(goc)), s: L)
  draw.line(piv, (c1r.at(0), 0.8 + 0.28), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.line(piv, c1, stroke: 0.7pt + luma(30%))
  draw.circle(c1, radius: 0.28, fill: fills.blue, stroke: 0.8pt + colors.blue)
  draw.circle(c1r, radius: 0.28, stroke: (paint: colors.blue, thickness: 0.6pt, dash: "dashed"))
  for (c, nhan) in ((c1, $m_1$), (c2, $m_2$), (c3, $m_3$)) { draw.content(c, text(size: 7.5pt, nhan)) }
  draw.line(c1, (-1.3, c1.at(1)), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dotted"))
  draw.line(c1r, (-1.3, c1r.at(1)), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dotted"))
  dimension((-1.2, c1r.at(1)), (-1.2, c1.at(1)), $h$, offset: 0)
})

// ---------------------------------------------------------------------------
// HÌNH BÀI TẬP
// ---------------------------------------------------------------------------

// Bài 2: đại bác trên mặt ngang nhẵn, nòng nghiêng α; đạn có vận tốc u đối với nòng.
#let hinh-bai-dai-bac() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.8, 0), (4.2, 0))
  let goc = 30deg
  draw.circle((0.6, 0.35), radius: 0.35, fill: luma(45%), stroke: none)
  draw.circle((1.8, 0.35), radius: 0.35, fill: luma(45%), stroke: none)
  draw.rect((0.2, 0.55), (2.2, 0.95), fill: luma(70%), stroke: 0.7pt)
  let O = (1.2, 0.95)
  let u = (calc.cos(goc), calc.sin(goc))
  let n = (-calc.sin(goc), calc.cos(goc))
  draw.line(add(O, n, s: 0.15), add(add(O, u, s: 2.0), n, s: 0.1), add(add(O, u, s: 2.0), n, s: -0.1), add(O, n, s: -0.15), close: true, fill: luma(55%), stroke: 0.6pt)
  arc-mark(O, 0.7, 0deg, goc, label: $alpha$, label-gap: 0.2)
  draw.line(O, add(O, (1.1, 0)), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  velocity(add(O, u, s: 2.15), add(O, u, s: 3.2), label: $bold(u)$, pos: "north-west")
  velocity((0.1, 1.5), (-0.7, 1.5), label: $bold(V)$, pos: "north")
})

// Bài 3: vật nhỏ m trượt tới máng cong (một phần tư đường tròn) trên khối M đặt trên sàn nhẵn.
#let hinh-bai-mang() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.6, 0), (5.0, 0))
  let R = 1.6
  let C = (2.2, R)
  draw.line((2.2, 0), (4.2, 0), (4.2, R + 0.2), (3.8, R + 0.2), (3.8, R), close: false, stroke: none)
  draw.line((2.2, 0), (4.2, 0), (4.2, R + 0.2), (C.at(0) + R, R + 0.2), (C.at(0) + R, R), close: true, fill: materials.mass, stroke: none)
  draw.arc(C, start: 270deg, stop: 360deg, radius: R, anchor: "origin", fill: white, stroke: 0.9pt + pal.mass)
  draw.line((2.2, 0), (4.2, 0), (4.2, R + 0.2), (C.at(0) + R, R + 0.2), stroke: 0.9pt + pal.mass)
  draw.content((3.75, 0.35), text(fill: pal.mass)[$M$])
  mass((0.4, 0.2), w: 0.4, h: 0.4, label: text(size: 7pt)[$m$])
  velocity((0.7, 0.55), (1.5, 0.55), label: $bold(v)_0$, pos: "east")
})

// Bài 4: m1 tựa tường, lò xo bị nén giữa m1 và m2 trên sàn nhẵn.
#let hinh-bai-lo-xo-tuong() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  floor-wall((0, 0), width: 4.2, height: 1.2)
  mass((0.4, 0.35), w: 0.8, h: 0.7, label: $m_1$)
  spring((0.8, 0.35), (2.2, 0.35), turns: 9)
  mass((2.6, 0.35), w: 0.8, h: 0.7, label: $m_2$)
  draw.content((1.5, 0.85), text(size: 8pt)[$k$, nén $x_0$])
})

// Bài 7: quả bi chạy tới va vào hai bi giống hệt đang chạm nhau, nhắm đúng điểm tiếp xúc.
#let hinh-bai-ba-bi() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let r = 0.45
  let A = (0, 0)
  let B = (2 * r * calc.sqrt(3) + 0.9, r)
  let Cc = (2 * r * calc.sqrt(3) + 0.9, -r)
  for c in (A, B, Cc) { draw.circle(c, radius: r, fill: fills.gray, stroke: 0.9pt + colors.slate) }
  velocity((-1.6, 0), (-0.55, 0), label: $bold(v)$, pos: "north")
  let A2 = (B.at(0) - 2 * r * calc.cos(30deg), 0)
  draw.circle(A2, radius: r, stroke: (paint: colors.slate, thickness: 0.6pt, dash: "dashed"))
  draw.line(A2, B, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(A2, Cc, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(A2, add(A2, (1.3, 0)), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dotted"))
  arc-mark(A2, 0.55, 0deg, 30deg, label: $30 degree$, label-gap: 0.35)
})

// Bài 8: vật nhỏ m trượt trên tấm ván M (sàn nhẵn) với vận tốc đầu v0, hệ số ma sát μ giữa vật và ván.
#let hinh-bai-van() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.4, 0), (4.6, 0))
  draw.rect((0, 0), (4.0, 0.3), fill: materials.wood, stroke: 0.7pt + rgb("#8b5a2b"))
  mass((0.5, 0.55), w: 0.6, h: 0.5, label: $m$)
  velocity((0.85, 0.95), (1.8, 0.95), label: $bold(v)_0$, pos: "east")
  draw.content((3.4, 0.15), text(size: 8pt)[$M$])
  draw.content((1.05, 0.42), text(size: 7.5pt)[$mu$])
})

// Bài 9: hạt từ xa tới hành tinh bán kính R với tham số va chạm b; quỹ đạo vừa sượt bề mặt.
#let hinh-bai-hanh-tinh() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 0.9
  let O = (3.0, 0)
  draw.circle(O, radius: R, fill: fills.blue, stroke: 0.9pt + colors.blue)
  dot(O, label: $O$, pos: "south")
  draw.line((-0.5, 0), O, stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dash-dotted"))
  draw.bezier((-0.5, 1.6), (O.at(0), R), (1.6, 1.6), (2.3, R + 0.05), stroke: 1.1pt + colors.red)
  draw.circle((-0.5, 1.6), radius: 0.07, fill: colors.red, stroke: none)
  velocity((-0.4, 1.6), (0.5, 1.6), label: $bold(v)_infinity$, pos: "north")
  dimension((-0.2, 0), (-0.2, 1.6), $b$, offset: 0.3)
  draw.line(O, (O.at(0), R), stroke: 0.5pt + luma(35%))
  tag-segment(O, (O.at(0), R), $R$, offset: 0.18)
})

// Bài 13: thanh nằm ngang quay tự do quanh trục thẳng đứng, hạt cườm trượt dọc thanh.
#let hinh-bai-thanh-quay() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.line((0, -0.6), (0, 1.8), stroke: (paint: luma(40%), thickness: 0.6pt, dash: "dash-dotted"))
  draw.line((-2.2, 0.8), (2.2, 0.8), stroke: 2.4pt + colors.slate)
  draw.arc((0, 1.5), start: 200deg, stop: 340deg, radius: (0.45, 0.13), anchor: "origin", stroke: 0.8pt + pal.angle, mark: head(pal.angle, size: 0.6))
  draw.content((0.7, 1.65), text(fill: pal.angle)[$omega$])
  draw.circle((0.6, 0.8), radius: 0.13, fill: colors.red, stroke: none)
  tag((0.6, 0.8), $m$, pos: "south", gap: 0.18)
  velocity((0.85, 0.5), (1.6, 0.5), label: $v_r$, pos: "east")
  dimension((0, 0.25), (0.6, 0.25), $r$, offset: 0, ext: false)
  draw.content((-1.4, 1.2), text(size: 8pt)[$I_0$])
})

// Bài 15: bi nhỏ m giữa tường và bi lớn M đang chuyển động tới.
#let hinh-bai-galperin() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  floor-wall((0, 0), width: 4.4, height: 1.2)
  draw.circle((1.0, 0.25), radius: 0.25, fill: fills.blue, stroke: 0.8pt + colors.blue)
  draw.circle((3.0, 0.5), radius: 0.5, fill: fills.orange, stroke: 0.8pt + colors.orange)
  draw.content((1.0, 0.25), text(size: 7.5pt)[$m$])
  draw.content((3.0, 0.5), text(size: 8pt)[$M$])
  velocity((3.0, 1.25), (2.1, 1.25), label: $bold(V)$, pos: "west")
})


// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: CÁC ĐỊNH LUẬT BẢO TOÀN]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Động lượng và khối tâm, công và thế năng, bảo toàn năng lượng, va chạm xuyên tâm và va chạm xiên, \
    bài toán hai vật, mômen động lượng, phối hợp các định luật bảo toàn
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// PHẦN I: CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI
// ============================================================================
= PHẦN I. CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI

Các định luật bảo toàn cho phép bỏ qua chi tiết của quá trình (lực va chạm, lực nổ, hình dạng đường đi) và nối thẳng trạng thái đầu với trạng thái cuối. Sức mạnh đó đi kèm một đòi hỏi: phải biết *đại lượng nào bảo toàn, trong giai đoạn nào, đối với hệ nào và trong hệ quy chiếu nào*. Tài liệu tổng hợp từ Jaan Kalda (Mechanics — phần bảo toàn và va chạm), Kevin Zhou (Mechanics III), D. Morin và các chuyên đề "Các định luật bảo toàn" bồi dưỡng trong nước; phần động lượng cơ bản và hệ có khối lượng thay đổi đã có trong chuyên đề Động lực học nên ở đây chỉ nhắc lại ngắn gọn.

== 1. Động lượng, khối tâm và điều kiện bảo toàn

#vp-knowledge-box(
  type: "theorem",
  title: "Định lí biến thiên động lượng và ba tình huống bảo toàn",
  color: vp-colors.primary,
  content: [
    1. *Động lượng* $bold(p) = m bold(v)$; *xung lượng* của lực $bold(F) Delta t$ (tổng quát $integral bold(F) d t$) bằng độ biến thiên động lượng. Với hệ: $frac(d bold(P), d t) = sum bold(F)_("ngoài")$, $bold(P) = M bold(v)_C$ — nội lực không làm thay đổi động lượng của hệ.
    2. *Ba tình huống bảo toàn:*
       - *hệ kín* (tổng ngoại lực bằng 0): $bold(P)$ bảo toàn hoàn toàn;
       - *bảo toàn theo một phương:* hình chiếu ngoại lực lên phương đó bằng 0 (ví dụ phương ngang khi có trọng lực và phản lực thẳng đứng);
       - *quá trình tức thời* (nổ, va chạm, giật dây): nội lực rất lớn trong thời gian rất ngắn, xung lượng của các ngoại lực thông thường (trọng lực, ma sát) không đáng kể — coi động lượng bảo toàn *ngay trước và ngay sau*. Ngoại lực cũng "tức thời" (phản lực của tường, của sàn khi va chạm) thì không được bỏ qua.
    3. *Giản đồ vectơ:* bài toán nổ, va chạm hai chiều thường giải nhanh bằng *tam giác động lượng* $bold(p) = bold(p)_1 + bold(p)_2$ thay vì chiếu lên trục (Hình 1).
    4. *Khối tâm đứng yên:* hệ ban đầu đứng yên, ngoại lực theo $O x$ bằng 0 thì $sum m_i Delta x_i = 0$ — bài toán "người đi trên thuyền".
  ],
)

#vp-figure(
  hinh-no(),
  caption: [Hình 1. Vật nổ ở đỉnh quỹ đạo thành hai mảnh: động lượng ngay trước nổ bằng tổng vectơ động lượng hai mảnh ngay sau nổ.],
)

== 2. Công, thế năng và đồ thị thế năng

#vp-knowledge-box(
  type: "theorem",
  title: "Lực thế và cách đọc đồ thị thế năng",
  color: rgb("#0f4c81"),
  content: [
    1. *Công* $A = integral bold(F) dot d bold(s)$; *công suất* $P = bold(F) dot bold(v)$. Lực có công *không phụ thuộc đường đi* (chỉ phụ thuộc điểm đầu, điểm cuối) là *lực thế*: trọng lực, lực đàn hồi, lực hấp dẫn, lực tĩnh điện. Với lực thế: $A_(1 -> 2) = U_1 - U_2$ và $F_x = -frac(d U, d x)$.
    2. *Các thế năng thường gặp:* $U = m g h$; $U = frac(1, 2) k x^2$; $U = -frac(G M m, r)$ (gốc ở vô cùng); thế năng hiệu dụng li tâm $-frac(1, 2) m omega^2 r^2$ trong hệ quay.
    3. *Đọc đồ thị $U(x)$* (Hình 2) với cơ năng $E$: vì $K = E - U >= 0$, vật chỉ ở được miền $U(x) <= E$. Các điểm $U(x) = E$ là *điểm quay lui* ($v = 0$). Vị trí cân bằng: $U'(x) = 0$; *bền* nếu $U'' > 0$ (đáy giếng thế), *không bền* nếu $U'' < 0$ (đỉnh). Dao động nhỏ quanh đáy giếng có $omega^2 = frac(U''(x_0), m)$.
    4. *Năng lượng thoát:* muốn vật thoát khỏi giếng thế, cơ năng phải lớn hơn đỉnh rào thế thấp nhất. Ví dụ vận tốc vũ trụ cấp II: $frac(1, 2) m v^2 - frac(G M m, R) >= 0$, nên $v_(I I) = sqrt(2 G M slash R) approx 11,2 thin "km/s"$.
  ],
)

#vp-figure(
  hinh-the-nang(),
  caption: [Hình 2. Với cơ năng $E$, vật dao động giữa hai điểm quay lui $x_1$, $x_2$ quanh vị trí cân bằng bền; không vượt được "rào thế".],
)

== 3. Định luật bảo toàn năng lượng — định lí Koenig

#vp-knowledge-box(
  type: "theorem",
  title: "Cơ năng, nhiệt và phần năng lượng gắn với khối tâm",
  color: rgb("#0f4c81"),
  content: [
    1. *Cơ năng* $E = K + U$ bảo toàn khi chỉ có lực thế sinh công (các lực khác không sinh công: phản lực mặt nhẵn đứng yên, lực căng dây không giãn nối điểm cố định, lực Lorentz…). Tổng quát: $Delta E = A_("không thế")$.
    2. *Nhiệt do ma sát trượt giữa hai vật* bằng lực ma sát nhân *quãng đường trượt tương đối*: $Q = F_("ms") s_("tđ")$ — không phụ thuộc hệ quy chiếu.
    3. *Định lí Koenig* (Hình 3): với $bold(v)_i = bold(v)_C + bold(v)'_i$,
       $ K = frac(1, 2) M v_C^2 + sum frac(1, 2) m_i v'^2_i = frac(P^2, 2 M) + K'. $
       Nếu động lượng của hệ được bảo toàn, phần $frac(P^2, 2 M)$ *không thể* biến đổi; chỉ phần $K'$ (động năng trong hệ khối tâm) mới có thể chuyển thành nhiệt, thế năng đàn hồi, năng lượng phản ứng… Va chạm mềm tiêu hao nhiều động năng nhất có thể: đúng toàn bộ $K'$.
    4. *Năng lượng và hệ quy chiếu:* động năng phụ thuộc hệ quy chiếu, nhưng trong *mỗi* hệ quán tính vẫn có $Delta K = A$ (công cũng phụ thuộc hệ quy chiếu). Ví dụ ô tô tăng tốc: trong hệ gắn với một ô tô khác đang chạy, phần chênh lệch động năng do lực ma sát của mặt đường sinh công (mặt đường chuyển động trong hệ đó).
  ],
)

#vp-figure(
  hinh-koenig(),
  caption: [Hình 3. Vận tốc mỗi vật bằng vận tốc khối tâm cộng vận tốc đối với khối tâm; động năng tách thành hai phần tương ứng.],
)

== 4. Va chạm xuyên tâm và hệ số phục hồi

#vp-knowledge-box(
  type: "theorem",
  title: "Làm trong hệ khối tâm",
  color: rgb("#0f4c81"),
  content: [
    1. *Va chạm đàn hồi:* trong hệ khối tâm, động lượng tổng bằng 0 và động năng bảo toàn nên mỗi vật chỉ *đổi chiều* vận tốc (Hình 4). Trở về hệ phòng thí nghiệm:
       $ v'_1 = 2 v_C - v_1, quad v'_2 = 2 v_C - v_2, quad v_C = frac(m_1 v_1 + m_2 v_2, m_1 + m_2). $
       Trường hợp $v_2 = 0$: $v'_1 = frac(m_1 - m_2, m_1 + m_2) v_1$, $v'_2 = frac(2 m_1, m_1 + m_2) v_1$. Hai vật bằng nhau *đổi vận tốc cho nhau*; $m_1 = m_2 slash 3$ cho $v'_1 = -v_1 slash 2$, $v'_2 = v_1 slash 2$.
    2. *Va chạm mềm* (dính nhau): $v' = v_C$; nhiệt tỏa ra $Q = frac(1, 2) mu (v_1 - v_2)^2$ với *khối lượng rút gọn* $mu = frac(m_1 m_2, m_1 + m_2)$.
    3. *Hệ số phục hồi* $e = frac(|v'_2 - v'_1|, |v_1 - v_2|)$ ($0 <= e <= 1$): trong hệ khối tâm vận tốc đổi chiều và giảm $e$ lần, $v' = v_C - e (v - v_C)$; nhiệt tỏa ra $Q = frac(1, 2) mu (v_1 - v_2)^2 (1 - e^2)$.
    4. *Va vào vật rất nặng* (tường, sàn): vận tốc tương đối đổi chiều và nhân $e$; bóng rơi từ độ cao $h$ nảy lên $e^2 h$.
  ],
)

#vp-figure(
  hinh-va-cham(),
  caption: [Hình 4. Va chạm đàn hồi trong hệ khối tâm: mỗi vật giữ nguyên tốc độ, chỉ đổi chiều chuyển động.],
)

== 5. Va chạm xiên và giản đồ động lượng

#vp-knowledge-box(
  type: "theorem",
  title: "Xung lực dọc pháp tuyến chung — vòng tròn động lượng",
  color: rgb("#0f4c81"),
  content: [
    1. *Hai quả cầu nhẵn* va chạm: xung lực tương tác dọc *đường nối tâm* lúc va chạm; thành phần vận tốc vuông góc với đường nối tâm của mỗi quả *không đổi*. Theo đường nối tâm áp dụng các công thức va chạm xuyên tâm.
    2. *Hai bi giống nhau, va chạm đàn hồi, một bi đứng yên:* hai bi bay ra theo hai phương *vuông góc* (tam giác động lượng là tam giác vuông vì $p^2 = p'^2_1 + p'^2_2$).
    3. *Vòng tròn động lượng* (Hình 5, $m_2$ đứng yên, va chạm đàn hồi): đầu mút của $bold(p)'_1$ luôn nằm trên đường tròn tâm $C'$ ($O C' = frac(m_1, m_1 + m_2) p$), bán kính $frac(m_2, m_1 + m_2) p$. Nếu $m_1 > m_2$, góc lệch của vật tới bị giới hạn:
       $ sin theta_max = frac(m_2, m_1). $
       Nếu $m_1 < m_2$, vật tới có thể bật theo mọi hướng.
    4. *Va chạm có ma sát với tường* (luôn trượt trong suốt va chạm): tỉ số xung lượng theo phương tiếp tuyến và pháp tuyến bằng $mu$, vì $Delta p_parallel = integral mu N d t = mu Delta p_perp$.
  ],
)

#vp-figure(
  hinh-vong-dong-luong(),
  caption: [Hình 5. Giản đồ động lượng của va chạm đàn hồi ($m_1 = 1,5 m_2$): mọi trạng thái sau va chạm ứng với một điểm trên đường tròn; góc lệch lớn nhất ứng với tiếp tuyến.],
)

== 6. Bài toán hai vật và khối lượng rút gọn

#vp-knowledge-box(
  type: "theorem",
  title: "Tách chuyển động khối tâm và chuyển động tương đối",
  color: rgb("#0f4c81"),
  content: [
    1. Với hai vật tương tác (không ngoại lực), khối tâm chuyển động thẳng đều; chuyển động tương đối $bold(r) = bold(r)_2 - bold(r)_1$ diễn ra như một vật có khối lượng $mu = frac(m_1 m_2, m_1 + m_2)$ chịu lực tương tác:
       $ K = frac(P^2, 2 M) + frac(1, 2) mu v_("tđ")^2. $
    2. *Hai vật nối lò xo* (Hình 6): lò xo nén (dãn) cực đại khi hai vật *cùng vận tốc* (vận tốc tương đối bằng 0): $frac(1, 2) k x_max^2 = frac(1, 2) mu v_("tđ")^2$. Chuyển động tương đối là dao động với $omega = sqrt(k slash mu)$.
    3. *Năng lượng ngưỡng:* muốn một va chạm gây được biến đổi tốn năng lượng $Q$ (phá vỡ, phản ứng, kích thích), cần $frac(1, 2) mu v_("tđ")^2 >= Q$ — động năng của khối tâm không dùng được.
    4. *Dây chùng bị giật căng* đột ngột: nếu dây không giãn, đó là va chạm mềm theo phương dây (mất $frac(1, 2) mu v_("tđ")^2$ thành phần dọc dây); nếu dây đàn hồi lí tưởng, đó là va chạm đàn hồi.
  ],
)

#vp-figure(
  hinh-hai-vat-lo-xo(),
  caption: [Hình 6. Vật $m_2$ va vào lò xo gắn với $m_1$: lò xo nén cực đại khi hai vật có cùng vận tốc bằng vận tốc khối tâm.],
)

== 7. Mômen động lượng

#vp-knowledge-box(
  type: "theorem",
  title: "Định luật bảo toàn mômen động lượng và lực xuyên tâm",
  color: rgb("#0f4c81"),
  content: [
    1. *Mômen động lượng* đối với điểm $O$: $bold(L) = bold(r) times bold(p)$; trong mặt phẳng $L = m v_perp r = m r^2 dot(phi)$. Định lí: $frac(d bold(L), d t) = bold(M)$ (tổng mômen ngoại lực đối với điểm $O$ cố định hoặc đối với khối tâm).
    2. *Lực xuyên tâm* (luôn hướng về $O$: hấp dẫn, lực căng dây luồn qua lỗ, lò xo gắn tại $O$) có mômen bằng 0 nên $L$ bảo toàn:
       - *định luật diện tích* (định luật II Kepler): bán kính vectơ quét những diện tích bằng nhau trong những khoảng thời gian bằng nhau, $frac(d S, d t) = frac(L, 2 m)$;
       - *dây luồn qua lỗ* (Hình 7): $v r = v_0 r_0$; kéo dây làm vật quay nhanh lên, công của lực kéo bằng độ tăng động năng.
    3. *Thế năng hiệu dụng:* kết hợp với bảo toàn năng lượng, $E = frac(1, 2) m dot(r)^2 + U(r) + frac(L^2, 2 m r^2)$ — bài toán hai chiều trở thành một chiều; tại điểm cận, điểm viễn $dot(r) = 0$.
    4. *Vật rắn quay quanh trục cố định:* $L = I omega$; khi mômen ngoại lực đối với trục bằng 0 (người trên ghế quay co tay, vận động viên trượt băng) thì $I omega = "const"$. *Va chạm*: mômen động lượng bảo toàn đối với *điểm va chạm* vì xung lực tức thời đi qua điểm đó.
  ],
)

#vp-figure(
  hinh-lo-ban(),
  caption: [Hình 7. Kéo dây qua lỗ: lực căng xuyên tâm nên $m v r$ không đổi; bán kính giảm thì tốc độ tăng.],
)

== 8. Phối hợp các định luật bảo toàn — chiến lược và phương pháp giản đồ

#vp-knowledge-box(
  type: "theorem",
  title: "Chọn đúng định luật cho đúng giai đoạn",
  color: rgb("#0f4c81"),
  content: [
    1. *Chia quá trình thành giai đoạn* và kiểm tra riêng từng giai đoạn: một định luật có thể chỉ đúng trong một giai đoạn. Ví dụ con lắc thử đạn: lúc đạn cắm vào gỗ — bảo toàn động lượng (năng lượng *không* bảo toàn); lúc khối gỗ bay lên — bảo toàn cơ năng (động lượng *không* bảo toàn vì có lực căng dây).
    2. *Nếu một bài toán có vẻ giải được bằng cả động lượng lẫn năng lượng với hai đáp số khác nhau thì một trong hai không bảo toàn* — hãy tìm quá trình không đàn hồi ẩn (giật dây, cát rơi, mắt xích bị kéo).
    3. *Giản đồ $x$–$t$* (Hình 8): với các bi giống nhau va chạm đàn hồi trên một đường thẳng, mỗi va chạm chỉ "đổi nhãn" hai bi — các đường thế giới như đi xuyên qua nhau. Do đó $n$ bi có tối đa $frac(n (n - 1), 2)$ va chạm (mỗi cặp đường thẳng cắt nhau nhiều nhất một lần).
    4. *Không gian vận tốc:* đặt $x = sqrt(m_1) v_1$, $y = sqrt(m_2) v_2$ thì bảo toàn động năng là một *đường tròn*, bảo toàn động lượng là một *đường thẳng* — mỗi va chạm đàn hồi là một phép phản xạ. Cách nhìn hình học này giải gọn các bài va chạm nhiều lần (Bài 15).
  ],
)

#vp-figure(
  hinh-x-t(),
  caption: [Hình 8. Đường thế giới của ba bi giống nhau trên trục $x$–$t$: mỗi giao điểm là một va chạm.],
)

#vp-knowledge-box(
  type: "warning",
  title: "Bảng tra nhanh: dấu hiệu trong đề — định luật nên dùng",
  content: [
    #table(
      columns: (1.25fr, 1fr),
      stroke: 0.4pt + luma(75%),
      inset: 5pt,
      [*Dấu hiệu*], [*Định luật/công cụ*],
      [Nổ, bắn, va chạm, giật dây (tức thời)], [Động lượng (mục 1)],
      [Không ma sát, chỉ lực thế, hỏi vận tốc/độ cao], [Cơ năng (mục 2, 3)],
      [Ma sát giữa hai vật, hỏi nhiệt/quãng trượt], [$Q = F_("ms") s_("tđ")$ + động lượng (mục 3)],
      ["Đàn hồi", "dính nhau", hệ số $e$], [Hệ khối tâm (mục 4)],
      [Va chạm hai chiều, góc bay ra], [Vòng tròn động lượng (mục 5)],
      [Lò xo, dây nối hai vật tự do], [Khối lượng rút gọn (mục 6)],
      [Lực hướng về một điểm, dây luồn qua lỗ, quỹ đạo], [Mômen động lượng (mục 7)],
      [Nhiều va chạm liên tiếp], [Giản đồ $x$–$t$, không gian vận tốc (mục 8)],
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

// Ví dụ 1: Vật nổ ở đỉnh quỹ đạo
#vp-question(
  [*(Tam giác động lượng)* Một vật khối lượng $2 thin "kg"$ được ném xiên; ở đỉnh quỹ đạo, vật có vận tốc $10 thin "m/s"$ nằm ngang thì nổ thành hai mảnh có khối lượng bằng nhau. Ngay sau khi nổ, mảnh thứ nhất bay thẳng đứng xuống dưới với tốc độ $20 thin "m/s"$. Tìm vận tốc của mảnh thứ hai ngay sau khi nổ và năng lượng mà vụ nổ đã giải phóng (Hình 1).],
  type: "essay",
  sol: [
    Thời gian nổ rất ngắn, nội lực rất lớn so với trọng lực nên động lượng bảo toàn: $bold(p) = bold(p)_1 + bold(p)_2$, với $p = 2 dot 10 = 20 thin "kg" dot "m/s"$ (nằm ngang), $p_1 = 1 dot 20 = 20 thin "kg" dot "m/s"$ (thẳng đứng xuống).

    $bold(p)_2 = bold(p) - bold(p)_1$ có hai thành phần: nằm ngang $20$, hướng lên $20$ (Hình 1). Vậy
    $ p_2 = 20 sqrt(2) thin "kg" dot "m/s", quad v_2 = frac(p_2, m_2) = 20 sqrt(2) approx 28,3 thin "m/s", $
    hướng lên, hợp với phương ngang góc $45 degree$.

    *Năng lượng giải phóng* bằng độ tăng động năng:
    $ Delta K = frac(1, 2) dot 1 dot 20^2 + frac(1, 2) dot 1 dot (20 sqrt(2))^2 - frac(1, 2) dot 2 dot 10^2 = 200 + 400 - 100 = 500 thin "J". $
  ],
)

// Ví dụ 2: Hai người đổi chỗ trên thuyền
#vp-question(
  [*(Khối tâm đứng yên)* Một chiếc thuyền dài $ell = 4 thin "m"$, khối lượng $M = 160 thin "kg"$ đậu trên mặt nước yên lặng. Hai người khối lượng $m_1 = 50 thin "kg"$ và $m_2 = 40 thin "kg"$ đứng ở hai đầu thuyền rồi đổi chỗ cho nhau (hình). Bỏ qua sức cản của nước. Thuyền dịch chuyển bao nhiêu, theo chiều nào?
    #align(center, hinh-thuyen())],
  type: "essay",
  sol: [
    Theo phương ngang không có ngoại lực (bỏ qua sức cản), hệ ban đầu đứng yên nên khối tâm của hệ không dịch chuyển: $sum m_i Delta x_i = 0$. Chọn trục $O x$ hướng từ đầu có $m_1$ sang đầu có $m_2$; gọi $d$ là độ dời của thuyền. Đối với thuyền, $m_1$ dời $+ell$, $m_2$ dời $-ell$; đối với nước: $m_1$ dời $ell + d$, $m_2$ dời $-ell + d$:
    $ M d + m_1 (ell + d) + m_2 (-ell + d) = 0 quad => quad d = -frac((m_1 - m_2) ell, M + m_1 + m_2) = -frac(10 dot 4, 250) = -0,16 thin "m". $
    Thuyền dịch $16 thin "cm"$ về phía ban đầu của người nặng hơn ($m_1$). Kết quả không phụ thuộc hai người đi nhanh hay chậm, cùng lúc hay lần lượt.
  ],
)

// Ví dụ 3: Đồ thị thế năng tương tác phân tử
#vp-question(
  [*(Đồ thị thế năng)* Thế năng tương tác giữa hai nguyên tử trong phân tử được mô hình hóa bởi $U(x) = -frac(alpha, x) + frac(beta, x^2)$ ($alpha, beta > 0$, $x$ là khoảng cách); coi một nguyên tử đứng yên, nguyên tử kia khối lượng $m$ (hình). \
    a) Tìm vị trí cân bằng, năng lượng phân li và tần số dao động nhỏ. \
    b) Nếu cơ năng $E = U_min slash 2$, nguyên tử chuyển động trong khoảng nào?
    #align(center, hinh-the-phan-tu())],
  type: "essay",
  sol: [
    a) $U'(x) = frac(alpha, x^2) - frac(2 beta, x^3) = 0$ khi $x_0 = frac(2 beta, alpha)$; tại đó $U_min = -frac(alpha^2, 4 beta)$. $U$ là cực tiểu nên cân bằng bền. Muốn tách hai nguyên tử ra xa vô cùng ($U -> 0$) cần cung cấp *năng lượng phân li* $|U_min| = frac(alpha^2, 4 beta)$.

    $U''(x) = -frac(2 alpha, x^3) + frac(6 beta, x^4)$, tại $x_0$: $U'' = frac(alpha^4, 8 beta^3)$. Tần số góc dao động nhỏ:
    $ omega = sqrt(frac(U''(x_0), m)) = sqrt(frac(alpha^4, 8 beta^3 m)). $

    b) Các điểm quay lui: $-frac(alpha, x) + frac(beta, x^2) = E$, tức $E x^2 + alpha x - beta = 0$. Với $E = -frac(alpha^2, 8 beta)$:
    $ x = frac(4 beta, alpha) (1 minus.plus frac(1, sqrt(2))) quad => quad x_1 approx 1,17 frac(beta, alpha), quad x_2 approx 6,83 frac(beta, alpha). $
    Dao động *không đối xứng* quanh $x_0 = 2 beta slash alpha$ (giếng thế dốc hơn ở phía trong) — vì thế vật rắn nở ra khi nóng lên.
  ],
)

// Ví dụ 4: Chồng bóng (Morin 5.23)
#vp-question(
  [*(Va chạm đàn hồi liên tiếp)* Đặt một quả bóng tennis khối lượng $m_2$ lên trên một quả bóng rổ khối lượng $m_1 >> m_2$ rồi thả rơi cùng lúc; đáy quả bóng rổ cách sàn $h$ (hình). Coi mọi va chạm là đàn hồi. Bóng tennis nảy lên cao bao nhiêu so với vị trí va chạm? Tính lại với $m_1 = 10 m_2$.
    #align(center, hinh-chong-bong())],
  type: "essay",
  sol: [
    Hai bóng chạm sàn cùng tốc độ $v = sqrt(2 g h)$. Bóng rổ chạm sàn trước và nảy lên với $v$, rồi gần như tức thời va vào bóng tennis đang đi xuống với $v$.

    *Va chạm thứ hai* (chiều dương hướng lên, $v_1 = +v$, $v_2 = -v$): $v_C = frac(m_1 - m_2, m_1 + m_2) v$,
    $ v'_2 = 2 v_C - v_2 = frac(3 m_1 - m_2, m_1 + m_2) v. $
    Khi $m_1 >> m_2$: $v'_2 approx 3 v$ — trong hệ của bóng rổ, bóng tennis tới với $2 v$ và bật ra với $2 v$, cộng thêm $v$ của bóng rổ. Độ cao nảy lên $frac((3 v)^2, 2 g) = 9 h$!

    Với $m_1 = 10 m_2$: $v'_2 = frac(29, 11) v approx 2,64 v$, độ cao $approx 6,95 h$. Năng lượng được "dồn" từ vật nặng sang vật nhẹ — nguyên lí của tên lửa nhiều tầng và hiệu ứng "súng gia tốc".
  ],
)

// Ví dụ 5: Con lắc thử đạn
#vp-question(
  [*(Phân giai đoạn)* Một viên đạn khối lượng $m = 10 thin "g"$ bay ngang cắm vào một khối gỗ khối lượng $M = 2 thin "kg"$ treo bằng hai dây nhẹ song song; sau đó khối gỗ (có đạn) lên cao thêm $h = 5 thin "cm"$ (hình). Tìm vận tốc của đạn và phần trăm động năng ban đầu biến thành nhiệt. Lấy $g = 9,8 thin "m/s"^2$.
    #align(center, hinh-con-lac-thu-dan())],
  type: "essay",
  sol: [
    *Giai đoạn 1* — đạn cắm vào gỗ (rất ngắn, gỗ chưa kịp dời chỗ, lực căng dây vẫn thẳng đứng): động lượng theo phương ngang bảo toàn, va chạm mềm:
    $ m v = (M + m) V. $
    *Giai đoạn 2* — hệ đi lên: lực căng không sinh công (vuông góc vận tốc), cơ năng bảo toàn: $frac(1, 2) V^2 = g h$, $V = sqrt(2 g h) approx 0,99 thin "m/s"$. Vậy
    $ v = frac(M + m, m) sqrt(2 g h) = 201 dot 0,99 approx 199 thin "m/s". $
    *Phần nhiệt:* $frac(Q, K_0) = 1 - frac(frac(1, 2)(M + m) V^2, frac(1, 2) m v^2) = 1 - frac(m, M + m) = frac(M, M + m) approx 99,5 %$. Gần như toàn bộ động năng của đạn biến thành nhiệt — vì thế không thể dùng bảo toàn cơ năng cho giai đoạn 1.
  ],
)

// Ví dụ 6: Va chạm xiên — vòng tròn động lượng
#vp-question(
  [*(Va chạm xiên)* Một quả cầu nhẵn khối lượng $m_1$ va chạm đàn hồi với quả cầu nhẵn khối lượng $m_2$ đang đứng yên. \
    a) Chứng minh rằng nếu $m_1 = m_2$ và va chạm không xuyên tâm thì sau va chạm hai quả bay theo hai phương vuông góc. \
    b) Chứng minh rằng nếu $m_1 > m_2$ thì góc lệch của quả cầu tới không vượt quá $arcsin(m_2 slash m_1)$. \
    c) Áp dụng: hạt $alpha$ ($4 u$) va chạm đàn hồi với proton ($1 u$) đứng yên. Hạt $alpha$ lệch hướng tối đa bao nhiêu?],
  type: "essay",
  sol: [
    a) $m_1 = m_2 = m$: động lượng $bold(v) = bold(v)'_1 + bold(v)'_2$ và động năng $v^2 = v'^2_1 + v'^2_2$. Bình phương phương trình thứ nhất: $v^2 = v'^2_1 + v'^2_2 + 2 bold(v)'_1 dot bold(v)'_2$, so sánh với phương trình thứ hai được $bold(v)'_1 dot bold(v)'_2 = 0$: hai vận tốc vuông góc.

    b) Trong hệ khối tâm (vận tốc $bold(v)_C = frac(m_1, m_1 + m_2) bold(v)_1$), va chạm đàn hồi chỉ làm quay vận tốc của quả 1, độ lớn giữ nguyên $u_1 = v_1 - v_C = frac(m_2, m_1 + m_2) v_1$. Trở về hệ phòng thí nghiệm: $bold(v)'_1 = bold(v)_C + bold(u)'_1$ — đầu mút của $bold(v)'_1$ nằm trên đường tròn tâm $bold(v)_C$, bán kính $u_1$ (Hình 5, nhân với $m_1$ để thành động lượng). Khi $u_1 < v_C$ (tức $m_2 < m_1$), góc lệch lớn nhất ứng với $bold(v)'_1$ tiếp xúc với đường tròn:
    $ sin theta_max = frac(u_1, v_C) = frac(m_2, m_1). $
    c) $sin theta_max = frac(1, 4)$, $theta_max approx 14,5 degree$. Đó là lí do hạt $alpha$ đi qua vật chất chứa hiđrô gần như không đổi hướng, trong khi va chạm với hạt nhân nặng có thể làm nó bật ngược (thí nghiệm Rutherford).
  ],
)

// Ví dụ 7: Hai vật nối lò xo — khối lượng rút gọn
#vp-question(
  [*(Khối lượng rút gọn)* Trên mặt sàn nhẵn, vật $m_1 = 1 thin "kg"$ đứng yên, gắn một lò xo nhẹ độ cứng $k = 200 thin "N/m"$. Vật $m_2 = 2 thin "kg"$ chạy tới với vận tốc $v_0 = 3 thin "m/s"$ và va vào đầu tự do của lò xo (Hình 6). Tìm độ nén cực đại của lò xo, thời gian lò xo bị nén và vận tốc hai vật sau khi tách nhau.],
  type: "essay",
  sol: [
    *Nén cực đại* khi hai vật cùng vận tốc $v_C = frac(m_2 v_0, m_1 + m_2) = 2 thin "m/s"$. Toàn bộ động năng tương đối $frac(1, 2) mu v_0^2$ chuyển thành thế năng đàn hồi, $mu = frac(m_1 m_2, m_1 + m_2) = frac(2, 3) thin "kg"$:
    $ x_max = v_0 sqrt(frac(mu, k)) = 3 sqrt(frac(2 slash 3, 200)) approx 0,173 thin "m". $
    (Kiểm tra: $frac(1, 2) m_2 v_0^2 - frac(1, 2)(m_1 + m_2) v_C^2 = 9 - 6 = 3 thin "J" = frac(1, 2) k x_max^2$.)

    *Thời gian nén:* chuyển động tương đối là dao động với $omega = sqrt(k slash mu)$; lò xo bị nén trong nửa chu kì: $t = pi sqrt(mu slash k) approx 0,18 thin "s"$.

    *Sau khi tách:* lò xo trả lại toàn bộ năng lượng — tương đương va chạm đàn hồi: $v'_2 = 2 v_C - v_0 = 1 thin "m/s"$, $v'_1 = 2 v_C = 4 thin "m/s"$ (cùng chiều $v_0$).
  ],
)

// Ví dụ 8: Kéo dây qua lỗ — mômen động lượng
#vp-question(
  [*(Mômen động lượng)* Một vật nhỏ khối lượng $m$ chuyển động tròn trên mặt bàn nằm ngang nhẵn, buộc vào sợi dây luồn qua một lỗ nhỏ $O$ ở giữa bàn; ban đầu bán kính $r_0$, tốc độ $v_0$ (Hình 7). Kéo từ từ đầu dây phía dưới để bán kính giảm xuống $r$. Tìm tốc độ của vật, lực căng dây theo $r$, và công của lực kéo; kiểm tra định lí động năng.],
  type: "essay",
  sol: [
    Lực căng luôn hướng về $O$ nên mômen đối với $O$ bằng 0: $L = m v r = m v_0 r_0$, do đó
    $ v = frac(v_0 r_0, r). $
    Vì kéo từ từ, ở mỗi bán kính vật gần như chuyển động tròn: $T = frac(m v^2, r) = frac(m v_0^2 r_0^2, r^3)$.

    *Công của lực kéo* (bằng công của lực căng lên vật khi bán kính giảm từ $r_0$ xuống $r$):
    $ A = integral_r^(r_0) frac(m v_0^2 r_0^2, r'^3) d r' = frac(1, 2) m v_0^2 r_0^2 (frac(1, r^2) - frac(1, r_0^2)) = frac(1, 2) m v_0^2 (frac(r_0^2, r^2) - 1). $
    Đúng bằng độ tăng động năng $frac(1, 2) m v^2 - frac(1, 2) m v_0^2$. Lực căng tăng như $r^(-3)$: kéo vật vào sát tâm đòi hỏi công rất lớn — "rào thế li tâm" $frac(L^2, 2 m r^2)$.
  ],
)

// Ví dụ 9: Bóng nảy với hệ số phục hồi
#vp-question(
  [*(Hệ số phục hồi)* Thả một quả bóng từ độ cao $h = 1,25 thin "m"$ xuống sàn cứng; hệ số phục hồi của va chạm bóng – sàn là $e = 0,8$ (hình). Tìm tổng thời gian chuyển động và tổng quãng đường bóng đi được cho tới khi nằm yên. Lấy $g = 9,8 thin "m/s"^2$.
    #align(center, hinh-bong-nay())],
  type: "essay",
  sol: [
    Sau lần chạm thứ $n$, tốc độ bật lên bằng $e^n v_0$ ($v_0 = sqrt(2 g h)$), độ cao đạt được $e^(2 n) h$, thời gian một lần nảy lên – rơi xuống $2 e^n t_0$ với $t_0 = sqrt(2 h slash g)$.

    *Thời gian:* $T = t_0 + 2 t_0 (e + e^2 + dots) = t_0 (1 + frac(2 e, 1 - e)) = frac(1 + e, 1 - e) sqrt(frac(2 h, g)).$

    *Quãng đường:* $S = h + 2 h (e^2 + e^4 + dots) = h frac(1 + e^2, 1 - e^2).$

    *Số:* $t_0 approx 0,505 thin "s"$, $T = 9 t_0 approx 4,55 thin "s"$; $S = 1,25 dot (1,64)/(0,36) approx 5,69 thin "m"$. Bóng nảy vô số lần nhưng trong thời gian hữu hạn (chuỗi hình học hội tụ). Đo tỉ số độ cao hai lần nảy liên tiếp cho ngay $e^2$.
  ],
)

// Ví dụ 10: Con lắc Newton với khối lượng trung gian (PPP 46)
#vp-question(
  [*(Tối ưu truyền năng lượng)* Ba quả cầu khối lượng $m_1$, $m_2$, $m_3$ treo cạnh nhau thành hàng ngang. Kéo $m_1$ lên độ cao $h$ rồi thả (hình). Các va chạm đàn hồi; chỉ xét hai va chạm đầu. Chọn $m_2$ thế nào để $m_3$ lên cao nhất, và độ cao đó bằng bao nhiêu? So sánh với trường hợp không có quả giữa khi $m_3 = 4 m_1$.
    #align(center, hinh-cradle())],
  type: "essay",
  sol: [
    $m_1$ tới với $u = sqrt(2 g h)$. Sau va chạm 1: $v_2 = frac(2 m_1, m_1 + m_2) u$. Sau va chạm 2: $v_3 = frac(2 m_2, m_2 + m_3) v_2$, nên
    $ v_3 = frac(4 m_1 m_2, (m_1 + m_2)(m_2 + m_3)) u. $
    Cực đại theo $m_2$: đạo hàm của $f(m_2) = frac(m_2, (m_1 + m_2)(m_2 + m_3))$ bằng 0 khi $m_2^2 = m_1 m_3$, tức
    $ m_2 = sqrt(m_1 m_3) quad "(trung bình nhân)". $
    Khi đó $(m_1 + m_2)(m_2 + m_3) = sqrt(m_1 m_3)(sqrt(m_1) + sqrt(m_3))^2$, nên $v_3 = frac(4 m_1, (sqrt(m_1) + sqrt(m_3))^2) u$ và
    $ h_3 = frac(16 m_1^2, (sqrt(m_1) + sqrt(m_3))^4) h. $
    *Số* ($m_3 = 4 m_1$): $m_2 = 2 m_1$, $h_3 = frac(16, 81) h approx 0,198 h$; va chạm trực tiếp chỉ cho $h_3 = (frac(2 m_1, m_1 + m_3))^2 h = 0,16 h$. Lớp "đệm" khối lượng trung gian giúp truyền năng lượng tốt hơn — ý tưởng của lớp phủ chống phản xạ và bộ phối hợp trở kháng.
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
#vp-instructions(reset: true)[Vận dụng các phương pháp ở Phần I để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển). Với mỗi bài, hãy ghi rõ đại lượng nào bảo toàn trong giai đoạn nào và vì sao.]

// Bài 1
#vp-question(
  [*(KK 3.14 — INPhO 2014)* Hai người, mỗi người khối lượng $m$, đứng trên một toa xe khối lượng $M$ đang đứng yên trên đường ray nằm ngang không ma sát. Họ nhảy khỏi một đầu toa với vận tốc $u$ đối với toa. Tìm vận tốc cuối của toa nếu (a) hai người nhảy cùng lúc; (b) lần lượt từng người. Trường hợp nào toa chạy nhanh hơn? (c) Tổng quát cho $N >> 1$ người có tổng khối lượng $m_0$ nhảy lần lượt.],
  type: "essay",
  sol: [
    a) Động lượng bảo toàn; người có vận tốc đối với đất $v - u$: $M v + 2 m (v - u) = 0$, nên $v_a = frac(2 m u, M + 2 m)$.

    b) Người thứ nhất nhảy: $(M + m) v_1 + m (v_1 - u) = 0$, $v_1 = frac(m u, M + 2 m)$. Trong hệ quy chiếu gắn với toa (lúc đó đang chạy $v_1$), người thứ hai nhảy làm toa tăng thêm $frac(m u, M + m)$:
    $ v_b = m u (frac(1, M + 2 m) + frac(1, M + m)) > v_a. $
    Nhảy lần lượt cho toa chạy nhanh hơn: người nhảy sau "đẩy" một khối lượng nhỏ hơn.

    c) Mỗi người khối lượng $m_0 slash N$; khi còn lại khối lượng người $x m_0$ trên toa, một người nhảy tăng vận tốc toa thêm $frac((m_0 slash N) u, M + x m_0)$. Cộng lại và chuyển thành tích phân ($Delta x = 1 slash N$):
    $ v = integral_0^1 frac(m_0 u thin d x, M + x m_0) = u ln frac(M + m_0, M), $
    chính là công thức tên lửa Tsiolkovsky.
  ],
)

// Bài 2
#vp-question(
  [Một khẩu đại bác khối lượng $M$ đặt trên mặt ngang nhẵn, nòng nghiêng góc $alpha$ so với phương ngang, bắn một viên đạn khối lượng $m$ với vận tốc $u$ *đối với nòng* (hình). Tìm vận tốc giật lùi của đại bác và góc $beta$ hợp bởi vận tốc của đạn (đối với đất) với phương ngang. Vì sao $beta > alpha$?
    #align(center, hinh-bai-dai-bac())],
  type: "essay",
  sol: [
    Theo phương ngang không có ngoại lực (theo phương thẳng đứng thì có phản lực của sàn, rất lớn trong lúc bắn, nên động lượng thẳng đứng *không* bảo toàn). Gọi $V$ là vận tốc giật lùi; vận tốc của đạn đối với đất $(u cos alpha - V, u sin alpha)$:
    $ M V = m (u cos alpha - V) quad => quad V = frac(m u cos alpha, M + m). $
    Thành phần ngang của đạn: $u cos alpha - V = frac(M u cos alpha, M + m)$, nên
    $ tan beta = frac(u sin alpha, M u cos alpha slash (M + m)) = (1 + frac(m, M)) tan alpha > tan alpha. $
    Đại bác lùi lại làm giảm thành phần ngang của đạn, còn thành phần thẳng đứng không đổi (đại bác không lún xuống sàn) — đạn bay dốc hơn nòng.
  ],
)

// Bài 3
#vp-question(
  [Một khối $M$ có mặt cong (một phần tư đường tròn, đủ cao) đặt trên sàn nhẵn. Vật nhỏ $m$ trượt trên sàn với vận tốc $v_0$ tới chân mặt cong và đi lên (hình); mọi mặt nhẵn. Tìm độ cao lớn nhất vật lên được và vận tốc của hai vật sau khi vật trượt trở xuống sàn.
    #align(center, hinh-bai-mang())],
  type: "essay",
  sol: [
    Động lượng theo phương ngang bảo toàn (ngoại lực đều thẳng đứng), cơ năng bảo toàn (mọi mặt nhẵn).

    *Độ cao cực đại:* lúc đó vật đứng yên đối với khối, hai vật cùng vận tốc ngang $V = frac(m v_0, M + m)$:
    $ m g h = frac(1, 2) m v_0^2 - frac(1, 2) (M + m) V^2 = frac(1, 2) mu v_0^2 quad => quad h = frac(M, M + m) frac(v_0^2, 2 g). $
    Chỉ "động năng tương đối" mới chuyển được thành thế năng (định lí Koenig).

    *Sau khi trở xuống sàn:* cùng các phương trình bảo toàn như một va chạm đàn hồi:
    $ v_m = frac(m - M, m + M) v_0, quad v_M = frac(2 m, m + M) v_0. $
  ],
)

// Bài 4
#vp-question(
  [Hai vật $m_1$, $m_2$ nối với nhau bằng một lò xo nhẹ độ cứng $k$ đặt trên sàn nhẵn; $m_1$ tựa vào tường. Đẩy $m_2$ nén lò xo một đoạn $x_0$ rồi thả (hình). \
    a) Tìm vận tốc của khối tâm hệ sau khi $m_1$ rời tường. \
    b) Tìm độ dãn cực đại của lò xo trong chuyển động sau đó. \
    c) Vận tốc của $m_1$ biến thiên trong khoảng nào?
    #align(center, hinh-bai-lo-xo-tuong())],
  type: "essay",
  sol: [
    *Giai đoạn 1:* lò xo đẩy $m_1$ vào tường, $m_1$ đứng yên; $m_2$ chuyển động tới khi lò xo trở về chiều dài tự nhiên với $v_0 = x_0 sqrt(k slash m_2)$. Tường tác dụng lực nên động lượng *không* bảo toàn ở giai đoạn này.

    a) Từ khi lò xo bắt đầu dãn, $m_1$ rời tường; hệ kín: $v_C = frac(m_2 v_0, m_1 + m_2) = frac(x_0 sqrt(k m_2), m_1 + m_2)$.

    b) Dãn cực đại khi hai vật cùng vận tốc: $frac(1, 2) k A^2 = frac(1, 2) mu v_0^2$ với $mu = frac(m_1 m_2, m_1 + m_2)$:
    $ A = v_0 sqrt(frac(mu, k)) = x_0 sqrt(frac(m_1, m_1 + m_2)) < x_0. $
    c) Trong hệ khối tâm, mỗi vật dao động điều hòa; vận tốc của $m_1$ đối với đất biến thiên giữa $0$ và $2 v_C$ (lúc lò xo có chiều dài tự nhiên, tương tự va chạm đàn hồi giữa hai vật với vận tốc ban đầu $0$ và $v_0$).
  ],
)

// Bài 5
#vp-question(
  [Búa máy khối lượng $m_1 = 500 thin "kg"$ rơi từ độ cao $h = 2 thin "m"$ xuống đầu một cái cọc khối lượng $m_2 = 100 thin "kg"$; va chạm là mềm. Sau mỗi lần đóng, cọc lún sâu $s = 10 thin "cm"$. Tìm lực cản trung bình của đất và hiệu suất của búa (tỉ số giữa động năng chung của búa – cọc ngay sau va chạm và động năng của búa ngay trước va chạm). Lấy $g = 9,8 thin "m/s"^2$.],
  type: "essay",
  sol: [
    *Trước va chạm:* $v_1 = sqrt(2 g h) approx 6,26 thin "m/s"$. *Va chạm mềm* (rất ngắn, bỏ qua trọng lực và lực cản): $V = frac(m_1 v_1, m_1 + m_2) approx 5,22 thin "m/s"$.

    *Hiệu suất:* $H = frac((m_1 + m_2) V^2, m_1 v_1^2) = frac(m_1, m_1 + m_2) approx 83 %$ — búa càng nặng so với cọc thì càng ít năng lượng mất trong va chạm.

    *Cọc lún:* định lí động năng cho búa + cọc trên quãng $s$: $(m_1 + m_2) g s - F s = 0 - frac(1, 2)(m_1 + m_2) V^2$, nên
    $ F = (m_1 + m_2) g + frac(m_1^2 g h, (m_1 + m_2) s) approx 5880 + 81 thin 700 approx 8,8 dot 10^4 thin "N". $
  ],
)

// Bài 6
#vp-question(
  [Hai vật $m_1$, $m_2$ chuyển động trên một đường thẳng với vận tốc $v_1$, $v_2$, va chạm với hệ số phục hồi $e$. \
    a) Tìm vận tốc của mỗi vật sau va chạm. \
    b) Chứng minh nhiệt lượng tỏa ra $Q = frac(1, 2) frac(m_1 m_2, m_1 + m_2) (v_1 - v_2)^2 (1 - e^2)$. \
    c) Một quả bóng thả từ độ cao $h_0$ nảy lên tới $h_1$. Xác định $e$.],
  type: "essay",
  sol: [
    a) Trong hệ khối tâm, mỗi vận tốc đổi chiều và nhân $e$: $v'_i - v_C = -e (v_i - v_C)$, nên
    $ v'_1 = v_C (1 + e) - e v_1, quad v'_2 = v_C (1 + e) - e v_2, quad v_C = frac(m_1 v_1 + m_2 v_2, m_1 + m_2). $
    Kiểm tra: $e = 1$ cho va chạm đàn hồi, $e = 0$ cho va chạm mềm.

    b) Theo định lí Koenig, động năng của khối tâm không đổi; động năng trong hệ khối tâm $K' = frac(1, 2) mu (v_1 - v_2)^2$ sau va chạm còn $e^2 K'$ (mọi vận tốc tương đối nhân $e$). Vậy $Q = (1 - e^2) K'$.

    c) Vận tốc chạm sàn $sqrt(2 g h_0)$, vận tốc bật lên $sqrt(2 g h_1)$; sàn coi như vật nặng vô cùng: $e = sqrt(h_1 slash h_0)$.
  ],
)

// Bài 7
#vp-question(
  [*(Kalda)* Một quả bi nhẵn chuyển động với vận tốc $v$ tới va vào hai quả bi giống hệt đang đứng yên, chạm nhau; quả bi tới nhắm đúng điểm tiếp xúc của hai quả kia (hình). Va chạm đàn hồi. Tìm vận tốc của ba quả bi sau va chạm.
    #align(center, hinh-bai-ba-bi())],
  type: "essay",
  sol: [
    Lúc va chạm, tâm của quả tới và tâm của mỗi quả đứng yên nằm trên đường thẳng hợp với $bold(v)$ góc $30 degree$ (tam giác đều cạnh $2 r$). Bi nhẵn nên mỗi quả đứng yên nhận xung lực dọc đường nối tâm: chúng bay ra với cùng tốc độ $u$ theo hai hướng $plus.minus 30 degree$; do đối xứng, quả tới vẫn chuyển động dọc phương ban đầu với vận tốc $v'_1$.

    *Động lượng:* $m v = m v'_1 + 2 m u cos 30 degree = m v'_1 + sqrt(3) m u$.

    *Năng lượng:* $v^2 = v'^2_1 + 2 u^2$. Thay $v'_1 = v - sqrt(3) u$: $0 = -2 sqrt(3) v u + 5 u^2$, nên
    $ u = frac(2 sqrt(3), 5) v approx 0,69 v, quad v'_1 = v - frac(6, 5) v = -frac(v, 5). $
    Quả tới *bật ngược lại* với tốc độ $v slash 5$; hai quả kia bay ra theo hướng $plus.minus 30 degree$ với tốc độ $0,69 v$.
  ],
)

// Bài 8
#vp-question(
  [Một tấm ván khối lượng $M$ nằm trên sàn nhẵn. Một vật nhỏ khối lượng $m$ được đặt lên đầu ván với vận tốc $v_0$ dọc theo ván; hệ số ma sát giữa vật và ván là $mu$ (hình). Tìm nhiệt lượng tỏa ra và chiều dài tối thiểu của ván để vật không trượt khỏi ván.
    #align(center, hinh-bai-van())],
  type: "essay",
  sol: [
    Động lượng theo phương ngang bảo toàn. Ma sát làm vật chậm lại, ván nhanh lên, cho tới khi chung vận tốc $v = frac(m v_0, M + m)$.

    *Nhiệt lượng* bằng phần động năng mất đi — đúng động năng trong hệ khối tâm:
    $ Q = frac(1, 2) m v_0^2 - frac(1, 2)(M + m) v^2 = frac(1, 2) frac(m M, M + m) v_0^2. $
    *Quãng trượt tương đối:* $Q = mu m g s_("tđ")$, nên
    $ s_("tđ") = frac(M v_0^2, 2 mu g (M + m)). $
    Ván phải dài ít nhất $s_("tđ")$. (Không cần tính thời gian hay quãng đường của từng vật.)
  ],
)

// Bài 9
#vp-question(
  [Một dòng hạt bay từ rất xa tới một hành tinh khối lượng $M$, bán kính $R$ (không có khí quyển), với vận tốc $v_infinity$ khi ở rất xa. Hạt có tham số va chạm $b$ (khoảng cách từ tâm hành tinh tới đường thẳng chứa vận tốc ban đầu — hình). Tìm $b$ lớn nhất để hạt chạm vào hành tinh và "tiết diện bắt" của hành tinh.
    #align(center, hinh-bai-hanh-tinh())],
  type: "essay",
  sol: [
    Lực hấp dẫn xuyên tâm: mômen động lượng đối với tâm hành tinh bảo toàn; cơ năng bảo toàn. Với $b = b_max$, quỹ đạo vừa sượt bề mặt: tại đó vận tốc $v$ vuông góc bán kính $R$.
    $ m v_infinity b = m v R, quad frac(1, 2) m v_infinity^2 = frac(1, 2) m v^2 - frac(G M m, R). $
    Khử $v$:
    $ b_max = R sqrt(1 + frac(2 G M, R v_infinity^2)). $
    Tiết diện bắt $sigma = pi b_max^2 = pi R^2 (1 + frac(2 G M, R v_infinity^2))$ — lớn hơn tiết diện hình học $pi R^2$ do hấp dẫn "hội tụ" các hạt (hiệu ứng hội tụ hấp dẫn). Hạt càng chậm, hiệu ứng càng mạnh.
  ],
)

// Bài 10
#vp-question(
  [Bán kính Trái Đất $R = 6400 thin "km"$, $g = 9,8 thin "m/s"^2$ ở mặt đất. Bỏ qua sức cản không khí và sự quay của Trái Đất. \
    a) Tính vận tốc vũ trụ cấp II. \
    b) Ném một vật thẳng đứng lên với vận tốc $v_0 = 8 thin "km/s"$. Vật lên tới độ cao cực đại bao nhiêu? So sánh với kết quả tính theo công thức $h = v_0^2 slash (2 g)$.],
  type: "essay",
  sol: [
    Dùng $G M = g R^2$ và thế năng $U = -frac(G M m, r)$.

    a) $frac(1, 2) m v^2 - frac(G M m, R) = 0$: $v_(I I) = sqrt(2 g R) = sqrt(2 dot "9,8" dot "6,4" dot 10^6) approx 11,2 thin "km/s"$.

    b) $frac(1, 2) m v_0^2 - frac(m g R^2, R) = -frac(m g R^2, R + h)$, nên
    $ h = frac(R v_0^2, 2 g R - v_0^2) = (6,4 dot 10^6 dot 64 dot 10^6)/(125,44 dot 10^6 - 64 dot 10^6) approx 6,67 dot 10^6 thin "m" approx 6670 thin "km". $
    Công thức $v_0^2 slash (2 g)$ cho $3270 thin "km"$ — sai gấp đôi vì trọng lực giảm theo độ cao. Khi $v_0 -> v_(I I)$, $h -> infinity$.
  ],
)

// Bài 11
#vp-question(
  [*(Zhou)* a) Có $n$ quả bi giống nhau chuyển động trên một đường thẳng; mọi va chạm đều đàn hồi và không có va chạm ba vật. Hỏi có thể xảy ra nhiều nhất bao nhiêu va chạm? \
    b) Một quả bi chuyển động với vận tốc $v$ tới va vào một hàng $k$ quả bi giống hệt đang đứng yên, sát nhau (con lắc Newton). Giải thích vì sao chỉ đúng một quả bi ở đầu kia bật ra với vận tốc $v$, chứ không phải hai quả bật ra với vận tốc $v slash 2$.],
  type: "essay",
  sol: [
    a) Hai bi giống nhau va chạm đàn hồi thì *đổi vận tốc cho nhau*. Trên giản đồ $x$–$t$ (Hình 8), nếu "đổi nhãn" hai bi sau mỗi va chạm thì mỗi đường thế giới là một *đường thẳng* (vận tốc không đổi). Mỗi va chạm là một giao điểm của hai đường thẳng; hai đường thẳng cắt nhau nhiều nhất một lần. Vậy số va chạm tối đa bằng số cặp: $frac(n (n - 1), 2)$ (đạt được khi các vận tốc ban đầu sắp xếp ngược thứ tự vị trí).

    b) Hai quả bật ra với $v slash 2$ thỏa mãn bảo toàn động lượng ($m v = 2 m dot v slash 2$) nhưng động năng chỉ còn $2 dot frac(1, 2) m (v slash 2)^2 = frac(1, 4) m v^2$ — mất một nửa, trái với va chạm đàn hồi. Chỉ có nghiệm "một quả với vận tốc $v$" thỏa mãn *cả hai* định luật bảo toàn. (Thực tế xung va chạm truyền qua chuỗi như một chuỗi va chạm cặp liên tiếp, mỗi cặp đổi vận tốc cho nhau.)
  ],
)

// Bài 12
#vp-question(
  [Hai quả cầu nhỏ $m_1 = 200 thin "g"$ và $m_2 = 100 thin "g"$ treo cạnh nhau bằng hai dây cùng dài $ell = 1 thin "m"$, hai quả vừa chạm nhau. Kéo $m_1$ lệch khỏi vị trí cân bằng góc $45 degree$ rồi thả. Va chạm đàn hồi. Tìm góc lệch cực đại của mỗi dây sau va chạm. Lấy $g = 9,8 thin "m/s"^2$.],
  type: "essay",
  sol: [
    *Trước va chạm* (cơ năng): $v_1 = sqrt(2 g ell (1 - cos 45 degree)) approx 2,40 thin "m/s"$.

    *Va chạm đàn hồi* ($m_2$ đứng yên):
    $ v'_1 = frac(m_1 - m_2, m_1 + m_2) v_1 = frac(v_1, 3) approx 0,80 thin "m/s", quad v'_2 = frac(2 m_1, m_1 + m_2) v_1 = frac(4 v_1, 3) approx 3,19 thin "m/s". $
    *Sau va chạm* (cơ năng): $cos theta = 1 - frac(v^2, 2 g ell)$.
    - $m_2$: $cos theta_2 = 1 - (10,2)/(19,6) approx 0,479$, $theta_2 approx 61 degree$;
    - $m_1$ (tiếp tục đi tới, cùng chiều): $cos theta_1 = 1 - (0,64)/(19,6) approx 0,967$, $theta_1 approx 15 degree$.
  ],
)

// Bài 13
#vp-question(
  [Một thanh nằm ngang có mômen quán tính $I_0$ đối với trục thẳng đứng đi qua tâm, quay tự do quanh trục đó (bỏ qua ma sát). Trên thanh có một hạt cườm khối lượng $m$ trượt không ma sát (hình). Ban đầu hạt ở cách trục $r_0$, đứng yên đối với thanh, thanh quay với tốc độ góc $omega_0$. Tìm tốc độ góc của thanh và vận tốc của hạt dọc thanh khi hạt ở cách trục $r$.
    #align(center, hinh-bai-thanh-quay())],
  type: "essay",
  sol: [
    Hệ thanh + hạt không chịu mômen ngoại lực đối với trục: mômen động lượng bảo toàn. Không ma sát nên động năng bảo toàn (phản lực của thanh lên hạt là nội lực, tổng công nội lực bằng 0).
    $ (I_0 + m r_0^2) omega_0 = (I_0 + m r^2) omega quad => quad omega = frac(I_0 + m r_0^2, I_0 + m r^2) omega_0. $
    $ frac(1, 2)(I_0 + m r_0^2) omega_0^2 = frac(1, 2)(I_0 + m r^2) omega^2 + frac(1, 2) m v_r^2. $
    Thay $omega$:
    $ v_r^2 = frac((I_0 + m r_0^2) omega_0^2 (r^2 - r_0^2), I_0 + m r^2). $
    Khi $I_0 -> infinity$ (thanh quay đều): $v_r = omega_0 sqrt(r^2 - r_0^2)$ — kết quả quen thuộc của hạt trên ống quay đều.
  ],
)

// Bài 14
#vp-question(
  [Một ô tô khối lượng $m = 1000 thin "kg"$ có động cơ luôn hoạt động với công suất không đổi $P = 50 thin "kW"$. \
    a) Bỏ qua lực cản, ô tô xuất phát từ nghỉ. Sau bao lâu và trên quãng đường bao nhiêu ô tô đạt $20 thin "m/s"$? \
    b) Nếu có lực cản không khí $F_c = k v^2$ với $k = 0,5 thin "kg/m"$, tìm vận tốc cực đại.],
  type: "essay",
  sol: [
    a) Công suất không đổi: $P t = frac(1, 2) m v^2$ (định lí động năng), nên $t = frac(m v^2, 2 P) = frac(1000 dot 400, 10^5) = 4 thin "s"$.

    Quãng đường: $P = F v = m v^2 frac(d v, d x)$, nên $d x = frac(m v^2 d v, P)$ và $x = frac(m v^3, 3 P) = (1000 dot 8000)/(1,5 dot 10^5) approx 53 thin "m"$. (Lưu ý: khi $v -> 0$ lực kéo $P slash v -> infinity$ — mô hình chỉ đúng khi không bị trượt bánh.)

    b) Vận tốc cực đại khi lực kéo bằng lực cản: $frac(P, v) = k v^2$, nên $v_max = (P slash k)^(1 slash 3) = (10^5)^(1 slash 3) approx 46 thin "m/s" approx 167 thin "km/h"$.
  ],
)

// Bài 15
#vp-question(
  [*(Bài toán Galperin)* Trên một đường thẳng nằm ngang nhẵn, quả bi nhỏ khối lượng $m$ đứng yên giữa một bức tường cứng và quả bi lớn khối lượng $M >> m$ đang chuyển động về phía tường với vận tốc $V$ (hình). Mọi va chạm đàn hồi. Chứng minh rằng tổng số va chạm (giữa hai bi và giữa bi nhỏ với tường) xấp xỉ $pi sqrt(M slash m)$. Tính cụ thể khi $M = 100 m$.
    #align(center, hinh-bai-galperin())],
  type: "essay",
  sol: [
    Đặt $x = sqrt(M) thin V_M$, $y = sqrt(m) thin v_m$ (chiều dương hướng ra xa tường). Bảo toàn động năng: $x^2 + y^2 = "const"$ — trạng thái luôn nằm trên một đường tròn.
    - *Va chạm bi nhỏ – tường:* $v_m -> -v_m$, tức $y -> -y$: phản xạ qua trục $x$.
    - *Va chạm hai bi:* động lượng $sqrt(M) x + sqrt(m) y = "const"$ — đường thẳng có vectơ pháp tuyến $(sqrt(M), sqrt(m))$; trạng thái nhảy tới giao điểm thứ hai của đường thẳng đó với đường tròn, tức phản xạ qua đường thẳng đi qua gốc vuông góc với vectơ $(sqrt(M), sqrt(m))$.
    Hợp của hai phép phản xạ qua hai đường thẳng hợp nhau góc $theta$ là phép quay góc $2 theta$, với $tan theta = sqrt(m slash M)$. Mỗi cặp va chạm làm điểm trạng thái quay thêm $2 theta$ trên đường tròn; quá trình kết thúc khi bi lớn đi ra xa nhanh hơn bi nhỏ và bi nhỏ cũng đi ra xa tường — điểm trạng thái đã quay được gần $pi$. Số va chạm
    $ N approx frac(pi, theta) approx pi sqrt(frac(M, m)) quad (M >> m). $
    Chính xác: $N$ là số nguyên lớn nhất nhỏ hơn $pi slash theta$. Với $M = 100 m$: $theta = arctan 0,1 approx 0,0997$, $pi slash theta approx 31,5$, nên $N = 31$ — ba chữ số đầu của $pi$! ($M = 10^4 m$ cho $314$ va chạm.)
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
