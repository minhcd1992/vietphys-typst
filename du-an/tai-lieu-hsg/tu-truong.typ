#import "../../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . du-an/tai-lieu-hsg/tu-truong.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/tu-truong.typ (bản đề bài cho học sinh)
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
  center-text: "CHUYÊN ĐỀ: TỪ TRƯỜNG & CẢM ỨNG ĐIỆN TỪ",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Chuyên đề Bồi dưỡng Học sinh giỏi Vật lý — Từ trường",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Từ trường — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Từ trường — Bồi dưỡng Học sinh giỏi Vật lý",
  author: "Vietphys",
)
#set par(justify: true, spacing: 0.95em)
#set list(spacing: 0.75em)
#set enum(spacing: 0.75em)
#show figure: set block(breakable: false)

// Hiển thị tích phân và phân thức trong dòng ở dạng đầy đủ chiều cao (display style)
#show math.equation.where(block: false): math.display

// Ký hiệu suất điện động
#let emf = $cal(E)$

// ============================================================================
// BỘ HÌNH VẼ CETZ MINH HỌA CHO LÝ THUYẾT, VÍ DỤ VÀ BÀI TẬP VẬN DỤNG
// Lưu ý: Không đặt tên biến code trùng ký hiệu toán học (alpha, beta, theta, r, R, L...)
// Quy ước chiều: hệ trục x sang phải, y lên trên, z hướng ra khỏi trang giấy.
// ============================================================================

// Hình 1: (a) Quỹ đạo tròn của điện tích dương trong từ trường hướng vào trang (ngược chiều kim đồng hồ);
//         (b) Điện tích thả từ nghỉ trong trường chéo E (lên) ⊥ B (ra): quỹ đạo cycloid, trôi theo E × B (sang phải).
#let hinh-lorentz() = vp-canvas(length: 0.82cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) ----
  let C = (2.1, 1.75)
  let rad = 1.15
  let P1 = (C.at(0), C.at(1) - rad)
  let P2 = (C.at(0) + rad, C.at(1))
  // vùng cấm đặt ký hiệu B (quanh nhãn và mũi tên)
  let tranh = (add(P1, (0.95, 0)), add(P1, (1.15, -0.2)), add(P2, (0, 1.05)), add(P2, (0.25, 0.95)), (4.3, 3.2))
  for i in range(7) {
    for j in range(5) {
      let p = (0.3 + i * 0.6, 0.35 + j * 0.7)
      if dist(p, C) > rad + 0.3 and tranh.all(k => dist(p, k) > 0.4) { b-in(p, radius: 0.085) }
    }
  }
  draw.circle(C, radius: rad, stroke: (paint: colors.blue, thickness: 0.9pt, dash: "dashed"))
  draw.arc(C, start: 62deg, stop: 118deg, radius: rad, anchor: "origin", stroke: 1pt + colors.blue, mark: head(colors.blue, size: 0.8))
  draw.line(C, polar(rad, 150deg, origin: C), stroke: 0.6pt + luma(40%))
  tag-segment(C, polar(rad, 150deg, origin: C), $r$, offset: 0.2)
  dot(C, label: $O$, pos: "south")
  velocity(P1, add(P1, (0.95, 0)), label: $bold(v)$, pos: "east")
  force(P1, add(P1, (0, 0.62)), label: $bold(F)$, at: 0.62, side: 1)
  velocity(P2, add(P2, (0, 0.95)), label: $bold(v)$, pos: "east")
  force(P2, add(P2, (-0.62, 0)), label: $bold(F)$, at: 0.55, side: -1)
  charge(P1, sign: "+", radius: 0.12)
  charge(P2, sign: "+", radius: 0.12)
  draw.content((4.3, 3.2), text(fill: pal.bfield)[$bold(B)$])
  draw.content((2.15, -0.5), text(size: 8.5pt)[(a) $bold(v) perp bold(B)$: quỹ đạo tròn])

  // ---- (b) ----
  let x0 = 5.4
  let x1 = 11.0
  uniform-field((x0, 0.1), (x1, 2.55), angle: 90deg, n: 5, label: none)
  for xx in (6.52, 7.64, 8.76, 9.88) {
    for yy in (1.7, 2.25) { b-out((xx, yy), radius: 0.085) }
  }
  let S = (5.65, 0.35)
  let rc = 0.42
  parametric(
    t => S.at(0) + rc * (t - calc.sin(t)),
    t => S.at(1) + rc * (1 - calc.cos(t)),
    domain: (0, 4 * calc.pi),
    samples: 120,
    stroke: 1.3pt + colors.red,
  )
  charge(S, sign: "+", radius: 0.12)
  draw.content((x0 + 0.05, 2.78), text(fill: pal.efield)[$bold(E)$])
  draw.content((x1 + 0.2, 1.98), text(fill: pal.bfield)[$bold(B)$])
  velocity((7.4, 2.95), (8.9, 2.95), label: $bold(v)_d = frac(bold(E) times bold(B), B^2)$, pos: "east")
  draw.content((8.2, -0.5), text(size: 8.5pt)[(b) Trường chéo $bold(E) perp bold(B)$: quỹ đạo cycloid])
})

// Hình 2: (a) Dây cong ab trong từ trường đều tương đương đoạn thẳng ab; (b) Khung dây (nhìn nghiêng) và mômen lực.
#let hinh-luc-ampere() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) ----
  let A = (0.4, 0.45)
  let Bp = (3.8, 1.35)
  // mũi tên dòng điện trên dây cong (tại t ≈ 0.85)
  let bz(t) = {
    let c1 = (1.2, 2.35)
    let c2 = (2.6, -0.45)
    let s = 1 - t
    (
      s * s * s * A.at(0) + 3 * s * s * t * c1.at(0) + 3 * s * t * t * c2.at(0) + t * t * t * Bp.at(0),
      s * s * s * A.at(1) + 3 * s * s * t * c1.at(1) + 3 * s * t * t * c2.at(1) + t * t * t * Bp.at(1),
    )
  }
  let M = mid(A, Bp)
  let Fend = add(M, normal(A, Bp), s: 1.0)
  // ký hiệu B (vào trang), tránh dây cong, đoạn ab, mũi tên lực và nhãn
  let mau = range(41).map(k => bz(k / 40)) + range(11).map(k => lerp(A, Bp, k / 10)) + range(6).map(k => lerp(M, Fend, k / 5))
  let nhan = ((0.3, 2.4), (1.0, 2.45), (1.7, 2.45), (1.35, 0.98), (3.95, 1.0))
  for i in range(7) {
    for j in range(4) {
      let p = (0.25 + i * 0.65, 0.05 + j * 0.75)
      if mau.all(k => dist(p, k) > 0.27) and nhan.all(k => dist(p, k) > 0.35) { b-in(p, radius: 0.075) }
    }
  }
  draw.bezier(A, Bp, (1.2, 2.35), (2.6, -0.45), stroke: 1.6pt + pal.current)
  draw.line(bz(0.80), bz(0.86), stroke: 1pt + pal.current, mark: head(pal.current, size: 1.0))
  tag(bz(0.86), text(fill: pal.current)[$I$], pos: "south-east", gap: 0.12)
  draw.line(A, Bp, stroke: (paint: colors.slate, thickness: 0.9pt, dash: "dashed"), mark: head(colors.slate, size: 0.8))
  draw.content((1.35, 0.98), $bold(ell)$)
  force(M, Fend, label: $bold(F) = I bold(ell) times bold(B)$, pos: "north")
  dot(A, label: $a$, pos: "west")
  dot(Bp, label: $b$, pos: "east")
  draw.content((4.55, 2.55), text(fill: pal.bfield)[$bold(B)$])
  draw.content((2.1, -0.8), text(size: 8.5pt)[(a) Dây cong $a b$ $equiv$ đoạn thẳng $a b$])

  // ---- (b) Khung dây nhìn nghiêng ----
  let O = (7.6, 1.25)
  let tt = 35deg
  let hb = 1.05
  let P2 = add(O, (-calc.sin(tt), calc.cos(tt)), s: hb)
  let P4 = add(O, (calc.sin(tt), -calc.cos(tt)), s: hb)
  marked-line((5.6, 0.1), (9.9, 0.1), color: pal.bfield, width: 0.8pt, marks: (0.85,))
  marked-line((5.6, 2.55), (9.9, 2.55), color: pal.bfield, width: 0.8pt, marks: (0.85,))
  draw.content((10.15, 2.55), text(fill: pal.bfield)[$bold(B)$])
  draw.line(O, (9.2, 1.25), stroke: (paint: pal.bfield, thickness: 0.6pt, dash: "dashed"))
  draw.line(P2, P4, stroke: 2.2pt + colors.slate)
  vector(O, polar(1.35, tt, origin: O), label: $bold(mu)$, color: colors.red, width: 1.3pt, pos: "north-east")
  arc-mark(O, 0.6, 0deg, tt, label: $theta$, label-gap: 0.2)
  force(P2, add(P2, (0, 0.62)), label: $bold(F)_2$, pos: "east")
  force(P4, add(P4, (0, -0.62)), label: $bold(F)_4$, pos: "west")
  wire-section(P2, dir: "out", radius: 0.15)
  wire-section(P4, dir: "in", radius: 0.15)
  angle-arrow(O, 0.45, 115deg, 60deg, label: $tau$, label-gap: 0.18)
  dot(O, label: $O$, pos: "south-west")
  draw.content((7.75, -0.8), text(size: 8.5pt)[(b) $bold(tau) = bold(mu) times bold(B)$ quay $bold(mu)$ về phía $bold(B)$])
})

// Hình 3: (a) Đoạn dây thẳng hữu hạn; (b) Vòng dây tròn, điểm P trên trục.
#let hinh-biot-savart() = vp-canvas(length: 1.0cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) ----
  let A = (0, 0)
  let Bw = (4.4, 0)
  let P = (1.6, 2.0)
  let H = (1.6, 0)
  current-wire(A, Bw, label: none)
  draw.line((0.5, -0.32), (1.2, -0.32), stroke: 1pt + pal.current, mark: head(pal.current, size: 0.7))
  draw.content((0.85, -0.6), text(fill: pal.current)[$I$])
  draw.line(A, P, stroke: dashed)
  draw.line(Bw, P, stroke: dashed)
  draw.line(H, P, stroke: dashed)
  right-angle(H, P, Bw, size: 0.16)
  tag-segment(H, P, $a$, offset: 0.18)
  let E = (3.0, 0)
  draw.line((2.85, 0), (3.15, 0), stroke: 3pt + colors.red)
  draw.content((3.0, -0.38), text(fill: colors.red)[$I d bold(s)$])
  draw.line(E, P, stroke: 0.8pt + colors.slate)
  tag-segment(E, P, $r$, offset: -0.2)
  let ang1 = calc.atan2(P.at(0) - A.at(0), P.at(1) - A.at(1))
  let ang2 = calc.atan2(P.at(0) - Bw.at(0), P.at(1) - Bw.at(1))
  arc-mark(A, 0.55, 0deg, ang1, label: $theta_1$, label-gap: 0.24)
  arc-mark(Bw, 0.55, ang2, 180deg, label: $theta_2$, label-gap: 0.26)
  b-out(P, radius: 0.12)
  tag(P, text(fill: pal.bfield)[$d bold(B)$ (ra)], pos: "north", gap: 0.16)
  dot(A, label: $A$, pos: "south-west")
  dot(Bw, label: $B$, pos: "south-east")
  draw.content((2.2, -1.15), text(size: 8.5pt)[(a) $B = frac(mu_0 I, 4 pi a) (cos theta_1 + cos theta_2)$])

  // ---- (b) ----
  let Oc = (7.6, 0.3)
  let rx = 1.5
  let Pz = (7.6, 2.3)
  draw.line((7.6, -0.7), (7.6, 3.2), stroke: dashed)
  draw.circle(Oc, radius: (rx, 0.42), stroke: 1.3pt + pal.current)
  draw.arc(Oc, start: 255deg, stop: 290deg, radius: (rx, 0.42), anchor: "origin", stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.9))
  draw.content((7.9, -0.38), text(fill: pal.current)[$I$])
  let E2 = (Oc.at(0) + rx, Oc.at(1))
  let E3 = (Oc.at(0) - rx, Oc.at(1))
  draw.line(Oc, E2, stroke: 0.6pt + luma(40%))
  tag-segment(Oc, E2, $R$, offset: -0.18)
  draw.line(E2, Pz, stroke: 0.8pt + colors.slate)
  tag-segment(E2, Pz, $r$, offset: 0.2)
  draw.line(E3, Pz, stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dotted"))
  let ub = (0.8, 0.6)
  vector(Pz, add(Pz, ub, s: 1.05), label: $d bold(B)$, kind: "bfield", width: 1.2pt, pos: "east")
  vector(Pz, add(Pz, (-0.8, 0.6), s: 1.05), label: $d bold(B)'$, kind: "bfield", width: 0.9pt, faded: true, pos: "west")
  right-angle(Pz, add(Pz, ub), add(Pz, (0.6, -0.8)), size: 0.15)
  dot(Pz, label: $P$, pos: "west")
  dot(Oc, label: $O$, pos: "south-west")
  tag((7.6, 3.2), $z$, pos: "north", gap: 0.05)
  draw.content((7.6, -1.15), text(size: 8.5pt)[(b) Thành phần ngang triệt tiêu, chỉ còn $B_z$])
})

// Hình 4: (a) Tấm dòng điện dày b (dòng hướng ra trang) và đường cong Ampère; (b) Ống dây dài lí tưởng.
#let hinh-ampere() = vp-canvas(length: 0.98cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) ----
  draw.rect((0, 0.9), (4.4, 1.5), fill: fills.orange, stroke: 0.6pt + colors.orange)
  for i in range(8) { b-out((0.27 + i * 0.55, 1.2), radius: 0.09, color: pal.current) }
  marked-line((1.3, 0.25), (2.5, 0.25), (2.5, 2.15), (1.3, 2.15), (1.3, 0.25), color: colors.blue, width: 0.8pt, marks: (0.12, 0.37, 0.62, 0.87))
  draw.content((1.05, 2.25), text(fill: colors.blue)[$C$])
  tag-segment((1.3, 2.15), (2.5, 2.15), $ell$, offset: 0.18)
  vector((3.7, 2.4), (2.95, 2.4), label: $bold(B)$, kind: "bfield", width: 1.2pt, pos: "west")
  vector((3.0, 0.0), (3.75, 0.0), label: $bold(B)$, kind: "bfield", width: 1.2pt, pos: "east")
  dimension((4.4, 0.9), (4.4, 1.5), $b$, offset: -0.3)
  draw.content((0.45, 1.75), text(fill: pal.current, size: 8pt)[$bold(J)$ (ra)])
  draw.content((2.2, -0.65), text(size: 8.5pt)[(a) Ngoài tấm: $B = mu_0 J b slash 2 = mu_0 K slash 2$])

  // ---- (b) Ống dây ----
  let xs = range(11).map(i => 5.7 + i * 0.42)
  for xx in xs {
    b-out((xx, 2.3), radius: 0.11, color: pal.current)
    b-in((xx, 0.2), radius: 0.11, color: pal.current)
  }
  for yy in (0.7, 1.25, 1.8) { marked-line((5.5, yy), (10.2, yy), color: pal.bfield, width: 0.8pt, marks: (0.85,)) }
  marked-line((6.75, 1.52), (8.5, 1.52), (8.5, 2.95), (6.75, 2.95), (6.75, 1.52), color: colors.blue, width: 0.9pt, marks: (0.15, 0.4, 0.65, 0.9))
  draw.content((7.62, 3.18), text(fill: colors.blue)[$ell$])
  draw.content((10.45, 1.25), text(fill: pal.bfield)[$bold(B)$])
  draw.content((7.85, -0.65), text(size: 8.5pt)[(b) Ống dây dài: $B = mu_0 n I$ bên trong])
})

// Hình 5: Khoang trụ lệch tâm trong dây dẫn trụ (dòng hướng ra trang); từ trường trong khoang đều.
#let hinh-khoang-tru() = vp-canvas(length: 1.15cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let rad-big = 1.9
  let O2 = (0.8, 0)
  let rad-cav = 0.85
  draw.circle(O, radius: rad-big, fill: fills.orange, stroke: 1pt + colors.orange)
  draw.circle(O2, radius: rad-cav, fill: white, stroke: 0.8pt + colors.orange)
  for i in range(-4, 5) {
    for j in range(-4, 5) {
      let p = (i * 0.42, j * 0.42)
      // tránh nhãn O, nhãn R và bán kính R (vẽ theo hướng 215°)
      let (ux, uy) = (calc.cos(215deg), calc.sin(215deg))
      let gan-R = (p.at(0) * ux + p.at(1) * uy) > 0 and calc.abs(p.at(0) * uy - p.at(1) * ux) < 0.22
      let ok = dist(p, O2) > rad-cav + 0.18 and dist(p, (-0.3, 0)) > 0.3 and not gan-R
      if dist(p, O) < rad-big - 0.2 and ok { b-out(p, radius: 0.075, color: pal.current) }
    }
  }
  for xx in (1.1, 1.38) { vector((xx, -0.4), (xx, 0.55), kind: "bfield", width: 1.0pt) }
  let P = (0.55, -0.55)
  draw.line(O, P, stroke: 0.8pt + colors.slate, mark: head(colors.slate, size: 0.7))
  draw.line(O2, P, stroke: 0.8pt + colors.green, mark: head(colors.green, size: 0.7))
  draw.line(O, O2, stroke: 1pt + colors.red, mark: head(colors.red, size: 0.7))
  tag-segment(O, P, $bold(r)_1$, offset: -0.2)
  tag-segment(O2, P, text(fill: colors.green)[$bold(r)_2$], offset: 0.22)
  draw.content((0.4, 0.2), text(fill: colors.red)[$bold(d)$])
  dot(O, label: $O$, pos: "west")
  dot(O2, label: $O'$, pos: "north")
  dot(P, label: $P$, pos: "north-east")
  draw.line((1.42, 0.62), (2.05, 1.25), stroke: 0.5pt + pal.bfield)
  draw.content((2.1, 1.3), text(fill: pal.bfield)[$bold(B)$ đều trong khoang], anchor: "south-west")
  draw.content((-1.75, 1.75), text(fill: pal.current)[$bold(J)$ (ra)])
  draw.line(O, polar(rad-big, 215deg), stroke: 0.6pt + luma(40%))
  tag-segment(O, polar(rad-big, 215deg), $R$, offset: 0.2)
})

// Hình 6: Định luật Lenz — (a) nam châm (N quay xuống) lại gần vòng dây: dòng ngược chiều kim đồng hồ nhìn từ trên, đẩy nhau;
//         (b) nam châm ra xa: dòng cùng chiều kim đồng hồ, hút nhau.
#let hinh-lenz() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let panel(cx, lai-gan) = {
    let top = 3.1
    let midy = 2.35
    let bot = 1.6
    draw.rect((cx - 0.3, midy), (cx + 0.3, top), fill: luma(96%), stroke: 0.7pt + luma(30%))
    draw.rect((cx - 0.3, bot), (cx + 0.3, midy), fill: rgb("#ef4444"), stroke: 0.7pt + luma(30%))
    draw.content((cx, 2.72), text(size: 8pt)[S])
    draw.content((cx, 1.97), text(size: 8pt, fill: white)[N])
    // đường sức đi ra từ cực N, xuống qua vòng dây
    for (dx, ex) in ((0.1, 0.35), (0.22, 1.05)) {
      for sg in (-1, 1) {
        let p0 = (cx + sg * dx, bot)
        let p1 = (cx + sg * ex, -0.55)
        draw.bezier(p0, p1, (cx + sg * dx, 0.9), (cx + sg * ex, 0.2), stroke: 0.6pt + pal.bfield)
      }
    }
    draw.line((cx + 0.35, 0.95), (cx + 0.355, 0.85), stroke: 0.6pt + pal.bfield, mark: head(pal.bfield, size: 0.7))
    draw.line((cx - 0.35, 0.95), (cx - 0.355, 0.85), stroke: 0.6pt + pal.bfield, mark: head(pal.bfield, size: 0.7))
    let Oc = (cx, 0.3)
    draw.circle(Oc, radius: (1.35, 0.38), stroke: 2pt + rgb("#d4a017"))
    if lai-gan {
      draw.arc(Oc, start: 250deg, stop: 290deg, radius: (1.65, 0.62), anchor: "origin", stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.9))
      velocity((cx - 0.75, 3.0), (cx - 0.75, 2.0), label: $bold(v)$, pos: "west")
      force((cx + 0.55, 2.0), (cx + 0.55, 2.85), label: $bold(F)$, pos: "east")
    } else {
      draw.arc(Oc, start: 290deg, stop: 250deg, radius: (1.65, 0.62), anchor: "origin", stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.9))
      velocity((cx - 0.75, 2.0), (cx - 0.75, 3.0), label: $bold(v)$, pos: "west")
      force((cx + 0.55, 2.85), (cx + 0.55, 2.0), label: $bold(F)$, pos: "east")
    }
    draw.content((cx, -0.75), text(fill: pal.current)[$I_c$])
  }
  panel(1.8, true)
  panel(7.6, false)
  draw.content((1.8, -1.1), text(size: 8.5pt)[(a) Nam châm lại gần: bị đẩy])
  draw.content((7.6, -1.1), text(size: 8.5pt)[(b) Nam châm ra xa: bị hút])
})

// Hình 7: Thanh dẫn trượt trên hai ray nối điện trở R, từ trường hướng vào trang.
#let hinh-thanh-ray() = vp-canvas(length: 1.0cm, text-size: 8.8pt, {
  import vp-draw: *
  for xx in (0.75, 1.35, 1.95, 2.55, 3.85, 4.45, 5.05) {
    for yy in (0.5, 1.5) { b-in((xx, yy), radius: 0.08) }
  }
  draw.line((0, 0), (5.3, 0), stroke: 2.4pt + colors.amber)
  draw.line((0, 2), (5.3, 2), stroke: 2.4pt + colors.amber)
  element((0, 0), (0, 2), kind: "resistor", label: $R$, side: 1)
  draw.rect((3.11, -0.3), (3.29, 2.3), fill: materials.rod, stroke: 0.7pt + colors.slate)
  draw.line((3.2, 0.12), (3.2, 0.6), stroke: 1.1pt + pal.current, mark: head(pal.current, size: 0.8))
  draw.content((2.95, 0.36), text(fill: pal.current)[$I$])
  draw.line((0.32, 1.5), (0.32, 0.7), stroke: 1.1pt + pal.current, mark: head(pal.current, size: 0.8))
  draw.content((0.55, 1.1), text(fill: pal.current)[$I$])
  velocity((3.3, 2.5), (4.4, 2.5), label: $bold(v)$, pos: "east")
  force((3.3, 1.0), (4.3, 1.0), label: $bold(F)_("ng")$, pos: "east")
  force((3.1, 1.0), (2.1, 1.0), label: $bold(F)_t$, pos: "west")
  dimension((0, 0), (3.2, 0), $x$, offset: -0.55)
  dimension((5.3, 0), (5.3, 2), $ell$, offset: -0.35)
  draw.content((5.6, 2.45), text(fill: pal.bfield)[$bold(B)$])
})

// Hình 8: (a) Điện trường xoáy quanh vùng từ trường hình tròn tăng dần; (b) Đồ thị E(r).
#let hinh-dien-truong-xoay() = vp-canvas(length: 1.0cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (1.7, 1.6)
  let rad-in = 1.0
  let rad-out = 1.5
  draw.circle(C, radius: rad-in, fill: fills.blue, stroke: 0.8pt + pal.bfield)
  for a in (20deg, 90deg, 160deg, 220deg) { b-in(polar(0.58, a, origin: C), radius: 0.08) }
  draw.circle(C, radius: rad-out, stroke: 1pt + pal.efield)
  for a in (0deg, 90deg, 180deg, 270deg) {
    draw.arc(C, start: a + 30deg, stop: a + 50deg, radius: rad-out, anchor: "origin", stroke: 1pt + pal.efield, mark: head(pal.efield, size: 0.9))
  }
  draw.line(C, polar(rad-in, -60deg, origin: C), stroke: 0.6pt + luma(30%))
  tag-segment(C, polar(rad-in, -60deg, origin: C), $R$, offset: 0.17)
  draw.line(C, polar(rad-out, 125deg, origin: C), stroke: 0.6pt + luma(30%))
  tag-segment(C, polar(rad-out, 125deg, origin: C), $r$, offset: 0.2)
  dot(C)
  draw.content((3.55, 2.85), text(fill: pal.efield)[$bold(E)_("xoáy")$])
  draw.content((1.7, -0.3), text(size: 8.5pt)[(a) $bold(B)$ hướng vào, $d B slash d t > 0$])

  // ---- (b) ----
  let O = (5.0, 0.2)
  axes(origin: O, x: (0, 4.4), y: (0, 2.7), x-label: $r$, y-label: $E$, origin-label: $O$)
  let xr = 1.3
  let emax = 2.0
  draw.line(O, add(O, (xr, emax)), stroke: 1.3pt + pal.efield)
  plot(xx => emax * xr / xx, domain: (xr, 4.2), origin: O, stroke: 1.3pt + pal.efield)
  draw.line(add(O, (xr, 0)), add(O, (xr, emax)), stroke: dashed)
  tag(add(O, (xr, 0)), $R$, pos: "south", gap: 0.1)
  draw.content(add(O, (0.35, 1.25)), text(size: 8pt)[$prop r$])
  draw.content(add(O, (2.7, 1.25)), text(size: 8pt)[$prop 1 slash r$])
  draw.content(add(O, (2.0, -0.62)), text(size: 8.5pt)[(b) $E$ cực đại tại $r = R$])
})

// ---------------------------------------------------------------------------
// HÌNH VÍ DỤ
// ---------------------------------------------------------------------------

// Ví dụ 2: Manhêtron phẳng — electron từ catôt, B hướng vào trang.
#let hinh-magnetron() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  plate((0, -0.28), (5.6, 0), "-", n: 9)
  plate((0, 2.0), (5.6, 2.28), "+", n: 9)
  draw.content((6.1, -0.14), [Catốt])
  draw.content((6.1, 2.14), [Anốt])
  for i in range(7) {
    for j in range(2) {
      let p = (0.45 + i * 0.75, 0.55 + j * 0.95)
      if ((1.85, 1.08), (4.25, 1.55), (5.0, 1.0)).all(k => dist(p, k) > 0.45) { b-in(p, radius: 0.08) }
    }
  }
  let S = (0.6, 0.0)
  let rc = 0.4
  parametric(
    t => S.at(0) + rc * (t - calc.sin(t)),
    t => S.at(1) + rc * (1 - calc.cos(t)),
    domain: (0, 2 * calc.pi),
    samples: 80,
    stroke: 1.3pt + colors.red,
  )
  let rcr = 1.0
  parametric(
    t => S.at(0) + rcr * (t - calc.sin(t)),
    t => S.at(1) + rcr * (1 - calc.cos(t)),
    domain: (0, calc.pi),
    samples: 60,
    stroke: (paint: colors.purple, thickness: 1pt, dash: "dashed"),
  )
  charge(S, sign: "-", radius: 0.11)
  vector((5.0, 1.75), (5.0, 0.25), label: $bold(E)$, kind: "efield", width: 1.2pt, pos: "east")
  dimension((0, 0), (0, 2.0), $d$, offset: 0.35)
  draw.content((1.85, 1.08), halo(text(fill: colors.red, size: 8pt)[$B > B_c$]))
  draw.content((4.25, 1.55), halo(text(fill: colors.purple, size: 8pt)[$B = B_c$]))
  draw.content((5.85, 1.0), text(fill: pal.bfield)[$bold(B)$])
})

// Ví dụ 3: Vòng dây mang dòng điện phía trên cực N của nam châm (cực N coi như "từ tích" điểm Q).
#let hinh-vong-tren-nam-cham() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let Q = (0, -1.3)
  draw.rect((-0.32, -2.9), (0.32, -2.1), fill: luma(96%), stroke: 0.7pt + luma(30%))
  draw.rect((-0.32, -2.1), (0.32, -1.3), fill: rgb("#ef4444"), stroke: 0.7pt + luma(30%))
  draw.content((0, -1.62), text(size: 8pt, fill: white)[N])
  draw.content((0, -2.5), text(size: 8pt)[S])
  let Oc = (0, 0)
  let rx = 1.5
  for ang in (55deg, 70deg, 110deg, 125deg) {
    let u = (calc.cos(ang), calc.sin(ang))
    draw.line(add(Q, u, s: 0.25), add(Q, u, s: 3.0), stroke: 0.5pt + pal.bfield.lighten(30%))
  }
  draw.circle(Oc, radius: (rx, 0.4), stroke: 2pt + rgb("#d4a017"))
  draw.arc(Oc, start: 290deg, stop: 255deg, radius: (rx + 0.25, 0.62), anchor: "origin", stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.9))
  draw.content((0.1, -0.85), text(fill: pal.current)[$I$])
  let E1 = (rx, 0)
  let E2 = (-rx, 0)
  let u1 = unit(Q, E1)
  let u2 = unit(Q, E2)
  draw.line(add(Q, u1, s: 0.25), E1, stroke: 0.6pt + pal.bfield)
  draw.line(add(Q, u2, s: 0.25), E2, stroke: 0.6pt + pal.bfield)
  vector(E1, add(E1, u1, s: 1.0), label: $bold(B)$, kind: "bfield", width: 1.2pt, pos: "east")
  vector(E2, add(E2, u2, s: 1.0), label: $bold(B)$, kind: "bfield", width: 1.2pt, pos: "west")
  force(E1, add(E1, (-u1.at(1), u1.at(0)), s: 0.95), label: $d bold(F)$, pos: "north")
  force(E2, add(E2, (u2.at(1), -u2.at(0)), s: 0.95), label: $d bold(F)$, pos: "north")
  b-out(E1, radius: 0.12, color: pal.current)
  b-in(E2, radius: 0.12, color: pal.current)
  draw.line(E1, (rx, 1.4), stroke: dashed)
  let ang-b = calc.atan2(u1.at(0), u1.at(1))
  arc-mark(E1, 0.7, ang-b, 90deg, label: $theta$, label-gap: 0.2)
  dot(Oc, label: none, radius: 0.035)
  draw.line(Oc, (-0.75, 0.0), stroke: 0.6pt + luma(40%))
  draw.content((-0.4, 0.17), $r$)
})

// Ví dụ 4: Dây dẫn hình kẹp tóc.
#let hinh-kep-toc() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let P = (3.4, 1.2)
  let rr = 0.9
  draw.line((-0.6, 0.3), (0, 0.3), stroke: (paint: pal.current, thickness: 1.3pt, dash: "dashed"))
  draw.line((-0.6, 2.1), (0, 2.1), stroke: (paint: pal.current, thickness: 1.3pt, dash: "dashed"))
  draw.line((0, 0.3), (3.4, 0.3), stroke: 1.6pt + pal.current)
  draw.line((0, 2.1), (3.4, 2.1), stroke: 1.6pt + pal.current)
  draw.arc(P, start: -90deg, stop: 90deg, radius: rr, anchor: "origin", stroke: 1.6pt + pal.current)
  draw.line((1.2, 0.0), (2.0, 0.0), stroke: 1pt + pal.current, mark: head(pal.current, size: 0.8))
  draw.content((1.6, -0.28), text(fill: pal.current)[$I$])
  draw.line((2.0, 2.4), (1.2, 2.4), stroke: 1pt + pal.current, mark: head(pal.current, size: 0.8))
  draw.content((1.6, 2.68), text(fill: pal.current)[$I$])
  draw.arc(P, start: -12deg, stop: 12deg, radius: rr, anchor: "origin", stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.9))
  draw.line((3.4, 0.3), (3.4, 2.1), stroke: dashed)
  draw.line(P, polar(rr, -35deg, origin: P), stroke: 0.6pt + luma(40%))
  tag-segment(P, polar(rr, -35deg, origin: P), $r$, offset: 0.18)
  dot(P, label: $P$, pos: "west")
})

// Ví dụ 5: Vỏ cầu tích điện quay đều quanh trục thẳng đứng, đới cầu ở góc θ.
#let hinh-vo-cau-quay() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let rad = 1.5
  draw.circle(O, radius: rad, fill: fills.sky, stroke: 1pt + colors.slate)
  draw.circle(O, radius: (rad, 0.35), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.line((0, -2.0), (0, 2.25), stroke: dashed)
  draw.arc((0, 2.0), start: 200deg, stop: 340deg, radius: (0.35, 0.12), anchor: "origin", stroke: 0.9pt + pal.angle, mark: head(pal.angle, size: 0.7))
  draw.content((0.58, 2.05), text(fill: pal.angle)[$omega$])
  let tt = 50deg
  let yc = rad * calc.cos(tt)
  let rb = rad * calc.sin(tt)
  draw.circle((0, yc), radius: (rb, 0.26), stroke: 1.4pt + pal.current)
  draw.arc((0, yc), start: 255deg, stop: 290deg, radius: (rb, 0.26), anchor: "origin", stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.8))
  draw.content((-1.45, yc + 0.15), text(fill: pal.current)[$d I$])
  let Pb = (rb, yc)
  draw.line(O, Pb, stroke: 0.7pt + colors.slate)
  tag-segment(O, Pb, $R$, offset: -0.2)
  arc-mark(O, 0.5, 90deg - tt, 90deg, label: $theta$, label-gap: 0.18)
  dot(O, label: $O$, pos: "south-west")
  draw.content((0.7, -0.8), $sigma$)
})

// Ví dụ 7: Ống dây nửa vô hạn (bên trái) và nửa còn lại (nét đứt) — điểm P ở mặt đầu.
#let hinh-ong-day-nua() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((0, 0), (3.2, 1.5), fill: fills.blue, stroke: 0.8pt + colors.slate)
  for i in range(12) {
    let xx = 0.13 + i * 0.26
    draw.line((xx, 0), (xx + 0.1, 1.5), stroke: 0.6pt + colors.orange)
  }
  draw.rect((3.2, 0), (6.4, 1.5), stroke: (paint: luma(55%), thickness: 0.7pt, dash: "dashed"))
  draw.content((4.8, 1.85), text(size: 8pt, fill: luma(40%))[nửa ống dây còn lại (thêm vào)])
  draw.content((1.6, 1.85), text(size: 8pt)[nửa ống dây thật])
  draw.line((-0.6, 0.75), (7.0, 0.75), stroke: dashed)
  let P = (3.2, 0.75)
  vector(add(P, (-1.15, 0.3)), add(P, (-0.05, 0.3)), label: none, kind: "bfield", width: 1.1pt)
  vector(add(P, (0.05, 0.3)), add(P, (1.15, 0.3)), label: none, kind: "bfield", width: 1.1pt, faded: true)
  dot(P, label: $P$, pos: "south-east")
  draw.content((3.2, -0.4), text(fill: pal.bfield)[Tại mặt đầu: $B_z = mu_0 n I slash 2$ (mỗi nửa đóng góp như nhau)])
})

// Ví dụ 8: Dây dẫn thẳng dài và khung chữ nhật cùng mặt phẳng.
#let hinh-day-khung() = vp-canvas(length: 0.92cm, text-size: 8.8pt, {
  import vp-draw: *
  current-wire((0, -0.4), (0, 2.7), label: $I$)
  draw.rect((1.1, 0.3), (3.3, 2.0), stroke: 1.4pt + colors.slate, fill: rgb(219, 234, 254, 40%))
  for p in ((1.6, 0.75), (2.2, 0.75), (2.8, 0.75), (1.6, 1.55), (2.2, 1.55), (2.8, 1.55)) { b-in(p, radius: 0.08) }
  dimension((0, 2.0), (1.1, 2.0), $d$, offset: 0.4)
  dimension((1.1, 0.3), (3.3, 0.3), $a$, offset: -0.4)
  dimension((3.3, 0.3), (3.3, 2.0), $b$, offset: -0.4)
})

// Ví dụ 9: Súng điện từ dùng tụ điện (nhìn từ trên xuống, B thẳng đứng hướng lên = ra khỏi trang).
#let hinh-sung-tu() = vp-canvas(length: 0.92cm, text-size: 8.8pt, {
  import vp-draw: *
  for i in range(8) {
    for j in range(3) {
      let p = (0.55 + i * 0.6, 0.4 + j * 0.5)
      if calc.abs(p.at(0) - 2.6) > 0.3 { b-out(p, radius: 0.08) }
    }
  }
  draw.line((0, 0), (5.2, 0), stroke: 2.4pt + colors.amber)
  draw.line((0, 1.8), (5.2, 1.8), stroke: 2.4pt + colors.amber)
  element((0, 0), (0, 1.8), kind: "capacitor", label: $C$, side: 1)
  draw.rect((2.51, -0.28), (2.69, 2.08), fill: materials.rod, stroke: 0.7pt + colors.slate)
  draw.content((2.6, -0.55), [$m$])
  dimension((5.2, 0), (5.2, 1.8), $ell$, offset: -0.35)
  draw.content((4.9, 2.2), text(fill: pal.bfield)[$bold(B)$])
})

// ---------------------------------------------------------------------------
// HÌNH BÀI TẬP VẬN DỤNG (chỉ chứa dữ kiện)
// ---------------------------------------------------------------------------

// Bài 1: Proton bay vào dải từ trường bề rộng d.
#let hinh-dai-tu-truong() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  let dd = 1.7
  let rr = 2.6
  draw.rect((0, -0.4), (dd, 3.0), fill: rgb(219, 234, 254, 45%), stroke: none)
  draw.line((0, -0.4), (0, 3.0), stroke: 0.8pt + colors.slate)
  draw.line((dd, -0.4), (dd, 3.0), stroke: 0.8pt + colors.slate)
  let al = calc.asin(dd / rr)
  for i in range(3) {
    for j in range(5) {
      let p = (0.3 + i * 0.55, -0.05 + j * 0.65)
      let ok = calc.abs(dist(p, (0, rr)) - rr) > 0.2 and dist(p, (dd, rr - rr * calc.cos(al))) > 0.35
      if ok { b-in(p, radius: 0.08) }
    }
  }
  draw.arc((0, rr), start: -90deg, stop: -90deg + al, radius: rr, anchor: "origin", stroke: 1.3pt + colors.red)
  let X = (dd, rr - rr * calc.cos(al))
  let u = (calc.cos(al), calc.sin(al))
  draw.line(X, add(X, u, s: 1.3), stroke: (paint: colors.red, thickness: 1.1pt, dash: "dashed"))
  velocity((-1.3, 0), (-0.05, 0), label: $bold(v)$, at: 0.5, side: 1)
  charge((-1.3, 0), sign: "+", radius: 0.12)
  draw.line(X, add(X, (1.2, 0)), stroke: dashed)
  arc-mark(X, 0.75, 0deg, al, label: $alpha$, label-gap: 0.2)
  dimension((0, 3.0), (dd, 3.0), $d$, offset: 0.3)
  draw.content((dd + 0.4, -0.2), text(fill: pal.bfield)[$bold(B)$])
})

// Bài 3: Thanh hình trụ lăn trên hai ray, từ trường hướng vào trang.
#let hinh-thanh-lan() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  for i in range(7) {
    for j in range(3) { b-in((0.75 + i * 0.6, 0.4 + j * 0.5), radius: 0.08) }
  }
  draw.line((0.2, 0), (4.9, 0), stroke: 2.4pt + colors.amber)
  draw.line((0.2, 1.8), (4.9, 1.8), stroke: 2.4pt + colors.amber)
  draw.rect((0.25, -0.3), (0.55, 2.1), fill: materials.rod, stroke: 0.7pt + colors.slate)
  draw.line((0.4, 1.4), (0.4, 0.4), stroke: 1.2pt + pal.current, mark: head(pal.current, size: 0.9))
  draw.content((0.05, 0.9), text(fill: pal.current)[$I$])
  dimension((0.4, 0), (4.9, 0), $a$, offset: -0.5)
  dimension((-0.15, 0), (-0.15, 1.8), $ell$, offset: 0.3)
  draw.content((5.2, 2.0), text(fill: pal.bfield)[$bold(B)$])
})

// Bài 4: Khung vuông treo quanh trục nằm ngang (nhìn dọc theo trục), từ trường thẳng đứng hướng xuống.
#let hinh-khung-treo() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 2.6)
  let tt = 20deg
  let len-l = 2.2
  let P = add(O, (calc.sin(tt), -calc.cos(tt)), s: len-l)
  for xx in (-1.6, 2.0) { vector((xx, 3.1), (xx, 0.1), kind: "bfield", width: 1.0pt) }
  draw.content((2.35, 2.9), text(fill: pal.bfield)[$bold(B)$])
  draw.line(O, (0, 0.1), stroke: dashed)
  draw.line(O, P, stroke: 2.2pt + rgb("#d4a017"))
  arc-mark(O, 0.7, -90deg, -90deg + tt, label: $theta$, label-gap: 0.2)
  draw.circle(O, radius: 0.12, fill: white, stroke: 0.8pt)
  draw.circle(O, radius: 0.035, fill: black)
  draw.content((-0.2, 2.75), text(size: 8pt)[trục $A A'$], anchor: "south-east")
  draw.circle(P, radius: 0.1, fill: rgb("#d4a017"), stroke: 0.6pt)
  tag-segment(O, P, $ell$, offset: 0.25)
})

// Bài 6: Bốn dây dẫn song song tại bốn đỉnh hình vuông.
#let hinh-bon-day() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let side = 2.4
  let pB = (0, 0)
  let pA = (side, 0)
  let pC = (0, side)
  let pD = (side, side)
  draw.rect(pB, pD, stroke: (paint: luma(55%), thickness: 0.6pt, dash: "dashed"))
  wire-section(pB, dir: "in", label: $B$, pos: "south-west")
  wire-section(pA, dir: "out", label: $A$, pos: "south-east")
  wire-section(pC, dir: "in", label: $C$, pos: "north-west")
  wire-section(pD, dir: "out", label: $D$, pos: "north-east")
  dot((side / 2, side / 2), label: $P$, pos: "east")
  tag-segment(pB, pA, $a$, offset: -0.25)
  tag-segment(pA, pD, $a$, offset: -0.25)
})

// Bài 8: Hai dây dẫn tiết diện hình lưỡi liềm (C+ dòng ra, C- dòng vào), phần chung là chân không.
#let hinh-luoi-liem() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let rho = 1.2
  let O1 = (-0.6, 0)
  let O2 = (0.6, 0)
  draw.circle(O1, radius: rho, fill: fills.red, stroke: 0.9pt + colors.red)
  draw.circle(O2, radius: rho, fill: fills.blue, stroke: 0.9pt + colors.blue)
  let lens = range(0, 31).map(i => polar(rho, -60deg + 120deg * i / 30, origin: O1)) + range(0, 31).map(i => polar(rho, 120deg + 120deg * i / 30, origin: O2))
  draw.line(..lens, close: true, fill: white, stroke: none)
  draw.arc(O1, start: -60deg, stop: 60deg, radius: rho, anchor: "origin", stroke: 0.9pt + colors.red)
  draw.arc(O2, start: 120deg, stop: 240deg, radius: rho, anchor: "origin", stroke: 0.9pt + colors.blue)
  b-out((-1.3, 0), radius: 0.12, color: pal.current)
  b-in((1.3, 0), radius: 0.12, color: pal.current)
  draw.content((-1.3, 0.45), text(fill: colors.red)[$C_+$])
  draw.content((1.3, 0.45), text(fill: colors.blue)[$C_-$])
  dot(O1, label: $O_1$, pos: "south", radius: 0.035)
  dot(O2, label: $O_2$, pos: "south", radius: 0.035)
  draw.line((0.1, -0.6), (1.0, -1.35), stroke: 0.5pt + luma(30%))
  draw.content((1.05, -1.4), text(size: 8pt)[chân không], anchor: "north-west")
  dimension(add(O1, (-rho, 0)), add(O1, (rho, 0)), $D$, offset: -1.55)
  dimension(O1, O2, $D slash 2$, offset: 1.5)
})

// Bài 11: Động cơ thanh quay — vòng tròn tâm C, thanh CD, nguồn và điện trở nối C với A.
#let hinh-dong-co-thanh() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (2.6, 1.6)
  let rad = 1.4
  for p in ((1.75, 2.15), (2.25, 2.6), (3.45, 1.15), (1.85, 1.0), (2.6, 0.7), (3.3, 0.65)) {
    b-out(p, radius: 0.075)
  }
  draw.circle(C, radius: rad, stroke: 1.6pt + colors.amber)
  let D = polar(rad, 35deg, origin: C)
  draw.line(C, D, stroke: 2.6pt + colors.slate)
  angle-arrow(C, 0.6, 50deg, 100deg, label: $omega$, label-gap: 0.18)
  let A = polar(rad, 235deg, origin: C)
  wire(C, (0.2, 1.6))
  element((0.2, 1.6), (0.2, -0.3), kind: "battery", label: $emf$, side: -1)
  element((0.2, -0.3), (A.at(0), -0.3), kind: "resistor", label: $R$, side: 1)
  wire((A.at(0), -0.3), A)
  dot(C, label: $C$, pos: "north-west")
  dot(D, label: $D$, pos: "north-east")
  dot(A, label: $A$, pos: "south-east")
  draw.content((0.2, 3.2), text(fill: pal.bfield)[$bold(B)$ (hướng lên)], anchor: "west")
})

// Bài 12: Thanh dẫn trượt trên ray nghiêng, từ trường thẳng đứng (nhìn ngang, thanh vuông góc trang).
#let hinh-ray-nghieng() = vp-canvas(length: 0.92cm, text-size: 8.8pt, {
  import vp-draw: *
  let T = (0, 2.2)
  let Bt = (4.4, 0)
  ground((0, 0), (4.4, 0), depth: 0.2)
  draw.line((0, 0), T, Bt, close: true, fill: luma(94%), stroke: 0.9pt + colors.slate)
  let ang = calc.atan2(4.4, -2.2)
  let S = add(lerp(T, Bt, 0.42), normal(Bt, T), s: -0.15)
  draw.circle(S, radius: 0.15, fill: materials.rod, stroke: 0.8pt + colors.slate)
  for xx in (0.45, 2.9, 4.0) { vector((xx, 0.3), (xx, 3.1), kind: "bfield", width: 1.0pt) }
  draw.content((4.35, 2.8), text(fill: pal.bfield)[$bold(B)$])
  arc-mark(Bt, 0.85, 180deg + ang, 180deg, label: $theta$, label-gap: 0.22)
  draw.content(add(S, (-0.3, 0.35)), $m$)
})

// Bài 14: Khung dây rơi ra khỏi vùng từ trường (biên nằm ngang).
#let hinh-khung-roi() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((0, 1.2), (4.6, 3.5), fill: rgb(219, 234, 254, 45%), stroke: none)
  draw.line((0, 1.2), (4.6, 1.2), stroke: (paint: colors.slate, thickness: 0.9pt, dash: "dashed"))
  for xx in (0.35, 0.85, 1.75, 2.2, 2.65, 4.1) {
    for yy in (1.55, 2.1, 2.65, 3.2) {
      let trong = xx > 1.3 and xx < 3.1
      if not (trong and yy > 3.0) and not (xx < 1.0 and yy > 3.0) { b-in((xx, yy), radius: 0.08) }
    }
  }
  draw.rect((1.3, 0.6), (3.1, 3.0), stroke: 1.5pt + colors.slate)
  tag((1.3, 3.0), $A$, pos: "north-west")
  tag((3.1, 3.0), $B$, pos: "north-east")
  tag((3.1, 0.6), $C$, pos: "south-east")
  tag((1.3, 0.6), $D$, pos: "south-west")
  dimension((1.3, 3.0), (3.1, 3.0), $ell$, offset: 0.35)
  dimension((3.1, 0.6), (3.1, 3.0), $b$, offset: -0.45)
  vector((4.25, 1.0), (4.25, 0.2), label: $bold(g)$, kind: "accel", width: 1.1pt, pos: "east")
  draw.content((0.35, 0.95), text(size: 8pt)[$B = 0$])
})

// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: TỪ TRƯỜNG]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Lực Lorentz, lực từ và lưỡng cực từ, định luật Biot – Savart và Ampère, \
    nguyên lí chồng chất, cảm ứng điện từ và điện trường xoáy
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// PHẦN I: CƠ SỞ LÝ THUYẾT VÀ CÁC PHƯƠNG PHÁP GIẢI NHANH
// ============================================================================
= PHẦN I. CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI

Bài toán từ trường ở trình độ học sinh giỏi hiếm khi dừng ở việc thay số vào công thức. Mấu chốt là *nhận ra đối xứng* để chọn đúng công cụ (Biot – Savart hay Ampère), *chồng chất* các cấu hình đã biết thay vì tích phân trực tiếp, và *theo dõi năng lượng, xung lượng* trong các quá trình cảm ứng. Quy ước trong toàn tài liệu: trục $x$ sang phải, $y$ lên trên, $z$ hướng ra khỏi trang; ký hiệu $times.o$ chỉ chiều đi vào trang, $dot.o$ chỉ chiều đi ra khỏi trang. Phần lý thuyết được tổ chức thành tám trụ cột.

== 1. Lực Lorentz và chuyển động của hạt mang điện

#vp-knowledge-box(
  type: "theorem",
  title: "Lực Lorentz và các dạng quỹ đạo cơ bản",
  color: vp-colors.primary,
  content: [
    Hạt mang điện $q$ chuyển động với vận tốc $bold(v)$ trong điện từ trường chịu lực Lorentz
    $ bold(F) = q (bold(E) + bold(v) times bold(B)). $
    Thành phần từ $q bold(v) times bold(B)$ luôn vuông góc với $bold(v)$ nên *không sinh công*: $d W = q (bold(v) times bold(B)) dot bold(v) thin d t = 0$. Trong từ trường thuần, tốc độ của hạt không đổi.
    1. *$bold(v) perp bold(B)$ (từ trường đều):* lực từ đóng vai trò lực hướng tâm, quỹ đạo tròn
       $ r = frac(m v, |q| B), quad T = frac(2 pi m, |q| B), quad omega = frac(|q| B, m). $
       Chu kì $T$ *không phụ thuộc tốc độ* — cơ sở của máy gia tốc cyclotron và của hiện tượng hội tụ từ.
    2. *$bold(v)$ hợp với $bold(B)$ góc $alpha$:* tách $v_parallel = v cos alpha$ (giữ nguyên) và $v_perp = v sin alpha$ (quay tròn). Quỹ đạo là đường xoắn ốc có bán kính $r = m v sin alpha slash (|q| B)$ và bước $h = v_parallel T = 2 pi m v cos alpha slash (|q| B)$.
    3. *Trường chéo $bold(E) perp bold(B)$:* trong hệ quy chiếu chuyển động với vận tốc trôi
       $ bold(v)_d = frac(bold(E) times bold(B), B^2) $
       điện trường biến mất ($bold(E)' = bold(E) + bold(v)_d times bold(B) = bold(0)$ ở gần đúng phi tương đối tính), hạt chỉ quay tròn. Trở về phòng thí nghiệm: quỹ đạo = chuyển động tròn + tịnh tiến đều $bold(v)_d$, hạt xuất phát từ nghỉ vạch đường *cycloid*. Hạt có đúng $v = E slash B$ thì bay thẳng (bộ lọc vận tốc).
    4. *Mẹo "xung lượng suy rộng":* nếu $bold(B) = B hat(z)$ đều và các lực khác không có thành phần $x$, thì $m dot(v)_x = q v_y B = q B dot(y)$, suy ra
       $ m v_x - q B y = "const". $
       Kết hợp với bảo toàn năng lượng, ta tìm được độ cao cực đại, điều kiện "chạm tới" mà không cần giải phương trình quỹ đạo.
  ],
)

#vp-figure(
  hinh-lorentz(),
  caption: [Hình 1. (a) Điện tích dương quay ngược chiều kim đồng hồ khi $bold(B)$ hướng vào trang; (b) Điện tích thả từ nghỉ trong trường chéo trôi theo $bold(E) times bold(B)$.],
)

== 2. Lực từ tác dụng lên dòng điện và lưỡng cực từ

#vp-knowledge-box(
  type: "theorem",
  title: "Lực Ampère, mômen lực và năng lượng của lưỡng cực từ",
  color: rgb("#0f4c81"),
  content: [
    1. *Lực Ampère:* phần tử dòng điện $I d bold(s)$ chịu lực $d bold(F) = I d bold(s) times bold(B)$, nên $bold(F) = I integral_a^b d bold(s) times bold(B)$. Trong từ trường *đều*:
       $ bold(F) = I (integral_a^b d bold(s)) times bold(B) = I bold(ell)_(a b) times bold(B), $
       với $bold(ell)_(a b)$ là vectơ nối hai đầu dây. *Mọi dây cong có cùng hai đầu chịu cùng lực từ*; một vòng kín bất kì trong từ trường đều chịu tổng lực bằng $bold(0)$.
    2. *Lưỡng cực từ:* khung phẳng $N$ vòng, diện tích $S$, dòng $I$ có mômen từ $bold(mu) = N I S hat(n)$ ($hat(n)$ theo quy tắc nắm tay phải). Trong từ trường đều:
       $ bold(tau) = bold(mu) times bold(B), quad U = -bold(mu) dot bold(B). $
       Cân bằng bền khi $bold(mu) arrow.t arrow.t bold(B)$; dao động nhỏ quanh vị trí này có $omega = sqrt(mu B slash I_("qt"))$.
    3. *Từ trường không đều:* $bold(F) = nabla (bold(mu) dot bold(B))$; trên trục đối xứng $F_z = mu_z thin d B_z slash d z$. Lưỡng cực cùng chiều $bold(B)$ bị *hút vào vùng từ trường mạnh*.
    4. *Hai dây song song dài* cách nhau $d$: $F slash ell = mu_0 I_1 I_2 slash (2 pi d)$, cùng chiều thì hút, ngược chiều thì đẩy.
  ],
)

#vp-figure(
  hinh-luc-ampere(),
  caption: [Hình 2. (a) Lực từ lên dây cong bất kì trong từ trường đều chỉ phụ thuộc vectơ $bold(ell)$ nối hai đầu; (b) Khung dây nhìn nghiêng: ngẫu lực $bold(F)_2, bold(F)_4$ quay $bold(mu)$ về phía $bold(B)$.],
)

#vp-knowledge-box(
  type: "warning",
  title: "Lực từ không sinh công — vậy ai sinh công?",
  content: [
    Lực Lorentz $q bold(v) times bold(B)$ không bao giờ sinh công, nhưng lực Ampère lên dây dẫn chuyển động thì có. Không mâu thuẫn: khi dây chuyển động, các điện tích có thêm vận tốc dọc dây và lực từ có thành phần cản trở dòng điện; năng lượng thực ra do *nguồn điện* (hoặc tác nhân kéo) cung cấp, từ trường chỉ đóng vai trò "trung gian chuyển hóa".
  ],
)

== 3. Định luật Biot – Savart

#vp-knowledge-box(
  type: "definition",
  title: "Định luật Biot – Savart và các kết quả cần nhớ",
  color: vp-colors.primary,
  content: [
    Phần tử dòng điện $I d bold(s)$ gây ra tại điểm cách nó vectơ $bold(r)$ từ trường
    $ d bold(B) = frac(mu_0, 4 pi) frac(I d bold(s) times hat(bold(r)), r^2), quad mu_0 = 4 pi dot 10^(-7) thin "T·m/A". $
    (Điện tích điểm chuyển động chậm: $bold(B) = frac(mu_0, 4 pi) frac(q bold(v) times hat(bold(r)), r^2)$.) Các kết quả thường dùng:
    - *Đoạn dây thẳng*, điểm cách dây $a$, $theta_1, theta_2$ là góc tại hai đầu (Hình 3a):
      $ B = frac(mu_0 I, 4 pi a) (cos theta_1 + cos theta_2). $
      Dây dài vô hạn: $B = mu_0 I slash (2 pi a)$; nửa vô hạn, điểm nằm trên đường vuông góc qua đầu mút: $B = mu_0 I slash (4 pi a)$. Điểm nằm trên *đường kéo dài* của đoạn dây: $B = 0$.
    - *Cung tròn* bán kính $R$, góc ở tâm $phi$: $B_("tâm") = mu_0 I phi slash (4 pi R)$; cả vòng: $mu_0 I slash (2 R)$.
    - *Trên trục vòng tròn*, cách tâm $z$: $B_z = frac(mu_0 I R^2, 2 (R^2 + z^2)^(3 slash 2))$, khi $z >> R$: $B approx frac(mu_0, 4 pi) frac(2 mu, z^3)$ với $mu = I pi R^2$.
    - *Lưỡng cực từ* (xa nguồn): $bold(B) = frac(mu_0, 4 pi) frac(3 (bold(mu) dot hat(bold(r))) hat(bold(r)) - bold(mu), r^3)$ — cùng dạng điện trường lưỡng cực điện.
  ],
)

#vp-figure(
  hinh-biot-savart(),
  caption: [Hình 3. (a) Từ trường của đoạn dây thẳng hữu hạn; (b) Trên trục vòng dây, các thành phần ngang của $d bold(B)$ triệt tiêu theo từng cặp đối xứng.],
)

*Quy trình bốn bước khi dùng Biot – Savart* (theo MIT 8.02): (1) viết vị trí và $I d bold(s)$ của nguồn; (2) viết vị trí điểm khảo sát $P$; (3) lập vectơ $bold(r) = bold(r)_P - bold(r)'$; (4) tính tích có hướng $d bold(s) times bold(r)$ để biết *chiều* rồi mới tích phân, tận dụng đối xứng để loại các thành phần triệt tiêu trước khi tính.

== 4. Định luật Ampère và tính đối xứng

#vp-knowledge-box(
  type: "theorem",
  title: "Định luật Ampère, định luật Gauss cho từ trường",
  color: rgb("#0f4c81"),
  content: [
    $ integral.cont bold(B) dot d bold(s) = mu_0 I_("bên trong"), quad integral.surf bold(B) dot d bold(S) = 0. $
    Định luật Ampère luôn đúng, nhưng chỉ *giải ra* $B$ khi đối xứng đủ cao để $B$ không đổi (hoặc bằng $0$) trên từng đoạn của đường cong Ampère. Các kết quả chuẩn:
    - *Trụ đặc bán kính $R$, dòng phân bố đều:* $B = frac(mu_0 I r, 2 pi R^2)$ ($r < R$), $B = frac(mu_0 I, 2 pi r)$ ($r >= R$). Dạng vectơ bên trong: $bold(B) = frac(mu_0, 2) bold(J) times bold(r)$.
    - *Mặt phẳng dòng điện* mật độ dài $K$ (A/m): $B = mu_0 K slash 2$, *không phụ thuộc khoảng cách*, ngược chiều ở hai phía. Qua mặt dòng điện, thành phần tiếp tuyến của $bold(B)$ nhảy một lượng $mu_0 K$, thành phần pháp tuyến liên tục.
    - *Ống dây dài*, $n$ vòng/mét: $B = mu_0 n I$ bên trong (đều), $B = 0$ bên ngoài.
    - *Ống dây hình xuyến* $N$ vòng: $B = mu_0 N I slash (2 pi r)$ bên trong, giảm theo $1 slash r$.
  ],
)

#vp-figure(
  hinh-ampere(),
  caption: [Hình 4. Đường cong Ampère cho (a) tấm dòng điện dày $b$ và (b) ống dây dài lí tưởng.],
)

#vp-knowledge-box(
  type: "warning",
  title: "Lập luận đối xứng phải chặt chẽ",
  content: [
    Trước khi viết $integral.cont bold(B) dot d bold(s) = B dot 2 pi r$, phải chứng minh $bold(B)$ chỉ có thành phần tiếp tuyến. Ví dụ với ống dây: lật ngược ống dây tương đương đảo chiều dòng điện; phép lật không đổi $B_r$ còn đảo dòng thì đổi dấu $B_r$, nên $B_r = 0$. Với đoạn dây *hữu hạn* (dòng điện không khép kín) không có đối xứng trụ — phải dùng Biot – Savart.
  ],
)

== 5. Nguyên lí chồng chất và các mẹo nâng cao

#vp-knowledge-box(
  type: "theorem",
  title: "Năm mẹo chồng chất thường gặp trong đề thi",
  color: vp-colors.primary,
  content: [
    1. *Khoang rỗng = thêm dòng ngược chiều:* dây trụ mật độ $bold(J)$ có khoang trụ lệch tâm $bold(d) = arrow(O O')$. Chồng chất trụ đặc $(+bold(J))$ với trụ nhỏ $(-bold(J))$:
       $ bold(B)_("khoang") = frac(mu_0, 2) bold(J) times (bold(r)_1 - bold(r)_2) = frac(mu_0, 2) bold(J) times bold(d) $
       — *từ trường trong khoang đều*, vuông góc với $O O'$.
    2. *Ghép ống dây:* hai ống dây nửa vô hạn ghép lại thành ống vô hạn. Theo đối xứng gương, mỗi nửa đóng góp như nhau vào thành phần dọc trục tại mặt ghép, nên ở mặt đầu ống dây nửa vô hạn $B_z = mu_0 n I slash 2$ và từ thông qua mặt đầu bằng *một nửa* từ thông bên trong.
    3. *Mô hình "từ tích":* bên ngoài nguồn, lưỡng cực $bold(mu)$ tương đương cặp từ tích $plus.minus q_m$ cách nhau $d$ với $q_m d = mu$. Ống dây dài tương đương hai từ tích $plus.minus q_m = plus.minus n I S$ ở hai đầu; gần một đầu, $bold(B)$ có dạng như trường điện tích điểm $B = mu_0 q_m slash (4 pi r^2)$.
    4. *Ảnh dòng điện qua mặt siêu dẫn:* $B_n = 0$ trên mặt siêu dẫn, thay mặt phẳng bằng dòng ảnh *ngược chiều* đối xứng qua mặt.
    5. *Áp suất từ:* mặt dòng điện mật độ $K$ chịu lực trên đơn vị diện tích $bold(f) = bold(K) times bold(B)_("tb")$, với $bold(B)_("tb")$ là trung bình từ trường hai phía. Với ống dây, thành bên chịu áp suất hướng ra $p = B^2 slash (2 mu_0)$ — đúng bằng mật độ năng lượng từ trường $w = B^2 slash (2 mu_0)$.
  ],
)

#vp-figure(
  hinh-khoang-tru(),
  caption: [Hình 5. Dây trụ có khoang trụ lệch tâm: chồng chất hai trụ đặc mang $plus.minus bold(J)$ cho từ trường đều trong khoang.],
)

== 6. Từ thông, định luật Faraday và định luật Lenz

#vp-knowledge-box(
  type: "definition",
  title: "Từ thông và định luật cảm ứng điện từ",
  color: rgb("#0f4c81"),
  content: [
    Từ thông qua mặt $S$: $Phi = integral.double_S bold(B) dot d bold(S)$ (đơn vị Wb $=$ T·m²); với $bold(B)$ đều và mặt phẳng: $Phi = B S cos theta$. Suất điện động cảm ứng trong cuộn $N$ vòng:
    $ emf = -N frac(d Phi, d t) = -N (frac(d B, d t) S cos theta + B frac(d S, d t) cos theta - B S sin theta frac(d theta, d t)). $
    Ba nguyên nhân: $B$ biến thiên, diện tích biến thiên, góc biến thiên.
    - *Định luật Lenz:* dòng cảm ứng sinh ra từ trường *chống lại sự biến thiên* từ thông đã sinh ra nó. Quy ước dấu: chọn pháp tuyến $hat(n)$, chiều dương của mạch theo quy tắc nắm tay phải với $hat(n)$; $d Phi slash d t > 0 arrow.r.double emf < 0$ (dòng chạy ngược chiều dương).
    - *Điện lượng qua mạch* điện trở $R$: $q = integral i thin d t = |Delta Phi| slash R$ — chỉ phụ thuộc trạng thái đầu và cuối, *không phụ thuộc tốc độ biến đổi*. (Đo $B$ bằng điện kế xung kích: lật cuộn dây $180 degree$, $q = 2 N B S slash R$.)
    - *Mạch siêu dẫn* ($R = 0$): $emf_("tổng") = 0$ nên từ thông toàn phần được bảo toàn, $Phi_("ngoài") + L i = "const"$.
  ],
)

#vp-figure(
  hinh-lenz(),
  caption: [Hình 6. Định luật Lenz: dòng cảm ứng luôn sinh lực cản trở chuyển động tương đối giữa nam châm và vòng dây.],
)

== 7. Suất điện động động và bài toán thanh ray

#vp-knowledge-box(
  type: "theorem",
  title: "Suất điện động động — ba cấu hình thanh ray kinh điển",
  color: vp-colors.primary,
  content: [
    Dây dẫn chuyển động trong từ trường: lực $q bold(v) times bold(B)$ tách điện tích, tạo suất điện động
    $ emf = integral.cont (bold(v) times bold(B)) dot d bold(s); quad "thanh thẳng:" thin emf = B ell v; quad "thanh quay quanh một đầu:" thin emf = frac(1, 2) B omega ell^2. $
    Thanh khối lượng $m$, dài $ell$, trượt trên hai ray trong từ trường $bold(B)$ vuông góc mặt ray, chịu thêm lực không đổi $F$ dọc ray. Lực từ (lực hãm) $F_t = B i ell$:
    1. *Ray nối điện trở $R$:* $m dot(v) = F - frac(B^2 ell^2, R) v$, nên
       $ v = v_("gh") (1 - e^(-t slash tau)), quad v_("gh") = frac(F R, B^2 ell^2), quad tau = frac(m R, B^2 ell^2). $
       Không có $F$: $v = v_0 e^(-t slash tau)$, thanh đi được quãng đường hữu hạn $x = v_0 tau$.
    2. *Ray nối tụ điện $C$:* $q = C B ell v arrow.r.double i = C B ell a$, nên $(m + C B^2 ell^2) a = F$ — thanh có *khối lượng hiệu dụng* $m + C B^2 ell^2$, chuyển động nhanh dần đều.
    3. *Ray nối cuộn cảm $L$* (không điện trở): $L thin d i slash d t = B ell v arrow.r.double L i = B ell x$, lực hãm $B^2 ell^2 x slash L$ như lò xo độ cứng $k = B^2 ell^2 slash L$: thanh *dao động điều hòa* với $omega = B ell slash sqrt(m L)$.
    *Bảo toàn năng lượng:* công lực ngoài $=$ động năng $+$ nhiệt Joule $+$ năng lượng tụ/cuộn cảm. Luôn kiểm tra $F_t v = i^2 R$ (công suất cơ của lực hãm bằng công suất tỏa nhiệt).
  ],
)

#vp-figure(
  hinh-thanh-ray(),
  caption: [Hình 7. Thanh dẫn trượt trên hai ray: từ thông vào trang tăng, dòng cảm ứng ngược chiều kim đồng hồ, lực từ $bold(F)_t$ hãm chuyển động.],
)

== 8. Điện trường xoáy và định luật Faraday dạng tổng quát

#vp-knowledge-box(
  type: "theorem",
  title: "Từ trường biến thiên sinh ra điện trường xoáy",
  color: rgb("#0f4c81"),
  content: [
    Khi mạch đứng yên mà $B$ thay đổi, điện tích được đẩy bởi một *điện trường không thế* (điện trường xoáy):
    $ integral.cont bold(E) dot d bold(s) = -frac(d Phi, d t). $
    Đường sức của điện trường xoáy khép kín, không xuất phát từ điện tích. Với từ trường đều trong vùng tròn bán kính $R$, đối xứng trụ cho $E$ tiếp tuyến:
    $ E(r) = frac(r, 2) lr(|frac(d B, d t)|) quad (r < R), quad E(r) = frac(R^2, 2 r) lr(|frac(d B, d t)|) quad (r > R). $
    - *Hệ quả mômen động lượng:* điện tích $q$ trên vòng tròn bán kính $r$ đồng trục chịu mômen $q E r$, nên khi từ thông qua vòng biến thiên $Delta Phi$ thì $Delta L = q |Delta Phi| slash (2 pi)$, *không phụ thuộc quá trình*.
    - *Điều kiện betatron:* electron quay trên quỹ đạo bán kính không đổi $r_0$ khi $B(r_0) = frac(1, 2) chevron.l B chevron.r$, với $chevron.l B chevron.r = Phi slash (pi r_0^2)$ là từ trường trung bình bên trong quỹ đạo.
    - *Tính tương đối:* trong hệ gắn với nam châm, vòng dây chuyển động và ta thấy suất điện động động $bold(v) times bold(B)$; trong hệ gắn với vòng dây ta thấy điện trường xoáy. Hai cách mô tả cho cùng kết quả: $bold(E)_("xoáy") = bold(v) times bold(B)$.
  ],
)

#vp-figure(
  hinh-dien-truong-xoay(),
  caption: [Hình 8. (a) Đường sức điện trường xoáy là các đường tròn đồng tâm; (b) Độ lớn $E$ theo khoảng cách $r$ tới trục.],
)

#v(14pt)
#vp-note(title: "Kỹ năng kiểm chứng nhanh kết quả từ trường")[
  Sau khi thu được biểu thức cuối cùng, luôn thực hiện bốn bước kiểm tra:
  1. *Thứ nguyên:* $mu_0 I slash r$ có đơn vị T; $B ell v$ có đơn vị V; $m R slash (B^2 ell^2)$ có đơn vị s; $m slash (q B)$ có đơn vị s.
  2. *Trường hợp giới hạn:* dây hữu hạn $->$ vô hạn, $z >> R$ phải cho trường lưỡng cực $prop 1 slash z^3$, $R -> 0$ hoặc $R -> infinity$ trong bài thanh ray.
  3. *Chiều theo Lenz:* lực từ luôn cản trở chuyển động gây ra cảm ứng; nếu kết quả cho lực "giúp" chuyển động thì đã sai dấu.
  4. *Năng lượng:* công suất cơ $=$ công suất điện; lực từ lên điện tích tự do không sinh công.
]

#pagebreak()

// ============================================================================
// PHẦN II: BÀI TẬP VÍ DỤ MINH HỌA (10 VÍ DỤ CHO TỪNG PHƯƠNG PHÁP)
// ============================================================================
= PHẦN II. BÀI TẬP VÍ DỤ MINH HỌA

#vp-show-sol.update(true)
#vp-set-question-style(prefix: "Ví dụ", lines: 0)
#vp-q-counter.update(0)

// Ví dụ 1: Hội tụ từ (Kalda; Zhou E4 Example 3)
#vp-question(
  [*(Hội tụ từ)* Một nguồn điểm phát ra chùm electron (khối lượng $m$, điện tích $-e$) có cùng tốc độ $v$, các vận tốc lệch khỏi phương của từ trường đều $bold(B)$ những góc nhỏ $alpha <= alpha_0 << 1$. Bỏ qua tương tác giữa các electron. Hỏi ở khoảng cách $L$ nào tính từ nguồn (dọc theo $bold(B)$) chùm electron hội tụ trở lại? Ước lượng độ "nhòe" của điểm hội tụ.],
  type: "essay",
  sol: [
    Phân tích vận tốc mỗi electron thành hai thành phần:
    $ v_parallel = v cos alpha approx v, quad v_perp = v sin alpha approx v alpha. $
    Thành phần $v_parallel$ song song $bold(B)$ không chịu lực nên giữ nguyên; thành phần $v_perp$ chịu lực $e v_perp B$ vuông góc với nó nên quay đều.

    *Chiếu lên mặt phẳng vuông góc với $bold(B)$:* hình chiếu của mỗi electron chuyển động tròn đều với bán kính $r = m v_perp slash (e B)$ và chu kì
    $ T = frac(2 pi r, v_perp) = frac(2 pi m, e B), $
    không phụ thuộc $v_perp$, tức không phụ thuộc góc $alpha$. Mọi đường tròn hình chiếu đều *đi qua hình chiếu của nguồn*, nên sau đúng một chu kì $T$ tất cả electron đồng thời trở lại trục đi qua nguồn và song song $bold(B)$.

    Trong thời gian đó, mỗi electron đã đi dọc $bold(B)$ quãng đường $L = v_parallel T$:
    $ L = frac(2 pi m v cos alpha, e B) approx frac(2 pi m v, e B). $
    Các điểm hội tụ tiếp theo ở $2 L, 3 L, dots$

    *Độ nhòe:* vì $cos alpha approx 1 - alpha^2 slash 2$, electron lệch góc $alpha_0$ hội tụ sớm hơn một đoạn $Delta L approx L alpha_0^2 slash 2$ — vô cùng bé bậc hai, nên "thấu kính từ" này rất tốt. *Kiểm tra thứ nguyên:* $m v slash (e B)$ có đơn vị $"kg·m/s" slash ("C·T") = "m"$.
  ],
)

// Ví dụ 2: Manhêtron phẳng (Kalda 164) — xung lượng suy rộng
#vp-question(
  [*(Manhêtron phẳng)* Hai điện cực phẳng song song đặt trong chân không cách nhau $d$; anốt có điện thế cao hơn catốt một lượng $U$. Một electron (khối lượng $m$, điện tích $-e$) rời catốt với vận tốc ban đầu bằng $0$. Người ta đặt thêm từ trường đều $bold(B)$ song song với các bản cực (vuông góc với điện trường). Tìm giá trị nhỏ nhất $B_c$ để electron không tới được anốt.
    #align(center, hinh-magnetron())
  ],
  type: "essay",
  sol: [
    Chọn trục $O x$ dọc bản cực (sang phải), $O y$ từ catốt tới anốt, $bold(B) = -B hat(z)$ (hướng vào trang), gốc tại vị trí xuất phát. Điện trường $bold(E) = -(U slash d) hat(y)$ nên lực điện lên electron $-e bold(E) = (e U slash d) hat(y)$ hướng về anốt.

    *Bước 1 — Phương trình theo $O x$.* Lực từ lên electron:
    $ -e bold(v) times bold(B) = -e (v_x, v_y, 0) times (0, 0, -B) = (e B v_y, thin -e B v_x, thin 0). $
    Thành phần $x$: $m thin d v_x slash d t = e B thin d y slash d t$. Tích phân với $v_x (0) = 0, y(0) = 0$:
    $ m v_x = e B y. quad (1) $
    Đây chính là định luật bảo toàn xung lượng suy rộng $m v_x - q B_z y = "const"$.

    *Bước 2 — Bảo toàn năng lượng.* Lực từ không sinh công, điện trường đều có thế năng tuyến tính:
    $ frac(1, 2) m (v_x^2 + v_y^2) = e U frac(y, d). quad (2) $

    *Bước 3 — Độ cao cực đại.* Tại điểm cao nhất $v_y = 0$; thay (1) vào (2):
    $ frac(1, 2) m (frac(e B y_max, m))^2 = e U frac(y_max, d) quad arrow.r.double quad y_max = frac(2 m U, e B^2 d). $

    *Bước 4 — Điều kiện.* Electron không tới anốt khi $y_max < d$:
    $ B > B_c = frac(1, d) sqrt(frac(2 m U, e)). $

    *Nhận xét:* quỹ đạo thực là cycloid (trường chéo, xuất phát từ nghỉ) với độ cao cực đại $2 r_c$ trong đó $r_c = m E slash (e B^2)$; thay $E = U slash d$ ta được lại đúng $y_max$. Phương pháp xung lượng suy rộng cho kết quả mà không cần biết dạng quỹ đạo, và vẫn áp dụng được khi điện trường không đều (ví dụ manhêtron trụ).
  ],
)

// Ví dụ 3: Lực lên vòng dây đặt trên nam châm (MIT 8.9.4)
#vp-question(
  [Một nam châm thẳng đặt thẳng đứng, cực bắc hướng lên. Phía trên, trên trục của nam châm, có một vòng dây tròn bán kính $r$ nằm ngang mang dòng điện $I$ chạy *cùng chiều kim đồng hồ khi nhìn từ trên xuống*. Tại vị trí các điểm của vòng dây, từ trường của nam châm có độ lớn $B$ và hợp với phương thẳng đứng góc $theta$. Tìm lực từ tổng hợp tác dụng lên vòng dây. Lực này hút hay đẩy?
    #align(center, hinh-vong-tren-nam-cham())
  ],
  type: "essay",
  sol: [
    Dùng hệ tọa độ trụ $(hat(r), hat(phi), hat(z))$ với $hat(z)$ hướng lên dọc trục, $hat(r) times hat(phi) = hat(z)$. Dòng điện chạy cùng chiều kim đồng hồ nhìn từ trên, tức theo chiều $-hat(phi)$: $I d bold(s) = -I d s thin hat(phi)$. Từ trường tại vòng dây (đi ra từ cực N, tỏa ra):
    $ bold(B) = B sin theta thin hat(r) + B cos theta thin hat(z). $

    *Lực lên một phần tử:* dùng $hat(phi) times hat(r) = -hat(z)$ và $hat(phi) times hat(z) = hat(r)$:
    $ d bold(F) = I d bold(s) times bold(B) = -I d s (B sin theta thin hat(phi) times hat(r) + B cos theta thin hat(phi) times hat(z)) = I B d s (sin theta thin hat(z) - cos theta thin hat(r)). $

    *Tổng hợp:* thành phần $hat(r)$ của hai phần tử đối xứng qua trục triệt tiêu nhau (Hình), chỉ còn thành phần $hat(z)$:
    $ bold(F) = I B sin theta integral.cont d s thin hat(z) = 2 pi r I B sin theta thin hat(z). $
    Lực hướng lên, tức *vòng dây bị đẩy ra xa nam châm*.

    *Kiểm tra bằng lưỡng cực từ:* dòng chạy cùng chiều kim đồng hồ nhìn từ trên nên mômen từ của vòng $bold(mu)$ hướng xuống, ngược chiều với mômen của nam châm (cực N hướng lên) — hai lưỡng cực ngược chiều thì đẩy nhau. Định lượng: $F_z = mu_z thin d B_z slash d z$ với $mu_z = -I pi r^2$ và $d B_z slash d z < 0$ (trường yếu dần khi lên cao) cho $F_z > 0$, phù hợp.
  ],
)

// Ví dụ 4: Dây hình kẹp tóc (MIT 9.11.4)
#vp-question(
  [Một dây dẫn dài vô hạn được uốn thành hình "kẹp tóc": hai nửa đường thẳng song song cách nhau $2 r$ nối với nhau bằng một nửa đường tròn bán kính $r$. Dòng điện $I$ chạy trong dây. Tìm cảm ứng từ tại tâm $P$ của nửa đường tròn.
    #align(center, hinh-kep-toc())
  ],
  type: "essay",
  sol: [
    Chia dây thành ba phần: hai nửa đường thẳng và nửa đường tròn.

    *Nửa đường thẳng dưới:* đi từ $-infinity$ tới chân đường vuông góc hạ từ $P$. Dùng công thức đoạn dây $B = frac(mu_0 I, 4 pi a) (cos theta_1 + cos theta_2)$ với $a = r$, $theta_1 = 0$ (đầu ở vô cùng) và $theta_2 = 90 degree$ (đầu ở ngay dưới $P$):
    $ B_1 = frac(mu_0 I, 4 pi r) (1 + 0) = frac(mu_0 I, 4 pi r). $
    Chiều: dòng chạy sang phải, $P$ ở phía trên, $hat(x) times hat(y) = hat(z)$ — hướng *ra khỏi trang*.

    *Nửa đường tròn:* mọi phần tử $d bold(s)$ vuông góc với bán kính nối tới $P$, nên
    $ B_2 = frac(mu_0 I, 4 pi) integral_0^pi frac(r d phi, r^2) = frac(mu_0 I, 4 r). $
    Dòng đi ngược chiều kim đồng hồ quanh $P$ nên $bold(B)_2$ cũng hướng ra khỏi trang.

    *Nửa đường thẳng trên:* đối xứng với nửa dưới, dòng chạy sang trái, $P$ ở phía dưới: $(-hat(x)) times (-hat(y)) = hat(z)$, cũng ra khỏi trang, $B_3 = B_1$.

    *Tổng hợp* (ba vectơ cùng chiều):
    $ B = 2 frac(mu_0 I, 4 pi r) + frac(mu_0 I, 4 r) = frac(mu_0 I, 4 pi r) (2 + pi), quad "hướng ra khỏi trang." $
    *Kiểm tra:* hai nửa đường thẳng cùng đóng góp $mu_0 I slash (2 pi r)$ — đúng bằng một dây vô hạn; nửa vòng đóng góp một nửa của vòng tròn $mu_0 I slash (2 r)$.
  ],
)

// Ví dụ 5: Vỏ cầu tích điện quay (Zhou E3 Problem 17, Kalda 125)
#vp-question(
  [Một vỏ cầu mỏng bán kính $R$ tích điện đều với mật độ điện mặt $sigma > 0$ quay đều với tốc độ góc $omega$ quanh một đường kính. \
    a) Tìm cảm ứng từ tại tâm vỏ cầu. \
    b) Tìm mômen từ của vỏ cầu; biểu diễn theo điện tích tổng $Q$.
    #align(center, hinh-vo-cau-quay())
  ],
  type: "essay",
  sol: [
    *Chia vỏ cầu thành các đới cầu* giới hạn bởi hai góc cực $theta$ và $theta + d theta$ (tính từ trục quay). Đới có bán kính $a = R sin theta$, cao độ $z = R cos theta$ so với tâm, diện tích $d S = 2 pi R sin theta dot R d theta$.

    Điện tích $d q = sigma d S$ quay với chu kì $2 pi slash omega$ tạo dòng điện
    $ d I = frac(d q, 2 pi slash omega) = sigma omega R^2 sin theta thin d theta. $

    a) Từ trường do vòng dòng $d I$ gây ra tại điểm trên trục cách tâm vòng $z$:
    $ d B = frac(mu_0 d I thin a^2, 2 (a^2 + z^2)^(3 slash 2)) = frac(mu_0 d I sin^2 theta, 2 R) $
    vì $a^2 + z^2 = R^2$. Tích phân với $integral_0^pi sin^3 theta thin d theta = 4 slash 3$:
    $ B_O = frac(mu_0 sigma omega R, 2) integral_0^pi sin^3 theta thin d theta = frac(2, 3) mu_0 sigma omega R, $
    hướng dọc trục quay theo quy tắc nắm tay phải (cùng chiều $bold(omega)$).

    b) Mômen từ của đới: $d mu = d I dot pi a^2 = pi sigma omega R^4 sin^3 theta thin d theta$, nên
    $ mu = pi sigma omega R^4 dot frac(4, 3) = frac(4 pi, 3) sigma omega R^4 = frac(Q omega R^2, 3) quad (Q = 4 pi R^2 sigma). $

    *Nhận xét:* có thể chứng minh từ trường bên trong vỏ cầu đều, bằng $B_O$, còn bên ngoài đúng là trường của lưỡng cực $bold(mu)$. *Kiểm tra:* tỉ số $mu slash L$ với $L = frac(2, 3) M R^2 omega$ (nếu khối lượng phân bố đều trên vỏ) là $Q slash (2 M)$ — đúng tỉ số từ hồi chuyển cổ điển.
  ],
)

// Ví dụ 6: Khoang trụ lệch tâm (Kalda 123, Zhou E3 Problem 25)
#vp-question(
  [Một dây dẫn hình trụ dài vô hạn bán kính $R$ có một khoang rỗng hình trụ bán kính $r$, trục song song với trục dây và cách trục dây một khoảng $d$ ($d + r < R$). Dòng điện $I$ phân bố đều trên tiết diện phần kim loại. Chứng minh từ trường trong khoang là đều và tính độ lớn của nó (xem Hình 5).],
  type: "essay",
  sol: [
    Mật độ dòng điện trong phần kim loại:
    $ J = frac(I, pi (R^2 - r^2)). $

    *Bước 1 — Trụ đặc.* Với trụ đặc mang mật độ dòng đều $bold(J)$ (dọc trục), định luật Ampère trên đường tròn bán kính $rho$ đồng trục cho $B dot 2 pi rho = mu_0 J pi rho^2$, tức $B = mu_0 J rho slash 2$, có phương tiếp tuyến. Dạng vectơ:
    $ bold(B) = frac(mu_0, 2) bold(J) times bold(rho), $
    với $bold(rho)$ là vectơ từ trục tới điểm khảo sát, vuông góc với trục.

    *Bước 2 — Chồng chất.* Dây có khoang $equiv$ trụ đặc bán kính $R$ mang $+bold(J)$ (tâm $O$) chồng lên trụ đặc bán kính $r$ mang $-bold(J)$ (tâm $O'$). Tại điểm $P$ trong khoang, gọi $bold(r)_1 = arrow(O P)$, $bold(r)_2 = arrow(O' P)$:
    $ bold(B)_P = frac(mu_0, 2) bold(J) times bold(r)_1 + frac(mu_0, 2) (-bold(J)) times bold(r)_2 = frac(mu_0, 2) bold(J) times (bold(r)_1 - bold(r)_2) = frac(mu_0, 2) bold(J) times bold(d), $
    với $bold(d) = arrow(O O')$ là vectơ hằng.

    *Kết luận:* $bold(B)$ trong khoang *đều* (không phụ thuộc vị trí $P$), vuông góc với $O O'$, có độ lớn
    $ B = frac(mu_0 J d, 2) = frac(mu_0 I d, 2 pi (R^2 - r^2)). $
    *Kiểm tra:* $d -> 0$ (khoang đồng trục) cho $B = 0$ đúng như định luật Ampère đối với vòng nằm trong khoang không bao dòng điện nào.
  ],
)

// Ví dụ 7: Từ trường ở đầu ống dây nửa vô hạn (Kalda 122, Zhou E3 Problem 23)
#vp-question(
  [Một ống dây rất dài (coi như nửa vô hạn), bán kính $a$, có $n$ vòng trên một mét, dòng điện $I$. \
    a) Tìm thành phần dọc trục của cảm ứng từ tại mọi điểm trên mặt đầu ống dây (bên trong tiết diện). \
    b) So sánh từ thông qua mặt đầu với từ thông qua tiết diện ở sâu bên trong ống dây. \
    c) Kiểm tra lại kết quả trên trục bằng công thức của ống dây hữu hạn.
    #align(center, hinh-ong-day-nua())
  ],
  type: "essay",
  sol: [
    a) *Ghép thêm nửa còn lại.* Ghép ống dây đã cho (nửa trái) với một ống dây nửa vô hạn giống hệt (nửa phải) tại mặt đầu, ta được ống dây vô hạn, trong đó $B_z = mu_0 n I$ ở mọi điểm bên trong và $B_r = 0$.

    *Đối xứng gương.* Xét phép đối xứng qua mặt phẳng ghép. Dòng điện trong các vòng dây nằm song song với mặt phẳng này nên được giữ nguyên, nửa trái biến thành nửa phải. Từ trường là *vectơ trục*: qua phép đối xứng gương, thành phần vuông góc với gương ($B_z$) giữ nguyên còn thành phần song song với gương ($B_r$) đổi dấu. Do đó tại mọi điểm $P$ trên mặt ghép:
    $ B_z^("trái") (P) = B_z^("phải") (P), quad B_r^("trái") (P) = -B_r^("phải") (P). $
    Cộng lại phải ra trường của ống vô hạn: $2 B_z^("trái") = mu_0 n I$, nên ở mặt đầu
    $ B_z = frac(mu_0 n I, 2) $
    tại *mọi* điểm của mặt đầu (không chỉ trên trục); còn thành phần $B_r$ thì khác không (đường sức loe ra) nhưng triệt tiêu khi ghép.

    b) Từ thông qua mặt đầu: $Phi_("đầu") = frac(mu_0 n I, 2) pi a^2 = frac(1, 2) Phi_("trong")$. Một nửa số đường sức đã thoát ra qua *thành bên* trước khi tới mặt đầu — khác với hình vẽ đơn giản trong nhiều sách nhập môn.

    c) Ống dây hữu hạn chiều dài $l$, trên trục tại tọa độ $z$ (gốc ở giữa ống):
    $ B_z = frac(mu_0 n I, 2) [frac(l slash 2 - z, sqrt((z - l slash 2)^2 + a^2)) + frac(l slash 2 + z, sqrt((z + l slash 2)^2 + a^2))]. $
    Tại đầu ống $z = l slash 2$ với $l >> a$: số hạng đầu bằng $0$, số hạng sau $approx 1$, nên $B_z approx mu_0 n I slash 2$ — phù hợp.
  ],
)

// Ví dụ 8: Điện lượng và xung lực lên khung đặt cạnh dây thẳng (HSG Việt Nam)
#vp-question(
  [Một dây dẫn thẳng dài vô hạn mang dòng điện $I_0$ nằm trong mặt phẳng của một khung dây hình chữ nhật cố định có điện trở $R$, các cạnh $a$ (vuông góc với dây) và $b$ (song song với dây); cạnh gần dây cách dây khoảng $d$. Bỏ qua độ tự cảm của khung. \
    a) Tính từ thông qua khung. \
    b) Tính điện lượng chạy qua khung khi dòng điện trong dây giảm từ $I_0$ về $0$. \
    c) Cho dòng điện giảm tuyến tính về $0$ trong thời gian $T$. Tìm xung lượng của lực từ tác dụng lên khung trong quá trình đó. Kết quả có phụ thuộc $T$ và quy luật giảm của dòng điện không?
    #align(center, hinh-day-khung())
  ],
  type: "essay",
  sol: [
    a) Từ trường của dây tại khoảng cách $x$: $B = mu_0 I slash (2 pi x)$, vuông góc mặt khung. Chia khung thành các dải song song với dây, rộng $d x$, diện tích $b thin d x$:
    $ Phi = integral_d^(d + a) frac(mu_0 I, 2 pi x) b thin d x = frac(mu_0 I b, 2 pi) ln frac(d + a, d) equiv k_1 I, quad k_1 = frac(mu_0 b, 2 pi) ln frac(d + a, d). $

    b) Điện lượng chỉ phụ thuộc độ biến thiên từ thông:
    $ q = frac(|Delta Phi|, R) = frac(mu_0 I_0 b, 2 pi R) ln frac(d + a, d). $

    c) *Chiều dòng cảm ứng:* từ thông giảm nên dòng cảm ứng $i$ tạo từ trường cùng chiều từ trường của dây, tức trên cạnh gần dây $i$ chạy *cùng chiều* $I$ (hút), trên cạnh xa $i$ ngược chiều $I$ (đẩy, yếu hơn). Lực lên hai cạnh vuông góc với dây triệt tiêu nhau. Hợp lực hướng về phía dây:
    $ F = i b [frac(mu_0 I, 2 pi d) - frac(mu_0 I, 2 pi (d + a))] = k_2 thin i I, quad k_2 = frac(mu_0 b a, 2 pi d (d + a)). $

    *Xung lượng với quy luật bất kì:* $i = -frac(1, R) frac(d Phi, d t) = -frac(k_1, R) frac(d I, d t)$, nên
    $ X = integral F thin d t = -frac(k_1 k_2, R) integral_(I_0)^0 I thin d I = frac(k_1 k_2 I_0^2, 2 R). $
    Thay $k_1, k_2$:
    $ X = frac(mu_0^2 I_0^2 a b^2, 8 pi^2 R thin d (d + a)) ln frac(d + a, d), quad "hướng về phía dây." $

    *Kiểm tra với giảm tuyến tính:* $I = I_0 (1 - t slash T)$, $i = k_1 I_0 slash (R T)$ không đổi, $integral_0^T I thin d t = I_0 T slash 2$, nên $X = k_2 dot frac(k_1 I_0, R T) dot frac(I_0 T, 2) = frac(k_1 k_2 I_0^2, 2 R)$ — trùng khớp. *Xung lượng không phụ thuộc $T$ và không phụ thuộc quy luật giảm* của dòng điện, giống như điện lượng ở câu b.
  ],
)

// Ví dụ 9: Súng điện từ dùng tụ điện (Kalda 136)
#vp-question(
  [*(Súng điện từ)* Hai thanh ray kim loại song song nằm ngang, dài vô hạn, cách nhau $ell$, điện trở không đáng kể, nối với tụ điện điện dung $C$ đã được tích điện tới hiệu điện thế $U_0$. Một thanh dẫn khối lượng $m$ đặt vuông góc trên hai ray, ban đầu đứng yên. Hệ đặt trong từ trường đều thẳng đứng $B$. Bỏ qua ma sát; mạch có điện trở nhỏ nhưng khác không. \
    a) Tìm tốc độ cực đại của thanh. \
    b) Tìm hiệu suất cực đại có thể đạt được (tỉ số giữa động năng cuối của thanh và năng lượng ban đầu của tụ) khi thay đổi $B$.
    #align(center, hinh-sung-tu())
  ],
  type: "essay",
  sol: [
    a) Tụ phóng điện qua thanh, lực từ $B i ell$ đẩy thanh đi; thanh chuyển động sinh suất điện động $B ell v$ chống lại hiệu điện thế của tụ. Dòng tắt khi $u_C = B ell v$, lúc đó tốc độ cực đại.

    *Định lí xung lượng:* $m thin d v slash d t = B ell i = -B ell thin d Q slash d t$ ($Q$ là điện tích của tụ), tích phân:
    $ m v = B ell (Q_0 - Q), quad Q_0 = C U_0. $
    Điều kiện cuối: $Q slash C = B ell v$. Giải hệ:
    $ m v = B ell (C U_0 - C B ell v) quad arrow.r.double quad v_max = frac(B ell C U_0, m + C B^2 ell^2). $
    Kết quả không phụ thuộc điện trở của mạch (điện trở chỉ quyết định thời gian).

    b) Hiệu suất:
    $ eta = frac(m v_max^2 slash 2, C U_0^2 slash 2) = frac(m C B^2 ell^2, (m + C B^2 ell^2)^2) = frac(m x, (m + x)^2), quad x = C B^2 ell^2. $
    Theo bất đẳng thức Cô-si $(m + x)^2 >= 4 m x$, nên $eta <= 1 slash 4$, dấu bằng khi $C B^2 ell^2 = m$.

    *Phân tích năng lượng tại tối ưu:* $Q = C B ell v_max = C U_0 slash 2$, tụ còn giữ $1 slash 4$ năng lượng ban đầu; thanh nhận $1 slash 4$; *một nửa* năng lượng đã tỏa thành nhiệt — điều tất yếu khi nạp/phóng điện qua điện trở, dù điện trở nhỏ bao nhiêu. Hiệu suất cực đại là $25%$.
  ],
)

// Ví dụ 10: Vòng tích điện quay khi tắt từ trường (Kalda 137)
#vp-question(
  [Một vòng điện môi mảnh bán kính $R$, khối lượng $m$, tích điện đều $Q$, được gắn bằng các nan hoa nhẹ vào một trục quay không ma sát trùng với trục của vòng. Ban đầu vòng đứng yên trong từ trường đều $B$ song song với trục. Sau đó từ trường được tắt dần về $0$. Tìm tốc độ góc cuối cùng của vòng và chiều quay (xem Hình 8).],
  type: "essay",
  sol: [
    Khi $B$ giảm, điện trường xoáy xuất hiện. Theo định luật Faraday trên đường tròn bán kính $R$ trùng với vòng:
    $ E dot 2 pi R = -frac(d Phi, d t) = -pi R^2 frac(d B, d t) quad arrow.r.double quad E = -frac(R, 2) frac(d B, d t). $
    Điện trường xoáy tiếp tuyến với vòng và có cùng độ lớn tại mọi điểm, nên tổng lực tác dụng lên các điện tích trên vòng có mômen đối với trục
    $ M = Q E R = -frac(Q R^2, 2) frac(d B, d t). $

    *Định luật II Newton cho chuyển động quay* ($I_("qt") = m R^2$):
    $ m R^2 frac(d omega, d t) = -frac(Q R^2, 2) frac(d B, d t) quad arrow.r.double quad m R^2 omega = frac(Q R^2, 2) (B - 0). $
    $ omega = frac(Q B, 2 m). $
    Kết quả không phụ thuộc bán kính vòng và quy luật giảm của $B$.

    *Chiều quay:* theo định luật Lenz, điện trường xoáy đẩy điện tích dương sao cho dòng điện tạo ra từ trường cùng chiều $bold(B)$ (chống lại sự giảm từ thông), tức vòng quay theo chiều mà mômen từ của nó cùng hướng $bold(B)$ ban đầu (với $Q > 0$: quay ngược chiều kim đồng hồ khi nhìn từ phía mũi vectơ $bold(B)$).

    *Nhận xét:* mômen động lượng ban đầu của vòng bằng $0$, cuối cùng khác $0$ — mômen động lượng được "lưu trữ" trong điện từ trường lúc đầu (nghịch lí đĩa Feynman). Tương đương: $Delta L = Q |Delta Phi| slash (2 pi)$.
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
#vp-instructions(reset: true)[Vận dụng linh hoạt các phương pháp ở Phần I để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển HSG Quốc gia). Luôn kiểm tra thứ nguyên, chiều theo định luật Lenz và bảo toàn năng lượng cho mọi kết quả.]

// Bài 1
#vp-question(
  [Một proton (khối lượng $m$, điện tích $e$) bay với vận tốc $v$ vuông góc với biên của một dải từ trường đều có bề rộng $d$; cảm ứng từ $B$ song song với biên và vuông góc với $bold(v)$. \
    a) Tìm điều kiện của $v$ để proton đi qua được dải từ trường. \
    b) Khi điều kiện đó thỏa mãn, tìm góc lệch $alpha$ của proton khi ra khỏi dải và thời gian nó chuyển động trong dải. \
    c) Nếu điều kiện không thỏa mãn, proton ra khỏi dải ở đâu, sau thời gian bao lâu?
    #align(center, hinh-dai-tu-truong())
  ],
  type: "essay",
  sol: [
    Trong dải, proton chuyển động tròn đều bán kính $r = m v slash (e B)$; tâm quỹ đạo nằm trên biên vào (vì vận tốc ban đầu vuông góc với biên).

    a) Proton đi qua dải khi đường tròn quỹ đạo cắt biên ra, tức $r > d$:
    $ v > frac(e B d, m). $

    b) Góc lệch bằng góc ở tâm quét được: $sin alpha = d slash r$, nên
    $ alpha = arcsin frac(e B d, m v), quad t = frac(alpha, omega) = frac(m, e B) arcsin frac(e B d, m v). $

    c) Nếu $v <= e B d slash m$: proton đi nửa vòng tròn và quay trở lại biên vào tại điểm cách điểm vào $2 r = 2 m v slash (e B)$, vận tốc ngược chiều ban đầu, sau thời gian $t = pi m slash (e B)$ (không phụ thuộc $v$).
  ],
)

// Bài 2
#vp-question(
  [*(Hiệu ứng Hall)* Một tấm kim loại mỏng có bề rộng $w$, bề dày $h$, mang dòng điện $I$ dọc theo chiều dài, đặt trong từ trường đều $B$ vuông góc với mặt tấm. Hạt tải điện có điện tích $q$, mật độ $n$. \
    a) Chứng minh giữa hai mép tấm xuất hiện hiệu điện thế $U_H = frac(I B, n q h)$. Dấu của $U_H$ cho biết điều gì? \
    b) Áp dụng số với tấm đồng: $n = 8,5 dot 10^28 thin "m"^(-3)$, $I = 10 thin "A"$, $B = 1,0 thin "T"$, $h = 0,10 thin "mm"$.],
  type: "essay",
  sol: [
    a) Hạt tải trôi với vận tốc $v_d$ dọc tấm chịu lực từ $q v_d B$ ngang tấm, bị dồn về một mép, tạo ra điện trường Hall $E_H$ ngang tấm. Ở trạng thái dừng, lực điện cân bằng lực từ:
    $ q E_H = q v_d B quad arrow.r.double quad E_H = v_d B. $
    Cường độ dòng điện $I = n q v_d S = n q v_d w h$, nên $v_d = I slash (n q w h)$. Hiệu điện thế giữa hai mép:
    $ U_H = E_H w = frac(I B, n q h). $
    Hạt tải dương hay âm đều bị lực từ dồn về *cùng một mép* (vì cả $q$ và $bold(v)_d$ cùng đổi dấu), nhưng điện tích tích tụ ở mép đó trái dấu nhau, nên *dấu của $U_H$ cho biết dấu của hạt tải điện*; độ lớn cho biết mật độ $n$. Đây là nguyên lí của cảm biến Hall đo từ trường.

    b) $U_H = frac(10 dot 1, "8,5" dot 10^28 dot "1,6" dot 10^(-19) dot 10^(-4)) approx 7,4 dot 10^(-6) thin "V" = 7,4 thin mu"V"$. Rất nhỏ vì mật độ electron trong kim loại rất lớn; cảm biến Hall thực tế dùng bán dẫn (mật độ $n$ nhỏ hơn hàng triệu lần).
  ],
)

// Bài 3
#vp-question(
  [Một thanh hình trụ khối lượng $m$, bán kính $R$ đặt trên hai ray nằm ngang song song cách nhau $ell$, dài $a$. Thanh mang dòng điện $I$ và lăn không trượt trên hai ray. Hệ đặt trong từ trường đều $B$ thẳng đứng (vuông góc mặt phẳng hai ray). Ban đầu thanh đứng yên ở đầu ray. Tìm tốc độ của thanh khi rời ray.
    #align(center, hinh-thanh-lan())
  ],
  type: "essay",
  sol: [
    Lực từ lên thanh: $bold(F) = I bold(ell) times bold(B)$, độ lớn $I ell B$, hướng dọc ray (với chiều dòng điện như hình: $(-hat(y)) times (-hat(z)) = hat(x)$, sang phải). Lực này không đổi.

    Công của lực từ khi thanh đi hết chiều dài ray: $W = I ell B a$. (Lực ma sát nghỉ ở điểm tiếp xúc không sinh công vì lăn không trượt.)

    Động năng của thanh gồm tịnh tiến và quay, với $I_("qt") = m R^2 slash 2$ và $omega = v slash R$:
    $ W_d = frac(1, 2) m v^2 + frac(1, 2) frac(m R^2, 2) frac(v^2, R^2) = frac(3, 4) m v^2. $
    Định lí động năng: $I ell B a = frac(3, 4) m v^2$, nên
    $ v = sqrt(frac(4 I ell B a, 3 m)). $
    (Bỏ qua suất điện động cảm ứng do thanh chuyển động — coi nguồn duy trì dòng $I$ không đổi.)
  ],
)

// Bài 4
#vp-question(
  [Một khung dây hình vuông cạnh $ell = 0,10 thin "m"$, khối lượng $m = 50 thin "g"$ phân bố đều, có thể quay không ma sát quanh trục nằm ngang $A A'$ trùng với một cạnh. Từ trường đều $B = 500 thin "G"$ có phương thẳng đứng hướng xuống. Khi khung mang dòng điện $I$, nó cân bằng ở vị trí mặt khung hợp với phương thẳng đứng góc $theta = 20 degree$. Lấy $g = 9,8 thin "m/s"^2$. \
    a) Xác định chiều dòng điện trong cạnh dưới của khung (cạnh song song với trục). \
    b) Tính $I$. \
    c) Xác định lực mà trục tác dụng lên khung. \
    d) Kiểm tra lại câu b bằng công thức mômen lực lên lưỡng cực từ.
    #align(center, hinh-khung-treo())
  ],
  type: "essay",
  sol: [
    Hình vẽ nhìn dọc theo trục $A A'$; cạnh dưới cách trục $ell$ (đo dọc mặt khung).

    a) Lực từ lên hai cạnh bên (vuông góc trục) có phương song song với trục, không gây mômen. Chỉ cạnh dưới (song song trục) chịu lực nằm ngang $I ell B$. Để giữ khung lệch sang phải như hình, lực này phải hướng sang phải: với $bold(B) = -B hat(y)$, cần $hat(z) times (-hat(y)) = hat(x)$, tức *dòng điện trong cạnh dưới hướng ra phía người quan sát* (ra khỏi trang).

    b) *Mômen đối với trục:*
    - Lực từ lên cạnh dưới: cánh tay đòn là khoảng cách thẳng đứng $ell cos theta$: $M_t = I ell B dot ell cos theta$.
    - Trọng lực: mỗi cạnh có khối lượng $m slash 4$; hai cạnh bên có trọng tâm cách trục $ell slash 2$ dọc khung, cạnh dưới cách $ell$; cạnh trên nằm trên trục:
      $ M_g = 2 dot frac(m g, 4) dot frac(ell, 2) sin theta + frac(m g, 4) ell sin theta = frac(m g ell sin theta, 2). $
    Cân bằng: $I ell^2 B cos theta = frac(1, 2) m g ell sin theta$, nên
    $ I = frac(m g tan theta, 2 ell B) = frac("0,05" dot "9,8" dot tan 20 degree, 2 dot "0,10" dot "0,05") approx 18 thin "A". $

    c) Tổng lực từ lên khung kín trong từ trường đều bằng $0$ (lực lên cạnh trên nằm trên trục cân bằng lực lên cạnh dưới). Vậy trục tác dụng lên khung lực *thẳng đứng hướng lên, độ lớn $m g approx 0,49 thin "N"$*.

    d) Mômen từ $mu = I ell^2$ vuông góc mặt khung; mặt khung hợp với phương đứng góc $theta$ nên $bold(mu)$ hợp với $bold(B)$ (thẳng đứng) góc $90 degree plus.minus theta$: $M_t = mu B sin(90 degree plus.minus theta) = I ell^2 B cos theta$ — trùng kết quả trên.
  ],
)

// Bài 5
#vp-question(
  [Một dây dẫn hình trụ dài vô hạn bán kính $R$ mang dòng điện $I$ với mật độ dòng không đều $J = alpha r$ ($r$ là khoảng cách tới trục, $alpha$ là hằng số). \
    a) Biểu diễn $alpha$ theo $I$ và $R$. \
    b) Tìm cảm ứng từ ở mọi điểm, vẽ đồ thị $B(r)$.],
  type: "essay",
  sol: [
    a) Dòng điện qua vành tròn bán kính $r'$, bề rộng $d r'$: $d I = alpha r' dot 2 pi r' d r'$. Toàn bộ:
    $ I = integral_0^R 2 pi alpha r'^2 thin d r' = frac(2 pi alpha R^3, 3) quad arrow.r.double quad alpha = frac(3 I, 2 pi R^3). $

    b) Do đối xứng trụ, $bold(B)$ tiếp tuyến với các đường tròn đồng trục, độ lớn chỉ phụ thuộc $r$. Định luật Ampère trên đường tròn bán kính $r$:
    - $r < R$: $I_("trong") = 2 pi alpha r^3 slash 3$, nên $B dot 2 pi r = mu_0 dot 2 pi alpha r^3 slash 3$:
      $ B = frac(mu_0 alpha r^2, 3) = frac(mu_0 I r^2, 2 pi R^3). $
    - $r >= R$: $B = frac(mu_0 I, 2 pi r)$.
    Đồ thị: parabol $B prop r^2$ từ $0$ tới cực đại $mu_0 I slash (2 pi R)$ tại $r = R$, sau đó giảm theo $1 slash r$; $B(r)$ liên tục tại $r = R$ (không có dòng mặt).
  ],
)

// Bài 6
#vp-question(
  [Bốn dây dẫn thẳng dài vô hạn song song mang dòng điện cùng cường độ $I$, đặt tại bốn đỉnh $A, B, C, D$ của một hình vuông cạnh $a$ (hình vẽ là mặt cắt vuông góc với các dây). Dòng điện trong dây $A$ và $D$ hướng ra khỏi trang, trong dây $B$ và $C$ hướng vào trang. Tìm cảm ứng từ tại tâm $P$ của hình vuông.
    #align(center, hinh-bon-day())
  ],
  type: "essay",
  sol: [
    Mỗi dây cách $P$ một khoảng $a slash sqrt(2)$, gây ra tại $P$ từ trường có độ lớn
    $ B_1 = frac(mu_0 I, 2 pi (a slash sqrt(2))) = frac(mu_0 I, sqrt(2) pi a), $
    vuông góc với đường nối dây với $P$. Đặt gốc tại $P$, trục $x$ sang phải, $y$ lên trên.

    *Dòng ra khỏi trang* tại vị trí $bold(p)$ gây ra tại $P$ từ trường theo hướng $hat(z) times (-hat(bold(p)))$:
    - $D$ (phải – trên): $-hat(bold(p)) = (-1, -1) slash sqrt(2)$, hướng $hat(z) times (-1, -1) prop (1, -1)$.
    - $A$ (phải – dưới): $-hat(bold(p)) prop (-1, 1)$, hướng $prop (-1, -1)$.
    *Dòng vào trang* gây từ trường theo hướng $hat(z) times hat(bold(p))$:
    - $C$ (trái – trên): $hat(bold(p)) prop (-1, 1)$, hướng $prop (-1, -1)$.
    - $B$ (trái – dưới): $hat(bold(p)) prop (-1, -1)$, hướng $prop (1, -1)$.

    Cộng bốn vectơ đơn vị: thành phần $x$ triệt tiêu, thành phần $y$ bằng $-4 slash sqrt(2) = -2 sqrt(2)$. Vậy
    $ B_P = 2 sqrt(2) B_1 = frac(2 mu_0 I, pi a), $
    hướng song song với cạnh $C B$, từ cạnh $C D$ về phía cạnh $B A$. *Kiểm tra trực quan:* cột trái là các dòng vào trang, cột phải là các dòng ra khỏi trang; ở giữa hai cột, mọi đóng góp đều hướng xuống — giống từ trường giữa hai bản của một "ống dây dẹt".
  ],
)

// Bài 7
#vp-question(
  [Hai dây dẫn thẳng dài vô hạn song song cách nhau $2 a$ mang hai dòng điện cùng chiều, cùng cường độ $I$. Xét các điểm $M$ nằm trên mặt phẳng trung trực của đoạn nối hai dây, cách mặt phẳng chứa hai dây một khoảng $z$. \
    a) Tìm độ lớn và hướng của cảm ứng từ tại $M$ theo $z$. \
    b) Tìm $z$ để cảm ứng từ cực đại và giá trị cực đại đó.],
  type: "essay",
  sol: [
    a) Mỗi dây cách $M$ khoảng $sqrt(a^2 + z^2)$, gây từ trường độ lớn $B_1 = frac(mu_0 I, 2 pi sqrt(a^2 + z^2))$, vuông góc với đường nối dây với $M$. Gọi $theta$ là góc giữa đường nối và mặt phẳng chứa hai dây ($sin theta = z slash sqrt(a^2 + z^2)$). Do đối xứng, các thành phần vuông góc với mặt phẳng hai dây triệt tiêu; các thành phần song song với mặt phẳng hai dây (và vuông góc với dây) cộng lại:
    $ B = 2 B_1 sin theta = frac(mu_0 I z, pi (a^2 + z^2)), $
    hướng song song với mặt phẳng chứa hai dây và vuông góc với các dây.

    b) Đạo hàm:
    $ frac(d B, d z) = frac(mu_0 I, pi) frac(a^2 - z^2, (a^2 + z^2)^2) = 0 quad arrow.r.double quad z = a. $
    $ B_max = frac(mu_0 I a, pi dot 2 a^2) = frac(mu_0 I, 2 pi a). $
    *Kiểm tra:* $z = 0$ cho $B = 0$ (hai dòng cùng chiều triệt tiêu ở trung điểm); $z >> a$ cho $B approx mu_0 (2 I) slash (2 pi z)$ — như một dây mang dòng $2 I$.
  ],
)

// Bài 8
#vp-question(
  [*(Theo IPhO 1996)* Hai dây dẫn thẳng dài $C_+$ và $C_-$ cách điện với nhau, mang dòng điện $I$ theo hai chiều ngược nhau (song song với trục $z$). Mặt cắt của mỗi dây là phần còn lại của một hình tròn đường kính $D$ sau khi bỏ đi phần chung với hình tròn kia; tâm hai hình tròn cách nhau $D slash 2$. Phần chung (hình thấu kính) là chân không. Dòng điện phân bố đều trên mặt cắt mỗi dây. Tìm từ trường trong vùng chân không giữa hai dây.
    #align(center, hinh-luoi-liem())
  ],
  type: "essay",
  sol: [
    *Mật độ dòng điện.* Hai hình tròn bán kính $rho = D slash 2$, tâm cách nhau $s = rho$. Diện tích phần chung (thấu kính):
    $ S_("chung") = 2 rho^2 arccos frac(s, 2 rho) - frac(s, 2) sqrt(4 rho^2 - s^2) = rho^2 (frac(2 pi, 3) - frac(sqrt(3), 2)). $
    Diện tích mặt cắt mỗi dây (hình lưỡi liềm):
    $ S = pi rho^2 - S_("chung") = rho^2 (frac(pi, 3) + frac(sqrt(3), 2)) = frac(D^2 (2 pi + 3 sqrt(3)), 24), quad J = frac(I, S). $

    *Chồng chất.* $C_+ equiv$ trụ đặc tâm $O_1$ mang $+bold(J)$ trừ phần thấu kính; $C_- equiv$ trụ đặc tâm $O_2$ mang $-bold(J)$ trừ phần thấu kính. Phần thấu kính trong hai trụ mang $+bold(J)$ và $-bold(J)$, triệt tiêu nhau đúng như chân không. Vậy có thể coi hệ là hai trụ đặc *đầy đủ* mang $plus.minus bold(J)$. Trong vùng chung:
    $ bold(B) = frac(mu_0, 2) bold(J) times arrow(O_1 P) + frac(mu_0, 2) (-bold(J)) times arrow(O_2 P) = frac(mu_0, 2) bold(J) times arrow(O_1 O_2). $

    *Kết quả:* từ trường đều, vuông góc với đường nối hai tâm, độ lớn
    $ B = frac(mu_0 J, 2) frac(D, 2) = frac(mu_0 I D, 4 S) = frac(6 mu_0 I, (2 pi + 3 sqrt(3)) D) approx 0,52 frac(mu_0 I, D). $
  ],
)

// Bài 9
#vp-question(
  [Một dây dẫn thẳng dài vô hạn mang dòng điện $I$ đặt song song và cách mặt phẳng của một khối siêu dẫn rộng vô hạn một khoảng $h$. Biết từ trường không thể đi vào trong siêu dẫn. Tìm lực tác dụng lên một đơn vị chiều dài của dây.],
  type: "essay",
  sol: [
    Vì từ trường không đi vào siêu dẫn và $integral.surf bold(B) dot d bold(S) = 0$, thành phần pháp tuyến của $bold(B)$ trên mặt siêu dẫn phải bằng $0$: đường sức "trượt" dọc theo mặt.

    *Phương pháp ảnh:* đặt một dòng ảnh $-I$ (ngược chiều) tại vị trí đối xứng với dây qua mặt phẳng, cách dây $2 h$. Trên mặt phẳng, từ trường của dòng thật và dòng ảnh có các thành phần pháp tuyến triệt tiêu nhau (thành phần tiếp tuyến cộng lại), thỏa mãn điều kiện biên. Do tính duy nhất của nghiệm, trường phía trên mặt siêu dẫn đúng bằng trường của hai dòng điện này.

    Lực lên dây bằng lực do dòng ảnh tác dụng (dòng ngược chiều, đẩy nhau):
    $ frac(F, ell) = frac(mu_0 I^2, 2 pi (2 h)) = frac(mu_0 I^2, 4 pi h), quad "hướng ra xa mặt siêu dẫn." $
    Đây là nguyên lí của hiện tượng nâng từ (tàu đệm từ siêu dẫn).
  ],
)

// Bài 10
#vp-question(
  [Một khung dây hình chữ nhật có các cạnh $l$ (song song với dây dẫn) và $w$, điện trở $R$, chuyển động tịnh tiến với vận tốc không đổi $v$ ra xa một dây dẫn thẳng dài vô hạn mang dòng điện $I$; khung và dây cùng nằm trong một mặt phẳng, $bold(v)$ vuông góc với dây. \
    a) Tìm cường độ dòng điện cảm ứng trong khung khi cạnh gần dây cách dây khoảng $r$. \
    b) Tìm lực cần tác dụng lên khung để duy trì vận tốc $v$ và kiểm tra bảo toàn năng lượng.],
  type: "essay",
  sol: [
    a) *Cách 1 — Định luật Faraday.* Từ thông qua khung khi cạnh gần cách dây $r$:
    $ Phi = frac(mu_0 I l, 2 pi) ln frac(r + w, r), quad emf = -frac(d Phi, d t) = -frac(mu_0 I l, 2 pi) (frac(1, r + w) - frac(1, r)) frac(d r, d t) = frac(mu_0 I l, 2 pi) frac(w v, r (r + w)). $
    *Cách 2 — Suất điện động động.* Chỉ hai cạnh song song với dây sinh suất điện động; chúng ngược chiều nhau trong mạch:
    $ emf = v l [B(r) - B(r + w)] = v l frac(mu_0 I, 2 pi) (frac(1, r) - frac(1, r + w)) = frac(mu_0 I l w v, 2 pi r (r + w)). $
    Dòng cảm ứng:
    $ i = frac(emf, R) = frac(mu_0 I l w v, 2 pi R thin r (r + w)). $

    b) Lực từ lên hai cạnh song song với dây (hai cạnh còn lại chịu lực triệt tiêu nhau) có hợp lực hướng về phía dây (cản trở chuyển động ra xa — đúng định luật Lenz):
    $ F = i l [B(r) - B(r + w)] = i l frac(mu_0 I w, 2 pi r (r + w)) = frac(mu_0^2 I^2 l^2 w^2 v, 4 pi^2 R thin r^2 (r + w)^2). $
    Lực kéo cần thiết có cùng độ lớn, hướng ra xa dây. Kiểm tra: $F v = frac(mu_0^2 I^2 l^2 w^2 v^2, 4 pi^2 R thin r^2 (r + w)^2) = i^2 R$ — công suất của lực kéo bằng công suất tỏa nhiệt.
  ],
)

// Bài 11
#vp-question(
  [*(Động cơ thanh quay)* Một vòng dây dẫn tròn tâm $C$, bán kính $l$ nằm ngang cố định trong từ trường đều thẳng đứng $B$. Thanh kim loại $C D$ dài $l$, khối lượng $m$ quay được quanh trục thẳng đứng qua $C$, đầu $D$ trượt trên vòng tròn. Nguồn điện có suất điện động $emf$ nối giữa tâm $C$ và điểm $A$ trên vòng qua điện trở $R$. Ma sát tác dụng lên thanh có mômen cản $M_c = k omega$ ($k$ là hằng số). Bỏ qua điện trở của nguồn, thanh, vòng dây và các chỗ tiếp xúc. Chọn $t = 0$ lúc nối nguồn, khi đó thanh đứng yên. Tìm biểu thức tốc độ góc $omega(t)$ của thanh.
    #align(center, hinh-dong-co-thanh())
  ],
  type: "essay",
  sol: [
    *Suất điện động phản điện.* Khi thanh quay với tốc độ góc $omega$, phần tử $d r$ cách $C$ khoảng $r$ có vận tốc $omega r$, suất điện động trên thanh:
    $ emf_c = integral_0^l B omega r thin d r = frac(1, 2) B omega l^2. $
    Suất điện động này chống lại nguồn (động cơ), dòng điện trong mạch:
    $ i = frac(emf - B omega l^2 slash 2, R). $

    *Mômen lực từ lên thanh:* lực lên phần tử $d r$ là $i B d r$, cánh tay đòn $r$:
    $ M_t = integral_0^l i B r thin d r = frac(1, 2) i B l^2. $

    *Phương trình động lực học* với $I_("qt") = m l^2 slash 3$, đặt $beta = B l^2 slash 2$:
    $ frac(m l^2, 3) frac(d omega, d t) = beta frac(emf - beta omega, R) - k omega = frac(beta emf, R) - (frac(beta^2, R) + k) omega. $
    Nghiệm với $omega(0) = 0$:
    $ omega(t) = omega_infinity (1 - e^(-t slash tau)), $
    $ omega_infinity = frac(beta emf, beta^2 + k R) = frac(2 B l^2 emf, B^2 l^4 + 4 k R), quad tau = frac(m l^2 R slash 3, beta^2 + k R) = frac(4 m l^2 R, 3 (B^2 l^4 + 4 k R)). $
    *Kiểm tra:* $k = 0$ cho $omega_infinity = 2 emf slash (B l^2)$, đúng lúc suất điện động phản điện bằng $emf$ và dòng điện triệt tiêu.
  ],
)

// Bài 12
#vp-question(
  [Một thanh dẫn khối lượng $m$, điện trở $R$ trượt không ma sát xuống dưới trên hai thanh ray dẫn điện song song cách nhau $ell$, mặt phẳng ray nghiêng góc $theta$ so với phương ngang; hai đầu trên của ray nối với nhau bằng dây dẫn điện trở không đáng kể. Hệ đặt trong từ trường đều $B$ hướng thẳng đứng lên trên. Thanh được thả từ nghỉ. \
    a) Tìm cường độ dòng điện trong thanh khi thanh có tốc độ $v$; xác định chiều dòng điện (so với mặt phẳng hình vẽ). \
    b) Tìm tốc độ giới hạn $v_t$ của thanh. \
    c) Khi đã đạt tốc độ giới hạn, chứng minh công suất của trọng lực bằng công suất tỏa nhiệt.
    #align(center, hinh-ray-nghieng())
  ],
  type: "essay",
  sol: [
    a) Vận tốc của thanh dọc mặt nghiêng hợp với $bold(B)$ (thẳng đứng) góc $90 degree - theta$; chỉ thành phần vận tốc vuông góc với $bold(B)$, tức thành phần ngang $v cos theta$, tạo suất điện động (tương đương: hình chiếu ngang của diện tích mạch biến thiên với tốc độ $ell v cos theta$):
    $ emf = B ell v cos theta, quad i = frac(B ell v cos theta, R). $
    *Chiều:* với thanh trượt xuống sang phải như hình, $bold(v) times bold(B) = v B (cos theta thin hat(x) - sin theta thin hat(y)) times hat(y) = v B cos theta thin hat(z)$, nên dòng điện trong thanh *hướng ra khỏi mặt phẳng hình vẽ*.

    b) Lực từ $bold(F) = i bold(ell) times bold(B) = i ell B (hat(z) times hat(y)) = -i ell B hat(x)$: *nằm ngang*, hướng sang trái (về phía đỉnh dốc). Thành phần dọc mặt nghiêng hướng lên dốc là $i ell B cos theta$. Khi đạt tốc độ giới hạn:
    $ m g sin theta = i ell B cos theta = frac(B^2 ell^2 v_t cos^2 theta, R) quad arrow.r.double quad v_t = frac(m g R sin theta, B^2 ell^2 cos^2 theta), quad i = frac(m g tan theta, B ell). $

    c) Công suất trọng lực: $P_g = m g v_t sin theta = frac(m^2 g^2 R sin^2 theta, B^2 ell^2 cos^2 theta)$.
    Công suất tỏa nhiệt: $P_J = i^2 R = frac(m^2 g^2 tan^2 theta, B^2 ell^2) R$ — bằng $P_g$. (Thành phần lực từ vuông góc mặt nghiêng chỉ làm tăng phản lực, không sinh công.)
  ],
)

// Bài 13
#vp-question(
  [Hai thanh ray dẫn điện song song cách nhau $l$ nằm trong mặt phẳng nghiêng góc $alpha$ so với phương ngang. Một thanh dẫn khối lượng $m$ đặt vuông góc trên hai ray, trượt không ma sát. Từ trường đều $B$ vuông góc với mặt phẳng ray. Thanh được thả từ nghỉ; mạch được khép kín ở đầu trên của ray bằng *một* trong các linh kiện sau (bỏ qua điện trở của thanh và ray trong các trường hợp 2 và 3):
    1. Điện trở $R$: mô tả chuyển động, tìm tốc độ cực đại.
    2. Tụ điện điện dung $C$: tìm gia tốc của thanh.
    3. Cuộn cảm thuần độ tự cảm $L$: chứng minh thanh dao động điều hòa, tìm chu kì và biên độ.],
  type: "essay",
  sol: [
    Chọn trục $O x$ dọc ray hướng xuống, gốc tại vị trí thả. Thành phần trọng lực dọc ray $m g sin alpha$; lực từ hãm $B i l$.

    1. *Điện trở:* $i = B l v slash R$; $m dot(v) = m g sin alpha - B^2 l^2 v slash R$. Thanh nhanh dần với gia tốc giảm dần, tiến tới chuyển động đều với
    $ v_max = frac(m g R sin alpha, B^2 l^2), quad v(t) = v_max (1 - e^(-B^2 l^2 t slash (m R))). $

    2. *Tụ điện:* $u_C = B l v$ nên $q = C B l v$, $i = d q slash d t = C B l a$. Định luật II Newton:
    $ m a = m g sin alpha - B l dot C B l a quad arrow.r.double quad a = frac(m g sin alpha, m + C B^2 l^2) = "const". $
    Thanh chuyển động nhanh dần đều, như có khối lượng tăng thêm $C B^2 l^2$.

    3. *Cuộn cảm:* không có điện trở nên $L thin d i slash d t = B l v = B l thin d x slash d t$, với $i(0) = 0, x(0) = 0$: $L i = B l x$. Định luật II Newton:
    $ m dot.double(x) = m g sin alpha - frac(B^2 l^2, L) x. $
    Đây là phương trình dao động điều hòa quanh vị trí cân bằng $x_0 = m g L sin alpha slash (B^2 l^2)$:
    $ x(t) = x_0 (1 - cos omega t), quad omega = frac(B l, sqrt(m L)), quad T = frac(2 pi sqrt(m L), B l), $
    biên độ $A = x_0 = frac(m g L sin alpha, B^2 l^2)$. Năng lượng chuyển hóa qua lại giữa thế năng trọng trường, động năng và năng lượng từ trường $L i^2 slash 2$ của cuộn cảm.
  ],
)

// Bài 14
#vp-question(
  [Một khung dây dẫn hình chữ nhật $A B C D$ khối lượng $m$, cạnh ngang $A B = ell$, cạnh đứng $B C = b$, nằm trong mặt phẳng thẳng đứng. Từ trường đều $B$ vuông góc với mặt khung chỉ tồn tại phía trên một đường biên nằm ngang. Ban đầu khung được giữ đứng yên sao cho chỉ có cạnh $C D$ nằm ngoài từ trường (ngay dưới biên), rồi được thả nhẹ. \
    a) Khung có điện trở $R$, độ tự cảm không đáng kể; $b$ đủ lớn để khung đạt tốc độ giới hạn trước khi ra khỏi từ trường. Tìm tốc độ giới hạn và nhiệt lượng tỏa ra trong khung cho đến khi cạnh $A B$ vừa ra khỏi từ trường. \
    b) Khung làm bằng vật liệu siêu dẫn, có độ tự cảm $L$; giả thiết $b$ đủ lớn để khung không ra khỏi từ trường. Viết phương trình chuyển động của khung (trục $O x$ thẳng đứng hướng xuống, gốc tại vị trí ban đầu).
    #align(center, hinh-khung-roi())
  ],
  type: "essay",
  sol: [
    Khi khung đi xuống được đoạn $x$, phần diện tích khung nằm trong từ trường giảm $ell x$, từ thông giảm với tốc độ $|d Phi slash d t| = B ell v$. Chỉ cạnh $A B$ (nằm trong từ trường) chịu lực từ không cân bằng; theo định luật Lenz lực này hướng *lên*, độ lớn $B i ell$. (Lực lên phần cạnh $A D, B C$ trong từ trường triệt tiêu nhau.)

    a) $i = B ell v slash R$, phương trình $m dot(v) = m g - B^2 ell^2 v slash R$. Tốc độ giới hạn:
    $ v_t = frac(m g R, B^2 ell^2). $
    Từ lúc thả tới lúc $A B$ ra khỏi từ trường, khung đi được quãng đường $b$. Bảo toàn năng lượng:
    $ Q = m g b - frac(1, 2) m v_t^2 = m g b - frac(m^3 g^2 R^2, 2 B^4 ell^4). $

    b) *Khung siêu dẫn:* tổng suất điện động trong mạch bằng $0$, từ thông toàn phần được bảo toàn: từ thông ngoài giảm $B ell x$ thì $L i$ phải tăng đúng bằng lượng đó:
    $ L i = B ell x quad arrow.r.double quad i = frac(B ell x, L). $
    Phương trình chuyển động:
    $ m dot.double(x) = m g - B i ell = m g - frac(B^2 ell^2, L) x. $
    Với $x(0) = 0, dot(x)(0) = 0$:
    $ x(t) = frac(m g L, B^2 ell^2) (1 - cos omega t), quad omega = frac(B ell, sqrt(m L)). $
    Khung dao động điều hòa quanh vị trí cân bằng $x_0 = m g L slash (B^2 ell^2)$ với biên độ $x_0$; điều kiện khung không ra khỏi từ trường là $2 x_0 < b$.
  ],
)

// Bài 15
#vp-question(
  [*(Điều kiện betatron)* Trong máy gia tốc betatron, electron (điện tích $-e$) chuyển động trên quỹ đạo tròn bán kính $r_0$ cố định trong mặt phẳng vuông góc với từ trường có đối xứng trụ $B(r, t)$; từ trường tăng dần từ $0$. Electron xuất phát từ nghỉ. \
    a) Chứng minh điều kiện để bán kính quỹ đạo không đổi là $B(r_0, t) = frac(1, 2) chevron.l B chevron.r$, với $chevron.l B chevron.r = Phi slash (pi r_0^2)$ là từ trường trung bình trên diện tích giới hạn bởi quỹ đạo. \
    b) Chứng minh rằng nếu $B(r, t) = k(t) slash r$ thì điều kiện trên thỏa mãn với mọi bán kính quỹ đạo.],
  type: "essay",
  sol: [
    a) *Lực tiếp tuyến:* từ thông qua quỹ đạo $Phi(t)$ biến thiên sinh điện trường xoáy $E = frac(1, 2 pi r_0) frac(d Phi, d t)$ tiếp tuyến với quỹ đạo, làm thay đổi độ lớn động lượng electron:
    $ frac(d p, d t) = e E = frac(e, 2 pi r_0) frac(d Phi, d t) quad arrow.r.double quad p(t) = frac(e Phi(t), 2 pi r_0) $
    (vì $p(0) = 0$ và $Phi(0) = 0$).

    *Lực hướng tâm:* để electron giữ bán kính $r_0$, lực từ phải đóng vai trò lực hướng tâm: $e v B(r_0) = p v slash r_0$, tức $p = e r_0 B(r_0)$ (công thức này đúng cả khi electron chuyển động với tốc độ tương đối tính).

    Cân bằng hai biểu thức:
    $ e r_0 B(r_0) = frac(e Phi, 2 pi r_0) quad arrow.r.double quad B(r_0) = frac(Phi, 2 pi r_0^2) = frac(1, 2) chevron.l B chevron.r. $
    Từ trường tại quỹ đạo phải bằng một nửa từ trường trung bình bên trong quỹ đạo — từ trường phải mạnh hơn ở gần tâm.

    b) Với $B = k slash r$: $Phi = integral_0^(r_0) frac(k, r) 2 pi r thin d r = 2 pi k r_0$, nên $chevron.l B chevron.r = frac(2 pi k r_0, pi r_0^2) = frac(2 k, r_0) = 2 B(r_0)$ — điều kiện thỏa mãn với mọi $r_0$.
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
