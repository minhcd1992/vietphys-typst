#import "../../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . du-an/tai-lieu-hsg/tinh-hoc.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/tinh-hoc.typ (bản đề bài cho học sinh)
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
  center-text: "CHUYÊN ĐỀ: TĨNH HỌC",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Chuyên đề Bồi dưỡng Học sinh giỏi Vật lý — Tĩnh học",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Tĩnh học — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Tĩnh học — Bồi dưỡng Học sinh giỏi Vật lý",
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

// Hình 1: thang AB tựa tường nhẵn, chân A trên sàn có ma sát; người đứng tại D. Lấy mômen quanh A.
#let hinh-thang() = vp-canvas(length: 1.4cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 60deg
  let L = 3.6
  ground((-0.4, 0), (3.0, 0))
  ground((2.6, 0), (2.6, 3.6), side: "right", border: false)
  draw.line((2.6, 0), (2.6, 3.6), stroke: 0.8pt)
  let A = (2.6 - L * calc.cos(goc), 0)
  let B = (2.6, L * calc.sin(goc))
  draw.line(A, B, stroke: 3pt + rgb("#a16207"))
  let G = lerp(A, B, 0.5)
  let D = lerp(A, B, 0.72)
  force(G, add(G, (0, -0.8)), label: $m bold(g)$, pos: "west")
  force(D, add(D, (0, -1.0)), label: $M bold(g)$, pos: "east")
  force(A, add(A, (0, 1.35)), label: $bold(N)_A$, pos: "north")
  force(A, add(A, (0.8, 0)), label: $bold(F)_("ms")$, pos: "north")
  force(B, add(B, (-0.9, 0)), label: $bold(N)_B$, pos: "west")
  arc-mark(A, 0.5, 0deg, goc, label: $alpha$, label-gap: 0.18)
  dot(A, label: $A$, pos: "south-west")
  dot(B, label: $B$, pos: "north-east")
  dot(D, label: $D$, pos: "east")
  dot(G, label: $G$, pos: "east")
})

// Hình 2: thanh AB đồng chất: đầu A tựa tường nhẵn (phản lực nằm ngang), đầu B treo bằng dây BC vào tường.
// Ba lực N, T, P đồng quy tại I (I nằm trên đường thẳng đứng qua trung điểm G).
#let hinh-ba-luc() = vp-canvas(length: 1.2cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((0, -0.3), (0, 3.6), side: "left", border: false)
  draw.line((0, -0.3), (0, 3.6), stroke: 0.8pt)
  let A = (0, 2.0)
  let B = (3.0, 0.8)
  let G = lerp(A, B, 0.5)
  let I = (G.at(0), A.at(1))
  // dây BC: đi qua I và B, kéo dài tới tường
  let u = unit(B, I)
  let k = (0 - B.at(0)) / u.at(0)
  let C = add(B, u, s: k)
  draw.line(B, C, stroke: 1pt + pal.rope)
  draw.line(A, B, stroke: 3pt + rgb("#a16207"))
  guide(A, I)
  guide(G, I)
  guide(I, B)
  force(A, add(A, (0.8, 0)), label: $bold(N)$, pos: "south")
  force(G, add(G, (0, -1.0)), label: $bold(P)$, pos: "east")
  force(B, add(B, unit(B, C), s: 0.9), label: $bold(T)$, pos: "north")
  dot(I, label: $I$, pos: "north")
  dot(A, label: $A$, pos: "west")
  dot(B, label: $B$, pos: "east")
  dot(C, label: $C$, pos: "west")
  dot(G, label: $G$, pos: "north-west")
})

// Hình 3: đĩa tròn bán kính R khoét lỗ bán kính R/2 tiếp xúc trong: đĩa đặc + "đĩa khối lượng âm".
#let hinh-trong-tam() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let R = 1.5
  draw.circle(O, radius: R, fill: fills.orange, stroke: 1pt + colors.orange)
  let O2 = (R / 2, 0)
  draw.circle(O2, radius: R / 2, fill: white, stroke: 0.8pt + colors.orange)
  draw.line((-R - 0.3, 0), (R + 0.3, 0), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dash-dotted"))
  dot(O, label: $O$, pos: "north")
  dot(O2, label: $O'$, pos: "north")
  let C = (-R / 6, 0)
  draw.circle(C, radius: 0.08, fill: colors.red, stroke: none)
  tag(C, text(fill: colors.red)[$C$], pos: "south", gap: 0.14)
  draw.line(O, polar(R, 130deg, origin: O), stroke: 0.6pt + luma(35%))
  tag-segment(O, polar(R, 130deg, origin: O), $R$, offset: 0.2)
  draw.content((3.1, 0.4), text(size: 8.5pt)[$x_C = frac(m_1 x_1 - m_2 x_2, m_1 - m_2)$])
})

// Hình 4: thang có ma sát ở cả hai đầu: nón ma sát tại A và B; thang cân bằng được khi đường thẳng đứng
// qua trọng tâm cắt miền giao của hai nón.
#let hinh-non-thang() = vp-canvas(length: 1.25cm, text-size: 8.8pt, {
  import vp-draw: *
  let gms = 25deg
  ground((-0.6, 0), (3.0, 0))
  ground((2.6, 0), (2.6, 3.6), side: "right", border: false)
  draw.line((2.6, 0), (2.6, 3.6), stroke: 0.8pt)
  let goc = 55deg
  let L = 3.6
  let A = (2.6 - L * calc.cos(goc), 0)
  let B = (2.6, L * calc.sin(goc))
  // nón tại A quanh pháp tuyến hướng lên, nón tại B quanh pháp tuyến hướng sang trái
  draw.line(A, polar(3.4, 90deg - gms, origin: A), polar(3.4, 90deg + gms, origin: A), close: true, fill: rgb(219, 234, 254, 55%), stroke: (paint: colors.blue, thickness: 0.5pt, dash: "dashed"))
  draw.line(B, polar(3.0, 180deg - gms, origin: B), polar(3.0, 180deg + gms, origin: B), close: true, fill: rgb(254, 226, 226, 55%), stroke: (paint: colors.red, thickness: 0.5pt, dash: "dashed"))
  draw.line(A, B, stroke: 3pt + rgb("#a16207"))
  let G = lerp(A, B, 0.5)
  draw.line(G, (G.at(0), 3.4), stroke: (paint: luma(30%), thickness: 0.6pt, dash: "dotted"))
  force(G, add(G, (0, -0.8)), label: $m bold(g)$, pos: "east")
  arc-mark(A, 0.6, 90deg - gms, 90deg, label: $phi$, label-gap: 0.18)
  dot(A, label: $A$, pos: "south-west")
  dot(B, label: $B$, pos: "east")
})

// Hình 5: hộp đáy b, cao h trên dốc: (a) giá trọng lực đi trong chân đế; (b) giới hạn lật: giá trọng lực qua mép K.
#let hinh-lat() = vp-canvas(length: 1.05cm, text-size: 8.8pt, {
  import vp-draw: *
  let hop(O, goc, nhan) = {
    incline(origin: O, base: 3.6, angle: goc)
    let b = 0.8
    let h = 1.6
    let s0 = 1.6
    let K = incline-point(O, goc, s0)
    let pts = ((0, 0), (b, 0), (b, h), (0, h)).map(((u, v)) => incline-point(O, goc, s0 + u, h: v))
    draw.line(..pts, close: true, fill: materials.mass, stroke: 0.8pt + pal.mass)
    let G = incline-point(O, goc, s0 + b / 2, h: h / 2)
    draw.line(G, (G.at(0), O.at(1) + 0.05), stroke: (paint: luma(35%), thickness: 0.5pt, dash: "dashed"))
    force(G, add(G, (0, -0.8)), label: $m bold(g)$, pos: "east", halo: true)
    dot(G)
    dot(K, label: $K$, pos: "south-east")
    draw.content(add(O, (1.8, -0.5)), text(size: 8.5pt, nhan))
  }
  hop((0, 0), 18deg, [(a) Đứng vững])
  hop((4.6, 0), calc.atan(0.5), [(b) Sắp lật: $tan alpha = b slash h$])
})

// Hình 6: con lật đật = bán cầu đặc + trụ: khi nghiêng, trọng lực (đặt tại C dưới tâm O) tạo mômen kéo về.
#let hinh-lat-dat() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.2
  let nghieng = 20deg
  draw.line((-2.0, 0), (2.2, 0), stroke: 0.8pt)
  // vật nghiêng: tâm bán cầu O nằm trên điểm tiếp xúc K, cao R
  let K = (0, 0)
  let O = (0, R)
  let rot(p) = rotate-point(p, -nghieng, origin: O)
  draw.arc(O, start: 180deg - nghieng, stop: 360deg - nghieng, radius: R, anchor: "origin", fill: fills.amber, stroke: 1pt + colors.amber)
  let c1 = rot((-R, R))
  let c2 = rot((R, R))
  let c3 = rot((R, R + 1.2))
  let c4 = rot((-R, R + 1.2))
  draw.line(c1, c2, c3, c4, close: true, fill: fills.amber.darken(5%), stroke: 1pt + colors.amber)
  let C = rot((0, R - 0.45))
  dot(O, label: $O$, pos: "north-east")
  draw.circle(C, radius: 0.07, fill: colors.red, stroke: none)
  tag(C, text(fill: colors.red)[$C$], pos: "west", gap: 0.12)
  force(C, add(C, (0, -0.75)), label: $m bold(g)$, pos: "west", halo: true)
  draw.line(K, O, stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dashed"))
  dot(K, label: $K$, pos: "south")
  angle-arrow(O, 1.95, 60deg, 100deg, label: none)
})

// Hình 7: khung chữ A gồm hai thanh nhẹ dài l khớp tại đỉnh, hai chân trên sàn nhẵn nối bằng dây; tải trọng W tại đỉnh.
#let hinh-cong-ao() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.4, 0), (4.2, 0))
  let th = 30deg
  let l = 2.6
  let P = (1.9, l * calc.cos(th))
  let A = (1.9 - l * calc.sin(th), 0)
  let B = (1.9 + l * calc.sin(th), 0)
  draw.line(A, P, B, stroke: 2.4pt + colors.slate)
  draw.line(add(A, (0, 0.25)), add(B, (0, 0.25)), stroke: 1pt + pal.rope)
  draw.circle(P, radius: 0.07, fill: white, stroke: 0.8pt)
  force(P, add(P, (0, -0.9)), label: $bold(W)$, pos: "east")
  force(add(A, (0.05, 0.25)), add(A, (0.75, 0.25)), label: $bold(T)$, pos: "north")
  force(add(B, (-0.05, 0.25)), add(B, (-0.75, 0.25)), label: $bold(T)$, pos: "north")
  draw.line(P, (1.9, 0), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(P, 0.55, 270deg - th, 270deg, label: $theta$, label-gap: 0.18)
  dimension(A, B, $x = 2 ell sin theta$, offset: -0.45)
  tag-segment(P, B, $ell$, offset: 0.2)
})

// Hình 8: dây quấn quanh trụ cố định có ma sát: T_B = T_A e^(-μθ); phần tử dây chắn góc dθ.
#let hinh-capstan() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0, 0)
  let R = 1.1
  draw.circle(O, radius: R, fill: fills.gray, stroke: 1pt + colors.slate)
  dot(O, label: $O$, pos: "south")
  // dây ôm từ góc 180° (bên trái) qua đỉnh tới 0° (bên phải) — góc ôm π; hai đầu thẳng đứng xuống
  draw.arc(O, start: 0deg, stop: 180deg, radius: R + 0.04, anchor: "origin", stroke: 1.8pt + pal.rope)
  draw.line((-R - 0.04, 0), (-R - 0.04, -1.6), stroke: 1.8pt + pal.rope)
  draw.line((R + 0.04, 0), (R + 0.04, -1.6), stroke: 1.8pt + pal.rope)
  force((-R - 0.04, -1.0), (-R - 0.04, -1.9), label: $bold(T)_A$, pos: "west")
  force((R + 0.04, -1.0), (R + 0.04, -1.65), label: $bold(T)_B$, pos: "east")
  // phần tử dây
  let a1 = 55deg
  let a2 = 75deg
  draw.arc(O, start: a1, stop: a2, radius: R + 0.04, anchor: "origin", stroke: 2.6pt + colors.red)
  draw.line(O, polar(R, a1, origin: O), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(O, polar(R, a2, origin: O), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(O, 0.45, a1, a2, label: $d theta$, label-gap: 0.22)
  force(polar(R + 0.05, 65deg, origin: O), polar(R + 0.75, 65deg, origin: O), label: $d bold(N)$, pos: "north-east")
  draw.content((2.6, 0.9), text(size: 8.5pt)[$T_B = T_A e^(-mu theta)$])
})


// ---------------------------------------------------------------------------
// HÌNH VÍ DỤ
// ---------------------------------------------------------------------------

// Ví dụ 2: thanh dài 2a = 2R trong bát bán cầu nhẵn bán kính R, tựa lên miệng bát tại C.
// Ba lực N_A (qua tâm O), N_C (vuông góc thanh), P đồng quy tại I — điểm xuyên tâm đối của A.
#let hinh-thanh-bat() = vp-canvas(length: 1.25cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.6
  let th = calc.acos((1 + calc.sqrt(33)) / 8)
  let O = (0, 0)
  draw.arc(O, start: 180deg, stop: 360deg, radius: R, anchor: "origin", stroke: 2pt + colors.slate)
  draw.arc(O, start: 180deg, stop: 360deg, radius: R + 0.12, anchor: "origin", stroke: 0.6pt + colors.slate)
  let A = (-R * calc.cos(2 * th), -R * calc.sin(2 * th))
  let d = (calc.cos(th), calc.sin(th))
  let C = (R, 0)
  let B = add(A, d, s: 2 * R)
  let G = add(A, d, s: R)
  let I = (R * calc.cos(2 * th), R * calc.sin(2 * th))
  draw.line(A, B, stroke: 3pt + rgb("#a16207"))
  guide(A, I)
  guide(C, I)
  guide(G, I)
  force(A, add(A, unit(A, O), s: 0.9), label: $bold(N)_A$, pos: "north-west")
  force(C, add(C, unit(C, I), s: 0.8), label: $bold(N)_C$, pos: "north-east")
  force(G, add(G, (0, -0.9)), label: $bold(P)$, pos: "east")
  dot(O, label: $O$, pos: "south")
  dot(A, label: $A$, pos: "south-west")
  dot(C, label: $C$, pos: "south-east")
  dot(G, label: $G$, pos: "north-west")
  dot(I, label: $I$, pos: "north")
  dot(B, label: $B$, pos: "north")
})

// Ví dụ 5: khối trụ bán kính R tì vào mép K của bậc cao h; lực F nằm ngang đặt tại trục O.
#let hinh-tru-bac() = vp-canvas(length: 1.25cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.2
  let h = 0.48
  let xK = calc.sqrt(R * R - (R - h) * (R - h))
  let O = (0, R)
  let K = (xK, h)
  ground((-1.8, 0), (xK, 0))
  draw.rect((xK, 0), (xK + 1.6, h), fill: materials.ground, stroke: 0.8pt)
  draw.circle(O, radius: R, fill: fills.gray, stroke: 1pt + colors.slate)
  force(O, add(O, (1.0, 0)), label: $bold(F)$, pos: "east")
  force(O, add(O, (0, -1.0)), label: $m bold(g)$, pos: "west")
  force(K, add(K, unit(K, O), s: 0.9), label: $bold(N)_K$, pos: "south-west")
  guide(O, K)
  draw.line(K, (xK, R), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  dot(O, label: $O$, pos: "north-west")
  dot(K, label: $K$, pos: "south-east")
  dimension((xK + 1.6, 0), (xK + 1.6, h), $h$, offset: -0.35)
  dimension((0, -0.45), (xK, -0.45), $d$, offset: 0, ext: false)
})

// Ví dụ 9: dây xích đồng chất treo ở hai điểm cùng độ cao, tiếp tuyến ở hai đầu hợp với phương ngang góc θ.
#let hinh-xich-treo() = vp-canvas(length: 1.3cm, text-size: 8.8pt, {
  import vp-draw: *
  let th = 40deg
  let a = 2.0 / calc.asinh(calc.tan(th))
  let y(x) = 1.8 - a * (calc.cosh(2.0 / a) - calc.cosh(x / a))
  support((-2.6, 1.8), (-1.9, 1.8), side: "up", n: 4)
  support((1.9, 1.8), (2.6, 1.8), side: "up", n: 4)
  parametric(x => x, x => y(x), domain: (-2.0, 2.0), samples: 80, stroke: 1.6pt + colors.slate)
  let E = (2.0, 1.8)
  force(E, add(E, (calc.cos(th), calc.sin(th)), s: 0.9), label: $bold(T)$, pos: "east")
  force((-2.0, 1.8), add((-2.0, 1.8), (-calc.cos(th), calc.sin(th)), s: 0.9), label: $bold(T)$, pos: "west")
  let M = (0, y(0))
  force(M, add(M, (-0.85, 0)), label: $bold(T)_0$, pos: "south")
  draw.line(E, add(E, (-0.9, 0)), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(E, 0.5, 180deg, 180deg + th, label: $theta$, label-gap: 0.18)
  force((1.0, y(1.0) - 0.05), (1.0, y(1.0) - 0.75), label: $frac(m g, 2)$, pos: "east")
  dot(M, label: $M$, pos: "north")
})

// Ví dụ 10: ba khúc gỗ tròn giống nhau; lực tác dụng lên khúc trên tại hai điểm tiếp xúc.
#let hinh-ba-tru() = vp-canvas(length: 1.45cm, text-size: 8.8pt, {
  import vp-draw: *
  let r = 0.8
  let O1 = (-r, r)
  let O2 = (r, r)
  let O3 = (0, r + 2 * r * calc.sin(60deg))
  ground((-2.2, 0), (2.2, 0))
  for c in (O1, O2, O3) { draw.circle(c, radius: r, fill: materials.wood, stroke: 0.9pt + rgb("#8b5a2b")) }
  for c in (O1, O2, O3) { dot(c) }
  draw.line(O1, O3, O2, stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dashed"))
  let P2 = lerp(O2, O3, 0.5)
  force(P2, add(P2, unit(O2, O3), s: 0.85), label: $bold(N)$, pos: "north-east")
  force(P2, add(P2, (calc.cos(30deg), calc.sin(30deg)), s: 0.6), label: $bold(f)$, pos: "east")
  force(O3, add(O3, (0, -0.6)), label: $m bold(g)$, pos: "west")
})

// ---------------------------------------------------------------------------
// HÌNH BÀI TẬP
// ---------------------------------------------------------------------------

// Bài 1: vật treo bằng hai dây dài l1 = 3d/5, l2 = 4d/5 buộc vào hai điểm A, B cùng độ cao cách nhau d.
#let hinh-bai-hai-day() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  support((-0.3, 2.0), (2.8, 2.0), side: "up", n: 10)
  let A = (0, 2.0)
  let B = (2.5, 2.0)
  let K = (0.9, 0.8)
  rope(A, K)
  rope(K, B)
  rope(K, (0.9, 0.35))
  mass((0.9, 0.1), w: 0.5, h: 0.45, label: $m$)
  dot(A, label: $A$, pos: "north-west")
  dot(B, label: $B$, pos: "north-east")
  dot(K, label: $K$, pos: "west")
  tag-segment(A, K, $ell_1$, offset: -0.22)
  tag-segment(K, B, $ell_2$, offset: -0.22)
})

// Bài 2: thanh OA nằm ngang gắn bản lề O vào tường, dây AC hợp với thanh góc α, treo vật M tại A.
#let hinh-bai-can-truc() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((0, -0.4), (0, 2.8), side: "left", border: false)
  draw.line((0, -0.4), (0, 2.8), stroke: 0.8pt)
  let O = (0, 0.8)
  let A = (2.6, 0.8)
  let C = (0, 0.8 + 2.6 * calc.tan(30deg))
  draw.line(O, A, stroke: 3pt + rgb("#a16207"))
  draw.line(A, C, stroke: 1pt + pal.rope)
  draw.circle(O, radius: 0.09, fill: white, stroke: 0.9pt)
  rope(A, (2.6, 0.25))
  mass((2.6, 0.0), w: 0.5, h: 0.45, label: $M$)
  arc-mark(A, 0.6, 180deg - 30deg, 180deg, label: $alpha$, label-gap: 0.2)
  dot(A, label: $A$, pos: "north-east")
  dot(C, label: $C$, pos: "west")
  tag(O, $O$, pos: "south-east", gap: 0.15)
})

// Bài 6: cuộn chỉ: vành ngoài bán kính R lăn trên sàn, lõi bán kính r, kéo đầu chỉ dưới lõi theo góc θ.
#let hinh-bai-cuon-chi() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.1
  let r = 0.5
  let O = (0, R)
  let th = 35deg
  ground((-1.6, 0), (3.4, 0))
  draw.circle(O, radius: R, fill: fills.amber, stroke: 1pt + colors.amber)
  draw.circle(O, radius: r, fill: rgb("#fde68a"), stroke: 0.8pt + colors.amber)
  let Q = add(O, (r * calc.sin(th), -r * calc.cos(th)))
  let E = add(Q, (calc.cos(th), calc.sin(th)), s: 2.2)
  draw.line(Q, E, stroke: 1pt + colors.red)
  force(add(Q, (calc.cos(th), calc.sin(th)), s: 1.5), E, label: $bold(T)$, pos: "east")
  draw.line(E, add(E, (-0.8, 0)), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(E, 0.5, 180deg, 180deg + th, label: $theta$, label-gap: 0.18)
  dot(O, label: $O$, pos: "north")
  dot((0, 0), label: $K$, pos: "south")
  tag-segment(O, add(O, (-R, 0)), $R$, offset: 0.18)
  draw.line(O, add(O, (-R, 0)), stroke: 0.5pt + luma(35%))
})

// Bài 7: khối hộp đáy b, cao h trên sàn có ma sát, bị đẩy bằng lực ngang F ở độ cao H.
#let hinh-bai-hop-day() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  ground((-0.8, 0), (3.0, 0))
  draw.rect((0.6, 0), (1.8, 2.0), fill: materials.mass, stroke: 0.8pt + pal.mass)
  force((-0.4, 1.4), (0.6, 1.4), label: $bold(F)$, pos: "north")
  dimension((1.8, 0), (1.8, 2.0), $h$, offset: -0.4)
  dimension((0.6, 0), (0.6, 1.4), $H$, offset: 0.35)
  dimension((0.6, -0.05), (1.8, -0.05), $b$, offset: -0.35)
  dot((1.8, 0), label: $K$, pos: "south-east")
  draw.content((2.4, 0.15), text(size: 8pt)[$mu$])
})

// Bài 8: thanh nhẹ treo bản lề ở trần, đầu dưới tì lên tấm ván; kéo ván sang trái.
#let hinh-bai-thanh-ham() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  support((0.4, 2.6), (1.6, 2.6), side: "up", n: 5)
  let P = (1.0, 2.6)
  let goc = 25deg
  let Q = add(P, (calc.sin(goc), -calc.cos(goc)), s: 2.1)
  ground((-0.6, 0), (3.6, 0))
  draw.rect((-0.3, 0), (3.3, Q.at(1)), fill: materials.wood, stroke: 0.6pt + rgb("#8b5a2b"))
  draw.line(P, Q, stroke: 2.4pt + colors.slate)
  draw.circle(P, radius: 0.08, fill: white, stroke: 0.8pt)
  draw.line(P, (1.0, Q.at(1) + 0.1), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(P, 0.6, 270deg, 270deg + goc, label: $alpha$, label-gap: 0.2)
  force((-0.3, Q.at(1) / 2), (-1.2, Q.at(1) / 2), label: $bold(F)$, pos: "north")
  draw.content((2.7, Q.at(1) + 0.2), text(size: 8pt)[$mu_1$])
  draw.content((2.9, -0.2), text(size: 8pt)[$mu_2$])
})

// Bài 9: hai quả cầu giống nhau bán kính r trong ống trụ hở hai đầu bán kính R (r < R < 2r) đặt trên bàn.
#let hinh-bai-ong-cau() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.0
  let r = 0.65
  let cth = (R - r) / r
  let sth = calc.sqrt(1 - cth * cth)
  let C1 = (-R + r, r)
  let C2 = (R - r, r + 2 * r * sth)
  ground((-1.8, 0), (1.8, 0))
  for c in (C1, C2) { draw.circle(c, radius: r, fill: fills.blue, stroke: 0.9pt + colors.blue) }
  draw.rect((-R - 0.1, 0.02), (-R, 2.9), fill: luma(80%), stroke: 0.6pt)
  draw.rect((R, 0.02), (R + 0.1, 2.9), fill: luma(80%), stroke: 0.6pt)
  draw.line(C1, C2, stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dashed"))
  force((-R, C1.at(1)), (-R + 0.6, C1.at(1)), label: $bold(N)_1$, pos: "north")
  force((R, C2.at(1)), (R - 0.6, C2.at(1)), label: $bold(N)_2$, pos: "north")
  dot(C1)
  dot(C2)
  dimension((-R, 3.15), (R, 3.15), $2 R$, offset: 0.0, ext: false)
})

// Bài 10: hình thoi bốn thanh nhẹ dài l khớp ở đỉnh, treo ở đỉnh trên, thanh chống nằm ngang, vật m ở đỉnh dưới.
#let hinh-bai-thoi() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let l = 1.4
  let th = 35deg
  let P = (0, 3.2)
  let L = (-l * calc.sin(th), 3.2 - l * calc.cos(th))
  let Rr = (l * calc.sin(th), 3.2 - l * calc.cos(th))
  let B = (0, 3.2 - 2 * l * calc.cos(th))
  support((-0.6, 3.2), (0.6, 3.2), side: "up", n: 5)
  draw.line(P, L, B, Rr, close: true, stroke: 2pt + colors.slate)
  draw.line(L, Rr, stroke: 1.6pt + luma(50%))
  for p in (P, L, B, Rr) { draw.circle(p, radius: 0.07, fill: white, stroke: 0.8pt) }
  rope(B, add(B, (0, -0.45)))
  mass(add(B, (0, -0.7)), w: 0.5, h: 0.45, label: $m$)
  draw.line(P, B, stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  arc-mark(P, 0.5, 270deg - th, 270deg, label: $theta$, label-gap: 0.18)
  tag-segment(P, Rr, $ell$, offset: 0.2)
})

// Bài 12: khối lập phương cạnh 2a đặt cân bằng trên đỉnh một khúc gỗ trụ cố định bán kính R.
#let hinh-bai-khoi-tru() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 1.1
  let a = 0.55
  draw.circle((0, 0), radius: R, fill: materials.wood, stroke: 0.9pt + rgb("#8b5a2b"))
  dot((0, 0), label: $O$, pos: "south")
  draw.rect((-a, R), (a, R + 2 * a), fill: materials.mass, stroke: 0.8pt + pal.mass)
  dot((0, R + a), label: $G$, pos: "east")
  draw.line((0, 0), (0, R), stroke: 0.5pt + luma(35%))
  tag-segment((0, 0), (0, R), $R$, offset: 0.2)
  dimension((a, R), (a, R + 2 * a), $2 a$, offset: -0.35)
})

// Bài 13: dây nhẹ vắt qua khúc gỗ trụ cố định có ma sát (góc ôm π), hai đầu treo m1, m2.
#let hinh-bai-capstan2() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let R = 0.8
  draw.circle((0, 0), radius: R, fill: materials.wood, stroke: 0.9pt + rgb("#8b5a2b"))
  draw.arc((0, 0), start: 0deg, stop: 180deg, radius: R + 0.04, anchor: "origin", stroke: 1.8pt + pal.rope)
  rope((-R - 0.04, 0), (-R - 0.04, -1.3))
  rope((R + 0.04, 0), (R + 0.04, -1.0))
  mass((-R - 0.04, -1.6), w: 0.55, h: 0.6, label: $m_1$)
  mass((R + 0.04, -1.25), w: 0.5, h: 0.5, label: $m_2$)
  dot((0, 0))
  draw.content((0, 0.35), text(size: 8pt)[$mu$])
})

// Bài 14: sợi dây đồng chất nằm một phần trên mặt dốc góc α (hệ số ma sát μ), vắt qua mép nhẵn ở đỉnh, phần x treo thẳng đứng.
#let hinh-bai-day-doc() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let goc = 30deg
  let T = (3.0, 3.0 * calc.tan(goc))
  draw.line((0, 0), T, (3.0, 0), close: true, fill: materials.ground, stroke: none)
  draw.line((0, 0), T, (3.0, 0), close: true, fill: hatch-fill(), stroke: none)
  draw.line((0, 0), T, (3.0, 0), close: true, stroke: 0.8pt)
  arc-mark((0, 0), 0.6, 0deg, goc, label: $alpha$, label-gap: 0.2)
  let S = incline-point((0, 0), goc, 1.1, h: 0.05)
  draw.line(S, add(T, (0.02, 0.05)), (3.07, 0.6), stroke: 2pt + colors.slate)
  tag-segment(S, T, $L - x$, offset: 0.3)
  dimension((3.07, T.at(1)), (3.07, 0.6), $x$, offset: 0.4)
  draw.content(incline-point((0, 0), goc, 2.0, h: -0.3), text(size: 8pt)[$mu$])
})

// Bài 15: vòng dây chun lồng trên mặt nón nhẵn, trục thẳng đứng, góc nửa đỉnh α.
#let hinh-bai-vong-non() = vp-canvas(length: 1.1cm, text-size: 8.8pt, {
  import vp-draw: *
  let H = 2.6
  let goc = 30deg
  let Rb = H * calc.tan(goc)
  let apex = (0, H)
  draw.line(apex, (-Rb, 0), (Rb, 0), close: true, fill: fills.gray, stroke: 0.9pt + colors.slate)
  draw.circle((0, 0), radius: (Rb, 0.22), stroke: 0.6pt + colors.slate)
  draw.line(apex, (0, -0.2), stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dash-dotted"))
  let y0 = 1.2
  let rr = (H - y0) * calc.tan(goc)
  draw.circle((0, y0), radius: (rr, 0.14), stroke: 2pt + colors.red)
  arc-mark(apex, 0.6, 270deg - goc, 270deg, label: $alpha$, label-gap: 0.2)
  tag-segment((0, y0), (rr, y0), $r$, offset: -0.25)
  draw.line((0, y0), (rr, y0), stroke: 0.5pt + luma(35%))
})


// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: TĨNH HỌC]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Điều kiện cân bằng của vật rắn, định lí ba lực, trọng tâm, ma sát và nón ma sát, \
    chân đế và sự lật đổ, các dạng cân bằng, nguyên lí công ảo, dây mềm và dây xích
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// PHẦN I: CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI
// ============================================================================
= PHẦN I. CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI

Tĩnh học là "động lực học với gia tốc bằng không", nhưng bài toán tĩnh học ở trình độ học sinh giỏi có những kĩ thuật riêng: *chọn điểm lấy mômen* để khử ngay các lực chưa biết, *dùng hình học* thay cho đại số (định lí ba lực, nón ma sát), *tìm điểm "sắp"* (sắp trượt, sắp lật, sắp rời) và *dùng năng lượng* (công ảo, thế năng cực tiểu). Tài liệu tổng hợp từ Jaan Kalda (Mechanics — phần Statics), Kevin Zhou (Mechanics II: Statics), D. Morin và các chuyên đề tĩnh học vật rắn trong nước. Quy ước: trục $x$ sang phải, $y$ lên trên; mômen dương khi làm quay ngược chiều kim đồng hồ.

== 1. Điều kiện cân bằng của vật rắn và nghệ thuật chọn điểm lấy mômen

#vp-knowledge-box(
  type: "theorem",
  title: "Hai điều kiện cân bằng và các mẹo khử ẩn",
  color: vp-colors.primary,
  content: [
    1. *Điều kiện cân bằng:* vật rắn đứng yên khi
       $ sum bold(F)_i = bold(0), quad sum bold(M)_i = sum bold(r)_i times bold(F)_i = bold(0). $
       Khi tổng lực bằng 0, tổng mômen *không phụ thuộc* điểm lấy mômen — được tự do chọn điểm thuận lợi nhất. Trong mặt phẳng có đúng *ba* phương trình độc lập (hai hình chiếu lực, một mômen, hoặc ba phương trình mômen đối với ba điểm không thẳng hàng).
    2. *Trọng lực* của vật trong trọng trường đều có thể coi đặt tại *trọng tâm* (trọng lực không gây mômen đối với khối tâm).
    3. *Chọn điểm lấy mômen* tại giao điểm của các lực chưa biết và không cần tìm: mỗi phương trình mômen khử được *hai* lực (một phương trình hình chiếu chỉ khử được một). Ví dụ thang (Hình 1): lấy mômen đối với chân thang $A$ khử cả $N_A$ lẫn $F_("ms")$, còn lại ngay phương trình cho $N_B$.
    4. *Hệ nhiều vật:* có thể viết điều kiện cân bằng cho cả hệ (nội lực triệt tiêu) hoặc cho từng phần. *Thanh nhẹ chỉ chịu lực ở hai đầu* (khớp nối) thì lực dọc theo thanh.
    5. *Hệ siêu tĩnh:* nếu số liên kết cứng nhiều hơn số bậc tự do (ví dụ thanh treo bởi bốn dây), các phương trình cân bằng *không đủ* để tìm các lực — cần thêm mô hình biến dạng (dây đàn hồi, hệ số đàn hồi như nhau…).
    6. *Chuyển động đều* hoặc *tịnh tiến có gia tốc không đổi* cũng là bài toán tĩnh học: trong hệ quy chiếu gắn với vật, chỉ cần thêm lực quán tính $-m bold(a)$ đặt tại khối tâm.
  ],
)

#vp-figure(
  hinh-thang(),
  caption: [Hình 1. Thang tựa tường nhẵn, sàn có ma sát: lấy mômen đối với $A$ khử được hai lực $bold(N)_A$, $bold(F)_("ms")$.],
)

== 2. Định lí ba lực và phương pháp hình học

#vp-knowledge-box(
  type: "theorem",
  title: "Ba lực không song song cân bằng thì đồng phẳng và đồng quy",
  color: rgb("#0f4c81"),
  content: [
    1. *Hai lực* cân bằng thì trực đối (cùng giá). *Ba lực* không song song cân bằng thì giá của chúng *đồng phẳng và đồng quy* tại một điểm (lấy mômen đối với giao điểm của hai lực thì lực thứ ba phải qua điểm đó). Ba lực song song: giá của hợp lực chia khoảng cách theo tỉ lệ nghịch với độ lớn.
    2. *Cách dùng:* vẽ giá của hai lực đã biết phương, tìm giao điểm $I$; lực thứ ba (thường là phản lực chưa biết phương, như phản lực bản lề hay phản lực có ma sát) phải đi qua $I$. Bài toán biến thành bài toán *hình học* (Hình 2).
    3. *Đa giác lực:* các lực cân bằng tạo thành đa giác khép kín; với ba lực là *tam giác lực*, áp dụng định lí sin hoặc định lí côsin để tìm độ lớn mà không cần chiếu.
    4. *Phản lực của mặt nhẵn* luôn vuông góc với mặt tiếp xúc: tại một mặt cầu, giá của phản lực đi qua tâm cầu; tại một cạnh (mép) tựa vào mặt phẳng của vật, phản lực vuông góc với mặt phẳng đó.
  ],
)

#vp-figure(
  hinh-ba-luc(),
  caption: [Hình 2. Thanh tựa tường nhẵn và treo bằng dây: giá của $bold(N)$ (nằm ngang), $bold(P)$ (thẳng đứng qua $G$) và $bold(T)$ (dọc dây) gặp nhau tại $I$.],
)

== 3. Trọng tâm và khối tâm

#vp-knowledge-box(
  type: "theorem",
  title: "Công thức, phương pháp khối lượng âm và định lí Pappus",
  color: rgb("#0f4c81"),
  content: [
    1. *Định nghĩa:* $bold(r)_C = frac(sum m_i bold(r)_i, sum m_i) = frac(integral bold(r) thin d m, integral d m)$. Vật có trục hay tâm đối xứng thì trọng tâm nằm trên trục hay tại tâm đó.
    2. *Phương pháp khối lượng âm:* vật bị khoét lỗ = vật đặc $+$ một "vật có khối lượng âm" chiếm chỗ lỗ:
       $ x_C = frac(m_1 x_1 - m_2 x_2, m_1 - m_2). $
       Ví dụ đĩa bán kính $R$ khoét lỗ bán kính $R slash 2$ tiếp xúc trong (Hình 3): $x_C = -frac((R^2 slash 4)(R slash 2), R^2 - R^2 slash 4) = -frac(R, 6)$.
    3. *Bảng trọng tâm* (khoảng cách tới tâm hoặc đáy):
       #table(
         columns: (1.3fr, 1fr, 1.3fr, 1fr),
         stroke: 0.4pt + luma(75%),
         inset: 4pt,
         [Tam giác], [giao 3 trung tuyến], [Nửa vòng dây], [$2 R slash pi$],
         [Nửa đĩa], [$4 R slash (3 pi)$], [Vỏ bán cầu], [$R slash 2$],
         [Bán cầu đặc], [$3 R slash 8$], [Nón đặc (từ đáy)], [$h slash 4$],
       )
    4. *Định lí Pappus:* đường cong (hình phẳng) quay quanh một trục không cắt nó tạo ra mặt (khối) có diện tích (thể tích) bằng độ dài (diện tích) nhân quãng đường trọng tâm đi được. Ví dụ nửa đĩa quay tạo khối cầu: $frac(4, 3) pi R^3 = frac(pi R^2, 2) dot 2 pi x_C$, nên $x_C = frac(4 R, 3 pi)$.
  ],
)

#vp-figure(
  hinh-trong-tam(),
  caption: [Hình 3. Đĩa khoét lỗ coi như đĩa đặc (khối lượng $m_1$, tâm $O$) cộng đĩa nhỏ khối lượng âm ($-m_2$, tâm $O'$).],
)

== 4. Ma sát trong bài toán cân bằng — nón ma sát

#vp-knowledge-box(
  type: "theorem",
  title: "Phản lực toàn phần và điều kiện không trượt",
  color: rgb("#0f4c81"),
  content: [
    1. Ma sát nghỉ $F_("ms") <= mu N$; đặt $tan phi = mu$. Phản lực toàn phần $bold(R) = bold(N) + bold(F)_("ms")$ nằm trong *nón ma sát* góc $phi$ quanh pháp tuyến. *Sắp trượt* ứng với $bold(R)$ nằm trên mặt nón.
    2. *Phương pháp hình học:* nếu vật chịu ba lực, các giá phải đồng quy; vật cân bằng được khi giao điểm đó nằm *trong miền chung của các nón ma sát* tại các điểm tiếp xúc. Ví dụ thang có ma sát ở cả hai đầu (Hình 4): thang đứng được khi đường thẳng đứng qua trọng tâm cắt miền giao của hai nón.
    3. *Thang tựa tường nhẵn, sàn ma sát:* $tan alpha_min = frac(1, 2 mu)$. *Thang có ma sát ở cả sàn* ($mu_1$) *và tường* ($mu_2$): $tan alpha_min = frac(1 - mu_1 mu_2, 2 mu_1)$.
    4. *Tự hãm:* khi lực tác dụng (cùng phản lực) lệch pháp tuyến góc nhỏ hơn $phi$, vật không thể trượt dù lực lớn bao nhiêu — trọng lực trở nên không đáng kể. Đây là nguyên tắc của nêm chèn, chốt hãm, ốc vít không tự tuột.
    5. *Bài toán "lực nhỏ nhất":* lực cần ít nhất khi vật ở trạng thái sắp trượt; chọn hướng lực vuông góc với phương (đã biết) của phản lực toàn phần.
  ],
)

#vp-figure(
  hinh-non-thang(),
  caption: [Hình 4. Nón ma sát tại chân thang (xanh) và tại tường (đỏ): thang cân bằng được khi đường thẳng đứng qua trọng tâm đi qua miền chung của hai nón.],
)

== 5. Chân đế, sự lật đổ và "trượt hay lật trước"

#vp-knowledge-box(
  type: "theorem",
  title: "Điều kiện đứng vững",
  color: rgb("#0f4c81"),
  content: [
    1. Vật tựa trên mặt phẳng tại nhiều điểm đứng vững khi giá của trọng lực (hoặc của trọng lực hiệu dụng trong hệ có gia tốc) đi qua *mặt chân đế* — đa giác lồi nhỏ nhất chứa mọi điểm tiếp xúc.
    2. *Lúc sắp lật*, toàn bộ phản lực dồn về *mép* $K$ của chân đế (như khi ta sắp ngã về trước, toàn bộ trọng lượng dồn lên mũi chân): lấy mômen đối với $K$ để khử phản lực và ma sát.
    3. *Hộp trên dốc tăng dần độ nghiêng* (đáy $b$, cao $h$, trọng tâm ở chính giữa — Hình 5): vật trượt khi $tan alpha > mu$, lật khi $tan alpha > b slash h$. Vậy *trượt trước nếu $mu < b slash h$, lật trước nếu $mu > b slash h$*.
    4. *Hộp bị đẩy ngang* ở độ cao $H$: trượt khi $F > mu m g$, lật quanh mép trước khi $F > frac(m g b, 2 H)$. Đẩy càng cao càng dễ lật.
    5. *Xe vào cua:* xe có khoảng cách hai bánh $d$, trọng tâm cao $h$ bị lật (nếu không trượt trước) khi $frac(v^2, g R) > frac(d, 2 h)$ — trọng trường hiệu dụng ra khỏi chân đế.
  ],
)

#vp-figure(
  hinh-lat(),
  caption: [Hình 5. (a) Giá của trọng lực đi qua mặt chân đế: vật đứng vững; (b) giới hạn lật: giá trọng lực đi qua mép $K$, khi đó $tan alpha = b slash h$.],
)

== 6. Các dạng cân bằng và thế năng

#vp-knowledge-box(
  type: "theorem",
  title: "Bền — không bền — phiếm định",
  color: rgb("#0f4c81"),
  content: [
    1. Ở vị trí cân bằng, thế năng có giá trị dừng; cân bằng *bền* khi thế năng *cực tiểu*, *không bền* khi cực đại, *phiếm định* khi không đổi lúc lệch khỏi vị trí cân bằng. Với vật chỉ chịu trọng lực và các liên kết không sinh công: cân bằng bền khi trọng tâm thấp nhất so với các vị trí lân cận.
    2. *Hai cách xét tính bền:* (a) cho vật lệch một chút, xét mômen (lực) xuất hiện có kéo vật về hay không; (b) khai triển thế năng đến bậc hai theo độ lệch: $Pi(phi) approx Pi_0 + frac(1, 2) Pi'' phi^2$, bền khi $Pi'' > 0$.
    3. *Vật có đáy cầu bán kính $R$* (con lật đật, Hình 6) đặt trên mặt phẳng, trọng tâm $C$ cách điểm tiếp xúc $h$: khi lăn, tâm cầu $O$ luôn ở ngay trên điểm tiếp xúc, nên cân bằng bền khi $C$ thấp hơn $O$, tức $h < R$.
    4. *Vật đặt trên đỉnh một mặt trụ (cầu)* bán kính $R$, không trượt, trọng tâm cao $h$ trên điểm tiếp xúc: bền khi $h < R$. Tổng quát hai mặt cong bán kính $R_1$ (vật) và $R_2$ (giá đỡ): bền khi $frac(1, h) > frac(1, R_1) + frac(1, R_2)$.
    5. Dao động nhỏ quanh vị trí cân bằng bền có tần số góc $omega^2 = Pi'' slash cal(M)$ với $K = frac(1, 2) cal(M) dot(phi)^2$.
  ],
)

#vp-figure(
  hinh-lat-dat(),
  caption: [Hình 6. Con lật đật: trọng tâm $C$ thấp hơn tâm $O$ của mặt cầu đáy; khi nghiêng, mômen của trọng lực đối với điểm tiếp xúc $K$ kéo vật về vị trí thẳng đứng.],
)

== 7. Nguyên lí công ảo

#vp-knowledge-box(
  type: "theorem",
  title: "Tìm lực bằng một dịch chuyển tưởng tượng",
  color: rgb("#0f4c81"),
  content: [
    1. *Phát biểu:* hệ có các liên kết lí tưởng (không ma sát, thanh cứng, dây không giãn) cân bằng khi tổng công của các *lực hoạt động* trong *mọi dịch chuyển ảo* (nhỏ, tương thích với liên kết) bằng 0:
       $ sum bold(F)_i dot delta bold(r)_i = 0 quad "hay" quad delta Pi = 0. $
       Các phản lực liên kết không xuất hiện — rất mạnh với hệ nhiều thanh khớp, đòn bẩy, palăng.
    2. *Tìm lực căng (lực trong thanh):* tưởng tượng dây dài thêm $delta x$; lực căng sinh công $-T delta x$, thế năng thay đổi $delta Pi$:
       $ T = -frac(d Pi, d x). $
       Ví dụ khung chữ A (Hình 7) với tải $W$ ở đỉnh: $Pi = W ell cos theta$, $x = 2 ell sin theta$, nên $T = frac(W, 2) tan theta$.
    3. *Đòn bẩy, palăng:* tỉ số lực bằng nghịch đảo tỉ số dịch chuyển: "được lợi bao nhiêu lần về lực thì thiệt bấy nhiêu lần về đường đi".
  ],
)

#vp-figure(
  hinh-cong-ao(),
  caption: [Hình 7. Khung chữ A trên sàn nhẵn: khi dây dài thêm $delta x$, đỉnh hạ xuống $delta y$; cân bằng khi $T delta x = W delta y$.],
)

== 8. Dây mềm, dây xích và dây quấn

#vp-knowledge-box(
  type: "theorem",
  title: "Lực căng phân bố dọc theo dây",
  color: rgb("#0f4c81"),
  content: [
    1. *Lực căng trong dây mềm luôn dọc theo dây* tại mọi điểm (xét một đoạn nhỏ: mômen của hai lực căng ở hai đầu phải triệt tiêu).
    2. *Dây treo dưới tác dụng trọng lực:* thành phần nằm ngang của lực căng $T_0$ không đổi dọc dây; thành phần thẳng đứng tại một điểm bằng trọng lượng đoạn dây từ điểm thấp nhất tới điểm đó. Dây xích đồng chất có dạng đường *dây xích* $y = a cosh (x slash a)$ với $a = T_0 slash (lambda g)$; cầu treo (tải phân bố đều theo phương ngang) có dạng *parabol*.
    3. *Dây ép lên mặt cong nhẵn* bán kính $R$ với lực căng $T$: áp lực trên một đơn vị dài bằng $T slash R$. Vòng dây quay tròn với tốc độ góc $omega$: $T = lambda omega^2 R^2$.
    4. *Dây quấn quanh trụ có ma sát* (công thức Euler, Hình 8): xét đoạn dây chắn góc $d theta$, $d N = T d theta$ và $d T = -mu d N$, nên
       $ T_B = T_A e^(-mu theta), $
       với $theta$ là tổng góc ôm. Lực giữ giảm theo hàm mũ — vài vòng dây quấn quanh cọc đủ để một người giữ được con tàu.
  ],
)

#vp-figure(
  hinh-capstan(),
  caption: [Hình 8. Dây ôm trụ cố định có ma sát: mỗi đoạn $d theta$ chịu áp lực $d N = T d theta$ và lực ma sát làm lực căng giảm dần.],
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
      [Nhiều lực chưa biết đặt tại cùng điểm], [Lấy mômen đối với điểm đó (mục 1)],
      [Đúng ba lực, một lực chưa biết phương], [Định lí ba lực đồng quy (mục 2)],
      [Vật bị khoét, ghép nhiều phần], [Khối lượng âm, bảng trọng tâm (mục 3)],
      ["Sắp trượt", "lực nhỏ nhất", "tự hãm"], [Nón ma sát (mục 4)],
      ["Sắp lật", "đứng vững"], [Mômen đối với mép chân đế (mục 5)],
      ["Bền hay không bền"], [Thế năng cực tiểu (mục 6)],
      [Hệ nhiều thanh khớp, palăng], [Công ảo (mục 7)],
      [Dây, xích, dây quấn cọc], [Cân bằng một đoạn nhỏ (mục 8)],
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

// Ví dụ 1: Thang có người leo
#vp-question(
  [*(Chọn điểm lấy mômen)* Một chiếc thang đồng chất dài $L = 4 thin "m"$, khối lượng $m = 20 thin "kg"$ tựa vào tường thẳng đứng nhẵn, chân thang trên sàn có hệ số ma sát $mu = 0,4$; thang hợp với sàn góc $alpha$ (Hình 1). \
    a) Khi chưa có người, tìm góc $alpha$ nhỏ nhất để thang không trượt. \
    b) Đặt thang ở góc $alpha = 60 degree$. Một người khối lượng $M = 60 thin "kg"$ leo lên thang. Người đó leo được tới vị trí cách chân thang bao xa thì thang bắt đầu trượt?],
  type: "essay",
  sol: [
    Thang chịu: trọng lực $m g$ tại trung điểm $G$, trọng lực của người $M g$ tại $D$ ($A D = x$), phản lực của tường $N_B$ (nằm ngang, tường nhẵn), phản lực $N_A$ và ma sát $F_("ms")$ ở chân thang (hướng vào tường).

    *Lực:* $F_("ms") = N_B$, $N_A = (m + M) g$. *Mômen đối với $A$* (khử $N_A$ và $F_("ms")$):
    $ N_B L sin alpha = m g frac(L, 2) cos alpha + M g x cos alpha. $
    Điều kiện không trượt $F_("ms") = N_B <= mu (m + M) g$:
    $ (frac(m, 2) + frac(M x, L)) cot alpha <= mu (m + M). $
    a) $M = 0$: $tan alpha >= frac(1, 2 mu) = 1,25$, nên $alpha_min approx 51,3 degree$.

    b) $x_max = frac(L, M) [mu (m + M) tan alpha - frac(m, 2)] = frac(4, 60) (0,4 dot 80 dot sqrt(3) - 10) approx 3,03 thin "m"$. Người leo quá $3,03 thin "m"$ (khoảng $3 slash 4$ chiều dài thang) thì thang trượt. Nhận xét: càng lên cao càng nguy hiểm, vì mômen của trọng lực người tăng mà ma sát tối đa không đổi.
  ],
)

// Ví dụ 2: Thanh trong bát bán cầu (định lí ba lực)
#vp-question(
  [*(Định lí ba lực)* Một thanh đồng chất dài $2 a$ nằm cân bằng, một đầu $A$ tựa vào mặt trong của một cái bát bán cầu nhẵn bán kính $R$, thanh tì lên miệng bát tại $C$ và một phần thò ra ngoài (hình). Tìm góc $theta$ giữa thanh và phương ngang. Áp dụng cho $a = R$.
    #align(center, hinh-thanh-bat())],
  type: "essay",
  sol: [
    Thanh chịu ba lực: phản lực $bold(N)_A$ (vuông góc mặt bát, nên *đi qua tâm* $O$), phản lực $bold(N)_C$ tại miệng bát (vuông góc *với thanh*), và trọng lực $bold(P)$ tại trung điểm $G$. Ba lực đồng quy tại $I$.

    *Hình học:* đường thẳng $A O$ cắt đường tròn tại điểm $A'$ xuyên tâm đối với $A$. Vì $A A'$ là đường kính nên $hat(A C A') = 90 degree$, tức đường vuông góc với thanh tại $C$ đi qua $A'$. Vậy $I equiv A'$. Đặt gốc tại $O$, miệng bát là đường kính nằm ngang, $C = (R, 0)$. Dây cung $A C$ hợp với đường kính góc $theta$ nên $A C = 2 R cos theta$ và
    $ A = (-R cos 2 theta, -R sin 2 theta), quad I = A' = (R cos 2 theta, R sin 2 theta). $
    Trọng tâm $G$ cách $A$ đoạn $a$ dọc thanh: $x_G = -R cos 2 theta + a cos theta$. Điều kiện $G$ nằm trên đường thẳng đứng qua $I$ ($x_G = x_I$):
    $ 2 R cos 2 theta = a cos theta quad => quad 4 R cos^2 theta - a cos theta - 2 R = 0, $
    $ cos theta = frac(a + sqrt(a^2 + 32 R^2), 8 R). $
    *Áp dụng* $a = R$: $cos theta = frac(1 + sqrt(33), 8) approx 0,843$, $theta approx 32,5 degree$. Kiểm tra điều kiện thanh tì được lên miệng bát: $A C = 2 R cos theta approx 1,69 R < 2 a$.
  ],
)

// Ví dụ 3: Trọng tâm đĩa khoét lỗ
#vp-question(
  [*(Khối lượng âm)* Một tấm kim loại phẳng đồng chất hình tròn bán kính $R$ bị khoét một lỗ tròn bán kính $R slash 2$ tiếp xúc trong với mép tấm (Hình 3). \
    a) Xác định trọng tâm $C$ của tấm. \
    b) Treo tấm vào một sợi dây buộc tại điểm $M$ trên mép, với $O M$ vuông góc với đường nối tâm $O O'$. Khi cân bằng, đường kính $O O'$ hợp với phương thẳng đứng góc bao nhiêu?],
  type: "essay",
  sol: [
    a) Coi tấm = đĩa đặc (khối lượng $m_1 prop R^2$, tâm $O$) cộng đĩa khối lượng âm ($-m_2$, $m_2 prop R^2 slash 4$, tâm $O'$ cách $O$ đoạn $R slash 2$). Chọn trục $O x$ theo $O O'$:
    $ x_C = frac(m_1 dot 0 - m_2 dot R slash 2, m_1 - m_2) = -frac((1 slash 4)(R slash 2), 1 - 1 slash 4) = -frac(R, 6). $
    Trọng tâm nằm trên đường $O O'$, về phía *ngược* lỗ, cách $O$ một đoạn $R slash 6$.

    b) Khi treo, trọng tâm $C$ nằm trên đường thẳng đứng qua điểm treo $M$. Trong tam giác vuông $M O C$ (vuông tại $O$): $tan hat(O M C) = frac(O C, O M) = frac(R slash 6, R) = frac(1, 6)$. Phương thẳng đứng là $M C$, còn $O M$ vuông góc với $O O'$, nên góc giữa $O O'$ và phương thẳng đứng bằng $90 degree - arctan frac(1, 6) approx 80,5 degree$.
  ],
)

// Ví dụ 4: Trượt hay lật
#vp-question(
  [*(Trượt hay lật trước)* Một khối hộp đồng chất có đáy $b = 0,4 thin "m"$, chiều cao $h = 0,8 thin "m"$ đặt trên một tấm ván. Nâng dần một đầu ván để tăng góc nghiêng $alpha$ (Hình 5). Hộp sẽ trượt hay lật trước, ở góc nào, nếu hệ số ma sát giữa hộp và ván là (a) $mu = 0,3$; (b) $mu = 0,6$?],
  type: "essay",
  sol: [
    *Điều kiện trượt:* thành phần trọng lực dọc dốc vượt ma sát nghỉ cực đại: $tan alpha > mu$.

    *Điều kiện lật:* lúc sắp lật, phản lực dồn về mép dưới $K$; hộp lật khi giá của trọng lực ra ngoài chân đế, tức trọng tâm vượt qua đường thẳng đứng qua $K$. Trọng tâm cách mặt ván $h slash 2$, cách mép $K$ (theo phương dọc dốc) $b slash 2$, nên điều kiện lật là $tan alpha > frac(b slash 2, h slash 2) = frac(b, h) = 0,5$.

    a) $mu = 0,3 < 0,5$: hộp *trượt trước*, khi $alpha = arctan 0,3 approx 16,7 degree$.

    b) $mu = 0,6 > 0,5$: hộp *lật trước*, khi $alpha = arctan 0,5 approx 26,6 degree$ (lúc đó ma sát vẫn đủ giữ cho hộp không trượt).

    Nhận xét: vật càng cao, càng hẹp và ma sát càng lớn thì càng dễ lật trước khi trượt.
  ],
)

// Ví dụ 5: Lăn khối trụ qua bậc
#vp-question(
  [*(Lực nhỏ nhất — mômen đối với mép)* Một khối trụ đồng chất khối lượng $m = 20 thin "kg"$, bán kính $R = 0,5 thin "m"$ tì vào mép $K$ của một bậc thềm cao $h = 0,2 thin "m"$ (hình). Lấy $g = 9,8 thin "m/s"^2$. \
    a) Tìm lực nằm ngang $F$ đặt vào trục $O$ vừa đủ để nâng trụ lên bậc. \
    b) Nếu lực đặt vào trục nhưng có hướng tùy ý thì lực nhỏ nhất bằng bao nhiêu? \
    c) Nếu được đặt lực vào bất kì điểm nào trên vành trụ thì lực nhỏ nhất bằng bao nhiêu?
    #align(center, hinh-tru-bac())],
  type: "essay",
  sol: [
    Lúc trụ vừa nhấc khỏi mặt đất, phản lực của đất bằng 0; trụ chỉ còn tì vào mép $K$. Lấy *mômen đối với $K$* để khử phản lực tại $K$. Khoảng cách ngang từ $K$ tới trục:
    $ d = sqrt(R^2 - (R - h)^2) = sqrt(h (2 R - h)) = sqrt("0,2" dot "0,8") = 0,4 thin "m". $
    a) Cánh tay đòn của lực ngang đặt tại $O$ là $R - h$: $F (R - h) = m g d$, nên $F = frac(m g d, R - h) = (196 dot 0,4)/(0,3) approx 261 thin "N"$.

    b) Lực đặt tại $O$ có cánh tay đòn lớn nhất bằng $K O = R$ khi vuông góc với $K O$: $F_min = frac(m g d, R) approx 157 thin "N"$.

    c) Điểm trên vành xa $K$ nhất là điểm xuyên tâm đối với $K$, cách $K$ đoạn $2 R$; lực đặt tại đó, vuông góc với đường kính qua $K$: $F_min = frac(m g d, 2 R) approx 78,4 thin "N"$.
  ],
)

// Ví dụ 6: Khung chữ A — công ảo
#vp-question(
  [*(Nguyên lí công ảo)* Hai thanh đồng chất, mỗi thanh dài $ell$ khối lượng $m$, nối khớp ở đỉnh tạo thành khung chữ A đứng trên sàn nhẵn; hai chân nối với nhau bằng một sợi dây nằm ngang sao cho mỗi thanh hợp với phương thẳng đứng góc $theta$ (Hình 7). Một vật khối lượng $M$ treo ở đỉnh. Tìm lực căng dây bằng hai cách.],
  type: "essay",
  sol: [
    *Cách 1 (công ảo).* Thế năng của hệ: $Pi = M g ell cos theta + 2 m g frac(ell, 2) cos theta = (M + m) g ell cos theta$. Khoảng cách hai chân $x = 2 ell sin theta$. Khi dây dài thêm $delta x$, công của lực căng $-T delta x$ cùng với $-delta Pi$ có tổng bằng 0 (sàn nhẵn, khớp lí tưởng không sinh công):
    $ T = -frac(d Pi, d x) = -frac(d Pi slash d theta, d x slash d theta) = frac((M + m) g ell sin theta, 2 ell cos theta) = frac((M + m) g, 2) tan theta. $

    *Cách 2 (mômen).* Do đối xứng, mỗi chân chịu phản lực của sàn $N = frac((M + 2 m) g, 2)$. Xét một thanh, lấy mômen đối với khớp ở đỉnh (khử lực khớp và trọng lực của vật treo — coi vật treo tác dụng lên khớp): phản lực $N$ có cánh tay đòn $ell sin theta$, lực căng $T$ có cánh tay đòn $ell cos theta$, trọng lực thanh có cánh tay đòn $frac(ell, 2) sin theta$:
    $ N ell sin theta = T ell cos theta + m g frac(ell, 2) sin theta quad => quad T = frac((M + m) g, 2) tan theta. $
    Hai cách trùng nhau; công ảo không cần tính phản lực sàn và lực ở khớp.
  ],
)

// Ví dụ 7: Con lật đật
#vp-question(
  [*(Cân bằng bền)* Một con lật đật gồm một bán cầu đặc bán kính $R$ gắn với một hình trụ đặc cùng bán kính, chiều cao $H$, cùng vật liệu (Hình 6). Đặt vật trên mặt bàn nằm ngang với mặt cầu tiếp xúc bàn. Tìm điều kiện của $H$ để vị trí thẳng đứng là cân bằng bền.],
  type: "essay",
  sol: [
    Khi vật lăn (không trượt) trên bàn, tâm $O$ của mặt cầu luôn nằm ngay trên điểm tiếp xúc $K$, ở độ cao $R$ không đổi. Nếu trọng tâm $C$ nằm *dưới* $O$ (cách $O$ đoạn $s$ dọc trục), khi nghiêng góc $phi$ độ cao của $C$ là $R - s cos phi$ — tăng lên, nên thế năng cực tiểu ở vị trí thẳng đứng: *cân bằng bền khi $C$ thấp hơn $O$*.

    Đặt gốc tại $O$ (mặt phẳng tiếp giáp giữa bán cầu và trụ), chiều dương hướng lên:
    - bán cầu: khối lượng $prop frac(2, 3) pi R^3$, trọng tâm tại $-frac(3 R, 8)$;
    - trụ: khối lượng $prop pi R^2 H$, trọng tâm tại $+frac(H, 2)$.
    $C$ thấp hơn $O$ khi
    $ frac(2, 3) R^3 dot frac(3 R, 8) > R^2 H dot frac(H, 2) quad <=> quad H^2 < frac(R^2, 2) quad <=> quad H < frac(R, sqrt(2)) approx 0,71 R. $
    Khi $H = R slash sqrt(2)$, trọng tâm trùng $O$: cân bằng phiếm định — vật nằm yên ở mọi góc nghiêng.
  ],
)

// Ví dụ 8: Dây quấn cọc (Euler)
#vp-question(
  [*(Dây quấn trụ — công thức Euler)* Một sợi dây thừng được quấn $3$ vòng quanh một cọc trụ cố định trên bến tàu, hệ số ma sát giữa dây và cọc $mu = 0,3$. Đầu dây phía tàu chịu lực kéo $T_A = 10 thin "kN"$. Cần giữ đầu kia bằng lực tối thiểu bao nhiêu? Chứng minh công thức đã dùng.],
  type: "essay",
  sol: [
    *Chứng minh* (Hình 8): xét đoạn dây nhỏ chắn góc $d theta$, lực căng hai đầu $T$ và $T + d T$. Theo phương pháp tuyến, hợp của hai lực căng (mỗi lực lệch $d theta slash 2$) cân bằng với áp lực của cọc: $d N = 2 T sin frac(d theta, 2) approx T d theta$. Theo phương tiếp tuyến, khi dây sắp trượt về phía tàu, ma sát hướng ngược lại và đạt giá trị cực đại: $-d T = mu d N = mu T d theta$. Tích phân:
    $ frac(d T, T) = -mu d theta quad => quad T_B = T_A e^(-mu theta). $
    *Áp dụng:* $3$ vòng ứng với $theta = 6 pi$: $T_B = 10^4 dot e^(-0,3 dot 6 pi) approx 10^4 dot 0,0035 = 35 thin "N"$. Chỉ cần lực cỡ trọng lượng vật $3,5 thin "kg"$ để giữ con tàu! Mỗi vòng quấn thêm, lực cần giữ giảm $e^(2 pi mu) approx 6,6$ lần.
  ],
)

// Ví dụ 9: Dây xích treo
#vp-question(
  [*(Dây treo)* Một sợi dây xích đồng chất khối lượng $m$ treo ở hai điểm cùng độ cao; tiếp tuyến của dây tại hai đầu hợp với phương ngang góc $theta$ (hình). Tìm lực căng tại hai đầu và tại điểm thấp nhất $M$. Áp dụng: $m = 10 thin "kg"$, $theta = 30 degree$. Có thể căng dây thật thẳng nằm ngang được không?
    #align(center, hinh-xich-treo())],
  type: "essay",
  sol: [
    *Cả dây:* hai lực căng ở hai đầu (dọc theo tiếp tuyến) cân bằng trọng lực: $2 T sin theta = m g$, nên
    $ T = frac(m g, 2 sin theta). $
    *Nửa dây bên phải* (từ $M$ tới đầu dây): chịu lực căng $T_0$ nằm ngang tại $M$ (tiếp tuyến nằm ngang ở điểm thấp nhất), lực căng $T$ ở đầu dây và trọng lực $m g slash 2$. Theo phương ngang: $T_0 = T cos theta = frac(m g, 2 tan theta)$. Thành phần ngang của lực căng như nhau tại mọi điểm của dây.

    *Số:* $T = 98/(2 dot 0,5) = 98 thin "N"$, $T_0 = frac(98, 2 tan 30 degree) approx 84,9 thin "N"$.

    *Không thể* căng thẳng hoàn toàn: khi $theta -> 0$, $T -> infinity$. Dây luôn võng xuống, dù kéo mạnh đến đâu.
  ],
)

// Ví dụ 10: Ba khúc gỗ tròn xếp chồng (Zhou)
#vp-question(
  [*(Hệ nhiều vật có ma sát)* Hai khúc gỗ tròn giống nhau đặt trên mặt bàn nằm ngang, sát nhau; khúc thứ ba giống hệt đặt lên trên, tựa vào hai khúc dưới (hình). Tìm hệ số ma sát nhỏ nhất giữa các khúc gỗ với nhau, và giữa khúc gỗ với mặt bàn, để hệ cân bằng.
    #align(center, hinh-ba-tru())],
  type: "essay",
  sol: [
    Tâm ba khúc gỗ tạo thành tam giác đều; đường nối tâm khúc trên với khúc dưới hợp với phương thẳng đứng góc $30 degree$. Xét khúc dưới bên phải: chịu áp lực $N$ và ma sát $f$ từ khúc trên (tại điểm tiếp xúc trên), phản lực $N'$ và ma sát $f'$ từ bàn, trọng lực $m g$.

    *Mômen đối với tâm khúc dưới:* $N$, $N'$ và trọng lực đều đi qua tâm, nên mômen của hai lực ma sát phải triệt tiêu: $f R = f' R$, tức $f = f'$.

    *Theo phương ngang* (khúc dưới bị đẩy ra ngoài, ma sát giữ lại): $N sin 30 degree = f cos 30 degree + f'$, suy ra
    $ frac(f, N) = frac(sin 30 degree, 1 + cos 30 degree) = frac(1, 2 + sqrt(3)) = 2 - sqrt(3) approx 0,268. $
    *Khúc trên, theo phương thẳng đứng:* $2 N cos 30 degree + 2 f sin 30 degree = m g$, tức $sqrt(3) N + f = m g$, nên $N = frac(m g, 2)$, $f = frac((2 - sqrt(3)) m g, 2)$.

    *Bàn:* tổng phản lực của bàn bằng $3 m g$, mỗi khúc dưới $N' = frac(3 m g, 2)$. Vậy
    $ mu_("gỗ–gỗ") >= 2 - sqrt(3) approx 0,268, quad mu_("gỗ–bàn") >= frac(f', N') = frac(2 - sqrt(3), 3) approx 0,089. $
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
#vp-instructions(reset: true)[Vận dụng các phương pháp ở Phần I để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển). Với mỗi bài, hãy thử giải bằng hai cách (đại số và hình học, hoặc lực và công ảo) để kiểm tra.]

// Bài 1
#vp-question(
  [Một vật khối lượng $m$ được treo bằng hai sợi dây nhẹ $A K$, $B K$ dài lần lượt $ell_1 = 0,3 thin "m"$ và $ell_2 = 0,4 thin "m"$; hai điểm treo $A$, $B$ cùng độ cao, cách nhau $d = 0,5 thin "m"$ (hình). Tìm lực căng của mỗi dây theo $m g$.
    #align(center, hinh-bai-hai-day())],
  type: "essay",
  sol: [
    Ba cạnh $0,3$; $0,4$; $0,5$ tạo tam giác vuông tại $K$, nên hai dây vuông góc với nhau. Dây $A K$ hợp với phương ngang góc $hat(A)$ với $cos hat(A) = frac(ell_1, d) = 0,6$; dây $B K$ hợp với phương ngang góc $hat(B)$, $cos hat(B) = 0,8$.

    *Tam giác lực* $bold(T)_1 + bold(T)_2 + m bold(g) = bold(0)$ là tam giác vuông (vì $bold(T)_1 perp bold(T)_2$) có cạnh huyền $m g$. Góc giữa $bold(T)_1$ và phương thẳng đứng bằng $90 degree - hat(A)$, nên
    $ T_1 = m g cos(90 degree - hat(A)) = m g sin hat(A) = 0,8 thin m g, quad T_2 = m g sin hat(B) = 0,6 thin m g. $
    Kiểm tra theo phương ngang: $T_1 cos hat(A) = 0,48 m g = T_2 cos hat(B)$. Dây ngắn hơn chịu lực lớn hơn.
  ],
)

// Bài 2
#vp-question(
  [Thanh đồng chất $O A$ dài $L = 2 thin "m"$, khối lượng $m = 10 thin "kg"$ nằm ngang, đầu $O$ gắn bản lề vào tường; đầu $A$ được giữ bởi dây $A C$ buộc vào tường, dây hợp với thanh góc $alpha = 30 degree$; tại $A$ treo vật $M = 20 thin "kg"$ (hình). Tìm lực căng dây và phản lực của bản lề (độ lớn, hướng). Lấy $g = 9,8 thin "m/s"^2$.
    #align(center, hinh-bai-can-truc())],
  type: "essay",
  sol: [
    *Mômen đối với $O$* (khử phản lực bản lề): $T L sin alpha = M g L + m g frac(L, 2)$, nên
    $ T = frac((M + m slash 2) g, sin alpha) = (25 dot 9,8)/(0,5) = 490 thin "N". $
    *Phản lực bản lề* $bold(Q) = (Q_x, Q_y)$ (trục $x$ hướng ra xa tường, $y$ hướng lên):
    $ Q_x = T cos alpha approx 424 thin "N", quad Q_y = (M + m) g - T sin alpha = 294 - 245 = 49 thin "N". $
    $Q = sqrt(Q_x^2 + Q_y^2) approx 427 thin "N"$, hướng ra xa tường và chếch lên góc $arctan frac(49, 424) approx 6,6 degree$. *Kiểm tra bằng định lí ba lực:* thay trọng lượng thanh và vật bằng hợp lực $294 thin "N"$ đặt cách $O$ đoạn $frac(20 dot 2 + 10 dot 1, 30) = frac(5, 3) thin "m"$; giá của $bold(Q)$ phải đi qua giao điểm của giá hợp lực này với dây $A C$.
  ],
)

// Bài 3
#vp-question(
  [Một chiếc thang đồng chất tựa vào tường; hệ số ma sát giữa thang và sàn là $mu_1$, giữa thang và tường là $mu_2$. Tìm góc nhỏ nhất $alpha$ giữa thang và sàn để thang không trượt. Kiểm tra kết quả bằng phương pháp nón ma sát.],
  type: "essay",
  sol: [
    Ở trạng thái sắp trượt, ma sát ở cả hai đầu đạt cực đại: tại sàn $f_1 = mu_1 N_1$ (hướng vào tường), tại tường $f_2 = mu_2 N_2$ (hướng lên). Với thang dài $L$, khối lượng $m$:
    $ N_2 = mu_1 N_1, quad N_1 + mu_2 N_2 = m g quad => quad N_1 = frac(m g, 1 + mu_1 mu_2). $
    *Mômen đối với chân thang:* $N_2 L sin alpha + f_2 L cos alpha = m g frac(L, 2) cos alpha$. Thay vào và chia cho $N_1 L cos alpha$:
    $ mu_1 tan alpha + mu_1 mu_2 = frac(1 + mu_1 mu_2, 2) quad => quad tan alpha_min = frac(1 - mu_1 mu_2, 2 mu_1). $
    *Kiểm tra bằng nón ma sát* (Hình 4): tại $alpha_min$, hai phản lực toàn phần nằm trên mép hai nón và cùng đi qua một điểm trên đường thẳng đứng qua trọng tâm. Với $mu_2 = 0$ ta về kết quả quen thuộc $tan alpha_min = frac(1, 2 mu_1)$; với $mu_1 mu_2 >= 1$ thang đứng được ở mọi góc.
  ],
)

// Bài 4
#vp-question(
  [a) Bằng tích phân, chứng minh trọng tâm của một bán cầu đặc đồng chất bán kính $R$ cách tâm mặt phẳng đáy $frac(3 R, 8)$. \
    b) Dùng định lí Pappus, tìm trọng tâm của một nửa đĩa tròn và của một nửa vòng dây tròn bán kính $R$.],
  type: "essay",
  sol: [
    a) Chia bán cầu thành các lớp mỏng nằm ngang ở độ cao $z$, bán kính $sqrt(R^2 - z^2)$, thể tích $d V = pi (R^2 - z^2) d z$:
    $ z_C = frac(integral_0^R z pi (R^2 - z^2) d z, integral_0^R pi (R^2 - z^2) d z) = frac(R^4 slash 2 - R^4 slash 4, R^3 - R^3 slash 3) = frac(R^4 slash 4, 2 R^3 slash 3) = frac(3 R, 8). $

    b) *Nửa đĩa* quay quanh đường kính tạo thành khối cầu: $frac(4, 3) pi R^3 = frac(pi R^2, 2) dot 2 pi x_C$, nên $x_C = frac(4 R, 3 pi) approx 0,42 R$.

    *Nửa vòng dây* quay quanh đường kính tạo thành mặt cầu: $4 pi R^2 = pi R dot 2 pi x_C$, nên $x_C = frac(2 R, pi) approx 0,64 R$ — xa tâm hơn nửa đĩa vì toàn bộ khối lượng nằm ở mép.
  ],
)

// Bài 5
#vp-question(
  [*(Zhou)* $N$ viên gạch giống nhau, mỗi viên dài $L$, được xếp chồng lên nhau ở mép bàn, viên trên nhô ra so với viên dưới. Đoạn nhô ra lớn nhất của viên trên cùng so với mép bàn là bao nhiêu? Đoạn này thay đổi thế nào khi $N -> infinity$? Tính với $N = 4$.],
  type: "essay",
  sol: [
    Xét từ trên xuống. Để các viên phía trên đứng vững, trọng tâm *của cả chồng phía trên* phải nằm trên mép viên ngay dưới; ở giới hạn thì nằm đúng tại mép.

    Gọi $d_k$ là đoạn viên thứ $k$ (tính từ trên) nhô ra so với viên thứ $k + 1$ (viên thứ $N + 1$ là mặt bàn). $k$ viên trên cùng có trọng tâm nằm trên mép viên $k + 1$. Viên $k + 1$ có trọng tâm cách mép của nó $L slash 2$; chồng $k + 1$ viên có trọng tâm nằm trên mép viên $k + 2$, nên
    $ d_(k + 1) = frac(k dot 0 + 1 dot L slash 2, k + 1) = frac(L, 2 (k + 1)). $
    Đoạn nhô tổng cộng:
    $ D_N = sum_(k = 1)^N frac(L, 2 k) = frac(L, 2) (1 + frac(1, 2) + frac(1, 3) + dots + frac(1, N)). $
    Chuỗi điều hòa phân kì nên $D_N -> infinity$ khi $N -> infinity$ (tăng như $frac(L, 2) ln N$): về lí thuyết có thể nhô ra xa tùy ý! Với $N = 4$: $D_4 = frac(L, 2) dot frac(25, 12) approx 1,04 L$ — viên trên cùng đã nằm hoàn toàn ngoài mép bàn.
  ],
)

// Bài 6
#vp-question(
  [*(Morin)* Một cuộn chỉ gồm vành ngoài bán kính $R$ lăn trên sàn và lõi bán kính $r$; sợi chỉ quấn quanh lõi, đầu chỉ đi ra từ phía dưới lõi và được kéo với lực $T$ hợp với phương ngang góc $theta$ (hình). \
    a) Khi $theta = 0$, cuộn chỉ lăn về phía nào? \
    b) Với góc $theta$ nào thì cuộn chỉ đứng yên (giả sử ma sát đủ lớn để không trượt)? \
    c) Với $theta$ lớn hơn giá trị ở câu b, cuộn chỉ lăn về phía nào?
    #align(center, hinh-bai-cuon-chi())],
  type: "essay",
  sol: [
    Cuộn chỉ lăn không trượt quay quanh điểm tiếp xúc $K$ với sàn; xét *mômen của lực kéo đối với $K$* (phản lực và ma sát đặt tại $K$ không gây mômen).

    a) $theta = 0$: lực kéo nằm ngang, đặt ở độ cao $R - r > 0$ so với $K$, gây mômen làm cuộn chỉ quay theo chiều lăn *về phía lực kéo* — cuộn chỉ đi về phía người kéo (và cuộn thêm chỉ vào).

    b) Cuộn chỉ đứng yên khi giá của lực kéo *đi qua $K$*. Giá của lực tiếp tuyến với lõi; khoảng cách từ tâm $O$ tới giá bằng $r$, khoảng cách từ $O$ tới $K$ bằng $R$, nên góc giữa giá và $K O$ thỏa mãn
    $ cos theta = frac(r, R). $
    c) $theta > arccos(r slash R)$: giá lực đi phía bên kia $K$, mômen đổi chiều — cuộn chỉ lăn *ra xa* người kéo (nhả chỉ ra). Đây là thí nghiệm vui "cuộn chỉ vâng lời".
  ],
)

// Bài 7
#vp-question(
  [Một khối hộp đồng chất có đáy $b$, chiều cao $h$ đặt trên sàn, hệ số ma sát $mu$. Đẩy hộp bằng lực nằm ngang $F$ đặt ở độ cao $H$ (hình). Hộp sẽ trượt hay lật? Tìm điều kiện của $H$ để có thể đẩy hộp trượt mà không lật.
    #align(center, hinh-bai-hop-day())],
  type: "essay",
  sol: [
    *Trượt* khi $F > mu m g$ (lực ngang lớn hơn ma sát nghỉ cực đại; phản lực sàn bằng $m g$).

    *Lật* quanh mép trước $K$: lúc sắp lật, phản lực dồn về $K$; mômen đối với $K$: $F H > m g frac(b, 2)$, tức $F > frac(m g b, 2 H)$.

    Khi tăng dần $F$, điều nào xảy ra trước ứng với ngưỡng nhỏ hơn. Hộp trượt mà không lật khi $mu m g < frac(m g b, 2 H)$, tức
    $ H < frac(b, 2 mu). $
    Nếu $frac(b, 2 mu) > h$ thì đẩy ở độ cao nào hộp cũng trượt trước. Kinh nghiệm thực tế: muốn đẩy tủ cao mà không đổ, hãy đẩy thấp.
  ],
)

// Bài 8
#vp-question(
  [*(Kalda)* Một thanh nhẹ, đầu trên gắn bản lề vào trần, đầu dưới tì lên một tấm ván nằm trên sàn; thanh hợp với phương thẳng đứng góc $alpha$ và nghiêng như hình. Hệ số ma sát giữa thanh và ván là $mu_1$, giữa ván và sàn là $mu_2$. Người ta kéo tấm ván sang trái. Tìm điều kiện để không thể kéo được tấm ván dù lực kéo lớn bao nhiêu. Nếu kéo ván sang phải thì sao?
    #align(center, hinh-bai-thanh-ham())],
  type: "essay",
  sol: [
    Thanh nhẹ, chỉ chịu lực ở hai đầu (bản lề và chỗ tì) nên lực ván tác dụng lên thanh hướng *dọc theo thanh*, hướng lên về phía bản lề. Lực này gồm phản lực $N$ (thẳng đứng) và ma sát $f$ (nằm ngang), với $frac(f, N) = tan alpha$.

    *Kéo ván sang trái:* ma sát do ván tác dụng lên đầu thanh hướng sang trái — cùng chiều với thành phần nằm ngang của lực dọc thanh. Muốn kéo ván trượt dưới đầu thanh cần $f = mu_1 N$; nhưng thanh chỉ "chấp nhận" lực có $f = N tan alpha$. Nếu
    $ tan alpha < mu_1, $
    ma sát nghỉ luôn đủ: kéo càng mạnh, thanh càng ép xuống ($N$ tăng theo), ván bị kẹt — hiện tượng *tự hãm*, không phụ thuộc $mu_2$. Nếu $tan alpha > mu_1$, ván trượt được, và lực kéo cần thiết hữu hạn.

    *Kéo ván sang phải:* ma sát lên đầu thanh hướng sang phải, kéo thanh ra xa phương thẳng đứng, đầu thanh nâng lên khỏi ván — ván được kéo dễ dàng. Đây là nguyên lí của cái chặn cửa và nhiều cơ cấu "một chiều".
  ],
)

// Bài 9
#vp-question(
  [Một ống trụ rỗng, hở hai đầu, bán kính trong $R$, trọng lượng $P$ đặt thẳng đứng trên mặt bàn. Trong ống có hai quả cầu nhẵn giống nhau, mỗi quả bán kính $r$, trọng lượng $W$ ($r < R < 2 r$), xếp chồng như hình. Bỏ qua ma sát. \
    a) Tìm lực mỗi quả cầu ép lên thành ống. \
    b) Tìm trọng lượng tối thiểu của ống để ống không bị lật.
    #align(center, hinh-bai-ong-cau())],
  type: "essay",
  sol: [
    a) Gọi $theta$ là góc giữa đường nối hai tâm và phương ngang: khoảng cách ngang giữa hai tâm $2 R - 2 r = 2 r cos theta$, nên $cos theta = frac(R - r, r)$. *Quả trên* chịu trọng lực $W$, phản lực thành ống $N_2$ (nằm ngang) và lực ép $N$ của quả dưới (dọc đường nối tâm):
    $ N sin theta = W, quad N_2 = N cos theta = W cot theta. $
    *Hai quả cùng xét:* các lực nằm ngang chỉ gồm $N_1$ và $N_2$ nên $N_1 = N_2 = W cot theta$; bàn đỡ quả dưới lực $2 W$.

    b) Ống chịu hai lực $N_1$, $N_2$ bằng nhau, ngược chiều, đặt ở hai độ cao chênh nhau $2 r sin theta$ — một *ngẫu lực* có mômen $W cot theta dot 2 r sin theta = 2 W r cos theta = 2 W (R - r)$, có xu hướng lật ống quanh một mép đáy. Mômen giữ của trọng lượng ống đối với mép đáy bằng $P R$. Ống không lật khi
    $ P R >= 2 W (R - r) quad => quad P_min = 2 W (1 - frac(r, R)). $
  ],
)

// Bài 10
#vp-question(
  [Bốn thanh nhẹ cùng dài $ell$ nối khớp thành hình thoi; đỉnh trên treo vào trần, đỉnh dưới treo vật khối lượng $m$; hai đỉnh bên được nối bởi một thanh nhẹ nằm ngang sao cho mỗi cạnh hợp với phương thẳng đứng góc $theta$ (hình). Thanh ngang bị kéo hay bị nén? Tìm độ lớn lực trong thanh đó bằng nguyên lí công ảo.
    #align(center, hinh-bai-thoi())],
  type: "essay",
  sol: [
    Thế năng của vật: $Pi = -m g y$ với $y = 2 ell cos theta$ là khoảng cách từ đỉnh trên xuống đỉnh dưới. Chiều dài thanh ngang $x = 2 ell sin theta$. Khi $x$ tăng (thoi "bè" ra), $theta$ tăng, $y$ giảm: vật được *nâng lên*.

    Gọi $S$ là lực mà thanh ngang tác dụng *đẩy* hai đỉnh bên ra (dương nếu thanh bị nén). Công ảo khi $x$ tăng $delta x$: $S delta x - delta Pi = 0$, nên
    $ S = frac(d Pi, d x) = frac(m g dot 2 ell sin theta thin d theta, 2 ell cos theta thin d theta) = m g tan theta > 0. $
    Thanh ngang *bị nén* với lực $m g tan theta$: trọng lượng vật kéo thoi dài ra theo phương thẳng đứng, làm hai đỉnh bên có xu hướng tiến lại gần nhau. (Nếu thay thanh bằng sợi dây thì dây chùng, thoi sụp xuống.)
  ],
)

// Bài 11
#vp-question(
  [Một vật gồm một bán cầu đặc bán kính $R$ và một hình nón đặc có đáy trùng với mặt phẳng của bán cầu, chiều cao $H$, cùng vật liệu. Đặt vật trên mặt bàn với mặt cầu tiếp xúc bàn, đỉnh nón hướng lên. Tìm điều kiện của $H$ để vật luôn tự trở về vị trí thẳng đứng.],
  type: "essay",
  sol: [
    Như Ví dụ 7, vật trở về vị trí thẳng đứng (cân bằng bền) khi trọng tâm chung nằm dưới tâm $O$ của mặt cầu. Đặt gốc tại $O$, chiều dương hướng lên:
    - bán cầu: thể tích $frac(2, 3) pi R^3$, trọng tâm tại $-frac(3 R, 8)$;
    - nón: thể tích $frac(1, 3) pi R^2 H$, trọng tâm cách đáy $frac(H, 4)$, tức tại $+frac(H, 4)$.
    Điều kiện:
    $ frac(2, 3) R^3 dot frac(3 R, 8) > frac(1, 3) R^2 H dot frac(H, 4) quad <=> quad frac(R^2, 4) > frac(H^2, 12) quad <=> quad H < sqrt(3) R. $
    So với Ví dụ 7 (gắn trụ: $H < R slash sqrt(2)$), nón cho phép cao hơn nhiều vì khối lượng của nón tập trung gần đáy.
  ],
)

// Bài 12
#vp-question(
  [Một khối lập phương đồng chất cạnh $2 a$ được đặt cân bằng trên đỉnh một khúc gỗ hình trụ nằm ngang cố định bán kính $R$, tâm khối lập phương ở ngay trên trục trụ (hình). Ma sát đủ lớn để khối không trượt. Tìm điều kiện để cân bằng là bền.
    #align(center, hinh-bai-khoi-tru())],
  type: "essay",
  sol: [
    Cho khối lăn (không trượt) trên mặt trụ một góc nhỏ $phi$: điểm tiếp xúc mới nằm trên trụ tại góc $phi$ so với phương thẳng đứng, và trên mặt đáy khối, cách điểm tiếp xúc cũ một cung $R phi$. Mặt đáy khối luôn tiếp tuyến với trụ nên nghiêng góc $phi$. Độ cao trọng tâm $G$ (cách mặt đáy $a$) so với trục trụ:
    $ y_G = (R + a) cos phi + R phi sin phi approx (R + a) + frac(phi^2, 2) (R - a). $
    Thế năng $m g y_G$ cực tiểu tại $phi = 0$ khi $R > a$. Vậy cân bằng bền khi
    $ a < R, $
    tức cạnh khối lập phương nhỏ hơn đường kính khúc gỗ. Khi $a > R$, chỉ cần nghiêng nhẹ là khối lăn khỏi khúc gỗ. Kết quả khớp với điều kiện tổng quát $frac(1, h) > frac(1, R_1) + frac(1, R_2)$ với $R_1 -> infinity$ (đáy phẳng).
  ],
)

// Bài 13
#vp-question(
  [Một sợi dây nhẹ vắt qua một khúc gỗ hình trụ nằm ngang cố định (góc ôm bằng $pi$), hai đầu treo hai vật $m_1$, $m_2$ (hình). Hệ số ma sát giữa dây và gỗ là $mu$. Tìm điều kiện của tỉ số $m_1 slash m_2$ để hệ đứng yên. Áp dụng $mu = 0,2$.
    #align(center, hinh-bai-capstan2())],
  type: "essay",
  sol: [
    Dây đứng yên khi ma sát nghỉ đủ giữ. Nếu $m_1 > m_2$, dây có xu hướng trượt về phía $m_1$; theo công thức Euler với góc ôm $pi$, ở trạng thái sắp trượt lực căng phía $m_2$ bằng lực căng phía $m_1$ nhân $e^(-mu pi)$: $m_2 g = m_1 g e^(-mu pi)$. Tương tự khi $m_2 > m_1$. Hệ đứng yên khi
    $ e^(-mu pi) <= frac(m_1, m_2) <= e^(mu pi). $
    *Áp dụng:* $e^(0,2 pi) approx 1,87$: hệ đứng yên khi $0,53 <= m_1 slash m_2 <= 1,87$. Chú ý kết quả không phụ thuộc bán kính khúc gỗ.
  ],
)

// Bài 14
#vp-question(
  [Một sợi dây mềm đồng chất dài $L$ nằm một phần trên mặt dốc nghiêng góc $alpha$, hệ số ma sát $mu$; phần còn lại vắt qua mép nhẵn ở đỉnh dốc và treo thẳng đứng một đoạn $x$ (hình). Tìm các giá trị của $x$ để dây đứng yên.
    #align(center, hinh-bai-day-doc())],
  type: "essay",
  sol: [
    Gọi $lambda$ là khối lượng một đơn vị dài. Mép nhẵn chỉ đổi hướng dây, không làm thay đổi lực căng. Phần treo kéo dây với lực $lambda g x$; phần trên dốc (dài $L - x$) có thành phần trọng lực dọc dốc $lambda g (L - x) sin alpha$ và ma sát nghỉ tối đa $mu lambda g (L - x) cos alpha$.

    *Không trượt về phía phần treo:* $lambda g x <= lambda g (L - x)(sin alpha + mu cos alpha)$, nên
    $ x <= frac(L (sin alpha + mu cos alpha), 1 + sin alpha + mu cos alpha). $
    *Không trượt xuống dốc:* $lambda g (L - x)(sin alpha - mu cos alpha) <= lambda g x$, nên
    $ x >= frac(L (sin alpha - mu cos alpha), 1 + sin alpha - mu cos alpha) $
    (cận dưới bằng 0 nếu $mu >= tan alpha$). Ví dụ $alpha = 30 degree$, $mu = 0,5$: $0,06 L <= x <= 0,48 L$.
  ],
)

// Bài 15
#vp-question(
  [Một vòng dây chun mảnh, khối lượng $m$, độ cứng $k$ (đối với chu vi), chu vi tự nhiên $2 pi r_0$, được lồng lên một hình nón nhẵn có trục thẳng đứng, đỉnh hướng lên, góc nửa đỉnh $alpha$ (hình). Tìm bán kính $r$ của vòng dây khi cân bằng.
    #align(center, hinh-bai-vong-non())],
  type: "essay",
  sol: [
    Xét một đoạn nhỏ của vòng chắn góc ở tâm $d psi$, khối lượng $d m = frac(m, 2 pi) d psi$. Hai lực căng $T$ ở hai đầu đoạn có hợp lực $T d psi$ hướng vào trục. Mặt nón nhẵn tác dụng phản lực $d N$ vuông góc với mặt nón; mặt nón hợp với trục góc $alpha$, nên $d N$ có thành phần thẳng đứng $d N sin alpha$ (hướng lên) và thành phần nằm ngang $d N cos alpha$ (hướng ra ngoài trục).

    *Thẳng đứng:* $d N sin alpha = d m thin g$. *Nằm ngang:* $d N cos alpha = T d psi$. Chia vế:
    $ T d psi = d m thin g cot alpha quad => quad T = frac(m g cot alpha, 2 pi). $
    Định luật Hooke cho chu vi: $T = k (2 pi r - 2 pi r_0)$, nên
    $ r = r_0 + frac(m g cot alpha, 4 pi^2 k). $
    Nón càng nhọn ($alpha$ nhỏ) thì vòng càng bị kéo căng.
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
