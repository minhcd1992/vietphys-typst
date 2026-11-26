#import "../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . tai-lieu-hsg/dong-hoc.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong tai-lieu-hsg/dong-hoc.typ (bản đề bài cho học sinh)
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
  center-text: "CHUYÊN ĐỀ: ĐỘNG HỌC CHẤT ĐIỂM & VẬT RẮN",
  right-text: if hien-loi-giai { "Lý thuyết & Lời giải" } else { "Lý thuyết & Đề bài" },
  color: rgb("#0f4c81"),
  line-width: 0.5pt,
)

#let hsg-footer = vp-footer(
  left-text: "Chuyên đề Bồi dưỡng Học sinh giỏi Vật lý — Động học",
  right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
  color: rgb("#52636b"),
  line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Chuyên đề Động học — Học sinh giỏi Vật lý",
  page: hsg-page,
  questions: hsg-questions,
  header: hsg-header,
  footer: hsg-footer,
)

#set document(
  title: "Chuyên đề Động học — Bồi dưỡng Học sinh giỏi Vật lý",
  author: "Vietphys",
)
#set par(justify: true, spacing: 0.95em)
#set list(spacing: 0.75em)
#set enum(spacing: 0.75em)
#show figure: set block(breakable: false)

// Hiển thị tích phân và phân thức trong dòng ở dạng đầy đủ chiều cao (display style)
#show math.equation.where(block: false): math.display

// ============================================================================
// BỘ HÌNH VẼ CETZ MINH HỌA CHO LÝ THUYẾT, VÍ DỤ VÀ BÀI TẬP VẬN DỤNG
// Lưu ý: Không đặt tên biến code trùng ký hiệu toán học (alpha, beta, theta, r, R, L...)
// ============================================================================

// Hình 1: Đồ thị v(t) tối ưu thời gian — tách rõ hai trường hợp S <= S_0 và S > S_0
#let hinh-do-thi-vt() = vp-canvas(length: 0.86cm, text-size: 8.8pt, {
  import vp-draw: *

  // ---- (a) Trường hợp S <= S_0: Đồ thị tam giác ----
  let O1 = (0, 0)
  axes(
    origin: O1,
    x: (0, 4.9),
    y: (0, 3.25),
    x-label: $t$,
    y-label: $v$,
    origin-label: $O$,
  )
  let tri-p = (2.15, 1.85)
  let tri-e = (3.75, 0)
  // Trần tốc độ v_max ở phía trên đỉnh tam giác
  draw.line((0, 2.55), (4.4, 2.55), stroke: (paint: luma(55%), thickness: 0.6pt, dash: "dashed"))
  tag((0, 2.55), $v_max$, pos: "west", gap: 0.12)

  // Tam giác tối ưu
  draw.line(O1, tri-p, tri-e, close: true, fill: rgb(37, 99, 235, 14%), stroke: none)
  draw.line(O1, tri-p, tri-e, stroke: 1.4pt + colors.blue)

  // Đường gióng đỉnh tam giác
  draw.line((0, tri-p.at(1)), tri-p, stroke: dashed)
  draw.line((tri-p.at(0), 0), tri-p, stroke: dashed)
  tag((0, tri-p.at(1)), $v_p$, pos: "west", gap: 0.12)
  tag((tri-p.at(0), 0), $t_1$, pos: "south", gap: 0.12)
  tag(tri-e, $T$, pos: "south", gap: 0.12)

  // Nhãn độ dốc và diện tích đặt hoàn toàn ngoài trục & nét vẽ
  draw.content((0.95, 1.25), text(fill: colors.blue)[$+a_1$])
  draw.content((3.45, 1.2), text(fill: colors.blue)[$-a_2$])
  draw.content((1.95, 0.62), text(fill: colors.blue)[$S$])
  draw.content((2.35, -0.78), text(size: 8.5pt)[(a) $S <= S_0$: đồ thị tam giác ($v_p <= v_max$)])

  // ---- (b) Trường hợp S > S_0: Hình thang bao tối ưu ----
  let O2 = (6.6, 0)
  let sh(p) = add(O2, p)
  axes(
    origin: O2,
    x: (0, 6.2),
    y: (0, 3.25),
    x-label: $t$,
    y-label: $v$,
    origin-label: $O$,
  )
  let q0 = sh((0, 0))
  let q1 = sh((1.75, 2.45))
  let q2 = sh((3.95, 2.45))
  let q3 = sh((5.3, 0))

  // Hình thang bao tối ưu
  draw.line(q0, q1, q2, q3, close: true, fill: rgb(37, 99, 235, 13%), stroke: none)
  draw.line(q0, q1, q2, q3, stroke: 1.4pt + colors.blue)

  // Một đồ thị v(t) bất kỳ thỏa ràng buộc nằm lọt bên trong hình thang (minh họa tính bao)
  parametric(
    s => O2.at(0) + 5.3 * s,
    s => 1.85 * calc.sin(s * 180deg) * (0.78 + 0.22 * calc.sin(s * 180deg)),
    domain: (0, 1),
    samples: 60,
    stroke: (paint: colors.red, thickness: 1.0pt, dash: "dashed"),
  )

  // Đường gióng
  draw.line(sh((0, 2.45)), q1, stroke: dashed)
  draw.line(sh((1.75, 0)), q1, stroke: dashed)
  draw.line(sh((3.95, 0)), q2, stroke: dashed)

  // Nhãn trục và độ dốc
  tag(sh((0, 2.45)), $v_max$, pos: "west", gap: 0.12)
  tag(sh((1.75, 0)), $t_1$, pos: "south", gap: 0.12)
  tag(sh((3.95, 0)), $t_2$, pos: "south", gap: 0.12)
  tag(q3, $T$, pos: "south", gap: 0.12)

  draw.content(sh((0.68, 1.55)), text(fill: colors.blue)[$+a_1$])
  draw.content(sh((5.15, 1.45)), text(fill: colors.blue)[$-a_2$])
  draw.content(sh((2.85, 2.08)), text(fill: colors.blue, size: 8.4pt)[Diện tích $= S$])
  draw.content(sh((2.75, 0.85)), text(fill: colors.red, size: 8pt)[$v(t)$ bất kỳ])
  draw.content(sh((2.95, -0.78)), text(size: 8.5pt)[(b) $S > S_0$: hình thang bao tối ưu])
})

// Hình 2: Vòng tròn vận tốc trong chuyển động tương đối (v < u)
#let hinh-vong-tron-van-toc() = vp-canvas(length: 0.92cm, text-size: 9pt, {
  import vp-draw: *
  let O = (0, 0)
  let u-len = 4.2
  let v-len = 2.0
  let C = (u-len, 0)

  // Bờ sông minh họa nét nhạt
  draw.line((-0.6, 0), (6.5, 0), stroke: 0.6pt + luma(60%))
  draw.line((0, 0), (0, 2.8), stroke: dashed)
  tag((0, 2.8), [phương $perp$ bờ], pos: "north", gap: 0.08)

  // Đường tròn vận tốc tâm C, bán kính v
  draw.circle(C, radius: v-len, stroke: (paint: colors.blue, thickness: 0.9pt, dash: "dashed"), fill: rgb(37, 99, 235, 8%))

  // Điểm tiếp tuyến T từ O tới đường tròn tâm C bán kính v
  // cos(ang-c) = v/u (tính từ CO hướng về O, tức 180deg - ang-c)
  let ang-c = calc.acos(v-len / u-len)
  let T = polar(v-len, 180deg - ang-c, origin: C)

  // Vectơ u, v, v_b
  velocity(O, C, label: $bold(u)$, color: colors.slate, at: 0.45, side: -1)
  velocity(C, T, label: $bold(v)$, color: colors.blue, at: 0.52, side: -1)
  velocity(O, T, label: $bold(v)_b$, color: colors.red, at: 0.5, side: 1)

  right-angle(T, O, C, size: 0.2)
  arc-mark(C, 0.72, 180deg - ang-c, 180deg, label: $theta$, label-gap: 0.24)
  arc-mark(O, 1.05, 90deg - (90deg - ang-c), 90deg, label: $gamma_min$, label-gap: 0.28, stroke: 0.6pt + colors.red)
  dot(O, label: $O$, pos: "south-west")
  dot(C, label: $C$, pos: "south-east")
  dot(T, label: $T$, pos: "north", fill: colors.red)
})

// Hình 3: Ném xiên mặt phẳng nghiêng + Tam giác vận tốc vuông + Parabol an toàn
#let hinh-tam-giac-van-toc() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  // Khung trái: Quỹ đạo trên mặt nghiêng và đường bao Parabol an toàn
  let O = (0, 0)
  let ang-b = 20deg
  let ang-a = 55deg
  let slope-end = polar(4.9, ang-b, origin: O)
  draw.line(O, (5.1, 0), stroke: 0.6pt + luma(45%))
  ground(O, (5.1, 0), depth: 0.2, border: false)
  draw.line(O, slope-end, stroke: 1.1pt + black)

  // Parabol an toàn với H0 = v0^2/(2g) = 2.65
  let H0 = 2.65
  parametric(
    x => x,
    x => H0 - x * x / (4 * H0),
    domain: (0, 4.9),
    samples: 60,
    stroke: (paint: colors.purple, thickness: 0.9pt, dash: "dashed"),
  )
  draw.content((2.6, 2.75), text(fill: colors.purple, size: 8pt)[Parabol an toàn])

  // Điểm chạm cực đại P trên mặt nghiêng nằm đúng trên parabol an toàn
  // L_max = 2 H0 / (1 + sin(ang-b))
  let L-max = 2 * H0 / (1 + calc.sin(ang-b))
  let P = polar(L-max, ang-b, origin: O)
  let px = P.at(0)
  let py = P.at(1)
  let tan-a = calc.tan(ang-a)
  let k-par = (px * tan-a - py) / (px * px)
  parametric(
    x => x,
    x => x * tan-a - k-par * x * x,
    domain: (0, px),
    samples: 60,
    stroke: 1.3pt + colors.red,
  )

  velocity(O, polar(1.9, ang-a, origin: O), label: $bold(v)_0$, pos: "north-west")
  arc-mark(O, 1.05, 0deg, ang-b, label: $beta$, label-gap: 0.24)
  arc-mark(O, 1.65, 0deg, ang-a, label: $alpha$, label-gap: 0.24, stroke: 0.6pt + colors.blue)
  dot(O, label: $O$, pos: "south-west")
  dot(P, label: $P$, pos: "north-east", fill: colors.red)
  tag-segment(O, P, $L_max$, offset: -0.3)

  // Khung phải: Tam giác vận tốc vuông tại O' khi đạt cực đại
  let O2 = (7.2, 1.45)
  let A = add(O2, polar(2.55, ang-a))
  let dx-ab = A.at(0) - O2.at(0)
  let B = (A.at(0), O2.at(1) - dx-ab / calc.tan(ang-a))
  let M = mid(A, B)

  velocity(O2, A, label: $bold(v)_0$, pos: "north-west")
  velocity(O2, B, label: $bold(v)$, pos: "south-west")
  accel(A, B, label: $bold(g) t$, at: 0.72, side: -1)
  vector(O2, M, label: $bold(r) / t$, color: colors.green, width: 1.1pt, at: 0.52, side: 1)
  right-angle(O2, B, A, size: 0.22)
  dot(O2, label: $O'$, pos: "west")
  dot(M, label: $M$, pos: "east", radius: 0.045)
  draw.content((8.5, -0.95), text(size: 8.5pt)[Cực đại khi $bold(v) perp bold(v)_0$])
})

// Hình 4: Hình ghép (a) Dây cung đẳng thời & (b) Nguyên lý Fermat – Khúc xạ Snell
#let hinh-day-cung-snell() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  // (a) Đường tròn dây cung đẳng thời
  let rad-c = 1.65
  let O1 = (2.1, 1.85)
  let A1 = add(O1, (0, rad-c))
  let C1 = add(O1, (0, -rad-c))
  let B1 = polar(rad-c, -25deg, origin: O1)
  let B2 = polar(rad-c, -65deg, origin: O1)

  draw.circle(O1, radius: rad-c, stroke: 1.0pt + colors.blue, fill: rgb(37, 99, 235, 7%))
  // Tiếp tuyến ngang tại A1
  draw.line(add(A1, (-1.8, 0)), add(A1, (1.8, 0)), stroke: dashed)
  // Các dây cung đẳng thời
  draw.line(A1, C1, stroke: 0.8pt + luma(45%))
  draw.line(A1, B1, stroke: 1.3pt + colors.red)
  draw.line(A1, B2, stroke: 1.1pt + colors.orange)

  // Tiếp tuyến tại B1 (đường thẳng đích nghiêng góc beta)
  let t-dir = (calc.sin(-25deg), -calc.cos(-25deg))
  draw.line(add(B1, t-dir, s: -1.4), add(B1, t-dir, s: 1.5), stroke: 1.1pt + colors.slate)
  draw.line(O1, B1, stroke: dashed)
  right-angle(B1, O1, add(B1, t-dir, s: -1), size: 0.16)

  dot(A1, label: $A$, pos: "north", fill: colors.red)
  dot(O1, label: $O$, pos: "west")
  dot(B1, label: $B_1$, pos: "north-east", fill: colors.red)
  dot(B2, label: $B_2$, pos: "east", fill: colors.orange)
  dot(C1, label: $C$, pos: "south")
  draw.content((2.1, -0.78), text(size: 8.5pt)[(a) Mọi dây cung từ $A$: $t = 2 sqrt(R / g)$])

  // (b) Nguyên lý Fermat – Khúc xạ Snell cơ học
  let mid-y = 1.75
  let xL = 6.2
  let xR = 12.2
  // Tô hai miền tốc độ v_1, v_2
  draw.rect((xL, mid-y), (xR, 3.6), fill: rgb(254, 243, 199, 45%), stroke: none)
  draw.rect((xL, 0.0), (xR, mid-y), fill: rgb(219, 234, 254, 55%), stroke: none)
  draw.line((xL, mid-y), (xR, mid-y), stroke: 1.0pt + colors.slate)

  let A2 = (7.2, 3.35)
  let I2 = (9.3, mid-y)
  let B3 = (10.6, 0.25)

  // Pháp tuyến tại I2
  draw.line((I2.at(0), 0.1), (I2.at(0), 3.45), stroke: dashed)
  draw.line(A2, I2, stroke: 1.4pt + colors.red)
  draw.line(I2, B3, stroke: 1.4pt + colors.blue)

  // Góc tới theta_1 và góc khúc xạ theta_2
  let ang1 = calc.atan2(I2.at(1) - A2.at(1), I2.at(0) - A2.at(0))
  let ang2 = calc.atan2(I2.at(1) - B3.at(1), B3.at(0) - I2.at(0))
  arc-mark(I2, 0.72, 90deg, 90deg + ang1, label: $theta_1$, label-gap: 0.28)
  arc-mark(I2, 0.78, 270deg, 270deg + ang2, label: $theta_2$, label-gap: 0.28)

  dot(A2, label: $A$, pos: "north-west", fill: colors.red)
  dot(I2, label: $I$, pos: "south-west")
  dot(B3, label: $B$, pos: "east", fill: colors.blue)
  draw.content((11.3, 3.15), text(fill: colors.amber)[Miền 1 ($v_1$)])
  draw.content((7.3, 0.45), text(fill: colors.blue)[Miền 2 ($v_2$)])
  draw.content((9.2, -0.78), text(size: 8.5pt)[(b) Tối ưu thời gian: $frac(sin theta_1, v_1) = frac(sin theta_2, v_2)$])
})

// Hình 5: Đồ thị Hodograph trong không gian vận tốc (v_x, v_y)
#let hinh-hodograph() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  // Khung trái: Ném xiên không cản (đoạn thẳng đứng)
  let O1 = (0.8, 1.65)
  axes(origin: O1, x: (-0.4, 3.6), y: (-1.75, 2.1), x-label: $v_x$, y-label: $v_y$, origin-label: $O_v$)
  let P0 = add(O1, (2.3, 1.6))
  let P1 = add(O1, (2.3, -1.2))
  velocity(O1, P0, label: $bold(v)_0$, pos: "north-east")
  velocity(O1, P1, label: $bold(v)(t)$, pos: "south-east")
  accel(P0, P1, label: $bold(g) t$, at: 0.48, side: -1)
  dot(P0, fill: colors.blue)
  dot(P1, fill: colors.blue)
  draw.content((2.3, -0.75), text(size: 8.5pt)[(a) Không lực cản: hodograph thẳng đứng])

  // Khung phải: Ném xiên có lực cản tuyến tính a = g - k v
  let O2 = (6.8, 1.65)
  axes(origin: O2, x: (-0.4, 4.0), y: (-1.9, 2.1), x-label: $v_x$, y-label: $v_y$, origin-label: $O_v$)
  let Q0 = add(O2, (2.9, 1.6))
  let Qgh = add(O2, (0, -1.5))
  let Qt = lerp(Q0, Qgh, 0.46)

  draw.line(Q0, Qgh, stroke: (paint: colors.red, thickness: 1.2pt, dash: "dashed"))
  velocity(O2, Q0, label: $bold(v)_0$, pos: "north-east")
  velocity(O2, Qt, label: $bold(v)(t)$, color: colors.purple, pos: "east")
  vector(O2, Qgh, label: $bold(v)_("gh") = bold(g) / k$, color: colors.slate, width: 1.1pt, pos: "east")
  accel(Q0, Qt, label: $bold(a)(t)$, at: 0.5, side: 1)
  dot(Q0, fill: colors.blue)
  dot(Qt, fill: colors.purple)
  dot(Qgh, fill: colors.red)
  draw.content((8.7, -0.75), text(size: 8.5pt)[(b) Lực cản $-k bold(v)$: hodograph tiến về $bold(v)_("gh")$])
})

// Hình 6: Giao điểm hai thanh chuyển động & Đường tròn đường kính v_M
#let hinh-giao-diem-hai-thanh() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  // Khung trái: Hai thanh cắt nhau góc alpha
  let M = (2.5, 1.8)
  let ang-t = 38deg
  draw.line((0.3, 1.8), (4.8, 1.8), stroke: 1.6pt + colors.slate)
  let d2 = (calc.cos(ang-t), calc.sin(ang-t))
  draw.line(add(M, d2, s: -2.0), add(M, d2, s: 2.2), stroke: 1.6pt + colors.blue)

  let n1 = (0, 1)
  let n2 = (-calc.sin(ang-t), calc.cos(ang-t))
  velocity((1.1, 1.8), add((1.1, 1.8), n1, s: 1.0), label: $bold(u)_1$, color: colors.slate, pos: "west")
  velocity(add(M, d2, s: 1.3), add(add(M, d2, s: 1.3), n2, s: 1.1), label: $bold(u)_2$, color: colors.blue, pos: "north-west")

  let vm-x2 = (1.0 * calc.cos(ang-t) - 1.1) / calc.sin(ang-t)
  velocity(M, add(M, (vm-x2, 1.0), s: 1.3), label: $bold(v)_M$, color: colors.red, pos: "north-west")
  arc-mark(M, 0.72, 0deg, ang-t, label: $alpha$, label-gap: 0.24)
  dot(M, label: $M$, pos: "south-east", fill: colors.red)
  draw.content((2.5, -0.35), text(size: 8.5pt)[(a) Hai thanh tịnh tiến với $bold(u)_1, bold(u)_2$])

  // Khung phải: Đường tròn nội tiếp tứ giác OAPB có đường kính OP = v_M
  let O2 = (8.3, 0.4)
  let P2 = (7.9, 3.2)
  let C2 = mid(O2, P2)
  let rad2 = dist(O2, P2) / 2
  draw.circle(C2, radius: rad2, stroke: (paint: luma(60%), thickness: 0.8pt, dash: "dashed"))

  let A2 = (O2.at(0), P2.at(1))
  let t-proj = ((P2.at(0) - O2.at(0)) * n2.at(0) + (P2.at(1) - O2.at(1)) * n2.at(1))
  let B2 = add(O2, n2, s: t-proj)

  velocity(O2, P2, label: $bold(v)_M$, color: colors.red, at: 0.56, side: 1)
  velocity(O2, A2, label: $bold(u)_1$, color: colors.slate, at: 0.56, side: -1)
  velocity(O2, B2, label: $bold(u)_2$, color: colors.blue, at: 0.56, side: 1)
  draw.line(P2, A2, stroke: dashed)
  draw.line(P2, B2, stroke: dashed)
  draw.line(A2, B2, stroke: 1.1pt + colors.green)
  right-angle(A2, O2, P2, size: 0.16)
  right-angle(B2, O2, P2, size: 0.16)
  arc-mark(O2, 0.75, 90deg, 90deg + ang-t, label: $alpha$, label-gap: 0.26)
  dot(O2, label: $O$, pos: "south")
  dot(A2, label: $A$, pos: "north-east")
  dot(B2, label: $B$, pos: "west")
  dot(P2, label: $P$, pos: "north-west", fill: colors.red)
  draw.content((8.5, -0.35), text(size: 8.5pt)[(b) Tứ giác $O A P B$ nội tiếp đường kính $v_M$])
})

// Hình 7: Hệ tọa độ tự nhiên (e_t, e_n) và Hệ tọa độ cực (r, phi)
#let hinh-toa-do-tu-nhien() = vp-canvas(length: 0.92cm, text-size: 8.8pt, {
  import vp-draw: *
  // Khung trái: Hệ tọa độ tự nhiên
  let C = (2.6, 0.3)
  let rad-c = 2.35
  draw.arc(C, start: 38deg, stop: 142deg, radius: rad-c, anchor: "origin", stroke: dashed)
  parametric(
    t => 2.6 + rad-c * calc.cos(t) + 0.11 * calc.pow(t / 1rad - 1.75, 2),
    t => 0.3 + rad-c * calc.sin(t) - 0.14 * calc.pow(t / 1rad - 1.75, 3),
    domain: (45deg, 136deg),
    samples: 60,
    stroke: 1.3pt + colors.slate,
  )
  let ang-p = 104deg
  let P = polar(rad-c, ang-p, origin: C)
  let et = (-calc.sin(ang-p), calc.cos(ang-p))
  let en = (-calc.cos(ang-p), -calc.sin(ang-p))

  draw.line(C, P, stroke: 0.7pt + luma(45%))
  dot(C, label: $C$ + [ (tâm cong)], pos: "south")
  tag-segment(C, P, $R$, offset: 0.25)

  let pt-t = add(P, et, s: 1.45)
  let pt-n = add(P, en, s: 1.25)
  let pt-at = add(P, et, s: 0.98)
  let pt-an = add(P, en, s: 1.15)
  let pt-a = add(add(P, et, s: 0.98), en, s: 1.15)

  velocity(P, pt-t, label: $bold(v) parallel hat(e)_t$, pos: "north-west")
  component(P, pt-at, label: $bold(a)_t$, kind: "accel", pos: "south-west")
  component(P, pt-an, label: $bold(a)_n$, kind: "accel", pos: "east")
  accel(P, pt-a, label: $bold(a)$, pos: "south-west")
  draw.line(pt-at, pt-a, stroke: dashed)
  draw.line(pt-an, pt-a, stroke: dashed)
  right-angle(P, pt-t, pt-n, size: 0.18)
  dot(P, label: $P$, pos: "north")
  draw.content((2.6, -0.55), text(size: 8.5pt)[(a) Hệ tọa độ tự nhiên $(hat(e)_t, hat(e)_n)$])

  // Khung phải: Hệ tọa độ cực (r, phi)
  let O2 = (6.8, 0.45)
  axes(origin: O2, x: (-0.3, 4.2), y: (-0.3, 2.9), x-label: $x$, y-label: $y$, origin-label: $O$)
  let ang-pol = 34deg
  let r-pol = 2.65
  let Q = polar(r-pol, ang-pol, origin: O2)
  let er = (calc.cos(ang-pol), calc.sin(ang-pol))
  let ep = (-calc.sin(ang-pol), calc.cos(ang-pol))

  draw.line(O2, Q, stroke: 1.1pt + colors.slate)
  tag-segment(O2, Q, $r$, offset: 0.24)
  arc-mark(O2, 0.85, 0deg, ang-pol, label: $phi$, label-gap: 0.24)

  vector(Q, add(Q, er, s: 1.05), label: $hat(e)_r$, color: colors.blue, width: 1.1pt, pos: "east")
  vector(Q, add(Q, ep, s: 1.05), label: $hat(e)_phi$, color: colors.green, width: 1.1pt, pos: "north")
  right-angle(Q, add(Q, er, s: 1), add(Q, ep, s: 1), size: 0.16)
  dot(Q, label: $M$, pos: "south-east", fill: colors.red)
  draw.content((8.8, -0.55), text(size: 8.5pt)[(b) Hệ tọa độ cực $(r, phi)$])
})

// Hình 8: Chuyển động tương đối trong HQC gắn với vật 1 (Ví dụ 2)
#let hinh-hqc-roi-tu-do() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (0.8, 0.7)
  let B = (5.4, 0.7)
  draw.line((0, 0.7), (6.4, 0.7), stroke: 0.6pt + luma(60%))

  // Đường quỹ đạo tương đối qua B theo hướng v21 = (-1.8, 0.85)
  let v21 = (-1.8, 0.85)
  let u21 = unit((0, 0), v21)
  draw.line(B, add(B, u21, s: 5.0), stroke: (paint: colors.blue, thickness: 1.0pt, dash: "dashed"))
  velocity(B, add(B, u21, s: 2.1), label: $bold(v)_(21) = bold(v)_2 - bold(v)_1$, color: colors.blue, pos: "north-east")

  // Hình chiếu H của O lên đường thẳng quỹ đạo tương đối
  let OB = sub(B, O)
  let proj = -(OB.at(0) * u21.at(0) + OB.at(1) * u21.at(1))
  let H = add(B, u21, s: proj)
  draw.line(O, H, stroke: 1.3pt + colors.red)
  right-angle(H, O, B, size: 0.18)
  tag-segment(O, H, text(fill: colors.red)[$d_min$], offset: 0.3)
  tag-segment(O, B, $L$, offset: -0.28)

  dot(O, label: $O$ + [ (vật 1)], pos: "south", fill: colors.slate)
  dot(B, label: $B$ + [ (vật 2)], pos: "south", fill: colors.blue)
  dot(H, label: $H$, pos: "north-west", fill: colors.red)
})

// Hình 9: Thanh cứng AB trượt tường – sàn và Tâm quay tức thời I (Ví dụ 7)
#let hinh-thanh-truot-icr() = vp-canvas(length: 0.92cm, text-size: 9pt, {
  import vp-draw: *
  let O = (0, 0)
  let len-L = 4.4
  let ang-t = 38deg
  let A = (0, len-L * calc.sin(ang-t))
  let B = (len-L * calc.cos(ang-t), 0)
  let I = (B.at(0), A.at(1))
  let M = mid(A, B)

  floor-wall(O, width: 5.0, height: 3.5, depth: 0.22)
  draw.arc(O, start: 0deg, stop: 90deg, radius: len-L / 2, anchor: "origin", stroke: (paint: colors.green, thickness: 0.9pt, dash: "dashed"))

  draw.line(A, I, stroke: dashed)
  draw.line(B, I, stroke: dashed)
  draw.line(O, I, stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dotted"))

  draw.line(A, B, stroke: 2.4pt + colors.slate)
  dot(A, label: $A$, pos: "north-west")
  dot(B, label: $B$, pos: "south")
  dot(I, label: $I$ + [ (ICR)], pos: "north-east", fill: colors.red)
  dot(M, label: $M$, pos: "south-west", fill: colors.green)
  dot(O, label: $O$, pos: "south-west")

  velocity(A, add(A, (0, -1.25)), label: $bold(v)_A$, pos: "east")
  velocity(B, add(B, (1.15, 0)), label: $bold(v)_0$, pos: "north")
  let dir-vm = unit(O, I)
  let vm-vec = (dir-vm.at(1), -dir-vm.at(0))
  velocity(M, add(M, vm-vec, s: 1.05), label: $bold(v)_M$, color: colors.green, pos: "north-east")

  arc-mark(B, 0.85, 180deg - ang-t, 180deg, label: $theta$, label-gap: 0.25)
  right-angle(A, I, add(A, (0, -1)), size: 0.18)
  right-angle(B, I, add(B, (1, 0)), size: 0.18)
})

// Hình 10: Đường cong đuổi bắt giải tích chính xác (Ví dụ 9)
#let hinh-duoi-bat() = vp-canvas(length: 0.9cm, text-size: 9pt, {
  import vp-draw: *
  let len-y = 2.65
  let k-rat = 0.68
  let x-curve(w) = (len-y / 2) * ((1 - calc.pow(w, 1 - k-rat)) / (1 - k-rat) - (1 - calc.pow(w, 1 + k-rat)) / (1 + k-rat))
  let s-slope(w) = 0.5 * (calc.pow(w, -k-rat) - calc.pow(w, k-rat))
  let x-catch = len-y * k-rat / (1 - k-rat * k-rat)

  let O = (0, len-y)
  let A = (0, 0)
  // Đường chạy thẳng của người
  draw.line((-0.4, len-y), (x-catch + 1.2, len-y), stroke: 1.0pt + colors.slate)
  draw.line(A, O, stroke: dashed)
  tag-segment(A, O, $L$, offset: 0.25)

  // Đường cong đuổi bắt chính xác (w từ 1 xuống 0.001)
  parametric(
    w => x-curve(w),
    w => len-y * (1 - w),
    domain: (0.001, 1),
    samples: 70,
    stroke: 1.35pt + colors.red,
  )

  // Vị trí trung gian D và vị trí người P tương ứng (tiếp tuyến tại D đi qua đúng P!)
  let w0 = 0.25
  let D = (x-curve(w0), len-y * (1 - w0))
  let P = (D.at(0) + len-y * w0 * s-slope(w0), len-y)
  let u-dp = unit(D, P)

  draw.line(D, P, stroke: dashed)
  velocity(D, add(D, u-dp, s: 0.72), label: $bold(v)$, color: colors.red, at: 0.55, side: 1)
  velocity(P, add(P, (1.0, 0)), label: $bold(u)$, color: colors.blue, pos: "south")
  draw.line(D, add(D, (1.45, 0)), stroke: 0.5pt + luma(55%))
  let ang-dp = calc.atan2(P.at(0) - D.at(0), P.at(1) - D.at(1))
  arc-mark(D, 0.72, 0deg, ang-dp, label: $theta$, label-gap: 0.25)

  dot(A, label: $A$ + [ (chó, $t=0$)], pos: "south", fill: colors.red)
  dot(O, label: $O$ + [ (người, $t=0$)], pos: "north-west", fill: colors.blue)
  dot(D, label: $D$, pos: "south-east", fill: colors.red)
  dot(P, label: $P$, pos: "north", fill: colors.blue)
  dot((x-catch, len-y), label: [Gặp nhau], pos: "north-east", fill: colors.green)
})

// Hình 11: Bánh xe lăn không trượt, giọt bùn tách ra & đỉnh cycloid (Ví dụ 10)
#let hinh-banh-xe-bun() = vp-canvas(length: 0.94cm, text-size: 9pt, {
  import vp-draw: *
  let rad-R = 1.65
  let O = (2.8, rad-R)
  let I = (2.8, 0)
  let Q = (2.8, 2 * rad-R)
  ground((0, 0), (6.9, 0), depth: 0.22)

  draw.circle(O, radius: rad-R, stroke: 1.3pt + colors.slate, fill: rgb(226, 232, 240, 24%))
  dot(O, label: $O$, pos: "south-east")
  dot(I, label: $I$, pos: "south")
  dot(Q, label: $Q$, pos: "north", fill: colors.purple)

  velocity(O, add(O, (1.95, 0)), label: $bold(v)_0$, pos: "north")
  velocity(Q, add(Q, (1.75, 0)), label: $2 bold(v)_0$, color: colors.purple, pos: "north")
  accel(Q, add(Q, (0, -0.85)), label: $bold(a)_Q$, pos: "east")
  angle-arrow(O, 0.55, 65deg, -15deg, label: $omega$, label-gap: 0.22)

  let ang-mud = 98deg
  let P = (O.at(0) - rad-R * calc.sin(ang-mud), O.at(1) - rad-R * calc.cos(ang-mud))
  draw.line(O, I, stroke: dashed)
  draw.line(O, P, stroke: 0.8pt + colors.slate)
  arc-mark(O, 0.58, 270deg - ang-mud, 270deg, label: $alpha$, label-gap: 0.24)
  dot(P, label: $P$, pos: "west", fill: colors.red)

  let v-sc = 0.85
  let v0-end = add(P, (v-sc, 0))
  let vq-end = add(P, (-v-sc * calc.cos(ang-mud), v-sc * calc.sin(ang-mud)))
  let vp-end = add(P, (v-sc * (1 - calc.cos(ang-mud)), v-sc * calc.sin(ang-mud)))

  component(P, v0-end, label: $bold(v)_0$, kind: "velocity", pos: "south")
  component(P, vq-end, label: $bold(v)_("quay")$, kind: "velocity", pos: "north-west")
  velocity(P, vp-end, label: $bold(v)_P$, pos: "north-west")
  draw.line(v0-end, vp-end, stroke: dashed)
  draw.line(vq-end, vp-end, stroke: dashed)

  let vx = 1 - calc.cos(ang-mud)
  let vy = calc.sin(ang-mud)
  parametric(
    t => P.at(0) + vx * t * 1.35,
    t => P.at(1) + vy * t * 1.35 - 0.36 * t * t,
    domain: (0, 2.3),
    samples: 50,
    stroke: (paint: colors.red, thickness: 1pt, dash: "dashed"),
  )
})

// Hình 12: Quả bóng nảy đàn hồi trên mặt nghiêng (Bài 4)
#let hinh-bong-nay-mat-nghieng() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  let ang-s = 23deg
  let P0 = (1.0, 2.8)
  let P1 = (1.0, 1.7)
  let u-s = (calc.cos(ang-s), -calc.sin(ang-s))
  let n-s = (calc.sin(ang-s), calc.cos(ang-s))

  let S-left = add(P1, u-s, s: -1.0)
  let S-right = add(P1, u-s, s: 6.1)
  draw.line(S-left, S-right, stroke: 1.2pt + colors.slate)
  let H-pt = (S-right.at(0), S-right.at(1))
  draw.line((S-left.at(0), H-pt.at(1)), H-pt, stroke: 0.6pt + luma(55%))
  arc-mark(H-pt, 0.95, 180deg - ang-s, 180deg, label: $alpha$, label-gap: 0.28)

  draw.line(P0, P1, stroke: (paint: colors.red, thickness: 1.1pt, dash: "dashed"))
  dimension(P0, P1, $h$, offset: -0.35)
  dot(P0, radius: 0.08, fill: colors.red)

  let L1-val = 1.55
  let P2 = add(P1, u-s, s: L1-val)
  let P3 = add(P2, u-s, s: 2 * L1-val)
  parametric(
    s => P1.at(0) + u-s.at(0) * L1-val * (0.5 * s + 0.5 * s * s) + n-s.at(0) * 1.15 * s * (1 - s),
    s => P1.at(1) + u-s.at(1) * L1-val * (0.5 * s + 0.5 * s * s) + n-s.at(1) * 1.15 * s * (1 - s),
    domain: (0, 1),
    samples: 45,
    stroke: 1.2pt + colors.red,
  )
  parametric(
    s => P2.at(0) + u-s.at(0) * 2 * L1-val * (0.75 * s + 0.25 * s * s) + n-s.at(0) * 1.15 * s * (1 - s),
    s => P2.at(1) + u-s.at(1) * 2 * L1-val * (0.75 * s + 0.25 * s * s) + n-s.at(1) * 1.15 * s * (1 - s),
    domain: (0, 1),
    samples: 45,
    stroke: 1.2pt + colors.blue,
  )
  dot(P1, label: $1$, pos: "south-west")
  dot(P2, label: $2$, pos: "south-west")
  dot(P3, label: $3$, pos: "south-west")
  dimension(P1, P2, $L_1$, offset: -0.38)
  dimension(P2, P3, $L_2$, offset: -0.38)
})

// Hình 13: Kéo thuyền vào bờ qua ròng rọc cố định (Bài 5)
#let hinh-keo-thuyen() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  // Cầu tàu và mặt nước
  ground((0, 0), (1.3, 0), depth: 0.2, border: false)
  draw.rect((0, 0), (1.3, 2.1), fill: rgb(226, 232, 240, 75%), stroke: 0.8pt + colors.slate)
  draw.line((1.3, 0.25), (6.5, 0.25), stroke: 1.0pt + colors.blue)

  // Ròng rọc tại mép cầu tàu
  let P-pul = (1.3, 2.1)
  draw.circle(P-pul, radius: 0.14, fill: white, stroke: 0.9pt + colors.slate)

  // Thuyền ở tọa độ x
  let Bow = (4.8, 0.25)
  draw.line((4.8, 0.25), (5.9, 0.25), (6.1, 0.55), (4.5, 0.55), close: true, fill: rgb(254, 215, 170, 70%), stroke: 0.9pt + colors.orange)

  // Sợi dây kéo
  draw.line(P-pul, Bow, stroke: 1.2pt + colors.orange)
  velocity(add(P-pul, (-0.15, 0.1)), (0.1, 2.2), label: $bold(u)$, color: colors.orange, pos: "north")
  velocity(Bow, add(Bow, (-1.1, 0)), label: $bold(v)$, color: colors.blue, pos: "south")

  // Kích thước h và góc theta
  dimension((1.3, 0.25), P-pul, $h$, offset: 0.45)
  let ang-rope = calc.atan2(Bow.at(0) - P-pul.at(0), P-pul.at(1) - Bow.at(1))
  arc-mark(Bow, 0.9, 180deg - ang-rope, 180deg, label: $theta$, label-gap: 0.28)
  tag-segment(P-pul, Bow, $l$, offset: 0.25)
})

// Hình 14: Ống chỉ kéo dây góc alpha (Bài 6)
#let hinh-ong-chi() = vp-canvas(length: 0.94cm, text-size: 9pt, {
  import vp-draw: *
  let rad-R = 1.55
  let rad-r = 0.72
  let O = (3.0, rad-R)
  let I = (3.0, 0)
  ground((0, 0), (7.0, 0), depth: 0.22)

  draw.circle(O, radius: rad-R, stroke: 1.2pt + colors.slate, fill: rgb(226, 232, 240, 22%))
  draw.circle(O, radius: rad-r, stroke: 1.0pt + colors.blue, fill: rgb(219, 234, 254, 65%))
  dot(O, label: $O$, pos: "north-west")
  dot(I, label: $I$, pos: "south")

  let ang-pull = 26deg
  let n-dir = (calc.sin(ang-pull), -calc.cos(ang-pull))
  let t-dir = (calc.cos(ang-pull), calc.sin(ang-pull))
  let A = add(O, n-dir, s: rad-r)
  let B = add(A, t-dir, s: 2.8)
  draw.line(O, A, stroke: 0.7pt + colors.blue)
  tag-segment(O, A, $r$, offset: -0.22)
  let rim-pt = add(O, (-rad-R * calc.cos(35deg), rad-R * calc.sin(35deg)))
  draw.line(O, rim-pt, stroke: 0.7pt + colors.slate)
  tag-segment(O, rim-pt, $R$, offset: -0.24)

  draw.line(A, B, stroke: 1.4pt + colors.orange)
  velocity(B, add(B, t-dir, s: 0.8), label: $bold(u)$, color: colors.orange, pos: "east")
  dot(A, label: $A$, pos: "south-east", radius: 0.045)

  let t-hit = -A.at(1) / t-dir.at(1)
  let K = add(A, t-dir, s: t-hit)
  draw.line(K, A, stroke: dashed)
  arc-mark(K, 0.75, 0deg, ang-pull, label: $alpha$, label-gap: 0.25)

  let d-dist = rad-R * calc.cos(ang-pull) - rad-r
  let H = add(I, (-n-dir.at(0), -n-dir.at(1)), s: d-dist)
  draw.line(I, H, stroke: (paint: colors.red, thickness: 0.9pt, dash: "dashed"))
  right-angle(H, I, B, size: 0.14)
  tag-segment(I, H, text(fill: colors.red)[$d$], offset: -0.2)
})

// Hình 15: Ba chất điểm đuổi bắt trên tam giác đều xoay (Bài 7)
#let hinh-tam-giac-duoi-bat() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let O = (2.5, 1.6)
  let rad-t = 1.85
  let P1 = polar(rad-t, 210deg, origin: O)
  let P2 = polar(rad-t, 330deg, origin: O)
  let P3 = polar(rad-t, 90deg, origin: O)

  draw.line(P1, P2, P3, close: true, stroke: 1.0pt + colors.slate, fill: rgb(226, 232, 240, 20%))
  // Tam giác sau một khoảng thời gian (nhỏ hơn và xoay)
  let Q1 = polar(rad-t * 0.58, 228deg, origin: O)
  let Q2 = polar(rad-t * 0.58, 348deg, origin: O)
  let Q3 = polar(rad-t * 0.58, 108deg, origin: O)
  draw.line(Q1, Q2, Q3, close: true, stroke: (paint: colors.blue, thickness: 0.9pt, dash: "dashed"))

  // Các vectơ vận tốc v dọc các cạnh
  velocity(P1, lerp(P1, P2, 0.36), label: $bold(v)_1$, color: colors.red, pos: "south")
  velocity(P2, lerp(P2, P3, 0.36), label: $bold(v)_2$, color: colors.red, pos: "east")
  velocity(P3, lerp(P3, P1, 0.36), label: $bold(v)_3$, color: colors.red, pos: "west")

  dot(P1, label: $1$, pos: "south-west")
  dot(P2, label: $2$, pos: "south-east")
  dot(P3, label: $3$, pos: "north")
  dot(O, label: $O$, pos: "south", fill: colors.blue, radius: 0.04)
})

// Hình 16: Thanh cứng tựa lên hình trụ cố định bán kính R (Bài 10)
#let hinh-thanh-truot-tru() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let rad-R = 1.25
  let O = (4.4, rad-R)
  let H = (4.4, 0)
  let ang-t = 50deg
  let x-A = rad-R / calc.tan(ang-t / 2)
  let A = (4.4 - x-A, 0)
  // Tiếp điểm T trên trụ
  let T = (4.4 - rad-R * calc.sin(ang-t), rad-R + rad-R * calc.cos(ang-t))
  let dir-AB = unit(A, T)
  let B = add(A, dir-AB, s: 4.5)

  ground((0.4, 0), (6.2, 0), depth: 0.22)
  draw.circle(O, radius: rad-R, stroke: 1.2pt + colors.slate, fill: rgb(226, 232, 240, 45%))
  draw.line(A, B, stroke: 2.3pt + colors.blue)

  draw.line(O, H, stroke: dashed)
  draw.line(O, T, stroke: 0.8pt + colors.slate)
  draw.line(O, A, stroke: (paint: luma(55%), thickness: 0.5pt, dash: "dotted"))
  right-angle(T, O, B, size: 0.16)
  tag-segment(O, T, $R$, offset: -0.22)

  velocity(add(A, (-1.15, 0.2)), add(A, (-0.1, 0.2)), label: $bold(v)_0$, color: colors.red, pos: "north")
  arc-mark(A, 0.95, 0deg, ang-t, label: $theta$, label-gap: 0.28)
  dot(A, label: $A$, pos: "south-west")
  dot(H, label: $H$, pos: "south")
  dot(O, label: $O$, pos: "east")
  dot(T, label: $T$, pos: "north-west", fill: colors.red)
})

// Hình 17a: Hình đề Bài 11 (chỉ chứa dữ kiện: điểm A, vòng tròn (O, R), máng AB)
#let hinh-mang-truot-vong-tron-de() = vp-canvas(length: 0.88cm, text-size: 8.8pt, {
  import vp-draw: *
  let rad-R = 1.3
  let dist-d = 2.9
  let A = (1.0, 2.0)
  let O = (1.0 + dist-d, 2.0)
  let ang-a = 24deg
  // Giao điểm B gần A hơn của tia từ A nghiêng xuống góc ang-a với vòng tròn (O, R)
  // Giải (t cos a - d)^2 + (t sin a)^2 = R^2 => t^2 - 2 d cos a * t + d^2 - R^2 = 0
  let disc = dist-d * dist-d * calc.pow(calc.cos(ang-a), 2) - (dist-d * dist-d - rad-R * rad-R)
  let t-b = dist-d * calc.cos(ang-a) - calc.sqrt(disc)
  let B = (A.at(0) + t-b * calc.cos(ang-a), A.at(1) - t-b * calc.sin(ang-a))

  draw.circle(O, radius: rad-R, stroke: 1.2pt + colors.slate, fill: rgb(226, 232, 240, 35%))
  draw.line(A, O, stroke: dashed)
  draw.line(A, B, stroke: 1.8pt + colors.red)
  let rim-p = polar(rad-R, 45deg, origin: O)
  draw.line(O, rim-p, stroke: 0.75pt + colors.slate)
  tag-segment(O, rim-p, $R$, offset: -0.22)
  draw.content((A.at(0) + 0.82, A.at(1) + 0.25), $d$)
  arc-mark(A, 0.88, -ang-a, 0deg, label: $alpha$, label-gap: 0.26)

  dot(A, label: $A$, pos: "west", fill: colors.red)
  dot(O, label: $O$, pos: "south-east")
  dot(B, label: $B$, pos: "south-west", fill: colors.red)
})

// Hình 17b: Hình lời giải Bài 11 (đường tròn phụ đẳng thời tâm O_1 tiếp xúc ngoài với (O, R))
#let hinh-mang-truot-vong-tron-giai() = vp-canvas(length: 0.85cm, text-size: 8.6pt, {
  import vp-draw: *
  let rad-R = 1.3
  let dist-d = 2.75
  let A = (1.2, 2.5)
  let O = (1.2 + dist-d, 2.5)
  let rad-r = (dist-d * dist-d - rad-R * rad-R) / (2 * rad-R)
  let O1 = (A.at(0), A.at(1) - rad-r)
  let dir-O1O = unit(O1, O)
  let B = add(O1, dir-O1O, s: rad-r)
  let C-bot = (O.at(0), O.at(1) - rad-R)

  draw.circle(O, radius: rad-R, stroke: 1.2pt + colors.slate, fill: rgb(226, 232, 240, 35%))
  draw.circle(O1, radius: rad-r, stroke: (paint: colors.blue, thickness: 0.9pt, dash: "dashed"))

  draw.line(A, O, stroke: dashed)
  draw.line(O1, O, stroke: dashed)
  draw.line(A, B, stroke: 1.8pt + colors.red)
  draw.line(B, C-bot, stroke: (paint: colors.red, thickness: 0.85pt, dash: "dotted"))
  draw.line(O, C-bot, stroke: 0.7pt + luma(50%))

  draw.content((A.at(0) + 0.78, A.at(1) + 0.24), $d$)
  tag-segment(O, C-bot, $R$, offset: -0.22)
  let ang-a = calc.atan2(dist-d, rad-R)
  arc-mark(A, 0.82, -ang-a, 0deg, label: $alpha$, label-gap: 0.25)

  dot(A, label: $A$, pos: "north-west", fill: colors.red)
  dot(O, label: $O$, pos: "north-east")
  dot(O1, label: $O_1$, pos: "west", fill: colors.blue)
  dot(B, label: $B$, pos: "south-west", fill: colors.red)
  dot(C-bot, label: $C$, pos: "south")
})

// ============================================================================
// TIÊU ĐỀ CHUYÊN ĐỀ
// ============================================================================
#align(center)[
  #v(4pt)
  #text(size: 11pt, weight: "bold", fill: rgb("#0f4c81"), tracking: 1.2pt)[TÀI LIỆU BỒI DƯỠNG HỌC SINH GIỎI VẬT LÝ]
  #v(4pt)
  #text(size: 21pt, weight: "black", fill: rgb("#0f4c81"))[CHUYÊN ĐỀ: ĐỘNG HỌC]
  #v(4pt)
  #text(size: 10.5pt, style: "italic", fill: luma(40%))[
    Hệ thống phương pháp đồ thị, hệ quy chiếu, hình học quỹ đạo, không gian vận tốc, \
    liên kết động học, hệ tọa độ cong và bài toán cực trị
  ]
  #v(6pt)
  #line(length: 65%, stroke: 1.5pt + rgb("#0f4c81"))
  #v(10pt)
]

// ============================================================================
// PHẦN I: CƠ SỞ LÝ THUYẾT VÀ CÁC PHƯƠNG PHÁP GIẢI NHANH
// ============================================================================
= PHẦN I. CƠ SỞ LÝ THUYẾT VÀ PHƯƠNG PHÁP GIẢI

Động học ở trình độ học sinh giỏi tập trung vào việc *lựa chọn công cụ toán học, hệ quy chiếu và mô hình hình học tối ưu* để rút gọn bản chất chuyển động thay vì biến đổi đại số cồng kềnh. Dưới đây là tám trụ cột phương pháp luận cốt lõi.

== 1. Giải tích động học, phương pháp đồ thị và đảo ngược thời gian

#vp-knowledge-box(
  type: "definition",
  title: "Quan hệ vi – tích phân cơ bản",
  color: vp-colors.primary,
  content: [
    Với chất điểm có vectơ vị trí $bold(r)(t)$, vận tốc và gia tốc được định nghĩa:
    $ bold(v) = frac(d bold(r), d t), quad bold(a) = frac(d bold(v), d t) = frac(d^2 bold(r), d t^2). $
    Trong chuyển động một chiều theo trục $O x$, phép đổi biến loại thời gian đặc biệt hữu ích khi gia tốc cho theo tọa độ $a = a(x)$ hoặc theo vận tốc $a = a(v)$:
    $ a = frac(d v, d t) = v frac(d v, d x) = frac(d, d x) (frac(1, 2) v^2) quad arrow.r.double quad frac(v^2 - v_0^2, 2) = integral_(x_0)^x a(x) thin d x, quad t = integral_(x_0)^x frac(d x, v(x)). $
  ],
)

*Các mẹo xử lý đồ thị và cực trị thời gian:*
- Độ dời $Delta x = integral_(t_1)^(t_2) v(t) thin d t$ bằng diện tích đại số dưới đường cong $v(t)$; độ biến thiên vận tốc $Delta v = integral_(t_1)^(t_2) a(t) thin d t$ bằng diện tích dưới đường cong $a(t)$; thời gian $t$ bằng diện tích dưới đồ thị $1 / v$ theo $x$.
- Ràng buộc $-a_2 <= a(t) <= a_1$ và $v <= v_max$ tương đương đồ thị $v(t)$ phải nằm gọn trong hình thang (hoặc tam giác) bao bởi hai cạnh có độ dốc $+a_1, -a_2$ và đường ngang $v = v_max$.
- *Mẹo đảo ngược thời gian:* Quá trình vật chuyển động chậm dần đều đến khi dừng lại tương đương hoàn toàn với quá trình đảo ngược thời gian — vật bắt đầu từ trạng thái nghỉ và tăng tốc với cùng độ lớn gia tốc.

#vp-figure(
  hinh-do-thi-vt(),
  caption: [Hình 1. Đồ thị $v(t)$ tối ưu thời gian khi bị giới hạn gia tốc $a_1, a_2$ và tốc độ cực đại $v_max$.],
)

== 2. Chuyển hệ quy chiếu: Quán tính, rơi tự do và hệ quy chiếu quay

#vp-knowledge-box(
  type: "theorem",
  title: "Phép cộng vận tốc, vòng tròn vận tốc và khử trọng trường",
  color: vp-colors.primary,
  content: [
    1. *Hệ quy chiếu tịnh tiến:* Nếu $K'$ chuyển động tịnh tiến với vận tốc $bold(V)(t)$ và gia tốc $bold(A)(t)$ so với $K$:
       $ bold(v) = bold(v)' + bold(V), quad bold(a) = bold(a)' + bold(A). $
    2. *Mẹo hệ quy chiếu rơi tự do:* Chọn $K'$ rơi tự do với $bold(A) = bold(g)$. Khi đó mọi vật chuyển động tự do trong trọng trường đều mất gia tốc ($bold(a)' = bold(0)$) và chuyển động *thẳng đều* với vận tốc ban đầu giữ nguyên.
    3. *Mẹo vòng tròn vận tốc:* Khi cộng một vectơ cố định $bold(u)$ với một vectơ $bold(v)$ có độ lớn không đổi nhưng hướng thay đổi (thuyền – sông, đón đầu mục tiêu, ném từ vật chuyển động), đầu mút vectơ tổng $bold(v)_b = bold(u) + bold(v)$ vạch ra đường tròn bán kính $v$. Cực trị góc lệch đạt được khi $bold(v)_b$ *tiếp tuyến* với đường tròn ($bold(v) perp bold(v)_b$).
    4. *Hệ quy chiếu quay:* Nếu $K'$ quay với vectơ vận tốc góc $bold(omega)$ quanh một điểm cố định $O$:
       $ bold(v)_("đất") = bold(v)_("quay") + bold(omega) times bold(r). $
       Kỹ thuật này giúp "đóng băng" một thanh quay, một vòng tròn hay một bánh răng để tìm quỹ đạo hoặc vận tốc tương đối dễ dàng hơn.
  ],
)

#vp-figure(
  hinh-vong-tron-van-toc(),
  caption: [Hình 2. Phương pháp vòng tròn vận tốc tìm hướng mũi thuyền để góc lệch $gamma$ nhỏ nhất khi $v < u$.],
)

== 3. Hình học ném xiên: Tam giác vận tốc, Parabol an toàn & Trọng trường hiệu dụng

Trong trường trọng lực đều $bold(g)$, các phương trình vectơ cơ bản là $bold(v) = bold(v)_0 + bold(g) t$ và $bold(r) = bold(v)_0 t + frac(1, 2) bold(g) t^2 = frac(bold(v)_0 + bold(v), 2) t$.

#vp-knowledge-box(
  type: "theorem",
  title: "Ba công cụ hình học giải nhanh bài toán ném xiên",
  color: rgb("#0f4c81"),
  content: [
    1. *Tam giác vận tốc:* Ba vectơ $bold(v)_0, bold(v)$ và $bold(g) t$ tạo thành tam giác khép kín có trung tuyến $bold(r) / t = (bold(v)_0 + bold(v)) / 2$. Diện tích tam giác là $S_Delta = frac(1, 2) g x = frac(1, 2) v_0 v sin gamma$ (với $x$ là độ dời ngang). Vì $sin gamma <= 1$, tầm xa (trên mặt ngang hoặc mặt nghiêng) đạt cực đại khi và chỉ khi *$bold(v) perp bold(v)_0$*.
    2. *Parabol an toàn (đường bao quỹ đạo):* Mọi điểm $(x, y)$ mà vật ném từ $O(0, 0)$ với tốc độ $v_0$ có thể chạm tới phải thỏa mãn:
       $ y <= frac(v_0^2, 2 g) - frac(g x^2, 2 v_0^2). $
       Đẳng thức xảy ra ứng với tốc độ ném *nhỏ nhất* để tới $(x, y)$. Mọi quỹ đạo ném cùng $v_0$ đều có chung đường chuẩn ở độ cao $H_0 = v_0^2 / (2 g)$.
    3. *Trọng trường hiệu dụng $bold(g)_("hd")$:* Khi vật chuyển động trong hệ quy chiếu có gia tốc không đổi $bold(a)_0$ (thang máy, toa tàu) hoặc chịu thêm lực hằng số (gió thổi đều, điện trường đều gây gia tốc $bold(a)_0$), bài toán quy về ném xiên chuẩn trong trọng trường hiệu dụng $bold(g)_("hd") = bold(g) + bold(a)_0$ (hoặc $bold(g) - bold(a)_("hqc")$).
  ],
)

#vp-figure(
  hinh-tam-giac-van-toc(),
  caption: [Hình 3. Quỹ đạo ném xiên cực đại tiếp xúc parabol an toàn và tam giác vận tốc vuông tại $O'$.],
)

== 4. Định lý dây cung đẳng thời và Nguyên lý Fermat – Khúc xạ Snell

#vp-knowledge-box(
  type: "theorem",
  title: "Hai mẹo hình học – quang học cho bài toán thời gian ngắn nhất",
  color: vp-colors.primary,
  content: [
    1. *Định lý dây cung đẳng thời:* Thời gian vật trượt không ma sát từ trạng thái nghỉ tại đỉnh cao nhất $A$ của một đường tròn thẳng đứng bán kính $R$ dọc theo *mọi dây cung* $A B$ đều bằng nhau và không phụ thuộc góc nghiêng:
       $ t = sqrt(frac(2 (2 R cos theta), g cos theta)) = 2 sqrt(frac(R, g)). $
       (Tính chất tương tự đúng cho mọi dây cung kết thúc tại đáy thấp nhất $C$).
       *Mẹo ứng dụng:* Để tìm máng trượt thẳng nhanh nhất từ một điểm $A$ đến một đường thẳng hoặc đường tròn cố định, hãy vẽ *đường tròn nhỏ nhất đi qua $A$ (có tiếp tuyến nằm ngang tại $A$) và tiếp xúc với đường đích*. Tiếp điểm chính là đầu cuối máng tối ưu!
    2. *Nguyên lý Fermat & Định luật Snell cơ học:* Khi chất điểm di chuyển từ $A$ đến $B$ qua mặt phân cách phẳng giữa hai miền có tốc độ tối đa khác nhau $v_1, v_2$, quỹ đạo tốn ít thời gian nhất tuân theo định luật khúc xạ:
       $ frac(sin theta_1, v_1) = frac(sin theta_2, v_2) $
       (với $theta_1, theta_2$ là góc hợp bởi đường đi và pháp tuyến mặt phân cách). Khi $v_1 > v_2$ và vật được chạy dọc theo biên miền 1 ($theta_1 = 90 degree$), góc rẽ tối ưu vào miền 2 là $sin theta_2 = v_2 / v_1$.
  ],
)

#vp-figure(
  hinh-day-cung-snell(),
  caption: [Hình 4. (a) Đường tròn dây cung đẳng thời tìm máng trượt nhanh nhất; (b) Khúc xạ Snell cho bài toán thời gian cực tiểu.],
)

== 5. Không gian vận tốc (Đồ thị Hodograph)

#vp-knowledge-box(
  type: "definition",
  title: "Phương pháp không gian vận tốc (Hodograph)",
  color: rgb("#0f4c81"),
  content: [
    Nếu vẽ tất cả các vectơ vận tốc $bold(v)(t)$ xuất phát từ cùng một gốc $O_v$, quỹ đạo của đầu mút vectơ $bold(v)(t)$ gọi là *đồ thị hodograph*. Trong không gian vận tốc này, vận tốc di chuyển của đầu mút $bold(v)$ chính là *gia tốc $bold(a) = frac(d bold(v), d t)$*.
    - *Trường hợp gia tốc không đổi $bold(a) = bold(g)$:* Hodograph là đường thẳng đứng được quét với tốc độ đều $g$.
    - *Trường hợp có lực cản tuyến tính $bold(a) = bold(g) - k bold(v)$:* Đặt $bold(v)_("gh") = bold(g) / k$, ta có $frac(d bold(v), d t) = -k (bold(v) - bold(v)_("gh"))$. Đầu mút $bold(v)(t)$ luôn tiến thẳng về $bold(v)_("gh")$ theo quy luật mũ $bold(v)(t) - bold(v)_("gh") = (bold(v)_0 - bold(v)_("gh")) e^(-k t)$, đồng thời tích phân trực tiếp cho hệ thức vectơ:
      $ bold(r)(t) = frac(bold(v)_0 - bold(v)(t), k) + frac(bold(g), k) t. $
  ],
)

#vp-figure(
  hinh-hodograph(),
  caption: [Hình 5. Đồ thị hodograph trong không gian vận tốc $(v_x, v_y)$ cho ném xiên tự do và ném có lực cản tuyến tính.],
)

== 6. Liên kết động học, Tâm quay tức thời (ICR) và Vận tốc giao điểm

#vp-knowledge-box(
  type: "definition",
  title: "Bốn kỹ thuật xử lý liên kết động học",
  color: vp-colors.primary,
  content: [
    1. *Vi phân độ dài dây / tọa độ:* Viết phương trình liên kết hình học $f(x_1, x_2, dots) = "const"$, đạo hàm bậc nhất để tìm vận tốc và đạo hàm bậc hai để tìm gia tốc.
    2. *Hình chiếu vận tốc dọc thanh cứng / dây căng:* Hai điểm $A, B$ trên cùng thanh cứng (hoặc hai đầu đoạn dây thẳng căng) có cùng hình chiếu vận tốc dọc đoạn $A B$: $v_A cos alpha_A = v_B cos alpha_B$.
    3. *Tâm quay tức thời (ICR):* Chuyển động phẳng của vật rắn tại mỗi thời điểm tương đương phép quay quanh điểm $I$ có $bold(v)_I = bold(0)$: $bold(v)_P = bold(omega) times arrow(I P)$, $v_P = omega dot I P$. Điểm $I$ là giao của hai đường vuông góc với $bold(v)_A$ tại $A$ và vuông góc với $bold(v)_B$ tại $B$; với vật lăn không trượt trên nền đứng yên, $I$ là điểm tiếp xúc.
    4. *Vận tốc giao điểm hai đường chuyển động:* Nếu giao điểm $M$ thuộc đồng thời hai đường cong (hoặc hai thanh) chuyển động tịnh tiến theo pháp tuyến với vận tốc $u_1, u_2$, thì hình chiếu của $bold(v)_M$ lên hai pháp tuyến lần lượt bằng $u_1$ và $u_2$. Khi hai đường cắt nhau góc $alpha$, tứ giác hình chiếu nội tiếp đường tròn đường kính $v_M$, cho ngay:
       $ v_M = frac(sqrt(u_1^2 + u_2^2 - 2 u_1 u_2 cos alpha), sin alpha). $
  ],
)

#vp-figure(
  hinh-giao-diem-hai-thanh(),
  caption: [Hình 6. Tìm vận tốc giao điểm $M$ của hai thanh chuyển động bằng đường tròn đường kính $v_M$.],
)

#vp-knowledge-box(
  type: "warning",
  title: "Lưu ý quan trọng về gia tốc của tâm quay tức thời",
  content: [
    Tâm quay tức thời $I$ chỉ có *vận tốc* tức thời bằng $bold(0)$, nhưng *gia tốc* của nó nói chung khác $bold(0)$! Với bánh xe bán kính $R$ lăn không trượt ở vận tốc tâm $v_0$ không đổi, điểm tiếp xúc $I$ có gia tốc hướng tâm $a_I = v_0^2 / R$ hướng thẳng lên tâm $O$. Vì vậy chỉ dùng $I$ để phân tích vận tốc, không dùng $I$ như trục quay cố định để tính gia tốc.
  ],
)

== 7. Hệ tọa độ tự nhiên, Hệ tọa độ cực và Mẹo tính bán kính cong

#vp-knowledge-box(
  type: "theorem",
  title: "Gia tốc trong hệ tọa độ cong và mẹo bán kính cong",
  color: vp-colors.primary,
  content: [
    - *Hệ tọa độ tự nhiên $(hat(e)_t, hat(e)_n)$:*
      $ bold(a) = bold(a)_t + bold(a)_n = frac(d v, d t) hat(e)_t + frac(v^2, R) hat(e)_n, quad R = frac(v^2, a_n) = frac(v, |dot(theta)|) = frac((1 + y'^2)^(3 slash 2), |y''|). $
    - *Mẹo tính bán kính cong không cần đạo hàm:* Để tìm bán kính cong của một đường cong hình học (parabol, cycloid, elip...), hãy *gán cho đường cong một chuyển động vật lý quen thuộc* có quỹ đạo trùng với nó (ví dụ ném xiên cho parabol, bánh xe lăn không trượt cho cycloid), rồi tính trực tiếp $R = v^2 / a_n$!
    - *Hệ tọa độ cực $(r, phi)$:*
      $ bold(v) = dot(r) hat(e)_r + r dot(phi) hat(e)_phi, quad bold(a) = (dot.double(r) - r dot(phi)^2) hat(e)_r + (r dot.double(phi) + 2 dot(r) dot(phi)) hat(e)_phi. $
  ],
)

#vp-figure(
  hinh-toa-do-tu-nhien(),
  caption: [Hình 7. (a) Hệ tọa độ tự nhiên với bán kính cong $R$; (b) Hệ tọa độ cực $(r, phi)$.],
)

== 8. Bài toán đuổi bắt và Chiến lược kiểm chứng kết quả

Trong bài toán đuổi bắt (vectơ vận tốc $bold(v)$ của vật đuổi luôn hướng về mục tiêu chuyển động đều với vận tốc $bold(u)$), tránh tìm phương trình quỹ đạo phức tạp; thay vào đó hãy chiếu vận tốc lên *đường nối hai vật* (tính $frac(d r, d t)$) và lên *phương chuyển động của mục tiêu* (tính $frac(d (Delta x), d t)$), rồi lấy tích phân để khử đại lượng trung gian $integral_0^T cos theta thin d t$.

#v(14pt)
#vp-note(title: "Kỹ năng kiểm chứng nhanh kết quả giải tích")[
  Sau khi thu được biểu thức cuối cùng, luôn thực hiện ba bước kiểm tra:
  1. *Phân tích thứ nguyên:* Đảm bảo hai vế cùng đơn vị; mọi đối số của $sin, cos, ln, exp$ đều không thứ nguyên.
  2. *Trường hợp giới hạn:* Cho các tham số tiến về $0, infinity$ hoặc giá trị biên (ví dụ $beta -> 0$, $beta -> 90 degree$, $k -> 0$, $u -> v$) để đối chiếu trực giác vật lý.
  3. *Tính đối xứng:* Nếu hai đại lượng đóng vai trò đối xứng (như $a_1, a_2$ trong bài toán đồ thị), biểu thức kết quả phải bất biến khi hoán đổi chúng.
]

#pagebreak()

// ============================================================================
// PHẦN II: BÀI TẬP VÍ DỤ MINH HỌA (10 VÍ DỤ CHO TỪNG PHƯƠNG PHÁP)
// ============================================================================
= PHẦN II. BÀI TẬP VÍ DỤ MINH HỌA

#vp-show-sol.update(true)
#vp-set-question-style(prefix: "Ví dụ", lines: 0)
#vp-q-counter.update(0)

// Ví dụ 1: Đồ thị cực trị
#vp-question(
  [Một chất điểm chuyển động thẳng từ trạng thái nghỉ đến khi dừng lại trên đoạn đường có độ dài $S$. Độ lớn gia tốc không vượt quá $a_1$ khi tăng tốc và không vượt quá $a_2$ khi hãm phanh; đồng thời tốc độ không vượt quá $v_max$. Tìm thời gian chuyển động ngắn nhất $T_min$ theo $S, a_1, a_2$ và $v_max$.],
  type: "essay",
  sol: [
    Sử dụng đồ thị $v(t)$ như Hình 1. Vì chất điểm xuất phát từ nghỉ và dừng lại ở cuối đoạn đường nên đồ thị nối $(0, 0)$ với $(T, 0)$ và bao diện tích $S$.

    Để thời gian $T$ nhỏ nhất với diện tích $S$ cố định, vận tốc tại mọi thời điểm phải đạt tối đa có thể: tăng tốc với gia tốc $+a_1$, giữ tốc độ $v_max$ (nếu đạt tới), rồi hãm phanh với gia tốc $-a_2$. Ngưỡng quãng đường ứng với đồ thị tam giác chạm đúng đỉnh $v_max$ là:
    $ S_0 = frac(v_max^2, 2 a_1) + frac(v_max^2, 2 a_2) = frac(v_max^2, 2) (frac(1, a_1) + frac(1, a_2)). $

    - *Trường hợp $S <= S_0$:* Đồ thị là tam giác có đỉnh $v_p <= v_max$:
      $ T = v_p (frac(1, a_1) + frac(1, a_2)), quad S = frac(1, 2) v_p T quad arrow.r.double quad T_min = sqrt(frac(2 S (a_1 + a_2), a_1 a_2)). $
    - *Trường hợp $S > S_0$:* Đồ thị là hình thang chiều cao $v_max$ và đáy lớn $T$:
      $ S = v_max T - frac(v_max^2, 2) (frac(1, a_1) + frac(1, a_2)) quad arrow.r.double quad T_min = frac(S, v_max) + frac(v_max, 2) (frac(1, a_1) + frac(1, a_2)). $

    *Kiểm tra:* Biểu thức đối xứng theo $a_1, a_2$ và liên tục tại $S = S_0$.
  ],
)

// Ví dụ 2: Hệ quy chiếu rơi tự do
#vp-question(
  [Trong cùng một mặt phẳng thẳng đứng, hai chất điểm được ném đồng thời từ hai điểm $O(0, 0)$ và $B(L, 0)$ trên mặt đất ngang với các vận tốc ban đầu $bold(v)_1 = (v_(1 x), v_(1 y))$ và $bold(v)_2 = (v_(2 x), v_(2 y))$. Bỏ qua sức cản không khí và giả sử hai chất điểm chưa chạm đất. Tìm khoảng cách nhỏ nhất $d_min$ giữa chúng và thời điểm $t_0$ đạt khoảng cách đó.
    #align(center, hinh-hqc-roi-tu-do())
  ],
  type: "essay",
  sol: [
    Chuyển sang hệ quy chiếu gắn với chất điểm 1 (hệ quy chiếu rơi tự do). Do cả hai vật đều có chung gia tốc $bold(g)$, gia tốc tương đối của vật 2 đối với vật 1 bằng $bold(0)$.

    Chất điểm 2 chuyển động *thẳng đều* từ vị trí $bold(r)_(21)(0) = arrow(O B) = (L, 0)$ với vận tốc tương đối:
    $ bold(v)_(21) = bold(v)_2 - bold(v)_1 = (v_(2 x) - v_(1 x), thin v_(2 y) - v_(1 y)). $
    - Nếu $v_(2 x) >= v_(1 x)$: tích vô hướng $bold(r)_(21)(0) dot bold(v)_(21) >= 0$, hai vật luôn đi ra xa nhau, nên $d_min = L$ tại $t_0 = 0$.
    - Nếu $v_(2 x) < v_(1 x)$: khoảng cách cực tiểu bằng khoảng cách từ $O$ đến đường thẳng quỹ đạo tương đối (khi $bold(r)_(21)(t_0) perp bold(v)_(21)$):
      $ t_0 = -frac(bold(r)_(21)(0) dot bold(v)_(21), v_(21)^2) = frac(L (v_(1 x) - v_(2 x)), (v_(1 x) - v_(2 x))^2 + (v_(1 y) - v_(2 y))^2), $
      $ d_min = frac(|bold(r)_(21)(0) times bold(v)_(21)|, v_(21)) = frac(L |v_(2 y) - v_(1 y)|, sqrt((v_(1 x) - v_(2 x))^2 + (v_(1 y) - v_(2 y))^2)). $
  ],
)

// Ví dụ 3: Tam giác vận tốc trên mặt nghiêng
#vp-question(
  [Từ chân một mặt phẳng nghiêng góc $beta$ so với phương ngang, một vật được ném lên dọc theo mặt nghiêng với tốc độ ban đầu $v_0$ hợp với phương ngang một góc $alpha$. Bỏ qua sức cản không khí. Bằng phương pháp tam giác vận tốc, tìm tầm xa cực đại $L_max$ dọc theo mặt nghiêng và góc ném $alpha$ tương ứng.],
  type: "essay",
  sol: [
    Xét tam giác vận tốc $O' A B$ (Hình 3) với $arrow(O' A) = bold(v)_0$, $arrow(O' B) = bold(v)$, $arrow(A B) = bold(g) t$ và góc $gamma = angle(bold(v)_0, bold(v))$.

    Tính diện tích tam giác theo hai cách: $S_Delta = frac(1, 2) |bold(v)_0 times bold(g) t| = frac(1, 2) g L cos beta$ và $S_Delta = frac(1, 2) v_0 v sin gamma$. Kết hợp với $v = sqrt(v_0^2 - 2 g L sin beta)$ và $sin gamma <= 1$:
    $ L cos beta = frac(v_0 v sin gamma, g) <= frac(v_0 sqrt(v_0^2 - 2 g L sin beta), g). $
    Bình phương hai vế và phân tích nhân tử:
    $ (g L (1 + sin beta) - v_0^2)(g L (1 - sin beta) + v_0^2) <= 0 quad arrow.r.double quad L_max = frac(v_0^2, g (1 + sin beta)). $
    Dấu bằng xảy ra khi $bold(v) perp bold(v)_0$ ($triangle O' A B$ vuông tại $O'$). Khi đó trung tuyến $arrow(O' M) = bold(r) / t$ thỏa mãn $M O' = M A$, nên $triangle M O' A$ cân tại $M$. Vì $arrow(M A) = -frac(1, 2) bold(g) t$ hướng thẳng đứng lên, ta có:
    $ angle M O' A = angle M A O' quad arrow.l.r.double quad alpha - beta = 90 degree - alpha quad arrow.r.double quad alpha = 45 degree + frac(beta, 2). $
  ],
)

// Ví dụ 4: Định lý dây cung đẳng thời
#vp-question(
  [Từ một điểm $A$ nằm trên mặt phẳng thẳng đứng, cần bắc một máng trượt thẳng không ma sát xuống một đường thẳng nghiêng góc $beta$ so với phương ngang (biết khoảng cách theo phương thẳng đứng từ $A$ đến đường thẳng đó là $H$). Tìm góc hợp bởi máng trượt với phương thẳng đứng để thời gian vật trượt từ trạng thái nghỉ tại $A$ đến đường thẳng là ngắn nhất, và tính thời gian ngắn nhất $t_min$ đó.],
  type: "essay",
  sol: [
    Áp dụng định lý dây cung đẳng thời (Hình 4a): dựng đường tròn tâm $O$ bán kính $R$ đi qua $A$ sao cho tiếp tuyến tại $A$ nằm ngang (tức $O$ nằm thẳng đứng dưới $A$ một đoạn $R$) và đường tròn tiếp xúc với đường thẳng nghiêng tại $B$. Mọi dây cung từ $A$ tới đường tròn này đều có thời gian trượt bằng nhau; mọi điểm khác trên đường thẳng đều nằm ngoài đường tròn nên tốn thời gian lớn hơn.

    Khoảng cách từ $A$ đến đường thẳng nghiêng góc $beta$ là $H cos beta$. Vì $O$ nằm dưới $A$ đoạn $R$, khoảng cách từ $O$ đến đường thẳng bằng $(H - R) cos beta$. Điều kiện tiếp xúc cho:
    $ (H - R) cos beta = R quad arrow.r.double quad R = frac(H cos beta, 1 + cos beta). $
    Thời gian trượt ngắn nhất là:
    $ t_min = 2 sqrt(frac(R, g)) = 2 sqrt(frac(H cos beta, g (1 + cos beta))). $
    *Tìm góc nghiêng máng:* Trong tam giác cân $O A B$ ($O A = O B = R$), bán kính $O B$ vuông góc với đường thẳng nghiêng góc $beta$, nên góc giữa $O B$ và phương thẳng đứng hướng xuống bằng $beta$. Do đó góc ở đỉnh $angle A O B = 180 degree - beta$, suy ra góc hợp bởi máng $A B$ với phương thẳng đứng $A O$ là:
    $ theta = angle O A B = frac(beta, 2). $
    *Kiểm tra giới hạn:* Khi $beta = 0$ (mặt ngang), $theta = 0$ và $t_min = sqrt(2 H / g)$. Khi đường thẳng trở thành tường thẳng đứng cách $A$ khoảng $d = H cot beta$ ($beta -> 90 degree$, $H cos beta -> d$), ta được $theta = 45 degree$ và $t_min = 2 sqrt(d / g)$.
  ],
)

// Ví dụ 5: Nguyên lý Fermat – Định luật Snell cơ học
#vp-question(
  [Một nhân viên cứu hộ đứng trên bãi cát phẳng tại điểm $A$ cách mép nước thẳng một khoảng $d_1$, cần đến cứu người tại điểm $B$ dưới nước cách mép nước một khoảng $d_2$; hình chiếu của $A$ và $B$ trên mép nước cách nhau $L$. Biết tốc độ chạy trên cát là $v_1$ và tốc độ bơi dưới nước là $v_2$ ($v_1 > v_2$).
    a) Thiết lập điều kiện góc tối ưu để thời gian di chuyển là nhỏ nhất.
    b) Xét trường hợp $A$ nằm ngay sát mép nước ($d_1 = 0$) và $L$ đủ lớn; tìm vị trí xuống nước tối ưu và thời gian ngắn nhất $t_min$.],
  type: "essay",
  sol: [
    a) Gọi $x$ là khoảng cách dọc mép nước từ hình chiếu của $A$ đến điểm xuống nước $I$ (Hình 4b). Tổng thời gian di chuyển:
    $ t(x) = frac(sqrt(d_1^2 + x^2), v_1) + frac(sqrt(d_2^2 + (L - x)^2), v_2). $
    Lấy đạo hàm theo $x$ và cho bằng $0$:
    $ frac(d t, d x) = frac(x, v_1 sqrt(d_1^2 + x^2)) - frac(L - x, v_2 sqrt(d_2^2 + (L - x)^2)) = 0 quad arrow.l.r.double quad frac(sin theta_1, v_1) = frac(sin theta_2, v_2). $
    Đây chính là định luật khúc xạ Snell cho đường đi có thời gian cực tiểu.

    b) Khi $A$ nằm ngay sát mép nước ($d_1 = 0$), nhân viên chạy dọc mép nước ứng với $theta_1 = 90 degree$, suy ra góc rẽ xuống nước tối ưu thỏa mãn $sin theta_2 = v_2 / v_1$. Điểm xuống nước $I$ cách hình chiếu của $B$ một khoảng:
    $ x_B = d_2 tan theta_2 = frac(d_2 v_2, sqrt(v_1^2 - v_2^2)). $
    Với $L >= x_B$, nhân viên chạy trên bờ đoạn $L - x_B$ rồi bơi thẳng tới $B$; thời gian ngắn nhất là:
    $ t_min = frac(L - x_B, v_1) + frac(sqrt(d_2^2 + x_B^2), v_2) = frac(L, v_1) + frac(d_2 sqrt(v_1^2 - v_2^2), v_1 v_2). $
  ],
)

// Ví dụ 6: Không gian vận tốc (Hodograph) & Lực cản tuyến tính
#vp-question(
  [Một chất điểm được ném từ mặt đất với vận tốc ban đầu $bold(v)_0$ hợp với phương ngang góc $alpha$ trong không khí có lực cản tỉ lệ bậc nhất với vận tốc sao cho gia tốc của vật là $bold(a) = bold(g) - k bold(v)$ ($k > 0$ không đổi).
    a) Chứng minh rằng quỹ đạo đầu mút vectơ vận tốc (hodograph) trong không gian vận tốc là một đoạn thẳng và tìm vận tốc giới hạn $bold(v)_("gh")$.
    b) Tìm tầm xa giới hạn $x_max$ khi thời gian bay rất lớn (ném từ vách đá cao) và tìm mối liên hệ giữa thời gian bay $T$ với thành phần vận tốc thẳng đứng khi chạm mặt đất ngang.],
  type: "essay",
  sol: [
    a) Đặt $bold(v)_("gh") = bold(g) / k$ (hướng thẳng đứng xuống dưới). Phương trình động học viết lại:
    $ frac(d (bold(v) - bold(v)_("gh")), d t) = -k (bold(v) - bold(v)_("gh")) quad arrow.r.double quad bold(v)(t) - bold(v)_("gh") = (bold(v)_0 - bold(v)_("gh")) e^(-k t). $
    Do thừa số vô hướng $e^(-k t)$ giảm từ $1$ về $0$, đầu mút vectơ $bold(v)(t)$ chuyển động dọc theo *đoạn thẳng* nối $bold(v)_0$ tới $bold(v)_("gh")$ trong không gian vận tốc (Hình 5b), và tiến tiệm cận về vận tốc giới hạn $bold(v)_("gh") = bold(g) / k$.

    b) Từ $frac(d bold(v), d t) + k frac(d bold(r), d t) = bold(g)$, lấy tích phân hai vế từ $0$ đến $t$:
    $ bold(v)(t) - bold(v)_0 + k bold(r)(t) = bold(g) t quad arrow.r.double quad bold(r)(t) = frac(bold(v)_0 - bold(v)(t), k) + frac(bold(g), k) t. $
    - Chiếu lên phương ngang ($g_x = 0$): $x(t) = frac(v_0 cos alpha - v_x (t), k)$. Khi $t -> +infinity$, $v_x -> 0$ nên quỹ đạo có đường tiệm cận đứng tại:
      $ x_max = frac(v_0 cos alpha, k). $
    - Chiếu lên phương thẳng đứng hướng lên ($g_y = -g$) tại lúc chạm mặt đất ngang ($y(T) = 0$):
      $ 0 = frac(v_0 sin alpha - v_y (T), k) - frac(g, k) T quad arrow.r.double quad v_0 sin alpha - v_y (T) = g T. $
  ],
)

// Ví dụ 7: Thanh trượt tường – sàn & ICR
#vp-question(
  [Một thanh cứng mảnh $A B$ chiều dài $L$ trượt trong mặt phẳng thẳng đứng sao cho đầu $A$ luôn tựa trên tường thẳng đứng và đầu $B$ luôn tựa trên sàn nằm ngang. Biết đầu $B$ chuyển động ra xa tường với vận tốc không đổi $v_0$. Tại thời điểm thanh hợp với sàn một góc $theta$:
    a) Tìm vận tốc $v_A$ của đầu $A$ và tốc độ góc $omega$ của thanh.
    b) Xác định tâm quay tức thời $I$ của thanh, tìm tốc độ trung điểm $M$ và chứng minh quỹ đạo của $M$ là một cung tròn.
    c) Tìm gia tốc $a_A$ của đầu $A$.
    #align(center, hinh-thanh-truot-icr())
  ],
  type: "essay",
  sol: [
    a) Chọn gốc $O$ tại góc tường – sàn: $x_B = L cos theta$, $y_A = L sin theta$. Lấy đạo hàm theo thời gian:
    $ v_0 = dot(x)_B = -L sin theta dot(theta) quad arrow.r.double quad dot(theta) = -frac(v_0, L sin theta), quad omega = |dot(theta)| = frac(v_0, L sin theta). $
    Vận tốc đầu $A$ (hướng thẳng đứng xuống): $v_A = -dot(y)_A = -L cos theta dot(theta) = v_0 cot theta$.

    b) Đường thẳng qua $A$ vuông góc $bold(v)_A$ (nằm ngang) và qua $B$ vuông góc $bold(v)_0$ (thẳng đứng) cắt nhau tại tâm quay tức thời $I(L cos theta, L sin theta)$. Vì $O A I B$ là hình chữ nhật, hai đường chéo cắt nhau tại trung điểm $M$ và $I M = O M = L / 2$:
    $ v_M = omega dot I M = frac(v_0, L sin theta) dot frac(L, 2) = frac(v_0, 2 sin theta). $
    Do $O M = L / 2 = "const"$, trung điểm $M$ chuyển động trên cung tròn tâm $O$, bán kính $R = L / 2$.

    c) Lấy đạo hàm $v_A = v_0 cot theta$ theo thời gian:
    $ a_A = frac(d v_A, d t) = v_0 (-frac(1, sin^2 theta)) dot(theta) = frac(v_0^2, L sin^3 theta) $
    (hướng thẳng đứng xuống dưới).
  ],
)

// Ví dụ 8: Vận tốc giao điểm của hai thanh chuyển động
#vp-question(
  [Hai thanh thẳng dài mảnh nằm trong cùng một mặt phẳng, cắt nhau tại $M$ dưới một góc cố định $alpha$. Cả hai thanh đều chuyển động tịnh tiến theo phương vuông góc với mỗi thanh với các tốc độ không đổi lần lượt là $u_1$ và $u_2$ (các pháp tuyến hướng theo chiều chuyển động hợp với nhau góc $alpha$). Tìm tốc độ di chuyển $v_M$ của giao điểm $M$.],
  type: "essay",
  sol: [
    Tại mọi thời điểm, giao điểm $M$ luôn thuộc đồng thời cả hai thanh, nên thành phần vận tốc của $M$ chiếu lên pháp tuyến $hat(n)_1$ của thanh 1 phải bằng $u_1$, và chiếu lên pháp tuyến $hat(n)_2$ của thanh 2 phải bằng $u_2$:
    $ bold(v)_M dot hat(n)_1 = u_1, quad bold(v)_M dot hat(n)_2 = u_2. $
    *Lời giải hình học (Hình 6b):* Từ gốc $O$, dựng vectơ $arrow(O P) = bold(v)_M$ và các hình chiếu vuông góc $A, B$ của $P$ lên hai đường thẳng chứa $hat(n)_1, hat(n)_2$. Khi đó $O A = u_1$, $O B = u_2$, $angle A O B = alpha$ và $angle O A P = angle O B P = 90 degree$.

    Suy ra tứ giác $O A P B$ nội tiếp đường tròn đường kính $O P = v_M$. Áp dụng định lý sin cho tam giác $O A B$ nội tiếp đường tròn đường kính $v_M$ kết hợp định lý cosin:
    $ A B = sqrt(u_1^2 + u_2^2 - 2 u_1 u_2 cos alpha) quad arrow.r.double quad v_M = frac(A B, sin alpha) = frac(sqrt(u_1^2 + u_2^2 - 2 u_1 u_2 cos alpha), sin alpha). $
    *Kiểm tra:* Khi thanh 1 đứng yên ($u_1 = 0$), $v_M = frac(u_2, sin alpha)$; khi $alpha = 90 degree$, $v_M = sqrt(u_1^2 + u_2^2)$.
  ],
)

// Ví dụ 9: Bài toán đuổi bắt
#vp-question(
  [Trên mặt phẳng ngang, một người chạy thẳng đều dọc theo một con đường thẳng với tốc độ không đổi $u$. Một con chó bắt đầu chạy từ điểm $A$ cách đường thẳng đó một đoạn $L$ (ban đầu đường nối người và chó vuông góc với quỹ đạo người) với tốc độ không đổi $v > u$, sao cho vectơ vận tốc của chó luôn hướng về phía người. Hỏi sau bao lâu con chó đuổi kịp người?
    #align(center, hinh-duoi-bat())
  ],
  type: "essay",
  sol: [
    Gọi $r(t)$ là khoảng cách giữa chó và người, $theta(t)$ là góc hợp bởi $bold(v)$ và phương chuyển động $O x$ của người.
    - Chiếu vận tốc lên đường nối hai đối tượng: $-frac(d r, d t) = v - u cos theta$. Tích phân từ $t = 0$ ($r = L$) đến lúc gặp nhau $t = T$ ($r = 0$):
      $ L = v T - u integral_0^T cos theta thin d t. quad (1) $
    - Xét hiệu tọa độ dọc $O x$ là $Delta x = x_("người") - x_("chó")$: $frac(d (Delta x), d t) = u - v cos theta$. Vì $Delta x(0) = Delta x(T) = 0$:
      $ 0 = u T - v integral_0^T cos theta thin d t quad arrow.r.double quad integral_0^T cos theta thin d t = frac(u, v) T. quad (2) $
    Thế $(2)$ vào $(1)$, ta thu được ngay:
    $ L = v T - frac(u^2, v) T quad arrow.r.double quad T = frac(v L, v^2 - u^2). $
  ],
)

// Ví dụ 10: Bánh xe lăn không trượt, giọt bùn và bán kính cong cycloid
#vp-question(
  [Một bánh xe bán kính $R$ lăn không trượt trên mặt đường nằm ngang với tâm $O$ chuyển động thẳng đều có tốc độ $v_0$ ($v_0^2 > g R$).
    a) Các giọt bùn nhỏ bám trên vành có thể tách ra tại bất kỳ điểm nào và chuyển động tự do trong trọng trường. Tìm độ cao cực đại $H_max$ so với mặt đất mà giọt bùn có thể đạt tới.
    b) Quỹ đạo của một điểm cố định trên vành bánh xe là một đường cycloid. Bằng phương pháp động học, hãy tìm bán kính cong $R_c$ của đường cycloid tại điểm cao nhất $Q$.
    #align(center, hinh-banh-xe-bun())
  ],
  type: "essay",
  sol: [
    a) Xét điểm tách $P$ ở nửa sau bánh xe, với $alpha in (0, pi)$ là góc hợp bởi $O P$ và $O I$ hướng xuống. Do bánh lăn không trượt ($omega = v_0 / R$), vận tốc và độ cao của điểm $P$ là:
    $ v_(P x) = v_0 (1 - cos alpha), quad v_(P y) = v_0 sin alpha, quad y_P = R (1 - cos alpha). $
    Độ cao cực đại của giọt bùn sau khi tách tại $P$:
    $ H(alpha) = y_P + frac(v_(P y)^2, 2 g) = R (1 - cos alpha) + frac(v_0^2 (1 - cos^2 alpha), 2 g). $
    Đặt $u = cos alpha in [-1, 1]$: $H(u) = -frac(v_0^2, 2 g) u^2 - R u + R + frac(v_0^2, 2 g)$. Đỉnh parabol nằm tại $u_0 = -frac(g R, v_0^2) in (-1, 0)$ (nhờ điều kiện $v_0^2 > g R$), cho giá trị cực đại:
    $ H_max = R + frac(v_0^2, 2 g) + frac(g R^2, 2 v_0^2) = frac((v_0^2 + g R)^2, 2 g v_0^2). $
    (Nếu $v_0^2 <= g R$, cực đại đạt tại biên $u = -1$ với $H_max = 2 R$).

    b) *Mẹo tính bán kính cong cycloid:* Tại điểm cao nhất $Q$ của vành bánh xe, vận tốc của $Q$ nằm ngang có độ lớn $v_Q = v_0 + omega R = 2 v_0$. Vì tâm $O$ chuyển động thẳng đều ($bold(a)_O = bold(0)$), gia tốc toàn phần của $Q$ chỉ gồm gia tốc hướng tâm về $O$:
    $ a_Q = omega^2 R = frac(v_0^2, R) $
    (hướng thẳng đứng xuống dưới, vuông góc hoàn toàn với $bold(v)_Q$, nên $a_(Q n) = v_0^2 / R$). Do đó bán kính cong của đường cycloid tại đỉnh $Q$ là:
    $ R_c = frac(v_Q^2, a_(Q n)) = frac((2 v_0)^2, v_0^2 / R) = 4 R. $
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
#vp-instructions(reset: true)[Vận dụng linh hoạt các phương pháp ở Phần I để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển HSG Quốc gia). Luôn kiểm tra thứ nguyên và các trường hợp giới hạn cho mọi kết quả.]

// Bài 1
#vp-question(
  [Một tàu điện ngầm chuyển động thẳng giữa hai nhà ga cách nhau $S = "1,5" thin "km"$ trong tổng thời gian $T = 100 thin "s"$ (bắt đầu từ trạng thái nghỉ và dừng lại ở ga kế tiếp). Biết tốc độ tối đa của tàu là $v_max = 20 thin "m/s"$ và độ lớn gia tốc khi tăng tốc cũng như khi hãm phanh đều không vượt quá $a$. Tìm giá trị nhỏ nhất có thể của $a$.],
  type: "essay",
  sol: [
    Áp dụng phương pháp đồ thị $v(t)$ hình thang cân (Ví dụ 1 với $a_1 = a_2 = a$):
    $ T = frac(S, v_max) + frac(v_max, a). $
    Ta có $S / v_max = 1500 / 20 = 75 thin "s" < 100 thin "s"$, suy ra:
    $ frac(v_max, a_min) = 100 - 75 = 25 thin "s" quad arrow.r.double quad a_min = frac(20, 25) = "0,8" thin "m/s"^2. $
    Kiểm tra điều kiện hình thang: $S_0 = v_max^2 / a_min = 500 thin "m" < 1500 thin "m"$ (thỏa mãn).
  ],
)

// Bài 2
#vp-question(
  [Một người chèo thuyền vượt qua một con sông rộng $d$, nước chảy với vận tốc không đổi $u$. Tốc độ của thuyền đối với nước là $v$ với $v < u$. Hỏi người đó phải hướng mũi thuyền hợp với bờ ngược dòng một góc $theta$ bằng bao nhiêu để độ dạt xuôi dòng $x$ khi sang tới bờ bên kia là nhỏ nhất? Tìm độ dạt nhỏ nhất $x_min$ đó.],
  type: "essay",
  sol: [
    Sử dụng vòng tròn vận tốc như Hình 2: đầu mút vectơ $bold(v)_b = bold(u) + bold(v)$ nằm trên đường tròn bán kính $v$ quanh đầu mút $bold(u)$. Độ dạt $x = d tan gamma$ nhỏ nhất khi $bold(v)_b$ tiếp tuyến với đường tròn ($bold(v) perp bold(v)_b$).

    Trong tam giác vuông $O T C$:
    $ cos theta = frac(v, u) quad arrow.r.double quad theta = arccos(frac(v, u)), $
    và $tan gamma_min = v_b / v = sqrt(u^2 - v^2) / v$, suy ra:
    $ x_min = d frac(sqrt(u^2 - v^2), v). $
  ],
)

// Bài 3
#vp-question(
  [Từ một điểm trên mặt đất nằm ngang, người ta muốn ném một hòn đá vượt qua một bức tường thẳng đứng cao $h$ đặt cách vị trí ném một khoảng nằm ngang $d$ (bỏ qua sức cản không khí). Tìm tốc độ ném ban đầu nhỏ nhất $v_min$ và góc ném $alpha$ (so với phương ngang) tương ứng.],
  type: "essay",
  sol: [
    Điều kiện để đỉnh tường $(d, h)$ nằm trong vùng bao của parabol an toàn là:
    $ h <= frac(v_0^2, 2 g) - frac(g d^2, 2 v_0^2) quad arrow.l.r.double quad (v_0^2)^2 - 2 g h v_0^2 - g^2 d^2 >= 0. $
    Giải theo $v_0^2 > 0$:
    $ v_min = sqrt(g (h + sqrt(h^2 + d^2))). $
    Coi đoạn thẳng nối điểm ném và đỉnh tường là mặt phẳng nghiêng góc $beta$ với $tan beta = h / d$. Theo Ví dụ 3, góc ném tối ưu thỏa mãn:
    $ alpha = 45 degree + frac(beta, 2) quad arrow.r.double quad tan alpha = frac(h + sqrt(h^2 + d^2), d). $
  ],
)

// Bài 4
#vp-question(
  [Một quả bóng nhỏ được thả rơi tự do từ độ cao $h$ xuống một mặt phẳng nghiêng dài hợp với phương ngang một góc $alpha$. Va chạm giữa quả bóng và mặt nghiêng là hoàn toàn đàn hồi.
    a) Tìm khoảng cách $L_1$ dọc theo mặt nghiêng giữa điểm chạm thứ nhất và điểm chạm thứ hai.
    b) Chứng minh tỉ số các khoảng cách dọc mặt nghiêng giữa các lần chạm liên tiếp là $L_1 : L_2 : L_3 : dots = 1 : 2 : 3 : dots$
    #align(center, hinh-bong-nay-mat-nghieng())
  ],
  type: "essay",
  sol: [
    a) Tốc độ ngay trước va chạm 1 là $v_0 = sqrt(2 g h)$. Chọn trục $O x$ dọc mặt nghiêng hướng xuống, $O y$ vuông góc mặt nghiêng hướng lên: $v_(0 x) = v_0 sin alpha$, $v_(0 y) = v_0 cos alpha$, $a_x = g sin alpha$, $a_y = -g cos alpha$.

    Thời gian bay giữa hai lần chạm: $T = 2 v_(0 y) / |a_y| = 2 v_0 / g$. Khoảng cách nhịp đầu:
    $ L_1 = v_(0 x) T + frac(1, 2) a_x T^2 = v_0 sin alpha dot frac(2 v_0, g) + frac(1, 2) g sin alpha dot frac(4 v_0^2, g^2) = frac(4 v_0^2 sin alpha, g) = 8 h sin alpha. $

    b) Do va chạm đàn hồi, sau mỗi lần nảy $v_y$ đổi dấu giữ nguyên độ lớn $v_0 cos alpha$, nên mọi nhịp bay có cùng thời gian $T = 2 v_0 / g$. Dọc $O x$, bóng nhanh dần đều liên tục với đầu nhịp thứ $n$ có $v_(n x) = (2 n - 1) v_0 sin alpha$:
    $ L_n = v_(n x) T + frac(1, 2) a_x T^2 = 8 n h sin alpha = n L_1 quad arrow.r.double quad L_1 : L_2 : L_3 : dots = 1 : 2 : 3 : dots $
  ],
)

// Bài 5
#vp-question(
  [Một chiếc thuyền được kéo vào bờ bằng một sợi dây không dãn vắt qua một ròng rọc nhỏ đặt cố định tại mép cầu tàu cao hơn mũi thuyền một đoạn $h$. Đầu kia của dây được kéo với tốc độ không đổi $u$. Tại thời điểm dây hợp với mặt nước góc $theta$, hãy tìm tốc độ $v$ và độ lớn gia tốc $a$ của thuyền.
    #align(center, hinh-keo-thuyen())
  ],
  type: "essay",
  sol: [
    Gọi $x$ là khoảng cách ngang từ mũi thuyền tới chân cầu tàu và $l = sqrt(x^2 + h^2)$ là độ dài dây ($dot(l) = -u$, $dot.double(l) = 0$).
    - Đạo hàm bậc nhất $l^2 = x^2 + h^2$: $l dot(l) = x dot(x) arrow.r.double dot(x) = -frac(u, cos theta)$, nên $v = frac(u, cos theta)$.
    - Đạo hàm bậc hai: $dot(l)^2 + l dot.double(l) = dot(x)^2 + x dot.double(x) arrow.r.double u^2 = frac(u^2, cos^2 theta) + x dot.double(x)$, suy ra $x dot.double(x) = -u^2 tan^2 theta$. Thay $x = frac(h, tan theta)$:
      $ dot.double(x) = -frac(u^2, h) tan^3 theta quad arrow.r.double quad a = frac(u^2, h) tan^3 theta $
      (thuyền chuyển động nhanh dần về phía bờ).
  ],
)

// Bài 6
#vp-question(
  [Một ống chỉ có bán kính lõi trong là $r$ và bán kính vành ngoài là $R$ ($r < R$) nằm trên mặt bàn ngang. Sợi chỉ quấn quanh lõi trong được kéo ra từ phía dưới lõi theo phương hợp với mặt bàn một góc $alpha$ (hướng lên trên và sang phải) với tốc độ $u$. Giả sử ống chỉ lăn không trượt trên mặt bàn. Tìm vận tốc $v_O$ (độ lớn và chiều theo góc $alpha$) của trục ống chỉ.
    #align(center, hinh-ong-chi())
  ],
  type: "essay",
  sol: [
    Điểm tiếp xúc $I$ là tâm quay tức thời của ống chỉ. Quy ước chiều dương sang phải ($v_O = omega R$). Khoảng cách đại số từ $I$ đến đường thẳng chứa sợi chỉ là $d = R cos alpha - r$.

    Hình chiếu vận tốc điểm tách dây $A$ dọc theo sợi chỉ bằng $omega d$, và phải bằng $u$ do dây không dãn:
    $ omega (R cos alpha - r) = u quad arrow.r.double quad v_O = omega R = frac(u R, R cos alpha - r). $
    - Nếu $cos alpha > r / R$: $v_O > 0$, ống chỉ lăn sang phải (về phía kéo dây).
    - Nếu $cos alpha < r / R$: $v_O < 0$, ống chỉ lăn sang trái với $|v_O| = u R / (r - R cos alpha)$.
    - Nếu $cos alpha = r / R$: sợi chỉ đi qua tâm quay tức thời $I$, không thể lăn không trượt với $u != 0$.
  ],
)

// Bài 7
#vp-question(
  [Ba chất điểm đặt tại ba đỉnh của một tam giác đều cạnh $a$. Chúng bắt đầu chuyển động đồng thời với cùng tốc độ không đổi $v$ sao cho chất điểm 1 luôn hướng về 2, 2 luôn hướng về 3 và 3 luôn hướng về 1.
    a) Tìm thời gian $T$ đến khi chúng gặp nhau và quãng đường mỗi chất điểm đi được.
    b) Tìm bán kính cong $R$ của quỹ đạo mỗi chất điểm khi khoảng cách giữa chúng bằng $r$.
    #align(center, hinh-tam-giac-duoi-bat())
  ],
  type: "essay",
  sol: [
    a) Do đối xứng quay $120 degree$, ba chất điểm luôn lập thành tam giác đều cạnh $r(t)$ thu nhỏ và xoay quanh tâm $O$. Tốc độ thu hẹp cạnh là $-frac(d r, d t) = v + v cos 60 degree = frac(3, 2) v$, suy ra:
    $ T = frac(2 a, 3 v), quad S = v T = frac(2 a, 3). $

    b) Tốc độ quay của hướng vectơ $bold(v)_1$ bằng đúng tốc độ góc quay của cạnh $1 2$. Thành phần vận tốc vuông góc cạnh $1 2$ của vật 1 bằng $0$, của vật 2 là $v_perp = v sin 60 degree = frac(sqrt(3), 2) v$, nên:
    $ omega = frac(v_perp, r) = frac(sqrt(3) v, 2 r) quad arrow.r.double quad a_n = v omega = frac(sqrt(3) v^2, 2 r) quad arrow.r.double quad R = frac(v^2, a_n) = frac(2 r, sqrt(3)). $
  ],
)

// Bài 8
#vp-question(
  [Một vật được ném xiên từ mặt đất với vận tốc ban đầu $v_0$ hợp với phương ngang một góc $alpha$ (bỏ qua sức cản không khí).
    a) Tìm bán kính cong $R$ của quỹ đạo tại điểm ném và tại điểm cao nhất.
    b) Tìm biểu thức bán kính cong $R(t)$ tại thời điểm $t$ bất kỳ và tính $frac(d v, d t)$ ngay tại điểm ném.],
  type: "essay",
  sol: [
    a) Tại điểm ném, $a_(n 0) = g cos alpha arrow.r.double R_0 = frac(v_0^2, g cos alpha)$. Tại đỉnh cao nhất, $v_1 = v_0 cos alpha$ và $a_(n 1) = g$, nên $R_("đỉnh") = frac(v_0^2 cos^2 alpha, g)$.

    b) Tại thời điểm $t$: $v(t) = sqrt(v_0^2 - 2 g v_0 t sin alpha + g^2 t^2)$ và $cos theta = v_x / v = (v_0 cos alpha) / v$. Suy ra $a_n (t) = g cos theta = frac(g v_0 cos alpha, v(t))$ và:
    $ R(t) = frac(v(t)^2, a_n (t)) = frac(v(t)^3, g v_0 cos alpha) = frac((v_0^2 - 2 g v_0 t sin alpha + g^2 t^2)^(3 slash 2), g v_0 cos alpha). $
    Tại thời điểm ném, $lr(frac(d v, d t)|)_(t = 0) = a_(t 0) = -g sin alpha$.
  ],
)

// Bài 9 (MỚI — Trọng trường hiệu dụng / Gió ngang)
#vp-question(
  [Một vật được ném từ mặt đất nằm ngang với tốc độ ban đầu $v_0$. Gió thổi đều theo phương ngang (trong cùng mặt phẳng ném) truyền cho vật gia tốc không đổi $a_0$ theo chiều gió. Bằng phương pháp trọng trường hiệu dụng, hãy tìm tầm xa cực đại $L_max$ và góc ném tối ưu (so với phương ngang) trong hai trường hợp:
    a) Ném xuôi theo chiều gió;
    b) Ném ngược chiều gió.],
  type: "essay",
  sol: [
    Gia tốc toàn phần của vật là $bold(g)_("hd") = bold(g) + bold(a)_0$, có độ lớn $g_("hd") = sqrt(g^2 + a_0^2)$ và hợp với phương thẳng đứng hướng xuống góc $beta$ về phía chiều gió với $tan beta = a_0 / g$, $sin beta = a_0 / sqrt(g^2 + a_0^2)$.

    a) *Ném xuôi chiều gió:* So với mặt phẳng vuông góc $bold(g)_("hd")$, mặt đất ngang tương đương một mặt phẳng nghiêng *đi xuống* góc $beta$. Áp dụng công thức Ví dụ 3 (thay $g -> g_("hd")$ và $beta -> -beta$):
    $ L_max^((+)) = frac(v_0^2, g_("hd") (1 - sin beta)) = frac(v_0^2, sqrt(g^2 + a_0^2) - a_0) = frac(v_0^2 (sqrt(g^2 + a_0^2) + a_0), g^2). $
    Hướng ném tối ưu là đường phân giác giữa hướng ném ngang và hướng $-bold(g)_("hd")$ (hợp với hướng ném ngang góc $90 degree + beta$), do đó:
    $ alpha_+ = 45 degree + frac(beta, 2) = 45 degree + frac(1, 2) arctan(frac(a_0, g)). $

    b) *Ném ngược chiều gió:* Mặt đất tương đương mặt phẳng nghiêng *đi lên* góc $beta$ (thay $a_0 -> -a_0$):
    $ L_max^((-)) = frac(v_0^2, g_("hd") (1 + sin beta)) = frac(v_0^2 (sqrt(g^2 + a_0^2) - a_0), g^2), quad alpha_- = 45 degree - frac(1, 2) arctan(frac(a_0, g)) $
    (tính so với phương ngang hướng ngược chiều gió).
  ],
)

// Bài 10 (MỚI — Thanh cứng trượt trên trụ cố định)
#vp-question(
  [Một thanh cứng mảnh dài tựa một đầu $A$ trên sàn nằm ngang, thân thanh luôn tiếp xúc với một hình trụ cố định bán kính $R$ nằm ngang trên sàn. Đầu $A$ được đẩy tiến về phía trụ với tốc độ không đổi $v_0$. Tại thời điểm thanh hợp với sàn một góc $theta$:
    a) Tìm tốc độ góc $omega$ của thanh.
    b) Tìm tốc độ dịch chuyển $v_T$ của tiếp điểm $T$ dọc theo bề mặt hình trụ và tốc độ trượt tương đối của thanh đối với mặt trụ tại $T$.
    #align(center, hinh-thanh-truot-tru())
  ],
  type: "essay",
  sol: [
    a) Gọi $H$ là điểm tiếp xúc giữa trụ và sàn. Vì $A H$ và $A T$ là hai tiếp tuyến kẻ từ $A$ tới đường tròn $(O, R)$ nên $O A$ là phân giác của góc $angle H A T = theta$, suy ra:
    $ x = A H = A T = R cot(frac(theta, 2)). $
    Lấy đạo hàm theo thời gian (với $dot(x) = -v_0$):
    $ -v_0 = dot(x) = -frac(R, 2 sin^2(theta / 2)) dot(theta) quad arrow.r.double quad omega = dot(theta) = frac(2 v_0, R) sin^2(frac(theta, 2)) = frac(v_0, R) (1 - cos theta). $
    (*Cách kiểm tra bằng hình chiếu vận tốc:* Điểm thuộc thanh tại $T$ không có vận tốc vuông góc với thanh, còn đầu $A$ có $v_(A perp) = v_0 sin theta$, nên $omega = v_(A perp) / A T = (v_0 sin theta) / (R cot(theta / 2)) = frac(2 v_0, R) sin^2(theta / 2)$).

    b) Khi thanh quay góc $d theta$, bán kính $O T$ vuông góc thanh cũng quay góc $d theta$, nên tiếp điểm $T$ dịch chuyển dọc chu vi trụ với tốc độ:
    $ v_T = R dot(theta) = 2 v_0 sin^2(frac(theta, 2)) = v_0 (1 - cos theta). $
    Điểm thuộc thanh tại $T$ có thành phần vận tốc dọc theo thanh bằng hình chiếu vận tốc của $A$ lên thanh, đó cũng là tốc độ trượt tương đối giữa thanh và mặt trụ: $v_("trượt") = v_0 cos theta$.
  ],
)

// Bài 11 (MỚI — Máng trượt nhanh nhất đến vòng tròn cố định)
#vp-question(
  [Trong mặt phẳng thẳng đứng cho một vòng tròn cố định tâm $O$ bán kính $R$ và một điểm $A$ nằm cùng độ cao với tâm $O$, cách tâm $O$ một khoảng $d > R$. Cần bắc một máng thẳng nhẵn từ $A$ đến một điểm $B$ trên vòng tròn sao cho thời gian vật trượt không ma sát từ trạng thái nghỉ tại $A$ tới $B$ là ngắn nhất. Tìm góc nghiêng $alpha$ của máng (so với phương ngang) và thời gian ngắn nhất $t_min$.
    #align(center, hinh-mang-truot-vong-tron-de())
  ],
  type: "essay",
  sol: [
    Áp dụng định lý dây cung đẳng thời: dựng đường tròn phụ tâm $O_1$ bán kính $r$ có đỉnh cao nhất tại $A$ ($O_1$ nằm thẳng đứng dưới $A$ đoạn $r$) và tiếp xúc ngoài với vòng tròn $(O, R)$ tại tiếp điểm $B$.
    #align(center, hinh-mang-truot-vong-tron-giai())

    Điều kiện tiếp xúc ngoài $O_1 O = r + R$ trong tam giác vuông $O_1 A O$ cho:
    $ d^2 + r^2 = (r + R)^2 = r^2 + 2 R r + R^2 quad arrow.r.double quad r = frac(d^2 - R^2, 2 R). $
    Thời gian trượt ngắn nhất dọc theo dây cung $A B$ là:
    $ t_min = 2 sqrt(frac(r, g)) = sqrt(frac(2 (d^2 - R^2), g R)). $
    *Tìm góc nghiêng $alpha$:* Trong tam giác vuông $O_1 A O$, góc $phi = angle A O_1 O$ thỏa mãn $tan phi = d / r = frac(2 R d, d^2 - R^2)$. Mặt khác, tam giác $O_1 A B$ cân tại $O_1$ ($O_1 A = O_1 B = r$) nên $angle O_1 A B = 90 degree - phi / 2$, suy ra góc nghiêng của máng $A B$ so với phương ngang $A O$ là $alpha = phi / 2$. Từ công thức nhân đôi:
    $ tan(2 alpha) = frac(2 (R / d), 1 - (R / d)^2) quad arrow.r.double quad tan alpha = frac(R, d). $
    (Nhận xét hình học thú vị: đường thẳng kéo dài của máng $A B$ luôn đi qua *đáy thấp nhất* $C$ của vòng tròn cố định!).
  ],
)

// Bài 12 (MỚI — Ném có lực cản tuyến tính: Độ cao cực đại & Bán kính cong)
#vp-question(
  [Một chất điểm chuyển động trong trọng trường đều $bold(g)$ và chịu lực cản không khí tỉ lệ bậc nhất với vận tốc sao cho $bold(a) = bold(g) - k bold(v)$ ($k > 0$).
    a) Nếu ném vật từ mặt đất với tốc độ $v_0$ hợp phương ngang góc $alpha$, tìm độ cao cực đại $H$ mà vật đạt được.
    b) Nếu ném vật theo phương ngang từ đỉnh tháp rất cao với tốc độ $v_0$, tìm bán kính cong $R$ của quỹ đạo tại thời điểm vectơ vận tốc hợp với phương ngang một góc $45 degree$.],
  type: "essay",
  sol: [
    a) Theo phương thẳng đứng hướng lên: $v_y frac(d v_y, d y) = -(g + k v_y)$, tách biến và tích phân từ $v_y = v_0 sin alpha$ đến $v_y = 0$:
    $ H = integral_0^(v_0 sin alpha) frac(v_y thin d v_y, g + k v_y) = frac(1, k) integral_0^(v_0 sin alpha) (1 - frac(g, g + k v_y)) d v_y = frac(v_0 sin alpha, k) - frac(g, k^2) ln(1 + frac(k v_0 sin alpha, g)). $
    (Kiểm tra giới hạn $k -> 0$: khai triển $ln(1 + u) approx u - u^2 / 2$ thu lại đúng $H = frac(v_0^2 sin^2 alpha, 2 g)$).

    b) Khi ném ngang ($v_(0 x) = v_0, v_(0 y) = 0$), từ phương trình hodograph ở Ví dụ 6 ta có:
    $ v_x (t) = v_0 e^(-k t), quad v_y (t) = -frac(g, k) (1 - e^(-k t)). $
    Tại thời điểm vectơ vận tốc nghiêng $45 degree$ xuống dưới ($|v_y| = v_x$):
    $ frac(g, k) (1 - e^(-k t)) = v_0 e^(-k t) quad arrow.r.double quad e^(-k t) = frac(g, g + k v_0). $
    Khi đó $v_x = frac(g v_0, g + k v_0)$ và tốc độ toàn phần là $v = sqrt(2) v_x = frac(sqrt(2) g v_0, g + k v_0)$.

    *Mẹo tính gia tốc pháp tuyến:* Do thành phần gia tốc cản $-k bold(v)$ luôn ngược chiều $bold(v)$, nó chỉ đóng góp vào gia tốc tiếp tuyến $a_t$ mà *không* đóng góp vào gia tốc pháp tuyến $a_n$. Do đó $a_n = g cos 45 degree = g / sqrt(2)$, suy ra:
    $ R = frac(v^2, a_n) = frac(2 g^2 v_0^2, (g + k v_0)^2) dot frac(sqrt(2), g) = frac(2 sqrt(2) thin g v_0^2, (g + k v_0)^2). $
  ],
)

// Bài 13 (MỚI — Vận tốc giao điểm hai đường tròn chuyển động)
#vp-question(
  [Hai vòng tròn có cùng bán kính $R$ nằm trong cùng một mặt phẳng. Vòng tròn 1 cố định, còn tâm của vòng tròn 2 chuyển động thẳng đều với vận tốc $v$ dọc theo đường thẳng đi qua tâm vòng tròn 1. Tại thời điểm khoảng cách giữa hai tâm bằng $d$ ($0 < d < 2 R$), tìm tốc độ di chuyển $v_M$ của một giao điểm $M$ giữa hai vòng tròn.],
  type: "essay",
  sol: [
    *Cách 1 (Giải tích trực tiếp):* Chọn $O_1(0, 0)$ và $O_2(d, 0)$ với $dot(d) = v$. Do đối xứng, giao điểm $M$ có tọa độ:
    $ x_M = frac(d, 2), quad y_M = sqrt(R^2 - frac(d^2, 4)). $
    Lấy đạo hàm theo thời gian: $v_(M x) = v / 2$ và $v_(M y) = -frac(d v, 4 sqrt(R^2 - d^2 / 4))$. Suy ra tốc độ của $M$:
    $ v_M = sqrt(v_(M x)^2 + v_(M y)^2) = frac(v, 2) sqrt(1 + frac(d^2 / 4, R^2 - d^2 / 4)) = frac(v R, sqrt(4 R^2 - d^2)). $

    *Cách 2 (Mẹo hình chiếu vận tốc):* Gọi $alpha = angle M O_1 O_2$ với $cos alpha = d / (2 R)$ và $sin alpha = sqrt(4 R^2 - d^2) / (2 R)$. Do vòng tròn 1 cố định, $bold(v)_M$ tiếp tuyến với vòng tròn 1 ($bold(v)_M perp O_1 M$). Trong hệ quy chiếu gắn với vòng tròn 2, $bold(v)_M - bold(v)$ tiếp tuyến với vòng tròn 2 ($(bold(v)_M - bold(v)) perp O_2 M$). Chiếu lên bán kính $O_2 M$ cho $v_M sin(2 alpha) = v cos alpha$, suy ra ngay:
    $ v_M = frac(v, 2 sin alpha) = frac(v R, sqrt(4 R^2 - d^2)). $
  ],
)

// Bài 14 (MỚI — Khúc xạ Snell cơ học & Biên giới vùng tới được)
#vp-question(
  [Một sa mạc rộng lớn nằm kề một con đường cao tốc thẳng tắp. Một xe địa hình có thể chạy trên đường cao tốc với tốc độ tối đa $v_1$ và chạy trên sa mạc với tốc độ tối đa $v_2$ ($v_1 > v_2$). Xe xuất phát từ điểm $A$ trên cao tốc và cần đến điểm $B$ trong sa mạc cách cao tốc khoảng $h$; hình chiếu $H$ của $B$ trên cao tốc cách $A$ một đoạn $L$.
    a) Tìm thời gian ngắn nhất $T_min$ để xe đi từ $A$ đến $B$ (biện luận theo $L$).
    b) Trong một khoảng thời gian $T$ cho trước, hãy mô tả hình dạng biên giới của vùng sa mạc mà xe có thể đi tới được.],
  type: "essay",
  sol: [
    a) Theo định luật khúc xạ Snell cơ học (Ví dụ 5), góc rẽ tối ưu từ cao tốc vào sa mạc (so với pháp tuyến đường) thỏa mãn $sin theta_0 = v_2 / v_1$, ứng với đoạn cách $H$ là $x_0 = h tan theta_0 = frac(h v_2, sqrt(v_1^2 - v_2^2))$.
    - Nếu $L >= frac(h v_2, sqrt(v_1^2 - v_2^2))$: xe chạy trên cao tốc đoạn $L - x_0$ rồi rẽ vào sa mạc đi thẳng tới $B$. Thời gian ngắn nhất:
      $ T_min = frac(L, v_1) + frac(h sqrt(v_1^2 - v_2^2), v_1 v_2). $
    - Nếu $L < frac(h v_2, sqrt(v_1^2 - v_2^2))$: xe rẽ ngay từ $A$ đi thẳng qua sa mạc tới $B$, với $T_min = frac(sqrt(L^2 + h^2), v_2)$.

    b) Từ mỗi điểm cách $A$ đoạn $x in [0, v_1 T]$ trên cao tốc, trong thời gian còn lại $T - x / v_1$ xe phủ được hình tròn bán kính $v_2 (T - x / v_1)$. Đường bao của họ đường tròn đồng dạng này là hai đoạn thẳng tiếp tuyến xuất phát từ hai điểm $(plus.minus v_1 T, 0)$ trên cao tốc, hợp với cao tốc góc $arcsin(v_2 / v_1)$ và tiếp xúc với đường tròn tâm $A$ bán kính $v_2 T$ (hình dạng tương tự nón Mach).
  ],
)

// Bài 15 (MỚI — Hệ tọa độ cực & Hạt trượt trên thanh quay đều)
#vp-question(
  [Một thanh cứng thẳng nằm ngang quay đều quanh một đầu cố định $O$ trong mặt phẳng ngang với tốc độ góc không đổi $omega$. Một hạt cườm nhỏ trượt không ma sát dọc theo thanh sao cho phương trình chuyển động dọc bán kính là $dot.double(r) = omega^2 r$. Tại thời điểm ban đầu $t = 0$, hạt nằm cách $O$ một đoạn $r_0$ và có vận tốc dọc thanh bằng $0$.
    a) Tìm quy luật $r(t)$ và tốc độ dọc thanh $dot(r)$ theo $r$.
    b) Tìm độ lớn vận tốc $v$, gia tốc toàn phần $a$ và bán kính cong $R$ của quỹ đạo hạt trong hệ quy chiếu phòng thí nghiệm theo khoảng cách $r$.],
  type: "essay",
  sol: [
    a) Phương trình $dot.double(r) - omega^2 r = 0$ có nghiệm tổng quát $r(t) = C_1 e^(omega t) + C_2 e^(-omega t)$. Với điều kiện đầu $r(0) = r_0$ và $dot(r)(0) = 0$, ta được $C_1 = C_2 = r_0 / 2$:
    $ r(t) = r_0 cosh(omega t) = frac(r_0, 2) (e^(omega t) + e^(-omega t)). $
    Lấy đạo hàm: $dot(r) = omega r_0 sinh(omega t) = omega sqrt(r^2 - r_0^2)$ (vì $cosh^2 - sinh^2 = 1$).

    b) Trong hệ tọa độ cực $(r, phi)$ với $dot(phi) = omega$ và $dot.double(phi) = 0$:
    - Các thành phần vận tốc: $v_r = dot(r) = omega sqrt(r^2 - r_0^2)$ và $v_phi = r omega$. Tốc độ toàn phần:
      $ v = sqrt(v_r^2 + v_phi^2) = omega sqrt(2 r^2 - r_0^2). $
    - Các thành phần gia tốc:
      $ a_r = dot.double(r) - r omega^2 = omega^2 r - r omega^2 = 0, quad a_phi = r dot.double(phi) + 2 dot(r) omega = 2 omega^2 sqrt(r^2 - r_0^2). $
      Suy ra gia tốc toàn phần chỉ có thành phần vuông góc thanh: $a = a_phi = 2 omega^2 sqrt(r^2 - r_0^2)$.
    - Gia tốc pháp tuyến bằng độ lớn tích có hướng chia tốc độ:
      $ a_n = frac(|v_r a_phi - v_phi a_r|, v) = frac(v_r a_phi, v) = frac(2 omega^2 (r^2 - r_0^2), sqrt(2 r^2 - r_0^2)). $
      Do đó bán kính cong của quỹ đạo tại khoảng cách $r$ là:
      $ R(r) = frac(v^2, a_n) = frac((2 r^2 - r_0^2)^(3 slash 2), 2 (r^2 - r_0^2)). $
      (*Kiểm tra:* Tại $r -> r_0^+$, $R -> +infinity$; khi $r >> r_0$, $R approx sqrt(2) r$, đúng với xoắn ốc logarit nghiêng $45 degree$).
  ],
)

// In lời giải chi tiết phần Bài tập vận dụng xuống cuối tài liệu
#if hien-loi-giai [
  #pagebreak()
  #vp-print-solutions(title: "HƯỚNG DẪN GIẢI BÀI TẬP VẬN DỤNG")
]
