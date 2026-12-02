#import "../../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . du-an/tai-lieu-hsg/dong-luc-hoc.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/dong-luc-hoc.typ (bản đề bài cho học sinh)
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
  center-text: "CHUYÊN ĐỀ: ĐỘNG LỰC HỌC",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Chuyên đề Bồi dưỡng Học sinh giỏi Vật lý — Động lực học",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Động lực học — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Động lực học — Bồi dưỡng Học sinh giỏi Vật lý",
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
// Quy ước: x sang phải, y lên trên. Không đặt tên biến trùng ký hiệu toán (alpha, theta...).
// ============================================================================

// Hình 1: vật trên mặt phẳng nghiêng (góc 30°): phân tích lực và chọn trục Ox dọc dốc hướng xuống, Oy theo pháp tuyến.
#let hinh-chon-truc() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 30deg
  let O = (0, 0)
  incline(origin: O, base: 4.6, angle: goc)
  let c = incline-point(O, goc, 2.5, h: 0.3)
  mass(c, w: 0.8, h: 0.6, angle: goc)
  let d = (-calc.cos(goc), -calc.sin(goc))
  let n = (-calc.sin(goc), calc.cos(goc))
  let P = 1.5
  component(c, add(c, d, s: P * calc.sin(goc)), label: text(fill: pal.force)[$P sin alpha$], pos: "north-west", halo: true)
  component(c, add(c, n, s: -P * calc.cos(goc)), label: text(fill: pal.force)[$P cos alpha$], pos: "east", halo: true)
  force(c, add(c, (0, -P)), label: $bold(P)$, pos: "south")
  force(c, add(c, n, s: P * calc.cos(goc)), label: $bold(N)$, pos: "north")
  force(c, add(c, d, s: -0.6), label: $bold(F)_("ms")$, pos: "north-east")
  // hệ trục
  let q = incline-point(O, goc, 0.9, h: 1.55)
  vector(q, add(q, d, s: 0.75), label: $x$, color: luma(25%), width: 0.8pt, pos: "west")
  vector(q, add(q, n, s: 0.75), label: $y$, color: luma(25%), width: 0.8pt, pos: "north")
  dot(q)
})

// Hình 2: (a) ròng rọc động: x1 + 2 x2 = const; (b) vật trên nêm di động: a = A + a'.
#let hinh-lien-ket() = vp-canvas(length: 1.06cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) ----
  support((0.2, 4.0), (2.5, 4.0), side: "up")
  let P1 = (1.0, 3.25)
  let P2 = (1.6, 1.7)
  pulley(P1, radius: 0.3, mount: "up")
  rope((0.7, 3.25), (0.7, 1.45))
  rope((1.3, 3.25), (1.3, 1.7))
  rope((1.9, 1.7), (1.9, 4.0))
  rope(P2, (1.6, 0.85))
  pulley(P2, radius: 0.3)
  mass((0.7, 1.15), w: 0.5, h: 0.6, label: $m_1$)
  mass((1.6, 0.55), w: 0.6, h: 0.6, label: $m_2$)
  dimension((0.7, 4.0), (0.7, 1.45), $x_1$, offset: -0.5)
  dimension((1.9, 4.0), (1.9, 1.7), $x_2$, offset: 0.5)
  draw.content((1.25, -0.35), text(size: 8.5pt)[(a) $x_1 + 2 x_2 = "const"$])
  // ---- (b) ----
  let goc = 35deg
  let O = (3.6, 0.3)
  ground((3.3, 0.3), (7.6, 0.3), depth: 0.18)
  incline(origin: O, base: 3.4, angle: goc, label: $alpha$)
  let c = incline-point(O, goc, 2.75, h: 0.27)
  mass(c, w: 0.6, h: 0.45, angle: goc, label: $m$)
  draw.content((6.3, 0.75), text(fill: pal.mass)[$M$])
  accel((5.3, -0.25), (6.2, -0.25), label: $bold(A)$, pos: "east")
  let d = (-calc.cos(goc), -calc.sin(goc))
  let s = (3.7, 2.95)
  let s2 = add(s, (1.2, 0))
  let s3 = add(s2, d, s: 1.6)
  accel(s, s2, label: $bold(A)$, pos: "north")
  accel(s2, s3, label: $bold(a)'$, at: 0.5, side: 1.3)
  vector(s, s3, label: $bold(a)$, color: colors.slate, width: 1.1pt, at: 0.5, side: -1.3)
  draw.content((5.4, -0.75), text(size: 8.5pt)[(b) $bold(a) = bold(A) + bold(a)'$])
})

// Hình 3: (a) phản lực toàn phần R lệch khỏi pháp tuyến góc φ (nón ma sát); (b) tam giác lực cho lực kéo nhỏ nhất.
#let hinh-goc-ma-sat() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let gms = 25deg
  // ---- (a) ----
  ground((-0.2, 0), (3.6, 0))
  let c = (1.7, 0.35)
  mass(c, w: 1.0, h: 0.7, label: $m$)
  let top = (1.7, 0.7)
  draw.line(top, polar(1.9, 90deg + gms, origin: top), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.line(top, polar(1.9, 90deg - gms, origin: top), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.line(top, polar(1.9, 90deg + gms, origin: top), polar(1.9, 90deg - gms, origin: top), close: true, fill: rgb(219, 234, 254, 55%), stroke: none)
  force(top, (1.7, 2.1), label: $bold(N)$, pos: "east")
  force(top, (1.05, 0.7), label: $bold(F)_("ms")$, pos: "west")
  vector(top, polar(1.55, 90deg + gms, origin: top), label: $bold(R)$, color: colors.purple, width: 1.3pt, pos: "north-west")
  arc-mark(top, 0.7, 90deg, 90deg + gms, label: $phi$, label-gap: 0.18)
  force((2.2, 0.35), (3.3, 0.85), label: $bold(F)$, pos: "east")
  draw.content((1.7, -0.6), text(size: 8.5pt)[(a) Nón ma sát, $tan phi = mu$])
  // ---- (b) ----
  let O = (7.0, 2.9)
  let Pp = (7.0, 0.3)
  let L = 2.6 * calc.cos(gms)
  let Q = add(Pp, (-calc.sin(gms), calc.cos(gms)), s: L)
  force(O, Pp, label: $bold(P)$, pos: "east")
  vector(Pp, Q, label: $bold(R)$, color: colors.purple, width: 1.3pt, at: 0.5, side: -1)
  force(Q, O, label: $bold(F)_min$, at: 0.5, side: 1.4)
  right-angle(Q, Pp, O, size: 0.16)
  arc-mark(Pp, 0.55, 90deg, 90deg + gms, label: $phi$, label-gap: 0.18)
  draw.content((6.6, -0.6), text(size: 8.5pt)[(b) $F_min = P sin phi$ khi $bold(F) perp bold(R)$])
})

// Hình 4: (a) xe tăng tốc a sang phải, con lắc lệch về phía sau góc β, tan β = a/g;
//         (b) vật trên bàn quay: trong hệ quay, lực quán tính li tâm cân bằng với ma sát nghỉ.
#let hinh-hqc() = vp-canvas(length: 1.06cm, text-size: 8.8pt, {
  import vp-draw: *
  let lech = 25deg
  // ---- (a) ----
  ground((-0.3, 0), (4.0, 0), depth: 0.18)
  draw.rect((0.1, 0.45), (3.5, 2.6), radius: 0.12, fill: rgb(241, 245, 249), stroke: 0.9pt + colors.slate)
  for x in (0.8, 2.8) { draw.circle((x, 0.3), radius: 0.28, fill: luma(35%), stroke: none); draw.circle((x, 0.3), radius: 0.09, fill: white, stroke: none) }
  let piv = (1.95, 2.6)
  let bob = add(piv, (-calc.sin(lech), -calc.cos(lech)), s: 1.45)
  draw.line(piv, add(piv, (0, -1.6)), stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dashed"))
  draw.line(piv, bob, stroke: 0.8pt + luma(25%))
  arc-mark(piv, 0.4, 270deg - lech, 270deg, label: $beta$, label-gap: 0.16)
  force(bob, add(bob, (0, -0.6)), label: $bold(P)$, pos: "south")
  force(bob, add(bob, (-0.6 * calc.tan(lech), 0)), label: $bold(F)_("qt")$, pos: "west")
  force(bob, add(bob, (calc.sin(lech), calc.cos(lech)), s: 0.6 / calc.cos(lech)), label: $bold(T)$, pos: "east")
  draw.circle(bob, radius: 0.1, fill: colors.red, stroke: none)
  accel((2.6, 2.95), (3.5, 2.95), label: $bold(a)$, pos: "east")
  draw.content((1.8, -0.6), text(size: 8.5pt)[(a) $tan beta = a slash g$])
  // ---- (b) nhìn từ trên xuống ----
  let C = (7.0, 1.3)
  draw.circle(C, radius: 1.35, fill: fills.amber, stroke: 0.9pt + colors.amber)
  dot(C, label: $O$, pos: "south-west")
  angle-arrow(C, 1.6, 30deg, 75deg, label: $omega$, label-gap: 0.22)
  let b = add(C, (0.85, 0))
  draw.line(C, b, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  mass(b, w: 0.3, h: 0.3)
  force(add(b, (-0.15, 0)), add(b, (-0.85, 0)), label: $bold(F)_("ms")$, pos: "north")
  vector(add(b, (0.15, 0)), add(b, (0.95, 0)), label: $m omega^2 r$, color: colors.blue, width: 1.2pt, dash: "dashed", pos: "north")
  draw.content((7.0, -0.6), text(size: 8.5pt)[(b) Hệ quay: thêm lực li tâm])
})

// Hình 5: (a) khúc cua nghiêng góc α, tâm cua ở bên trái; (b) vật trượt từ đỉnh bán cầu nhẵn, rời mặt cầu ở cos θ = 2/3.
#let hinh-tron() = vp-canvas(length: 1.06cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 20deg
  // ---- (a) ----
  let O = (0, 0)
  let E = (3.6, 3.6 * calc.tan(goc))
  draw.line(O, (3.6, 0), E, close: true, fill: materials.ground, stroke: none)
  draw.line(O, (3.6, 0), E, close: true, fill: hatch-fill(), stroke: none)
  draw.line(O, E, stroke: 1pt)
  arc-mark(O, 0.7, 0deg, goc, label: $alpha$, label-gap: 0.2)
  let c = incline-point(O, goc, 2.1, h: 0.25)
  mass(c, w: 0.7, h: 0.5, angle: goc)
  force(c, add(c, (0, -0.9)), label: $bold(P)$, pos: "east")
  force(c, add(c, (-calc.sin(goc), calc.cos(goc)), s: 0.96), label: $bold(N)$, pos: "north")
  accel(add(c, (-0.45, 1.55)), add(c, (-1.45, 1.55)), label: $bold(a)_("ht")$, pos: "west")
  draw.content((0.55, 1.35), text(size: 8pt)[về tâm cua])
  draw.content((1.8, -0.55), text(size: 8.5pt)[(a) Khúc cua nghiêng])
  // ---- (b) ----
  let C = (6.2, 0)
  let R = 1.6
  draw.line((4.2, 0), (8.6, 0), stroke: 0.8pt)
  draw.arc(C, start: 0deg, stop: 180deg, radius: R, anchor: "origin", fill: fills.gray, stroke: 0.9pt + colors.slate)
  let th = calc.acos(2 / 3)
  let p = add(C, (R * calc.sin(th), R * calc.cos(th)))
  draw.line(C, add(C, (0, R + 0.5)), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(C, p, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(C, 0.5, 90deg - th, 90deg, label: $theta$, label-gap: 0.18)
  // quỹ đạo sau khi rời: v = sqrt(2gR/3), hướng tiếp tuyến
  let v = calc.sqrt(2 * 9.8 * R / 3)
  let (vx, vy) = (v * calc.cos(th), -v * calc.sin(th))
  parametric(t => p.at(0) + vx * t, t => p.at(1) + vy * t - 4.9 * t * t, domain: (0, 0.32), samples: 40, stroke: (paint: colors.red, thickness: 0.9pt, dash: "dashed"))
  draw.circle(p, radius: 0.1, fill: colors.red, stroke: none)
  velocity(p, add(p, (calc.cos(th), -calc.sin(th)), s: 0.8), label: $bold(v)$, pos: "north-east")
  dot(C, label: $O$, pos: "south")
  draw.content((6.2, -0.55), text(size: 8.5pt)[(b) Rời mặt cầu khi $N = 0$])
})

// Hình 6: vận tốc rơi theo thời gian với lực cản tuyến tính và bình phương (cùng v_t, cùng gia tốc ban đầu g).
#let hinh-luc-can() = vp-canvas(length: 1.06cm, text-size: 8.8pt, {
  import vp-draw: *
  let vt = 2.2
  let tau = 1.0
  axes(origin: (0, 0), x: (0, 5.2), y: (0, 2.8), x-label: $t$, y-label: $v$, origin-label: $O$)
  draw.line((0, vt), (5.0, vt), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  tag((0, vt), $v_t$, pos: "west", gap: 0.1)
  draw.line((0, 0), (1.25, 2.75), stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dotted"))
  plot(t => vt * (1 - calc.exp(-t / tau)), domain: (0, 5.0), samples: 80, stroke: 1.3pt + colors.blue)
  plot(t => vt * (calc.exp(2 * t / tau) - 1) / (calc.exp(2 * t / tau) + 1), domain: (0, 5.0), samples: 80, stroke: 1.3pt + colors.red)
  draw.line((3.0, 0.95), (3.45, 0.95), stroke: 1.3pt + colors.red)
  draw.content((3.55, 0.95), anchor: "west", text(fill: colors.red, size: 8.5pt)[$F_c = c v^2$])
  draw.line((3.0, 0.5), (3.45, 0.5), stroke: 1.3pt + colors.blue)
  draw.content((3.55, 0.5), anchor: "west", text(fill: colors.blue, size: 8.5pt)[$F_c = k v$])
  draw.content((1.45, 2.95), text(fill: luma(45%), size: 8pt)[$v = g t$])
})

// Hình 7: (a) cát rơi lên băng tải chạy đều; (b) xích rơi lên đĩa cân, đã rơi được đoạn x.
#let hinh-bien-doi() = vp-canvas(length: 1.06cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) ----
  for x in (0.3, 4.1) { draw.circle((x, 0.6), radius: 0.3, fill: materials.pulley, stroke: 0.9pt + pal.pulley) }
  draw.line((0.3, 0.9), (4.1, 0.9), stroke: 1.2pt + colors.slate)
  draw.line((0.3, 0.3), (4.1, 0.3), stroke: 1.2pt + colors.slate)
  draw.line((0.6, 2.6), (1.4, 2.6), (1.1, 2.0), (0.9, 2.0), close: true, fill: fills.amber, stroke: 0.8pt + colors.amber)
  for (x, y) in ((0.95, 1.8), (1.05, 1.55), (0.97, 1.3), (1.04, 1.08)) { draw.circle((x, y), radius: 0.04, fill: colors.amber, stroke: none) }
  draw.line((1.0, 0.9), (1.3, 1.05), (3.6, 1.05), (3.8, 0.9), close: true, fill: rgb("#fcd34d"), stroke: 0.5pt + colors.amber)
  velocity((2.2, 1.35), (3.2, 1.35), label: $bold(v)$, pos: "east")
  force((4.45, 0.6), (5.35, 0.6), label: $bold(F)$, pos: "east")
  draw.content((1.9, 2.3), text(size: 8pt)[$mu = d m slash d t$])
  draw.content((2.2, -0.45), text(size: 8.5pt)[(a) Băng tải nhận cát])
  // ---- (b) ----
  let x0 = 7.2
  draw.rect((x0 - 0.9, 0), (x0 + 0.9, 0.12), fill: luma(70%), stroke: 0.6pt)
  draw.rect((x0 - 0.25, -0.45), (x0 + 0.25, 0), fill: luma(85%), stroke: 0.6pt)
  draw.line((x0 - 0.4, 0.12), (x0 - 0.15, 0.45), (x0 + 0.2, 0.42), (x0 + 0.45, 0.12), close: true, fill: luma(60%), stroke: 0.5pt)
  for i in range(10) {
    let y = 0.55 + i * 0.17
    draw.circle((x0, y), radius: (0.06, 0.09), stroke: 0.8pt + luma(25%))
  }
  draw.line((x0 - 0.5, 3.0), (x0 + 0.5, 3.0), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  dimension((x0, 3.0), (x0, 2.3), $x$, offset: 0.6)
  velocity((x0 + 0.35, 1.9), (x0 + 0.35, 1.2), label: $bold(v)$, pos: "east")
  draw.content((x0 - 0.6, 3.0), anchor: "east", text(size: 8pt)[đầu trên lúc đầu])
  draw.content((x0, -0.85), text(size: 8.5pt)[(b) Xích rơi lên cân])
})

// Hình 8: người trượt tuyết đi chậm từ A đến B theo đường cong; công ma sát = μ m g s.
#let hinh-truot-tuyet() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let A = (0.3, 2.6)
  let B = (5.2, 0.4)
  draw.bezier(A, B, (1.8, 2.7), (2.6, -0.2), stroke: 1.3pt + colors.slate)
  dot(A, label: $A$, pos: "north-west")
  dot(B, label: $B$, pos: "south-east")
  draw.line(B, (A.at(0), B.at(1)), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dashed"))
  draw.line(A, (A.at(0), B.at(1)), stroke: (paint: luma(50%), thickness: 0.5pt, dash: "dashed"))
  dimension((A.at(0), B.at(1)), A, $h$, offset: 0.35)
  dimension((A.at(0), B.at(1)), B, $s$, offset: -0.35)
  // phần tử ds
  let p = (2.75, 1.05)
  let q = (3.35, 0.72)
  draw.line(p, q, stroke: 2pt + colors.red)
  draw.line(p, (q.at(0), p.at(1)), stroke: 0.6pt + colors.red)
  draw.line((q.at(0), p.at(1)), q, stroke: 0.6pt + colors.red)
  draw.content((3.05, 1.3), text(fill: colors.red, size: 8pt)[$d x$])
  draw.content((2.85, 0.65), text(fill: colors.red, size: 8pt)[$d s$])
  draw.content((4.3, 2.0), text(size: 8.5pt)[$d A_("ms") = mu m g cos theta thin d s = mu m g thin d x$])
})


// ---------------------------------------------------------------------------
// HÌNH VÍ DỤ
// ---------------------------------------------------------------------------

// Ví dụ 1: máy Atwood kép.
#let hinh-atwood-kep() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  support((1.1, 4.1), (3.0, 4.1), side: "up")
  let P1 = (2.0, 3.3)
  let P2 = (2.35, 2.0)
  rope((1.65, 3.3), (1.65, 2.05))
  rope((2.35, 3.3), (2.35, 2.75))
  rope((2.05, 2.0), (2.05, 1.0))
  rope((2.65, 2.0), (2.65, 0.65))
  pulley(P1, radius: 0.35, mount: "up")
  pulley(P2, radius: 0.3, mount: "up")
  mass((1.65, 1.75), w: 0.45, h: 0.6, label: $m_1$)
  mass((2.05, 0.7), w: 0.42, h: 0.6, label: $m_2$)
  mass((2.65, 0.35), w: 0.42, h: 0.6, label: $m_3$)
})

// Ví dụ 3: kéo vật lên dốc bằng lực F hợp với mặt dốc góc β.
#let hinh-keo-nghieng() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 25deg
  let O = (0, 0)
  incline(origin: O, base: 4.6, angle: goc)
  let c = incline-point(O, goc, 2.4, h: 0.3)
  mass(c, w: 0.8, h: 0.6, angle: goc)
  draw.line(c, incline-point(O, goc, 3.6, h: 0.3), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  force(c, polar(1.45, goc + 22deg, origin: c), label: $bold(F)$, pos: "north-east")
  arc-mark(c, 0.75, goc, goc + 22deg, label: $beta$, label-gap: 0.2)
  force(c, add(c, (0, -1.0)), label: $bold(P)$, pos: "east", halo: true)
  force(c, add(c, (-calc.sin(goc), calc.cos(goc)), s: 0.9), label: $bold(N)$, pos: "north")
  force(c, add(c, (-calc.cos(goc), -calc.sin(goc)), s: 0.55), label: $bold(F)_("ms")$, pos: "west")
})

// Ví dụ 4: ván M trên sàn nhẵn, vật m trên ván (hệ số ma sát μ), lực F kéo ván.
#let hinh-van-vat() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.3, 0), (4.6, 0))
  draw.rect((0, 0), (3.8, 0.3), fill: materials.wood, stroke: 0.7pt + rgb("#8b5a2b"))
  mass((1.8, 0.62), w: 1.0, h: 0.64, label: $m$)
  draw.content((0.45, 0.15), text(size: 8pt)[$M$])
  force((3.8, 0.15), (4.9, 0.15), label: $bold(F)$, pos: "east")
  draw.content((2.65, 0.48), text(size: 8pt)[$mu$])
  draw.content((4.1, -0.45), text(size: 8pt)[sàn nhẵn])
})

// Ví dụ 5: nêm được đẩy sang trái với gia tốc a; trong hệ nêm, vật chịu thêm F_qt = m a hướng sang phải.
#let hinh-nem-gia-toc() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 30deg
  let O = (0, 0)
  ground((-0.3, 0), (4.3, 0), depth: 0.18)
  incline(origin: O, base: 3.8, angle: goc)
  let c = incline-point(O, goc, 2.0, h: 0.28)
  mass(c, w: 0.7, h: 0.5, angle: goc)
  accel((3.2, -0.55), (2.2, -0.55), label: $bold(a)$, pos: "west")
  // giản đồ lực trong hệ nêm, vẽ tách riêng
  let Q = (5.4, 1.9)
  let P = 1.3
  let qt = 0.6
  draw.circle(Q, radius: 0.06, fill: black)
  force(Q, add(Q, (0, -P)), label: $m bold(g)$, pos: "west")
  vector(Q, add(Q, (qt, 0)), label: $bold(F)_("qt") = m a$, color: colors.blue, width: 1.2pt, dash: "dashed", pos: "east")
  vector(Q, add(Q, (qt, -P)), label: $m bold(g)_("hd")$, color: colors.purple, width: 1.2pt, pos: "south-east")
  arc-mark(Q, 0.55, 270deg, 270deg + calc.atan2(P, qt) * 0 + calc.atan(qt / P), label: $beta$, label-gap: 0.18)
  draw.content((5.6, -0.45), text(size: 8pt)[trong hệ nêm])
})

// Ví dụ 6: vật nằm yên trên mặt trong trụ quay quanh trục nằm ngang (hệ quy chiếu quay).
#let hinh-tru-quay() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (0, 0)
  let R = 1.6
  let th = 40deg
  draw.circle(C, radius: R, fill: fills.gray, stroke: 1.2pt + colors.slate)
  dot(C, label: $O$, pos: "north-west")
  angle-arrow(C, R + 0.3, 95deg, 145deg, label: $omega$, label-gap: 0.22)
  let rh = (calc.sin(th), -calc.cos(th))
  let tg = (calc.cos(th), calc.sin(th))
  let b = add(C, rh, s: R - 0.12)
  draw.line(C, (0, -R), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(C, b, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(C, 0.5, 270deg, 270deg + th, label: $theta$, label-gap: 0.18)
  mass(b, w: 0.26, h: 0.2, angle: th)
  force(b, add(b, (0, -0.7)), label: $m bold(g)$, pos: "south")
  vector(b, add(b, rh, s: 0.75), label: $m omega^2 R$, color: colors.blue, width: 1.2pt, dash: "dashed", pos: "south-east")
  force(b, add(b, rh, s: -1.05), label: $bold(N)$, at: 0.75, side: -1)
  force(b, add(b, tg, s: 0.5), label: $bold(F)_("ms")$, pos: "east")
})

// Ví dụ 10: (a) dây duỗi thẳng trên bàn tuột qua lỗ; (b) xích cuộn sát lỗ.
#let hinh-day-qua-lo() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let ban(x0) = {
    draw.rect((x0, 1.35), (x0 + 2.4, 1.6), fill: materials.wood, stroke: 0.6pt + rgb("#8b5a2b"))
    draw.rect((x0 + 2.58, 1.35), (x0 + 3.3, 1.6), fill: materials.wood, stroke: 0.6pt + rgb("#8b5a2b"))
  }
  // (a)
  ban(0)
  draw.line((0.3, 1.66), (2.49, 1.66), (2.49, 0.45), stroke: 1.6pt + colors.slate)
  dimension((2.49, 1.35), (2.49, 0.45), $x$, offset: 0.45)
  draw.content((1.6, -0.1), text(size: 8.5pt)[(a) Dây duỗi thẳng])
  // (b)
  let x0 = 4.3
  ban(x0)
  for (dx, rx) in ((1.2, 0.5), (1.25, 0.38), (1.3, 0.26)) {
    draw.circle((x0 + dx, 1.78), radius: (rx, 0.11), stroke: 1.1pt + colors.slate)
  }
  draw.line((x0 + 1.75, 1.72), (x0 + 2.49, 1.66), (x0 + 2.49, 0.45), stroke: 1.6pt + colors.slate)
  dimension((x0 + 2.49, 1.35), (x0 + 2.49, 0.45), $x$, offset: 0.45)
  draw.content((x0 + 1.6, -0.1), text(size: 8.5pt)[(b) Xích cuộn sát lỗ])
})

// ---------------------------------------------------------------------------
// HÌNH BÀI TẬP
// ---------------------------------------------------------------------------

// Bài 1: vật m1 trên bàn, dây vắt qua ròng rọc ở mép bàn, ròng rọc động mang m2, đầu dây buộc vào giá D.
#let hinh-bai-rr() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.2, 2.0), (3.0, 2.0))
  draw.line((3.0, 2.0), (3.0, -0.3), stroke: 0.8pt)
  let P = (3.2, 2.25)
  let P2 = (3.7, 0.9)
  draw.line((3.0, 2.0), P, stroke: 1.2pt + luma(40%))
  mass((1.2, 2.3), w: 0.8, h: 0.6, label: $m_1$)
  rope((1.6, 2.5), (3.2, 2.5))
  rope((3.45, 2.25), (3.45, 0.9))
  rope((3.95, 0.9), (3.95, 2.35))
  rope(P2, (3.7, 0.25))
  pulley(P, radius: 0.25)
  pulley(P2, radius: 0.25)
  support((3.75, 2.35), (4.3, 2.35), side: "up", n: 5)
  draw.content((4.5, 2.35), $D$)
  mass((3.7, 0.0), w: 0.55, h: 0.5, label: $m_2$)
  draw.content((1.85, 2.15), text(size: 8pt)[$mu$])
})

// Bài 4: hạt cườm trên vòng tròn quay quanh đường kính thẳng đứng.
#let hinh-bai-vong() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (0, 0)
  let R = 1.3
  let th = 50deg
  draw.line((0, -1.85), (0, 2.0), stroke: (paint: luma(40%), thickness: 0.6pt, dash: "dash-dotted"))
  draw.circle(C, radius: R, stroke: 1.4pt + colors.slate)
  draw.arc((0, 1.7), start: 200deg, stop: 340deg, radius: (0.38, 0.12), anchor: "origin", stroke: 0.8pt + pal.angle, mark: head(pal.angle, size: 0.6))
  draw.content((0.6, 1.85), text(fill: pal.angle)[$omega$])
  let b = (R * calc.sin(th), -R * calc.cos(th))
  draw.line(C, b, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(C, 0.45, 270deg, 270deg + th, label: $theta$, label-gap: 0.18)
  draw.circle(b, radius: 0.1, fill: colors.red, stroke: none)
  dot(C, label: $O$, pos: "west")
  tag(b, $m$, pos: "east", gap: 0.15)
})

// Bài 5: toa xe trượt xuống dốc góc α, con lắc treo trong toa lệch khỏi pháp tuyến mặt dốc góc β.
#let hinh-bai-toa() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 25deg
  let A = (0, 2.5)
  let u = (calc.cos(goc), -calc.sin(goc))
  let n = (calc.sin(goc), calc.cos(goc))
  let E = add(A, u, s: 5.4)
  draw.line(A, E, (E.at(0), -0.2), (0, -0.2), close: true, fill: materials.ground, stroke: none)
  draw.line(A, E, (E.at(0), -0.2), (0, -0.2), close: true, fill: hatch-fill(), stroke: none)
  draw.line(A, E, stroke: 0.9pt)
  draw.line(A, (1.1, 2.5), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(A, 0.8, -25deg, 0deg, label: $alpha$, label-gap: 0.2)
  let base = add(A, u, s: 2.6)
  let c = add(base, n, s: 0.65)
  mass(c, w: 2.0, h: 1.0, angle: -goc, fill: rgb(241, 245, 249), stroke: 0.9pt + colors.slate)
  let piv = add(c, n, s: 0.45)
  let lech = 20deg
  let dir = add((0, 0), add((-n.at(0) * calc.cos(lech), -n.at(1) * calc.cos(lech)), (u.at(0) * calc.sin(lech), u.at(1) * calc.sin(lech))))
  let bob = add(piv, dir, s: 0.75)
  draw.line(piv, add(piv, n, s: -0.85), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(piv, bob, stroke: 0.8pt + luma(25%))
  draw.circle(bob, radius: 0.08, fill: colors.red, stroke: none)
  arc-mark(piv, 0.38, calc.atan2(-n.at(0), -n.at(1)), calc.atan2(dir.at(0), dir.at(1)), label: $beta$, label-gap: 0.16)
  accel(add(c, n, s: 0.95), add(add(c, n, s: 0.95), u, s: 0.9), label: $bold(a)$, pos: "north-east")
})

// Bài 6: vật trượt trong vòng xiếc từ điểm thấp nhất với vận tốc v0, rời vòng tại điểm M.
#let hinh-bai-vong-xiec() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (0, 1.35)
  let R = 1.3
  ground((-2.0, 0.05), (2.0, 0.05), depth: 0.2)
  draw.circle(C, radius: R, stroke: 2pt + colors.slate)
  dot(C, label: $O$, pos: "west")
  draw.circle((0, 0.17), radius: 0.11, fill: colors.red, stroke: none)
  velocity((0.15, 0.17), (0.95, 0.17), label: $bold(v)_0$, pos: "east")
  let th = calc.acos(-1 / 3)
  let M = add(C, (R * calc.sin(th), -R * calc.cos(th)))
  draw.line(C, M, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(C, add(C, (R + 0.3, 0)), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.circle(M, radius: 0.08, fill: colors.red, stroke: none)
  tag(M, $M$, pos: "north-east", gap: 0.12)
  dimension((-R - 0.25, 0.05), (-R - 0.25, 2.65), $2 R$, offset: 0.3)
})

// Bài 10: khối M có hốc nửa trụ bán kính r, tựa vào tường; viên bi m thả từ mép hốc phía tường.
#let hinh-bai-khoang() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((0, 0), (4.2, 0))
  ground((0, 2.4), (0, -0.25), side: "left", border: false)
  draw.line((0, 2.4), (0, 0), stroke: 0.8pt)
  draw.rect((0, 0), (3.0, 1.6), fill: materials.mass, stroke: 0.8pt + pal.mass)
  draw.arc((1.5, 1.6), start: 180deg, stop: 360deg, radius: 1.1, anchor: "origin", fill: white, stroke: 0.8pt + pal.mass)
  draw.line((0.4, 1.6), (2.6, 1.6), stroke: 1.2pt + white)
  draw.circle((0.5, 1.68), radius: 0.09, fill: colors.red, stroke: none)
  tag((0.5, 1.68), $m$, pos: "north", gap: 0.13)
  draw.line((1.5, 1.6), polar(1.1, 300deg, origin: (1.5, 1.6)), stroke: 0.6pt + luma(35%))
  tag-segment((1.5, 1.6), polar(1.1, 300deg, origin: (1.5, 1.6)), $r$, offset: 0.18)
  draw.content((2.6, 0.3), text(fill: pal.mass)[$M$])
})

// Bài 11: trục nặng gắn hai bánh xe nhẹ bán kính R, lăn trên mặt ngang tới mép dốc nghiêng góc α.
#let hinh-bai-mep() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 30deg
  let E = (2.6, 1.4)
  let F = add(E, (2.5, -2.5 * calc.tan(goc)))
  draw.line((0, 1.4), E, F, (F.at(0), -0.2), (0, -0.2), close: true, fill: materials.ground, stroke: none)
  draw.line((0, 1.4), E, F, (F.at(0), -0.2), (0, -0.2), close: true, fill: hatch-fill(), stroke: none)
  draw.line((0, 1.4), E, F, stroke: 0.9pt)
  draw.line(E, (3.7, 1.4), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(E, 0.75, -30deg, 0deg, label: $alpha$, label-gap: 0.2)
  draw.circle((1.4, 1.9), radius: 0.5, fill: rgb(226, 232, 240, 60%), stroke: 1pt + colors.slate)
  draw.circle((1.4, 1.9), radius: 0.09, fill: colors.slate, stroke: none)
  velocity((1.1, 2.65), (1.9, 2.65), label: $bold(v)$, pos: "east")
  tag-segment((1.4, 1.9), (1.4, 1.4), $R$, offset: 0.18)
  draw.line((1.4, 1.9), (1.4, 1.4), stroke: 0.5pt + luma(35%))
  dot(E, label: $K$, pos: "north-east")
})

// Bài 12: vật M gắn lò xo k trên sàn có ma sát.
#let hinh-bai-lo-xo() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  floor-wall((0, 0), width: 4.0, height: 1.1)
  spring((0, 0.35), (2.2, 0.35), turns: 9)
  mass((2.6, 0.35), w: 0.8, h: 0.7, label: $M$)
  draw.content((1.1, 0.85), text(size: 8pt)[$k$])
  draw.content((3.5, 0.25), text(size: 8pt)[$mu$])
})

// Bài 13: khỉ leo dây vắt qua ròng rọc, đầu kia treo nải chuối cùng khối lượng.
#let hinh-bai-khi() = vp-canvas(length: 1.12cm, text-size: 8.8pt, {
  import vp-draw: *
  support((0.2, 3.6), (1.8, 3.6), side: "up", n: 6)
  let P = (1.0, 2.85)
  rope((0.6, 2.85), (0.6, 1.0))
  rope((1.4, 2.85), (1.4, 1.0))
  pulley(P, radius: 0.4, mount: "up")
  mass((0.6, 0.72), w: 0.62, h: 0.56, fill: rgb("#d6b48a"), label: text(size: 7.5pt)[khỉ])
  mass((1.4, 0.72), w: 0.62, h: 0.56, fill: rgb("#fde68a"), label: text(size: 7.5pt)[chuối])
})


// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: ĐỘNG LỰC HỌC]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Phương pháp động lực học, liên kết, ma sát và góc ma sát, hệ quy chiếu phi quán tính, \
    chuyển động tròn, lực cản, hệ có khối lượng thay đổi, năng lượng và tọa độ suy rộng
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// PHẦN I: CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI
// ============================================================================
= PHẦN I. CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI

Ba định luật Newton chỉ chiếm vài dòng, nhưng bài toán động lực học ở trình độ học sinh giỏi khó ở chỗ khác: *viết đúng và đủ phương trình* (đặc biệt là phương trình liên kết), *chọn hệ quy chiếu và trục khéo* để phương trình gọn, và *biện luận* các khả năng (trượt hay không trượt, còn tiếp xúc hay đã rời). Tài liệu tổ chức thành tám trụ cột, tổng hợp từ các tài liệu của Jaan Kalda (Mechanics), Kevin Zhou (Mechanics III), D. Morin và các chuyên đề bồi dưỡng trong nước. Quy ước: trục $x$ sang phải, $y$ lên trên; vectơ in đậm; $g$ là gia tốc trọng trường.

== 1. Phương pháp động lực học và nghệ thuật chọn trục

#vp-knowledge-box(
  type: "theorem",
  title: "Quy trình bốn bước và các mẹo rút gọn phương trình",
  color: vp-colors.primary,
  content: [
    1. *Chọn hệ quy chiếu và đối tượng:* hệ quy chiếu quán tính, hoặc phi quán tính nếu giúp bài toán đơn giản (mục 4).
    2. *Phân tích lực trên từng vật:* trọng lực, phản lực, ma sát, lực căng, lực đàn hồi, lực cản… Mỗi lực phải chỉ ra được *vật tác dụng*; lực tương tác luôn đi thành cặp trực đối (định luật III).
    3. *Viết định luật II dạng vectơ* $sum bold(F) = m bold(a)$ cho từng vật rồi chiếu lên các trục đã chọn.
    4. *Bổ sung phương trình liên kết* (mục 2), đếm số ẩn bằng số phương trình; giải, biện luận và kiểm tra thứ nguyên, các trường hợp giới hạn.

    *Mẹo rút gọn:*
    - Chọn trục sao cho *triệt tiêu hình chiếu của các lực chưa biết và không cần tìm*; muốn bỏ một lực, chiếu phương trình lên phương vuông góc với lực đó. Ví dụ vật trên dốc cố định (Hình 1): chiếu lên trục $O x$ dọc dốc là tìm ngay $a = g (sin alpha - mu cos alpha)$ mà không cần $N$ trước.
    - Khi chỉ cần gia tốc chung, *coi cả hệ là một vật*: nội lực (lực căng, lực tiếp xúc giữa các vật) tự triệt tiêu.
    - *Vật có khối lượng không đáng kể* (dây, ròng rọc nhẹ) có tổng lực bằng 0 — dây nhẹ vắt qua ròng rọc nhẹ không ma sát có lực căng như nhau ở hai bên.
    - *Ngay sau khi thả từ nghỉ*, mọi vận tốc bằng 0 nên gia tốc hướng tâm bằng 0: gia tốc mỗi điểm chỉ còn thành phần tiếp tuyến, độ dời ban đầu cùng hướng với gia tốc. Đây là chìa khóa cho các bài "tìm lực căng ngay sau khi cắt dây".
  ],
)

#vp-figure(
  hinh-chon-truc(),
  caption: [Hình 1. Vật trên mặt phẳng nghiêng: trục $O x$ dọc dốc, $O y$ theo pháp tuyến — mỗi phương trình chỉ chứa một ẩn.],
)

== 2. Liên kết động học: dây, ròng rọc, nêm

#vp-knowledge-box(
  type: "theorem",
  title: "Viết liên kết cho tọa độ rồi đạo hàm",
  color: rgb("#0f4c81"),
  content: [
    1. *Dây không giãn:* viết tổng chiều dài các đoạn dây theo tọa độ các vật rồi lấy đạo hàm hai lần theo thời gian. Với ròng rọc động ở Hình 2a, $x_1 + 2 x_2 = "const"$ nên
       $ v_1 = -2 v_2, quad a_1 = -2 a_2. $
       Lực căng trên ròng rọc động nhẹ: dây kéo lên $2 T$. Kiểm tra nhanh bằng *công suất*: dây lí tưởng không tích trữ năng lượng nên tổng công suất các lực căng bằng 0, $sum T_i v_i = 0$; với Hình 2a: $T v_1 + 2 T v_2 = 0$, khớp với liên kết.
    2. *Vật trên nêm di động:* gia tốc của vật là $bold(a) = bold(A) + bold(a)'$, trong đó $bold(A)$ là gia tốc của nêm, $bold(a)'$ là gia tốc tương đối *song song mặt nêm* (Hình 2b). Thường thuận tiện nhất là làm trong *hệ quy chiếu gắn với nêm* (mục 4): vật chịu thêm $-m bold(A)$ và chỉ chuyển động dọc mặt nêm.
    3. *Hai vật tiếp xúc* (không rời nhau): thành phần gia tốc theo phương pháp tuyến chung của hai vật bằng nhau. Hai đầu một thanh cứng: hình chiếu vận tốc lên phương thanh bằng nhau.
    4. *Định lí khối tâm:* nếu tổng ngoại lực theo $O x$ bằng 0 và hệ ban đầu đứng yên thì $x_C = "const"$, tức $sum m_i Delta x_i = 0$ — một liên kết "miễn phí" giữa các độ dời.

    Kết quả kinh điển cho vật $m$ trượt trên nêm $M$ góc $alpha$ (mọi mặt nhẵn):
    $ A = frac(m g sin alpha cos alpha, M + m sin^2 alpha), quad a' = frac((M + m) g sin alpha, M + m sin^2 alpha), quad N = frac(M m g cos alpha, M + m sin^2 alpha). $
  ],
)

#vp-figure(
  hinh-lien-ket(),
  caption: [Hình 2. (a) Ròng rọc động: $x_1 + 2 x_2 = "const"$; (b) vật trên nêm di động: gia tốc đối với đất bằng tổng gia tốc của nêm và gia tốc tương đối dọc mặt nêm.],
)

== 3. Lực ma sát và góc ma sát

#vp-knowledge-box(
  type: "theorem",
  title: "Ma sát nghỉ, ma sát trượt và nón ma sát",
  color: rgb("#0f4c81"),
  content: [
    1. *Ma sát trượt:* $F_("ms") = mu N$, ngược chiều *vận tốc tương đối* giữa hai mặt (là vectơ, không chỉ là dấu). *Ma sát nghỉ:* $0 <= F_("ms") <= mu N$ (coi $mu_n approx mu_t$); độ lớn và chiều do điều kiện cân bằng tương đối quyết định — phải *giả thiết rồi kiểm tra*. Với hệ nhiều mặt tiếp xúc có ma sát, cần xét *mọi khả năng* trượt/không trượt.
    2. *Góc ma sát* $phi$ với $tan phi = mu$. Phản lực toàn phần $bold(R) = bold(N) + bold(F)_("ms")$ lệch khỏi pháp tuyến một góc không quá $phi$ — nó nằm trong *nón ma sát* (Hình 3a); khi đang trượt hoặc sắp trượt thì lệch đúng góc $phi$. Hệ quả:
       - Vật nằm yên trên dốc khi $alpha <= phi$.
       - Kéo vật đều trên mặt ngang: lực nhỏ nhất $F_min = m g sin phi = frac(mu m g, sqrt(1 + mu^2))$, hướng lên lệch góc $phi$ so với phương ngang (Hình 3b: lực $bold(F)$ ngắn nhất khi vuông góc với $bold(R)$). Kéo vật đều lên dốc góc $alpha$: $F_min = m g sin(alpha + phi)$, lực hợp với mặt dốc góc $phi$.
       - *Tự hãm:* nếu lực đẩy hợp với pháp tuyến góc nhỏ hơn $phi$ thì đẩy mạnh bao nhiêu vật cũng không trượt (trọng lực trở nên không đáng kể so với lực đẩy và phản lực).
    3. *Ma sát vuông góc:* nếu vật trượt nhanh theo một phương với tốc độ $v$ (do mặt tựa rung, quay…) thì theo phương vuông góc, chuyển động chậm với tốc độ $w << v$ chịu thành phần ma sát chỉ cỡ $mu N w slash v$ — ma sát khô biến thành "ma sát nhớt". Đó là lí do vặn xoay một con ốc kẹt thì dễ rút ra.
    4. *Nhiệt do ma sát* trên mặt ngang bằng $F_("ms")$ nhân *quãng đường trượt tương đối*.
  ],
)

#vp-figure(
  hinh-goc-ma-sat(),
  caption: [Hình 3. (a) Phản lực toàn phần $bold(R)$ luôn nằm trong nón ma sát; (b) tam giác lực $bold(P) + bold(R) + bold(F) = bold(0)$: phương của $bold(R)$ cố định nên $bold(F)$ ngắn nhất khi vuông góc với $bold(R)$.],
)

== 4. Hệ quy chiếu phi quán tính

#vp-knowledge-box(
  type: "theorem",
  title: "Lực quán tính, trọng trường hiệu dụng, lực li tâm và lực Coriolis",
  color: rgb("#0f4c81"),
  content: [
    1. *Hệ quy chiếu tịnh tiến với gia tốc $bold(a)_0$:* định luật Newton vẫn đúng nếu thêm cho mọi vật lực quán tính $bold(F)_("qt") = -m bold(a)_0$. Lực này tỉ lệ với khối lượng giống trọng lực, nên có thể gộp thành *trọng trường hiệu dụng*
       $ bold(g)_("hd") = bold(g) - bold(a)_0. $
       Mọi kết quả quen thuộc trong trọng trường được dùng lại với $bold(g)_("hd")$: dây dọi chỉ phương $bold(g)_("hd")$ ($tan beta = a slash g$ trong xe tăng tốc — Hình 4a), mặt nước vuông góc với $bold(g)_("hd")$, chu kì con lắc $T = 2 pi sqrt(ell slash g_("hd"))$, vật nằm yên trên dốc khi $bold(g)_("hd")$ lệch pháp tuyến không quá $phi$.
    2. *Hệ quy chiếu quay đều* với tốc độ góc $omega$ quanh trục cố định: thêm *lực quán tính li tâm* $m omega^2 r$ (hướng ra xa trục, $r$ là khoảng cách tới trục) và *lực Coriolis* $bold(F)_C = -2 m bold(omega) times bold(v)'$ ($bold(v)'$ là vận tốc trong hệ quay). Lực Coriolis bằng 0 với vật *đứng yên* trong hệ quay và luôn vuông góc với $bold(v)'$ nên *không sinh công*; vì vậy bài toán cân bằng tương đối và bảo toàn năng lượng trong hệ quay chỉ cần thế năng li tâm $U_("lt") = -frac(1, 2) m omega^2 r^2$.
    3. *Chọn hệ gắn với vật gây ra ma sát hoặc liên kết* (nêm, băng chuyền, đĩa quay): dù phải thêm lực quán tính, điều kiện "vật nằm yên trên nêm" hay "không trượt trên đĩa" lại trở thành bài toán cân bằng đơn giản.
  ],
)

#vp-figure(
  hinh-hqc(),
  caption: [Hình 4. (a) Trong toa xe tăng tốc, quả nặng chịu thêm $bold(F)_("qt") = -m bold(a)$; (b) vật nằm yên trên bàn quay: trong hệ quay, lực li tâm $m omega^2 r$ cân bằng với ma sát nghỉ.],
)

== 5. Động lực học chuyển động tròn

#vp-knowledge-box(
  type: "theorem",
  title: "Lực hướng tâm, khúc cua nghiêng và điều kiện rời mặt tựa",
  color: rgb("#0f4c81"),
  content: [
    1. *Hệ tọa độ tự nhiên:* $F_t = m thin d v slash d t$ (tiếp tuyến), $F_n = m v^2 slash rho$ (pháp tuyến, $rho$ là bán kính cong). "Lực hướng tâm" không phải một loại lực mới mà là *tổng hình chiếu* các lực lên phương pháp tuyến.
    2. *Khúc cua nghiêng góc $alpha$* bán kính $R$ (Hình 5a): không cần ma sát khi $v_0^2 = g R tan alpha$. Có ma sát hệ số $mu = tan phi$, xe không trượt khi
       $ g R tan(alpha - phi) <= v^2 <= g R tan(alpha + phi) $
       (cận dưới bằng 0 nếu $alpha <= phi$) — vì hợp lực $bold(N) + bold(F)_("ms")$ phải lệch khỏi pháp tuyến không quá $phi$.
    3. *Rời mặt tựa khi $N = 0$.* Muốn biết vật có rời mặt hay không, tìm điểm có $N$ nhỏ nhất trên quỹ đạo giả định "không rời"; kết hợp *bảo toàn năng lượng* để có $v$, rồi định luật II theo phương pháp tuyến để có $N$. Hai kết quả kinh điển:
       - Vật nhỏ trượt không vận tốc đầu từ đỉnh bán cầu nhẵn rời mặt cầu khi $cos theta = 2 slash 3$ (Hình 5b), độc lập với $g$ và $R$.
       - Vật trượt trong vòng xiếc nhẵn bán kính $R$ đi hết vòng khi vận tốc ở điểm thấp nhất $v_0 >= sqrt(5 g R)$.
    4. *Con lắc nón:* quả nặng quay đều trên đường tròn nằm ngang, dây dài $ell$ lệch góc $theta$: $omega^2 = g slash (ell cos theta)$; chỉ có $theta != 0$ khi $omega^2 > g slash ell$.
  ],
)

#vp-figure(
  hinh-tron(),
  caption: [Hình 5. (a) Trên khúc cua nghiêng, hợp lực của $bold(N)$ và $bold(P)$ đóng vai trò lực hướng tâm; (b) vật rời bán cầu tại điểm $cos theta = 2 slash 3$ rồi chuyển động như vật ném xiên.],
)

== 6. Lực cản của môi trường

#vp-knowledge-box(
  type: "theorem",
  title: "Hai chế độ cản và vận tốc giới hạn",
  color: rgb("#0f4c81"),
  content: [
    1. *Cản nhớt* (vật nhỏ, chậm): $F_c = k v$ (quả cầu: $k = 6 pi eta r$ — định luật Stokes). *Cản quán tính* (vật lớn, nhanh): $F_c = c v^2$ với $c = frac(1, 2) C rho S$. Thực tế thường nằm giữa hai chế độ; số Reynolds quyết định chế độ nào trội.
    2. *Vận tốc cực trị khi gia tốc bằng 0*: rơi trong không khí đạt vận tốc giới hạn $v_t = m g slash k$ hoặc $v_t = sqrt(m g slash c)$.
    3. *Cản tuyến tính:* phương trình tuyến tính nên các trục *độc lập* với nhau:
       $ v(t) = v_t (1 - e^(-t slash tau)), quad tau = m slash k. $
       Vật trượt tự do chỉ chịu cản $k v$ đi thêm được quãng đường $s = m v_0 slash k$ rồi dừng.
    4. *Cản bình phương:* dùng $a = v thin d v slash d x$ khi cần $v$ theo quãng đường:
       $ v^2 = v_t^2 (1 - e^(-2 g x slash v_t^2)) quad "(rơi từ nghỉ)," quad v(t) = v_t tanh frac(g t, v_t). $
       Ném thẳng đứng lên với $v_0$: độ cao cực đại $h = frac(v_t^2, 2 g) ln (1 + v_0^2 slash v_t^2)$. Các trục *không độc lập* vì $v^2 = v_x^2 + v_y^2$.
    5. *Kiểm tra:* với lực cản, thời gian lên luôn ngắn hơn thời gian xuống và vận tốc chạm đất nhỏ hơn vận tốc ném.
  ],
)

#vp-figure(
  hinh-luc-can(),
  caption: [Hình 6. Vận tốc rơi theo thời gian với hai loại lực cản có cùng vận tốc giới hạn: cản bình phương "bật" lên $v_t$ nhanh hơn.],
)

== 7. Động lượng, khối tâm và hệ có khối lượng thay đổi

#vp-knowledge-box(
  type: "theorem",
  title: "Định lí khối tâm và phương trình cho hệ mở",
  color: rgb("#0f4c81"),
  content: [
    1. *Định lí chuyển động khối tâm:* $sum bold(F)_("ngoài") = frac(d bold(P), d t) = M bold(a)_C$ — nội lực không ảnh hưởng chuyển động của khối tâm. Nếu ngoại lực triệt tiêu theo một phương thì động lượng theo phương đó bảo toàn.
    2. *Va chạm, nảy, giật dây:* lực tương tác rất lớn trong thời gian rất ngắn nên có thể bỏ qua các lực thông thường (trọng lực, ma sát) khi viết xung lượng $bold(F) Delta t = Delta bold(p)$.
    3. *Hệ có khối lượng thay đổi* (hệ mở):
       $ bold(F) = frac(d bold(P), d t) + (sum "dòng động lượng đi ra") - (sum "dòng động lượng đi vào"). $
       Hai dạng thường gặp:
       - Vật nhận thêm khối lượng *đang đứng yên*: $bold(F) = frac(d (m bold(v)), d t) = m frac(d bold(v), d t) + bold(v) frac(d m, d t)$.
       - Tên lửa phụt khí với vận tốc $u$ đối với tên lửa: $m frac(d v, d t) = F + u lr(|frac(d m, d t)|)$; không ngoại lực thì $Delta v = u ln (m_0 slash m)$ (công thức Tsiolkovsky).
    4. *Băng tải nhận cát* với lưu lượng $mu$ và chạy đều với tốc độ $v$ (Hình 7a): lực kéo $F = mu v$, công suất $P = mu v^2$, nhưng động năng cát chỉ tăng $mu v^2 slash 2$ — *một nửa* công suất biến thành nhiệt do cát trượt trên băng.
    5. *Xích rơi lên cân* (Hình 7b): khi đã rơi được đoạn $x$, cân chỉ $N = 3 lambda g x$ ($lambda$ là khối lượng một đơn vị dài): $lambda g x$ là trọng lượng phần nằm trên cân, $2 lambda g x$ là dòng động lượng $lambda v^2$ của các mắt xích bị dừng lại.
  ],
)

#vp-figure(
  hinh-bien-doi(),
  caption: [Hình 7. Hai hệ có khối lượng thay đổi: (a) cát rơi lên băng tải chạy đều; (b) xích rơi tự do lên đĩa cân.],
)

== 8. Năng lượng và tọa độ suy rộng — công cụ hỗ trợ động lực học

#vp-knowledge-box(
  type: "theorem",
  title: "Khi nào nên dùng năng lượng thay cho lực",
  color: rgb("#0f4c81"),
  content: [
    1. *Định lí động năng:* $Delta K = A$ (tổng công của mọi lực, kể cả nội lực không cân bằng công như ma sát trượt). Nếu năng lượng bảo toàn hoặc tính được độ biến thiên, *hãy viết ngay*: nó cho vận tốc, từ đó có gia tốc hướng tâm và phản lực.
    2. *Phương pháp tọa độ suy rộng:* nếu trạng thái hệ mô tả bởi một tọa độ $xi$, thế năng $Pi(xi)$ và động năng $K = frac(1, 2) cal(M) dot(xi)^2$ với $cal(M)$ là hằng số (tổ hợp khối lượng), thì đạo hàm định luật bảo toàn năng lượng cho ngay
       $ dot.double(xi) = -frac(Pi'(xi), cal(M)). $
       Ví dụ máy Atwood $m_1 > m_2$: $xi = x$, $Pi = -(m_1 - m_2) g x$, $cal(M) = m_1 + m_2$, nên $a = (m_1 - m_2) g slash (m_1 + m_2)$ — không cần lực căng.
    3. *Công ma sát trên đường cong khi đi chậm:* $N approx m g cos theta$ nên $d A_("ms") = mu m g cos theta thin d s = mu m g thin d x$. Tổng công ma sát chỉ phụ thuộc *quãng đường theo phương ngang* $s$: người trượt tuyết đi chậm từ $A$ dừng tại $B$ thì độ chênh cao $h = mu s$, bất kể hình dạng dốc (Hình 8 — IPhO 1996).
    4. *Cảnh giác:* nếu một bài toán giải được *riêng bằng* bảo toàn động lượng *hoặc riêng bằng* bảo toàn năng lượng mà hai đáp số khác nhau, thì một trong hai *không* bảo toàn. Các quá trình như va chạm mềm, xích cuộn bị giật, cát rơi lên băng tải *bắt buộc* tỏa nhiệt.
  ],
)

#vp-figure(
  hinh-truot-tuyet(),
  caption: [Hình 8. Trên mỗi đoạn nhỏ, công ma sát bằng $mu m g$ nhân hình chiếu ngang $d x$; cộng lại được $mu m g s$.],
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
      [Dây, ròng rọc, nêm, vật tì vào nhau], [Phương trình liên kết (mục 2)],
      ["Nằm yên trên…", "không trượt"], [Hệ quy chiếu gắn vật đó, nón ma sát (mục 3, 4)],
      [Vật trên đĩa, ống, vòng quay đều], [Hệ quay, lực li tâm (mục 4)],
      [Hỏi lực ép, điều kiện rời mặt], [Năng lượng $->$ $v$ $->$ $N$ (mục 5, 8)],
      [Rơi lâu, "vận tốc ổn định"], [Vận tốc giới hạn: $a = 0$ (mục 6)],
      [Cát, xích, tên lửa, giọt mưa], [Phương trình hệ mở (mục 7)],
      [Một bậc tự do, hỏi gia tốc], [Tọa độ suy rộng (mục 8)],
      [Hỏi lực ngay sau khi thả/cắt dây], [$v = 0$, chỉ có gia tốc tiếp tuyến (mục 1)],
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

// Ví dụ 1: Máy Atwood kép (Morin 3.2)
#vp-question(
  [*(Máy Atwood kép — liên kết dây)* Ròng rọc cố định có vắt một sợi dây: một đầu treo vật $m_1$, đầu kia treo một ròng rọc động; qua ròng rọc động vắt sợi dây thứ hai treo hai vật $m_2$ và $m_3$ (hình). Dây và ròng rọc nhẹ, bỏ qua ma sát. Tìm gia tốc của $m_1$ và lực căng dây trên. Khi nào $m_1$ đứng yên?
    #align(center, hinh-atwood-kep())],
  type: "essay",
  sol: [
    Chọn chiều dương hướng xuống. Gọi $a_1$ là gia tốc của $m_1$; dây trên không giãn nên ròng rọc động có gia tốc $-a_1$. Gọi $b$ là gia tốc của $m_2$ *đối với* ròng rọc động, thì $m_3$ có gia tốc tương đối $-b$:
    $ a_2 = -a_1 + b, quad a_3 = -a_1 - b. $
    Ròng rọc động nhẹ nên lực căng dây dưới bằng $T slash 2$ ($T$ là lực căng dây trên). Định luật II:
    $ m_1 a_1 = m_1 g - T, quad m_2 (-a_1 + b) = m_2 g - frac(T, 2), quad m_3 (-a_1 - b) = m_3 g - frac(T, 2). $
    Chia hai phương trình sau cho $m_2$, $m_3$ rồi cộng lại để khử $b$:
    $ -2 a_1 = 2 g - frac(T, 2) (frac(1, m_2) + frac(1, m_3)). $
    Đặt $mu^* = frac(4 m_2 m_3, m_2 + m_3)$ thì phương trình trên thành $mu^* a_1 = -mu^* g + T$: *cụm ròng rọc động cùng $m_2$, $m_3$ tác dụng như một vật có khối lượng $mu^*$* treo ở đầu kia. Kết hợp với phương trình của $m_1$:
    $ a_1 = g frac(m_1 - mu^*, m_1 + mu^*) = g frac(m_1 (m_2 + m_3) - 4 m_2 m_3, m_1 (m_2 + m_3) + 4 m_2 m_3), quad T = frac(8 m_1 m_2 m_3 g, m_1 (m_2 + m_3) + 4 m_2 m_3). $
    $m_1$ đứng yên khi $m_1 = mu^*$, tức $frac(4, m_1) = frac(1, m_2) + frac(1, m_3)$. Chú ý: khi $m_2 = m_3 = m$ thì $mu^* = 2 m$ — đúng tổng khối lượng; nhưng khi $m_2 != m_3$ thì $mu^* < m_2 + m_3$ vì hai vật dưới chuyển động có gia tốc, "nặng" kém hơn khi đứng yên.
  ],
)

// Ví dụ 2: Nêm di động (Zhou M3 Problem 4; KK)
#vp-question(
  [*(Nêm di động — hệ quy chiếu gắn nêm)* Nêm khối lượng $M$, góc nghiêng $alpha$ đặt trên sàn nằm ngang nhẵn. Thả nhẹ vật nhỏ $m$ trên mặt nêm nhẵn (Hình 2b). Tìm gia tốc của nêm, gia tốc của vật đối với nêm và áp lực giữa vật và nêm. Kiểm tra các trường hợp giới hạn.],
  type: "essay",
  sol: [
    Gọi $A$ là gia tốc của nêm (sang phải). *Trong hệ quy chiếu gắn với nêm*, vật chịu trọng lực $m g$, phản lực $N$ vuông góc mặt nêm và lực quán tính $m A$ hướng sang trái; vật chỉ trượt dọc mặt nêm với gia tốc $a'$.

    *Theo pháp tuyến* (vật không rời mặt nêm): lực quán tính có thành phần $m A sin alpha$ hướng ra khỏi mặt nêm, nên
    $ N = m g cos alpha - m A sin alpha. $
    *Đối với nêm* (trong hệ quy chiếu đất): thành phần nằm ngang của áp lực vật đè lên nêm là $N sin alpha$, nên $M A = N sin alpha$. Giải hệ:
    $ A = frac(m g sin alpha cos alpha, M + m sin^2 alpha), quad N = frac(M m g cos alpha, M + m sin^2 alpha). $
    *Dọc mặt nêm:* $m a' = m g sin alpha + m A cos alpha$, suy ra
    $ a' = frac((M + m) g sin alpha, M + m sin^2 alpha). $
    *Kiểm tra:* $M -> infinity$ thì $A -> 0$, $a' -> g sin alpha$, $N -> m g cos alpha$ (nêm cố định). $M -> 0$ thì $a' -> g slash sin alpha$, $N -> 0$: nêm không khối lượng không thể đẩy vật, vật rơi tự do theo phương thẳng đứng và nêm bị "trượt khỏi" bên dưới. Lưu ý $N < m g cos alpha$: dùng $N = m g cos alpha$ cho nêm di động là lỗi thường gặp.
  ],
)

// Ví dụ 3: Lực kéo nhỏ nhất trên dốc — góc ma sát
#vp-question(
  [*(Góc ma sát — lực kéo nhỏ nhất)* Cần kéo một vật $m = 10 thin "kg"$ chuyển động đều lên một dốc nghiêng góc $alpha = 30 degree$, hệ số ma sát $mu = 0,4$. Lực kéo $bold(F)$ hợp với mặt dốc góc $beta$ (hình). Tìm $beta$ để lực kéo nhỏ nhất và giá trị nhỏ nhất đó. Lấy $g = 9,8 thin "m/s"^2$.
    #align(center, hinh-keo-nghieng())],
  type: "essay",
  sol: [
    *Cách 1 (đại số).* Chiếu lên phương dọc dốc và pháp tuyến:
    $ F cos beta = m g sin alpha + mu N, quad N = m g cos alpha - F sin beta, $
    nên $F = frac(m g (sin alpha + mu cos alpha), cos beta + mu sin beta)$. Mẫu số đạt cực đại $sqrt(1 + mu^2)$ khi $tan beta = mu$, tức $beta = phi$ (góc ma sát).

    *Cách 2 (nón ma sát).* Vật đang trượt nên phản lực toàn phần $bold(R)$ lệch pháp tuyến đúng góc $phi$ về phía dưới dốc — phương của $bold(R)$ đã biết. Tam giác lực $bold(P) + bold(R) + bold(F) = bold(0)$ có cạnh $bold(P)$ cố định, cạnh $bold(R)$ có phương cố định, nên $bold(F)$ ngắn nhất khi vuông góc với $bold(R)$. Góc giữa $bold(P)$ và phương của $bold(R)$ bằng $alpha + phi$, do đó
    $ F_min = m g sin(alpha + phi), quad beta = phi. $
    *Số:* $phi = arctan 0,4 approx 21,8 degree$; $F_min = 98 sin 51,8 degree approx 77,0 thin "N"$. So sánh: kéo song song mặt dốc ($beta = 0$) cần $F = m g (sin alpha + mu cos alpha) approx 82,9 thin "N"$.
  ],
)

// Ví dụ 4: Ván và vật — các khả năng trượt
#vp-question(
  [*(Hệ vật chồng — xét mọi khả năng trượt)* Tấm ván khối lượng $M$ đặt trên sàn nhẵn; trên ván có vật $m$, hệ số ma sát giữa vật và ván là $mu$. Kéo ván bằng lực nằm ngang $F$ (hình). Tìm gia tốc của vật và ván theo $F$, và lực ma sát giữa chúng.
    #align(center, hinh-van-vat())],
  type: "essay",
  sol: [
    *Giả thiết 1: vật không trượt trên ván.* Coi cả hệ là một vật: $a = frac(F, M + m)$. Lực duy nhất làm $m$ tăng tốc là ma sát nghỉ: $F_("ms") = m a = frac(m F, M + m)$. Giả thiết đúng khi $F_("ms") <= mu m g$, tức
    $ F <= mu (M + m) g. $
    *Giả thiết 2: vật trượt trên ván* (khi $F > mu (M + m) g$). Ma sát trượt $mu m g$ hướng về phía trước đối với vật, ngược lại đối với ván:
    $ a_m = mu g, quad a_M = frac(F - mu m g, M) > mu g. $
    Có thể kiểm tra $a_M > a_m$ đúng khi $F > mu (M + m) g$ — hai giả thiết "nối" liền nhau tại $F = mu (M + m) g$. Đồ thị $a_m (F)$ là đường thẳng qua gốc rồi nằm ngang ở mức $mu g$; $a_M (F)$ gãy lên với hệ số góc $1 slash M$.

    *Bài học:* nếu kéo *vật trên* thay vì ván, ngưỡng trượt là $F = mu m g (1 + m slash M)$ — khác hẳn. Luôn tìm lực ma sát *cần thiết* rồi so với $mu N$.
  ],
)

// Ví dụ 5: Vật trên nêm có gia tốc (Kalda pr 5)
#vp-question(
  [*(Trọng trường hiệu dụng)* Một nêm góc nghiêng $alpha$ được đẩy cho chuyển động trên mặt ngang với gia tốc $a$ hướng về phía mặt nghiêng (hình). Một vật nhỏ nằm trên mặt nêm. Hệ số ma sát giữa vật và nêm phải thỏa mãn điều kiện gì để vật nằm yên đối với nêm?
    #align(center, hinh-nem-gia-toc())],
  type: "essay",
  sol: [
    Trong hệ quy chiếu gắn với nêm, vật chịu trọng lực và lực quán tính $m a$ (ngược chiều gia tốc của nêm). Gộp thành *trọng trường hiệu dụng* $bold(g)_("hd") = bold(g) - bold(a)$: độ lớn $sqrt(g^2 + a^2)$, lệch khỏi phương thẳng đứng góc $beta$ với $tan beta = a slash g$, về phía làm vật ép vào mặt nêm.

    Bài toán trở thành: vật nằm yên trên một "mặt dốc" mà trọng trường hiệu dụng hợp với pháp tuyến góc $|alpha - beta|$. Vật đứng yên khi phản lực toàn phần (cân bằng với $m bold(g)_("hd")$) nằm trong nón ma sát:
    $ |alpha - beta| <= phi quad <=> quad mu >= |tan(alpha - beta)| = frac(|g sin alpha - a cos alpha|, g cos alpha + a sin alpha). $
    *Biện luận:* $a < g tan alpha$: vật có xu hướng trượt *xuống*; $a = g tan alpha$: vật nằm yên kể cả khi không có ma sát ($bold(g)_("hd")$ vuông góc mặt nêm); $a > g tan alpha$: vật có xu hướng trượt *lên* dốc, ma sát hướng xuống.
  ],
)

// Ví dụ 6: Vật trong trụ quay ngang (Kalda pr 6a)
#vp-question(
  [*(Hệ quy chiếu quay)* Một hình trụ bán kính $R$ quay đều quanh trục nằm ngang của nó với tốc độ góc $omega$. Một vật nhỏ nằm trên mặt trong của trụ, hệ số ma sát $mu$ (hình). Tìm điều kiện của $omega$ để vật không trượt đối với trụ ở mọi vị trí. Ở vị trí nào vật dễ trượt nhất? Áp dụng: $R = 0,5 thin "m"$, $mu = 0,5$.
    #align(center, hinh-tru-quay())],
  type: "essay",
  sol: [
    Trong hệ quay cùng trụ, vật đứng yên nên không có lực Coriolis; vật chịu trọng lực, lực li tâm $m omega^2 R$ hướng ra xa trục, phản lực $N$ hướng vào trục và ma sát nghỉ tiếp tuyến. Gọi $theta$ là góc giữa bán kính tới vật và phương thẳng đứng hướng xuống.

    *Theo bán kính:* $N = m omega^2 R + m g cos theta$. *Theo tiếp tuyến:* ma sát cân bằng thành phần tiếp tuyến của trọng lực, $F_("ms") = m g |sin theta|$. Điều kiện không trượt $F_("ms") <= mu N$ ở mọi $theta$:
    $ frac(omega^2 R, g) >= max_theta (frac(|sin theta|, mu) - cos theta) = sqrt(1 + frac(1, mu^2)). $
    (Cực đại của $A sin theta - cos theta$ bằng $sqrt(A^2 + 1)$, đạt khi $tan theta = -1 slash mu$.) Vậy
    $ omega >= sqrt(frac(g sqrt(1 + mu^2), mu R)). $
    Vị trí nguy hiểm nhất $theta^* = 90 degree + phi$ — ở *nửa trên* trụ, phía trên phương ngang một góc $phi$, không phải ở điểm cao nhất (ở đó ma sát không cần thiết). Điều kiện này cũng bảo đảm $N > 0$ ở mọi vị trí. *Số:* $omega_min = sqrt("9,8" dot sqrt("1,25") slash "0,25") approx 6,6 thin "rad/s"$, $theta^* approx 117 degree$.
  ],
)

// Ví dụ 7: Khúc cua nghiêng có ma sát
#vp-question(
  [*(Khúc cua nghiêng)* Một đoạn đường cong bán kính $R = 100 thin "m"$ có mặt đường nghiêng góc $alpha = 15 degree$ về phía tâm cua; hệ số ma sát giữa lốp và mặt đường $mu = 0,3$. Tìm tốc độ "lí tưởng" (không cần ma sát) và khoảng tốc độ để xe không trượt ngang. Lấy $g = 9,8 thin "m/s"^2$.],
  type: "essay",
  sol: [
    Xe chuyển động tròn đều trên đường tròn nằm ngang nên hợp lực bằng $m v^2 slash R$ hướng vào tâm. Phản lực toàn phần $bold(R)_("tp")$ (gồm $N$ và ma sát) cân bằng với trọng lực theo phương thẳng đứng và cung cấp lực hướng tâm theo phương ngang, nên nó hợp với phương thẳng đứng góc $gamma$ với $tan gamma = v^2 slash (g R)$. Pháp tuyến mặt đường lệch phương thẳng đứng góc $alpha$ (Hình 5a); điều kiện không trượt: $|gamma - alpha| <= phi$.

    *Không cần ma sát:* $gamma = alpha$, $v_0 = sqrt(g R tan alpha) = sqrt(980 tan 15 degree) approx 16,2 thin "m/s"$ ($approx 58 thin "km/h"$).

    *Có ma sát:* $phi = arctan 0,3 approx 16,7 degree > alpha$ nên không có tốc độ tối thiểu (xe đứng yên trên mặt nghiêng vẫn không trượt). Tốc độ tối đa:
    $ v_max = sqrt(g R tan(alpha + phi)) = sqrt(980 dot tan "31,7"degree) approx 24,6 thin "m/s" approx 89 thin "km/h". $
    Dạng đại số tương đương: $v_max^2 = g R frac(tan alpha + mu, 1 - mu tan alpha)$, $v_min^2 = g R frac(tan alpha - mu, 1 + mu tan alpha)$.
  ],
)

// Ví dụ 8: Ném thẳng đứng với lực cản bình phương
#vp-question(
  [*(Lực cản bình phương)* Một quả bóng khối lượng $m$ được ném thẳng đứng lên với vận tốc $v_0$; lực cản không khí $F_c = c v^2$. Gọi $v_t = sqrt(m g slash c)$ là vận tốc giới hạn. Tìm độ cao cực đại, thời gian đi lên và vận tốc khi bóng rơi trở về điểm ném.],
  type: "essay",
  sol: [
    *Đi lên* (lực cản hướng xuống): $m frac(d v, d t) = -m g - c v^2$, tức $frac(d v, d t) = -g (1 + frac(v^2, v_t^2))$. Dùng $frac(d v, d t) = v frac(d v, d y)$:
    $ integral_(v_0)^0 frac(v thin d v, 1 + v^2 slash v_t^2) = -g h quad => quad h = frac(v_t^2, 2 g) ln (1 + frac(v_0^2, v_t^2)). $
    Tích phân trực tiếp theo thời gian: $t_("lên") = frac(v_t, g) arctan frac(v_0, v_t)$.

    *Đi xuống* (lực cản hướng lên): $v frac(d v, d y') = g (1 - frac(v^2, v_t^2))$ với $y'$ đo xuống, nên $v^2 = v_t^2 (1 - e^(-2 g y' slash v_t^2))$. Thay $y' = h$, $e^(-2 g h slash v_t^2) = frac(v_t^2, v_t^2 + v_0^2)$:
    $ v_("về") = frac(v_0 v_t, sqrt(v_0^2 + v_t^2)) < v_0. $
    *Kiểm tra:* $v_t -> infinity$ (không lực cản) thì $h -> v_0^2 slash (2 g)$, $v_("về") -> v_0$. Với $v_0 >> v_t$: $v_("về") -> v_t$ — ném mạnh đến đâu, bóng cũng chỉ rơi về với vận tốc giới hạn.
  ],
)

// Ví dụ 9: Xích rơi lên cân (KK 4.11)
#vp-question(
  [*(Hệ có khối lượng thay đổi)* Một sợi xích mềm khối lượng $M$, dài $ell$ được treo thẳng đứng sao cho đầu dưới vừa chạm đĩa cân. Thả xích. Tìm số chỉ của cân khi đầu trên đã rơi được đoạn $x$ (Hình 7b). Số chỉ lớn nhất bằng bao nhiêu lần trọng lượng xích?],
  type: "essay",
  sol: [
    Xích mềm nên phần chưa chạm cân *rơi tự do* (các mắt xích không kéo nhau): khi đầu trên đã rơi đoạn $x$, phần đang rơi có vận tốc $v = sqrt(2 g x)$. Đặt $lambda = M slash ell$.

    Lực của cân lên xích gồm hai phần: đỡ phần đã nằm yên trên cân, khối lượng $lambda x$, cần lực $lambda g x$; và dừng các mắt xích đang đến: trong thời gian $d t$ có khối lượng $lambda v thin d t$ với động lượng $lambda v^2 thin d t$ bị triệt tiêu, cần lực $lambda v^2 = 2 lambda g x$. Vậy
    $ N = lambda g x + lambda v^2 = 3 lambda g x = 3 M g frac(x, ell). $
    Số chỉ tăng tuyến tính, đạt cực đại $3 M g$ ngay trước khi mắt xích cuối chạm cân, rồi đột ngột giảm còn $M g$.

    *Kiểm tra bằng định lí động lượng cho cả xích:* động lượng của xích là $P = lambda (ell - x) v$ (chỉ phần đang rơi chuyển động) và $M g - N = frac(d P, d t)$. Với $dot(x) = v$, $dot(v) = g$: $frac(d P, d t) = lambda (ell - x) g - lambda v^2$, nên $N = M g - lambda (ell - x) g + lambda v^2 = 3 lambda g x$.
  ],
)

// Ví dụ 10: Dây duỗi thẳng và xích cuộn tuột qua lỗ (Zhou M3 Problem 16)
#vp-question(
  [*(Tọa độ suy rộng và quá trình không đàn hồi)* Một dây đồng chất dài $ell$, khối lượng $M$ nằm trên mặt bàn nhẵn, một đoạn rất ngắn thò xuống qua một lỗ nhỏ. Thả dây. Tìm vận tốc của dây khi đầu cuối vừa tuột qua lỗ trong hai trường hợp: (a) dây duỗi thẳng trên bàn (mọi phần của dây chuyển động cùng tốc độ); (b) dây là sợi xích xếp thành đống sát miệng lỗ (mỗi mắt xích đứng yên cho tới khi bị giật đi). Phần năng lượng mất mát trong trường hợp (b) là bao nhiêu?
    #align(center, hinh-day-qua-lo())],
  type: "essay",
  sol: [
    Gọi $x$ là chiều dài phần thò qua lỗ, $lambda = M slash ell$.

    *(a)* Mọi điểm của dây có cùng tốc độ $v = dot(x)$, nên $K = frac(1, 2) M dot(x)^2$; thế năng phần treo $Pi = -frac(1, 2) lambda g x^2$. Theo phương pháp tọa độ suy rộng:
    $ dot.double(x) = -frac(Pi'(x), M) = frac(g, ell) x quad => quad x(t) = x_0 cosh (t sqrt(g slash ell)). $
    Năng lượng bảo toàn: $frac(1, 2) M v^2 = frac(1, 2) lambda g ell^2$ (khi $x = ell$), nên $v_a = sqrt(g ell)$.

    *(b)* Chỉ phần treo (khối lượng $lambda x$) chuyển động; mỗi mắt xích bị giật đột ngột từ nghỉ — *va chạm mềm*, năng lượng không bảo toàn. Dùng phương trình cho hệ mở (động lượng của phần treo tăng vì trọng lực):
    $ frac(d (lambda x v), d t) = lambda x g quad => quad v^2 + x v frac(d v, d x) = g x. $
    Thử $v^2 = k x$: $k x + frac(k, 2) x = g x$, nên $k = frac(2 g, 3)$. Vậy $v_b = sqrt(2 g ell slash 3) < v_a$, và phần treo rơi với gia tốc không đổi $g slash 3$.

    *Mất mát:* thế năng giải phóng bằng $frac(1, 2) M g ell$ trong cả hai trường hợp; động năng cuối của (b) là $frac(1, 2) M v_b^2 = frac(1, 3) M g ell$. Phần mất mát $frac(1, 6) M g ell$ — đúng *một phần ba* thế năng giải phóng — biến thành nhiệt trong các "va chạm" giật mắt xích.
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
#vp-instructions(reset: true)[Vận dụng các phương pháp ở Phần I để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển). Với mỗi kết quả, hãy kiểm tra thứ nguyên và ít nhất một trường hợp giới hạn.]

// Bài 1
#vp-question(
  [Vật $m_1$ nằm trên mặt bàn nằm ngang, hệ số ma sát $mu$. Sợi dây nhẹ không giãn nối $m_1$ vắt qua ròng rọc cố định ở mép bàn, vòng qua một ròng rọc động mang vật $m_2$ rồi buộc vào giá cố định $D$; các đoạn dây treo thẳng đứng (hình). Ròng rọc nhẹ, bỏ qua ma sát ở ròng rọc. \
    a) Tìm điều kiện để hệ chuyển động. \
    b) Tìm gia tốc của mỗi vật và lực căng dây. Áp dụng: $m_1 = 2 thin "kg"$, $m_2 = 3 thin "kg"$, $mu = 0,2$, $g = 9,8 thin "m/s"^2$.
    #align(center, hinh-bai-rr())],
  type: "essay",
  sol: [
    *Liên kết:* khi $m_1$ đi được $x_1$ về phía mép bàn, hai nhánh dây treo ròng rọc động mỗi nhánh dài thêm $x_1 slash 2$, nên $a_2 = a_1 slash 2$ ($m_2$ đi xuống).

    a) Hệ đứng yên khi lực căng $T = m_2 g slash 2$ không vượt quá ma sát nghỉ cực đại $mu m_1 g$. Hệ chuyển động khi $m_2 > 2 mu m_1$.

    b) Định luật II:
    $ T - mu m_1 g = m_1 a_1, quad m_2 g - 2 T = m_2 frac(a_1, 2). $
    Khử $T$: $a_1 (2 m_1 + frac(m_2, 2)) = g (m_2 - 2 mu m_1)$, nên
    $ a_1 = frac(2 g (m_2 - 2 mu m_1), 4 m_1 + m_2), quad a_2 = frac(a_1, 2), quad T = frac((2 + mu) m_1 m_2 g, 4 m_1 + m_2). $
    *Số:* $a_1 = (2 dot 9,8 dot 2,2)/11 = 3,92 thin "m/s"^2$, $a_2 = 1,96 thin "m/s"^2$, $T = 11,76 thin "N"$. Kiểm tra: $m_2 g - 2 T = 5,88 thin "N" = m_2 a_2$.
  ],
)

// Bài 2
#vp-question(
  [Nêm khối lượng $M$, góc nghiêng $alpha$ đặt trên sàn nằm ngang nhẵn; trên mặt nêm có vật nhỏ $m$, hệ số ma sát giữa vật và nêm là $mu = tan phi$. Tác dụng lên nêm lực $F$ nằm ngang hướng về phía mặt nghiêng (như Ví dụ 5). Tìm các giá trị của $F$ để vật nằm yên đối với nêm. Xét riêng trường hợp không có ma sát.],
  type: "essay",
  sol: [
    Khi vật nằm yên đối với nêm, cả hệ có chung gia tốc $a = F slash (M + m)$. Theo Ví dụ 5, vật nằm yên khi trọng trường hiệu dụng lệch pháp tuyến không quá $phi$, tức góc $beta$ với $tan beta = a slash g$ thỏa mãn $alpha - phi <= beta <= alpha + phi$. Vậy
    $ (M + m) g tan(alpha - phi) <= F <= (M + m) g tan(alpha + phi), $
    với cận dưới thay bằng 0 nếu $alpha <= phi$ và không có cận trên nếu $alpha + phi >= 90 degree$.

    *Không ma sát* ($phi = 0$): chỉ một giá trị $F = (M + m) g tan alpha$. Khi đó phản lực của nêm lên vật bằng $m g slash cos alpha$ — lớn hơn trọng lượng vật.
  ],
)

// Bài 3
#vp-question(
  [*(Kalda)* Một khối hộp nằm trên một mặt dốc góc $alpha$, hệ số ma sát $mu > tan alpha$ (nên khi dốc đứng yên, hộp nằm yên). Mặt dốc bị rung nhanh: nó chuyển động tịnh tiến với vận tốc $bold(u)$ nằm ngang, song song mặt dốc (vuông góc với đường dốc nhất), độ lớn $v$ không đổi, chiều đảo ngược đột ngột sau mỗi khoảng thời gian $tau$ với $g tau << v$. Tìm vận tốc trung bình $w$ của hộp đối với dốc. _Gợi ý: làm trong hệ quy chiếu gắn với dốc._],
  type: "essay",
  sol: [
    Vì $g tau << v$, trong mỗi khoảng $tau$ ma sát chỉ kịp làm vận tốc ngang của hộp (đối với đất) thay đổi một lượng cỡ $mu g tau << v$: hộp gần như đứng yên theo phương ngang trong khi dốc chạy qua lại. Vậy *đối với dốc*, hộp luôn trượt ngang với tốc độ $approx v$, cộng thêm vận tốc trượt chậm $w$ xuôi theo đường dốc nhất.

    Ma sát trượt có độ lớn $mu m g cos alpha$, ngược chiều vận tốc tương đối $(plus.minus v, w)$. Thành phần của nó theo đường dốc nhất là $mu m g cos alpha dot frac(w, sqrt(v^2 + w^2)) approx mu m g cos alpha dot frac(w, v)$. Theo đường dốc nhất, hộp trượt đều (trung bình) khi thành phần này cân bằng $m g sin alpha$:
    $ w = frac(v tan alpha, mu). $
    Vì $mu > tan alpha$ nên $w < v$, phù hợp giả thiết. Đây chính là hiện tượng "ma sát khô hóa nhớt" (mục 3): rung ngang làm vật bò xuống dốc dù tĩnh thì nằm yên.
  ],
)

// Bài 4
#vp-question(
  [Một vòng tròn bán kính $R$ quay đều với tốc độ góc $omega$ quanh đường kính thẳng đứng. Một hạt cườm nhỏ khối lượng $m$ xâu vào vòng, trượt không ma sát (hình). \
    a) Tìm các vị trí cân bằng của hạt đối với vòng (theo góc $theta$ tính từ điểm thấp nhất). \
    b) Xét tính bền của các vị trí cân bằng. \
    c) Tìm tần số góc dao động nhỏ quanh vị trí cân bằng bền khi $omega^2 > g slash R$.
    #align(center, hinh-bai-vong())],
  type: "essay",
  sol: [
    Trong hệ quay cùng vòng, hạt chịu trọng lực, lực li tâm $m omega^2 R sin theta$ (nằm ngang, ra xa trục) và phản lực của vòng (vuông góc với vòng). Thế năng hiệu dụng
    $ U(theta) = -m g R cos theta - frac(1, 2) m omega^2 R^2 sin^2 theta. $

    a) $U'(theta) = m R sin theta (g - omega^2 R cos theta) = 0$: $theta = 0$, $theta = pi$, và $cos theta_0 = frac(g, omega^2 R)$ (chỉ tồn tại khi $omega^2 > g slash R$).

    b) $U''(theta) = m g R cos theta - m omega^2 R^2 cos 2 theta$.
    - $theta = 0$: $U'' = m R (g - omega^2 R)$: bền khi $omega^2 < g slash R$, không bền khi $omega^2 > g slash R$.
    - $theta = pi$: luôn không bền.
    - $theta_0$: $U'' = m omega^2 R^2 sin^2 theta_0 > 0$: bền.
    Khi $omega$ vượt qua $sqrt(g slash R)$, vị trí thấp nhất mất bền và hạt dịch ra vị trí lệch $theta_0$ — một ví dụ về "phân nhánh".

    c) Động năng trong hệ quay $frac(1, 2) m R^2 dot(theta)^2$ (lực Coriolis không sinh công), nên
    $ Omega^2 = frac(U''(theta_0), m R^2) = omega^2 sin^2 theta_0 = omega^2 (1 - frac(g^2, omega^4 R^2)). $
  ],
)

// Bài 5
#vp-question(
  [Một toa xe trượt xuống một dốc nghiêng góc $alpha$, hệ số ma sát giữa toa và mặt dốc là $mu$ ($mu < tan alpha$). Trên trần toa treo một con lắc đơn khối lượng $m$. Khi dây treo đã ổn định đối với toa, nó lệch khỏi phương vuông góc với mặt dốc một góc $beta$ (hình). Tìm $beta$ và lực căng dây. Dây lệch về phía nào?
    #align(center, hinh-bai-toa())],
  type: "essay",
  sol: [
    Gia tốc của toa (coi toa và con lắc chuyển động cùng nhau) dọc dốc xuống: $a = g (sin alpha - mu cos alpha)$. Trong hệ quy chiếu gắn toa, trọng trường hiệu dụng $bold(g)_("hd") = bold(g) - bold(a)$ có các thành phần:
    - dọc dốc xuống: $g sin alpha - a = mu g cos alpha$;
    - vuông góc mặt dốc: $g cos alpha$.
    Dây treo nằm dọc $bold(g)_("hd")$, nên
    $ tan beta = frac(mu g cos alpha, g cos alpha) = mu, quad T = m g_("hd") = m g cos alpha sqrt(1 + mu^2). $
    Dây lệch về phía *xuôi dốc* (phía trước toa). Đẹp ở chỗ: đo $beta$ là đo được hệ số ma sát. Kiểm tra: $mu = 0$ thì dây vuông góc mặt dốc và $T = m g cos alpha$.
  ],
)

// Bài 6
#vp-question(
  [Một vật nhỏ trượt không ma sát trong một vòng xiếc bán kính $R$ đặt trong mặt phẳng thẳng đứng; ở điểm thấp nhất vật có vận tốc $v_0$ (hình). \
    a) Tìm $v_0$ nhỏ nhất để vật đi hết vòng. \
    b) Cho $v_0^2 = 3 g R$. Xác định vị trí $M$ vật rời vòng và vận tốc tại đó. \
    c) Với dữ kiện câu b, vật lên tới độ cao cực đại bao nhiêu so với điểm thấp nhất?
    #align(center, hinh-bai-vong-xiec())],
  type: "essay",
  sol: [
    Gọi $theta$ là góc giữa bán kính tới vật và phương thẳng đứng hướng xuống. Năng lượng: $v^2 = v_0^2 - 2 g R (1 - cos theta)$. Theo phương bán kính hướng vào tâm, trọng lực có hình chiếu $-m g cos theta$, nên
    $ N - m g cos theta = frac(m v^2, R) quad => quad N = frac(m, R) (v_0^2 - 2 g R + 3 g R cos theta). $

    a) $N$ nhỏ nhất ở điểm cao nhất ($cos theta = -1$): $N_min = frac(m, R) (v_0^2 - 5 g R) >= 0$, nên $v_0 >= sqrt(5 g R)$.

    b) $v_0^2 = 3 g R$: $N = m g (1 + 3 cos theta) = 0$ khi $cos theta = -frac(1, 3)$, tức $theta approx 109,5 degree$: điểm $M$ cao hơn tâm vòng $R slash 3$, cao hơn điểm thấp nhất $frac(4 R, 3)$. Tại đó $v^2 = g R (1 + 2 cos theta) = frac(g R, 3)$.

    c) Sau khi rời vòng, vật bay như vật ném xiên với vận tốc tiếp tuyến hợp với phương thẳng đứng góc $theta - 90 degree$; thành phần thẳng đứng $v_y = v sin theta = v frac(2 sqrt(2), 3)$. Độ cao thêm $frac(v_y^2, 2 g) = frac(g R slash 3 dot 8 slash 9, 2 g) = frac(4 R, 27)$. Độ cao cực đại
    $ H = frac(4 R, 3) + frac(4 R, 27) = frac(40 R, 27) approx 1,48 R < 2 R. $
  ],
)

// Bài 7
#vp-question(
  [Một chiếc thuyền khối lượng $m$ đang chạy với vận tốc $v_0$ thì tắt máy. Tìm quãng đường thuyền đi thêm được và vận tốc theo thời gian nếu lực cản của nước \
    a) $F = k v$; #h(1em) b) $F = c v^2$; #h(1em) c) $F = k v + c v^2$. \
    Nhận xét về kết quả câu b.],
  type: "essay",
  sol: [
    a) $m frac(d v, d t) = -k v$: $v = v_0 e^(-k t slash m)$. Dùng $m v frac(d v, d x) = -k v$: $d v = -frac(k, m) d x$, nên $v = v_0 - frac(k x, m)$ và thuyền dừng sau quãng đường hữu hạn $s = frac(m v_0, k)$ (dù thời gian là vô hạn).

    b) $m v frac(d v, d x) = -c v^2$: $v = v_0 e^(-c x slash m)$; theo thời gian $v = frac(v_0, 1 + c v_0 t slash m)$. Vận tốc giảm nhưng quãng đường *tăng vô hạn* (theo $ln t$). Thực tế khi thuyền đã chậm, lực cản chuyển sang chế độ tuyến tính và thuyền dừng.

    c) $m frac(d v, d x) = -(k + c v)$: $x = frac(m, c) ln frac(k + c v_0, k + c v)$, nên
    $ s = frac(m, c) ln (1 + frac(c v_0, k)). $
    Giới hạn $c -> 0$: $s -> m v_0 slash k$ (câu a); $k -> 0$: $s -> infinity$ (câu b).
  ],
)

// Bài 8
#vp-question(
  [*(KK 4.20)* Cát rơi chậm, đều với lưu lượng $mu = d m slash d t$ lên một băng tải nằm ngang chạy với tốc độ không đổi $v$ (Hình 7a). \
    a) Tìm lực và công suất cần thiết để duy trì băng tải chạy đều. \
    b) Chứng minh tốc độ tăng động năng của cát chỉ bằng một nửa công suất ở câu a. \
    c) Giải thích "phần năng lượng bị mất" bằng cách xét trong hệ quy chiếu gắn với băng tải. Áp dụng: $mu = 20 thin "kg/s"$, $v = 2 thin "m/s"$.],
  type: "essay",
  sol: [
    a) Mỗi giây có khối lượng $mu$ cát được tăng tốc từ 0 (theo phương ngang) lên $v$, nên động lượng của hệ "băng + cát" tăng với tốc độ $mu v$: $F = mu v$, $P = F v = mu v^2$.

    b) Động năng cát tăng với tốc độ $frac(d, d t) (frac(1, 2) m v^2) = frac(1, 2) mu v^2 = frac(P, 2)$.

    c) Trong hệ gắn với băng tải, cát rơi xuống với vận tốc ngang $-v$ rồi bị ma sát hãm đến dừng: mỗi giây động năng $frac(1, 2) mu v^2$ biến hết thành nhiệt. Nhiệt lượng (số đo nhiệt độ) không phụ thuộc hệ quy chiếu, nên trong hệ đất cũng có $frac(1, 2) mu v^2$ tỏa ra mỗi giây — đúng phần còn thiếu. Quá trình "cát dính vào băng" là va chạm mềm *bắt buộc* tỏa nhiệt.

    *Số:* $F = 40 thin "N"$, $P = 80 thin "W"$, động năng cát tăng $40 thin "W"$, nhiệt tỏa $40 thin "W"$.
  ],
)

// Bài 9
#vp-question(
  [Nêm khối lượng $M$, góc nghiêng $alpha$, chiều cao $h$ đặt trên sàn nhẵn. Vật nhỏ $m$ trượt không vận tốc đầu từ đỉnh nêm (mặt nêm nhẵn). \
    a) Khi vật tới chân nêm, nêm đã dịch chuyển được bao nhiêu? \
    b) Tìm vận tốc của nêm lúc đó.],
  type: "essay",
  sol: [
    a) Theo phương ngang không có ngoại lực và hệ ban đầu đứng yên nên khối tâm không dịch chuyển ngang. Đối với nêm, vật dịch chuyển ngang $L = h cot alpha$; gọi $X$ là độ dời của nêm (ngược chiều):
    $ M X - m (L - X) = 0 quad => quad X = frac(m h cot alpha, M + m). $

    b) Từ Ví dụ 2, các gia tốc không đổi nên dùng động học: vật đi hết quãng $h slash sin alpha$ dọc mặt nêm với gia tốc $a'$ trong thời gian $t = sqrt(2 h slash (a' sin alpha))$, và $V = A t$:
    $ V = m cos alpha sqrt(frac(2 g h, (M + m)(M + m sin^2 alpha))). $
    Kiểm tra bằng các định luật bảo toàn: động lượng ngang $M V = m (u cos alpha - V)$ và năng lượng $m g h = frac(1, 2) M V^2 + frac(1, 2) m [(u cos alpha - V)^2 + u^2 sin^2 alpha]$ ($u$ là tốc độ tương đối) cho cùng kết quả.
  ],
)

// Bài 10
#vp-question(
  [*(Kalda)* Một khối $M$ nằm trên mặt ngang nhẵn, tựa vào tường thẳng đứng. Mặt trên của khối có hốc hình nửa trụ bán kính $r$. Thả viên bi nhỏ $m$ không vận tốc đầu từ mép hốc ở phía gần tường (hình). Bỏ qua ma sát. Tìm vận tốc lớn nhất của khối trong quá trình chuyển động sau đó. Viên bi lên cao nhất bao nhiêu ở phía bên kia?
    #align(center, hinh-bai-khoang())],
  type: "essay",
  sol: [
    *Giai đoạn 1* (bi đi từ mép xuống đáy hốc): bi ép khối về phía tường, tường giữ khối đứng yên. Ở đáy, bi có $v_0 = sqrt(2 g r)$. (Tường cung cấp xung lượng nên động lượng ngang *không* bảo toàn trong giai đoạn này.)

    *Giai đoạn 2* (bi đi lên phía xa tường): bi ép khối ra xa tường, khối rời tường; từ đây động lượng ngang bảo toàn, $P = m v_0$. Khối được tăng tốc chừng nào bi còn ở nửa bên kia, nên vận tốc khối lớn nhất khi bi trở về đáy hốc. Lúc đó bi ở cùng độ cao ban đầu của giai đoạn 2:
    $ m v_0 = m v + M V, quad frac(1, 2) m v_0^2 = frac(1, 2) m v^2 + frac(1, 2) M V^2. $
    Nghiệm khác nghiệm tầm thường (giống va chạm đàn hồi):
    $ V_max = frac(2 m v_0, M + m) = frac(2 m sqrt(2 g r), M + m). $
    *Độ cao cực đại* phía bên kia: lúc đó bi đứng yên đối với khối, chung vận tốc $frac(m v_0, M + m)$:
    $ m g h = frac(1, 2) m v_0^2 - frac(1, 2) frac(m^2 v_0^2, M + m) quad => quad h = frac(M, M + m) r < r. $
  ],
)

// Bài 11
#vp-question(
  [*(Kalda)* Hai bánh xe nhẹ bán kính $R$ gắn vào một trục nặng, lăn trên mặt ngang với vận tốc $v$ tới chỗ mặt ngang chuyển đột ngột thành mặt dốc xuống góc $alpha$ (mép dốc $K$ song song với trục — hình). Với các góc $alpha$ nào bánh xe đi qua mép dốc mà không bị nảy lên (luôn tiếp xúc với mặt tựa)? Bỏ qua khối lượng bánh xe.
    #align(center, hinh-bai-mep())],
  type: "essay",
  sol: [
    Khi qua mép, bánh xe quay quanh điểm $K$: trục (mang toàn bộ khối lượng $m$) chuyển động trên cung tròn bán kính $R$ tâm $K$, cho tới khi bánh chạm mặt dốc — lúc đó bán kính $K O$ đã quay được góc $alpha$. Gọi $psi$ là góc quay ($0 <= psi <= alpha$). Năng lượng: $v_psi^2 = v^2 + 2 g R (1 - cos psi)$. Theo phương bán kính:
    $ m g cos psi - N = frac(m v_psi^2, R) quad => quad N = m g (3 cos psi - 2) - frac(m v^2, R). $
    $N$ giảm dần theo $psi$, nhỏ nhất tại $psi = alpha$. Không nảy lên khi $N(alpha) >= 0$:
    $ cos alpha >= frac(2, 3) + frac(v^2, 3 g R). $
    Điều kiện có nghiệm $v^2 <= g R$ (nếu không, bánh nảy ngay tại mép). Khi $v -> 0$: $cos alpha >= 2 slash 3$ — đúng kết quả "vật rời bán cầu" ở mục 5.
  ],
)

// Bài 12
#vp-question(
  [*(KK 4.8)* Vật khối lượng $M$ gắn vào lò xo độ cứng $k$ trên mặt sàn nằm ngang, hệ số ma sát nhỏ $mu$ (hình). Kéo vật lệch khỏi vị trí cân bằng (lò xo không biến dạng) một đoạn $L$ rồi thả nhẹ. Tìm độ giảm biên độ sau mỗi nửa chu kì, chu kì dao động và số dao động toàn phần vật thực hiện được trước khi dừng.
    #align(center, hinh-bai-lo-xo())],
  type: "essay",
  sol: [
    Trong mỗi nửa chu kì, vật chuyển động một chiều nên ma sát trượt không đổi $mu M g$, ngược chiều chuyển động. Lực tổng hợp $-k x minus.plus mu M g = -k (x plus.minus x_0)$ với $x_0 = mu M g slash k$: đó là dao động điều hòa quanh vị trí *lệch* $plus.minus x_0$, chu kì không đổi $T = 2 pi sqrt(M slash k)$.

    Nửa chu kì đầu, vật dao động quanh $x_0$ (phía thả), từ $L$ đến $-(L - 2 x_0)$: biên độ giảm $2 x_0 = frac(2 mu M g, k)$ sau mỗi nửa chu kì (đối chiếu: công ma sát $mu M g (L_1 + L_2)$ bằng độ giảm thế năng $frac(1, 2) k (L_1^2 - L_2^2)$, cho $L_1 - L_2 = 2 x_0$).

    Vật dừng khi biên độ còn nhỏ hơn $x_0$ (lực đàn hồi ở biên không thắng nổi ma sát nghỉ). Số nửa chu kì $approx L slash (2 x_0)$, nên số dao động toàn phần
    $ n approx frac(L, 4 x_0) = frac(k L, 4 mu M g). $
    Khác với lực cản nhớt (biên độ giảm theo cấp số nhân), ma sát khô làm biên độ giảm *tuyến tính* và vật dừng hẳn sau thời gian hữu hạn.
  ],
)

// Bài 13
#vp-question(
  [*(Zhou)* Một sợi dây nhẹ vắt qua ròng rọc nhẹ không ma sát; một đầu có con khỉ bám, đầu kia treo nải chuối có khối lượng đúng bằng khối lượng con khỉ; ban đầu hệ đứng yên, khỉ và chuối cùng cách ròng rọc $3 thin "m"$ (hình). Khỉ bắt đầu leo lên dây. \
    a) Chứng minh rằng dù khỉ leo nhanh hay chậm, đều hay không đều, khỉ và chuối luôn ở cùng độ cao. \
    b) Khỉ leo với tốc độ $u = 1 thin "m/s"$ đối với dây. Sau bao lâu khỉ chạm ròng rọc? \
    c) So với leo lên một sợi dây buộc cố định vào trần, khỉ phải sinh công gấp mấy lần?
    #align(center, hinh-bai-khi())],
  type: "essay",
  sol: [
    a) Dây và ròng rọc nhẹ nên lực căng $T$ như nhau ở hai đầu. Khối tâm của khỉ có gia tốc $frac(T - m g, m)$ (khỉ cử động thế nào cũng không đổi được tổng ngoại lực lên nó), nải chuối cũng có gia tốc $frac(T - m g, m)$. Xuất phát cùng từ nghỉ nên khỉ và chuối luôn có cùng vận tốc, cùng độ dời: chúng gặp nhau ở ròng rọc.

    b) Gọi $v$ là vận tốc đi lên của mỗi bên; dây bên khỉ đi xuống với vận tốc $v$ (vì chuối đi lên $v$), nên vận tốc của khỉ đối với dây là $v + v = u$, tức $v = u slash 2 = 0,5 thin "m/s"$. Thời gian $t = 3 slash 0,5 = 6 thin "s"$.

    c) Khỉ nâng cả mình lẫn nải chuối lên cùng độ cao, nên công gấp *đôi*. Lực khỉ tác dụng lên dây vẫn như khi leo dây cố định, nhưng dây chạy xuống dưới tay khỉ nên điểm đặt lực đi được quãng đường gấp đôi.
  ],
)

// Bài 14
#vp-question(
  [*(Lực Coriolis)* Thả rơi tự do một vật từ độ cao $h = 100 thin "m"$ tại xích đạo. Bỏ qua lực cản. Do Trái Đất tự quay ($omega = 7,29 dot 10^(-5) thin "rad/s"$), điểm chạm đất lệch khỏi chân đường thẳng đứng về phía nào, bao nhiêu? Nếu thả tại vĩ độ $21 degree$ (Hà Nội) thì độ lệch bằng bao nhiêu?],
  type: "essay",
  sol: [
    Trong hệ gắn Trái Đất, vận tốc của vật gần đúng $bold(v)' approx g t$ hướng xuống. Tại xích đạo $bold(omega)$ hướng về phía Bắc, vuông góc với $bold(v)'$; lực Coriolis $-2 m bold(omega) times bold(v)'$ có độ lớn $2 m omega g t$, hướng về phía *Đông* (quy tắc bàn tay phải: Bắc $times$ xuống $=$ Tây, đổi dấu thành Đông). Gia tốc theo phương Đông $a_E = 2 omega g t$, nên
    $ x_E = integral_0^t integral_0^(t') 2 omega g t'' thin d t'' thin d t' = frac(1, 3) omega g t^3 = frac(2, 3) omega h sqrt(frac(2 h, g)). $
    Với $h = 100 thin "m"$: $t = sqrt(2 h slash g) approx 4,52 thin "s"$, $x_E approx frac(1, 3) dot 7,29 dot 10^(-5) dot 9,8 dot 92,2 approx 2,2 thin "cm"$ về phía Đông.

    Tại vĩ độ $phi.alt$, chỉ thành phần $omega cos phi.alt$ vuông góc với phương thẳng đứng gây lệch ngang: $x_E = frac(1, 3) omega g t^3 cos phi.alt approx 2,05 thin "cm"$ tại Hà Nội.
  ],
)

// Bài 15
#vp-question(
  [*(Morin 5.31 — giọt mưa)* Một đám mây gồm các giọt nước rất nhỏ lơ lửng đứng yên, phân bố đều. Một giọt mưa ban đầu có kích thước không đáng kể rơi qua đám mây, luôn có dạng cầu và nhập (va chạm mềm) mọi giọt nhỏ trên đường đi. Bỏ qua lực cản. Biết rằng giọt mưa chuyển động nhanh dần đều; tìm gia tốc của nó.],
  type: "essay",
  sol: [
    Gọi $rho$ là khối lượng riêng của nước, $lambda$ là khối lượng nước trong một đơn vị thể tích mây, $r$ là bán kính giọt mưa. Giọt quét thể tích $pi r^2 v thin d t$ nên
    $ frac(d m, d t) = lambda pi r^2 v, quad m = frac(4, 3) pi r^3 rho quad => quad frac(d r, d t) = frac(lambda v, 4 rho). $
    Do đó $r$ tỉ lệ với quãng đường rơi $x$ (bán kính ban đầu không đáng kể), và $m = K x^3$.

    Các giọt nhỏ đứng yên nên phương trình hệ mở có dạng $frac(d (m v), d t) = m g$. Viết theo $x$ ($frac(d, d t) = v frac(d, d x)$):
    $ v frac(d (K x^3 v), d x) = K x^3 g quad => quad frac(3 v^2, x) + v frac(d v, d x) = g. $
    Với chuyển động nhanh dần đều từ nghỉ, $v^2 = 2 a x$ và $v frac(d v, d x) = a$:
    $ 6 a + a = g quad => quad a = frac(g, 7). $
    Nhận xét: gia tốc không phụ thuộc $lambda$ và $rho$ — một kết quả "đẹp" của phân tích thứ nguyên và tự đồng dạng.
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
