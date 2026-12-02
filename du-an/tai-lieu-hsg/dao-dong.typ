#import "../../vietphys.typ": *

// Chuyên đề Dao động cơ — từ nền tảng đến HSG quốc gia.
// typst compile --root . du-an/tai-lieu-hsg/dao-dong.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/dao-dong.typ (bản đề bài cho học sinh)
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
  frac-size: "normal",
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
  center-text: "CHUYÊN ĐỀ: DAO ĐỘNG CƠ",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Chuyên đề Bồi dưỡng Học sinh giỏi Vật lý — Dao động cơ",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Dao động cơ — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Dao động cơ — Bồi dưỡng Học sinh giỏi Vật lý",
  author: "Vietphys",
)
#set par(justify: true, spacing: 0.95em)
#set list(spacing: 0.75em)
#set enum(spacing: 0.75em)
#show figure: set block(breakable: false)

// Tiêu đề cấp 3 (mục con trong mỗi phần) nhỏ và trầm hơn tiêu đề cấp 2
#show heading.where(level: 3): it => block(above: 1.15em, below: 0.65em, sticky: true)[
  #text(font: "Arial", size: 0.97em, weight: "bold", fill: rgb("#334155"))[#it.body]
]

#let mau-chinh = rgb("#0f4c81")

// ============================================================================
// BỘ HÌNH VẼ CETZ
// Lưu ý: không đặt tên biến code trùng ký hiệu toán học (alpha, theta, omega, A, R...)
// ============================================================================

// Hình A1: Vectơ quay — hình chiếu của chuyển động tròn đều là dao động điều hòa
#let hinh-a-vecto-quay() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let rr = 1.9
  let goc = 50deg
  let M = polar(rr, goc)
  let P = (M.at(0), 0)
  let O = (0, 0)
  draw.circle(O, radius: rr, stroke: 0.8pt + colors.blue, fill: rgb(37, 99, 235, 6%))
  draw.line((-2.7, 0), (2.9, 0), stroke: 0.6pt + luma(35%), mark: arrow-mark(luma(35%), scale: 0.5))
  tag((2.9, 0), $x$, pos: "east", gap: 0.05)
  draw.line((0, -2.2), (0, 2.3), stroke: (paint: luma(60%), thickness: 0.4pt, dash: "dashed"))
  // Chiều quay ngược chiều kim đồng hồ
  angle-arrow(O, rr + 0.28, 100deg, 140deg, color: colors.blue, label: $omega$, label-gap: 0.25)
  // Bán kính quay OM và hình chiếu P
  draw.line(O, M, stroke: 1.3pt + colors.blue, mark: arrow-mark(colors.blue))
  guide(M, P, color: colors.red)
  arc-mark(O, 0.55, 0deg, goc)
  draw.content(polar(0.85, 22deg), $Phi$)
  // Vận tốc của M (tiếp tuyến) và hình chiếu của nó lên trục (vẽ lệch xuống dưới trục cho rõ)
  let tdir = (-calc.sin(goc), calc.cos(goc))
  velocity(M, add(M, tdir, s: 1.05), label: $bold(v)_M$, pos: "north-west")
  let y-low = -0.5
  guide(P, (P.at(0), y-low), color: pal.velocity)
  guide(add(M, tdir, s: 1.05), (M.at(0) - calc.sin(goc) * 1.05, y-low), color: pal.velocity)
  component((P.at(0), y-low), (M.at(0) - calc.sin(goc) * 1.05, y-low), kind: "velocity", label: $v$, pos: "west")
  dot(O, label: $O$, pos: "south-west")
  dot((rr, 0))
  dot((-rr, 0))
  tag((rr, 0), $A$, pos: "south-east", gap: 0.1)
  tag((-rr, 0), $-A$, pos: "south-west", gap: 0.1)
  dot(M, label: $M$, pos: "north-east", fill: colors.blue)
  dot(P, label: $P$, pos: "north-east", fill: colors.red)
})

// Hình A2: Đồ thị x(t), v(t), a(t) xếp chồng, cùng trục thời gian
#let hinh-a-do-thi-xva() = vp-canvas(length: 0.82cm, text-size: 8.6pt, {
  import vp-draw: *
  let chu-ki = 5.0
  let bd = 0.75
  let hang = (
    (0, $x$, $A$, $-A$, u => bd * calc.cos(2 * calc.pi * u / chu-ki), colors.blue),
    (-2.6, $v$, $omega A$, $-omega A$, u => -bd * calc.sin(2 * calc.pi * u / chu-ki), pal.velocity),
    (-5.2, $a$, $omega^2 A$, $-omega^2 A$, u => -bd * calc.cos(2 * calc.pi * u / chu-ki), pal.accel),
  )
  // Đường gióng thời gian chung
  for k in (1, 2, 3, 4) {
    let u = k * chu-ki / 4
    draw.line((u, 1.0), (u, -6.1), stroke: (paint: luma(70%), thickness: 0.4pt, dash: "dashed"))
  }
  for (y0, nhan, tren, duoi, f, mau) in hang {
    axes(origin: (0, y0), x: (0, 6.4), y: (-1.05, 1.05), x-label: $t$, y-label: nhan, origin-label: none)
    draw.line((0, y0 + bd), (5.9, y0 + bd), stroke: (paint: luma(75%), thickness: 0.4pt, dash: "dotted"))
    draw.line((0, y0 - bd), (5.9, y0 - bd), stroke: (paint: luma(75%), thickness: 0.4pt, dash: "dotted"))
    tag((0, y0 + bd), tren, pos: "west", gap: 0.1)
    tag((0, y0 - bd), duoi, pos: "west", gap: 0.1)
    plot(f, domain: (0, 5.9), origin: (0, y0), samples: 90, stroke: 1.3pt + mau)
  }
  for (k, nhan) in ((1, $T \/ 4$), (2, $T \/ 2$), (3, $3T \/ 4$), (4, $T$)) {
    draw.content((k * chu-ki / 4, -6.35), nhan)
  }
})

// Hình A3: Con lắc lò xo nằm ngang và treo thẳng đứng
#let hinh-a-lo-xo() = vp-canvas(length: 0.92cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) Nằm ngang ----
  floor-wall((0, 0), width: 4.7, height: 1.25)
  let xo = 2.5
  let xm = 3.2
  mass((xm, 0.32), w: 0.8, h: 0.64, label: $m$)
  spring((0, 0.32), (xm - 0.4, 0.32), turns: 9, width: 0.32)
  // Lực kéo về vẽ phía trên vật
  force((xm + 0.35, 0.95), (xm - 0.45, 0.95), label: $bold(F)_"kv"$, pos: "north")
  // Trục Ox dưới sàn
  draw.line((0.8, -0.72), (4.75, -0.72), stroke: 0.6pt + luma(35%), mark: arrow-mark(luma(35%), scale: 0.5))
  tag((4.75, -0.72), $x$, pos: "east", gap: 0.05)
  tick((xo, -0.72), label: $O$, pos: "south", width: 0.6pt)
  tick((xm, -0.72), label: $x$, pos: "south", width: 0.6pt)
  guide((xo, -0.72), (xo, 1.25), color: luma(45%))
  guide((xm, -0.72), (xm, -0.25), color: luma(45%))
  draw.content((2.35, -1.5), [(a) Nằm ngang])

  // ---- (b) Treo thẳng đứng ----
  let top = 3.3
  ground((6.0, top), (8.7, top), depth: 0.18, side: "up")
  // Lò xo ở chiều dài tự nhiên
  spring((6.55, top), (6.55, 1.75), turns: 8, width: 0.3)
  draw.line((6.42, 1.75), (6.68, 1.75), stroke: 1pt + pal.spring)
  tag((6.55, 1.75), [tự nhiên], pos: "south", gap: 0.12)
  // Lò xo treo vật ở vị trí cân bằng
  let xm2 = 7.85
  spring((xm2, top), (xm2, 1.0), turns: 10, width: 0.3)
  mass((xm2, 0.68), w: 0.7, h: 0.64, label: $m$)
  force((xm2, 0.36), (xm2, -0.5), label: $bold(P)$, pos: "south")
  guide((6.68, 1.75), (8.95, 1.75), color: luma(45%))
  guide((xm2 + 0.35, 1.0), (8.95, 1.0), color: luma(45%))
  measure((8.8, 1.75), (8.8, 1.0), $Delta l_0$)
  // Trục Ox hướng xuống
  draw.line((9.45, 1.35), (9.45, -0.55), stroke: 0.6pt + luma(35%), mark: arrow-mark(luma(35%), scale: 0.5))
  tag((9.45, -0.55), $x$, pos: "south", gap: 0.05)
  guide((xm2 + 0.35, 0.68), (9.45, 0.68), color: luma(45%))
  tick((9.45, 0.68), label: $O$, angle: 90deg, pos: "east", width: 0.6pt)
  draw.content((7.75, -1.5), [(b) Treo thẳng đứng])
})

// Hình A4: Động năng, thế năng theo li độ
#let hinh-a-nang-luong() = vp-canvas(length: 1.0cm, text-size: 8.8pt, {
  import vp-draw: *
  let bd = 2.0
  let ww = 1.8
  axes(origin: (0, 0), x: (-2.6, 2.7), y: (0, 2.5), x-label: $x$, y-label: $W$, origin-label: none)
  tag((0, 0), $O$, pos: "south-east", gap: 0.08)
  draw.line((-bd, ww), (bd, ww), stroke: 1.1pt + colors.slate)
  tag((bd, ww), $W = frac(1, 2) k A^2$, pos: "east", gap: 0.08)
  plot(x => ww * calc.pow(x / bd, 2), domain: (-bd, bd), stroke: 1.3pt + colors.blue)
  plot(x => ww * (1 - calc.pow(x / bd, 2)), domain: (-bd, bd), stroke: 1.3pt + colors.red)
  tag((1.55, 1.08), text(fill: colors.blue)[$W_t$], pos: "east", gap: 0.1)
  tag((-1.55, 0.72), text(fill: colors.red)[$W_đ$], pos: "west", gap: 0.1)
  let xc = bd / calc.sqrt(2)
  for s in (-1, 1) {
    guide((s * xc, 0), (s * xc, ww / 2), color: luma(45%))
    dot((s * xc, ww / 2), fill: colors.purple)
  }
  tag((xc, 0), $frac(A, sqrt(2))$, pos: "south", gap: 0.1)
  tag((-xc, 0), $-frac(A, sqrt(2))$, pos: "south", gap: 0.1)
  tag((bd, 0), $A$, pos: "south-east", gap: 0.1)
  tag((-bd, 0), $-A$, pos: "south-west", gap: 0.1)
})

// Hình A5: Con lắc đơn và phân tích trọng lực
#let hinh-a-con-lac-don() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let dai = 3.0
  let goc = 28deg
  // Cung quỹ đạo
  parametric(
    s => dai * calc.sin(s * 1deg),
    s => -dai * calc.cos(s * 1deg),
    domain: (-34, 34),
    samples: 60,
    stroke: (paint: luma(55%), thickness: 0.6pt, dash: "dashed"),
  )
  pendulum(O, length: dai, angle: goc, radius: 0.17, label: $alpha$, ceiling: 0.8)
  let B = pendulum-bob(O, dai, goc)
  let ur = (calc.sin(goc), -calc.cos(goc))
  let ut = (-calc.cos(goc), -calc.sin(goc))
  let pp = 1.3
  let Pt = add(B, ut, s: pp * calc.sin(goc))
  let Pn = add(B, ur, s: pp * calc.cos(goc))
  let Pv = add(B, (0, -pp))
  guide(Pv, Pt, color: pal.force)
  guide(Pv, Pn, color: pal.force)
  force(B, add(B, ur, s: -1.35), label: $bold(T)$, pos: "west")
  force(B, Pv, label: $bold(P)$, pos: "south")
  component(B, Pt, label: $bold(P)_t$, pos: "south-west")
  component(B, Pn, label: $bold(P)_n$, pos: "east")
  tag-segment(O, B, $ell$, offset: 0.22)
  dot((0, -dai), label: $O$, pos: "south")
})

// Hình A6: Giản đồ Fresnel tổng hợp hai dao động
#let hinh-a-fresnel() = vp-canvas(length: 1.0cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let g1 = 20deg
  let g2 = 85deg
  let A1 = polar(2.4, g1)
  let A2 = polar(1.6, g2)
  let S = add(A1, A2)
  let gs = calc.atan2(S.at(0), S.at(1))
  draw.line((-0.3, 0), (3.6, 0), stroke: 0.6pt + luma(35%), mark: arrow-mark(luma(35%), scale: 0.5))
  tag((3.6, 0), $Delta$, pos: "east", gap: 0.05)
  guide(A1, S, color: luma(45%))
  guide(A2, S, color: luma(45%))
  vector(O, A1, label: $bold(A)_1$, color: colors.blue, pos: "south-east")
  vector(O, A2, label: $bold(A)_2$, color: pal.velocity, pos: "north-west")
  vector(O, S, label: $bold(A)$, color: colors.red, pos: "north-east")
  arc-mark(O, 1.75, 0deg, g1)
  draw.content(polar(1.98, 10deg), text(fill: colors.blue)[$phi_1$])
  arc-mark(O, 1.1, 0deg, gs)
  draw.content(polar(1.35, 32deg), text(fill: colors.red)[$phi$])
  arc-mark(O, 0.5, 0deg, g2)
  draw.content(polar(0.75, 64deg), text(fill: pal.velocity)[$phi_2$])
  dot(O, label: $O$, pos: "south-west")
})

// Hình A7: (a) Dao động tắt dần; (b) Đường cộng hưởng
#let hinh-a-tat-dan-cong-huong() = vp-canvas(length: 0.82cm, text-size: 8.6pt, {
  import vp-draw: *
  // ---- (a) ----
  let a0 = 1.15
  axes(origin: (0, 0), x: (0, 6.6), y: (-1.4, 1.45), x-label: $t$, y-label: $x$, origin-label: none)
  plot(u => a0 * calc.exp(-0.3 * u), domain: (0, 6.2), stroke: (paint: colors.red, thickness: 0.7pt, dash: "dashed"))
  plot(u => -a0 * calc.exp(-0.3 * u), domain: (0, 6.2), stroke: (paint: colors.red, thickness: 0.7pt, dash: "dashed"))
  plot(u => a0 * calc.exp(-0.3 * u) * calc.cos(2.7 * u), domain: (0, 6.2), samples: 160, stroke: 1.2pt + colors.blue)
  tag((0, a0), $A_0$, pos: "west", gap: 0.1)
  draw.content((3.6, 1.0), text(fill: colors.red, size: 8pt)[$plus.minus A_0 e^(-beta t)$])
  draw.content((3.1, -1.95), [(a) Dao động tắt dần])

  // ---- (b) ----
  let O2 = (8.2, -1.25)
  let sx = 2.2
  let sy = 0.42
  axes(origin: O2, x: (0, 5.5), y: (0, 2.75), x-label: $Omega$, y-label: $A$, origin-label: none)
  for (b, mau) in ((0.1, colors.red), (0.2, colors.blue), (0.4, colors.purple)) {
    plot(
      w => sy / calc.sqrt(calc.pow(1 - w * w / (sx * sx), 2) + calc.pow(2 * b * w / sx, 2)),
      domain: (0, 2.35 * sx), origin: O2, samples: 200, stroke: 1.2pt + mau,
    )
  }
  guide(add(O2, (sx, 0)), add(O2, (sx, 5.0 * sy)), color: luma(45%))
  tag(add(O2, (sx, 0)), $omega_0$, pos: "south", gap: 0.12)
  // Chú giải
  let lx = O2.at(0) + 3.0
  for (i, (mau, chu)) in ((colors.red, [cản nhỏ]), (colors.blue, [cản vừa]), (colors.purple, [cản lớn])).enumerate() {
    let ly = O2.at(1) + 2.45 - 0.38 * i
    draw.line((lx, ly), (lx + 0.5, ly), stroke: 1.2pt + mau)
    draw.content((lx + 0.62, ly), anchor: "west", text(size: 8pt, chu))
  }
  draw.content((O2.at(0) + 2.6, -1.95), [(b) Biên độ cưỡng bức theo tần số ngoại lực])
})

// Hình B1: Thế năng quanh cực tiểu và parabol xấp xỉ
#let hinh-b-the-nang() = vp-canvas(length: 1.0cm, text-size: 8.8pt, {
  import vp-draw: *
  let x0 = 1.8
  let U(x) = 0.9 * calc.pow(x - x0, 2) - 0.25 * calc.pow(x - x0, 3) + 0.6
  axes(origin: (0, 0), x: (0, 4.3), y: (0, 3.3), x-label: $x$, y-label: $U$, origin-label: $O$)
  plot(x => 0.9 * calc.pow(x - x0, 2) + 0.6, domain: (0.25, 3.35), stroke: (paint: colors.red, thickness: 0.9pt, dash: "dashed"))
  plot(U, domain: (0.42, 3.75), samples: 100, stroke: 1.4pt + colors.blue)
  tag((3.75, U(3.75)), text(fill: colors.blue)[$U(x)$], pos: "east", gap: 0.08)
  tag((3.35, 0.9 * calc.pow(3.35 - x0, 2) + 0.6), text(fill: colors.red, size: 8pt)[$U(x_0) + frac(1, 2) U''(x_0) (x - x_0)^2$], pos: "east", gap: 0.08)
  let ee = 1.4
  let x1 = 0.951
  let x2 = 2.941
  draw.line((0.6, ee), (3.3, ee), stroke: 1pt + colors.purple)
  tag((3.3, ee), text(fill: colors.purple)[$E$], pos: "east", gap: 0.08)
  for (xx, nhan) in ((x1, $x_1$), (x0, $x_0$), (x2, $x_2$)) {
    let yy = if xx == x0 { 0.6 } else { ee }
    guide((xx, 0), (xx, yy), color: luma(45%))
    dot((xx, yy), fill: if xx == x0 { colors.blue } else { colors.purple })
    tag((xx, 0), nhan, pos: "south", gap: 0.12)
  }
})

// Hình B2: Con lắc vật lí (thanh quay quanh trục O)
#let hinh-b-con-lac-vat-li() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let goc = 25deg
  let u = (calc.sin(goc), -calc.cos(goc))
  let n = (calc.cos(goc), calc.sin(goc))
  let rong = 0.23
  // Giá treo
  ground((-0.6, 0.62), (0.6, 0.62), depth: 0.16, side: "up")
  draw.line((-0.28, 0.62), O, (0.28, 0.62), close: true, fill: materials.dark-metal, stroke: 0.5pt + pal.pulley)
  // Thanh
  let p-tren = add(O, u, s: -0.3)
  let p-duoi = add(O, u, s: 3.0)
  draw.line(add(p-tren, n, s: rong), add(p-duoi, n, s: rong), add(p-duoi, n, s: -rong), add(p-tren, n, s: -rong),
    close: true, fill: materials.wood, stroke: 0.8pt + rgb(120, 80, 40))
  draw.circle(O, radius: 0.07, fill: white, stroke: 0.8pt)
  guide(O, (0, -3.0), color: luma(40%))
  angle-arrow(O, 2.7, -90deg, -90deg + goc, label: $theta$, label-gap: 0.25)
  let G = add(O, u, s: 1.6)
  force(G, add(G, (0, -0.9)), label: $m bold(g)$, pos: "west")
  measure(O, G, $d$, offset: 0.55)
  draw.circle(G, radius: 0.055, fill: black, stroke: none)
  draw.content(add(G, (-0.42, 0.05)), halo[$G$])
  draw.content(add(O, (-0.4, -0.12)), $O$)
})

// Hình B3: Dao động tắt dần do ma sát khô — biên độ giảm tuyến tính
#let hinh-b-ma-sat-kho() = vp-canvas(length: 0.82cm, text-size: 8.6pt, {
  import vp-draw: *
  let sx = 0.5
  let sy = 0.62
  let dd = 0.3
  let a0 = 2.5
  axes(origin: (0, 0), x: (0, 7.9), y: (-1.85, 1.95), x-label: $t$, y-label: $x$, origin-label: none)
  // Vùng chết |x| <= x_0
  draw.rect((0, -dd * sy), (7.6, dd * sy), fill: rgb(234, 88, 12, 14%), stroke: none)
  draw.line((0, dd * sy), (7.6, dd * sy), stroke: (paint: colors.orange, thickness: 0.5pt, dash: "dashed"))
  draw.line((0, -dd * sy), (7.6, -dd * sy), stroke: (paint: colors.orange, thickness: 0.5pt, dash: "dashed"))
  // Các nửa chu kì: tâm dời ±x_0, biên độ giảm 2x_0 mỗi nửa chu kì
  let pts = ()
  let bien = a0
  let dau = 1
  for k in range(4) {
    let tam = dau * dd
    let bd = bien - dd
    for i in range(41) {
      let th = calc.pi * i / 40
      pts.push(((k * calc.pi + th) * sx, (tam + bd * calc.cos(th) * dau) * sy))
    }
    bien = bien - 2 * dd
    dau = -dau
  }
  let t-dung = 4 * calc.pi * sx
  pts.push((7.6, pts.last().at(1)))
  draw.line(..pts, stroke: 1.3pt + colors.blue)
  // Đường bao tuyến tính
  draw.line((0, a0 * sy), (t-dung, (a0 - 8 * dd) * sy), stroke: (paint: colors.red, thickness: 0.6pt, dash: "dashed"))
  draw.line((0, -a0 * sy), (t-dung, -(a0 - 8 * dd) * sy), stroke: (paint: colors.red, thickness: 0.6pt, dash: "dashed"))
  tag((0, a0 * sy), $A_0$, pos: "west", gap: 0.1)
  tag((0, dd * sy), $x_0$, pos: "west", gap: 0.1)
  tag((0, -dd * sy), $-x_0$, pos: "west", gap: 0.1)
  guide((t-dung, -1.3), (t-dung, 0.4), color: luma(45%))
  tag((t-dung, -1.3), [dừng], pos: "south", gap: 0.08)
  draw.content((5.3, 1.45), text(fill: colors.red, size: 8pt)[biên độ giảm $2 x_0$ mỗi nửa chu kì])
})

// Hình B4: Hai vật, ba lò xo giữa hai tường
#let hinh-b-hai-vat() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let rong = 7.0
  ground((0, 0), (rong, 0), depth: 0.22)
  ground((0, 1.25), (0, -0.22), depth: 0.22, side: "left", border: false)
  ground((rong, 1.25), (rong, -0.22), depth: 0.22, side: "right", border: false)
  draw.line((0, 1.25), (0, 0), (rong, 0), (rong, 1.25), stroke: 0.8pt)
  let c1 = 2.3
  let c2 = 4.7
  let hh = 0.32
  mass((c1, hh), w: 0.8, h: 0.64, label: $m$)
  mass((c2, hh), w: 0.8, h: 0.64, label: $m$)
  spring((0, hh), (c1 - 0.4, hh), turns: 7, width: 0.3)
  spring((c1 + 0.4, hh), (c2 - 0.4, hh), turns: 6, width: 0.3)
  spring((c2 + 0.4, hh), (rong, hh), turns: 7, width: 0.3)
  for xk in ((c1 - 0.4) / 2, (c1 + c2) / 2, (c2 + 0.4 + rong) / 2) { draw.content((xk, hh + 0.42), $k$) }
  for (c, nhan) in ((c1, $x_1$), (c2, $x_2$)) {
    guide((c, 0.64), (c, 1.2), color: luma(45%))
    displacement((c, 1.1), (c + 0.65, 1.1), none)
    tag((c + 0.65, 1.1), nhan, pos: "east", gap: 0.06)
  }
})

// Ví dụ 1: Thanh đặt trên hai con lăn quay ngược chiều
#let hinh-vd-con-lan() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let rr = 0.5
  let d0 = 1.8
  let xg = 0.8
  for (s, tu, den) in ((-1, 150deg, 30deg), (1, 30deg, 150deg)) {
    let c = (s * d0, 0)
    draw.circle(c, radius: rr, fill: materials.metal, stroke: 0.9pt + pal.pulley)
    draw.circle(c, radius: 0.06, fill: pal.pulley, stroke: none)
    angle-arrow(c, 0.3, tu, den, color: colors.red)
  }
  // Thanh
  let y1 = rr
  let y2 = rr + 0.26
  draw.rect((-3.0 + xg, y1), (3.0 + xg, y2), fill: materials.wood, stroke: 0.8pt + rgb(120, 80, 40))
  guide((0, -0.95), (0, y2 + 0.55), color: luma(40%))
  tag((0, y2 + 0.55), $O$, pos: "north", gap: 0.05)
  draw.circle((xg, (y1 + y2) / 2), radius: 0.05, fill: black, stroke: none)
  guide((xg, y2), (xg, y2 + 0.4), color: colors.blue)
  displacement((0, y2 + 0.32), (xg, y2 + 0.32), none)
  tag((xg, y2 + 0.4), text(fill: colors.blue)[$G$], pos: "north-east", gap: 0.02)
  draw.content((xg / 2, y2 + 0.55), text(size: 8pt)[$x$])
  measure((-d0, -0.85), (d0, -0.85), $2 d$)
  guide((-d0, -0.06), (-d0, -0.95), color: luma(55%))
  guide((d0, -0.06), (d0, -0.95), color: luma(55%))
})

// Ví dụ 4: Trụ lăn không trượt trong máng trụ
#let hinh-vd-tru-trong-mang() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (0, 0)
  let RR = 2.5
  let rr = 0.75
  let goc = 28deg
  // Máng: cung tròn dưới, tô gạch phía ngoài
  let ngoai = range(0, 61).map(i => polar(RR + 0.22, 195deg + i * 150deg / 60, origin: C))
  let trong = range(0, 61).map(i => polar(RR, 345deg - i * 150deg / 60, origin: C))
  draw.line(..ngoai, ..trong, close: true, fill: materials.ground, stroke: none)
  draw.line(..ngoai, ..trong, close: true, fill: hatch(), stroke: none)
  draw.line(..trong, stroke: 0.9pt)
  let P = polar(RR - rr, -90deg + goc, origin: C)
  let K = polar(RR, -90deg + goc, origin: C)
  draw.circle(P, radius: rr, fill: materials.pulley, stroke: 0.9pt + pal.pulley)
  draw.circle(P, radius: 0.05, fill: pal.pulley, stroke: none)
  guide(C, (0, -RR), color: luma(40%))
  guide(C, K, color: luma(40%))
  angle-arrow(C, 0.6, -90deg, -90deg + goc, label: $theta$, label-gap: 0.22)
  draw.line(P, polar(rr, 60deg, origin: P), stroke: 0.6pt)
  tag-segment(P, polar(rr, 60deg, origin: P), $r$, offset: -0.18)
  dot(C, label: $C$, pos: "north")
  dot(K, fill: colors.red)
  draw.content(add(K, (0.3, -0.12)), halo[$K$])
  draw.content(polar(1.45, -128deg, origin: C), $R$)
  guide(C, polar(RR, -128deg, origin: C), color: luma(60%))
})

// Bài 7: Đường hầm thẳng xuyên Trái Đất
#let hinh-bt-duong-ham() = vp-canvas(length: 0.8cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let RR = 2.1
  let yh = -0.95
  let xh = calc.sqrt(RR * RR - yh * yh)
  draw.circle(O, radius: RR, fill: rgb(219, 234, 254), stroke: 0.9pt + colors.blue)
  draw.line((-xh, yh), (xh, yh), stroke: 2.2pt + luma(55%))
  let M = (1.2, yh)
  guide(O, M, color: luma(35%))
  guide(O, (0, yh), color: luma(35%))
  right-angle((0, yh), O, M, size: 0.16)
  let ur = unit(M, O)
  force(M, add(M, ur, s: 0.95), label: $bold(F)$, pos: "north-east")
  component(M, (M.at(0) - 0.95 * calc.abs(ur.at(0)), yh), label: $bold(F)_x$, pos: "south")
  draw.circle(M, radius: 0.1, fill: materials.mass, stroke: 0.7pt + pal.mass)
  dot(O, label: $O$, pos: "north")
  tag-segment(O, M, $r$, offset: -0.22)
  tag((0, yh), $H$, pos: "south-west", gap: 0.1)
  measure((0, yh - 0.65), (M.at(0), yh - 0.65), $x$)
  tag((xh, yh), $B$, pos: "east", gap: 0.1)
  tag((-xh, yh), $A$, pos: "west", gap: 0.1)
})

// Bài 9: Hạt cườm trên vòng xuyến quay quanh đường kính thẳng đứng
#let hinh-bt-vong-quay() = vp-canvas(length: 0.72cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let RR = 1.7
  let goc = 50deg
  draw.line((0, -2.4), (0, 2.5), stroke: (paint: luma(40%), thickness: 0.6pt, dash: "dash-dotted"))
  draw.circle(O, radius: RR, stroke: 1.6pt + colors.slate)
  // Mũi tên quay quanh trục
  let pts = range(0, 41).map(i => {
    let t = 200deg + i * 280deg / 40
    (0.45 * calc.cos(t), 2.15 + 0.13 * calc.sin(t))
  })
  draw.line(..pts, stroke: 0.7pt + colors.blue, mark: head(colors.blue, size: 0.6))
  draw.content((0.75, 2.3), text(fill: colors.blue)[$omega$])
  let M = (RR * calc.sin(goc), -RR * calc.cos(goc))
  guide(O, M, color: luma(35%))
  guide(M, (0, M.at(1)), color: luma(35%))
  angle-arrow(O, 0.6, -90deg, -90deg + goc, label: $theta$, label-gap: 0.22)
  draw.circle(M, radius: 0.13, fill: materials.mass, stroke: 0.7pt + pal.mass)
  dot(O, label: $O$, pos: "west")
  tag-segment(O, M, $R$, offset: 0.2)
})

// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: DAO ĐỘNG CƠ]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Từ nền tảng đến kì thi HSG quốc gia: dao động điều hòa, con lắc lò xo, con lắc đơn, năng lượng, tổng hợp dao động, \
    dao động nhỏ quanh cân bằng, con lắc vật lí, tắt dần, cưỡng bức, mode chuẩn, dao động phi tuyến, bất biến đoạn nhiệt
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// HƯỚNG DẪN SỬ DỤNG TÀI LIỆU
// ============================================================================
#vp-knowledge-box(
  type: "definition",
  title: "Cách dùng tài liệu này — từ con số 0 đến kì thi HSG quốc gia",
  color: mau-chinh,
  content: [
    Tài liệu gồm *bốn phần*, đọc lần lượt từ trên xuống. Mỗi mục có nhãn cấp độ: #vp-level(1) dành cho học sinh mới bắt đầu (lớp 11, thi tốt nghiệp, HSG cấp trường); #vp-level(2) dành cho HSG cấp tỉnh, Olympic 30/4, Duyên hải; #vp-level(3) dành cho đội tuyển thi HSG quốc gia.

    - *Phần A — Nền tảng:* công cụ toán và bảy mục cơ bản của dao động cơ. Mỗi mục có lời giải thích "vì sao", công thức, mẹo, bẫy, ví dụ giải từng bước và bài tự luyện có đáp số.
    - *Phần B — Tám trụ cột nâng cao:* các phương pháp của học sinh giỏi. Mọi công thức đều được chứng minh đầy đủ trong khung "Chứng minh chi tiết".
    - *Phần C — Ví dụ minh họa nâng cao:* 10 bài, mỗi bài ứng với một phương pháp.
    - *Phần D — Bài tập vận dụng:* 15 bài từ cấp tỉnh đến chọn đội tuyển, lời giải in ở cuối tài liệu.
  ],
)

#vp-callout(kind: "insight", title: [Cách học một mục])[
  + Đọc khung *Hiểu bản chất* trước công thức: hiểu vì sao công thức đúng thì không cần học thuộc máy móc.
  + Chép lại khung công thức vào vở và tự chứng minh lại một lần.
  + Che lời giải, tự làm ví dụ mẫu trong 10 phút rồi mới so sánh.
  + Làm phần *Tự luyện* và đối chiếu đáp số. Sai ở đâu thì đọc lại khung *Bẫy thường gặp*.
  + Lộ trình gợi ý: tuần 1–2 làm Phần A; tuần 3–4 làm các trụ cột B1, B2, B3, B4 cùng các ví dụ tương ứng; tuần 5–6 làm B5, B6, B7, B8 và Phần D.
]

#vp-callout(kind: "tip", title: [Kiến thức cần có trước])[
  Định luật II Newton, định luật Hooke $F = k |Delta l|$, động năng $frac(1, 2) m v^2$, thế năng đàn hồi $frac(1, 2) k (Delta l)^2$, định luật bảo toàn cơ năng, chuyển động tròn đều (chuyên đề *Động học*). Ở Phần B cần thêm mômen quán tính và phương trình quay của vật rắn (chuyên đề *Cơ học vật rắn*); những gì cần dùng đều được nhắc lại ngay tại chỗ.
]

// ============================================================================
// PHẦN A: NỀN TẢNG DAO ĐỘNG CƠ
// ============================================================================
= PHẦN A. NỀN TẢNG DAO ĐỘNG CƠ — HỌC TỪ CON SỐ 0

Quanh ta có rất nhiều chuyển động *lặp đi lặp lại*: quả lắc đồng hồ, dây đàn, xích đu, cánh chim, tim đập, nguyên tử trong tinh thể. Điểm chung của chúng là có một *vị trí cân bằng* và một *lực luôn kéo vật về vị trí đó*. Vật bị kéo về, đi quá đà, lại bị kéo ngược lại, và cứ thế lặp lại. Chuyên đề này nghiên cứu loại chuyển động đó. Ta bắt đầu bằng một ít công cụ toán học, vì ngôn ngữ của dao động là *hàm sin và hàm cos*.

== A0. Công cụ toán học dùng trong dao động #vp-level(1)

=== 1. Radian và đường tròn lượng giác

Góc đo bằng *radian* là tỉ số giữa độ dài cung và bán kính: $phi = s / R$. Một vòng tròn ứng với $2 pi$ rad, nên $180 degree = pi$ rad và $1 "rad" approx "57,3" degree$. Trong mọi công thức dao động, *góc phải đo bằng radian*.

Trên đường tròn đơn vị, điểm ứng với góc $phi$ có hoành độ $cos phi$ và tung độ $sin phi$. Khi $phi$ tăng đều, điểm chạy đều trên đường tròn, còn hoành độ của nó chạy qua lại giữa $-1$ và $1$. Đây chính là hình ảnh của dao động (mục A2).

#align(center, table(
  columns: 8,
  inset: (x: 8pt, y: 6pt),
  align: center + horizon,
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 or x == 0 { rgb("#e8f0f8") },
  [*Góc*], [$0$], [$pi / 6$], [$pi / 4$], [$pi / 3$], [$pi / 2$], [$frac(2 pi, 3)$], [$pi$],
  [$cos$], [$1$], [$sqrt(3) / 2$], [$sqrt(2) / 2$], [$1 / 2$], [$0$], [$-1 / 2$], [$-1$],
  [$sin$], [$0$], [$1 / 2$], [$sqrt(2) / 2$], [$sqrt(3) / 2$], [$1$], [$sqrt(3) / 2$], [$0$],
))

=== 2. Hàm điều hòa và các phép biến đổi cần thuộc

Hàm $x(t) = A cos(omega t + phi)$ với $A > 0$ gọi là *hàm điều hòa*. Nó lặp lại sau mỗi khoảng $T = frac(2 pi, omega)$, vì khi $t$ tăng thêm $T$ thì đối số tăng thêm đúng $2 pi$. Các hệ thức đổi hàm dùng liên tục:
$ sin alpha = cos(alpha - pi / 2), quad -cos alpha = cos(alpha + pi), quad -sin alpha = cos(alpha + pi / 2). $
Nhờ chúng, *mọi* biểu thức $A sin(dots)$, $-A cos(dots)$ đều đưa được về dạng chuẩn $A cos(dots)$ để đọc pha.

#vp-callout(kind: "tip", title: [Giải phương trình $cos alpha = c$ bằng đường tròn])[
  Với $|c| <= 1$, đặt $alpha_0 = arccos c in [0, pi]$. Trên đường tròn có *hai* điểm có hoành độ $c$: một ở nửa trên ($alpha = alpha_0$) và một ở nửa dưới ($alpha = -alpha_0$). Nghiệm tổng quát: $alpha = plus.minus alpha_0 + k 2 pi$. Trong dao động, nửa trên ứng với vật đang đi theo chiều âm ($v < 0$), nửa dưới ứng với vật đang đi theo chiều dương ($v > 0$). Đây là chìa khóa để chọn đúng nghiệm.
]

=== 3. Đạo hàm của hàm điều hòa

Từ bảng đạo hàm $(cos u)' = -u' sin u$ và $(sin u)' = u' cos u$:
$ frac(d, d t) [A cos(omega t + phi)] = -A omega sin(omega t + phi) = A omega cos(omega t + phi + pi / 2). $
#vp-callout(kind: "insight", title: [Đạo hàm một hàm điều hòa = nhân với $omega$ và sớm pha $pi / 2$])[
  Lấy đạo hàm một lần thì biên độ nhân thêm $omega$ và pha tăng thêm $pi / 2$. Lấy đạo hàm hai lần thì biên độ nhân $omega^2$ và pha tăng $pi$, tức là *đổi dấu*:
  $ dot.double(x) = -omega^2 x. $
  Hệ thức này là "chứng minh thư" của dao động điều hòa: *gia tốc luôn tỉ lệ với li độ và ngược dấu với li độ*.
]

=== 4. Phương trình $dot.double(x) + omega^2 x = 0$ và nghiệm của nó

Phương trình chứa đạo hàm của ẩn hàm gọi là *phương trình vi phân*. Phương trình $dot.double(x) + omega^2 x = 0$ (với $omega > 0$ là hằng số) có nghiệm tổng quát
$ x(t) = A cos(omega t + phi) quad "hay tương đương" quad x(t) = C_1 cos omega t + C_2 sin omega t. $
Có thể tự kiểm tra bằng cách thay vào: $dot.double(x) = -omega^2 x$ nên vế trái bằng $0$. Nghiệm có *hai hằng số tùy ý* ($A, phi$ hoặc $C_1, C_2$). Chúng được xác định từ *hai điều kiện ban đầu*: li độ $x_0$ và vận tốc $v_0$ lúc $t = 0$. Cụ thể $C_1 = x_0$ và $C_2 = v_0 / omega$.

#vp-callout(kind: "tip", title: [Mẹo "dời gốc" khi có thêm hằng số])[
  Nếu gặp $dot.double(x) + omega^2 x = C$ (với $C$ là hằng số), hãy đặt $X = x - C / omega^2$. Khi đó $dot.double(X) = dot.double(x)$ và phương trình trở về $dot.double(X) + omega^2 X = 0$. Ý nghĩa vật lí: lực không đổi (trọng lực, lực điện, ma sát trượt trong một nửa chu kì) *không làm thay đổi tần số*, nó chỉ *dời vị trí cân bằng* đi một đoạn $C / omega^2$. Mẹo này dùng cho con lắc lò xo treo đứng, ma sát khô, các bài toán đổi vị trí cân bằng.
]

=== 5. Các công thức gần đúng

Khi $|x| << 1$ (với góc đo bằng radian):
$ sin x approx x, quad tan x approx x, quad cos x approx 1 - x^2 / 2, quad (1 + x)^n approx 1 + n x, quad sqrt(1 + x) approx 1 + x / 2. $
Với góc $10 degree approx "0,175" "rad"$, sai số của $sin x approx x$ chỉ khoảng $"0,5" %$. Đó là lí do con lắc đơn dao động với góc nhỏ được coi là dao động điều hòa. Công thức khai triển Taylor tổng quát quanh điểm $x_0$:
$ f(x) approx f(x_0) + f'(x_0) (x - x_0) + frac(1, 2) f''(x_0) (x - x_0)^2. $
Công thức này là nền tảng của mọi bài toán "dao động nhỏ" ở Phần B.

#vp-example(num: "A0.1")[Đưa các biểu thức sau về dạng $A cos(omega t + phi)$ với $A > 0$: (a) $x = -5 cos(2 t)$; (b) $x = 3 sin(pi t + pi / 6)$; (c) $x = -4 sin(10 t)$.][
  (a) $-cos alpha = cos(alpha + pi)$ nên $x = 5 cos(2 t + pi)$. Có thể viết $phi = -pi$; cả hai đều đúng.

  (b) $sin alpha = cos(alpha - pi / 2)$ nên $x = 3 cos(pi t + pi / 6 - pi / 2) = 3 cos(pi t - pi / 3)$.

  (c) $-sin alpha = cos(alpha + pi / 2)$ nên $x = 4 cos(10 t + pi / 2)$.

  *Nhắc lại:* biên độ phải dương. Dấu trừ đứng trước luôn được "nhốt" vào pha.
]

#vp-example(num: "A0.2")[Chứng minh rằng $x(t) = 2 cos 3 t + 2 sqrt(3) sin 3 t$ là một hàm điều hòa. Tìm biên độ và pha ban đầu.][
  Đây là dạng $C_1 cos omega t + C_2 sin omega t$. Đặt $A = sqrt(C_1^2 + C_2^2) = sqrt(4 + 12) = 4$, rồi viết
  $ x = 4 (frac(1, 2) cos 3 t + frac(sqrt(3), 2) sin 3 t) = 4 (cos frac(pi, 3) cos 3 t + sin frac(pi, 3) sin 3 t) = 4 cos(3 t - frac(pi, 3)). $
  Vậy biên độ $A = 4$, pha ban đầu $phi = -pi / 3$. Tổng quát: $C_1 cos omega t + C_2 sin omega t = A cos(omega t + phi)$ với $A = sqrt(C_1^2 + C_2^2)$, $cos phi = C_1 / A$, $sin phi = -C_2 / A$.
]

#vp-practice(
  ([Đổi $72 degree$ và $150 degree$ ra radian.], [$frac(2 pi, 5) approx "1,26" "rad"$; $frac(5 pi, 6) approx "2,62" "rad"$.]),
  ([Đưa $x = -6 sin(4 t - pi / 3)$ về dạng $A cos(omega t + phi)$.], [$x = 6 cos(4 t - pi / 3 + pi / 2) = 6 cos(4 t + pi / 6)$.]),
  ([Giải $cos(2 pi t) = -1 / 2$ với $t in [0; 1]$.], [$2 pi t = frac(2 pi, 3)$ hoặc $frac(4 pi, 3)$, tức $t = 1 / 3$ hoặc $t = 2 / 3$.]),
  ([Kiểm tra $x = e^(-t) cos t$ có thỏa mãn $dot.double(x) + x = 0$ không.], [Không: $dot.double(x) = 2 e^(-t) sin t$, nên $dot.double(x) + x != 0$. Hàm này thỏa mãn $dot.double(x) + 2 dot(x) + 2 x = 0$ (dao động tắt dần, xem B4).]),
  ([Tính gần đúng $sqrt("1,02")$ và $cos "0,1"$.], [$"1,01"$; $"0,995"$.]),
)

== A1. Dao động điều hòa và các đại lượng đặc trưng #vp-level(1)

=== Các khái niệm nền

- *Dao động cơ* là chuyển động qua lại quanh một vị trí cân bằng. Ví dụ: quả lắc đồng hồ, pít-tông, mặt trống.
- *Dao động tuần hoàn* là dao động mà trạng thái (vị trí và vận tốc) lặp lại như cũ sau những khoảng thời gian bằng nhau. Khoảng thời gian ngắn nhất đó gọi là *chu kì* $T$.
- *Dao động điều hòa* là dao động tuần hoàn đơn giản nhất: li độ là một hàm cos (hoặc sin) của thời gian.

#vp-knowledge-box(
  type: "definition",
  title: "Phương trình dao động điều hòa",
  color: mau-chinh,
  content: [
    $ x = A cos(omega t + phi) $
    - $x$: *li độ*, tọa độ của vật tính từ vị trí cân bằng $O$, có dấu.
    - $A > 0$: *biên độ*, độ lệch lớn nhất; vật chạy trong đoạn $[-A; A]$, chiều dài quỹ đạo là $2 A$.
    - $omega > 0$ (rad/s): *tần số góc*. Chu kì $T = frac(2 pi, omega)$ (s) là thời gian thực hiện một dao động toàn phần; tần số $f = 1 / T = omega / (2 pi)$ (Hz) là số dao động trong một giây.
    - $Phi = omega t + phi$: *pha dao động* tại thời điểm $t$; $phi$ là *pha ban đầu* (pha lúc $t = 0$). Pha cho biết vật *đang ở đâu và đi theo chiều nào*.
  ],
)

=== Vận tốc và gia tốc

Lấy đạo hàm theo thời gian (mục A0.3):
$ v = dot(x) = -omega A sin(omega t + phi) = omega A cos(omega t + phi + pi / 2), $
$ a = dot(v) = -omega^2 A cos(omega t + phi) = -omega^2 x. $

#vp-callout(kind: "insight", title: [Đọc nhanh từ các công thức])[
  - *Vận tốc sớm pha $pi / 2$ so với li độ; gia tốc ngược pha với li độ.* Trên Hình A2, cứ dịch đồ thị $x$ sang trái một phần tư chu kì thì được đồ thị $v$ (đã đổi tỉ lệ).
  - *Ở vị trí cân bằng* ($x = 0$): tốc độ lớn nhất $v_max = omega A$, gia tốc bằng $0$.
  - *Ở biên* ($x = plus.minus A$): vận tốc bằng $0$, gia tốc có độ lớn lớn nhất $a_max = omega^2 A$ và *luôn hướng về vị trí cân bằng*.
  - Khi vật đi từ biên về vị trí cân bằng thì $bold(a)$ cùng chiều $bold(v)$: chuyển động *nhanh dần* (nhưng không đều). Khi vật đi từ vị trí cân bằng ra biên thì chuyển động *chậm dần*.
]

#vp-figure(
  hinh-a-do-thi-xva(),
  caption: [Hình A2. Đồ thị li độ, vận tốc và gia tốc theo thời gian (với $phi = 0$). Các đường gióng cách nhau $T / 4$.],
)

#vp-knowledge-box(
  type: "theorem",
  title: "Các hệ thức độc lập với thời gian",
  color: mau-chinh,
  content: [
    $ A^2 = x^2 + frac(v^2, omega^2), quad quad a = -omega^2 x, quad quad A^2 = frac(v^2, omega^2) + frac(a^2, omega^4), quad quad omega = frac(a_max, v_max), quad A = frac(v_max^2, a_max). $
  ],
)

#vp-callout(kind: "proof", title: [Vì sao $A^2 = x^2 + v^2 / omega^2$])[
  Từ $x = A cos Phi$ và $v / omega = -A sin Phi$, bình phương rồi cộng lại: $x^2 + v^2 / omega^2 = A^2 (cos^2 Phi + sin^2 Phi) = A^2$. Hệ thức thứ ba suy ra bằng cách thay $x = -a / omega^2$. Còn $v_max = omega A$ và $a_max = omega^2 A$ cho ngay $omega = a_max / v_max$.

  *Ý nghĩa hình học:* đồ thị $v$ theo $x$ là một *elip*; đồ thị $a$ theo $x$ là một *đoạn thẳng* đi qua gốc tọa độ, có hệ số góc âm $-omega^2$.
]

=== Viết phương trình dao động từ điều kiện ban đầu

#vp-callout(kind: "tip", title: [Quy trình 3 bước])[
  + Tìm $omega$ từ dữ kiện ($omega = frac(2 pi, T) = 2 pi f$, hoặc từ cấu tạo hệ: $sqrt(k / m)$, $sqrt(g / ell)$).
  + Tìm $A$: từ $A = sqrt(x_0^2 + v_0^2 / omega^2)$, hoặc từ chiều dài quỹ đạo $L = 2 A$, hoặc từ $v_max = omega A$.
  + Tìm $phi$: giải $cos phi = x_0 / A$ được hai giá trị $plus.minus alpha_0$. *Chọn dấu theo chiều chuyển động:* $v_0 > 0$ thì $phi < 0$; $v_0 < 0$ thì $phi > 0$ (vì $v_0 = -omega A sin phi$).
]

#vp-callout(kind: "trap")[
  - Quên đổi đơn vị: tần số $f$ (Hz) khác tần số góc $omega$ (rad/s), $omega = 2 pi f$.
  - Chọn sai dấu của $phi$. Bảng nhớ nhanh: vật qua vị trí cân bằng theo chiều dương thì $phi = -pi / 2$; theo chiều âm thì $phi = pi / 2$; ở biên dương thì $phi = 0$; ở biên âm thì $phi = pi$.
  - Viết biên độ âm, ví dụ $x = -4 cos(5 t)$, rồi đọc "$A = -4$". Biên độ luôn dương.
]

#vp-example(num: "A1.1")[Một vật dao động điều hòa theo phương trình $x = 4 cos(2 pi t - pi / 3)$ (cm, s). (a) Xác định biên độ, tần số góc, chu kì, tần số và pha ban đầu. (b) Tại $t = 0$, vật ở đâu và đang đi theo chiều nào? Tính vận tốc, gia tốc lúc đó. (c) Tìm tốc độ cực đại và gia tốc cực đại.][
  (a) $A = 4 "cm"$, $omega = 2 pi "rad/s"$, $T = frac(2 pi, omega) = 1 "s"$, $f = 1 "Hz"$, $phi = -pi / 3$.

  (b) Thay $t = 0$: $x_0 = 4 cos(-pi / 3) = 2 "cm"$. Vận tốc $v_0 = -omega A sin(-pi / 3) = 2 pi dot 4 dot sqrt(3) / 2 = 4 sqrt(3) pi approx "21,8" "cm/s" > 0$: vật đang đi theo chiều dương, ra phía biên dương. Gia tốc $a_0 = -omega^2 x_0 = -8 pi^2 approx -79 thin "cm/s"^2$, hướng về vị trí cân bằng.

  (c) $v_max = omega A = 8 pi approx "25,1" "cm/s"$; $a_max = omega^2 A = 16 pi^2 approx 158 thin "cm/s"^2$.

  *Kiểm tra bằng hệ thức độc lập:* $x_0^2 + v_0^2 / omega^2 = 4 + frac(48 pi^2, 4 pi^2) = 4 + 12 = 16 = A^2$. Khớp.
]

#vp-example(num: "A1.2")[Một vật dao động điều hòa với tần số góc $omega = 10 "rad/s"$. Lúc $t = 0$ vật có li độ $x_0 = -2 "cm"$ và vận tốc $v_0 = 20 sqrt(3) "cm/s"$. Viết phương trình dao động.][
  Biên độ: $A = sqrt(x_0^2 + v_0^2 / omega^2) = sqrt(4 + (2 sqrt(3))^2) = sqrt(16) = 4 "cm"$.

  Pha ban đầu: $cos phi = x_0 / A = -1 / 2$, nên $phi = plus.minus frac(2 pi, 3)$. Vì $v_0 > 0$ (vật đi theo chiều dương) nên chọn $phi = -frac(2 pi, 3)$. Kiểm tra: $v_0 = -omega A sin phi = -40 sin(-frac(2 pi, 3)) = 20 sqrt(3) "cm/s"$. Đúng.

  Phương trình: $x = 4 cos(10 t - frac(2 pi, 3))$ (cm, s).
]

#vp-practice(
  ([Vật dao động theo $x = 6 cos(5 pi t + pi / 6)$ (cm, s). Tìm $T$, $f$, $v_max$, $a_max$.], [$T = "0,4" "s"$; $f = "2,5" "Hz"$; $v_max = 30 pi approx "94,2" "cm/s"$; $a_max = 150 pi^2 thin "cm/s"^2 approx "14,8" thin "m/s"^2$.]),
  ([Một vật dao động điều hòa có $v_max = 20 "cm/s"$ và $a_max = 2 thin "m/s"^2$. Tìm $omega$ và $A$.], [$omega = a_max / v_max = 10 "rad/s"$; $A = v_max / omega = 2 "cm"$.]),
  ([Khi vật có li độ $3 "cm"$ thì tốc độ là $40 "cm/s"$; khi li độ $4 "cm"$ thì tốc độ là $30 "cm/s"$. Tìm $omega$ và $A$.], [Từ $9 + 1600 / omega^2 = 16 + 900 / omega^2$ được $omega = 10 "rad/s"$, $A = 5 "cm"$.]),
  ([Vật dao động với biên độ $5 "cm"$, chu kì $1 "s"$. Viết phương trình nếu lúc $t = 0$ vật qua vị trí cân bằng theo chiều âm.], [$x = 5 cos(2 pi t + pi / 2)$ (cm, s).]),
  ([Vì sao chuyển động của vật từ biên về vị trí cân bằng *không* phải là nhanh dần đều?], [Vì gia tốc $a = -omega^2 x$ thay đổi theo vị trí: lớn nhất ở biên, giảm dần về $0$ ở vị trí cân bằng.]),
)

== A2. Vectơ quay — công cụ giải bài toán thời gian và quãng đường #vp-level(1)

#vp-knowledge-box(
  type: "theorem",
  title: "Dao động điều hòa là hình chiếu của chuyển động tròn đều",
  color: mau-chinh,
  content: [
    Cho điểm $M$ chuyển động tròn đều trên đường tròn tâm $O$, bán kính $A$, với tốc độ góc $omega$, ngược chiều kim đồng hồ. Lúc $t = 0$ bán kính $O M$ hợp với trục $O x$ góc $phi$. Khi đó hình chiếu $P$ của $M$ lên trục $O x$ dao động điều hòa với phương trình $x = A cos(omega t + phi)$. Góc $Phi = omega t + phi$ giữa $O M$ và $O x$ chính là *pha dao động*.
  ],
)

#vp-figure(
  hinh-a-vecto-quay(),
  caption: [Hình A1. Vectơ quay $arrow(O M)$: hình chiếu $P$ dao động điều hòa. Hình chiếu của vận tốc $bold(v)_M$ (độ lớn $omega A$) lên trục cho vận tốc $v$ của $P$.],
)

#vp-callout(kind: "proof", title: [Vì sao hình chiếu lại dao động điều hòa])[
  Sau thời gian $t$, bán kính quay thêm góc $omega t$, nên góc giữa $O M$ và $O x$ là $omega t + phi$. Hoành độ của $M$, cũng là tọa độ của $P$, bằng $A cos(omega t + phi)$. Vận tốc của $M$ có độ lớn $omega A$, vuông góc với $O M$; hình chiếu của nó lên $O x$ là $-omega A sin(omega t + phi)$, đúng bằng $v$. Gia tốc hướng tâm $omega^2 A$ của $M$ chiếu lên $O x$ cho $-omega^2 A cos(omega t + phi) = -omega^2 x$, đúng bằng $a$.
]

#vp-callout(kind: "insight", title: [Nửa trên và nửa dưới của đường tròn])[
  Khi $M$ ở *nửa trên* đường tròn ($0 < Phi < pi$), vận tốc của nó hướng sang trái, nên $P$ đi theo *chiều âm*. Khi $M$ ở *nửa dưới*, $P$ đi theo *chiều dương*. Muốn biết vật đang ở đâu và đi theo chiều nào, chỉ cần đặt đúng điểm $M$ trên đường tròn. Đó là lợi thế lớn nhất của vectơ quay so với giải phương trình lượng giác.
]

=== Bài toán thời gian

Thời gian vật đi từ trạng thái 1 đến trạng thái 2 bằng *thời gian bán kính $O M$ quét được góc tương ứng*:
$ Delta t = frac(Delta Phi, omega) = frac(Delta Phi, 2 pi) T. $

#vp-callout(kind: "tip", title: [Các khoảng thời gian "vàng" — nên thuộc lòng])[
  #align(center, table(
    columns: 4,
    inset: (x: 9pt, y: 5pt),
    align: center + horizon,
    stroke: 0.5pt + luma(70%),
    fill: (x, y) => if y == 0 { rgb("#d1fae5") },
    [*Từ*], [*Đến*], [*Góc quét*], [*Thời gian*],
    [$0$], [$A / 2$], [$pi / 6$], [$T / 12$],
    [$0$], [$A / sqrt(2)$], [$pi / 4$], [$T / 8$],
    [$0$], [$frac(A sqrt(3), 2)$], [$pi / 3$], [$T / 6$],
    [$A / 2$], [$A$], [$pi / 3$], [$T / 6$],
    [$frac(A sqrt(3), 2)$], [$A$], [$pi / 6$], [$T / 12$],
    [$0$], [$A$], [$pi / 2$], [$T / 4$],
  ))
  Nhận xét: đoạn *gần vị trí cân bằng* vật đi nhanh nên tốn ít thời gian; đoạn *gần biên* vật đi chậm nên tốn nhiều thời gian. Nửa đoạn đầu $0 -> A / 2$ chỉ mất $T / 12$, còn nửa đoạn sau $A / 2 -> A$ mất gấp đôi.
]

=== Bài toán quãng đường

- Trong *một chu kì* vật đi được $4 A$; trong *nửa chu kì* đi được $2 A$, *bất kể xuất phát từ đâu*.
- Trong $T / 4$ vật đi được $A$ *chỉ khi* xuất phát từ vị trí cân bằng hoặc từ biên. Nếu xuất phát từ vị trí khác thì quãng đường khác $A$.
- Quãng đường trong khoảng thời gian bất kì: tách $Delta t = n dot T / 2 + Delta t'$ với $Delta t' < T / 2$. Quãng đường bằng $n dot 2 A + s'$, trong đó $s'$ tính bằng vectơ quay.

#vp-knowledge-box(
  type: "theorem",
  title: [Quãng đường lớn nhất và nhỏ nhất trong khoảng thời gian $Delta t < T / 2$],
  color: mau-chinh,
  content: [
    $ s_max = 2 A sin frac(omega Delta t, 2), quad quad s_min = 2 A (1 - cos frac(omega Delta t, 2)). $
  ],
)

#vp-callout(kind: "proof", title: [Chứng minh bằng vectơ quay])[
  Trong thời gian $Delta t$, bán kính quét một góc cố định $Delta Phi = omega Delta t < pi$. Vì vật đi nhanh nhất ở gần vị trí cân bằng, quãng đường lớn nhất khi cung quét *đối xứng qua trục thẳng đứng* (vật đi qua vị trí cân bằng, từ $-x_1$ đến $x_1$). Khi đó hai đầu cung ứng với các góc $pi / 2 plus.minus frac(Delta Phi, 2)$, có hoành độ $minus.plus A sin(frac(Delta Phi, 2))$, nên $s_max = 2 A sin(frac(Delta Phi, 2))$.

  Quãng đường nhỏ nhất khi cung quét *đối xứng qua trục ngang* (vật đi ra biên rồi quay lại). Vật đi từ $x_1 = A cos(frac(Delta Phi, 2))$ ra biên $A$ rồi quay về $x_1$, nên $s_min = 2 (A - A cos(frac(Delta Phi, 2)))$.
]

#vp-example(num: "A2.1")[Một vật dao động điều hòa theo phương trình $x = 10 cos(2 pi t)$ (cm, s). (a) Tìm thời gian ngắn nhất để vật đi từ li độ $5 "cm"$ đến li độ $-5 sqrt(3) "cm"$. (b) Tính quãng đường vật đi được trong $1 / 3 "s"$ đầu tiên. (c) Tìm quãng đường lớn nhất và nhỏ nhất vật đi được trong khoảng thời gian $1 / 3 "s"$. (d) Tìm thời điểm vật đi qua li độ $5 "cm"$ lần thứ 2025.][
  Ta có $A = 10 "cm"$, $omega = 2 pi "rad/s"$, $T = 1 "s"$.

  (a) Li độ $5 = A / 2$ ứng với pha $Phi_1 = pi / 3$ (lấy nửa trên). Li độ $-5 sqrt(3) = -frac(A sqrt(3), 2)$ ứng với pha $Phi_2 = frac(5 pi, 6)$ (cũng nửa trên, vật đi theo chiều âm liên tục). Góc quét $Delta Phi = frac(5 pi, 6) - pi / 3 = pi / 2$, nên $Delta t_min = T / 4 = "0,25" "s"$. Kiểm tra bằng bảng "vàng": từ $A / 2$ về $0$ mất $T / 12$, từ $0$ đến $-frac(A sqrt(3), 2)$ mất $T / 6$; tổng $T / 12 + T / 6 = T / 4$.

  (b) Lúc $t = 0$ vật ở biên dương ($Phi = 0$). Sau $1 / 3 "s"$, bán kính quét $frac(2 pi, 3)$, vật đến $x = 10 cos(frac(2 pi, 3)) = -5 "cm"$. Trong khoảng đó $Phi$ chạy từ $0$ đến $frac(2 pi, 3) < pi$, vật đi một chiều (chiều âm), nên $s = 10 - (-5) = 15 "cm"$.

  (c) $frac(omega Delta t, 2) = pi / 3$: $s_max = 2 dot 10 sin(pi / 3) = 10 sqrt(3) approx "17,3" "cm"$; $s_min = 2 dot 10 (1 - cos(pi / 3)) = 10 "cm"$. Kết quả câu (b) nằm giữa hai giá trị này, hợp lí.

  (d) Mỗi chu kì vật qua li độ $5 "cm"$ hai lần: lần một ở pha $pi / 3$ (lúc $t = 1 / 6 "s"$), lần hai ở pha $frac(5 pi, 3)$ (lúc $t = 5 / 6 "s"$). Vì $2025 = 2 dot 1012 + 1$, lần thứ 2025 xảy ra sau $1012$ chu kì cộng thêm thời gian của lần thứ nhất: $t = 1012 + 1 / 6 approx "1012,17" "s"$.
]

#vp-callout(kind: "trap")[
  - Dùng "$T / 4$ ứng với quãng đường $A$" khi vật không xuất phát từ biên hoặc vị trí cân bằng.
  - Tính quãng đường bằng $|x_2 - x_1|$ trong khi vật đã *đổi chiều* ở giữa chừng (bán kính quét qua trục ngang).
  - Đếm số lần đi qua một li độ mà quên kiểm tra *chiều* đề yêu cầu ("đi qua theo chiều dương" thì mỗi chu kì chỉ có một lần).
]

#vp-practice(
  ([Vật dao động với $A = 8 "cm"$, $T = 2 "s"$. Tìm thời gian ngắn nhất để vật đi từ li độ $4 "cm"$ đến li độ $8 "cm"$.], [$T / 6 = 1 / 3 "s"$.]),
  ([Tìm tốc độ trung bình lớn nhất của vật trong khoảng thời gian $T / 3$.], [$s_max = 2 A sin(pi / 3) = A sqrt(3)$, nên $v_"tb,max" = frac(3 sqrt(3) A, T)$.]),
  ([Trong một chu kì, khoảng thời gian vật có $|x| <= A / 2$ là bao nhiêu? Khoảng thời gian vật có tốc độ $|v| >= v_max / 2$ là bao nhiêu?], [$4 dot T / 12 = T / 3$. Tốc độ $|v| >= v_max / 2$ khi $|x| <= frac(A sqrt(3), 2)$, chiếm $4 dot T / 6 = frac(2 T, 3)$.]),
  ([Vật dao động theo $x = 4 cos(pi t - pi / 2)$ (cm, s). Tính quãng đường đi được trong $"2,5" "s"$ đầu.], [$"2,5" "s" = T + T / 4$, vật xuất phát từ vị trí cân bằng: $s = 4 A + A = 20 "cm"$.]),
)

== A3. Con lắc lò xo #vp-level(1)

=== Vì sao con lắc lò xo dao động điều hòa?

Xét vật khối lượng $m$ gắn vào lò xo độ cứng $k$, trượt không ma sát trên mặt ngang (Hình A3a). Chọn gốc $O$ tại vị trí lò xo không biến dạng. Khi vật có li độ $x$, lò xo biến dạng đúng một đoạn $x$, nên lực đàn hồi tác dụng lên vật là $F = -k x$. Theo định luật II Newton:
$ m dot.double(x) = -k x quad arrow.l.r.double quad dot.double(x) + frac(k, m) x = 0. $
Đây đúng là phương trình ở mục A0.4 với $omega^2 = k / m$. Vậy vật dao động điều hòa với
$ omega = sqrt(frac(k, m)), quad quad T = 2 pi sqrt(frac(m, k)), quad quad f = frac(1, 2 pi) sqrt(frac(k, m)). $

#vp-figure(
  hinh-a-lo-xo(),
  caption: [Hình A3. (a) Con lắc nằm ngang: gốc $O$ tại vị trí lò xo không biến dạng, lực kéo về $F = -k x$. (b) Con lắc treo đứng: ở vị trí cân bằng lò xo đã giãn $Delta l_0 = m g \/ k$.],
)

#vp-callout(kind: "insight", title: [Chu kì không phụ thuộc biên độ])[
  Kéo vật ra xa gấp đôi thì lực kéo về cũng lớn gấp đôi, vật được tăng tốc mạnh gấp đôi và đi quãng đường gấp đôi trong *cùng một thời gian*. Tính chất này gọi là *tính đẳng thời*. Nó chỉ đúng khi lực kéo về tỉ lệ bậc nhất với li độ; với lực phi tuyến thì chu kì phụ thuộc biên độ (Phần B, trụ cột B7). Chu kì cũng *không phụ thuộc $g$*: đem con lắc lò xo lên Mặt Trăng, chu kì giữ nguyên.
]

=== Con lắc lò xo treo thẳng đứng và trên mặt phẳng nghiêng

Ở vị trí cân bằng, lực đàn hồi cân bằng với trọng lực, nên lò xo giãn một đoạn $Delta l_0$:
$ k Delta l_0 = m g quad arrow.r.double quad Delta l_0 = frac(m g, k), quad T = 2 pi sqrt(frac(m, k)) = 2 pi sqrt(frac(Delta l_0, g)). $
Chọn gốc $O$ tại vị trí cân bằng, trục $O x$ hướng xuống. Khi vật có li độ $x$, lò xo giãn $Delta l_0 + x$, và hợp lực tác dụng lên vật là
$ m g - k (Delta l_0 + x) = -k x. $
Trọng lực đã "bù trừ" hết với phần lực đàn hồi $k Delta l_0$. Do đó phương trình chuyển động y hệt con lắc nằm ngang, chỉ khác là *gốc tọa độ dời về vị trí cân bằng* (đúng như mẹo dời gốc ở A0.4). Trên mặt phẳng nghiêng góc $alpha$ không ma sát, chỉ thành phần $m g sin alpha$ dọc mặt nghiêng tham gia, nên $Delta l_0 = m g sin alpha \/ k$; chu kì vẫn là $2 pi sqrt(m / k)$.

#vp-callout(kind: "trap", title: [Lực đàn hồi và lực kéo về là hai lực khác nhau])[
  - *Lực kéo về* (hợp lực) $F_"kv" = -k x$, tính từ *vị trí cân bằng*; độ lớn lớn nhất $k A$.
  - *Lực đàn hồi* $F_"đh" = k |Delta l|$, tính từ *chiều dài tự nhiên*. Với con lắc treo đứng (trục hướng xuống): $Delta l = Delta l_0 + x$.
    - $F_"đh,max" = k (Delta l_0 + A)$ ở biên dưới.
    - Nếu $A < Delta l_0$: lò xo luôn giãn, $F_"đh,min" = k (Delta l_0 - A)$ ở biên trên.
    - Nếu $A >= Delta l_0$: có lúc lò xo không biến dạng (ở $x = -Delta l_0$), nên $F_"đh,min" = 0$; trên đoạn $x < -Delta l_0$ lò xo bị *nén*.
  Với con lắc nằm ngang thì $Delta l_0 = 0$, hai lực trùng nhau.
]

#vp-callout(kind: "tip", title: [Thời gian lò xo bị nén trong một chu kì (con lắc treo đứng, $A > Delta l_0$)])[
  Lò xo bị nén khi $x < -Delta l_0$. Trên vectơ quay, đó là cung quanh biên âm, có góc $2 arccos(frac(Delta l_0, A))$, nên
  $ t_"nén" = frac(2, omega) arccos frac(Delta l_0, A), quad t_"giãn" = T - t_"nén". $
  Trường hợp hay gặp: $A = 2 Delta l_0$ thì $t_"nén" = T / 3$; $A = sqrt(2) Delta l_0$ thì $t_"nén" = T / 4$.
]

=== Ghép và cắt lò xo

#vp-knowledge-box(
  type: "theorem",
  title: "Độ cứng tương đương",
  color: mau-chinh,
  content: [
    - *Ghép nối tiếp* (lực như nhau, độ giãn cộng lại): $frac(1, k) = frac(1, k_1) + frac(1, k_2)$.
    - *Ghép song song* (độ giãn như nhau, lực cộng lại): $k = k_1 + k_2$. Vật kẹp giữa hai lò xo gắn hai bên tường cũng là ghép song song.
    - *Cắt lò xo:* độ cứng tỉ lệ nghịch với chiều dài, $k ell = k_1 ell_1 = k_2 ell_2$. Cắt đôi lò xo thì mỗi nửa cứng gấp đôi.
  ],
)

#vp-callout(kind: "proof", title: [Vì sao các công thức ghép đúng])[
  *Nối tiếp:* lò xo nhẹ nên lực căng ở mọi chỗ như nhau, bằng $F$. Độ giãn tổng $Delta l = F / k_1 + F / k_2 = F / k$, suy ra $1 / k = 1 / k_1 + 1 / k_2$. *Song song:* hai lò xo cùng giãn $Delta l$, lực tổng $F = k_1 Delta l + k_2 Delta l = k Delta l$. *Cắt lò xo:* coi lò xo dài $ell$ như $n$ đoạn nhỏ giống nhau ghép nối tiếp. Dưới cùng một lực, mỗi đoạn giãn như nhau, nên độ giãn tỉ lệ với chiều dài: $Delta l prop ell$, tức $k prop 1 / ell$.
]

#vp-example(num: "A3.1")[Con lắc lò xo treo thẳng đứng gồm vật $m = 250 "g"$ và lò xo $k = 100 "N/m"$; lấy $g = 10 thin "m/s"^2$. Kéo vật xuống dưới vị trí cân bằng $5 "cm"$ rồi thả nhẹ. (a) Tìm chu kì và độ giãn của lò xo ở vị trí cân bằng. (b) Tìm lực đàn hồi lớn nhất và lực đàn hồi khi vật ở vị trí cao nhất. (c) Tìm thời gian lò xo bị nén trong một chu kì.][
  (a) $omega = sqrt(k / m) = sqrt(100 / "0,25") = 20 "rad/s"$, $T = frac(2 pi, 20) = pi / 10 approx "0,314" "s"$. Độ giãn ở vị trí cân bằng $Delta l_0 = frac(m g, k) = "2,5" / 100 = "0,025" "m" = "2,5" "cm"$.

  (b) Thả nhẹ ở vị trí cách vị trí cân bằng $5 "cm"$ nên $A = 5 "cm"$. Lực đàn hồi lớn nhất ở biên dưới: $F_"max" = k (Delta l_0 + A) = 100 dot "0,075" = "7,5" "N"$. Ở biên trên, $Delta l = Delta l_0 - A = -"2,5" "cm"$: lò xo bị *nén* $"2,5" "cm"$, lực đàn hồi có độ lớn $"2,5" "N"$ và *đẩy vật xuống*.

  (c) $A = 2 Delta l_0$ nên $t_"nén" = frac(2, omega) arccos frac(1, 2) = frac(2 pi, 3 dot 20) = frac(pi, 30) approx "0,105" "s" = T / 3$.
]

#vp-example(num: "A3.2")[Hai lò xo $k_1 = 60 "N/m"$ và $k_2 = 40 "N/m"$ cùng nối với vật $m = 1 "kg"$. Tính chu kì dao động khi hai lò xo ghép nối tiếp và khi ghép song song.][
  Nối tiếp: $k = frac(k_1 k_2, k_1 + k_2) = frac(2400, 100) = 24 "N/m"$, $T = 2 pi sqrt(1 / 24) approx "1,28" "s"$.

  Song song: $k = 100 "N/m"$, $T = 2 pi sqrt(1 / 100) approx "0,628" "s"$. Ghép song song làm hệ "cứng" hơn nên dao động nhanh hơn.
]

#vp-practice(
  ([Gắn vật $m_1$ vào lò xo thì chu kì $"0,6" "s"$; gắn vật $m_2$ thì chu kì $"0,8" "s"$. Gắn cả hai vật thì chu kì bao nhiêu?], [$T = sqrt(T_1^2 + T_2^2) = 1 "s"$ (vì $T^2 prop m$).]),
  ([Con lắc lò xo treo đứng, ở vị trí cân bằng lò xo giãn $4 "cm"$. Lấy $g = pi^2 thin "m/s"^2$. Tính chu kì.], [$T = 2 pi sqrt("0,04" / pi^2) = "0,4" "s"$.]),
  ([Con lắc treo đứng có $A = 8 "cm"$, $Delta l_0 = 4 "cm"$. Tìm tỉ số thời gian lò xo giãn và thời gian lò xo nén trong một chu kì.], [$t_"nén" = T / 3$, $t_"giãn" = frac(2 T, 3)$; tỉ số bằng $2$.]),
  ([Vật $m = 1 "kg"$ gắn lò xo $k = 100 "N/m"$ đặt trên mặt nghiêng $30 degree$ nhẵn. Tìm độ giãn của lò xo ở vị trí cân bằng ($g = 10 thin "m/s"^2$).], [$Delta l_0 = frac(m g sin 30 degree, k) = 5 "cm"$.]),
  ([Lò xo dài $30 "cm"$ có $k = 20 "N/m"$ được cắt thành hai đoạn $10 "cm"$ và $20 "cm"$. Tìm độ cứng mỗi đoạn.], [$60 "N/m"$ và $30 "N/m"$.]),
)

== A4. Năng lượng trong dao động điều hòa #vp-level(1)

#vp-knowledge-box(
  type: "definition",
  title: "Động năng, thế năng, cơ năng",
  color: mau-chinh,
  content: [
    $ W_đ = frac(1, 2) m v^2, quad W_t = frac(1, 2) k x^2, quad W = W_đ + W_t = frac(1, 2) k A^2 = frac(1, 2) m omega^2 A^2 = "const". $
    Với con lắc treo đứng, $W_t = frac(1, 2) k x^2$ là *tổng* thế năng đàn hồi và thế năng trọng trường, tính từ vị trí cân bằng (xem phần chứng minh).
  ],
)

#vp-callout(kind: "proof", title: [Cơ năng không đổi và bằng $frac(1, 2) k A^2$])[
  Thay $x = A cos Phi$, $v = -omega A sin Phi$ và $k = m omega^2$:
  $ W = frac(1, 2) m omega^2 A^2 sin^2 Phi + frac(1, 2) m omega^2 A^2 cos^2 Phi = frac(1, 2) m omega^2 A^2. $
  *Với con lắc treo đứng:* thế năng đàn hồi $frac(1, 2) k (Delta l_0 + x)^2$ cộng thế năng trọng trường $-m g x$ (trục hướng xuống) bằng
  $ frac(1, 2) k Delta l_0^2 + k Delta l_0 x + frac(1, 2) k x^2 - m g x = frac(1, 2) k x^2 + "const", $
  vì $k Delta l_0 = m g$. Hằng số không ảnh hưởng gì, nên ta dùng $W_t = frac(1, 2) k x^2$ với gốc thế năng tại vị trí cân bằng.
]

#vp-figure(
  hinh-a-nang-luong(),
  caption: [Hình A4. Thế năng (parabol) và động năng theo li độ; tổng của chúng không đổi. Hai đường cắt nhau tại $x = plus.minus A \/ sqrt(2)$.],
)

#vp-callout(kind: "insight", title: [Năng lượng dao động với tần số gấp đôi])[
  Dùng $cos^2 Phi = frac(1 + cos 2 Phi, 2)$:
  $ W_t = frac(W, 2) (1 + cos(2 omega t + 2 phi)), quad W_đ = frac(W, 2) (1 - cos(2 omega t + 2 phi)). $
  Động năng và thế năng biến thiên tuần hoàn với tần số góc $2 omega$, tức *chu kì $T / 2$*, quanh giá trị trung bình $W / 2$. Lí do trực quan: trong một chu kì vật qua vị trí cân bằng hai lần, nên động năng đạt cực đại hai lần.
]

#vp-callout(kind: "tip", title: [Vị trí $W_đ = n W_t$])[
  $W_đ = n W_t$ thì $W = (n + 1) W_t$, nên $x = plus.minus frac(A, sqrt(n + 1))$ và $|v| = v_max sqrt(frac(n, n + 1))$. Ví dụ $W_đ = W_t$ tại $x = plus.minus A / sqrt(2)$; $W_đ = 3 W_t$ tại $x = plus.minus A / 2$. Khoảng thời gian giữa hai lần liên tiếp $W_đ = W_t$ là $T / 4$.
]

#vp-example(num: "A4.1")[Con lắc lò xo có $m = 100 "g"$, $k = 40 "N/m"$ dao động với biên độ $5 "cm"$. (a) Tính cơ năng. (b) Tính động năng và tốc độ của vật khi li độ là $3 "cm"$. (c) Ở li độ nào thì động năng gấp 3 lần thế năng?][
  (a) $W = frac(1, 2) k A^2 = frac(1, 2) dot 40 dot thin "0,05"^2 = "0,05" "J"$.

  (b) $W_t = frac(1, 2) dot 40 dot thin "0,03"^2 = "0,018" "J"$, nên $W_đ = "0,05" - "0,018" = "0,032" "J"$ và $v = sqrt(frac(2 W_đ, m)) = sqrt("0,64") = "0,8" "m/s"$. Kiểm tra: $omega = 20 "rad/s"$, $v = omega sqrt(A^2 - x^2) = 20 dot "0,04" = "0,8" "m/s"$. Khớp.

  (c) $W_đ = 3 W_t$ thì $x = plus.minus A / sqrt(4) = plus.minus "2,5" "cm"$.
]

#vp-practice(
  ([Vật $m = 200 "g"$ dao động với tần số $2 "Hz"$, biên độ $5 "cm"$. Tính cơ năng (lấy $pi^2 = 10$).], [$W = frac(1, 2) m (2 pi f)^2 A^2 = "0,04" "J"$.]),
  ([Tại li độ $x = A / 3$, động năng chiếm bao nhiêu phần cơ năng?], [$W_t = W / 9$ nên $W_đ = frac(8 W, 9)$.]),
  ([Con lắc dao động với chu kì $1 "s"$. Thế năng biến thiên tuần hoàn với chu kì bao nhiêu?], [$"0,5" "s"$.]),
  ([Biên độ tăng gấp đôi thì cơ năng thay đổi thế nào? Tốc độ cực đại thay đổi thế nào?], [Cơ năng tăng 4 lần; tốc độ cực đại tăng 2 lần.]),
)

== A5. Con lắc đơn #vp-level(1)

Con lắc đơn gồm vật nhỏ khối lượng $m$ treo vào sợi dây nhẹ, không dãn, dài $ell$. Kéo vật lệch khỏi phương thẳng đứng rồi thả, vật chuyển động trên cung tròn tâm là điểm treo.

#vp-figure(
  hinh-a-con-lac-don(),
  caption: [Hình A5. Con lắc đơn lệch góc $alpha$. Thành phần $bold(P)_t = m g sin alpha$ của trọng lực tiếp tuyến với quỹ đạo và luôn kéo vật về $O$.],
)

=== Vì sao dao động nhỏ của con lắc đơn là dao động điều hòa?

Gọi $s = ell alpha$ là *li độ cong* (độ dài cung tính từ vị trí thấp nhất $O$). Lực căng $bold(T)$ và thành phần $bold(P)_n$ đều vuông góc với quỹ đạo, nên chỉ có $P_t$ làm thay đổi tốc độ:
$ m dot.double(s) = -m g sin alpha. $
Với góc nhỏ ($alpha lt.tilde 10 degree$), $sin alpha approx alpha = s / ell$, nên
$ dot.double(s) + frac(g, ell) s = 0 quad arrow.r.double quad omega = sqrt(frac(g, ell)), quad T = 2 pi sqrt(frac(ell, g)). $
Phương trình dao động: $s = s_0 cos(omega t + phi)$ hoặc $alpha = alpha_0 cos(omega t + phi)$, với $s_0 = ell alpha_0$.

#vp-callout(kind: "insight", title: [Chu kì không phụ thuộc khối lượng])[
  Trọng lực tỉ lệ với $m$, quán tính cũng tỉ lệ với $m$, nên $m$ triệt tiêu, giống hệt hiện tượng mọi vật rơi như nhau. Chu kì chỉ phụ thuộc $ell$ và $g$. Vì vậy con lắc đơn là dụng cụ *đo gia tốc trọng trường* chính xác: đo $ell$ và $T$ rồi tính $g = frac(4 pi^2 ell, T^2)$.
]

#vp-knowledge-box(
  type: "theorem",
  title: [Tốc độ và lực căng dây (đúng với mọi biên độ góc $alpha_0$)],
  color: mau-chinh,
  content: [
    $ v = sqrt(2 g ell (cos alpha - cos alpha_0)), quad quad T = m g (3 cos alpha - 2 cos alpha_0). $
    Khi góc nhỏ: $v_max = alpha_0 sqrt(g ell)$, $T_max = m g (1 + alpha_0^2)$ (ở vị trí thấp nhất), $T_min = m g (1 - alpha_0^2 / 2)$ (ở biên). Cơ năng $W = m g ell (1 - cos alpha_0) approx frac(1, 2) m g ell alpha_0^2$.
  ],
)

#vp-callout(kind: "proof", title: [Chứng minh công thức tốc độ và lực căng])[
  *Tốc độ:* chọn gốc thế năng tại $O$. Ở góc $alpha$, vật cao hơn $O$ một đoạn $ell (1 - cos alpha)$. Bảo toàn cơ năng giữa vị trí biên và vị trí góc $alpha$:
  $ m g ell (1 - cos alpha_0) = frac(1, 2) m v^2 + m g ell (1 - cos alpha) quad arrow.r.double quad v^2 = 2 g ell (cos alpha - cos alpha_0). $
  *Lực căng:* vật chuyển động tròn, nên hợp lực hướng tâm bằng $frac(m v^2, ell)$: $T - m g cos alpha = frac(m v^2, ell) = 2 m g (cos alpha - cos alpha_0)$. Suy ra $T = m g (3 cos alpha - 2 cos alpha_0)$.
  *Góc nhỏ:* dùng $cos x approx 1 - x^2 / 2$, ở $alpha = 0$: $T = m g (3 - 2 + alpha_0^2) = m g (1 + alpha_0^2)$; ở $alpha = alpha_0$: $T = m g cos alpha_0 approx m g (1 - alpha_0^2 / 2)$.
]

=== Gia tốc trọng trường hiệu dụng

Khi con lắc chịu thêm một lực *không đổi* $bold(F)$ (lực điện, lực quán tính trong xe tăng tốc, lực đẩy Ác-si-mét), ta gộp nó với trọng lực thành *trọng lực hiệu dụng* $m bold(g)_"hd" = m bold(g) + bold(F)$. Mọi công thức vẫn đúng khi thay $bold(g)$ bằng $bold(g)_"hd"$; vị trí cân bằng mới là phương của $bold(g)_"hd"$.

#align(center, table(
  columns: (auto, auto, auto),
  inset: (x: 8pt, y: 5pt),
  align: (left + horizon, left + horizon, left + horizon),
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") },
  [*Tình huống*], [*Lực thêm vào*], [*$g_"hd"$*],
  [Thang máy có gia tốc $bold(a)$ hướng lên], [$-m bold(a)$ (hướng xuống)], [$g + a$],
  [Thang máy có gia tốc $bold(a)$ hướng xuống], [$-m bold(a)$ (hướng lên)], [$g - a$],
  [Xe có gia tốc $a$ nằm ngang], [$-m bold(a)$ (nằm ngang)], [$sqrt(g^2 + a^2)$, dây lệch góc $beta$ với $tan beta = a / g$],
  [Điện trường $bold(E)$ thẳng đứng, điện tích $q$], [$q bold(E)$], [$g plus.minus |q| E / m$ (cộng nếu $q bold(E)$ hướng xuống)],
  [Vật trong chất lỏng khối lượng riêng $rho_0$], [lực đẩy Ác-si-mét], [$g (1 - rho_0 / rho)$],
))

#vp-callout(kind: "tip", title: [Sự thay đổi nhỏ của chu kì — dùng gần đúng $(1 + x)^n approx 1 + n x$])[
  Từ $T prop sqrt(ell / g)$: $frac(Delta T, T) approx frac(1, 2) frac(Delta ell, ell) - frac(1, 2) frac(Delta g, g)$.
  - *Nhiệt độ:* $ell = ell_0 (1 + lambda Delta t)$ nên $frac(Delta T, T) approx frac(lambda Delta t, 2)$.
  - *Độ cao $h$:* $g_h = g (R / (R + h))^2$ nên $frac(Delta T, T) approx h / R$.
  - *Độ sâu $d$:* $g_d = g (1 - d / R)$ nên $frac(Delta T, T) approx d / (2 R)$.
  Đồng hồ quả lắc có chu kì tăng thì *chạy chậm*; mỗi ngày đêm chậm $Delta t = 86400 dot frac(Delta T, T)$ giây.
]

#vp-callout(kind: "trap")[
  - Dùng $T = 2 pi sqrt(ell / g)$ khi góc lệch lớn (ví dụ $60 degree$). Công thức chỉ đúng với góc nhỏ; khi góc lớn, chu kì dài hơn (xem B7). Nhưng công thức tốc độ và lực căng ở trên thì đúng với mọi góc.
  - Bấm máy tính ở chế độ độ khi tính $sin alpha approx alpha$: góc phải đổi ra radian.
  - Con lắc vướng đinh: mỗi nửa chu kì ứng với một chiều dài khác nhau, nên $T = (T_1 + T_2) / 2$, *không phải* $2 pi sqrt(ell_"tb" / g)$.
]

#vp-example(num: "A5.1")[Con lắc đơn dài $ell = 1 "m"$, vật $m = 100 "g"$, dao động với biên độ góc $alpha_0 = "0,1" "rad"$; lấy $g = 10 thin "m/s"^2$. Tìm chu kì, tốc độ cực đại, lực căng dây lớn nhất và nhỏ nhất.][
  $T = 2 pi sqrt(1 / 10) approx "1,99" "s"$. $v_max = alpha_0 sqrt(g ell) = "0,1" sqrt(10) approx "0,316" "m/s"$.

  $T_max = m g (1 + alpha_0^2) = 1 dot "1,01" = "1,01" "N"$; $T_min = m g (1 - alpha_0^2 / 2) = "0,995" "N"$. Lực căng chỉ thay đổi khoảng $"1,5" %$: với dao động nhỏ, dây gần như chịu lực bằng trọng lượng vật.
]

#vp-example(num: "A5.2")[Một đồng hồ quả lắc chạy đúng ở mặt đất. Đưa đồng hồ lên độ cao $h = "3,2" "km"$ (nhiệt độ không đổi). Mỗi ngày đêm đồng hồ chạy nhanh hay chậm bao nhiêu? Bán kính Trái Đất $R = 6400 "km"$.][
  $frac(Delta T, T) approx h / R = "3,2" / 6400 = 5 dot 10^(-4) > 0$: chu kì tăng, đồng hồ chạy chậm. Mỗi ngày đêm chậm $86400 dot 5 dot 10^(-4) = "43,2" "s"$.
]

#vp-example(num: "A5.3")[Con lắc đơn treo trong thang máy. Khi thang máy đứng yên, chu kì là $T_0$. Tìm chu kì khi thang máy đi lên nhanh dần đều với gia tốc $a = g / 10$, và khi đi lên chậm dần đều với gia tốc có độ lớn $g / 10$.][
  Đi lên nhanh dần đều: gia tốc hướng lên, lực quán tính hướng xuống, $g_"hd" = g + a = "1,1" g$, nên $T = T_0 / sqrt("1,1") approx "0,953" T_0$.

  Đi lên chậm dần đều: gia tốc hướng *xuống*, $g_"hd" = g - a = "0,9" g$, nên $T = T_0 / sqrt("0,9") approx "1,054" T_0$. *Chú ý:* chiều gia tốc mới quyết định, không phải chiều chuyển động.
]

#vp-practice(
  ([Con lắc dài $ell_1$ có chu kì $"1,2" "s"$; dài $ell_2$ có chu kì $"1,6" "s"$. Tìm chu kì của con lắc dài $ell_1 + ell_2$ và $ell_2 - ell_1$.], [$2 "s"$ và $sqrt("1,12") approx "1,06" "s"$ (vì $T^2 prop ell$).]),
  ([Con lắc dài $ell$, chu kì $T_0$, khi qua vị trí cân bằng thì dây vướng vào đinh ở trung điểm dây. Tìm chu kì mới.], [$T = frac(T_0 + T_0 / sqrt(2), 2) approx "0,854" T_0$.]),
  ([Con lắc treo trong xe chuyển động thẳng nhanh dần đều với gia tốc $a = g / sqrt(3)$ trên đường ngang. Tìm góc lệch của dây ở vị trí cân bằng và chu kì dao động nhỏ theo $T_0$.], [$tan beta = 1 / sqrt(3)$, $beta = 30 degree$; $g_"hd" = frac(2 g, sqrt(3))$, $T = T_0 sqrt(sqrt(3) / 2) approx "0,931" T_0$.]),
  ([Đồng hồ quả lắc chạy đúng ở $20 "°C"$, dây treo có hệ số nở dài $lambda = 2 dot 10^(-5) thin "K"^(-1)$. Ở $30 "°C"$, mỗi ngày đồng hồ chạy nhanh hay chậm bao nhiêu?], [Chậm $86400 dot frac(lambda Delta t, 2) = "8,64" "s"$.]),
)

== A6. Tổng hợp hai dao động điều hòa cùng phương, cùng tần số #vp-level(1)

Khi một vật tham gia đồng thời hai dao động $x_1 = A_1 cos(omega t + phi_1)$ và $x_2 = A_2 cos(omega t + phi_2)$ (ví dụ con lắc treo trên một giá cũng đang dao động), li độ của vật là $x = x_1 + x_2$.

#vp-knowledge-box(
  type: "theorem",
  title: "Dao động tổng hợp",
  color: mau-chinh,
  content: [
    $x = A cos(omega t + phi)$ là một dao động điều hòa *cùng tần số*, với
    $ A^2 = A_1^2 + A_2^2 + 2 A_1 A_2 cos(phi_2 - phi_1), quad quad tan phi = frac(A_1 sin phi_1 + A_2 sin phi_2, A_1 cos phi_1 + A_2 cos phi_2). $
    - Cùng pha ($Delta phi = k 2 pi$): $A = A_1 + A_2$ (lớn nhất).
    - Ngược pha ($Delta phi = (2 k + 1) pi$): $A = |A_1 - A_2|$ (nhỏ nhất).
    - Vuông pha ($Delta phi = pi / 2 + k pi$): $A = sqrt(A_1^2 + A_2^2)$.
    - Luôn có $|A_1 - A_2| <= A <= A_1 + A_2$.
  ],
)

#vp-figure(
  hinh-a-fresnel(),
  caption: [Hình A6. Giản đồ Fresnel: vectơ biểu diễn dao động tổng hợp là tổng hai vectơ $bold(A)_1$, $bold(A)_2$ theo quy tắc hình bình hành. Cả hình quay đều với tốc độ góc $omega$ nên giữ nguyên hình dạng.],
)

#vp-callout(kind: "proof", title: [Vì sao cộng vectơ quay])[
  Biểu diễn $x_1$, $x_2$ bằng hai vectơ quay $bold(A)_1$, $bold(A)_2$ cùng tốc độ góc $omega$. Hình chiếu của tổng hai vectơ bằng tổng hai hình chiếu, nên $x = x_1 + x_2$ là hình chiếu của $bold(A) = bold(A)_1 + bold(A)_2$. Vì hai vectơ quay cùng tốc độ, góc giữa chúng không đổi, nên hình bình hành quay như một vật rắn: $bold(A)$ có độ dài không đổi và quay đều với tốc độ $omega$. Độ dài của $bold(A)$ tính theo định lí cosin; góc $phi$ tính từ hình chiếu của $bold(A)$ lên hai trục.
]

#vp-callout(kind: "tip", title: [Khoảng cách giữa hai vật dao động trên hai đường song song])[
  Hai vật dao động $x_1$, $x_2$ dọc hai đường thẳng song song sát nhau. Khoảng cách theo phương dao động $d = |x_1 - x_2|$ cũng biến thiên điều hòa, với biên độ $|bold(A)_1 - bold(A)_2| = sqrt(A_1^2 + A_2^2 - 2 A_1 A_2 cos Delta phi)$. Hai vật gặp nhau (ngang nhau) khi $x_1 = x_2$, tức hai lần trong mỗi chu kì.
]

#vp-example(num: "A6.1")[Một vật tham gia đồng thời hai dao động $x_1 = 3 cos(10 t)$ và $x_2 = 4 cos(10 t + pi / 2)$ (cm, s). Viết phương trình dao động tổng hợp và tìm tốc độ cực đại.][
  Hai dao động vuông pha: $A = sqrt(9 + 16) = 5 "cm"$. $tan phi = frac(3 sin 0 + 4 sin(pi / 2), 3 cos 0 + 4 cos(pi / 2)) = 4 / 3$, và vectơ $bold(A)$ nằm ở góc phần tư thứ nhất, nên $phi approx "0,927" "rad"$ ($approx 53 degree$). Vậy $x = 5 cos(10 t + "0,927")$ (cm, s), $v_max = 50 "cm/s"$.
]

#vp-example(num: "A6.2")[Hai chất điểm dao động trên hai đường thẳng song song sát nhau, cùng vị trí cân bằng, với $x_1 = 6 cos(4 pi t)$ và $x_2 = 6 cos(4 pi t + pi / 3)$ (cm, s). Tìm khoảng cách lớn nhất giữa hai chất điểm theo phương dao động, và số lần chúng ngang nhau trong $1 "s"$.][
  $x_1 - x_2$ có biên độ $sqrt(36 + 36 - 72 cos(pi / 3)) = 6 "cm"$, nên khoảng cách lớn nhất là $6 "cm"$. Chu kì $T = "0,5" "s"$; mỗi chu kì hai vật ngang nhau 2 lần, nên trong $1 "s"$ có 4 lần.
]

#vp-practice(
  ([Hai dao động có biên độ $6 "cm"$ và $8 "cm"$. Biên độ tổng hợp có thể nhận những giá trị nào? Khi nào bằng $10 "cm"$?], [$2 "cm" <= A <= 14 "cm"$; $A = 10 "cm"$ khi hai dao động vuông pha.]),
  ([Tổng hợp $x_1 = 5 cos(omega t + pi / 3)$ và $x_2 = 5 cos(omega t - pi / 3)$.], [$x = 5 cos(omega t)$.]),
  ([Hai dao động thành phần vuông pha, biên độ tổng hợp $10 "cm"$, biên độ một thành phần $6 "cm"$. Tìm biên độ thành phần kia.], [$8 "cm"$.]),
)

== A7. Dao động tắt dần, dao động duy trì, dao động cưỡng bức và cộng hưởng #vp-level(1)

=== Dao động tắt dần

Trong thực tế luôn có ma sát và lực cản. Chúng sinh công âm, làm cơ năng giảm dần, nên *biên độ giảm dần theo thời gian*. Dao động như vậy gọi là *dao động tắt dần*. Có hai kiểu lực cản hay gặp:
- *Ma sát khô* (vật trượt trên mặt sàn), độ lớn không đổi $mu m g$. Biên độ giảm *đều* theo thời gian: mỗi nửa chu kì giảm cùng một lượng. Chi tiết ở B4.
- *Lực cản nhớt* (trong không khí, chất lỏng, khi vận tốc nhỏ), tỉ lệ với vận tốc. Biên độ giảm *theo hàm mũ* $A_0 e^(-beta t)$ (Hình A7a).

#vp-knowledge-box(
  type: "theorem",
  title: [Con lắc lò xo nằm ngang chịu ma sát trượt (hệ số $mu$)],
  color: mau-chinh,
  content: [
    Đặt $x_0 = frac(mu m g, k)$.
    - Trong mỗi nửa chu kì, vật dao động điều hòa quanh một *vị trí cân bằng tạm* cách $O$ đoạn $x_0$ (về phía ngược với chiều chuyển động). Chu kì vẫn là $T = 2 pi sqrt(m / k)$.
    - Sau mỗi nửa chu kì, biên độ (tính từ $O$) giảm $2 x_0$; sau mỗi chu kì giảm $4 x_0$.
    - Tốc độ lớn nhất đạt được ở vị trí cân bằng tạm đầu tiên: $v_max = omega (A_0 - x_0)$.
    - Vật dừng hẳn khi đến một biên nằm trong vùng $|x| <= x_0$.
    - Quãng đường tổng cộng xấp xỉ $s approx frac(k A_0^2, 2 mu m g)$ (tính đúng khi vật dừng tại $O$).
  ],
)

#vp-callout(kind: "proof", title: [Vì sao vị trí cân bằng tạm cách $O$ đoạn $frac(mu m g, k)$])[
  Khi vật đang đi theo chiều âm (sang trái), ma sát hướng sang phải: $m dot.double(x) = -k x + mu m g$. Viết lại $dot.double(x) + omega^2 x = mu g$, rồi dùng mẹo dời gốc (A0.4): đặt $X = x - x_0$ với $x_0 = frac(mu g, omega^2) = frac(mu m g, k)$, ta được $dot.double(X) + omega^2 X = 0$. Vậy trong nửa chu kì này, vật dao động điều hòa quanh $x = +x_0$. Xuất phát từ biên $A_0$, vật đi tới biên đối xứng qua $x_0$, tức $x = 2 x_0 - A_0$: biên độ tính từ $O$ chỉ còn $A_0 - 2 x_0$. Nửa chu kì tiếp theo thì ngược lại, tâm dao động ở $-x_0$.

  *Quãng đường:* khi vật dừng ở $O$, toàn bộ cơ năng ban đầu $frac(1, 2) k A_0^2$ bị ma sát tiêu hao: $mu m g s = frac(1, 2) k A_0^2$.
]

#vp-figure(
  hinh-a-tat-dan-cong-huong(),
  caption: [Hình A7. (a) Dao động tắt dần do lực cản nhớt: biên độ giảm theo hàm mũ. (b) Biên độ dao động cưỡng bức theo tần số ngoại lực: cực đại khi $Omega approx omega_0$; lực cản càng nhỏ thì đỉnh cộng hưởng càng cao và càng nhọn.],
)

=== Dao động duy trì

Muốn dao động không tắt, phải bù đúng phần năng lượng bị mất *trong mỗi chu kì*, bằng một cơ chế được điều khiển bởi chính vật dao động. Ví dụ: đồng hồ quả lắc (dây cót hoặc quả nặng bổ sung năng lượng qua bộ thoát), người đẩy xích đu đúng lúc. Dao động duy trì có *tần số bằng tần số riêng* của hệ.

=== Dao động cưỡng bức và cộng hưởng

Khi hệ chịu một ngoại lực tuần hoàn $F = F_0 cos(Omega t)$, sau một thời gian chuyển tiếp ngắn, hệ dao động với:
- *tần số bằng tần số của ngoại lực* $Omega$ (không phải tần số riêng $omega_0$);
- *biên độ không đổi*, phụ thuộc $F_0$, lực cản và độ chênh lệch giữa $Omega$ và $omega_0$.

Khi $Omega$ tiến gần $omega_0$, biên độ tăng mạnh và đạt cực đại. Hiện tượng đó gọi là *cộng hưởng* (Hình A7b). Lực cản càng nhỏ, cộng hưởng càng nhọn và cao. Lí thuyết định lượng có ở trụ cột B5.

#vp-callout(kind: "insight", title: [Vì sao có cộng hưởng?])[
  Khi tần số ngoại lực bằng tần số riêng, ngoại lực *luôn cùng chiều với vận tốc* của vật, nên luôn sinh công dương và bơm năng lượng vào hệ. Năng lượng tăng cho đến khi phần bị lực cản tiêu hao trong mỗi chu kì bằng đúng phần được bơm vào. Nếu lệch tần số, có lúc ngoại lực cùng chiều vận tốc (bơm vào), có lúc ngược chiều (rút ra), nên năng lượng tích lũy ít hơn.
]

#vp-callout(kind: "tip", title: [Bài toán "chạy qua các khe ray / bước chân"])[
  Nếu một hệ có chu kì riêng $T_0$ bị kích thích bởi các cú va đập cách nhau một khoảng cố định $L$ (khe nối ray, gờ giảm tốc, bước chân) khi chuyển động với tốc độ $v$, thì chu kì của ngoại lực là $L / v$. Cộng hưởng xảy ra khi $L / v = T_0$, tức $v = L / T_0$.
]

#vp-example(num: "A7.1")[Một người xách xô nước đi trên đường, mỗi bước dài $50 "cm"$. Chu kì dao động riêng của nước trong xô là $1 "s"$. Người đó đi với tốc độ bao nhiêu thì nước sóng sánh mạnh nhất?][
  Mỗi bước chân tác dụng một cú kích thích, nên chu kì ngoại lực là $L \/ v = "0,5" \/ v$ (s, với $v$ tính bằng m/s). Cộng hưởng khi $"0,5" \/ v = 1$, tức $v = "0,5" "m/s" = "1,8" "km/h"$.
]

#vp-example(num: "A7.2")[Con lắc lò xo nằm ngang có $k = 100 "N/m"$, $m = 100 "g"$, hệ số ma sát giữa vật và sàn $mu = "0,1"$; $g = 10 thin "m/s"^2$. Kéo vật ra khỏi vị trí lò xo không biến dạng $10 "cm"$ rồi thả nhẹ. (a) Tìm tốc độ lớn nhất của vật. (b) Tìm độ giảm biên độ sau mỗi chu kì, số dao động thực hiện được và tổng quãng đường đến khi dừng.][
  $x_0 = frac(mu m g, k) = "0,1" dot "0,1" dot 10 / 100 = 10^(-3) "m" = "0,1" "cm"$; $omega = sqrt(1000) approx "31,6" "rad/s"$.

  (a) $v_max = omega (A_0 - x_0) = "31,6" dot "0,099" approx "3,13" "m/s"$.

  (b) Mỗi nửa chu kì biên độ giảm $2 x_0 = "0,2" "cm"$, mỗi chu kì giảm $"0,4" "cm"$. Sau $n$ nửa chu kì, biên độ còn $10 - "0,2" n$ (cm); vật dừng khi biên độ không vượt quá $x_0 = "0,1" "cm"$. Với $n = 50$ thì biên độ bằng $0$: vật dừng đúng tại $O$ sau 50 nửa chu kì, tức 25 dao động. Vì vật dừng tại $O$, toàn bộ cơ năng bị ma sát tiêu hao: $s = frac(k A_0^2, 2 mu m g) = frac(100 dot "0,01", 2 dot "0,1" dot "0,1" dot 10) = 5 "m"$.
]

#vp-practice(
  ([Biên độ của một con lắc giảm $3 %$ sau mỗi chu kì. Cơ năng giảm bao nhiêu phần trăm sau mỗi chu kì?], [$1 - "0,97"^2 approx "5,9" %$ (xấp xỉ gấp đôi độ giảm biên độ).]),
  ([Toa tàu đặt trên hệ lò xo có chu kì dao động riêng $1 "s"$; mỗi thanh ray dài $"12,5" "m"$. Tàu chạy với tốc độ nào thì toa rung mạnh nhất?], [$v = "12,5" "m/s" = 45 "km/h"$.]),
  ([Con lắc lò xo nằm ngang $k = 100 "N/m"$, $m = 400 "g"$, $mu = "0,1"$, kéo ra $10 "cm"$ rồi thả. Tìm tốc độ lớn nhất ($g = 10 thin "m/s"^2$).], [$x_0 = "0,4" "cm"$; $v_max = sqrt(250) dot "0,096" approx "1,52" "m/s"$.]),
  ([Phân biệt tần số của dao động duy trì và dao động cưỡng bức.], [Dao động duy trì có tần số bằng tần số riêng; dao động cưỡng bức có tần số bằng tần số ngoại lực.]),
)

== A8. Tổng kết Phần A — bảng công thức và quy trình giải bài #vp-level(1)

#align(center, table(
  columns: (auto, 1fr, 1fr),
  inset: (x: 7pt, y: 5pt),
  align: (left + horizon, left + horizon, left + horizon),
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") },
  [*Nội dung*], [*Công thức*], [*Mẹo then chốt*],
  [Phương trình], [$x = A cos(omega t + phi)$; $v = -omega A sin(dots)$; $a = -omega^2 x$], [$v$ sớm pha $pi / 2$, $a$ ngược pha với $x$],
  [Độc lập thời gian], [$A^2 = x^2 + v^2 / omega^2$; $omega = a_max / v_max$], [Chọn dấu $phi$ theo chiều của $v_0$],
  [Vectơ quay], [$Delta t = frac(Delta Phi, omega)$; $s_max = 2 A sin(frac(omega Delta t, 2))$], [Nửa trên: đi chiều âm; nửa dưới: đi chiều dương],
  [Con lắc lò xo], [$T = 2 pi sqrt(m / k) = 2 pi sqrt(frac(Delta l_0, g))$], [Lực đàn hồi tính từ chiều dài tự nhiên],
  [Năng lượng], [$W = frac(1, 2) k A^2$; $W_đ = n W_t$ tại $x = plus.minus A / sqrt(n + 1)$], [$W_đ$, $W_t$ có chu kì $T / 2$],
  [Con lắc đơn], [$T = 2 pi sqrt(ell / g)$; \ $T_"dây" = m g (3 cos alpha - 2 cos alpha_0)$], [Thay $g$ bằng $g_"hd"$ khi có lực không đổi],
  [Tổng hợp], [$A^2 = A_1^2 + A_2^2 + 2 A_1 A_2 cos Delta phi$], [Cộng vectơ Fresnel],
  [Ma sát khô], [$x_0 = frac(mu m g, k)$; giảm $2 x_0$ mỗi nửa chu kì], [Vị trí cân bằng tạm đổi bên sau mỗi nửa chu kì],
))

#vp-callout(kind: "tip", title: [Quy trình 5 bước giải mọi bài dao động cơ bản])[
  + *Xác định hệ và vị trí cân bằng.* Vẽ hình, chọn trục $O x$ với gốc tại vị trí cân bằng, chọn gốc thời gian.
  + *Tìm $omega$* từ cấu tạo hệ ($sqrt(k / m)$, $sqrt(g / ell)$, ...).
  + *Tìm $A$ và $phi$* từ điều kiện ban đầu, nhớ chọn dấu $phi$ theo chiều chuyển động.
  + *Trả lời câu hỏi* bằng công cụ phù hợp: vectơ quay cho thời gian và quãng đường; năng lượng cho tốc độ; định luật II Newton cho lực.
  + *Kiểm tra:* đơn vị, dấu, các trường hợp đặc biệt (ở biên $v = 0$, ở vị trí cân bằng $a = 0$).
]

Đến đây học sinh đã có đủ nền tảng. Phần B trả lời các câu hỏi khó hơn mà đề thi học sinh giỏi hay đặt ra: *làm sao biết một hệ lạ có dao động điều hòa không và tần số bao nhiêu? Vật rắn dao động thế nào? Điều gì xảy ra khi hệ thay đổi giữa chừng? Lực cản và ngoại lực ảnh hưởng ra sao? Nhiều vật liên kết dao động thế nào?*

#pagebreak()

// ============================================================================
// PHẦN B: TÁM TRỤ CỘT PHƯƠNG PHÁP NÂNG CAO
// ============================================================================
= PHẦN B. NÂNG CAO — TÁM TRỤ CỘT PHƯƠNG PHÁP

Ở trình độ học sinh giỏi, đề bài hiếm khi cho sẵn "con lắc lò xo" hay "con lắc đơn". Thay vào đó là một hệ lạ: thanh trên con lăn, trụ lăn trong máng, hạt trên vòng quay, hai vật liên kết, con lắc có dây ngắn dần... Tám trụ cột dưới đây là tám công cụ để *nhận ra dao động, tìm tần số, và xử lí các tình huống phức tạp*. Mỗi trụ cột có khung kiến thức, khung *Chứng minh chi tiết* và các mẹo áp dụng.

== B1. Chứng minh dao động điều hòa: phương pháp lực, năng lượng và thế năng #vp-level(2)

#vp-knowledge-box(
  type: "theorem",
  title: "Ba cách tìm tần số dao động nhỏ của một hệ một bậc tự do",
  color: vp-colors.primary,
  content: [
    Hệ được mô tả bằng *một* tọa độ $q$ (li độ $x$, góc $theta$, độ dài cung $s$...), đo từ vị trí cân bằng.
    1. *Phương pháp lực (hoặc mômen):* viết định luật II Newton (hoặc phương trình quay) và đưa về dạng $dot.double(q) = -omega^2 q$. Khi đó hệ dao động điều hòa với tần số góc $omega$.
    2. *Phương pháp năng lượng:* viết cơ năng dưới dạng
       $ E = frac(1, 2) m_"hd" dot(q)^2 + frac(1, 2) k_"hd" q^2 = "const" quad arrow.r.double quad omega = sqrt(frac(k_"hd", m_"hd")). $
       Ở đây $m_"hd"$ là *khối lượng hiệu dụng* (gom mọi động năng: tịnh tiến, quay, lò xo có khối lượng...) và $k_"hd"$ là *độ cứng hiệu dụng*.
    3. *Phương pháp thế năng (dao động nhỏ quanh cân bằng bền):* nếu $E = frac(1, 2) M(q) dot(q)^2 + U(q)$, vị trí cân bằng $q_0$ thỏa mãn $U'(q_0) = 0$, và cân bằng bền khi $U''(q_0) > 0$. Tần số dao động nhỏ:
       $ omega^2 = frac(U''(q_0), M(q_0)). $
  ],
)

#vp-callout(kind: "proof", title: [Vì sao ba cách cho cùng kết quả])[
  *Cách 2.* Cơ năng không đổi nên $d E \/ d t = 0$:
  $ m_"hd" dot(q) dot.double(q) + k_"hd" q dot(q) = 0 quad arrow.r.double quad dot(q) (m_"hd" dot.double(q) + k_"hd" q) = 0. $
  Vì $dot(q)$ không đồng nhất bằng $0$ khi vật chuyển động, ta có $dot.double(q) = -(k_"hd" \/ m_"hd") q$: đúng phương trình dao động điều hòa.

  *Cách 3.* Khai triển Taylor quanh $q_0$ (mục A0.5): $U(q) approx U(q_0) + U'(q_0) (q - q_0) + frac(1, 2) U''(q_0) (q - q_0)^2$. Số hạng bậc nhất bằng $0$ vì $q_0$ là vị trí cân bằng. Hằng số $U(q_0)$ không ảnh hưởng chuyển động. Vậy với dao động nhỏ, thế năng giống hệt thế năng lò xo có độ cứng $k_"hd" = U''(q_0)$. Trong động năng, $M(q) = M(q_0) + dots$; phần sai khác nhân với $dot(q)^2$ là vô cùng bé bậc ba, nên bỏ được. Áp dụng cách 2 với $m_"hd" = M(q_0)$.

  *Cân bằng không bền:* nếu $U''(q_0) < 0$ thì phương trình là $dot.double(q) = +|omega^2| q$, nghiệm chứa $e^(|omega| t)$ tăng theo hàm mũ: vật rời xa vị trí cân bằng.
]

#vp-figure(
  hinh-b-the-nang(),
  caption: [Hình B1. Gần cực tiểu $x_0$, mọi giếng thế đều giống một parabol (đường đứt nét): dao động nhỏ luôn là dao động điều hòa. Với năng lượng $E$, vật chạy qua lại giữa hai điểm dừng $x_1$, $x_2$.],
)

#vp-callout(kind: "tip", title: [Khối lượng hiệu dụng — gom mọi động năng về một biến])[
  - Ròng rọc (mômen quán tính $I$, bán kính $R$) mà dây không trượt: động năng quay $frac(1, 2) I omega^2 = frac(1, 2) (I \/ R^2) v^2$, đóng góp $I \/ R^2$ vào $m_"hd"$. Ròng rọc đĩa đặc góp $M \/ 2$.
  - Vật lăn không trượt (khối lượng $m$, bán kính $r$): $m_"hd" = m + I \/ r^2$. Trụ đặc: $frac(3, 2) m$; vành mỏng: $2 m$; quả cầu đặc: $frac(7, 5) m$.
  - *Lò xo có khối lượng $m_s$* (một đầu cố định, đầu kia gắn vật vận tốc $v$): đóng góp $m_s \/ 3$ (chứng minh bên dưới). Chu kì $T = 2 pi sqrt((m + m_s \/ 3) \/ k)$.
]

#vp-callout(kind: "proof", title: [Vì sao lò xo đóng góp $m_s \/ 3$])[
  Giả sử lò xo dài $L$ giãn đều. Đoạn nhỏ $d y$ ở cách đầu cố định khoảng $y$ có khối lượng $d m = (m_s \/ L) d y$ và vận tốc $v y \/ L$ (tỉ lệ bậc nhất từ $0$ ở đầu cố định đến $v$ ở đầu gắn vật). Động năng của lò xo:
  $ W_đ = integral_0^L frac(1, 2) frac(m_s, L) (frac(v y, L))^2 d y = frac(m_s v^2, 2 L^3) dot frac(L^3, 3) = frac(1, 2) dot frac(m_s, 3) dot v^2. $
]

#vp-callout(kind: "tip", title: [Kho kết quả nên thuộc (mỗi kết quả là một bài tập nhỏ)])[
  #align(center, table(
    columns: (auto, auto),
    inset: (x: 8pt, y: 5pt),
    align: (left + horizon, left + horizon),
    stroke: 0.5pt + luma(70%),
    fill: (x, y) => if y == 0 { rgb("#d1fae5") },
    [*Hệ*], [*Tần số góc dao động nhỏ*],
    [Cột chất lỏng dài $L$ trong ống chữ U tiết diện đều], [$omega = sqrt(2 g \/ L)$],
    [Khối nổi thẳng đứng, phần chìm sâu $h$], [$omega = sqrt(g \/ h)$],
    [Vật trong đường hầm thẳng xuyên Trái Đất đồng chất], [$omega = sqrt(g \/ R)$, không phụ thuộc vị trí hầm],
    [Vật giữa hai dây (lò xo) căng lực $F_0$, mỗi bên dài $a$, dao động ngang], [$omega = sqrt(2 F_0 \/ (m a))$],
    [Thanh trên hai con lăn quay ngược chiều, cách nhau $2 d$], [$omega = sqrt(mu g \/ d)$ (Ví dụ 1)],
    [Trụ đặc lăn không trượt trong máng trụ], [$omega = sqrt(2 g \/ (3 (R - r)))$ (Ví dụ 4)],
  ))
]

#vp-callout(kind: "proof", title: [Ống chữ U bằng phương pháp năng lượng])[
  Cột chất lỏng khối lượng riêng $rho$, tiết diện $S$, tổng chiều dài $L$. Khi mặt chất lỏng nhánh trái hạ $x$ thì nhánh phải dâng $x$. Kết quả giống như chuyển một cột chất lỏng dài $x$ (khối lượng $rho S x$) từ nhánh trái lên đặt trên nhánh phải, khối tâm của nó được nâng thêm $x$. Do đó thế năng tăng $Delta U = rho S x dot g x = rho S g x^2$. Mọi phần tử chất lỏng chuyển động cùng tốc độ $dot(x)$, nên $W_đ = frac(1, 2) rho S L dot(x)^2$. So với dạng chuẩn: $m_"hd" = rho S L$, $k_"hd" = 2 rho S g$, suy ra $omega^2 = 2 g \/ L$.
]

#vp-callout(kind: "trap")[
  - Dùng tọa độ không đo từ vị trí cân bằng rồi kết luận "không phải dao động điều hòa" vì có thêm hằng số. Hãy dời gốc (A0.4).
  - Tính $U''$ tại một điểm không phải vị trí cân bằng.
  - Quên động năng quay của ròng rọc, của vật lăn, hoặc khối lượng của lò xo, nên $m_"hd"$ sai.
  - Dừng ở "$F$ tỉ lệ với $x$" mà quên kiểm tra *dấu*: lực cùng chiều với li độ thì cân bằng không bền.
]

== B2. Con lắc vật lí và dao động của vật rắn #vp-level(2)

#vp-knowledge-box(
  type: "theorem",
  title: "Con lắc vật lí",
  color: vp-colors.primary,
  content: [
    Vật rắn khối lượng $m$ quay quanh trục nằm ngang qua $O$; khối tâm $G$ cách trục $O G = d$; mômen quán tính đối với trục là $I_O$ (Hình B2). Phương trình quay: $I_O dot.double(theta) = -m g d sin theta$. Với góc nhỏ:
    $ omega = sqrt(frac(m g d, I_O)), quad T = 2 pi sqrt(frac(I_O, m g d)) = 2 pi sqrt(frac(ell_"td", g)), quad ell_"td" = frac(I_O, m d). $
    $ell_"td"$ là *chiều dài rút gọn*: con lắc đơn dài $ell_"td"$ có cùng chu kì. Theo định lí Huygens–Steiner $I_O = I_G + m d^2 = m (rho^2 + d^2)$, với $rho$ là *bán kính quán tính* đối với trục qua $G$:
    $ T(d) = 2 pi sqrt(frac(rho^2 + d^2, g d)), quad T_min = 2 pi sqrt(frac(2 rho, g)) "khi" d = rho. $
    Hai khoảng cách $d_1$, $d_2$ cho cùng chu kì thì $d_1 d_2 = rho^2$ và $d_1 + d_2 = ell_"td"$ (*con lắc thuận nghịch*).
  ],
)

#vp-figure(
  hinh-b-con-lac-vat-li(),
  caption: [Hình B2. Con lắc vật lí: mômen của trọng lực đối với trục $O$ là $-m g d sin theta$.],
)

#align(center, table(
  columns: (auto, auto),
  inset: (x: 9pt, y: 5pt),
  align: (left + horizon, center + horizon),
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") },
  [*Vật (khối lượng $m$)*], [*Mômen quán tính đối với trục qua khối tâm*],
  [Thanh mảnh dài $L$, trục vuông góc thanh], [$m L^2 \/ 12$ (đối với trục qua một đầu: $m L^2 \/ 3$)],
  [Vành tròn mỏng bán kính $R$, trục qua tâm vuông góc mặt vành], [$m R^2$],
  [Đĩa (trụ) đặc bán kính $R$, trục đối xứng], [$m R^2 \/ 2$],
  [Quả cầu đặc / vỏ cầu mỏng bán kính $R$], [$2 m R^2 \/ 5$ / $2 m R^2 \/ 3$],
))

#vp-callout(kind: "proof", title: [Chu kì cực tiểu và tính thuận nghịch])[
  *Cực tiểu.* $T^2 prop f(d) = frac(rho^2 + d^2, d) = d + frac(rho^2, d) >= 2 rho$ theo bất đẳng thức Cô-si, dấu bằng khi $d = rho$. Ý nghĩa: treo quá gần khối tâm thì mômen lực nhỏ nên dao động chậm; treo quá xa thì mômen quán tính lớn nên cũng chậm.

  *Thuận nghịch.* Với chiều dài rút gọn $ell$ cho trước, phương trình $frac(rho^2 + d^2, d) = ell$ tương đương $d^2 - ell d + rho^2 = 0$. Theo Vi-ét, hai nghiệm thỏa mãn $d_1 + d_2 = ell$ và $d_1 d_2 = rho^2$. Vậy nếu treo vật tại $O_1$ (cách $G$ đoạn $d_1$) rồi lật ngược, treo tại $O_2$ nằm phía bên kia $G$ (cách $G$ đoạn $d_2$), chu kì không đổi, và khoảng cách $O_1 O_2$ bằng đúng $ell_"td"$. Đây là nguyên lí *con lắc Kater* đo $g = 4 pi^2 ell_"td" \/ T^2$ mà không cần biết mômen quán tính.
]

#vp-callout(kind: "tip", title: [Vật lăn không trượt — dùng năng lượng với khối lượng hiệu dụng])[
  Với vật lăn, đừng viết phương trình lực vì phải tìm thêm lực ma sát nghỉ. Hãy viết năng lượng: $W_đ = frac(1, 2) (m + I_G \/ r^2) v_G^2$, rồi áp dụng B1. Chú ý *liên kết lăn không trượt*: tốc độ góc của vật bằng $v_G \/ r$ (đối với mặt lăn đứng yên).
]

#vp-callout(kind: "tip", title: [Con lắc xoắn])[
  Đĩa treo vào sợi dây đàn hồi, xoắn một góc $theta$ thì dây sinh mômen cản $-kappa theta$. Phương trình $I dot.double(theta) = -kappa theta$ cho $omega = sqrt(kappa \/ I)$. Chu kì không phụ thuộc $g$; đây là nguyên lí cân xoắn của Cavendish và đồng hồ đeo tay cơ (bánh xe cân bằng với dây tóc).
]

#vp-callout(kind: "trap")[
  - Dùng $I_G$ thay cho $I_O$ trong công thức chu kì. Phải dùng mômen quán tính *đối với trục quay*.
  - Nhầm $d$ (khoảng cách từ trục đến *khối tâm*) với chiều dài của vật.
  - Với vật lăn trong máng: tốc độ khối tâm là $(R - r) dot(theta)$, không phải $R dot(theta)$.
]

== B3. Bài toán thay đổi trạng thái giữa chừng: đổi vị trí cân bằng, va chạm, giữ lò xo #vp-level(2)

Đây là dạng bài gần như luôn có mặt trong đề HSG cấp tỉnh: hệ đang dao động thì *có một biến cố* xảy ra (lực mới xuất hiện, có vật va chạm, giữ cố định một điểm của lò xo, thêm hoặc bớt vật, dây bị vướng...). Toàn bộ dạng bài được giải bằng *một* quy trình.

#vp-knowledge-box(
  type: "theorem",
  title: "Quy trình ghép nối hai giai đoạn",
  color: vp-colors.primary,
  content: [
    + *Ngay trước biến cố:* tìm li độ $x$ và vận tốc $v$ của vật (từ phương trình hoặc năng lượng của giai đoạn 1).
    + *Tại biến cố:* vị trí *không đổi* (vật không thể nhảy chỗ). Vận tốc không đổi, *trừ khi có va chạm* (khi đó dùng bảo toàn động lượng theo phương chuyển động).
    + *Sau biến cố:* tìm tần số mới $omega'$ và *vị trí cân bằng mới* $O'$. Biên độ mới:
       $ A'^2 = (x - x_(O'))^2 + frac(v'^2, omega'^2). $
  ],
)

#align(center, table(
  columns: (1fr, 1.35fr),
  inset: (x: 8pt, y: 5pt),
  align: (left + horizon, left + horizon),
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") },
  [*Biến cố*], [*Điều thay đổi*],
  [Lực không đổi $F$ xuất hiện (bật điện trường, gió, kéo đều)], [$omega$ giữ nguyên; vị trí cân bằng dời đoạn $F \/ k$ theo chiều $bold(F)$. Nếu vật đang đứng yên ở $O$ thì $A' = F \/ k$.],
  [Giữ cố định một điểm của lò xo, phần còn nối với vật chiếm tỉ lệ $f$ chiều dài], [$k' = k \/ f$; li độ mới $x' = f x$; vận tốc giữ nguyên: $A'^2 = f^2 x^2 + f (A^2 - x^2)$.],
  [Va chạm mềm với vật $m_0$ (con lắc treo đứng)], [Vận tốc theo động lượng; $omega' = sqrt(k \/ (m + m_0))$; vị trí cân bằng hạ thêm $m_0 g \/ k$.],
  [Đặt nhẹ vật $m_0$ lên vật đang dao động ngang], [Như va chạm mềm với vật đứng yên: $v' = m v \/ (m + m_0)$; vị trí cân bằng không đổi.],
  [Con lắc đơn vướng đinh khi qua vị trí cân bằng], [Tốc độ giữ nguyên, chiều dài mới $ell'$: $alpha'_0 = alpha_0 sqrt(ell \/ ell')$ (góc nhỏ).],
))

#vp-callout(kind: "proof", title: [Công thức "giữ cố định một điểm của lò xo"])[
  Xét con lắc nằm ngang có li độ $x$ (tính từ vị trí lò xo không biến dạng) và vận tốc $v$ đúng lúc giữ cố định điểm $C$ của lò xo, sao cho đoạn từ $C$ đến vật chiếm tỉ lệ $f$ chiều dài tự nhiên. Lò xo đang giãn đều, nên đoạn đó đang giãn $f x$. Đoạn lò xo mới có độ cứng $k' = k \/ f$ (mục A3) và vị trí cân bằng mới là nơi đoạn này không biến dạng. Vì vậy li độ mới là $x' = f x$, vận tốc giữ nguyên $v$, tần số mới $omega'^2 = k \/ (f m) = omega^2 \/ f$:
  $ A'^2 = f^2 x^2 + frac(v^2, omega'^2) = f^2 x^2 + f frac(v^2, omega^2) = f^2 x^2 + f (A^2 - x^2). $
  Hai trường hợp đặc biệt: giữ khi vật ở vị trí cân bằng thì $A' = A sqrt(f)$; giữ khi vật ở biên thì $A' = f A$. *Năng lượng:* phần thế năng đàn hồi nằm trong đoạn lò xo bị giữ bị "nhốt" lại, không tham gia dao động nữa.
]

#vp-knowledge-box(
  type: "theorem",
  title: "Điều kiện vật không rời, không trượt, dây không chùng",
  color: vp-colors.primary,
  content: [
    - *Vật $m$ đặt trên đĩa dao động thẳng đứng:* phản lực $N = m (g + a_"lên")$. Ở vị trí cao nhất, gia tốc hướng xuống có độ lớn $omega^2 A$, nên vật không rời đĩa khi $A <= g \/ omega^2$. Nếu $A > g \/ omega^2$, vật rời đĩa ở vị trí mà gia tốc hướng xuống của đĩa bằng $g$; với đĩa gắn trên lò xo, đó chính là *vị trí lò xo không biến dạng*.
    - *Vật $m_1$ đặt trên vật $m_2$ dao động ngang* (lò xo gắn $m_2$, ma sát nghỉ $mu$): hai vật cùng dao động khi $m_1 omega^2 A <= mu m_1 g$, tức $A <= mu g (m_1 + m_2) \/ k$.
    - *Dây treo không chùng:* lực căng $T >= 0$ tại mọi vị trí. Lò xo thay bằng dây thì chỉ tác dụng lực khi bị kéo giãn.
  ],
)

#vp-callout(kind: "proof", title: [Vì sao vật rời đĩa đúng lúc lò xo không biến dạng])[
  Khi vật còn nằm trên đĩa, cả hai có cùng gia tốc. Với riêng vật: $m g - N = m a_"xuống"$, nên $N = m (g - a_"xuống")$. Vật rời đĩa khi $N = 0$, tức gia tốc hướng xuống của đĩa bằng $g$. Xét riêng đĩa khối lượng $M$ ngay tại lúc đó ($N = 0$): $M a_"xuống" = M g + F_"lò xo, xuống"$. Để $a_"xuống" = g$ thì lực lò xo phải bằng $0$: lò xo đang có chiều dài tự nhiên. Kết quả này đúng với mọi khối lượng, rất tiện để định vị điểm tách.
]

#vp-callout(kind: "tip", title: [Ba câu hỏi phải tự hỏi trước khi tính])[
  + Biến cố có làm *đổi vị trí cân bằng* không? (lực mới, khối lượng mới trong con lắc treo đứng)
  + Biến cố có làm *đổi tần số* không? (khối lượng mới, độ cứng mới, chiều dài mới)
  + Tại biến cố, *vận tốc có bảo toàn* không? (có va chạm hay không)
]

#vp-callout(kind: "trap")[
  - Dùng li độ $x$ tính từ vị trí cân bằng *cũ* trong công thức biên độ mới.
  - Bảo toàn cơ năng qua va chạm mềm (va chạm mềm luôn mất động năng).
  - Quên rằng thêm khối lượng vào con lắc treo đứng làm *hạ* vị trí cân bằng.
]

== B4. Dao động tắt dần: ma sát khô và lực cản nhớt #vp-level(3)

=== 1. Ma sát khô — biên độ giảm tuyến tính

#vp-knowledge-box(
  type: "theorem",
  title: [Con lắc lò xo chịu ma sát trượt không đổi $mu m g$],
  color: vp-colors.primary,
  content: [
    Đặt $x_0 = mu m g \/ k$. Gọi $A_n$ là khoảng cách từ $O$ (vị trí lò xo không biến dạng) đến biên thứ $n$:
    $ A_(n + 1) = A_n - 2 x_0, quad A_n = A_0 - 2 n x_0. $
    - Mỗi nửa chu kì $T \/ 2 = pi sqrt(m \/ k)$ (không đổi), vật dao động điều hòa quanh tâm tạm $plus.minus x_0$.
    - Vật dừng hẳn ở biên thứ $N$ đầu tiên có $A_N <= x_0$ (nếu hệ số ma sát nghỉ bằng hệ số ma sát trượt). Khi đó $N$ là số nguyên nhỏ nhất thỏa mãn $N >= frac(A_0 - x_0, 2 x_0)$, thời gian chuyển động $N T \/ 2$, vị trí dừng cách $O$ đoạn $A_N$ (bên phải nếu $N$ chẵn, bên trái nếu $N$ lẻ, khi xuất phát từ bên phải).
  ],
)

#vp-callout(kind: "proof", title: [Chứng minh bằng năng lượng (không cần phương trình vi phân)])[
  Giữa hai biên liên tiếp $A_n$ (bên này) và $A_(n + 1)$ (bên kia), vật đứng yên ở hai đầu và đi một chiều được quãng đường $A_n + A_(n + 1)$. Công của ma sát bằng độ giảm thế năng đàn hồi:
  $ frac(1, 2) k (A_n^2 - A_(n + 1)^2) = mu m g (A_n + A_(n + 1)). $
  Chia hai vế cho $A_n + A_(n + 1) > 0$: $A_n - A_(n + 1) = 2 mu m g \/ k = 2 x_0$. Điều kiện dừng: tại biên, lực lò xo $k A_N$ không thắng được ma sát nghỉ cực đại $mu m g$, tức $A_N <= x_0$.
]

#vp-figure(
  hinh-b-ma-sat-kho(),
  caption: [Hình B3. Ma sát khô: biên độ giảm đều $2 x_0$ sau mỗi nửa chu kì (đường bao là đường thẳng), vật dừng khi một biên rơi vào "vùng chết" $|x| <= x_0$.],
)

=== 2. Lực cản nhớt — biên độ giảm theo hàm mũ

#vp-knowledge-box(
  type: "theorem",
  title: "Phương trình dao động tắt dần",
  color: vp-colors.primary,
  content: [
    Lực cản $F_c = -b v$. Đặt $beta = b \/ (2 m)$ (hệ số tắt dần), $omega_0 = sqrt(k \/ m)$:
    $ dot.double(x) + 2 beta dot(x) + omega_0^2 x = 0. $
    - *Cản yếu* $beta < omega_0$: $x = A_0 e^(-beta t) cos(omega_1 t + phi)$, với $omega_1 = sqrt(omega_0^2 - beta^2)$.
    - *Cản tới hạn* $beta = omega_0$: $x = (C_1 + C_2 t) e^(-beta t)$; vật trở về vị trí cân bằng nhanh nhất mà không dao động (giảm xóc ô tô, kim đồng hồ đo).
    - *Cản mạnh* $beta > omega_0$: $x = C_1 e^(-lambda_1 t) + C_2 e^(-lambda_2 t)$, vật bò chậm về vị trí cân bằng.
    *Giảm lượng lôga* $delta = ln frac(A_n, A_(n + 1)) = beta T_1$. *Hệ số phẩm chất* $Q = frac(omega_0, 2 beta)$. Năng lượng giảm theo $e^(-2 beta t)$; mỗi chu kì mất một phần $approx 2 pi \/ Q$ năng lượng.
  ],
)

#vp-callout(kind: "proof", title: [Giải phương trình bằng hàm mũ])[
  Thử nghiệm $x = e^(lambda t)$: thay vào được *phương trình đặc trưng* $lambda^2 + 2 beta lambda + omega_0^2 = 0$, nên $lambda = -beta plus.minus sqrt(beta^2 - omega_0^2)$.
  - Nếu $beta > omega_0$: hai nghiệm thực âm, nghiệm tổng quát là tổ hợp hai hàm mũ giảm.
  - Nếu $beta < omega_0$: $lambda = -beta plus.minus i omega_1$. Dùng công thức Euler $e^(i theta) = cos theta + i sin theta$, phần thực của $e^(lambda t)$ là $e^(-beta t) cos(omega_1 t)$, phần ảo là $e^(-beta t) sin(omega_1 t)$; tổ hợp của chúng cho $A_0 e^(-beta t) cos(omega_1 t + phi)$. Có thể kiểm tra trực tiếp bằng cách thay vào.
  - Nếu $beta = omega_0$: nghiệm kép $lambda = -beta$; nghiệm thứ hai là $t e^(-beta t)$ (thay vào để kiểm tra).

  *Năng lượng:* $frac(d E, d t) = frac(d, d t) (frac(1, 2) m dot(x)^2 + frac(1, 2) k x^2) = dot(x) (m dot.double(x) + k x) = -b dot(x)^2 <= 0$. Với cản yếu, trung bình trên một chu kì $E prop A^2 prop e^(-2 beta t)$. Phần năng lượng mất sau một chu kì: $1 - e^(-2 beta T) approx 2 beta T = 4 pi beta \/ omega_0 = 2 pi \/ Q$.

  *Ý nghĩa của $Q$:* biên độ giảm $e$ lần sau thời gian $1 \/ beta$, tức sau $N_e = frac(1, beta T) = frac(omega_0, 2 pi beta) = Q \/ pi$ dao động. Vậy $Q approx pi N_e$: một âm thoa có $Q approx 1000$ ngân khoảng 300 dao động mới giảm $e$ lần.
]

#vp-callout(kind: "tip", title: [Đo $beta$ và $Q$ từ thực nghiệm])[
  Đếm số dao động $N$ để biên độ giảm một nửa: $e^(-beta N T) = 1 \/ 2$, nên $beta = frac(ln 2, N T)$ và $Q approx frac(pi N, ln 2) approx "4,5" N$. Với cản yếu, $omega_1 approx omega_0 (1 - beta^2 \/ (2 omega_0^2))$: chu kì gần như không đổi.
]

#vp-callout(kind: "trap")[
  - Ma sát khô: biên độ giảm *đều* (cấp số cộng); lực cản nhớt: biên độ giảm *theo hàm mũ* (cấp số nhân). Đừng dùng lẫn hai mô hình.
  - Ma sát khô: vị trí cân bằng tạm *đổi bên* sau mỗi nửa chu kì; tốc độ cực đại đạt tại $plus.minus x_0$, không phải tại $O$.
  - Quên kiểm tra điều kiện dừng: tại biên có $k A_N <= mu_n m g$ thì vật đứng yên luôn.
]

== B5. Dao động cưỡng bức và cộng hưởng — phương pháp biên độ phức #vp-level(3)

#vp-knowledge-box(
  type: "theorem",
  title: [Dao động cưỡng bức dưới tác dụng của $F = F_0 cos Omega t$],
  color: vp-colors.primary,
  content: [
    $ dot.double(x) + 2 beta dot(x) + omega_0^2 x = frac(F_0, m) cos Omega t. $
    Sau giai đoạn chuyển tiếp (dao động riêng tắt dần), vật dao động *với tần số $Omega$*: $x = A cos(Omega t - delta)$, trong đó
    $ A = frac(F_0 \/ m, sqrt((omega_0^2 - Omega^2)^2 + 4 beta^2 Omega^2)), quad tan delta = frac(2 beta Omega, omega_0^2 - Omega^2), quad 0 <= delta <= pi. $
    - *Cộng hưởng biên độ* tại $Omega_r = sqrt(omega_0^2 - 2 beta^2)$, với
      $ A_max = frac(F_0, 2 m beta sqrt(omega_0^2 - beta^2)) approx Q frac(F_0, k). $
    - *Công suất trung bình* ngoại lực truyền cho hệ:
      $ overline(P) = frac(F_0^2, m) dot frac(beta Omega^2, (omega_0^2 - Omega^2)^2 + 4 beta^2 Omega^2), $
      cực đại đúng tại $Omega = omega_0$; độ rộng cộng hưởng (tại nửa công suất cực đại) $Delta Omega approx 2 beta = omega_0 \/ Q$.
  ],
)

#vp-callout(kind: "proof", title: [Biên độ phức: biến phương trình vi phân thành phương trình đại số])[
  Viết ngoại lực dưới dạng $F_0 cos Omega t = "Re"(F_0 e^(i Omega t))$ và tìm nghiệm dạng $x = "Re"(X e^(i Omega t))$, với $X$ là một số phức (gọi là *biên độ phức*). Đạo hàm theo $t$ chỉ là nhân với $i Omega$, nên thay vào phương trình:
  $ (-Omega^2 + 2 i beta Omega + omega_0^2) X = frac(F_0, m) quad arrow.r.double quad X = frac(F_0 \/ m, omega_0^2 - Omega^2 + 2 i beta Omega). $
  Biên độ thật là môđun $A = |X|$; độ lệch pha là $delta = -arg X = arg(omega_0^2 - Omega^2 + 2 i beta Omega)$, cho đúng hai công thức trên. (Nếu chưa quen số phức: thử $x = a cos Omega t + b sin Omega t$, thay vào rồi đồng nhất hệ số của $cos Omega t$ và $sin Omega t$, ta được hệ hai phương trình bậc nhất cho $a$, $b$ và cùng kết quả.)

  *Cực đại biên độ.* Đặt $u = Omega^2$, mẫu số bình phương là $g(u) = (omega_0^2 - u)^2 + 4 beta^2 u$. $g'(u) = -2 (omega_0^2 - u) + 4 beta^2 = 0$ cho $u = omega_0^2 - 2 beta^2$, và $g_min = 4 beta^2 (omega_0^2 - beta^2)$. Suy ra $A_max$.

  *Công suất.* Vận tốc $v = -Omega A sin(Omega t - delta)$. Trung bình của $F v$ trên một chu kì: $overline(P) = frac(1, 2) F_0 Omega A sin delta$. Từ phần ảo của phương trình biên độ phức, $sin delta = 2 beta Omega A m \/ F_0$, nên $overline(P) = m beta Omega^2 A^2 = overline(b v^2)$: công suất ngoại lực đúng bằng công suất lực cản tiêu hao, như phải thế ở trạng thái ổn định. Gần cộng hưởng, $omega_0^2 - Omega^2 approx 2 omega_0 (omega_0 - Omega)$, nên $overline(P) prop frac(1, (omega_0 - Omega)^2 + beta^2)$: giảm còn một nửa khi $|Omega - omega_0| = beta$, độ rộng $2 beta$.
]

#vp-callout(kind: "insight", title: [Ba miền tần số — đọc pha để hiểu vật lí])[
  - $Omega << omega_0$: $delta approx 0$, $A approx F_0 \/ k$. Lò xo "kịp" cân bằng ngoại lực tại mỗi thời điểm (*miền tựa tĩnh*).
  - $Omega = omega_0$: $delta = pi \/ 2$, *vận tốc cùng pha với lực*, ngoại lực luôn sinh công dương. $A = F_0 \/ (2 m beta omega_0) = Q F_0 \/ k$: lớn gấp $Q$ lần độ lệch tĩnh.
  - $Omega >> omega_0$: $delta approx pi$, $A approx F_0 \/ (m Omega^2)$. Vật dao động *ngược pha* với lực, như một vật tự do bị lắc (*miền quán tính*). Đây là nguyên lí chống rung: đặt máy trên đệm mềm có $omega_0$ nhỏ hơn nhiều tần số rung.
]

#vp-callout(kind: "tip", title: [Cưỡng bức qua điểm treo (kích thích động học)])[
  Nếu đầu kia của lò xo dao động theo $x_s = a cos Omega t$ (thay vì có ngoại lực), lực lò xo là $-k (x - x_s)$. Phương trình trở thành $dot.double(x) + 2 beta dot(x) + omega_0^2 x = omega_0^2 a cos Omega t$, tức là cưỡng bức với $F_0 = k a$. Xe chạy trên đường lượn sóng, nhà chịu động đất, con lắc có điểm treo bị lắc đều thuộc loại này (Ví dụ 8, Bài 11).
]

#vp-callout(kind: "trap")[
  - Nhầm tần số của dao động cưỡng bức với tần số riêng.
  - Cho rằng biên độ cực đại đúng tại $omega_0$ khi lực cản đáng kể: cực đại biên độ tại $sqrt(omega_0^2 - 2 beta^2)$, còn cực đại công suất (và vận tốc) mới đúng tại $omega_0$.
  - Không có lực cản và $Omega = omega_0$: biên độ *tăng tuyến tính theo thời gian*, $x = frac(F_0, 2 m omega_0) t sin omega_0 t$, chứ không "vô cùng ngay lập tức".
]

== B6. Hệ nhiều bậc tự do — dao động chuẩn (mode chuẩn) #vp-level(3)

Khi có nhiều vật liên kết với nhau, chuyển động nói chung rất phức tạp. Nhưng luôn tồn tại những cách dao động đặc biệt, gọi là *mode chuẩn*: *mọi vật dao động điều hòa với cùng một tần số và cùng (hoặc ngược) pha*. Hệ có $N$ bậc tự do có $N$ mode chuẩn, và mọi chuyển động (dao động nhỏ) là *chồng chất* của các mode chuẩn.

#vp-figure(
  hinh-b-hai-vat(),
  caption: [Hình B4. Hai vật giống nhau nối bởi ba lò xo giống nhau giữa hai tường; $x_1$, $x_2$ là li độ tính từ vị trí cân bằng.],
)

#vp-knowledge-box(
  type: "theorem",
  title: "Hai vật, ba lò xo (Hình B4)",
  color: vp-colors.primary,
  content: [
    $ m dot.double(x)_1 = -k x_1 + k (x_2 - x_1), quad m dot.double(x)_2 = -k x_2 - k (x_2 - x_1). $
    - *Mode 1 (cùng pha)* $x_1 = x_2$: lò xo giữa không biến dạng, $omega_1 = sqrt(k \/ m)$.
    - *Mode 2 (ngược pha)* $x_1 = -x_2$: lò xo giữa biến dạng gấp đôi, $omega_2 = sqrt(3 k \/ m)$.
    Tọa độ chuẩn $q_1 = x_1 + x_2$ và $q_2 = x_1 - x_2$ dao động độc lập: $dot.double(q)_1 = -omega_1^2 q_1$, $dot.double(q)_2 = -omega_2^2 q_2$.
  ],
)

#vp-callout(kind: "proof", title: [Hai cách tìm mode chuẩn])[
  *Cách 1 — cộng trừ phương trình (dùng đối xứng).* Cộng hai phương trình: $m (dot.double(x)_1 + dot.double(x)_2) = -k (x_1 + x_2)$, tức $dot.double(q)_1 = -(k \/ m) q_1$. Trừ hai phương trình: $m (dot.double(x)_1 - dot.double(x)_2) = -3 k (x_1 - x_2)$, tức $dot.double(q)_2 = -(3 k \/ m) q_2$. Mỗi tọa độ chuẩn là một dao động điều hòa riêng; sau đó $x_1 = (q_1 + q_2) \/ 2$, $x_2 = (q_1 - q_2) \/ 2$.

  *Cách 2 — tổng quát (định thức).* Tìm nghiệm dạng $x_1 = a_1 cos(omega t + phi)$, $x_2 = a_2 cos(omega t + phi)$. Thay vào, mỗi $dot.double(x)$ thành $-omega^2 x$:
  $ (2 k - m omega^2) a_1 - k a_2 = 0, quad -k a_1 + (2 k - m omega^2) a_2 = 0. $
  Hệ có nghiệm khác $0$ khi định thức bằng $0$: $(2 k - m omega^2)^2 = k^2$, tức $2 k - m omega^2 = plus.minus k$. Được $omega^2 = k \/ m$ (khi đó $a_1 = a_2$) và $omega^2 = 3 k \/ m$ (khi đó $a_1 = -a_2$). Cách này dùng được cho hệ không đối xứng và hệ nhiều vật.
]

#vp-knowledge-box(
  type: "theorem",
  title: "Hiện tượng phách — trao đổi năng lượng giữa hai con lắc liên kết yếu",
  color: vp-colors.primary,
  content: [
    Hai con lắc đơn giống nhau (dài $ell$, khối lượng $m$) nối bằng lò xo nhẹ $k$: $omega_1 = sqrt(g \/ ell)$ (cùng pha), $omega_2 = sqrt(g \/ ell + 2 k \/ m)$ (ngược pha). Nếu lúc đầu chỉ con lắc 1 lệch $a$, cả hai đứng yên:
    $ x_1 = a cos(frac(omega_2 - omega_1, 2) t) cos(frac(omega_1 + omega_2, 2) t), quad x_2 = a sin(frac(omega_2 - omega_1, 2) t) sin(frac(omega_1 + omega_2, 2) t). $
    Năng lượng chuyển hoàn toàn từ con lắc 1 sang con lắc 2 sau thời gian $tau = frac(pi, omega_2 - omega_1)$.
  ],
)

#vp-callout(kind: "tip", title: [Mẹo nhận mode chuẩn nhanh])[
  - *Đối xứng:* hệ đối xứng gương thì mode chuẩn hoặc đối xứng ($x_1 = x_2$) hoặc phản đối xứng ($x_1 = -x_2$).
  - *Mode tần số không:* hệ tự do (không gắn tường) luôn có mode $omega = 0$ ứng với chuyển động tịnh tiến của cả hệ. Các mode khác có *khối tâm đứng yên*, dùng điều này để tìm tỉ số biên độ.
  - *Hai vật tự do nối lò xo:* chuyển động tương đối dao động với $omega = sqrt(k \/ mu)$, với khối lượng rút gọn $mu = frac(m_1 m_2, m_1 + m_2)$ (chuyên đề *Các định luật bảo toàn*).
  - *Liên kết yếu* ($k << m g \/ ell$): $omega_2 - omega_1 approx frac(k, m omega_1)$, nên chu kì phách rất dài so với chu kì dao động.
]

== B7. Dao động không điều hòa: chu kì theo năng lượng, định luật đồng dạng, con lắc biên độ lớn #vp-level(3)

Khi lực kéo về không tỉ lệ bậc nhất với li độ (giếng thế không phải parabol, hoặc biên độ lớn), dao động vẫn *tuần hoàn* nhưng *không điều hòa*, và chu kì *phụ thuộc biên độ*.

#vp-knowledge-box(
  type: "theorem",
  title: "Chu kì dao động trong giếng thế bất kì",
  color: vp-colors.primary,
  content: [
    Vật khối lượng $m$ chuyển động một chiều trong thế $U(x)$ với năng lượng $E$, qua lại giữa hai điểm dừng $x_1 < x_2$ (nơi $U = E$, Hình B1):
    $ T = 2 integral_(x_1)^(x_2) frac(d x, sqrt(frac(2, m) (E - U(x)))). $
    - *Định luật đồng dạng:* nếu $U = c |x|^n$ thì $T prop A^(1 - n \/ 2)$. Riêng $n = 2$ (lò xo): $T$ không phụ thuộc $A$.
    - *Con lắc đơn biên độ $theta_0$:* $T approx T_0 (1 + frac(theta_0^2, 16))$, với $T_0 = 2 pi sqrt(ell \/ g)$.
    - *Hệ "hai nửa":* nếu hai nửa dao động ứng với hai hệ điều hòa khác nhau (vướng đinh, lò xo chỉ ở một phía, va vào tường đàn hồi...) thì $T = (T_1 + T_2) \/ 2$.
  ],
)

#vp-callout(kind: "proof", title: [Công thức tích phân và định luật đồng dạng])[
  *Tích phân.* Từ bảo toàn năng lượng $frac(1, 2) m v^2 + U(x) = E$ suy ra $|v| = sqrt(frac(2, m) (E - U))$. Thời gian đi đoạn $d x$ là $d t = d x \/ |v|$. Đi từ $x_1$ đến $x_2$ rồi quay lại mất gấp đôi.

  *Đồng dạng.* Với $U = c |x|^n$, biên độ $A$ thì $E = c A^n$. Đổi biến $x = A u$:
  $ T = 2 integral_(-1)^1 frac(A d u, sqrt(frac(2 c, m) A^n (1 - |u|^n))) = A^(1 - n \/ 2) dot underbrace(2 sqrt(frac(m, 2 c)) integral_(-1)^1 frac(d u, sqrt(1 - |u|^n)), "không phụ thuộc" A). $
  Ví dụ: lực không đổi về hai phía ($n = 1$, máng chữ V, bóng nảy) cho $T prop sqrt(A)$; hạt chạy qua lại giữa hai tường ($n -> infinity$) cho $T prop A$. *Mẹo thứ nguyên:* cũng có thể suy ra $T prop A^(1 - n \/ 2)$ chỉ bằng phân tích thứ nguyên với các đại lượng $m$, $c$, $A$.
]

#vp-callout(kind: "proof", title: [Hiệu chỉnh chu kì con lắc đơn biên độ lớn $theta_0^2 \/ 16$])[
  Năng lượng: $frac(1, 2) m ell^2 dot(theta)^2 = m g ell (cos theta - cos theta_0)$. Dùng $1 - cos x = 2 sin^2 (x \/ 2)$ và đặt $k = sin(theta_0 \/ 2)$:
  $ dot(theta)^2 = frac(4 g, ell) (k^2 - sin^2 frac(theta, 2)). $
  Đổi biến $sin(theta \/ 2) = k sin psi$ (khi $theta$ đi từ $0$ đến $theta_0$ thì $psi$ đi từ $0$ đến $pi \/ 2$). Lấy vi phân: $frac(1, 2) cos frac(theta, 2) d theta = k cos psi d psi$, và $sqrt(k^2 - sin^2 (theta \/ 2)) = k cos psi$. Do đó
  $ d t = frac(d theta, dot(theta)) = sqrt(frac(ell, g)) frac(d psi, sqrt(1 - k^2 sin^2 psi)), quad T = 4 sqrt(frac(ell, g)) integral_0^(pi \/ 2) frac(d psi, sqrt(1 - k^2 sin^2 psi)). $
  Với $k$ nhỏ, $frac(1, sqrt(1 - k^2 sin^2 psi)) approx 1 + frac(1, 2) k^2 sin^2 psi$, và $integral_0^(pi \/ 2) sin^2 psi d psi = pi \/ 4$:
  $ T approx 4 sqrt(frac(ell, g)) (frac(pi, 2) + frac(k^2 pi, 8)) = T_0 (1 + frac(k^2, 4)) approx T_0 (1 + frac(theta_0^2, 16)). $
  Với $theta_0 = 10 degree$, chu kì dài hơn khoảng $"0,19" %$; với $theta_0 = 90 degree$, dài hơn khoảng $18 %$ (công thức gần đúng cho $15 %$).
]

#vp-callout(kind: "trap")[
  - Dùng $T = 2 pi sqrt(ell \/ g)$ cho con lắc thả từ góc $60 degree$ hay $90 degree$.
  - Gọi chuyển động trong máng chữ V là "dao động điều hòa": nó tuần hoàn nhưng gia tốc có độ lớn không đổi, không tỉ lệ với li độ.
  - Áp dụng định luật đồng dạng cho giếng thế không đối xứng mà không tách hai nửa.
]

== B8. Bất biến đoạn nhiệt và dao động tham số #vp-level(3)

#vp-knowledge-box(
  type: "theorem",
  title: "Bất biến đoạn nhiệt của dao động",
  color: vp-colors.primary,
  content: [
    Nếu một thông số của hệ dao động (chiều dài con lắc, độ cứng lò xo, khối lượng...) thay đổi *rất chậm* so với chu kì dao động, thì tỉ số
    $ frac(E, omega) = "const". $
    Hệ quả cho con lắc đơn có dây ngắn dần chậm: $E prop ell^(-1 \/ 2)$, biên độ góc $theta_0 prop ell^(-3 \/ 4)$, biên độ dài $ell theta_0 prop ell^(1 \/ 4)$. Cho con lắc lò xo có $k$ tăng dần chậm: $E prop k^(1 \/ 2)$, biên độ $A prop k^(-1 \/ 4)$.
  ],
)

#vp-callout(kind: "proof", title: [Chứng minh cho con lắc đơn bằng công của lực căng])[
  Kéo dây qua một lỗ nhỏ ở điểm treo để dây ngắn đi chậm một đoạn $-d ell > 0$. Lực kéo bằng lực căng $T = m g cos theta + m ell dot(theta)^2$. Vì $ell$ đổi rất chậm, ta lấy trung bình lực căng trên một chu kì, với $theta = theta_0 cos omega t$:
  $ chevron.l cos theta chevron.r approx 1 - frac(chevron.l theta^2 chevron.r, 2) = 1 - frac(theta_0^2, 4), quad chevron.l ell dot(theta)^2 chevron.r = ell omega^2 frac(theta_0^2, 2) = frac(g theta_0^2, 2), $
  nên $chevron.l T chevron.r = m g (1 + theta_0^2 \/ 4)$. Công của lực kéo bằng độ tăng năng lượng toàn phần (gốc thế năng tại điểm treo): $d E_"tp" = -chevron.l T chevron.r d ell$. Năng lượng toàn phần trung bình là $-m g ell + E$, trong đó $E = frac(1, 2) m g ell theta_0^2$ là năng lượng dao động:
  $ -m g d ell + d E = -m g d ell - frac(m g theta_0^2, 4) d ell quad arrow.r.double quad d E = -frac(E, 2 ell) d ell quad arrow.r.double quad E prop ell^(-1 \/ 2) prop omega. $
  Vậy $E \/ omega$ không đổi. Từ $E prop ell theta_0^2 prop ell^(-1 \/ 2)$ suy ra $theta_0 prop ell^(-3 \/ 4)$.

  *Cách nhìn tổng quát:* trên mặt phẳng pha $(x, p = m v)$, quỹ đạo dao động điều hòa là elip với các bán trục $A$ và $m omega A$, có diện tích $pi m omega A^2 = 2 pi E \/ omega$. Định lí cơ học tổng quát nói rằng diện tích này bất biến khi thông số đổi chậm.
]

#vp-knowledge-box(
  type: "theorem",
  title: "Dao động tham số (cộng hưởng tham số) — vì sao đánh đu được",
  color: vp-colors.primary,
  content: [
    Nếu thông số thay đổi *tuần hoàn* với tần số gấp đôi tần số dao động ($2 omega_0$) và đúng pha, năng lượng tăng theo hàm mũ. Người đánh đu đứng lên (nâng khối tâm một đoạn $delta$) khi qua điểm thấp nhất và ngồi xuống khi ở biên. Mỗi nửa chu kì năng lượng dao động tăng
    $ frac(Delta E, E) approx frac(3 delta, ell). $
    Dao động tham số chỉ khuếch đại một dao động *đã có sẵn*: nếu xích đu đang đứng yên thì đứng lên ngồi xuống không làm nó lắc được.
  ],
)

#vp-callout(kind: "proof", title: [Tính phần năng lượng bơm vào mỗi nửa chu kì])[
  *Ở điểm thấp nhất* (tốc độ $v$), người đứng lên thật nhanh, nâng khối tâm $delta$. Người phải thắng cả trọng lực lẫn "lực li tâm", nên tốn công $W_1 = (m g + m v^2 \/ ell) delta$. *Ở biên* (tốc độ $0$, góc $theta_0$), người ngồi xuống, hạ khối tâm $delta$ dọc theo dây; chỉ thành phần trọng lực $m g cos theta_0$ dọc dây sinh công, trả lại $W_2 = m g cos theta_0 delta$. Năng lượng thực nhận mỗi nửa chu kì:
  $ Delta E = m delta (g (1 - cos theta_0) + v^2 \/ ell) approx m delta (frac(g theta_0^2, 2) + g theta_0^2) = frac(3, 2) m g delta theta_0^2, $
  trong đó đã dùng $v^2 = g ell theta_0^2$ (góc nhỏ). Chia cho $E = frac(1, 2) m g ell theta_0^2$ được $Delta E \/ E = 3 delta \/ ell$. Mỗi nửa chu kì người lặp lại một lần, nên tần số "bơm" gấp đôi tần số dao động.
]

#vp-callout(kind: "tip", title: [Nhận ra dạng bài])[
  - "Thay đổi *chậm*", "kéo dây *từ từ*", "nhiệt độ tăng *dần*" → bất biến đoạn nhiệt $E \/ omega = "const"$.
  - "Thay đổi *đột ngột*" → quy trình B3: vị trí và vận tốc liên tục tại biến cố (hoặc bảo toàn mômen động lượng nếu kéo dây đột ngột qua tâm).
  - "Thay đổi *tuần hoàn*" với tần số gấp đôi → cộng hưởng tham số.
]

#pagebreak()

// ============================================================================
// PHẦN C: VÍ DỤ MINH HỌA NÂNG CAO (10 VÍ DỤ CHO TỪNG PHƯƠNG PHÁP)
// ============================================================================
= PHẦN C. VÍ DỤ MINH HỌA NÂNG CAO

#vp-show-sol.update(true)
#vp-set-question-style(prefix: "Ví dụ", lines: 0)
#vp-q-counter.update(0)

// Ví dụ 1: Thanh trên hai con lăn (B1 — phương pháp lực)
#vp-question(
  [*(Trụ cột B1)* Một thanh đồng chất khối lượng $m$ đặt nằm ngang trên hai con lăn giống nhau có trục nằm ngang, song song, cách nhau $2 d$. Hai con lăn quay rất nhanh, ngược chiều nhau, sao cho mặt trên của chúng chuyển động *hướng vào giữa*. Hệ số ma sát trượt giữa thanh và con lăn là $mu$. \
    a) Chứng minh rằng nếu đặt thanh lệch khỏi vị trí đối xứng một đoạn nhỏ thì thanh dao động điều hòa. Tìm chu kì. \
    b) Điều gì xảy ra nếu hai con lăn quay theo chiều ngược lại? \
    c) Áp dụng số: $d = 20 "cm"$, $mu = "0,2"$, $g = 10 thin "m/s"^2$.
    #align(center, hinh-vd-con-lan())
  ],
  type: "essay",
  sol: [
    a) Chọn gốc $O$ ở chính giữa hai con lăn, trục $O x$ hướng sang phải; khối tâm $G$ của thanh có tọa độ $x$. Gọi $N_1$, $N_2$ là phản lực của con lăn trái (tại $-d$) và con lăn phải (tại $+d$).

    *Theo phương thẳng đứng*, thanh không chuyển động: $N_1 + N_2 = m g$. *Thanh không quay*, nên tổng mômen đối với $G$ bằng $0$ (ma sát nằm trên đường thẳng qua mặt dưới thanh, đi qua cả hai điểm tiếp xúc; nếu bỏ qua bề dày thanh thì mômen của ma sát đối với $G$ bằng $0$): $N_1 (d + x) = N_2 (d - x)$. Giải ra:
    $ N_1 = frac(m g (d - x), 2 d), quad N_2 = frac(m g (d + x), 2 d). $
    Con lăn nào gần khối tâm hơn thì đỡ nhiều hơn.

    *Theo phương ngang:* mặt trên con lăn trượt về phía giữa so với thanh, nên ma sát trượt kéo thanh về phía giữa: con lăn trái kéo sang phải với lực $mu N_1$, con lăn phải kéo sang trái với lực $mu N_2$. Hợp lực:
    $ F = mu (N_1 - N_2) = -frac(mu m g, d) x. $
    Đây là lực kéo về tỉ lệ với li độ: thanh dao động điều hòa với
    $ omega = sqrt(frac(mu g, d)), quad T = 2 pi sqrt(frac(d, mu g)). $
    Chu kì không phụ thuộc khối lượng thanh. (Điều kiện: biên độ đủ nhỏ để thanh luôn tựa trên cả hai con lăn, và con lăn quay đủ nhanh để luôn có trượt.)

    b) Nếu mặt trên con lăn chuyển động ra phía ngoài, ma sát đổi chiều: $F = +frac(mu m g, d) x$. Lực cùng chiều với li độ nên vị trí giữa là *cân bằng không bền*: $x = x_0 cosh(sqrt(mu g \/ d) thin t)$ tăng theo hàm mũ, thanh trượt ra một bên rồi rơi khỏi con lăn.

    c) $T = 2 pi sqrt("0,2" \/ 2) = 2 pi sqrt("0,1") approx "1,99" "s"$. Thí nghiệm này là cách đo hệ số ma sát: $mu = frac(4 pi^2 d, g T^2)$.
  ],
)

// Ví dụ 2: Khối lượng hiệu dụng (B1 — phương pháp năng lượng)
#vp-question(
  [*(Trụ cột B1)* Một sợi dây nhẹ, không dãn vắt qua một ròng rọc là đĩa đặc đồng chất khối lượng $M$, bán kính $R$, quay không ma sát quanh trục nằm ngang cố định. Một đầu dây treo vật $m$; đầu kia buộc vào lò xo thẳng đứng độ cứng $k$, đầu dưới lò xo gắn chặt với sàn. Lò xo có khối lượng $m_s$. Dây không trượt trên ròng rọc. Tìm chu kì dao động nhỏ của vật.],
  type: "essay",
  sol: [
    Gọi $x$ là độ dời của vật (hướng xuống) tính từ vị trí cân bằng, $v = dot(x)$. Dây không dãn và không trượt, nên đầu trên lò xo cũng dời $x$ (hướng lên) và ròng rọc quay với tốc độ góc $v \/ R$.

    *Động năng của hệ* gồm ba phần:
    - vật: $frac(1, 2) m v^2$;
    - ròng rọc: $frac(1, 2) I (v \/ R)^2 = frac(1, 2) dot frac(M, 2) v^2$, vì $I = frac(1, 2) M R^2$;
    - lò xo (một đầu đứng yên, đầu kia có vận tốc $v$): $frac(1, 2) dot frac(m_s, 3) v^2$ (khung chứng minh ở B1).
    Vậy $W_đ = frac(1, 2) (m + frac(M, 2) + frac(m_s, 3)) v^2$.

    *Thế năng:* như con lắc lò xo treo đứng (mục A4), tổng thế năng đàn hồi và thế năng trọng trường tính từ vị trí cân bằng là $frac(1, 2) k x^2$ (cộng một hằng số).

    Áp dụng phương pháp năng lượng:
    $ m_"hd" = m + frac(M, 2) + frac(m_s, 3), quad k_"hd" = k quad arrow.r.double quad T = 2 pi sqrt(frac(m + M \/ 2 + m_s \/ 3, k)). $
    *Kiểm tra:* khi $M = m_s = 0$ ta trở về $T = 2 pi sqrt(m \/ k)$. Ròng rọc và lò xo nặng làm hệ "ì" hơn nên chu kì dài hơn, đúng như trực giác.
  ],
)

// Ví dụ 3: Con lắc vật lí — thanh treo tại điểm bất kì (B2)
#vp-question(
  [*(Trụ cột B2)* Một thanh mảnh đồng chất dài $L$, khối lượng $m$, dao động nhỏ trong mặt phẳng thẳng đứng quanh một trục nằm ngang đi qua điểm $O$ trên thanh, cách khối tâm $G$ một đoạn $d$. \
    a) Tìm chu kì $T(d)$. \
    b) Với giá trị nào của $d$ thì chu kì nhỏ nhất? Tính $T_min$ khi $L = 1 "m"$, $g = "9,8" thin "m/s"^2$. \
    c) Khi treo thanh ở một đầu, tìm chiều dài con lắc đơn có cùng chu kì, và tìm điểm treo thứ hai trên thanh cho cùng chu kì đó.],
  type: "essay",
  sol: [
    a) Mômen quán tính đối với trục qua $G$: $I_G = m L^2 \/ 12$, nên bán kính quán tính $rho = L \/ (2 sqrt(3))$. Theo định lí Steiner, $I_O = m (rho^2 + d^2)$. Phương trình quay với góc nhỏ: $I_O dot.double(theta) = -m g d theta$, do đó
    $ T(d) = 2 pi sqrt(frac(rho^2 + d^2, g d)) = 2 pi sqrt(frac(L^2 \/ 12 + d^2, g d)). $

    b) Theo B2, $T$ nhỏ nhất khi $d = rho = frac(L, 2 sqrt(3)) approx "0,289" L$, và $T_min = 2 pi sqrt(2 rho \/ g)$. Với $L = 1 "m"$: $rho approx "0,289" "m"$, $T_min = 2 pi sqrt("0,577" \/ "9,8") approx "1,52" "s"$.

    *Nhận xét:* khi $d -> 0$ chu kì tăng vô hạn (trục gần khối tâm, mômen trọng lực quá nhỏ); khi $d$ lớn thì $T approx 2 pi sqrt(d \/ g)$ như con lắc đơn.

    c) Treo ở một đầu: $d_1 = L \/ 2$. Chiều dài rút gọn:
    $ ell_"td" = frac(rho^2 + d_1^2, d_1) = frac(L^2 \/ 12 + L^2 \/ 4, L \/ 2) = frac(2 L, 3). $
    Điểm treo thứ hai cho cùng chu kì nằm ở phía bên kia $G$, cách $G$ đoạn $d_2 = rho^2 \/ d_1 = frac(L^2 \/ 12, L \/ 2) = L \/ 6$. Kiểm tra: $d_1 + d_2 = L \/ 2 + L \/ 6 = 2 L \/ 3 = ell_"td"$, đúng với tính chất thuận nghịch. Với $L = 1 "m"$: $T = 2 pi sqrt("0,667" \/ "9,8") approx "1,64" "s"$.
  ],
)

// Ví dụ 4: Trụ lăn trong máng (B2 — vật lăn)
#vp-question(
  [*(Trụ cột B2)* Một trụ đặc đồng chất bán kính $r$, khối lượng $m$, lăn không trượt ở đáy một máng hình trụ cố định bán kính $R > r$ (hai trục song song, nằm ngang). Gọi $theta$ là góc giữa đường nối hai tâm $C K$ và phương thẳng đứng. \
    a) Tìm chu kì dao động nhỏ của trụ. \
    b) So sánh với trường hợp máng nhẵn (trụ trượt không quay) và trường hợp vật là ống trụ rỗng thành mỏng.
    #align(center, hinh-vd-tru-trong-mang())
  ],
  type: "essay",
  sol: [
    a) Tâm $P$ của trụ chuyển động trên cung tròn tâm $C$ bán kính $R - r$, nên tốc độ của tâm trụ là $v = (R - r) dot(theta)$.

    *Liên kết lăn không trượt:* điểm tiếp xúc $K$ của trụ có vận tốc bằng $0$ (máng đứng yên). Vận tốc của tâm trụ bằng vận tốc góc của trụ nhân với $r$: $omega_"trụ" = v \/ r = frac((R - r) dot(theta), r)$.

    *Động năng* (tịnh tiến + quay quanh khối tâm), với $I = frac(1, 2) m r^2$:
    $ W_đ = frac(1, 2) m v^2 + frac(1, 2) I frac(v^2, r^2) = frac(1, 2) dot frac(3 m, 2) (R - r)^2 dot(theta)^2. $
    *Thế năng:* tâm trụ cao hơn vị trí thấp nhất $(R - r)(1 - cos theta) approx frac(1, 2) (R - r) theta^2$, nên $U approx frac(1, 2) m g (R - r) theta^2$.

    Áp dụng phương pháp năng lượng với tọa độ $theta$:
    $ omega^2 = frac(m g (R - r), frac(3, 2) m (R - r)^2) = frac(2 g, 3 (R - r)), quad T = 2 pi sqrt(frac(3 (R - r), 2 g)). $

    b) *Máng nhẵn*, trụ chỉ trượt không quay: bỏ động năng quay, $omega^2 = g \/ (R - r)$, giống con lắc đơn dài $R - r$. *Ống trụ rỗng* ($I = m r^2$): $m_"hd" = 2 m$, $omega^2 = frac(g, 2 (R - r))$. Vật có mômen quán tính càng lớn thì càng "ì", dao động càng chậm. Tổng quát: $omega^2 = frac(g, (R - r)(1 + I \/ (m r^2)))$.
  ],
)

// Ví dụ 5: Va chạm và vật rời đĩa (B3)
#vp-question(
  [*(Trụ cột B3)* Một lò xo nhẹ độ cứng $k = 100 "N/m"$ đặt thẳng đứng, đầu dưới gắn chặt với sàn, đầu trên gắn một đĩa nhỏ khối lượng $M = 300 "g"$ đang đứng yên. Thả một vật nhỏ $m = 100 "g"$ rơi tự do từ độ cao $h = 45 "cm"$ so với đĩa. Va chạm là va chạm mềm và sau va chạm vật nằm trên đĩa nhưng *không dính* vào đĩa. Lấy $g = 10 thin "m/s"^2$. \
    a) Tìm biên độ dao động của hệ ngay sau va chạm. \
    b) Vật có rời khỏi đĩa không? Nếu có, tìm vị trí và tốc độ của vật khi rời đĩa.],
  type: "essay",
  sol: [
    a) *Ngay trước va chạm:* vật có tốc độ $v_0 = sqrt(2 g h) = sqrt(9) = 3 "m/s"$, đĩa đứng yên ở vị trí cân bằng cũ $O$, lúc đó lò xo bị nén $M g \/ k = 3 "cm"$.

    *Tại va chạm (mềm):* bảo toàn động lượng $m v_0 = (M + m) V$, nên $V = frac("0,1" dot 3, "0,4") = "0,75" "m/s"$ (hướng xuống). Vị trí không đổi.

    *Sau va chạm:* hệ khối lượng $M + m = "0,4" "kg"$ có $omega' = sqrt(k \/ (M + m)) = sqrt(250) approx "15,8" "rad/s"$. Vị trí cân bằng mới $O'$ thấp hơn $O$ đoạn $m g \/ k = 1 "cm"$. Chọn trục hướng xuống, gốc $O'$: ngay sau va chạm $x = -1 "cm"$, $v = "0,75" "m/s"$. Biên độ mới:
    $ A'^2 = x^2 + frac(v^2, omega'^2) = 10^(-4) + frac("0,5625", 250) = "2,35" dot 10^(-3) thin "m"^2 quad arrow.r.double quad A' approx "4,85" "cm". $

    b) Theo B3, vật rời đĩa nếu đĩa đi lên tới vị trí lò xo không biến dạng (khi đó gia tốc hướng xuống của đĩa bằng $g$). Vị trí lò xo không biến dạng nằm trên $O'$ đoạn $(M + m) g \/ k = 4 "cm"$. Vì $A' = "4,85" "cm" > 4 "cm"$, hệ lên được tới đó: *vật rời đĩa*. Có thể kiểm tra bằng điều kiện $A' > g \/ omega'^2 = 10 \/ 250 = 4 "cm"$.

    Tốc độ lúc rời đĩa (tại $x = -4 "cm"$, khi hệ đang đi lên):
    $ v = omega' sqrt(A'^2 - x^2) = sqrt(250 ("2,35" dot 10^(-3) - "1,6" dot 10^(-3))) = sqrt("0,1875") approx "0,43" "m/s". $
    Sau đó vật chuyển động như vật ném thẳng đứng lên, còn đĩa dao động với chu kì và vị trí cân bằng của riêng nó.
  ],
)

// Ví dụ 6: Ma sát khô (B4)
#vp-question(
  [*(Trụ cột B4)* Một con lắc lò xo nằm ngang gồm vật $m = 200 "g"$ và lò xo $k = 20 "N/m"$. Hệ số ma sát (nghỉ và trượt) giữa vật và sàn là $mu = "0,1"$; lấy $g = 10 thin "m/s"^2$. Kéo vật ra khỏi vị trí lò xo không biến dạng $O$ một đoạn $"10,5" "cm"$ rồi thả nhẹ. \
    a) Tìm tốc độ lớn nhất của vật. \
    b) Vật dừng lại ở đâu, sau bao lâu? Trong thời gian đó vật đi qua $O$ bao nhiêu lần? \
    c) Tính tổng quãng đường vật đi được. Kiểm tra bằng định luật bảo toàn năng lượng.],
  type: "essay",
  sol: [
    Ta có $x_0 = mu m g \/ k = frac("0,1" dot "0,2" dot 10, 20) = "0,01" "m" = 1 "cm"$; $omega = sqrt(k \/ m) = 10 "rad/s"$; $T = "0,2" pi approx "0,628" "s"$.

    a) Trong nửa chu kì đầu (vật đi từ biên $+"10,5" "cm"$ sang trái), vật dao động điều hòa quanh tâm tạm $+x_0 = +1 "cm"$ với biên độ $"10,5" - 1 = "9,5" "cm"$. Tốc độ lớn nhất đạt tại tâm tạm đó:
    $ v_max = omega (A_0 - x_0) = 10 dot "0,095" = "0,95" "m/s". $

    b) Theo B4, các biên liên tiếp (tính từ $O$, xen kẽ hai bên):
    $ +"10,5" -> -"8,5" -> +"6,5" -> -"4,5" -> +"2,5" -> -"0,5" "(cm)". $
    Tại biên $-"0,5" "cm"$: lực lò xo $k dot "0,005" = "0,1" "N"$ nhỏ hơn ma sát nghỉ cực đại $mu m g = "0,2" "N"$, nên vật dừng hẳn ở *$"0,5" "cm"$ bên trái $O$*. Vật đã đi 5 nửa chu kì, mất $5 T \/ 2 = pi \/ 2 approx "1,57" "s"$. Trong mỗi nửa chu kì vật đều vượt qua $O$ (vì hai biên ở hai phía), nên vật qua $O$ *5 lần*.

    c) Quãng đường bằng tổng các đoạn giữa hai biên liên tiếp:
    $ s = 19 + 15 + 11 + 7 + 3 = 55 "cm". $
    *Kiểm tra bằng năng lượng:* thế năng giảm từ $frac(1, 2) k A_0^2$ xuống $frac(1, 2) k x_f^2$, toàn bộ phần mất đi do ma sát:
    $ mu m g s = frac(1, 2) k (A_0^2 - x_f^2) quad arrow.r.double quad s = frac(10 ("0,105"^2 - "0,005"^2), "0,2") = frac(10 dot "0,011", "0,2") = "0,55" "m". $
    Khớp. Chú ý công thức gần đúng $s approx k A_0^2 \/ (2 mu m g) approx "55,1" "cm"$ chỉ đúng tuyệt đối khi vật dừng tại $O$.
  ],
)

// Ví dụ 7: Hệ số phẩm chất (B4–B5)
#vp-question(
  [*(Trụ cột B4–B5)* Một con lắc đơn có chu kì $T approx 2 "s"$ dao động trong không khí. Sau 20 dao động, biên độ chỉ còn một nửa. Coi lực cản tỉ lệ với vận tốc; lấy $g = pi^2 thin "m/s"^2$. \
    a) Tìm hệ số tắt dần $beta$ và hệ số phẩm chất $Q$. \
    b) Mỗi chu kì con lắc mất bao nhiêu phần trăm năng lượng? \
    c) Vật nặng $m = 1 "kg"$. Để duy trì dao động với biên độ góc $"0,1" "rad"$, cần cung cấp công suất trung bình bao nhiêu? \
    d) Nếu cưỡng bức con lắc bằng ngoại lực tuần hoàn biên độ nhỏ, độ rộng của vùng cộng hưởng là bao nhiêu?],
  type: "essay",
  sol: [
    a) Biên độ giảm theo $e^(-beta t)$: $e^(-beta dot 20 T) = 1 \/ 2$, nên $beta = frac(ln 2, 40) approx "0,0173" thin "s"^(-1)$. Với $omega_0 = 2 pi \/ T = pi "rad/s"$:
    $ Q = frac(omega_0, 2 beta) = frac(pi, "0,0347") approx 91. $
    (Kiểm tra bằng mẹo B4: $Q approx "4,5" N = "4,5" dot 20 = 90$.)

    b) Năng lượng tỉ lệ $A^2 prop e^(-2 beta t)$. Sau một chu kì: $1 - e^(-2 beta T) = 1 - e^(-"0,0693") approx "6,7" %$. Công thức gần đúng $2 pi \/ Q approx "6,9" %$ cho kết quả gần như nhau.

    c) Chiều dài dây: $ell = g T^2 \/ (4 pi^2) = 1 "m"$. Năng lượng dao động $E = frac(1, 2) m g ell theta_0^2 = frac(1, 2) dot 1 dot "9,87" dot 1 dot "0,01" approx "0,049" "J"$. Tốc độ mất năng lượng $frac(d E, d t) = -2 beta E$, nên công suất cần bù:
    $ P = 2 beta E = "0,0347" dot "0,049" approx "1,7" dot 10^(-3) "W". $

    d) Độ rộng cộng hưởng $Delta Omega approx 2 beta approx "0,035" "rad/s"$, tức $Delta f approx "0,0055" "Hz"$, rất hẹp so với $f_0 = "0,5" "Hz"$. Tại cộng hưởng, biên độ lớn gấp $Q approx 91$ lần độ lệch tĩnh $F_0 \/ k$.
  ],
)

// Ví dụ 8: Cưỡng bức qua điểm treo (B5)
#vp-question(
  [*(Trụ cột B5)* Một vật $m$ treo vào lò xo độ cứng $k$ ($omega_0 = sqrt(k \/ m)$). Điểm treo của lò xo được cho dao động theo phương thẳng đứng $y_s = a cos Omega t$. Bỏ qua lực cản (trừ câu c). \
    a) Tìm biên độ dao động cưỡng bức của vật và độ lệch pha so với điểm treo. \
    b) Với tần số nào thì vật dao động với biên độ *nhỏ hơn* biên độ của điểm treo? Giải thích nguyên lí chống rung. \
    c) Nếu có lực cản nhớt nhỏ (hệ số tắt dần $beta$), tìm biên độ của vật khi $Omega = omega_0$.],
  type: "essay",
  sol: [
    a) Gọi $y$ là li độ của vật tính từ vị trí cân bằng (khi điểm treo đứng yên ở $y_s = 0$), trục hướng xuống. Độ giãn thêm của lò xo là $y - y_s$, nên
    $ m dot.double(y) = -k (y - y_s) quad arrow.l.r.double quad dot.double(y) + omega_0^2 y = omega_0^2 a cos Omega t. $
    Đây là cưỡng bức với "ngoại lực" $F_0 = k a$. Thử nghiệm $y = Y cos Omega t$: $(omega_0^2 - Omega^2) Y = omega_0^2 a$, nên
    $ Y = frac(omega_0^2 a, omega_0^2 - Omega^2). $
    - $Omega < omega_0$: $Y > 0$, vật dao động *cùng pha* với điểm treo, biên độ $frac(omega_0^2 a, omega_0^2 - Omega^2) > a$.
    - $Omega > omega_0$: $Y < 0$, vật dao động *ngược pha*, biên độ $frac(omega_0^2 a, Omega^2 - omega_0^2)$.

    b) $|Y| < a$ khi $omega_0^2 < |omega_0^2 - Omega^2|$. Với $Omega < omega_0$ không thể xảy ra; với $Omega > omega_0$ cần $Omega^2 - omega_0^2 > omega_0^2$, tức
    $ Omega > sqrt(2) thin omega_0. $
    *Nguyên lí chống rung:* muốn cách li một thiết bị khỏi rung động tần số $Omega$ của nền, phải đặt nó trên giá đàn hồi *mềm* (tần số riêng $omega_0 < Omega \/ sqrt(2)$). Khi $Omega >> omega_0$, biên độ của thiết bị chỉ còn $a (omega_0 \/ Omega)^2$.

    c) Với lực cản, phương trình là $dot.double(y) + 2 beta dot(y) + omega_0^2 y = omega_0^2 a cos Omega t$, tức $F_0 \/ m = omega_0^2 a$. Tại $Omega = omega_0$, theo B5:
    $ A = frac(omega_0^2 a, 2 beta omega_0) = frac(omega_0, 2 beta) a = Q a. $
    Vật dao động với biên độ gấp $Q$ lần biên độ của điểm treo và trễ pha $pi \/ 2$.
  ],
)

// Ví dụ 9: Hai con lắc liên kết — phách (B6)
#vp-question(
  [*(Trụ cột B6)* Hai con lắc đơn giống nhau, mỗi con lắc dài $ell = 1 "m"$, vật nặng $m = 200 "g"$, treo cạnh nhau. Hai vật được nối với nhau bằng một lò xo nhẹ độ cứng $k = "0,05" "N/m"$, lò xo không biến dạng khi hai con lắc ở vị trí cân bằng. Lúc $t = 0$, kéo vật 1 lệch một đoạn nhỏ $a$ (trong mặt phẳng chứa hai dây treo) rồi thả nhẹ; vật 2 đứng yên ở vị trí cân bằng. Lấy $g = "9,8" thin "m/s"^2$. \
    a) Tìm tần số các mode chuẩn. \
    b) Viết phương trình dao động của hai vật. \
    c) Sau bao lâu thì vật 1 đứng yên và toàn bộ năng lượng chuyển sang vật 2?],
  type: "essay",
  sol: [
    a) Gọi $x_1$, $x_2$ là li độ (nhỏ) của hai vật theo phương ngang. Lực kéo về của dây treo lên mỗi vật là $-m g x_i \/ ell$; lò xo bị giãn $x_2 - x_1$:
    $ m dot.double(x)_1 = -frac(m g, ell) x_1 + k (x_2 - x_1), quad m dot.double(x)_2 = -frac(m g, ell) x_2 - k (x_2 - x_1). $
    Cộng và trừ (B6): với $q_1 = x_1 + x_2$, $q_2 = x_1 - x_2$:
    $ omega_1 = sqrt(frac(g, ell)) = sqrt("9,8") approx "3,1305" "rad/s", quad omega_2 = sqrt(frac(g, ell) + frac(2 k, m)) = sqrt("10,3") approx "3,2094" "rad/s". $
    Mode 1: hai con lắc lắc cùng pha, lò xo không biến dạng. Mode 2: lắc ngược pha, lò xo tham gia.

    b) Điều kiện đầu: $q_1(0) = q_2(0) = a$, vận tốc bằng $0$. Nên $q_1 = a cos omega_1 t$ và $q_2 = a cos omega_2 t$. Suy ra
    $ x_1 = frac(q_1 + q_2, 2) = a cos(frac(omega_2 - omega_1, 2) t) cos(frac(omega_1 + omega_2, 2) t), $
    $ x_2 = frac(q_1 - q_2, 2) = a sin(frac(omega_2 - omega_1, 2) t) sin(frac(omega_1 + omega_2, 2) t). $
    Mỗi vật dao động nhanh với tần số trung bình $approx "3,17" "rad/s"$, còn biên độ của nó biến đổi chậm: đó là *hiện tượng phách*.

    c) Vật 1 đứng yên khi biên độ $a cos(frac(omega_2 - omega_1, 2) t) = 0$ lần đầu, tức
    $ tau = frac(pi, omega_2 - omega_1) = frac(pi, "0,0789") approx 40 "s". $
    Kiểm tra bằng công thức liên kết yếu: $omega_2 - omega_1 approx frac(k, m omega_1) = frac("0,05", "0,2" dot "3,13") approx "0,080" "rad/s"$, cho $tau approx 39 "s"$. Sau đó năng lượng lại chuyển ngược về vật 1, cứ thế lặp lại.
  ],
)

// Ví dụ 10: Bất biến đoạn nhiệt (B8)
#vp-question(
  [*(Trụ cột B8)* Một con lắc đơn dài $L$ đang dao động nhỏ với biên độ góc $theta_0$. Dây treo được luồn qua một lỗ nhỏ ở điểm treo. Người ta kéo dây để chiều dài con lắc giảm còn $L \/ 2$ theo ba cách: \
    a) kéo *rất chậm* (trong thời gian rất dài so với chu kì); \
    b) kéo *rất nhanh* đúng lúc vật qua vị trí thấp nhất; \
    c) kéo *rất nhanh* đúng lúc vật ở biên.
    Trong mỗi trường hợp, tìm biên độ góc mới và tỉ số năng lượng dao động mới với năng lượng ban đầu.],
  type: "essay",
  sol: [
    Năng lượng dao động (góc nhỏ) $E = frac(1, 2) m g ell theta_0^2$ và $omega = sqrt(g \/ ell)$.

    a) *Kéo chậm:* bất biến đoạn nhiệt $E \/ omega = "const"$. Vì $omega prop ell^(-1 \/ 2)$, khi $ell$ giảm một nửa thì $omega$ tăng $sqrt(2)$ lần, nên
    $ E_a = sqrt(2) E approx "1,41" E, quad theta_a = theta_0 (frac(L, L \/ 2))^(3 \/ 4) = 2^(3 \/ 4) theta_0 approx "1,68" theta_0. $

    b) *Kéo nhanh ở vị trí thấp nhất:* lực kéo dây hướng vào điểm treo nên *mômen động lượng* đối với điểm treo được bảo toàn: $m v L = m v' (L \/ 2)$, suy ra $v' = 2 v$. Năng lượng dao động lúc đó toàn là động năng:
    $ E_b = frac(1, 2) m (2 v)^2 = 4 E, quad theta_b^2 = frac(2 E_b, m g (L \/ 2)) = 8 theta_0^2 quad arrow.r.double quad theta_b = 2 sqrt(2) theta_0 approx "2,83" theta_0. $
    (Công sinh ra để thắng cả trọng lực lẫn "lực li tâm" chuyển thành năng lượng dao động.)

    c) *Kéo nhanh ở biên:* lúc đó vận tốc bằng $0$; rút ngắn dây không làm đổi góc lệch. Vật lại được thả từ góc $theta_0$:
    $ theta_c = theta_0, quad E_c = frac(1, 2) m g frac(L, 2) theta_0^2 = frac(E, 2). $

    *Nhận xét:* trường hợp chậm nằm giữa hai trường hợp nhanh ($E \/ 2 < sqrt(2) E < 4 E$), vì kéo chậm tương đương với kéo "trung bình" đều trên mọi vị trí. Nếu lặp lại chu trình "kéo nhanh ở đáy, thả nhanh ở biên" thì năng lượng tăng dần: đó chính là cơ chế *dao động tham số* của người đánh đu.
  ],
)

#pagebreak()

// ============================================================================
// PHẦN D: BÀI TẬP VẬN DỤNG (15 BÀI TẬP CHỌN LỌC TỪ CƠ BẢN ĐẾN NÂNG CAO)
// ============================================================================
= PHẦN D. BÀI TẬP VẬN DỤNG

#vp-show-sol.update(false)
#vp-show-ans.update(false)
#vp-set-question-style(prefix: "Bài", lines: 0)
#vp-instructions(reset: true)[Vận dụng Phần A và các phương pháp ở Phần B để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển HSG quốc gia). Luôn kiểm tra thứ nguyên và các trường hợp giới hạn cho mọi kết quả.]

// Bài 1
#vp-question(
  [Một con lắc lò xo treo thẳng đứng, lò xo có chiều dài tự nhiên $30 "cm"$. Khi vật dao động điều hòa, chiều dài lò xo biến thiên từ $32 "cm"$ đến $40 "cm"$. Lấy $g = pi^2 = 10 thin "m/s"^2$. \
    a) Tìm biên độ, độ giãn của lò xo ở vị trí cân bằng và chu kì dao động. \
    b) Tìm tỉ số giữa độ lớn lực đàn hồi cực đại và cực tiểu. \
    c) Trong một chu kì, lực đàn hồi và lực kéo về ngược chiều nhau trong bao lâu? \
    d) Trong một chu kì, khoảng thời gian lực đàn hồi có độ lớn không nhỏ hơn $"1,5"$ lần trọng lượng vật là bao nhiêu?],
  type: "essay",
  sol: [
    a) $A = (40 - 32) \/ 2 = 4 "cm"$. Chiều dài ở vị trí cân bằng $(40 + 32) \/ 2 = 36 "cm"$, nên $Delta l_0 = 36 - 30 = 6 "cm"$. Chu kì $T = 2 pi sqrt(Delta l_0 \/ g) = 2 pi sqrt("0,006") approx "0,487" "s"$; $omega = sqrt(g \/ Delta l_0) approx "12,9" "rad/s"$.

    b) Vì $A < Delta l_0$, lò xo luôn giãn: $F_max \/ F_min = frac(Delta l_0 + A, Delta l_0 - A) = 10 \/ 2 = 5$.

    c) Lò xo luôn giãn nên lực đàn hồi tác dụng lên vật *luôn hướng lên*. Lực kéo về luôn hướng về vị trí cân bằng; nó hướng *xuống* khi vật ở phía trên vị trí cân bằng. Vậy hai lực ngược chiều nhau khi vật ở nửa trên quỹ đạo: đúng *nửa chu kì*, $T \/ 2 approx "0,243" "s"$.

    d) $F_"đh" = k (Delta l_0 + x) >= "1,5" m g = "1,5" k Delta l_0$ (trục hướng xuống) khi $x >= "0,5" Delta l_0 = 3 "cm" = "0,75" A$. Trên vectơ quay, đó là cung quanh biên dưới với góc $2 arccos("0,75") approx "1,445" "rad"$. Thời gian $t = "1,445" \/ omega approx "0,112" "s"$ (khoảng $"0,23" T$).
  ],
)

// Bài 2
#vp-question(
  [Một con lắc lò xo nằm ngang dao động điều hòa với biên độ $A$, chu kì $T$. Đúng lúc vật cách vị trí cân bằng $A \/ 2$ và đang chuyển động ra xa vị trí cân bằng, người ta giữ chặt điểm chính giữa của lò xo. Tìm biên độ và chu kì dao động mới. Nếu thay vào đó giữ chặt điểm chính giữa khi vật đang ở vị trí cân bằng thì biên độ mới bằng bao nhiêu?],
  type: "essay",
  sol: [
    Áp dụng công thức B3 với $f = 1 \/ 2$ (phần lò xo còn gắn với vật dài bằng một nửa), $x = A \/ 2$:
    $ A'^2 = f^2 x^2 + f (A^2 - x^2) = frac(1, 4) dot frac(A^2, 4) + frac(1, 2) dot frac(3 A^2, 4) = frac(7 A^2, 16) quad arrow.r.double quad A' = frac(sqrt(7), 4) A approx "0,66" A. $
    Độ cứng mới $k' = 2 k$, nên $T' = T \/ sqrt(2)$.

    Nếu giữ khi vật ở vị trí cân bằng ($x = 0$): $A' = A sqrt(f) = A \/ sqrt(2)$. *Kiểm tra năng lượng:* lúc đó lò xo không biến dạng, không có năng lượng bị "nhốt", nên $frac(1, 2) k' A'^2 = frac(1, 2) k A^2$; với $k' = 2 k$ đúng là $A' = A \/ sqrt(2)$. Chiều chuyển động của vật lúc giữ không ảnh hưởng tới kết quả.
  ],
)

// Bài 3
#vp-question(
  [Vật $m_2 = 800 "g"$ gắn với lò xo nằm ngang độ cứng $k = 50 "N/m"$, trượt không ma sát trên sàn. Đặt lên trên $m_2$ một vật nhỏ $m_1 = 200 "g"$; hệ số ma sát nghỉ giữa hai vật là $mu = "0,4"$. Lấy $g = 10 thin "m/s"^2$. Tìm biên độ lớn nhất để hai vật dao động như một vật. Nếu biên độ lớn hơn giá trị đó, vật $m_1$ bắt đầu trượt ở vị trí nào?],
  type: "essay",
  sol: [
    Khi hai vật chưa trượt, hệ dao động với $omega^2 = frac(k, m_1 + m_2) = 50 thin "rad"^2 \/ "s"^2$. Vật $m_1$ chỉ chịu lực ma sát nghỉ $f$ theo phương ngang, nên $f = m_1 a$. Độ lớn $|a|$ lớn nhất ở biên: $omega^2 A$. Điều kiện không trượt:
    $ m_1 omega^2 A <= mu m_1 g quad arrow.r.double quad A <= frac(mu g, omega^2) = frac(mu g (m_1 + m_2), k) = frac("0,4" dot 10 dot 1, 50) = "0,08" "m" = 8 "cm". $
    Nếu $A > 8 "cm"$, ma sát nghỉ cần thiết tăng theo $|x|$; vật bắt đầu trượt khi $omega^2 |x| = mu g$, tức tại *$|x| = 8 "cm"$*, lần đầu tiên hệ đi ra xa quá vị trí đó. Kết quả không phụ thuộc $m_1$: mọi vật đặt lên đều trượt ở cùng li độ.
  ],
)

// Bài 4
#vp-question(
  [Một con lắc đơn dài $ell = 1 "m"$, vật nặng $m = 100 "g"$ mang điện tích $q > 0$, đang đứng yên ở vị trí cân bằng. Đột ngột bật một điện trường đều nằm ngang, có độ lớn sao cho $q E = m g \/ sqrt(3)$. Lấy $g = 10 thin "m/s"^2$. \
    a) Mô tả chuyển động của con lắc sau đó và tìm biên độ góc. \
    b) Tìm tốc độ lớn nhất của vật và lực căng dây lớn nhất.],
  type: "essay",
  sol: [
    a) Trọng lực hiệu dụng $m bold(g)_"hd" = m bold(g) + q bold(E)$ có độ lớn $m g sqrt(1 + 1 \/ 3) = frac(2 m g, sqrt(3))$, hợp với phương thẳng đứng góc $beta$ với $tan beta = frac(q E, m g) = frac(1, sqrt(3))$, tức $beta = 30 degree$. Vị trí cân bằng mới là dây lệch $30 degree$. Lúc bật điện trường, vật đứng yên ở phương thẳng đứng, tức đang ở *biên* của dao động quanh vị trí cân bằng mới. Vậy con lắc dao động quanh phương lệch $30 degree$ với biên độ góc $alpha_0 = 30 degree$ (dây quét từ phương thẳng đứng đến góc $60 degree$). Góc này không nhỏ, nên dùng các công thức đúng cho mọi biên độ (A5) với $g_"hd" = 2 g \/ sqrt(3)$.

    b) Tốc độ lớn nhất ở vị trí cân bằng mới:
    $ v_max = sqrt(2 g_"hd" ell (1 - cos 30 degree)) = sqrt(2 dot frac(20, sqrt(3)) dot 1 dot (1 - frac(sqrt(3), 2))) = sqrt(frac(40, sqrt(3)) - 20) approx "1,76" "m/s". $
    Lực căng lớn nhất cũng ở đó:
    $ T_max = m g_"hd" (3 - 2 cos alpha_0) = "0,1" dot frac(20, sqrt(3)) (3 - sqrt(3)) approx "1,46" "N". $
  ],
)

// Bài 5
#vp-question(
  [Một con lắc đơn dài $ell$ treo trên trần một chiếc xe. Xe chuyển động trên mặt phẳng nghiêng góc $alpha$ so với phương ngang. \
    a) Xe trượt xuống không ma sát. Tìm vị trí cân bằng của dây treo và chu kì dao động nhỏ. \
    b) Xe trượt xuống với hệ số ma sát $mu < tan alpha$. Làm lại câu a.],
  type: "essay",
  sol: [
    Trong hệ quy chiếu gắn với xe (gia tốc $bold(a)$), con lắc chịu trọng lực hiệu dụng $m (bold(g) - bold(a))$. Chọn trục $O x$ dọc mặt nghiêng hướng xuống, $O y$ vuông góc mặt nghiêng hướng ra ngoài. Khi đó $bold(g) = (g sin alpha, -g cos alpha)$.

    a) Không ma sát: $bold(a) = (g sin alpha, 0)$, nên $bold(g)_"hd" = (0, -g cos alpha)$. Ở vị trí cân bằng dây treo *vuông góc với mặt nghiêng*, và
    $ T = 2 pi sqrt(frac(ell, g cos alpha)). $

    b) Có ma sát: $bold(a) = (g (sin alpha - mu cos alpha), 0)$, nên $bold(g)_"hd" = (mu g cos alpha, -g cos alpha)$. Độ lớn $g_"hd" = g cos alpha sqrt(1 + mu^2)$. Ở vị trí cân bằng, dây lệch khỏi pháp tuyến của mặt nghiêng về phía chân dốc một góc $gamma$ với $tan gamma = mu$. Chu kì
    $ T = 2 pi sqrt(frac(ell, g cos alpha sqrt(1 + mu^2))). $
    *Kiểm tra:* $mu = 0$ trở về câu a; $mu = tan alpha$ (xe trượt đều) thì $g_"hd" = g cos alpha sqrt(1 + tan^2 alpha) = g$ và dây thẳng đứng, đúng vì khi đó xe là hệ quy chiếu quán tính.
  ],
)

// Bài 6
#vp-question(
  [a) Một ống chữ U tiết diện đều chứa cột chất lỏng có tổng chiều dài $L = 40 "cm"$ (tính dọc theo ống). Làm mặt chất lỏng lệch khỏi vị trí cân bằng rồi thả. Bỏ qua ma sát. Tìm chu kì dao động. \
    b) Một khối gỗ hình hộp cao $H = 20 "cm"$, khối lượng riêng $600 thin "kg/m"^3$, nổi thẳng đứng trên mặt nước ($1000 thin "kg/m"^3$). Ấn khối gỗ xuống một chút rồi thả. Bỏ qua lực cản và khối lượng nước chuyển động kèm. Tìm chu kì dao động. Lấy $g = 10 thin "m/s"^2$.],
  type: "essay",
  sol: [
    a) Theo khung chứng minh ở B1: $omega^2 = 2 g \/ L$, nên $T = 2 pi sqrt(frac(L, 2 g)) = 2 pi sqrt("0,02") approx "0,89" "s"$. Chu kì không phụ thuộc loại chất lỏng.

    b) Khi cân bằng, phần chìm $h$ thỏa mãn $rho_n S h g = rho_g S H g$, nên $h = "0,6" H = 12 "cm"$. Ấn thêm $y$ (hướng xuống) thì lực đẩy Ác-si-mét tăng $rho_n S g y$, hợp lực là $-rho_n S g y$: dao động điều hòa với $k = rho_n S g$, $m = rho_g S H = rho_n S h$:
    $ omega^2 = frac(rho_n S g, rho_n S h) = frac(g, h), quad T = 2 pi sqrt(frac(h, g)) = 2 pi sqrt("0,012") approx "0,69" "s". $
    Chu kì bằng chu kì con lắc đơn có chiều dài bằng phần chìm.
  ],
)

// Bài 7
#vp-question(
  [Giả sử khoan một đường hầm thẳng $A B$ xuyên qua Trái Đất (coi là quả cầu đồng chất bán kính $R = 6400 "km"$, $g = "9,8" thin "m/s"^2$ ở mặt đất), không đi qua tâm. Một vật được thả nhẹ ở miệng hầm $A$ và trượt không ma sát trong hầm. \
    a) Chứng minh vật dao động điều hòa. Tìm thời gian vật đi tới miệng hầm bên kia. \
    b) Tìm tốc độ lớn nhất của vật nếu hầm đi qua tâm Trái Đất.],
  image: hinh-bt-duong-ham(),
  image-ratio: 0.42,
  image-valign: horizon,
  type: "essay",
  sol: [
    a) Bên trong quả cầu đồng chất, ở khoảng cách $r$ đến tâm, chỉ phần khối cầu bán kính $r$ hút vật (phần vỏ bên ngoài có hợp lực bằng $0$). Khối lượng phần đó tỉ lệ $r^3$, nên lực hấp dẫn
    $ F = frac(G M (r \/ R)^3 m, r^2) = frac(m g, R) r, $
    hướng về tâm $O$. Gọi $H$ là chân đường vuông góc từ $O$ xuống hầm, $x = H M$. Thành phần lực dọc hầm là $F_x = -F frac(x, r) = -frac(m g, R) x$; thành phần vuông góc với hầm bị phản lực thành hầm cân bằng. Vậy vật dao động điều hòa quanh $H$ với
    $ omega = sqrt(frac(g, R)), quad T = 2 pi sqrt(frac(R, g)) approx 2 pi sqrt(frac("6,4" dot 10^6, "9,8")) approx 5080 "s" approx "84,6" "phút". $
    Thời gian đi tới miệng hầm bên kia là $T \/ 2 approx "42,3" "phút"$, *như nhau với mọi đường hầm thẳng*, đúng bằng nửa chu kì của vệ tinh bay sát mặt đất.

    b) Hầm qua tâm: biên độ $R$, $v_max = omega R = sqrt(g R) approx "7,9" "km/s"$, đúng bằng tốc độ vũ trụ cấp I.
  ],
)

// Bài 8
#vp-question(
  [a) Một vành tròn mỏng bán kính $R$ treo trên một chiếc đinh nằm ngang (đinh tì vào mặt trong vành) và dao động nhỏ trong mặt phẳng của vành. Tìm chu kì. \
    b) Một đĩa tròn đặc bán kính $R$ dao động nhỏ quanh trục nằm ngang vuông góc với mặt đĩa, đi qua một điểm trên mép đĩa. Tìm chu kì. \
    c) Với đĩa ở câu b, phải đặt trục ở cách tâm bao xa để chu kì nhỏ nhất?],
  type: "essay",
  sol: [
    a) $I_O = I_G + m R^2 = 2 m R^2$, $d = R$: $T = 2 pi sqrt(frac(2 m R^2, m g R)) = 2 pi sqrt(frac(2 R, g))$. Vành dao động như con lắc đơn dài bằng *đường kính* của nó.

    b) $I_O = frac(1, 2) m R^2 + m R^2 = frac(3, 2) m R^2$, $d = R$: $T = 2 pi sqrt(frac(3 R, 2 g))$.

    c) Bán kính quán tính của đĩa $rho = R \/ sqrt(2)$. Theo B2, chu kì nhỏ nhất khi $d = rho = R \/ sqrt(2) approx "0,71" R$, và $T_min = 2 pi sqrt(frac(sqrt(2) R, g))$.
  ],
)

// Bài 9
#vp-question(
  [Một vòng xuyến mảnh bán kính $R$ quay đều với tốc độ góc $omega$ quanh đường kính thẳng đứng của nó. Một hạt cườm nhỏ khối lượng $m$ xâu vào vòng, trượt không ma sát. Vị trí hạt được xác định bởi góc $theta$ giữa bán kính tới hạt và phương thẳng đứng hướng xuống. \
    a) Tìm các vị trí cân bằng của hạt (đối với vòng) và xét tính bền của chúng. \
    b) Tìm tần số góc dao động nhỏ quanh vị trí cân bằng bền.],
  image: hinh-bt-vong-quay(),
  image-ratio: 0.42,
  image-valign: horizon,
  type: "essay",
  sol: [
    Làm việc trong hệ quy chiếu quay cùng vòng. Hạt chịu trọng lực và lực quán tính li tâm $m omega^2 R sin theta$ (hướng ra xa trục). Thế năng hiệu dụng (gốc tại tâm $O$):
    $ U(theta) = -m g R cos theta - frac(1, 2) m omega^2 R^2 sin^2 theta. $
    Động năng trong hệ quay $frac(1, 2) m R^2 dot(theta)^2$, nên $M = m R^2$ trong phương pháp B1.

    a) $U'(theta) = m R sin theta (g - omega^2 R cos theta) = 0$ cho:
    - $theta = 0$ (đáy) và $theta = pi$ (đỉnh);
    - $cos theta_0 = frac(g, omega^2 R)$, chỉ tồn tại khi $omega^2 > g \/ R$.
    Đạo hàm cấp hai: $U''(theta) = m R (g cos theta - omega^2 R cos 2 theta)$.
    - Tại $theta = 0$: $U'' = m R (g - omega^2 R)$. Bền khi $omega^2 < g \/ R$, không bền khi $omega^2 > g \/ R$.
    - Tại $theta = pi$: $U'' = -m R (g + omega^2 R) < 0$, luôn không bền.
    - Tại $theta_0$: thay $g = omega^2 R cos theta_0$ được $U'' = m R^2 omega^2 (cos^2 theta_0 - cos 2 theta_0) = m R^2 omega^2 sin^2 theta_0 > 0$: bền.

    b) $Omega^2 = U'' \/ (m R^2)$:
    - Nếu $omega^2 < g \/ R$: hạt dao động quanh đáy với $Omega = sqrt(g \/ R - omega^2)$.
    - Nếu $omega^2 > g \/ R$: hạt dao động quanh $theta_0$ với $Omega = omega sin theta_0 = sqrt(omega^2 - frac(g^2, omega^2 R^2))$.
    Tại tốc độ tới hạn $omega_c = sqrt(g \/ R)$, tần số dao động nhỏ bằng $0$: đây là một *phân nhánh* (vị trí cân bằng ở đáy tách thành hai vị trí đối xứng), hiện tượng thường gặp trong các đề thi chọn đội tuyển.
  ],
)

// Bài 10
#vp-question(
  [Hai vật $m_1 = 1 "kg"$ và $m_2 = 3 "kg"$ nối với nhau bằng lò xo nhẹ $k = 300 "N/m"$, đặt trên sàn ngang nhẵn; lò xo đang có chiều dài tự nhiên, hai vật đứng yên. Truyền cho $m_1$ vận tốc $v_0 = 2 "m/s"$ hướng dọc theo lò xo về phía $m_2$. \
    a) Tìm chu kì dao động của hệ và độ nén lớn nhất của lò xo. \
    b) Tìm khoảng giá trị vận tốc của mỗi vật trong quá trình chuyển động. Vật $m_1$ có lúc nào chuyển động ngược lại không?],
  type: "essay",
  sol: [
    a) Khối tâm chuyển động thẳng đều với $V = frac(m_1 v_0, m_1 + m_2) = "0,5" "m/s"$. Chuyển động tương đối $x = x_2 - x_1 - ell_0$ tuân theo $mu dot.double(x) = -k x$ với khối lượng rút gọn $mu = frac(m_1 m_2, m_1 + m_2) = "0,75" "kg"$ (B6):
    $ omega = sqrt(k \/ mu) = 20 "rad/s", quad T = pi \/ 10 approx "0,314" "s". $
    Vận tốc tương đối ban đầu bằng $v_0$, lò xo chưa biến dạng, nên biên độ của chuyển động tương đối (cũng là độ nén lớn nhất) là $A = v_0 \/ omega = "0,1" "m" = 10 "cm"$.

    *Kiểm tra năng lượng:* $frac(1, 2) m_1 v_0^2 = 2 "J"$; khi nén cực đại hai vật cùng vận tốc $V$, động năng $frac(1, 2) (m_1 + m_2) V^2 = "0,5" "J"$, thế năng $frac(1, 2) k A^2 = "1,5" "J"$. Tổng $2 "J"$. Khớp.

    b) Vận tốc tương đối $v_1 - v_2 = v_0 cos omega t$. Kết hợp với $m_1 v_1 + m_2 v_2 = (m_1 + m_2) V$:
    $ v_1 = V + frac(m_2, m_1 + m_2) v_0 cos omega t = "0,5" + "1,5" cos omega t, quad v_2 = V - frac(m_1, m_1 + m_2) v_0 cos omega t = "0,5" - "0,5" cos omega t. $
    Vậy $v_1$ biến thiên từ $-1 "m/s"$ đến $2 "m/s"$: vật $m_1$ *có lúc chạy ngược lại*. Còn $v_2$ biến thiên từ $0$ đến $1 "m/s"$, vật $m_2$ luôn tiến về phía trước (dừng tức thời mỗi chu kì một lần).
  ],
)

// Bài 11
#vp-question(
  [Một chiếc xe (coi như một khối $m = 1000 "kg"$ đặt trên hệ giảm xóc có độ cứng tổng cộng $k = 4 dot 10^4 "N/m"$, bỏ qua lực cản) chạy với tốc độ không đổi $v$ trên con đường có mặt đường lượn sóng hình sin, bước sóng $lambda = 10 "m"$, biên độ $h = 5 "cm"$. Coi bánh xe luôn bám mặt đường. \
    a) Xe chạy với tốc độ nào thì thân xe rung mạnh nhất? \
    b) Tìm biên độ dao động của thân xe khi xe chạy với tốc độ $72 "km/h"$. Thân xe dao động cùng pha hay ngược pha với chỗ bánh xe đang đi qua?],
  type: "essay",
  sol: [
    Bánh xe đi theo mặt đường, nên điểm tựa dưới của lò xo dao động theo $y_s = h cos Omega t$ với $Omega = 2 pi v \/ lambda$. Đây đúng là bài toán cưỡng bức qua điểm treo (Ví dụ 8), với $omega_0 = sqrt(k \/ m) = sqrt(40) approx "6,32" "rad/s"$.

    a) Cộng hưởng khi $Omega = omega_0$: $v = frac(lambda omega_0, 2 pi) = frac(10 dot "6,32", 2 pi) approx "10,1" "m/s" approx 36 "km/h"$.

    b) $v = 20 "m/s"$: $Omega = 2 pi dot 20 \/ 10 approx "12,57" "rad/s" > omega_0$. Biên độ
    $ Y = frac(omega_0^2 h, |omega_0^2 - Omega^2|) = frac(40 dot 5, |40 - "157,9"|) approx "1,7" "cm", $
    và vì $Omega > omega_0$ nên thân xe dao động *ngược pha*: khi bánh xe lên đỉnh gờ thì thân xe ở vị trí thấp nhất. Vì $Omega > sqrt(2) omega_0$ nên thân xe rung ít hơn mặt đường; chạy nhanh qua đường gồ ghề đôi khi lại êm hơn chạy ở tốc độ cộng hưởng.
  ],
)

// Bài 12
#vp-question(
  [Mô hình phân tử thẳng ba nguyên tử $O - C - O$ (như $"CO"_2$): hai nguyên tử biên khối lượng $m$, nguyên tử giữa khối lượng $M$, liên kết như hai lò xo giống nhau độ cứng $k$. Chỉ xét dao động dọc theo trục phân tử. \
    a) Tìm các mode chuẩn và tần số của chúng. \
    b) Tính tỉ số hai tần số khác không khi $m = 16$, $M = 12$ (đơn vị khối lượng nguyên tử).],
  type: "essay",
  sol: [
    a) Gọi $x_1, x_2, x_3$ là li độ của ba nguyên tử:
    $ m dot.double(x)_1 = k (x_2 - x_1), quad M dot.double(x)_2 = k (x_1 - x_2) + k (x_3 - x_2), quad m dot.double(x)_3 = k (x_2 - x_3). $
    Hệ có 3 bậc tự do nên có 3 mode chuẩn (B6):
    - *Tịnh tiến:* $x_1 = x_2 = x_3$, $omega = 0$ (hệ tự do).
    - *Mode đối xứng:* nguyên tử giữa đứng yên, hai nguyên tử biên dao động ngược chiều ($x_2 = 0$, $x_3 = -x_1$). Phương trình thứ nhất thành $m dot.double(x)_1 = -k x_1$, nên $omega_s = sqrt(k \/ m)$.
    - *Mode phản đối xứng:* $x_1 = x_3$, và vì khối tâm đứng yên, $2 m x_1 + M x_2 = 0$, tức $x_2 = -2 m x_1 \/ M$. Thay vào phương trình thứ nhất:
      $ m dot.double(x)_1 = k (-frac(2 m, M) - 1) x_1 quad arrow.r.double quad omega_a = sqrt(frac(k, m) (1 + frac(2 m, M))). $

    b) $frac(omega_a, omega_s) = sqrt(1 + frac(2 dot 16, 12)) = sqrt(frac(11, 3)) approx "1,91"$.
  ],
)

// Bài 13
#vp-question(
  [a) Một vật nhỏ trượt không ma sát qua lại trong một máng hình chữ V đối xứng, hai mặt máng nghiêng góc $alpha$ so với phương ngang; vật được thả từ độ cao $h$ so với đáy máng. Bỏ qua mất mát năng lượng ở đáy. Tìm chu kì dao động. Dao động này có điều hòa không? \
    b) Một quả bóng nảy đàn hồi trên sàn, độ cao cực đại $h$. Tìm chu kì chuyển động. \
    c) Chứng minh bằng phân tích thứ nguyên rằng nếu thế năng có dạng $U = c |x|^n$ thì chu kì tỉ lệ $A^(1 - n \/ 2)$. Kiểm tra lại hai câu trên.],
  type: "essay",
  sol: [
    a) Trên mỗi mặt máng, vật chuyển động thẳng biến đổi đều với gia tốc $g sin alpha$ dọc mặt, quãng đường $L = h \/ sin alpha$. Thời gian trượt từ đỉnh xuống đáy:
    $ t_1 = sqrt(frac(2 L, g sin alpha)) = frac(1, sin alpha) sqrt(frac(2 h, g)). $
    Một chu kì gồm 4 đoạn như vậy: $T = frac(4, sin alpha) sqrt(frac(2 h, g))$. Dao động *không điều hòa*: gia tốc có độ lớn không đổi, không tỉ lệ với li độ; chu kì phụ thuộc biên độ.

    b) Bóng rơi từ $h$ mất $sqrt(2 h \/ g)$, nảy lên lại mất bằng chừng ấy: $T = 2 sqrt(2 h \/ g)$.

    c) Các đại lượng có thể tham gia: $m$ (kg), $A$ (m), $c$ (J/m#super[$n$] $= "kg" dot thin "m"^(2 - n) dot thin "s"^(-2)$). Tìm $T = m^a c^b A^d$: theo kg: $a + b = 0$; theo s: $-2 b = 1$; theo m: $(2 - n) b + d = 0$. Suy ra $b = -1 \/ 2$, $a = 1 \/ 2$, $d = 1 - n \/ 2$. Vậy $T prop sqrt(m \/ c) dot A^(1 - n \/ 2)$.

    Kiểm tra: máng chữ V có $U = m g |s| sin alpha$ theo quãng đường $s$ dọc mặt máng, tức $n = 1$, nên $T prop sqrt(A) prop sqrt(h)$, khớp câu a. Bóng nảy cũng ứng với $n = 1$ ($U = m g y$ một phía, sàn là "tường" phía kia): $T prop sqrt(h)$. Với $n = 2$ ta được lại tính đẳng thời của lò xo.
  ],
)

// Bài 14
#vp-question(
  [Một đồng hồ quả lắc được chỉnh chạy đúng khi quả lắc dao động với biên độ góc rất nhỏ. \
    a) Nếu biên độ góc là $10 degree$ thì mỗi ngày đêm đồng hồ chạy nhanh hay chậm bao nhiêu giây? \
    b) Đồng hồ được chỉnh đúng ở biên độ $5 degree$, sau đó biên độ tăng lên $10 degree$ (do dây cót mới lên). Mỗi ngày đêm đồng hồ sai bao nhiêu? \
    c) Vì sao Huygens đề xuất cho quả lắc chuyển động trên cung cycloid thay vì cung tròn?],
  type: "essay",
  sol: [
    a) Theo B7, $frac(Delta T, T_0) approx frac(theta_0^2, 16)$. Với $theta_0 = 10 degree = "0,1745" "rad"$: $frac(Delta T, T_0) approx frac("0,0305", 16) approx "1,9" dot 10^(-3)$. Chu kì dài hơn nên đồng hồ chạy *chậm*, mỗi ngày đêm chậm $86400 dot "1,9" dot 10^(-3) approx 165 "s"$ (gần 3 phút).

    b) $frac(Delta T, T) approx frac(theta_2^2 - theta_1^2, 16) = frac("0,0305" - "0,0076", 16) approx "1,43" dot 10^(-3)$, nên mỗi ngày đêm chậm khoảng $123 "s"$. Bài học: muốn đồng hồ chính xác, biên độ phải được giữ thật ổn định.

    c) Trên cung cycloid, chu kì *không phụ thuộc biên độ* (đường cong đẳng thời): lực kéo về tỉ lệ chính xác với độ dài cung tính từ điểm thấp nhất, nên dao động là điều hòa với mọi biên độ. Huygens thực hiện điều này bằng hai "má" cycloid hai bên dây treo.
  ],
)

// Bài 15
#vp-question(
  [a) Một con lắc lò xo dao động với biên độ $A$. Độ cứng lò xo được tăng *rất chậm* (ví dụ do làm lạnh dần) đến giá trị gấp 4 lần ban đầu. Tìm biên độ và năng lượng dao động mới. \
    b) Một người đánh đu trên xích đu dài $ell = "2,5" "m"$. Mỗi khi qua điểm thấp nhất người đó đứng thẳng lên, nâng khối tâm lên $delta = 5 "cm"$; mỗi khi tới biên lại ngồi xuống. Ước lượng số chu kì cần thiết để biên độ góc tăng từ $5 degree$ lên $30 degree$ (bỏ qua ma sát, coi công thức góc nhỏ còn dùng được).],
  type: "essay",
  sol: [
    a) Theo B8, $E \/ omega = "const"$. Độ cứng tăng 4 lần thì $omega$ tăng 2 lần, nên năng lượng tăng 2 lần: $E' = 2 E$. Biên độ: $A'^2 = frac(2 E', k') = frac(2 dot 2 E, 4 k) = frac(A^2, 2)$, tức $A' = A \/ sqrt(2)$. (Tổng quát $A prop k^(-1 \/ 4)$.) Phần năng lượng tăng thêm do tác nhân làm thay đổi $k$ cung cấp.

    b) Theo B8, mỗi nửa chu kì năng lượng tăng $Delta E \/ E approx 3 delta \/ ell = 3 dot "0,05" \/ "2,5" = "0,06"$. Mỗi chu kì có hai lần bơm, nên $E$ nhân với $"1,06"^2$; vì $E prop theta_0^2$, biên độ góc nhân với $"1,06"$ sau mỗi chu kì. Số chu kì cần thiết:
    $ "1,06"^n = frac(30 degree, 5 degree) = 6 quad arrow.r.double quad n = frac(ln 6, ln "1,06") approx 31 "chu kì". $
    Với $T approx 2 pi sqrt("2,5" \/ "9,8") approx "3,2" "s"$, mất khoảng $100 "s"$. Biên độ tăng theo hàm mũ (cấp số nhân), đặc trưng của cộng hưởng tham số.
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
