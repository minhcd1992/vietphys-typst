#import "../../vietphys.typ": *

// Chuyển đổi hiển thị lời giải phần Bài tập vận dụng:
// typst compile --root . du-an/tai-lieu-hsg/dong-hoc.typ                         (mặc định: có lời giải)
// typst compile --root . --input loi-giai=khong du-an/tai-lieu-hsg/dong-hoc.typ (bản đề bài cho học sinh)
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

// Hiển thị tích phân và phân thức trong dòng ở dạng đầy đủ chiều cao (display style).
// Với font Times New Roman, Typst không tính phần phân số nhô ra khi xếp dòng nên các dòng
// liền nhau dễ chồng lên nhau: bọc các công thức "cao" (phân số, tích phân, giới hạn, tổng)
// trong hộp có đệm trên – dưới; công thức thấp giữ nguyên để không giãn dòng thừa.
#show math.equation.where(block: false): it => {
  let r = repr(it.body)
  if r.contains("frac") or r.contains("integral") or r.contains("lim") or r.contains("sum") or r.contains("binom") {
    box(inset: (y: 0.22em), math.display(it))
  } else {
    math.display(it)
  }
}

// Tiêu đề cấp 3 (mục con trong mỗi phần) nhỏ và trầm hơn tiêu đề cấp 2
#show heading.where(level: 3): it => block(above: 1.15em, below: 0.65em, sticky: true)[
  #text(font: "Arial", size: 0.97em, weight: "bold", fill: rgb("#334155"))[#it.body]
]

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
// HỘP TRÌNH BÀY SƯ PHẠM (dùng chung cho toàn tài liệu)
// ============================================================================
#let mau-chinh = rgb("#0f4c81")

// Hộp nhấn, ví dụ, tự luyện, nhãn cấp độ: dùng hàm của gói vietphys (vp-callout, vp-example, vp-practice, vp-level).

// ============================================================================
// HÌNH VẼ PHẦN A — NỀN TẢNG
// ============================================================================

// Hình A1: Quãng đường và độ dịch chuyển trên trục số
#let hinh-a-truc-so() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let mk(c) = head(c, size: 0.9)
  draw.line((-0.6, 0), (9.3, 0), stroke: 0.8pt + luma(30%), mark: mk(luma(30%)))
  tag((9.3, 0), $x thin ("m")$, pos: "east", gap: 0.06)
  for i in range(0, 9) {
    draw.line((i, -0.07), (i, 0.07), stroke: 0.6pt + luma(30%))
    tag((i, 0), [#i], pos: "south", gap: 0.12)
  }
  // Giai đoạn 1: A -> B
  draw.line((2, 0.55), (7, 0.55), stroke: 1.3pt + colors.blue, mark: mk(colors.blue))
  draw.content((3.05, 0.8), text(fill: colors.blue)[đi tới 5 m])
  // Giai đoạn 2: B -> C
  draw.line((7, 0.55), (7, 1.05), stroke: dashed)
  draw.line((7, 1.05), (4, 1.05), stroke: 1.3pt + colors.orange, mark: mk(colors.orange))
  draw.content((5.5, 1.32), text(fill: colors.orange)[quay lại 3 m])
  // Độ dịch chuyển A -> C
  draw.line((2, -0.5), (2, -0.9), stroke: dashed)
  draw.line((4, -0.5), (4, -0.9), stroke: dashed)
  draw.line((2, -0.8), (4, -0.8), stroke: 1.3pt + colors.red, mark: mk(colors.red))
  draw.content((4.2, -0.8), anchor: "west", text(fill: colors.red)[độ dịch chuyển $d = x_C - x_A = +2 thin "m"$])
  dot((2, 0), label: $A$, pos: "north-west")
  dot((7, 0), label: $B$, pos: "north-east")
  dot((4, 0), label: $C$, pos: "north-west")
  draw.content((4.3, -1.45), [Quãng đường $s = 5 + 3 = 8 thin "m"$, còn độ lớn độ dịch chuyển chỉ là $2 thin "m"$])
})

// Hình A2: (a) Chiếu vectơ; (b) Cộng vectơ; (c) Trừ vectơ
#let hinh-a-vecto() = vp-canvas(length: 0.8cm, text-size: 8.8pt, {
  import vp-draw: *
  // (a) Chiếu vectơ lên hai trục
  axes(origin: (0, 0), x: (0, 4.0), y: (0, 2.9), x-label: $x$, y-label: $y$, origin-label: $O$)
  let P = (3.0, 2.1)
  draw.line(P, (3.0, 0), stroke: dashed)
  draw.line(P, (0, 2.1), stroke: dashed)
  component((0, 0), (3.0, 0), label: $a_x = a cos alpha$, kind: "disp", pos: "south")
  component((0, 0), (0, 2.1), label: $a_y = a sin alpha$, kind: "disp", pos: "west")
  vector((0, 0), P, label: $bold(a)$, kind: "disp", pos: "north-east")
  arc-mark((0, 0), 0.8, 0deg, 35deg, label: $alpha$, label-gap: 0.22)
  draw.content((1.9, -1.0), [(a) Chiếu vectơ lên hai trục])

  // (b) Quy tắc tam giác
  let O2 = (5.9, 0.2)
  let A2 = add(O2, (2.2, 0.4))
  let B2 = add(A2, (0.6, 1.7))
  vector(O2, A2, label: $bold(a)$, kind: "vector", at: 0.5, side: -1)
  vector(A2, B2, label: $bold(b)$, kind: "vector", at: 0.5, side: -1)
  vector(O2, B2, label: $bold(c) = bold(a) + bold(b)$, color: colors.red, at: 0.45, side: 1)
  draw.content((7.0, -1.0), [(b) Cộng: nối đuôi nhau])

  // (c) Trừ vectơ chung gốc
  let O3 = (10.8, 0.2)
  let V1 = add(O3, (2.4, 0.5))
  let V2 = add(O3, (1.3, 2.0))
  velocity(O3, V1, label: $bold(v)_1$, at: 0.55, side: -1)
  velocity(O3, V2, label: $bold(v)_2$, at: 0.5, side: 1)
  vector(V1, V2, label: $Delta bold(v)$, color: colors.red, at: 0.5, side: -1)
  draw.content((12.0, -1.0), [(c) Trừ: chung gốc, nối ngọn])
})

// Hình A3: Đồ thị x – t của hai xe chuyển động ngược chiều gặp nhau
#let hinh-a-gap-nhau() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  axes(origin: (0, 0), x: (0, 5.6), y: (0, 3.7), x-label: $t$, y-label: $x$, origin-label: $O$)
  draw.line((0, 0), (4.8, 3.36), stroke: 1.4pt + colors.blue)
  draw.line((0, 3.0), (4.8, 0.6), stroke: 1.4pt + colors.red)
  let G = (2.5, 1.75)
  draw.line(G, (2.5, 0), stroke: dashed)
  draw.line(G, (0, 1.75), stroke: dashed)
  tag((2.5, 0), $t_g$, pos: "south", gap: 0.12)
  tag((0, 1.75), $x_g$, pos: "west", gap: 0.12)
  tag((0, 3.0), $L$, pos: "west", gap: 0.12)
  dot(G, label: [$G$ (gặp nhau)], pos: "north", fill: colors.purple)
  draw.content((4.85, 3.36), anchor: "west", text(fill: colors.blue)[xe A: $x_A = v_A t$])
  draw.content((4.85, 0.6), anchor: "west", text(fill: colors.red)[xe B: $x_B = L - v_B t$])
})

// Hình A4: Đồ thị v – t có đổi chiều: diện tích mang dấu
#let hinh-a-vt-dien-tich() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  axes(origin: (0, 0), x: (0, 5.6), y: (-1.9, 2.8), x-label: $t$, y-label: $v$, origin-label: $O$)
  let t-d = 2.75
  draw.line((0, 0), (0, 2.2), (t-d, 0), close: true, fill: rgb(37, 99, 235, 18%), stroke: none)
  draw.line((t-d, 0), (4.6, 0), (4.6, -1.48), close: true, fill: rgb(220, 38, 38, 16%), stroke: none)
  draw.line((0, 2.2), (4.6, -1.48), stroke: 1.4pt + colors.slate)
  draw.line((4.6, 0), (4.6, -1.48), stroke: dashed)
  tag((0, 2.2), $v_0$, pos: "west", gap: 0.12)
  tag((4.6, 0), $t_1$, pos: "north", gap: 0.12)
  dot((t-d, 0), label: [$t_đ$ (đổi chiều)], pos: "south-west")
  draw.content((0.8, 0.6), text(fill: colors.blue)[$S_1 > 0$])
  draw.content((3.95, -0.42), text(fill: colors.red)[$S_2 < 0$])
})

// Hình A5: Bộ ba đồ thị x – t, v – t, a – t của chuyển động nhanh dần đều
#let hinh-a-ba-do-thi() = vp-canvas(length: 0.78cm, text-size: 8.6pt, {
  import vp-draw: *
  // (a) x – t
  axes(origin: (0, 0), x: (0, 3.8), y: (0, 3.0), x-label: $t$, y-label: $x$, origin-label: $O$)
  parametric(t => t, t => 0.2 + 0.15 * t * t + 0.2 * t, domain: (0, 3.3), samples: 40, stroke: 1.3pt + colors.blue)
  draw.line((1.0, 0.4), (3.1, 2.08), stroke: (paint: colors.red, thickness: 0.9pt, dash: "dashed"))
  dot((2.0, 1.2), fill: colors.red)
  draw.line((2.0, 1.2), (2.0, 0), stroke: dashed)
  tag((2.0, 0), $t_1$, pos: "south", gap: 0.1)
  draw.content((1.85, -0.95), [(a) Độ dốc tiếp tuyến $= v$])

  // (b) v – t
  let O2 = (5.0, 0)
  axes(origin: O2, x: (0, 3.8), y: (0, 3.0), x-label: $t$, y-label: $v$, origin-label: $O$)
  draw.line(add(O2, (0.8, 0)), add(O2, (0.8, 1.08)), add(O2, (2.6, 2.16)), add(O2, (2.6, 0)), close: true, fill: rgb(37, 99, 235, 18%), stroke: none)
  draw.line(add(O2, (0, 0.6)), add(O2, (3.3, 2.58)), stroke: 1.3pt + colors.blue)
  draw.content(add(O2, (1.7, 0.65)), text(fill: colors.blue)[$Delta x$])
  draw.content(add(O2, (1.85, -0.95)), [(b) Độ dốc $= a$, diện tích $= Delta x$])

  // (c) a – t
  let O3 = (10.0, 0)
  axes(origin: O3, x: (0, 3.8), y: (0, 3.0), x-label: $t$, y-label: $a$, origin-label: $O$)
  draw.rect(add(O3, (0.8, 0)), add(O3, (2.6, 1.2)), fill: rgb(147, 51, 234, 16%), stroke: none)
  draw.line(add(O3, (0, 1.2)), add(O3, (3.3, 1.2)), stroke: 1.3pt + colors.purple)
  draw.content(add(O3, (1.7, 0.6)), text(fill: colors.purple)[$Delta v$])
  draw.content(add(O3, (1.85, -0.95)), [(c) Diện tích $= Delta v$])
})

// Hình A6: Thuyền qua sông — (a) thời gian ngắn nhất; (b) đường đi ngắn nhất
#let hinh-a-qua-song() = vp-canvas(length: 0.9cm, text-size: 8.6pt, {
  import vp-draw: *
  for x0 in (0, 6.0) {
    draw.rect((x0, 0), (x0 + 4.6, 2.6), fill: rgb(224, 242, 254), stroke: none)
    draw.line((x0, 0), (x0 + 4.6, 0), stroke: 1.2pt + rgb("#78716c"))
    draw.line((x0, 2.6), (x0 + 4.6, 2.6), stroke: 1.2pt + rgb("#78716c"))
    draw.line((x0 + 3.5, 2.2), (x0 + 4.4, 2.2), stroke: 0.6pt + colors.slate, mark: head(colors.slate, size: 0.6))
    draw.content((x0 + 3.95, 1.95), text(size: 7.6pt, fill: colors.slate)[dòng nước])
  }
  // (a) Mũi thuyền vuông góc bờ
  let O = (0.7, 0)
  let V = (0.7, 1.4)
  let R = (1.7, 1.4)
  draw.line(O, (0.7 + 2.6 / 1.4, 2.6), stroke: (paint: colors.red, thickness: 0.8pt, dash: "dashed"))
  velocity(O, V, label: $bold(v)$, at: 0.5, side: 1)
  vector(V, R, label: $bold(u)$, color: colors.slate, width: 1.1pt, pos: "north")
  vector(O, R, label: $bold(v)_b$, color: colors.red, at: 0.62, side: -1)
  dot((0.7 + 2.6 / 1.4, 2.6), fill: colors.red)
  measure((0.7, 2.6), (0.7 + 2.6 / 1.4, 2.6), $x$, offset: 0.32)
  measure((0.22, 0), (0.22, 2.6), $d$)
  draw.content((2.3, -0.5), [(a) Mũi $perp$ bờ: thời gian ngắn nhất])

  // (b) Mũi chếch ngược dòng để đi thẳng sang
  let O2 = (8.6, 0)
  let V2 = (7.6, 1.249)
  let R2 = (8.6, 1.249)
  draw.line(O2, (8.6, 2.6), stroke: (paint: colors.red, thickness: 0.8pt, dash: "dashed"))
  velocity(O2, V2, label: $bold(v)$, at: 0.5, side: 1)
  vector(V2, R2, label: $bold(u)$, color: colors.slate, width: 1.1pt, pos: "north")
  vector(O2, R2, label: $bold(v)_b$, color: colors.red, at: 0.5, side: -1)
  arc-mark(O2, 0.5, 128.7deg, 180deg, label: $alpha$, label-gap: 0.2)
  draw.content((8.3, -0.5), [(b) Mũi chếch ngược dòng: đi thẳng sang])
})

// Hình A7: Ném xiên từ mặt đất
#let hinh-a-nem-xien() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let hh = 2.2
  let ll = 6.2
  axes(origin: (0, 0), x: (0, 7.6), y: (0, 3.2), x-label: $x$, y-label: $y$, origin-label: $O$)
  parametric(x => x, x => 4 * hh * x * (ll - x) / (ll * ll), domain: (0, ll), samples: 70, stroke: 1.4pt + colors.blue)
  let ang0 = calc.atan(4 * hh / ll)
  let V0 = polar(1.7, ang0)
  draw.line(V0, (V0.at(0), 0), stroke: dashed)
  draw.line(V0, (0, V0.at(1)), stroke: dashed)
  component((0, 0), (V0.at(0), 0), label: $v_0 cos alpha$, kind: "velocity", pos: "south")
  component((0, 0), (0, V0.at(1)), label: $v_0 sin alpha$, kind: "velocity", pos: "west")
  velocity((0, 0), V0, label: $bold(v)_0$, pos: "north-west")
  arc-mark((0, 0), 0.55, 0deg, ang0, label: $alpha$, label-gap: 0.2)
  // Đỉnh
  velocity((ll / 2, hh), (ll / 2 + 1.2, hh), label: $v_0 cos alpha$, pos: "north")
  draw.line((ll / 2, 0), (ll / 2, hh), stroke: dashed)
  measure((ll / 2, 0), (ll / 2, hh), $H$)
  // Gia tốc
  let yg = 4 * hh * 5.0 * (ll - 5.0) / (ll * ll)
  accel((5.0, yg), (5.0, yg - 0.75), label: $bold(g)$, pos: "east")
  // Chạm đất
  velocity((ll, 0), add((ll, 0), (calc.cos(-ang0), calc.sin(-ang0)), s: 1.2), label: $bold(v)$, pos: "east")
  measure((0, 0), (ll, 0), $L$, offset: -0.75)
})

// Hình A8: Ném ngang — mẹo tan(theta) = 2 tan(beta)
#let hinh-a-nem-ngang() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let hh = 2.8
  let ll = 4.4
  draw.rect((-0.7, 0), (0, hh), fill: rgb("#e7e5e4"), stroke: 0.8pt + rgb("#57534e"))
  ground((-1.3, 0), (6.0, 0))
  let O = (0, hh)
  let P = (ll, 0)
  let M = (ll / 2, hh)
  draw.line(O, (ll, hh), stroke: dashed)
  draw.line((ll, hh), P, stroke: dashed)
  parametric(x => x, x => hh - hh * (x / ll) * (x / ll), domain: (0, ll), samples: 60, stroke: 1.4pt + colors.blue)
  draw.line(O, P, stroke: (paint: colors.purple, thickness: 0.8pt, dash: "dashed"))
  draw.line(P, M, stroke: (paint: colors.red, thickness: 0.8pt, dash: "dashed"))
  velocity(O, (1.1, hh), label: $bold(v)_0$, pos: "south")
  let dir = (1, -2 * hh / ll)
  let len = calc.sqrt(1 + dir.at(1) * dir.at(1))
  velocity(P, add(P, (dir.at(0) / len, dir.at(1) / len), s: 1.1), label: $bold(v)$, pos: "east")
  arc-mark(O, 0.95, -32.47deg, 0deg, label: $beta$, label-gap: 0.2)
  arc-mark(P, 0.6, 128.16deg, 180deg, label: $theta$, label-gap: 0.2)
  dot(M, label: $M$, pos: "north", fill: colors.red)
  dot(P, label: $P$, pos: "south-west")
  measure(O, M, $L slash 2$, offset: 0.45)
  measure((-1.05, 0), (-1.05, hh), $h$)
  draw.content((1.55, 0.75), text(fill: colors.red)[$tan theta = 2 tan beta$])
})

// Hình A9: Chuyển động tròn — (a) đều; (b) tam giác Delta v; (c) không đều
#let hinh-a-tron() = vp-canvas(length: 0.85cm, text-size: 8.6pt, {
  import vp-draw: *
  // (a) Tròn đều
  let C = (1.8, 1.8)
  draw.circle(C, radius: 1.5, stroke: 0.9pt + colors.slate)
  let P = polar(1.5, 50deg, origin: C)
  draw.line(C, P, stroke: (paint: luma(45%), thickness: 0.6pt, dash: "dashed"))
  tag-segment(C, P, $R$, offset: -0.3)
  dot(C, label: $O$, pos: "south")
  velocity(P, add(P, (-calc.sin(50deg), calc.cos(50deg)), s: 1.2), label: $bold(v)$, pos: "north")
  accel(P, add(P, (-calc.cos(50deg), -calc.sin(50deg)), s: 0.85))
  draw.content((1.86, 2.72), text(fill: rgb(132, 51, 132))[$bold(a)_(h t)$])
  dot(P, label: $M$, pos: "north-east")
  draw.content((1.8, -0.15), [(a) Tròn đều: $bold(a)$ hướng tâm])

  // (b) Tam giác Delta v
  let Q = (6.9, 0.45)
  let V1 = polar(2.0, 100deg, origin: Q)
  let V2 = polar(2.0, 130deg, origin: Q)
  velocity(Q, V1, label: $bold(v)_1$, pos: "north-east")
  velocity(Q, V2, label: $bold(v)_2$, pos: "north-west")
  vector(V1, V2, label: $Delta bold(v)$, color: colors.red, at: 0.5, side: 1)
  arc-mark(Q, 0.7, 100deg, 130deg, label: $Delta phi$, label-gap: 0.25)
  draw.content((6.3, -0.15), [(b) $|Delta bold(v)| approx v Delta phi$])

  // (c) Tròn không đều
  let C3 = (10.6, 1.8)
  draw.circle(C3, radius: 1.5, stroke: 0.9pt + colors.slate)
  let P3 = polar(1.5, 50deg, origin: C3)
  let et = (-calc.sin(50deg), calc.cos(50deg))
  let en = (-calc.cos(50deg), -calc.sin(50deg))
  dot(C3, label: $O$, pos: "south")
  velocity(P3, add(P3, et, s: 1.25), label: $bold(v)$, pos: "north")
  // Vật đang chậm dần: a_t ngược chiều v
  let At = add(P3, et, s: -0.7)
  let An = add(P3, en, s: 0.9)
  let Aa = add(At, en, s: 0.9)
  component(P3, At, label: $bold(a)_t$, kind: "accel", at: 0.55, side: 1)
  component(P3, An, label: $bold(a)_n$, kind: "accel", at: 0.55, side: -1)
  draw.line(At, Aa, stroke: dashed)
  draw.line(An, Aa, stroke: dashed)
  accel(P3, Aa, label: $bold(a)$, pos: "south-west")
  draw.content((10.6, -0.15), [(c) Không đều: $bold(a) = bold(a)_t + bold(a)_n$])
})

// Hình A10: Truyền động — (a) dây curoa; (b) hai điểm trên cùng một vật quay
#let hinh-a-truyen-dong() = vp-canvas(length: 0.85cm, text-size: 8.6pt, {
  import vp-draw: *
  let C1 = (0, 0)
  let C2 = (4.2, 0)
  let r1 = 1.2
  let r2 = 0.6
  let sp = (r1 - r2) / 4.2
  let cp = calc.sqrt(1 - sp * sp)
  let T1 = add(C1, (sp, cp), s: r1)
  let T2 = add(C2, (sp, cp), s: r2)
  let B1 = add(C1, (sp, -cp), s: r1)
  let B2 = add(C2, (sp, -cp), s: r2)
  draw.circle(C1, radius: r1, fill: rgb(219, 234, 254), stroke: 1pt + colors.slate)
  draw.circle(C2, radius: r2, fill: rgb(219, 234, 254), stroke: 1pt + colors.slate)
  draw.circle(C1, radius: r1 + 0.05, stroke: 1.6pt + rgb("#78716c"))
  draw.circle(C2, radius: r2 + 0.05, stroke: 1.6pt + rgb("#78716c"))
  draw.line(add(T1, (sp, cp), s: 0.05), add(T2, (sp, cp), s: 0.05), stroke: 1.6pt + rgb("#78716c"))
  draw.line(add(B1, (sp, -cp), s: 0.05), add(B2, (sp, -cp), s: 0.05), stroke: 1.6pt + rgb("#78716c"))
  velocity(lerp(T1, T2, 0.35), lerp(T1, T2, 0.7), label: $bold(v)$, pos: "north")
  dot(C1, label: $omega_1, R_1$, pos: "south")
  dot(C2, label: $omega_2, R_2$, pos: "south")
  draw.content((2.1, -1.85), [(a) Dây curoa: $v = omega_1 R_1 = omega_2 R_2$])

  // (b) Hai điểm trên cùng vật quay
  let C3 = (8.6, 0)
  draw.circle(C3, radius: 1.3, fill: rgb(241, 245, 249), stroke: 1pt + colors.slate)
  draw.circle(C3, radius: 0.65, stroke: (paint: colors.slate, thickness: 0.6pt, dash: "dashed"))
  draw.line(C3, add(C3, (0, 1.3)), stroke: 0.7pt + luma(40%))
  dot(C3, label: $O$, pos: "south")
  dot(add(C3, (0, 1.3)), label: $A$, pos: "north-west")
  dot(add(C3, (0, 0.65)), label: $B$, pos: "west")
  velocity(add(C3, (0, 1.3)), add(C3, (1.3, 1.3)), label: $v_A$, pos: "east")
  velocity(add(C3, (0, 0.65)), add(C3, (0.65, 0.65)), label: $v_B$, pos: "east")
  draw.content((8.6, -1.85), [(b) Cùng vật quay: cùng $omega$, $v = omega r$])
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
    Từ nền tảng đến kì thi HSG quốc gia: chuyển động thẳng, ném, tròn, cộng vận tốc, \
    phương pháp đồ thị, hệ quy chiếu, hình học quỹ đạo, liên kết động học, hệ tọa độ cong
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
    Tài liệu được chia thành *bốn phần*, đọc lần lượt từ trên xuống. Mỗi mục có nhãn cấp độ: #vp-level(1) dành cho học sinh mới bắt đầu (lớp 10, thi tốt nghiệp, HSG cấp trường); #vp-level(2) dành cho HSG cấp tỉnh, Olympic 30/4, Duyên hải; #vp-level(3) dành cho đội tuyển thi HSG quốc gia.

    - *Phần A — Nền tảng:* công cụ toán, các khái niệm và tám dạng chuyển động cơ bản. Mỗi mục đều có lời giải thích "vì sao", công thức, mẹo, bẫy, ví dụ mẫu giải từng bước và bài tự luyện có đáp số.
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
  + Lộ trình gợi ý: tuần 1–2 làm Phần A; tuần 3–4 làm các trụ cột 1, 2, 6, 8 của Phần B cùng các ví dụ tương ứng; tuần 5–6 làm các trụ cột 3, 4, 5, 7 và Phần D.
]

// ============================================================================
// PHẦN A: NỀN TẢNG ĐỘNG HỌC
// ============================================================================
= PHẦN A. NỀN TẢNG ĐỘNG HỌC — HỌC TỪ CON SỐ 0

Động học (kinematics) trả lời câu hỏi: *vật chuyển động như thế nào?* — ở đâu, nhanh bao nhiêu, theo hướng nào, đi hết bao lâu — mà *chưa hỏi vì sao* vật chuyển động như vậy (câu hỏi "vì sao" thuộc về động lực học). Muốn mô tả chuyển động cho chính xác ta cần một ít công cụ toán học, vì thế Phần A bắt đầu từ đó.

== A0. Công cụ toán học dùng trong động học #vp-level(1)

=== 1. Đơn vị và cách đổi đơn vị

Trong hệ SI: độ dài đo bằng mét (m), thời gian đo bằng giây (s), vận tốc đo bằng m/s, gia tốc đo bằng m/s². Trước khi thay số, *luôn đổi mọi đại lượng về SI*.

$ 1 thin "km/h" = frac(1000 thin "m", 3600 thin "s") = frac(1, "3,6") thin "m/s" quad arrow.r.double quad "km/h" ->^(: "3,6") "m/s", quad "m/s" ->^(times "3,6") "km/h". $

#vp-callout(kind: "tip", title: [Bảng đổi nhanh nên thuộc])[
  $36 thin "km/h" = 10 thin "m/s"$; $quad 54 thin "km/h" = 15 thin "m/s"$; $quad 72 thin "km/h" = 20 thin "m/s"$; $quad 90 thin "km/h" = 25 thin "m/s"$; $quad 108 thin "km/h" = 30 thin "m/s"$. Ngoài ra $1 "phút" = 60 thin "s"$, $1 "giờ" = 3600 thin "s"$, $1 "vòng/phút" = frac(2 pi, 60) thin "rad/s"$.
]

=== 2. Vectơ — đại lượng có hướng

Có hai loại đại lượng. *Đại lượng vô hướng* chỉ cần một con số để biết đầy đủ, ví dụ thời gian, quãng đường, khối lượng. *Đại lượng vectơ* cần cả độ lớn lẫn hướng, ví dụ độ dịch chuyển, vận tốc, gia tốc, lực. Vectơ được biểu diễn bằng mũi tên: độ dài mũi tên ứng với độ lớn, chiều mũi tên là hướng của đại lượng. Trong tài liệu, vectơ được viết đậm ($bold(v)$), còn độ lớn của nó viết thường ($v = |bold(v)|$).

- *Cộng vectơ (Hình A2b):* đặt đuôi $bold(b)$ trùng ngọn $bold(a)$; vectơ tổng $bold(c)$ đi từ đuôi $bold(a)$ đến ngọn $bold(b)$ (quy tắc tam giác). Độ lớn của tổng tính theo định lí cosin, với $alpha$ là góc giữa $bold(a)$ và $bold(b)$ khi đặt chung gốc:
  $ c^2 = a^2 + b^2 + 2 a b cos alpha. $
  Ba trường hợp hay gặp: hai vectơ cùng chiều thì $c = a + b$; ngược chiều thì $c = |a - b|$; vuông góc thì $c = sqrt(a^2 + b^2)$.
- *Trừ vectơ (Hình A2c):* $Delta bold(v) = bold(v)_2 - bold(v)_1$ là vectơ đi *từ ngọn $bold(v)_1$ đến ngọn $bold(v)_2$* khi hai vectơ đặt chung gốc. Thao tác này dùng để tìm độ biến thiên vận tốc và gia tốc.
- *Chiếu vectơ (Hình A2a):* hình chiếu của $bold(a)$ lên trục $O x$ là *một con số có dấu*: $a_x = a cos alpha$, với $alpha$ là góc giữa vectơ và chiều dương của trục. Hình chiếu dương nếu vectơ "cùng chiều" trục, âm nếu "ngược chiều".

#vp-figure(
  hinh-a-vecto(),
  caption: [Hình A2. Ba thao tác với vectơ: chiếu lên trục, cộng, và trừ.],
)

#vp-callout(kind: "tip", title: [Vì sao phải chiếu?])[
  Phương trình vectơ $bold(a) = bold(b) + bold(c)$ khó tính trực tiếp. Chiếu lên hai trục vuông góc biến nó thành *hai phương trình số*: $a_x = b_x + c_x$ và $a_y = b_y + c_y$. Đây là thao tác dùng nhiều nhất trong toàn bộ cơ học. Nên chọn trục sao cho càng nhiều vectơ nằm dọc theo trục càng tốt, vì khi đó các hình chiếu thành $0$ hoặc bằng chính độ lớn.
]

=== 3. Lượng giác cần nhớ

#align(center, table(
  columns: 6,
  inset: (x: 10pt, y: 7pt),
  align: center + horizon,
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 or x == 0 { rgb("#e8f0f8") },
  [*Góc*], [$0 degree$], [$30 degree$], [$45 degree$], [$60 degree$], [$90 degree$],
  [$sin$], [$0$], [$1 / 2$], [$sqrt(2) / 2$], [$sqrt(3) / 2$], [$1$],
  [$cos$], [$1$], [$sqrt(3) / 2$], [$sqrt(2) / 2$], [$1 / 2$], [$0$],
  [$tan$], [$0$], [$1 / sqrt(3)$], [$1$], [$sqrt(3)$], [—],
))

Các hệ thức dùng nhiều nhất: $sin^2 alpha + cos^2 alpha = 1$; $quad sin(90 degree - alpha) = cos alpha$; $quad sin 2 alpha = 2 sin alpha cos alpha$; $quad 1 + tan^2 alpha = 1 / cos^2 alpha$. Trong tam giác bất kì có các cạnh $a, b, c$ đối diện các góc $A, B, C$: định lí sin $frac(a, sin A) = frac(b, sin B) = frac(c, sin C)$ và định lí cosin $a^2 = b^2 + c^2 - 2 b c cos A$. Hai định lí này dùng để giải các "tam giác vận tốc".

=== 4. Phương trình bậc hai và ý nghĩa vật lí của hai nghiệm

Phương trình $a t^2 + b t + c = 0$ có biệt thức $Delta = b^2 - 4 a c$ và các nghiệm $t_(1,2) = frac(-b plus.minus sqrt(Delta), 2 a)$. Theo hệ thức Vi-ét: $t_1 + t_2 = -b / a$ và $t_1 t_2 = c / a$.

#vp-callout(kind: "insight")[
  Khi giải "vật ở độ cao $h$ lúc nào?" ta thường được *hai nghiệm*. Nghiệm nhỏ là lúc vật đi lên qua độ cao $h$, nghiệm lớn là lúc vật rơi xuống qua lại độ cao đó. Nghiệm âm thường bị loại vì ứng với thời điểm trước khi chuyển động bắt đầu. Nếu $Delta < 0$ thì vật *không bao giờ* tới được độ cao đó. Điều kiện "có nghiệm" $Delta >= 0$ là một công cụ tìm cực trị rất mạnh, sẽ dùng lại ở Phần B.
]

=== 5. Tìm cực trị không cần đạo hàm

- *Đỉnh parabol:* $f(t) = a t^2 + b t + c$ đạt cực trị tại $t_0 = -frac(b, 2 a)$. Nếu $a < 0$ đó là giá trị lớn nhất, và $f_max = -frac(Delta, 4 a)$.
- *Bất đẳng thức Cô-si:* với $x, y >= 0$ thì $x + y >= 2 sqrt(x y)$, dấu bằng xảy ra khi $x = y$. Hệ quả: nếu *tích* hai số không đổi thì *tổng* nhỏ nhất khi hai số bằng nhau.
- *Biểu thức lượng giác:* $A sin x + B cos x <= sqrt(A^2 + B^2)$. Riêng $sin 2 alpha <= 1$, dấu bằng khi $alpha = 45 degree$.
- *Phương pháp miền giá trị:* muốn tìm giá trị lớn nhất của $y$, ta coi $y$ là tham số, đưa về phương trình bậc hai theo ẩn rồi bắt điều kiện $Delta >= 0$.

=== 6. Đạo hàm — ngôn ngữ của "tốc độ thay đổi"

Học sinh lớp 10 chưa học đạo hàm, nhưng chỉ cần hiểu *một ý* là đủ dùng: *đạo hàm của một đại lượng theo thời gian cho biết đại lượng đó thay đổi nhanh hay chậm*.
$ f'(t) = frac(d f, d t) = lim_(Delta t -> 0) frac(f(t + Delta t) - f(t), Delta t) $
Về mặt hình học, $f'(t)$ là *độ dốc của tiếp tuyến* với đồ thị $f(t)$ tại thời điểm $t$. Trong vật lí người ta hay viết dấu chấm trên đầu thay cho đạo hàm theo thời gian: $dot(x) = d x \/ d t$, $dot.double(x) = d^2 x \/ d t^2$.

#align(center, table(
  columns: 2,
  inset: (x: 12pt, y: 5pt),
  align: (left, left),
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") },
  [*Hàm số*], [*Đạo hàm*],
  [$C$ (hằng số)], [$0$],
  [$t^n$], [$n t^(n - 1)$ (ví dụ $(t^2)' = 2 t$, $(t^3)' = 3 t^2$, $(sqrt(t))' = frac(1, 2 sqrt(t))$)],
  [$sin(omega t)$, $cos(omega t)$], [$omega cos(omega t)$, $-omega sin(omega t)$],
  [$e^(k t)$, $ln t$], [$k e^(k t)$, $1 / t$],
  [$u + v$, $u v$, $u / v$], [$u' + v'$, $u' v + u v'$, $frac(u' v - u v', v^2)$],
  [Hàm hợp $f(u(t))$], [$f'(u) dot u'(t)$ — "đạo hàm ngoài nhân đạo hàm trong"],
))

#vp-example(num: "A0.1")[Một vật chuyển động thẳng có tọa độ $x = 5 + 2 t - t^2$ (m, s). Tìm vận tốc và gia tốc của vật theo thời gian.][
  Vận tốc là đạo hàm của tọa độ: $v = dot(x) = 0 + 2 - 2 t = 2 - 2 t$ (m/s). Gia tốc là đạo hàm của vận tốc: $a = dot(v) = -2 thin "m/s"^2$, không đổi.

  Đọc kết quả: lúc $t = 0$ vật chạy theo chiều dương với tốc độ $2 thin "m/s"$; đến $t = 1 thin "s"$ thì $v = 0$ và vật đổi chiều; sau đó vật chạy theo chiều âm.
]

=== 7. Tích phân — "cộng dồn vô số mảnh nhỏ"

Nếu biết vận tốc $v(t)$ thì trong khoảng thời gian rất ngắn $d t$ vật dịch chuyển $d x = v thin d t$. Cộng dồn tất cả các mảnh nhỏ đó lại ta được độ dịch chuyển, và *về mặt hình học tổng này chính là diện tích dưới đồ thị $v(t)$*:
$ Delta x = integral_(t_1)^(t_2) v(t) thin d t = F(t_2) - F(t_1), quad "với" F' = v. $
Như vậy tích phân là phép làm ngược lại của đạo hàm. Các nguyên hàm hay dùng: $integral t^n thin d t = frac(t^(n + 1), n + 1)$ (với $n != -1$); $integral frac(d t, t) = ln t$; $integral e^(k t) thin d t = frac(e^(k t), k)$; $integral cos(omega t) thin d t = frac(sin(omega t), omega)$.

#vp-example(num: "A0.2")[Vận tốc của một vật là $v = 3 t^2$ (m/s). Tính độ dịch chuyển của vật trong 2 giây đầu.][
  Một hàm có đạo hàm bằng $3 t^2$ là $F(t) = t^3$. Do đó $Delta x = F(2) - F(0) = 8 - 0 = 8 thin "m"$.
]

=== 8. Các công thức gần đúng

Khi $|x| << 1$: $(1 + x)^n approx 1 + n x$; $quad sin x approx tan x approx x$ (với $x$ đo bằng rad); $quad cos x approx 1 - x^2 / 2$. Các công thức này dùng để kiểm tra kết quả trong các trường hợp giới hạn và để tìm dao động nhỏ.

#vp-callout(kind: "tip", title: [Học đạo hàm "đủ dùng" trong một buổi])[
  Chỉ cần nhớ ba câu. *Đạo hàm là độ dốc.* *Tích phân là diện tích.* *Đi xuống thì lấy đạo hàm* ($x -> v -> a$), *đi lên thì lấy tích phân* ($a -> v -> x$). Toàn bộ chuyên đề này chỉ dùng bảng đạo hàm và bảng nguyên hàm ở trên.
]

#vp-practice(
  ([Đổi $72 thin "km/h"$ ra m/s và $5 thin "m/s"$ ra km/h.], [$20 thin "m/s"$; $18 thin "km/h"$.]),
  ([Cho $x = 2 t^3 - 3 t^2 + 1$ (m, s). Tìm vận tốc và gia tốc lúc $t = 2 thin "s"$.], [$v = 6 t^2 - 6 t = 12 thin "m/s"$; $a = 12 t - 6 = 18 thin "m/s"^2$.]),
  ([Tìm giá trị lớn nhất của $f(alpha) = sin alpha cos alpha$.], [$f = frac(1, 2) sin 2 alpha <= frac(1, 2)$, đạt khi $alpha = 45 degree$.]),
  ([Vận tốc $v = 4 - 2 t$ (m/s). Tính $integral_0^3 v thin d t$ và giải thích ý nghĩa.], [$3 thin "m"$: đó là độ dịch chuyển trong 3 s đầu (chưa phải quãng đường, vì vật đổi chiều lúc $t = 2 thin "s"$).]),
  ([Hai vectơ cùng độ lớn $a$ hợp với nhau góc $120 degree$. Tìm độ lớn vectơ tổng.], [$c^2 = a^2 + a^2 + 2 a^2 cos 120 degree = a^2$, nên $c = a$.]),
)

== A1. Mô tả chuyển động: hệ quy chiếu, độ dịch chuyển, vận tốc #vp-level(1)

=== Các khái niệm nền

- *Chuyển động cơ* là sự thay đổi vị trí của vật so với vật khác (gọi là *vật mốc*) theo thời gian. Cùng một vật có thể đứng yên so với vật này nhưng chuyển động so với vật khác. Ví dụ: hành khách ngồi yên so với toa tàu nhưng chuyển động so với nhà ga.
- *Chất điểm* là vật có kích thước rất nhỏ so với quãng đường đi, hoặc vật mà ta chỉ quan tâm đến chuyển động tịnh tiến. Ô tô đi từ Hà Nội vào Huế được coi là chất điểm. Ô tô đang lùi vào chỗ đỗ hẹp thì không.
- *Quỹ đạo* là đường mà chất điểm vạch ra trong không gian.
- *Hệ quy chiếu* gồm bốn thứ: vật mốc, hệ tọa độ gắn với vật mốc, mốc thời gian và đồng hồ. Thiếu một trong bốn thứ thì không mô tả được chuyển động.
- *Thời điểm* là một số chỉ trên đồng hồ ("lúc 7 giờ"). *Khoảng thời gian* là hiệu hai thời điểm ("trong 2 giờ").

=== Độ dịch chuyển và quãng đường — hai khái niệm hay bị nhầm

Gọi $x$ là *tọa độ* của vật trên trục $O x$.
- *Độ dịch chuyển* $d = Delta x = x_"sau" - x_"đầu"$ là một vectơ (trên một trục thì là một số có dấu). Nó chỉ phụ thuộc vị trí *đầu* và vị trí *cuối*, không phụ thuộc đường đi ở giữa.
- *Quãng đường* $s$ là tổng độ dài đường đi thực tế. Nó luôn dương và chỉ tăng theo thời gian.
- Chỉ khi vật chuyển động thẳng *và không đổi chiều* thì $s = |d|$.

#vp-figure(
  hinh-a-truc-so(),
  caption: [Hình A1. Vật đi từ $A$ đến $B$ rồi quay lại $C$: quãng đường và độ dịch chuyển khác nhau.],
)

=== Tốc độ và vận tốc

#vp-knowledge-box(
  type: "definition",
  title: "Định nghĩa",
  color: mau-chinh,
  content: [
    - *Tốc độ trung bình:* $v_"tb" = frac(s, t)$ — luôn dương, cho biết vật đi *nhanh hay chậm*.
    - *Vận tốc trung bình:* $bold(v)_"tb" = frac(bold(d), t)$ — là vectơ, cùng hướng với độ dịch chuyển.
    - *Vận tốc tức thời:* $bold(v) = lim_(Delta t -> 0) frac(Delta bold(r), Delta t) = frac(d bold(r), d t)$. Trên một trục: $v = dot(x)$. Vận tốc tức thời luôn *tiếp tuyến với quỹ đạo* và hướng theo chiều chuyển động. Tốc độ tức thời là độ lớn $|bold(v)|$; đồng hồ tốc độ của xe máy chỉ chính đại lượng này.
  ],
)

#vp-callout(kind: "tip", title: [Tốc độ trung bình KHÔNG phải trung bình cộng các tốc độ])[
  Luôn tính theo định nghĩa: $v_"tb" = frac("tổng quãng đường", "tổng thời gian") = frac(s_1 + s_2 + dots, t_1 + t_2 + dots)$. Hai trường hợp đặc biệt nên nhớ:
  - *Hai nửa quãng đường* với tốc độ $v_1, v_2$: $v_"tb" = frac(2 v_1 v_2, v_1 + v_2)$ (trung bình điều hòa).
  - *Hai nửa thời gian* với tốc độ $v_1, v_2$: $v_"tb" = frac(v_1 + v_2, 2)$ (trung bình cộng).

  Trung bình điều hòa luôn nhỏ hơn hoặc bằng trung bình cộng. Lí do: khi chia theo quãng đường, vật mất *nhiều thời gian hơn* ở đoạn chậm, nên tốc độ trung bình bị kéo về phía tốc độ chậm.
]

#vp-callout(kind: "trap")[
  - Lấy $(v_1 + v_2) / 2$ cho mọi bài tốc độ trung bình.
  - Lẫn quãng đường với độ dịch chuyển khi vật *quay đầu*. Vật chạy một vòng sân tròn rồi về chỗ cũ có độ dịch chuyển bằng $0$, nên vận tốc trung bình bằng $0$, nhưng tốc độ trung bình thì khác $0$.
  - Quên đổi đơn vị, hoặc lẫn "lúc 2 giờ" (thời điểm) với "trong 2 giờ" (khoảng thời gian).
]

#vp-example(num: "A1.1")[Một người đi xe đạp trên nửa quãng đường đầu với tốc độ $12 thin "km/h"$, nửa quãng đường sau với tốc độ $18 thin "km/h"$. Tìm tốc độ trung bình trên cả quãng đường.][
  Gọi cả quãng đường là $2 s$. Thời gian đi nửa đầu là $t_1 = s / 12$, nửa sau là $t_2 = s / 18$. Do đó:
  $ v_"tb" = frac(2 s, s / 12 + s / 18) = frac(2, (3 + 2) / 36) = frac(72, 5) = "14,4" thin "km/h". $
  Kết quả nhỏ hơn trung bình cộng $15 thin "km/h"$, đúng như dự đoán trong khung Mẹo.
]

#vp-example(num: "A1.2")[Một người đi bộ $3 thin "km"$ về hướng Đông trong 40 phút, rồi rẽ đi $4 thin "km"$ về hướng Bắc trong 60 phút. Tìm quãng đường, độ dịch chuyển, tốc độ trung bình và vận tốc trung bình.][
  - Quãng đường: $s = 3 + 4 = 7 thin "km"$.
  - Hai đoạn vuông góc nhau, nên độ lớn độ dịch chuyển là $d = sqrt(3^2 + 4^2) = 5 thin "km"$. Hướng của nó lệch khỏi hướng Đông về phía Bắc một góc $phi$ với $tan phi = 4 / 3$, tức $phi approx 53 degree$.
  - Tổng thời gian $t = 100 "phút" = 5 / 3 thin "h"$. Tốc độ trung bình $v_"tb" = 7 : 5 / 3 = "4,2" thin "km/h"$. Vận tốc trung bình có độ lớn $5 : 5 / 3 = 3 thin "km/h"$ và cùng hướng với độ dịch chuyển.
]

#vp-practice(
  ([Ô tô đi $1 / 3$ quãng đường đầu với $40 thin "km/h"$, phần còn lại với $60 thin "km/h"$. Tìm tốc độ trung bình.], [$v_"tb" = frac(s, s / 120 + s / 90) = 360 / 7 approx "51,4" thin "km/h"$.]),
  ([Nửa thời gian đầu xe chạy $10 thin "m/s"$, nửa thời gian sau chạy $20 thin "m/s"$. Tốc độ trung bình?], [$15 thin "m/s"$.]),
  ([Vận động viên chạy đúng một vòng sân tròn bán kính $50 thin "m"$ hết $40 thin "s"$. Tìm tốc độ trung bình và vận tốc trung bình.], [Tốc độ trung bình $100 pi / 40 approx "7,85" thin "m/s"$; vận tốc trung bình bằng $0$.]),
  ([*Câu đố.* Một người đi nửa quãng đường đầu với $20 thin "km/h"$. Nửa quãng đường sau phải đi với tốc độ bao nhiêu để tốc độ trung bình cả quãng đường là $40 thin "km/h"$?], [Không thể. Thời gian cho phép trên cả quãng là $2 s / 40 = s / 20$, nhưng riêng nửa đầu đã dùng hết $s / 20$.]),
)

== A2. Chuyển động thẳng đều #vp-level(1)

#vp-knowledge-box(
  type: "definition",
  title: "Chuyển động thẳng đều",
  color: mau-chinh,
  content: [
    Quỹ đạo là đường thẳng và *vận tốc không đổi* cả về độ lớn lẫn chiều. Phương trình chuyển động:
    $ x = x_0 + v (t - t_0). $
    Ở đây $x_0$ là tọa độ lúc $t = t_0$. Còn $v$ là vận tốc *có dấu*: $v > 0$ khi vật chạy theo chiều dương của trục, $v < 0$ khi chạy ngược chiều. Đồ thị $x(t)$ là một đường thẳng có độ dốc bằng $v$. Đồ thị $v(t)$ là đường nằm ngang, và diện tích dưới nó bằng độ dịch chuyển.
  ],
)

#vp-callout(kind: "tip", title: [Quy trình bốn bước cho bài toán hai vật gặp nhau])[
  + Chọn *một* gốc tọa độ, *một* chiều dương và *một* gốc thời gian chung cho cả bài.
  + Với mỗi vật, xác định $x_0$, $v$ (nhớ dấu) và $t_0$ (thời điểm vật bắt đầu chạy).
  + Viết phương trình chuyển động cho từng vật.
  + Hai vật gặp nhau khi $x_1 = x_2$. Khoảng cách giữa chúng là $Delta = |x_1 - x_2|$.
]

#vp-callout(kind: "tip", title: [Đứng trên một xe mà nhìn — nhanh hơn viết phương trình])[
  Trong hệ quy chiếu gắn với xe 1, xe 2 có *vận tốc tương đối* $v_"tđ" = v_1 + v_2$ nếu hai xe chạy ngược chiều, và $v_"tđ" = |v_1 - v_2|$ nếu cùng chiều. Từ đó:
  $ t_"gặp" = frac("khoảng cách ban đầu", v_"tđ"). $
  *Bài "con ong bay qua lại"* (bài đố nổi tiếng gắn với nhà toán học von Neumann): con ong bay liên tục giữa hai xe đang tiến lại gần nhau cho đến khi hai xe gặp nhau. Đừng cộng vô số đoạn bay! Quãng đường ong bay chỉ đơn giản là $s = v_"ong" dot t_"gặp"$.
]

#vp-figure(
  hinh-a-gap-nhau(),
  caption: [Hình A3. Đồ thị tọa độ – thời gian của hai xe chạy ngược chiều. Giao điểm $G$ cho thời điểm và vị trí gặp nhau.],
)

#vp-callout(kind: "trap")[
  - Hai xe xuất phát *không cùng lúc*: phải viết $x = x_0 + v (t - t_0)$, và phương trình chỉ đúng khi $t >= t_0$.
  - Quên dấu trừ cho vận tốc của vật chạy ngược chiều dương.
  - Bài tàu qua cầu (hoặc qua hầm): quãng đường cần đi bằng *chiều dài cầu cộng chiều dài tàu*. Muốn đầu tàu từ lúc chạm cầu đến lúc toa cuối rời cầu, tàu phải đi hết $L_"cầu" + L_"tàu"$.
]

#vp-example(num: "A2.1")[Hai ô tô xuất phát cùng lúc 7 giờ từ hai điểm $A$ và $B$ cách nhau $120 thin "km"$, chạy ngược chiều để đến gặp nhau. Xe từ $A$ chạy với $40 thin "km/h"$, xe từ $B$ chạy với $20 thin "km/h"$. Tìm thời điểm và vị trí hai xe gặp nhau, và thời điểm hai xe cách nhau $30 thin "km"$.][
  Chọn gốc tọa độ tại $A$, chiều dương từ $A$ đến $B$, gốc thời gian lúc 7 giờ. Phương trình hai xe:
  $ x_A = 40 t, quad x_B = 120 - 20 t quad ("km, h"). $
  - Gặp nhau khi $40 t = 120 - 20 t$, tức $t = 2 thin "h"$: hai xe gặp nhau lúc 9 giờ, tại điểm cách $A$ là $80 thin "km"$. Kiểm tra bằng mẹo: $t = 120 / (40 + 20) = 2 thin "h"$.
  - Cách nhau $30 thin "km"$ khi $|x_A - x_B| = |60 t - 120| = 30$. Có hai nghiệm: $t = "1,5" thin "h"$ (lúc 8 giờ 30, chưa gặp nhau) và $t = "2,5" thin "h"$ (lúc 9 giờ 30, đã vượt qua nhau). *Đừng bỏ sót nghiệm thứ hai!*
]

#vp-example(num: "A2.2")[Hai người đi xe đạp cách nhau $30 thin "km"$ tiến lại gần nhau với tốc độ $10 thin "km/h"$ và $5 thin "km/h"$. Một con ong bay qua bay lại giữa hai người với tốc độ $30 thin "km/h"$ cho tới khi hai người gặp nhau. Tính tổng quãng đường ong bay.][
  Thời gian đến khi hai người gặp nhau là $t = 30 / (10 + 5) = 2 thin "h"$. Suốt thời gian này ong bay liên tục với tốc độ không đổi, nên $s_"ong" = 30 dot 2 = 60 thin "km"$.
]

#vp-practice(
  ([Lúc 6 giờ, xe 1 rời $A$ đi về $B$ với $36 thin "km/h"$. Lúc 7 giờ, xe 2 rời $B$ đi về $A$ với $54 thin "km/h"$. Biết $A B = 108 thin "km"$. Hai xe gặp nhau lúc nào, ở đâu?], [Đặt $x_1 = 36 t$ và $x_2 = 108 - 54 (t - 1)$, với $t$ tính từ 6 giờ. Giải ra $t = "1,8" thin "h"$: hai xe gặp nhau lúc 7 giờ 48 phút, cách $A$ là $"64,8" thin "km"$.]),
  ([Đoàn tàu dài $200 thin "m"$ chạy $72 thin "km/h"$ qua một cây cầu dài $400 thin "m"$. Tính thời gian từ lúc đầu tàu lên cầu đến lúc toa cuối rời cầu.], [$(400 + 200) / 20 = 30 thin "s"$.]),
  ([Hai tàu dài $150 thin "m"$ và $100 thin "m"$ chạy trên hai đường song song với tốc độ $15 thin "m/s"$ và $10 thin "m/s"$. Tính thời gian chúng vượt qua nhau khi chạy ngược chiều và khi chạy cùng chiều.], [Ngược chiều: $250 / 25 = 10 thin "s"$. Cùng chiều: $250 / 5 = 50 thin "s"$.]),
  ([Một người đi bộ $5 thin "km/h"$. Sau 1 giờ, một người đi xe đạp $15 thin "km/h"$ xuất phát từ cùng chỗ để đuổi theo. Bao lâu sau khi xuất phát thì xe đạp đuổi kịp?], [Lúc xe đạp xuất phát, hai người cách nhau $5 thin "km"$; vận tốc tương đối $10 thin "km/h"$. Sau $"0,5" thin "h"$ xe đạp đuổi kịp, tại điểm cách chỗ xuất phát $"7,5" thin "km"$.]),
)

== A3. Chuyển động thẳng biến đổi đều #vp-level(1)

=== Gia tốc — "mỗi giây vận tốc thay đổi bao nhiêu"

*Gia tốc* $bold(a) = frac(Delta bold(v), Delta t)$, đơn vị $"m/s"^2$, cho biết vận tốc thay đổi nhanh hay chậm. Chẳng hạn $a = 2 thin "m/s"^2$ nghĩa là mỗi giây vận tốc tăng thêm $2 thin "m/s"$. Chuyển động *thẳng biến đổi đều* là chuyển động thẳng có gia tốc không đổi.

#vp-callout(kind: "insight", title: [Nhanh dần hay chậm dần do đâu quyết định?])[
  Không phải do dấu của $a$, mà do *dấu của $a$ so với dấu của $v$*:
  - $a$ cùng dấu với $v$ (tức $a v > 0$): vật chuyển động *nhanh dần*.
  - $a$ trái dấu với $v$ (tức $a v < 0$): vật chuyển động *chậm dần*.

  Ví dụ: một vật chạy theo chiều âm ($v < 0$) với $a < 0$ là đang chạy *nhanh dần*. Vì vậy "gia tốc âm" chưa chắc đã là "chậm dần".
]

#vp-knowledge-box(
  type: "definition",
  title: "Bốn công thức của chuyển động thẳng biến đổi đều",
  color: mau-chinh,
  content: [
    Với $x_0, v_0$ là tọa độ và vận tốc lúc $t = 0$, và độ dịch chuyển $s = x - x_0$:
    $ (1) quad v = v_0 + a t quad quad quad quad (2) quad x = x_0 + v_0 t + frac(1, 2) a t^2 $
    $ (3) quad v^2 - v_0^2 = 2 a s quad quad quad (4) quad s = frac(v_0 + v, 2) dot t $
    Công thức (3) không chứa $t$, nên gọi là *công thức độc lập thời gian*. Công thức (4) nói rằng vận tốc trung bình *bằng trung bình cộng* của vận tốc đầu và cuối. Điều này chỉ đúng khi gia tốc không đổi.
  ],
)

#vp-callout(kind: "proof", title: [Cả bốn công thức suy ra từ đồ thị $v(t)$])[
  Vì $a$ không đổi nên đồ thị $v(t)$ là đường thẳng có độ dốc $a$, cho ngay công thức (1). Độ dịch chuyển bằng diện tích hình thang có hai đáy $v_0, v$ và chiều cao $t$:
  $ s = frac(v_0 + v, 2) t quad (4). $
  Thay $v = v_0 + a t$ vào (4): $s = frac(2 v_0 + a t, 2) t = v_0 t + frac(1, 2) a t^2$, chính là (2). Còn nếu khử $t = frac(v - v_0, a)$ trong (4):
  $ s = frac(v + v_0, 2) dot frac(v - v_0, a) = frac(v^2 - v_0^2, 2 a), $
  ta được (3). Cách làm "vẽ đồ thị rồi tính diện tích" này còn dùng được cho mọi chuyển động phức tạp hơn.
]

#vp-callout(kind: "tip", title: [Chọn công thức nào? — Mẹo "đại lượng vắng mặt"])[
  Chuyển động thẳng biến đổi đều có năm đại lượng $v_0, v, a, t, s$, và mỗi công thức *thiếu đúng một* đại lượng. Hãy tìm đại lượng mà đề *không cho và không hỏi*, rồi chọn công thức không chứa nó:
  #align(center, table(
    columns: 2,
    inset: (x: 10pt, y: 4pt),
    stroke: 0.5pt + luma(70%),
    fill: (x, y) => if y == 0 { rgb("#d1fae5") },
    [*Đề không cho, không hỏi*], [*Dùng công thức*],
    [$s$], [$v = v_0 + a t$],
    [$v$], [$s = v_0 t + frac(1, 2) a t^2$],
    [$t$], [$v^2 - v_0^2 = 2 a s$],
    [$a$], [$s = frac(v_0 + v, 2) t$],
    [$v_0$], [$s = v t - frac(1, 2) a t^2$],
  ))
]

#vp-callout(kind: "tip", title: [Năm kết quả "ăn điểm nhanh" nên thuộc])[
  + *Quãng đường đi trong giây thứ $n$:* $s_n = v_0 + a (n - frac(1, 2))$. Nếu vật xuất phát từ trạng thái nghỉ thì quãng đường trong các giây liên tiếp tỉ lệ $1 : 3 : 5 : 7 : dots$ (quy tắc số lẻ của Galilei), còn quãng đường đi được sau $t, 2 t, 3 t, dots$ tỉ lệ $1 : 4 : 9 : dots$.
  + *Từ trạng thái nghỉ, thời gian đi các đoạn liên tiếp dài bằng nhau* tỉ lệ $1 : (sqrt(2) - 1) : (sqrt(3) - sqrt(2)) : dots$
  + *Vận tốc ở giữa khoảng thời gian* bằng $frac(v_0 + v, 2)$; *vận tốc ở giữa quãng đường* bằng $sqrt(frac(v_0^2 + v^2, 2))$. Giá trị sau luôn lớn hơn giá trị trước.
  + *Đảo ngược thời gian:* chuyển động chậm dần đều đến khi dừng giống hệt một chuyển động nhanh dần đều từ trạng thái nghỉ, chiếu ngược lại. Ví dụ: quãng đường đi trong giây *cuối cùng* trước khi dừng bằng $|a| / 2$.
  + *Quãng đường phanh* $s = frac(v_0^2, 2 |a|)$ tỉ lệ với $v_0^2$: chạy nhanh gấp đôi thì quãng đường phanh dài gấp bốn.
]

#vp-callout(kind: "trap", title: [Xe đã dừng mà vẫn thay số])[
  Ô tô đang chạy $20 thin "m/s"$ thì phanh với gia tốc có độ lớn $4 thin "m/s"^2$. Đề hỏi quãng đường đi được trong 6 s. Nếu thay số máy móc: $s = 20 dot 6 - frac(1, 2) dot 4 dot 36 = 48 thin "m"$, *sai*! Xe đã dừng ở thời điểm $t_"dừng" = 20 / 4 = 5 thin "s"$ và không lùi lại, nên đáp án đúng là $s = frac(20^2, 2 dot 4) = 50 thin "m"$.

  *Quy tắc:* với mọi bài chậm dần, *luôn tính $t_"dừng" = v_0 slash |a|$ trước*. Ngược lại, nếu vật thật sự *đổi chiều* (ví dụ vật ném lên, vật trượt trên mặt nhẵn) thì quãng đường phải tách thành hai giai đoạn, trước và sau lúc đổi chiều.
]

#vp-figure(
  hinh-a-vt-dien-tich(),
  caption: [Hình A4. Khi vật đổi chiều, diện tích nằm dưới trục $t$ mang dấu âm. Độ dịch chuyển bằng $S_1 - |S_2|$, còn quãng đường bằng $S_1 + |S_2|$.],
)

#vp-example(num: "A3.1")[Ô tô đang chạy $54 thin "km/h"$ thì hãm phanh, chuyển động chậm dần đều và dừng lại sau 10 s. Tìm gia tốc, quãng đường đi được từ lúc phanh, và quãng đường đi được trong 2 s cuối.][
  Đổi đơn vị: $v_0 = 15 thin "m/s"$. Gia tốc $a = frac(0 - 15, 10) = -"1,5" thin "m/s"^2$. Quãng đường đi được: $s = frac(v_0 + 0, 2) t = frac(15, 2) dot 10 = 75 thin "m"$.

  *Hai giây cuối — dùng mẹo đảo ngược thời gian:* nhìn ngược từ lúc dừng, xe giống như xuất phát từ nghỉ với gia tốc $"1,5" thin "m/s"^2$. Do đó $s_"2 s cuối" = frac(1, 2) dot "1,5" dot 2^2 = 3 thin "m"$. Cách này không cần tính vận tốc lúc $t = 8 thin "s"$.
]

#vp-example(num: "A3.2")[Một vật chuyển động nhanh dần đều từ trạng thái nghỉ. Trong giây thứ 5, vật đi được $18 thin "m"$. Tìm gia tốc, quãng đường đi được trong 5 s đầu và vận tốc ở cuối giây thứ 5.][
  Dùng công thức giây thứ $n$ với $v_0 = 0$: $s_5 = a (5 - frac(1, 2)) = "4,5" a = 18$, suy ra $a = 4 thin "m/s"^2$.

  Quãng đường trong 5 s đầu: $s = frac(1, 2) dot 4 dot 25 = 50 thin "m"$. *Kiểm tra bằng tỉ lệ $1 : 3 : 5 : 7 : 9$:* giây thứ 5 ứng với 9 phần và bằng $18 thin "m"$, nên một phần là $2 thin "m"$; tổng $1 + 3 + 5 + 7 + 9 = 25$ phần, tức $50 thin "m"$. Khớp. Vận tốc cuối giây thứ 5: $v = 4 dot 5 = 20 thin "m/s"$.
]

#vp-example(num: "A3.3")[Một vật chuyển động thẳng với $v_0 = 10 thin "m/s"$ và gia tốc không đổi $a = -2 thin "m/s"^2$ (gia tốc giữ nguyên cả sau khi vật đổi chiều). Tìm độ dịch chuyển và quãng đường vật đi được sau 8 s.][
  Vật đổi chiều khi $v = 0$, tức lúc $t_đ = 10 / 2 = 5 thin "s"$ (Hình A4).
  - Độ dịch chuyển (một công thức là đủ, vì $x(t)$ đúng cho cả hai giai đoạn): $d = 10 dot 8 - frac(1, 2) dot 2 dot 64 = 16 thin "m"$.
  - Quãng đường phải tách làm hai giai đoạn. Trong 5 s đầu vật đi tới $s_1 = frac(10^2, 2 dot 2) = 25 thin "m"$. Trong 3 s sau vật chạy ngược lại $s_2 = frac(1, 2) dot 2 dot 3^2 = 9 thin "m"$. Vậy $s = 25 + 9 = 34 thin "m"$ (và kiểm tra lại: $d = 25 - 9 = 16 thin "m"$).
]

#vp-practice(
  ([Đoàn tàu rời ga nhanh dần đều, sau 1 phút đạt $54 thin "km/h"$. Tìm gia tốc và quãng đường đi được trong phút đó.], [$a = "0,25" thin "m/s"^2$; $s = 450 thin "m"$.]),
  ([Ô tô đang chạy $72 thin "km/h"$ thì hãm phanh với gia tốc có độ lớn $5 thin "m/s"^2$. Tính quãng đường đi được trong 5 s kể từ lúc phanh.], [Xe dừng lúc $t = 4 thin "s"$, nên $s = 40 thin "m"$ (không phải $"37,5" thin "m"$).]),
  ([Một vật nhanh dần đều đi hai đoạn đường liên tiếp, mỗi đoạn $20 thin "m"$, lần lượt hết 2 s và 1 s. Tìm gia tốc và vận tốc lúc bắt đầu đoạn thứ nhất.], [Từ $2 v_0 + 2 a = 20$ và $3 v_0 + "4,5" a = 40$: $a = 20 / 3 approx "6,67" thin "m/s"^2$, $v_0 = 10 / 3 approx "3,33" thin "m/s"$.]),
  ([Từ trạng thái nghỉ, một vật đi đoạn đường đầu tiên dài $s$ hết 1 s. Hỏi vật đi đoạn đường tiếp theo cũng dài $s$ hết bao lâu?], [$sqrt(2) - 1 approx "0,41" thin "s"$.]),
  ([Một vật chậm dần đều từ $10 thin "m/s"$ đến khi dừng. Tìm vận tốc của vật ở trung điểm quãng đường.], [$sqrt((100 + 0) / 2) = sqrt(50) approx "7,07" thin "m/s"$ (lớn hơn $5 thin "m/s"$).]),
)

== A4. Rơi tự do và ném thẳng đứng #vp-level(1)

#vp-callout(kind: "insight", title: [Mọi vật đều rơi như nhau])[
  Nếu bỏ qua sức cản không khí thì mọi vật đều rơi với *cùng một gia tốc* $g approx "9,8" thin "m/s"^2$ (đề thi thường lấy $10 thin "m/s"^2$), bất kể nặng hay nhẹ. Đó là kết quả của Galilei, và thí nghiệm "ống Newton" hút hết không khí cho thấy hòn bi và chiếc lông chim rơi nhanh như nhau. Vật ném thẳng đứng lên hay xuống cũng chỉ chịu trọng lực, nên cũng có gia tốc $bold(g)$ hướng xuống *trong suốt quá trình*: cả lúc đi lên, ở đỉnh, lẫn lúc rơi xuống.
]

#vp-knowledge-box(
  type: "definition",
  title: "Công thức rơi tự do và ném thẳng đứng",
  color: mau-chinh,
  content: [
    - *Rơi tự do* (chọn trục $O y$ hướng *xuống*, gốc tại điểm thả): $y = frac(1, 2) g t^2$, $v = g t$, $v^2 = 2 g y$. Rơi từ độ cao $h$: thời gian rơi $t = sqrt(frac(2 h, g))$ và tốc độ chạm đất $v = sqrt(2 g h)$.
    - *Ném thẳng đứng lên* với $v_0$ (chọn trục $O y$ hướng *lên*, gốc tại điểm ném): $y = v_0 t - frac(1, 2) g t^2$, $v = v_0 - g t$. Thời gian đi lên $t_"lên" = v_0 / g$, độ cao cực đại $H = frac(v_0^2, 2 g)$, thời gian bay về chỗ ném $2 v_0 / g$.
  ],
)

#vp-callout(kind: "tip", title: [Tính đối xứng của chuyển động ném lên])[
  - Thời gian đi lên bằng thời gian rơi xuống về chỗ ném.
  - Tại cùng một độ cao, tốc độ lúc đi lên bằng tốc độ lúc đi xuống.
  - Hai thời điểm $t_1, t_2$ vật ở cùng độ cao thỏa mãn $t_1 + t_2 = 2 v_0 / g$ (theo Vi-ét), nên đỉnh nằm đúng giữa hai thời điểm đó.
]

#vp-callout(kind: "tip", title: [Hai vật cùng rơi tự do — nhìn từ vật này sang vật kia])[
  Hai vật có cùng gia tốc $bold(g)$, nên gia tốc tương đối giữa chúng bằng $0$: *trong hệ quy chiếu gắn với vật này, vật kia chuyển động thẳng đều*. Hệ quả: khoảng cách giữa hai giọt nước nhỏ từ mái nhà tăng đều theo thời gian. Bóng ném lên từ dưới và bóng thả từ trên sẽ gặp nhau sau $t = frac("khoảng cách ban đầu", "vận tốc tương đối")$, giống hệt bài chuyển động thẳng đều. Phần B (trụ cột 2) phát triển mẹo này thành "hệ quy chiếu rơi tự do".
]

#vp-callout(kind: "trap")[
  - *Ở đỉnh quỹ đạo, $v = 0$ nhưng $a = g != 0$.* Vật chỉ dừng trong một khoảnh khắc chứ không "cân bằng".
  - *Vật rơi từ khí cầu (hoặc thang máy) đang chuyển động:* lúc vừa rời khỏi khí cầu, vật có *vận tốc ban đầu bằng vận tốc của khí cầu*, không phải bằng $0$. Nếu khí cầu đang bay lên thì vật còn tiếp tục đi lên một đoạn rồi mới rơi.
  - Đổi trục giữa chừng: hãy chọn một chiều dương cho cả bài và giữ nguyên dấu của $g$ theo chiều đó.
]

#vp-example(num: "A4.1")[Một vật rơi tự do từ độ cao $45 thin "m"$, lấy $g = 10 thin "m/s"^2$. Tìm thời gian rơi, tốc độ chạm đất và quãng đường vật rơi trong giây cuối cùng.][
  Thời gian rơi $t = sqrt(2 dot 45 / 10) = 3 thin "s"$; tốc độ chạm đất $v = g t = 30 thin "m/s"$.

  Quãng đường trong giây cuối bằng độ cao trừ đi quãng đường rơi trong 2 s đầu: $45 - frac(1, 2) dot 10 dot 2^2 = 25 thin "m"$. *Cách nhẩm bằng quy tắc số lẻ:* ba giây liên tiếp tỉ lệ $1 : 3 : 5$, tổng 9 phần ứng với $45 thin "m"$, nên giây thứ ba gồm 5 phần, tức $25 thin "m"$.
]

#vp-example(num: "A4.2")[Một khí cầu đang bay lên thẳng đều với tốc độ $5 thin "m/s"$. Khi khí cầu ở độ cao $30 thin "m"$, người ta thả một vật nhỏ khỏi khí cầu. Lấy $g = 10 thin "m/s"^2$, bỏ qua sức cản không khí. Tìm độ cao cực đại của vật, thời gian từ lúc thả đến lúc chạm đất và tốc độ chạm đất.][
  Lúc vừa được thả, vật có vận tốc $v_0 = 5 thin "m/s"$ hướng *lên* (bằng vận tốc khí cầu). Chọn trục $O y$ hướng lên, gốc tại mặt đất: $y = 30 + 5 t - 5 t^2$.
  - Độ cao cực đại: $H = 30 + frac(5^2, 2 dot 10) = "31,25" thin "m"$.
  - Chạm đất khi $y = 0$: $5 t^2 - 5 t - 30 = 0$, tức $t^2 - t - 6 = 0$. Nghiệm dương là $t = 3 thin "s"$.
  - Vận tốc lúc chạm đất: $v = 5 - 10 dot 3 = -25 thin "m/s"$, nghĩa là tốc độ $25 thin "m/s"$ hướng xuống. Kiểm tra lại bằng công thức độc lập thời gian: $v^2 = 5^2 + 2 dot 10 dot 30 = 625$. Khớp.
]

#vp-example(num: "A4.3")[Từ mái nhà cao $16 thin "m"$, các giọt nước nhỏ xuống đều đặn sau những khoảng thời gian bằng nhau. Đúng lúc giọt thứ nhất chạm đất thì giọt thứ năm bắt đầu rơi. Tìm khoảng cách giữa các giọt liền nhau lúc đó.][
  Lúc này năm giọt cách đều nhau về thời gian: giọt 5 rơi được $0$ khoảng, giọt 4 rơi được 1 khoảng, ..., giọt 1 rơi được 4 khoảng. Theo quy tắc số lẻ, quãng đường rơi trong các khoảng thời gian liên tiếp tỉ lệ $1 : 3 : 5 : 7$, tổng 16 phần ứng với $16 thin "m"$, nên một phần là $1 thin "m"$. Từ trên xuống, các khoảng cách giữa giọt 5–4, 4–3, 3–2, 2–1 lần lượt là $1 thin "m", 3 thin "m", 5 thin "m", 7 thin "m"$.
]

#vp-practice(
  ([Thả một hòn đá xuống giếng, sau $"2,5" thin "s"$ thì nghe thấy tiếng hòn đá chạm nước. Tốc độ âm là $340 thin "m/s"$, lấy $g = 10 thin "m/s"^2$. Tính độ sâu của giếng.], [Gọi $t_1$ là thời gian rơi: $t_1 + 5 t_1^2 / 340 = "2,5"$, suy ra $t_1 approx "2,414" thin "s"$ và $h approx "29,1" thin "m"$.]),
  ([Ném một vật thẳng đứng lên từ mặt đất với $v_0 = 20 thin "m/s"$ ($g = 10 thin "m/s"^2$). Lúc nào vật ở độ cao $15 thin "m"$?], [$t^2 - 4 t + 3 = 0$, nên $t = 1 thin "s"$ (đang đi lên) và $t = 3 thin "s"$ (đang rơi xuống); $t_1 + t_2 = 4 = 2 v_0 / g$.]),
  ([Một vật rơi tự do, trong 2 s cuối cùng đi được $60 thin "m"$ ($g = 10 thin "m/s"^2$). Tìm độ cao thả vật.], [$5 t^2 - 5 (t - 2)^2 = 60$, nên $t = 4 thin "s"$ và $h = 80 thin "m"$.]),
  ([Thả hai viên bi từ cùng một độ cao, viên thứ hai được thả sau viên thứ nhất 1 s ($g = 10 thin "m/s"^2$). Tính khoảng cách giữa hai viên bi sau khi viên thứ hai rơi được 1 s và 2 s.], [$d = 5 (t + 1)^2 - 5 t^2 = 10 t + 5$ (tăng đều theo thời gian): $15 thin "m"$ và $25 thin "m"$.]),
  ([Từ độ cao $25 thin "m"$, ném một vật thẳng đứng lên với $v_0 = 20 thin "m/s"$ ($g = 10 thin "m/s"^2$). Tìm thời gian từ lúc ném đến lúc chạm đất và tốc độ chạm đất.], [$t^2 - 4 t - 5 = 0$, nên $t = 5 thin "s"$; tốc độ chạm đất $30 thin "m/s"$ (kiểm tra: $v^2 = 400 + 2 dot 10 dot 25 = 900$).]),
)

== A5. Đồ thị chuyển động — đọc và chuyển đổi #vp-level(1)

Đồ thị là công cụ mạnh nhất của động học: một hình vẽ thay được cả trang tính toán. Có *ba đồ thị* là $x(t)$, $v(t)$, $a(t)$, và *hai thao tác* để đi giữa chúng:

#vp-knowledge-box(
  type: "theorem",
  title: "Quy tắc độ dốc và diện tích",
  color: mau-chinh,
  content: [
    - *Đi xuống bằng độ dốc (đạo hàm):* độ dốc tiếp tuyến của đồ thị $x(t)$ bằng $v$; độ dốc của đồ thị $v(t)$ bằng $a$.
    - *Đi lên bằng diện tích (tích phân):* diện tích dưới đồ thị $v(t)$ bằng độ dịch chuyển $Delta x$; diện tích dưới đồ thị $a(t)$ bằng độ biến thiên vận tốc $Delta v$.
    - Diện tích nằm *dưới* trục thời gian được tính là âm.
  ],
)

#vp-figure(
  hinh-a-ba-do-thi(),
  caption: [Hình A5. Bộ ba đồ thị của chuyển động nhanh dần đều: tiếp tuyến (đỏ) của đồ thị $x(t)$ có độ dốc bằng vận tốc tại $t_1$.],
)

#vp-callout(kind: "tip", title: [Cách đọc nhanh một đồ thị])[
  - *Đồ thị $x(t)$:* đoạn đi lên thì $v > 0$, đi xuống thì $v < 0$. Điểm cao nhất hoặc thấp nhất là lúc vật *đổi chiều* ($v = 0$). Đường cong lõm lên trên thì $a > 0$, lõm xuống thì $a < 0$. Độ dốc của *cát tuyến* nối hai điểm bằng vận tốc trung bình giữa hai thời điểm đó.
  - *Đồ thị $v(t)$:* điểm cắt trục $t$ là lúc đổi chiều. Quãng đường bằng tổng các diện tích *không kể dấu*.
  - *Bài có nhiều giai đoạn* (tăng tốc, chạy đều, hãm phanh): hãy vẽ đồ thị $v(t)$ rồi tính diện tích các hình thang và tam giác. Cách này nhanh và ít sai hơn áp dụng công thức cho từng đoạn.
]

#vp-callout(kind: "trap")[
  - *Đồ thị $x(t)$ không phải là quỹ đạo.* Đồ thị $x(t)$ cong vẫn có thể là chuyển động trên một đường thẳng.
  - *Hai đồ thị $v(t)$ cắt nhau không có nghĩa là hai xe gặp nhau.* Giao điểm đó chỉ cho biết hai xe *cùng vận tốc*, và đó thường là lúc khoảng cách giữa hai xe *lớn nhất hoặc nhỏ nhất*. Hai xe chỉ gặp nhau khi hai đồ thị $x(t)$ cắt nhau.
]

#vp-example(num: "A5.1")[Đồ thị vận tốc của một thang máy gồm ba đoạn: từ 0 đến 4 s vận tốc tăng đều từ $0$ đến $8 thin "m/s"$; từ 4 s đến 10 s vận tốc không đổi; từ 10 s đến 14 s vận tốc giảm đều về $0$. Tìm gia tốc của từng giai đoạn, quãng đường đi được và tốc độ trung bình.][
  Gia tốc là độ dốc của từng đoạn: $a_1 = 8 / 4 = 2 thin "m/s"^2$, $a_2 = 0$, $a_3 = -8 / 4 = -2 thin "m/s"^2$.

  Quãng đường là diện tích hình thang: $s = frac(1, 2) dot 4 dot 8 + 6 dot 8 + frac(1, 2) dot 4 dot 8 = 16 + 48 + 16 = 80 thin "m"$ (hoặc tính nhanh: $frac(14 + 6, 2) dot 8 = 80 thin "m"$). Tốc độ trung bình $v_"tb" = 80 / 14 approx "5,71" thin "m/s"$.
]

#vp-example(num: "A5.2")[Xe A chạy đều với $10 thin "m/s"$ vượt qua xe B đang đứng yên. Đúng lúc đó xe B khởi hành nhanh dần đều cùng chiều với gia tốc $1 thin "m/s"^2$. Tìm khoảng cách lớn nhất giữa hai xe trước khi B đuổi kịp A, và thời điểm B đuổi kịp A.][
  Lúc đầu A nhanh hơn nên khoảng cách tăng dần. Khi B nhanh hơn A thì khoảng cách bắt đầu giảm. Vì vậy khoảng cách *lớn nhất khi hai xe có cùng vận tốc*: $1 dot t = 10$, tức $t = 10 thin "s"$. Khi đó
  $ d_max = x_A - x_B = 10 dot 10 - frac(1, 2) dot 1 dot 10^2 = 50 thin "m". $
  (Trên đồ thị $v(t)$, $d_max$ chính là diện tích tam giác nằm giữa hai đồ thị, từ 0 đến 10 s.) B đuổi kịp A khi $10 t = frac(1, 2) t^2$, tức $t = 20 thin "s"$.
]

#vp-practice(
  ([Một vật có $x = 4 + 6 t - t^2$ (m, s). Tìm thời điểm vật đổi chiều và quãng đường vật đi được từ 0 đến 5 s.], [Vật đổi chiều lúc $t = 3 thin "s"$. Ta có $x(0) = 4$, $x(3) = 13$, $x(5) = 9$, nên $s = 9 + 4 = 13 thin "m"$ (còn độ dịch chuyển là $5 thin "m"$).]),
  ([Một vật xuất phát từ trạng thái nghỉ, có gia tốc $2 thin "m/s"^2$ trong 3 s đầu và $-1 thin "m/s"^2$ trong 6 s tiếp theo. Tìm vận tốc lúc $t = 9 thin "s"$ và quãng đường đi được.], [Diện tích dưới đồ thị $a(t)$ cho $v(9) = 6 - 6 = 0$. Diện tích dưới đồ thị $v(t)$ cho $s = 9 + 18 = 27 thin "m"$.]),
  ([Chứng minh rằng nếu đồ thị $v(t)$ là một đường thẳng thì vận tốc trung bình bằng vận tốc tức thời ở *giữa* khoảng thời gian.], [Diện tích hình thang bằng đường trung bình nhân với chiều cao, mà đường trung bình chính là $v$ tại thời điểm giữa.]),
)

== A6. Tính tương đối của chuyển động và công thức cộng vận tốc #vp-level(1)

#vp-callout(kind: "insight")[
  Quỹ đạo và vận tốc *phụ thuộc vào hệ quy chiếu*. Đầu van của bánh xe đạp vạch một đường tròn đối với người ngồi trên xe, nhưng vạch một đường cong hình vòm (gọi là đường cycloid) đối với mặt đường. Giọt mưa rơi thẳng đứng đối với mặt đất nhưng lại rơi xiên đối với người đang chạy. Biết chọn hệ quy chiếu khéo là kĩ năng quan trọng bậc nhất của người giải bài động học.
]

#vp-knowledge-box(
  type: "theorem",
  title: "Công thức cộng vận tốc",
  color: mau-chinh,
  content: [
    Gọi 1 là vật, 2 là hệ quy chiếu chuyển động (ví dụ dòng nước), 3 là hệ quy chiếu đứng yên (ví dụ bờ sông):
    $ bold(v)_(13) = bold(v)_(12) + bold(v)_(23). $
    Vận tốc của vật A *đối với* vật B (khi biết cả hai đối với đất) là $bold(v)_(A B) = bold(v)_A - bold(v)_B$. Ngoài ra $bold(v)_(12) = -bold(v)_(21)$.
    - Hai vận tốc cùng phương, cùng chiều: $v_(13) = v_(12) + v_(23)$. Cùng phương, ngược chiều: $v_(13) = |v_(12) - v_(23)|$.
    - Hai vận tốc vuông góc: $v_(13) = sqrt(v_(12)^2 + v_(23)^2)$. Góc bất kì: dùng định lí cosin.
  ],
)

#vp-callout(kind: "tip", title: [Nhớ công thức bằng "xích chỉ số"])[
  Các chỉ số nối với nhau như mắt xích: $(1 -> 2) + (2 -> 3) = (1 -> 3)$. Chỉ số "2" ở giữa bị "triệt tiêu", giống phép nhân phân số $frac(1, 2) dot frac(2, 3) = frac(1, 3)$. Xích dài hơn vẫn đúng: $bold(v)_(14) = bold(v)_(12) + bold(v)_(23) + bold(v)_(34)$.
]

=== Bài toán thuyền qua sông (Hình A6)

Sông rộng $d$, nước chảy với vận tốc $u$, thuyền chạy với vận tốc $v$ *đối với nước*.
- *Sang sông nhanh nhất:* hướng mũi thuyền *vuông góc* với bờ. Khi đó $t_min = d / v$ (dòng nước không làm thay đổi thời gian sang sông), nhưng thuyền bị trôi xuôi dòng một đoạn $x = u t_min = u d / v$.
- *Đi thẳng sang bờ đối diện* (chỉ làm được khi $v > u$): hướng mũi thuyền chếch ngược dòng, hợp với bờ một góc $alpha$ với $cos alpha = u / v$. Vận tốc đối với bờ là $v_b = sqrt(v^2 - u^2)$, và thời gian sang sông $t = frac(d, sqrt(v^2 - u^2))$.
- Khi $v < u$ thì không thể đi thẳng sang được. Muốn bị trôi ít nhất, xem *mẹo vòng tròn vận tốc* ở Phần B, trụ cột 2.

#vp-figure(
  hinh-a-qua-song(),
  caption: [Hình A6. Thuyền qua sông: $bold(v)$ là vận tốc thuyền đối với nước, $bold(u)$ là vận tốc nước đối với bờ, $bold(v)_b = bold(v) + bold(u)$ là vận tốc thuyền đối với bờ.],
)

#vp-callout(kind: "tip", title: [Ba mẹo "đổi hệ quy chiếu" kinh điển])[
  + *Xuôi – ngược dòng:* $v_"xuôi" = v + u$ và $v_"ngược" = v - u$, nên $v = frac(v_"xuôi" + v_"ngược", 2)$ và $u = frac(v_"xuôi" - v_"ngược", 2)$.
  + *Bài chiếc phao:* trong hệ quy chiếu gắn với *nước*, chiếc phao đứng yên và thuyền đi ra, đi về với cùng một tốc độ. Vì thế thời gian thuyền quay về tới phao *bằng đúng* thời gian thuyền đã đi ra xa phao.
  + *Hai vật chuyển động thẳng đều:* đứng trên vật 1 mà nhìn, vật 2 chuyển động thẳng đều với vận tốc $bold(v)_2 - bold(v)_1$. Khoảng cách nhỏ nhất giữa hai vật bằng khoảng cách từ vật 1 đến *đường thẳng* chứa quỹ đạo tương đối đó.
]

#vp-callout(kind: "trap")[
  - Đọc kĩ "vận tốc của thuyền" là vận tốc *đối với nước* hay *đối với bờ*.
  - Viết sai thứ tự phép trừ: vận tốc của mưa đối với người là $bold(v)_"mưa" - bold(v)_"người"$, không phải $bold(v)_"người" - bold(v)_"mưa"$.
  - Cộng *độ lớn* trong khi phải cộng *vectơ*: $v_(13) = v_(12) + v_(23)$ chỉ đúng khi hai vận tốc cùng phương, cùng chiều.
]

#vp-example(num: "A6.1")[Ca nô chạy xuôi dòng từ bến $A$ đến bến $B$ hết 2 giờ và chạy ngược lại hết 3 giờ, với $A B = 36 thin "km"$. Tìm vận tốc của ca nô đối với nước, vận tốc dòng nước, và thời gian để ca nô tắt máy trôi từ $A$ đến $B$.][
  Ta có $v_"xuôi" = 36 / 2 = 18 thin "km/h"$ và $v_"ngược" = 36 / 3 = 12 thin "km/h"$. Suy ra $v = frac(18 + 12, 2) = 15 thin "km/h"$ và $u = frac(18 - 12, 2) = 3 thin "km/h"$. Khi tắt máy, ca nô trôi theo nước, nên thời gian trôi là $t = 36 / 3 = 12 thin "h"$.

  *Công thức nhanh:* $t_"trôi" = frac(2 t_1 t_2, t_2 - t_1) = frac(2 dot 2 dot 3, 3 - 2) = 12 thin "h"$.
]

#vp-example(num: "A6.2")[Một người chèo thuyền ngược dòng. Khi đi qua dưới một cây cầu, người đó đánh rơi chiếc phao. Sau 30 phút người đó mới phát hiện, liền quay thuyền lại (tốc độ chèo đối với nước không đổi) và vớt được phao ở điểm cách cầu $3 thin "km"$ về phía hạ lưu. Tìm vận tốc dòng nước.][
  Xét trong hệ quy chiếu gắn với nước. Ở đó phao đứng yên, còn thuyền đi ra xa phao rồi quay về với cùng một tốc độ. Thuyền đi ra mất 30 phút, nên quay về cũng mất 30 phút, tổng cộng 1 giờ. Trong 1 giờ ấy phao trôi theo nước được $3 thin "km"$ so với cầu, do đó $u = 3 thin "km/h"$. Kết quả không phụ thuộc tốc độ chèo!
]

#vp-example(num: "A6.3")[Một con sông rộng $100 thin "m"$, nước chảy với $1 thin "m/s"$. Thuyền chạy với $2 thin "m/s"$ đối với nước. (a) Muốn sang sông nhanh nhất thì phải làm thế nào, mất bao lâu, bị trôi bao xa? (b) Muốn sang thẳng bờ đối diện thì phải hướng mũi thuyền thế nào, mất bao lâu?][
  (a) Hướng mũi thuyền vuông góc với bờ: $t = 100 / 2 = 50 thin "s"$; thuyền bị trôi $x = 1 dot 50 = 50 thin "m"$.

  (b) Chếch mũi thuyền ngược dòng một góc $alpha$ so với bờ, với $cos alpha = u / v = 1 / 2$, tức $alpha = 60 degree$. Vận tốc đối với bờ $v_b = sqrt(4 - 1) = sqrt(3) thin "m/s"$, nên $t = 100 / sqrt(3) approx "57,7" thin "s"$. Đi thẳng sang thì *lâu hơn* đi nhanh nhất, vì một phần vận tốc phải dùng để chống lại dòng nước.
]

#vp-example(num: "A6.4")[Hai ô tô chạy đều với cùng tốc độ $10 thin "m/s"$ trên hai con đường vuông góc, cùng hướng về giao lộ $O$. Lúc đầu xe A cách $O$ là $400 thin "m"$, xe B cách $O$ là $300 thin "m"$. Tìm khoảng cách nhỏ nhất giữa hai xe và thời điểm đạt được khoảng cách đó.][
  *Cách 1 (đại số).* Chọn trục $O x$ dọc đường của A, trục $O y$ dọc đường của B. Khi đó $A(-400 + 10 t, 0)$ và $B(0, -300 + 10 t)$:
  $ d^2 = (10 t - 400)^2 + (10 t - 300)^2 = 200 t^2 - 14000 t + 250000. $
  Đây là tam thức bậc hai, đạt nhỏ nhất tại $t = frac(14000, 400) = 35 thin "s"$, với $d_min^2 = 2500 + 2500 = 5000$, tức $d_min = 50 sqrt(2) approx "70,7" thin "m"$.

  *Cách 2 (hệ quy chiếu gắn với A).* Trong hệ quy chiếu này, B chuyển động thẳng đều với vận tốc $bold(v)_B - bold(v)_A = (-10, 10)$, xuất phát từ vị trí tương đối $(400, -300)$. Khoảng cách nhỏ nhất bằng khoảng cách từ A đến đường thẳng chứa quỹ đạo tương đối:
  $ d_min = frac(|400 dot 10 - (-300) dot (-10)|, 10 sqrt(2)) = frac(1000, 10 sqrt(2)) = 50 sqrt(2) thin "m". $
]

#vp-practice(
  ([Một người ngồi trên tàu đang chạy $36 thin "km/h"$ thấy các giọt mưa rơi hợp với phương thẳng đứng góc $30 degree$. Biết mưa rơi thẳng đứng đối với mặt đất. Tìm tốc độ của giọt mưa đối với đất và đối với tàu.], [Từ $tan 30 degree = 10 / v_m$: $v_m = 10 sqrt(3) approx "17,3" thin "m/s"$; tốc độ đối với tàu là $20 thin "m/s"$.]),
  ([Đứng yên trên thang cuốn thì người được đưa lên trong 1 phút. Thang đứng yên mà người tự đi lên thì mất 3 phút. Nếu người vừa đi lên vừa đứng trên thang cuốn đang chạy thì mất bao lâu?], [$t = frac(1, 1 / 1 + 1 / 3) = "0,75" "phút" = 45 thin "s"$.]),
  ([Máy bay bay với tốc độ $600 thin "km/h"$ đối với không khí, phải đến điểm cách $300 thin "km"$ về phía Bắc. Gió thổi về hướng Đông với $100 thin "km/h"$. Phải hướng mũi máy bay thế nào, và bay mất bao lâu?], [Hướng mũi lệch về phía Tây một góc có $sin = 1 / 6$ (khoảng $"9,6" degree$); tốc độ đối với đất $sqrt(600^2 - 100^2) approx 592 thin "km/h"$; thời gian khoảng $"30,4"$ phút.]),
  ([Sông rộng $300 thin "m"$, nước chảy $2 thin "m/s"$, thuyền chạy $1 thin "m/s"$ đối với nước. Hướng mũi thuyền vuông góc với bờ: tìm thời gian sang sông và độ trôi.], [$300 thin "s"$ và $600 thin "m"$. (Độ trôi nhỏ nhất có thể đạt được là $d sqrt(u^2 - v^2) / v approx 520 thin "m"$; xem Phần D, Bài 2.)]),
)

== A7. Chuyển động ném: ném ngang và ném xiên #vp-level(1)

#vp-callout(kind: "insight", title: [Nguyên lí độc lập của chuyển động])[
  Vật bị ném chỉ chịu trọng lực, mà trọng lực có phương thẳng đứng. Vì vậy:
  - Theo phương *ngang* không có gia tốc: vật chuyển động *thẳng đều* với $v_x$ không đổi.
  - Theo phương *thẳng đứng* gia tốc là $-g$: vật chuyển động *giống hệt vật ném thẳng đứng* (hoặc rơi tự do).

  Hai chuyển động thành phần diễn ra đồng thời và không ảnh hưởng gì đến nhau. Thí nghiệm kiểm chứng: cùng lúc thả rơi một viên bi và ném ngang một viên bi khác từ cùng độ cao, hai viên bi chạm đất *cùng một lúc*.
]

#vp-knowledge-box(
  type: "definition",
  title: "Ném ngang từ độ cao h với vận tốc v0",
  color: mau-chinh,
  content: [
    Chọn gốc tọa độ tại điểm ném, trục $O x$ nằm ngang, trục $O y$ hướng xuống:
    $ x = v_0 t, quad y = frac(1, 2) g t^2 quad arrow.r.double quad y = frac(g, 2 v_0^2) x^2 quad ("quỹ đạo là parabol"). $
    - Thời gian rơi $t = sqrt(frac(2 h, g))$ *không phụ thuộc $v_0$*. Tầm xa $L = v_0 sqrt(frac(2 h, g))$.
    - Vận tốc chạm đất: $v = sqrt(v_0^2 + 2 g h)$; hướng của vận tốc hợp với phương ngang một góc $theta$ với $tan theta = frac(v_y, v_x) = frac(g t, v_0)$.
  ],
)

#vp-callout(kind: "tip", title: [Ném ngang: "tan góc vận tốc gấp đôi tan góc độ dịch chuyển" (Hình A8)])[
  Gọi $beta$ là góc giữa độ dịch chuyển và phương ngang. Khi đó
  $ tan beta = frac(y, x) = frac(g t, 2 v_0) quad "và" quad tan theta = frac(g t, v_0) quad arrow.r.double quad tan theta = 2 tan beta. $
  Nói theo hình học: *đường kéo dài của vectơ vận tốc luôn cắt đường ngang qua điểm ném tại trung điểm $M$ của tầm xa*. Ứng dụng: ném ngang từ đỉnh một dốc nghiêng góc $beta$ thì vật chạm dốc sau thời gian $t = frac(2 v_0 tan beta, g)$, và góc của vận tốc lúc chạm dốc *không phụ thuộc $v_0$*.
]

#vp-figure(
  hinh-a-nem-ngang(),
  caption: [Hình A8. Ném ngang: đường kéo dài của vận tốc tại điểm chạm $P$ đi qua trung điểm $M$ của tầm xa, nên $tan theta = 2 tan beta$.],
)

#vp-knowledge-box(
  type: "definition",
  title: "Ném xiên từ mặt đất với vận tốc v0 hợp với phương ngang góc α",
  color: mau-chinh,
  content: [
    Các thành phần vận tốc ban đầu: $v_(0 x) = v_0 cos alpha$ và $v_(0 y) = v_0 sin alpha$. Chọn trục $O y$ hướng lên:
    $ x = v_0 cos alpha dot t, quad y = v_0 sin alpha dot t - frac(1, 2) g t^2 quad arrow.r.double quad y = x tan alpha - frac(g x^2, 2 v_0^2 cos^2 alpha). $
    $ t_"bay" = frac(2 v_0 sin alpha, g), quad H = frac(v_0^2 sin^2 alpha, 2 g), quad L = frac(v_0^2 sin 2 alpha, g), quad L_max = frac(v_0^2, g) "khi" alpha = 45 degree. $
  ],
)

#vp-figure(
  hinh-a-nem-xien(),
  caption: [Hình A7. Ném xiên: thành phần ngang $v_0 cos alpha$ giữ nguyên suốt quá trình, nên tại đỉnh vận tốc vẫn khác $0$.],
)

#vp-callout(kind: "tip", title: [Sáu kết quả nhanh của bài toán ném])[
  + *Hai góc ném phụ nhau* $alpha$ và $90 degree - alpha$ cho *cùng tầm xa*, vì $sin 2 alpha = sin(180 degree - 2 alpha)$. Góc lớn hơn cho quỹ đạo cao hơn và thời gian bay lâu hơn.
  + *Tỉ số độ cao và tầm xa:* $frac(H, L) = frac(tan alpha, 4)$. Ví dụ: muốn $H = L$ thì cần $tan alpha = 4$.
  + *Tốc độ tại đỉnh* bằng $v_0 cos alpha$; đó là tốc độ nhỏ nhất trên quỹ đạo, nhưng không bằng $0$.
  + *Tốc độ chạm đất* khi ném từ độ cao $h$: $v = sqrt(v_0^2 + 2 g h)$, *không phụ thuộc góc ném*. Lí do: $v_x$ giữ nguyên, còn $v_y^2 = v_(0 y)^2 + 2 g h$.
  + *Thời gian bay khi ném từ độ cao $h$:* $t = frac(v_(0 y) + sqrt(v_(0 y)^2 + 2 g h), g)$, không cần giải lại phương trình bậc hai.
  + *Đổi gốc nhìn:* nếu thấy phương trình rối, hãy đổi gốc tọa độ đến *đỉnh quỹ đạo*. Từ đó vật chuyển động như một vật ném ngang.
]

#vp-callout(kind: "trap")[
  - Cho rằng tại đỉnh $v = 0$. Thật ra chỉ $v_y = 0$, còn $v_x$ thì vẫn giữ nguyên.
  - Dùng $L = v_0^2 sin 2 alpha / g$ khi điểm ném và điểm rơi *không cùng độ cao*. Công thức này chỉ đúng khi hai điểm cùng độ cao. Ném từ trên cao xuống thì góc cho tầm xa lớn nhất *nhỏ hơn* $45 degree$ (xem Phần B, trụ cột 3).
  - Thay góc bằng độ vào các công thức gần đúng như $sin x approx x$, vốn đòi hỏi góc đo bằng radian.
]

#vp-example(num: "A7.1")[Từ độ cao $80 thin "m"$, ném ngang một vật với $v_0 = 30 thin "m/s"$ ($g = 10 thin "m/s"^2$). Tìm thời gian rơi, tầm xa, và độ lớn cùng hướng của vận tốc lúc chạm đất.][
  Thời gian rơi $t = sqrt(2 dot 80 / 10) = 4 thin "s"$; tầm xa $L = 30 dot 4 = 120 thin "m"$.

  Lúc chạm đất: $v_x = 30 thin "m/s"$, $v_y = g t = 40 thin "m/s"$, nên $v = sqrt(30^2 + 40^2) = 50 thin "m/s"$. Vận tốc hợp với phương ngang góc $theta$ với $tan theta = 4 / 3$, tức $theta approx 53 degree$. *Kiểm tra bằng mẹo:* $tan beta = 80 / 120 = 2 / 3$, và đúng là $tan theta = 2 tan beta = 4 / 3$.
]

#vp-example(num: "A7.2")[Một cầu thủ sút bóng với $v_0 = 20 thin "m/s"$ hợp với mặt sân góc $30 degree$ ($g = 10 thin "m/s"^2$, bỏ qua sức cản). Tìm thời gian bay, độ cao cực đại và tầm xa. Hỏi còn góc sút nào khác cho cùng tầm xa?][
  $v_(0 x) = 20 cos 30 degree = 10 sqrt(3) thin "m/s"$ và $v_(0 y) = 20 sin 30 degree = 10 thin "m/s"$. Do đó $t_"bay" = 2 dot 10 / 10 = 2 thin "s"$, $H = 10^2 / 20 = 5 thin "m"$, $L = 10 sqrt(3) dot 2 = 20 sqrt(3) approx "34,6" thin "m"$.

  Góc phụ $60 degree$ cho cùng tầm xa. Với góc này thì $H = 15 thin "m"$ và $t_"bay" = 2 sqrt(3) approx "3,46" thin "s"$: bóng bay cao hơn và lâu hơn.
]

#vp-example(num: "A7.3")[Từ đỉnh một con dốc nghiêng $30 degree$ so với phương ngang, ném ngang một vật với $v_0 = 10 thin "m/s"$ ($g = 10 thin "m/s"^2$). Sau bao lâu vật chạm mặt dốc, và điểm chạm cách đỉnh dốc bao xa?][
  Vật chạm dốc khi độ dịch chuyển của nó nằm trên mặt dốc, tức $tan beta = frac(y, x) = frac(g t, 2 v_0) = tan 30 degree$. Suy ra
  $ t = frac(2 v_0 tan 30 degree, g) = frac(2, sqrt(3)) approx "1,15" thin "s". $
  Theo phương ngang vật đi được $x = v_0 t approx "11,55" thin "m"$, nên khoảng cách dọc theo dốc là $l = x / cos 30 degree approx "13,3" thin "m"$.
]

#vp-practice(
  ([Máy bay bay ngang ở độ cao $2 thin "km"$ với $720 thin "km/h"$ và muốn thả hàng trúng mục tiêu trên mặt đất. Phải thả hàng khi máy bay còn cách mục tiêu bao xa theo phương ngang? ($g = 10 thin "m/s"^2$)], [$t = 20 thin "s"$, nên khoảng cách là $200 dot 20 = 4000 thin "m" = 4 thin "km"$.]),
  ([Ném xiên từ mặt đất với $v_0 = 10 thin "m/s"$, góc $45 degree$ ($g = 10 thin "m/s"^2$). Tìm $H$, $L$ và thời gian bay.], [$H = "2,5" thin "m"$; $L = 10 thin "m"$; $t = sqrt(2) approx "1,41" thin "s"$.]),
  ([Từ độ cao $15 thin "m"$, ném một vật xiên lên góc $30 degree$ với $v_0 = 10 thin "m/s"$ ($g = 10 thin "m/s"^2$). Tìm thời gian bay, tầm xa và tốc độ chạm đất.], [$t = frac(5 + sqrt(25 + 300), 10) = frac(1 + sqrt(13), 2) approx "2,30" thin "s"$; $L approx "19,9" thin "m"$; $v = sqrt(100 + 300) = 20 thin "m/s"$.]),
  ([Chứng minh rằng khi ném xiên từ mặt đất thì $H / L = tan alpha / 4$. Hỏi ném dưới góc nào thì độ cao cực đại bằng tầm xa?], [$tan alpha = 4$, tức $alpha approx 76 degree$.]),
  ([Ném ngang hai vật từ cùng một độ cao với $v_1 = 2 v_2$. Tìm tỉ số thời gian rơi và tỉ số tầm xa.], [Thời gian rơi bằng nhau (tỉ số 1); tầm xa tỉ lệ $2 : 1$.]),
)

== A8. Chuyển động tròn #vp-level(1)

=== Đo góc bằng radian

Góc ở tâm $phi$ chắn cung có độ dài $s$ trên đường tròn bán kính $R$ có số đo $phi = s / R$ (rad). Một vòng tròn ứng với $2 pi thin "rad" = 360 degree$, và $1 thin "rad" approx "57,3" degree$. *Mọi công thức của chuyển động tròn đều dùng radian.*

#vp-knowledge-box(
  type: "definition",
  title: "Chuyển động tròn đều",
  color: mau-chinh,
  content: [
    Chuyển động tròn đều là chuyển động trên đường tròn với *tốc độ không đổi*.
    - Tốc độ góc $omega = frac(Delta phi, Delta t)$ (rad/s); chu kì $T = frac(2 pi, omega)$ (s); tần số $f = 1 / T$ (Hz, số vòng mỗi giây). Nếu đề cho $n$ vòng/phút thì $omega = frac(2 pi n, 60)$.
    - Tốc độ dài $v = omega R$. Vận tốc luôn tiếp tuyến với quỹ đạo.
    - Gia tốc hướng tâm:
    $ a_(h t) = frac(v^2, R) = omega^2 R = omega v, $
    luôn hướng vào tâm quỹ đạo.
  ],
)

#vp-callout(kind: "proof", title: [Vì sao tốc độ không đổi mà vẫn có gia tốc hướng tâm?])[
  Gia tốc là độ biến thiên của *vectơ* vận tốc, mà trong chuyển động tròn đều thì *hướng* của vận tốc thay đổi liên tục. Trong thời gian ngắn $Delta t$, vectơ vận tốc quay được một góc $Delta phi = omega Delta t$ (bằng góc bán kính quét được). Đặt $bold(v)_1$ và $bold(v)_2$ chung gốc (Hình A9b), ta được một tam giác cân có hai cạnh bên bằng $v$ và góc ở đỉnh là $Delta phi$ nhỏ, nên cạnh đáy $|Delta bold(v)| approx v Delta phi$. Do đó:
  $ a = frac(|Delta bold(v)|, Delta t) = v frac(Delta phi, Delta t) = v omega = frac(v^2, R). $
  Khi $Delta t -> 0$, vectơ $Delta bold(v)$ vuông góc với $bold(v)$, tức là hướng vào tâm.
]

#vp-figure(
  hinh-a-tron(),
  caption: [Hình A9. (a) Trong chuyển động tròn đều, $bold(v)$ tiếp tuyến với quỹ đạo và $bold(a)$ hướng vào tâm. (b) Nguồn gốc của gia tốc hướng tâm. (c) Trong chuyển động tròn không đều, gia tốc có thêm thành phần tiếp tuyến.],
)

#vp-knowledge-box(
  type: "theorem",
  title: "Chuyển động tròn không đều",
  color: mau-chinh,
  content: [
    Gia tốc được tách thành hai thành phần vuông góc với nhau: *gia tốc tiếp tuyến* $a_t = frac(d v, d t)$ làm thay đổi *độ lớn* vận tốc, và *gia tốc pháp tuyến* $a_n = frac(v^2, R)$ làm thay đổi *hướng* vận tốc. Độ lớn gia tốc toàn phần là $a = sqrt(a_t^2 + a_n^2)$.

    *Chuyển động tròn biến đổi đều* (gia tốc góc $gamma$ không đổi, $a_t = gamma R$) có các công thức "song sinh" với chuyển động thẳng biến đổi đều, chỉ cần thay $x -> phi$, $v -> omega$, $a -> gamma$:
    $ omega = omega_0 + gamma t, quad phi = omega_0 t + frac(1, 2) gamma t^2, quad omega^2 - omega_0^2 = 2 gamma Delta phi. $
  ],
)

#vp-callout(kind: "tip", title: [Truyền động và bài toán kim đồng hồ])[
  - *Mọi điểm trên cùng một vật quay quanh một trục* có cùng $omega$, và tốc độ dài $v = omega r$ tỉ lệ với khoảng cách $r$ đến trục (Hình A10b).
  - *Hai bánh nối bằng dây curoa, xích, hoặc hai bánh răng ăn khớp với nhau:* các điểm trên vành có cùng tốc độ dài, nên $omega_1 R_1 = omega_2 R_2$. Với bánh răng thì $omega_1 N_1 = omega_2 N_2$, trong đó $N$ là số răng.
  - *Kim phút đuổi kim giờ:* đây là bài "đuổi nhau trên vòng tròn". Hãy dùng *tốc độ góc tương đối* $omega_p - omega_g$, giống hệt vận tốc tương đối trong bài hai xe. Kim phút quay $omega_p = 2 pi / 60$ rad/phút, kim giờ quay $omega_g = 2 pi / 720$ rad/phút, nên hai kim trùng nhau lặp lại sau $frac(2 pi, omega_p - omega_g) = frac(720, 11)$ phút.
]

#vp-figure(
  hinh-a-truyen-dong(),
  caption: [Hình A10. (a) Hai bánh nối bằng dây curoa có cùng tốc độ dài ở vành. (b) Các điểm trên cùng một vật quay có cùng tốc độ góc.],
)

#vp-callout(kind: "trap")[
  - Dùng $omega$ theo độ/s hoặc vòng/phút trong công thức $v = omega R$. Phải đổi sang rad/s.
  - Nhầm bán kính quỹ đạo với bán kính vật. Một điểm trên mặt đất ở vĩ độ $phi$ quay quanh trục Trái Đất theo đường tròn bán kính $R cos phi$, không phải $R$.
  - Cho rằng chuyển động tròn "đều" thì gia tốc bằng $0$.
]

#vp-example(num: "A8.1")[Một xe đạp có bánh đường kính $66 thin "cm"$, chạy với tốc độ $18 thin "km/h"$ và bánh lăn không trượt. Tìm tốc độ góc và số vòng quay mỗi phút của bánh xe, và gia tốc hướng tâm của một điểm trên vành bánh (xét trong hệ quy chiếu gắn với trục bánh).][
  Ta có $v = 5 thin "m/s"$ và $R = "0,33" thin "m"$. Tốc độ góc $omega = v / R approx "15,2" thin "rad/s"$; số vòng mỗi phút $n = frac(60 omega, 2 pi) approx 145$ vòng/phút. Gia tốc hướng tâm $a = v^2 / R = 25 / "0,33" approx "75,8" thin "m/s"^2$, tức gần gấp 8 lần $g$.
]

#vp-example(num: "A8.2")[Đĩa xích của một xe đạp có 48 răng, líp có 16 răng, bánh sau có bán kính $"0,35" thin "m"$. Người đạp làm đĩa quay đều 1 vòng/s. Tìm tốc độ của xe.][
  Đĩa và líp nối với nhau bằng xích, nên $omega_"líp" N_"líp" = omega_"đĩa" N_"đĩa"$, suy ra líp quay $48 / 16 = 3$ vòng/s. Bánh sau gắn cứng với líp nên cũng quay 3 vòng/s, tức $omega = 6 pi thin "rad/s"$. Tốc độ xe $v = omega R = 6 pi dot "0,35" approx "6,6" thin "m/s" approx "23,8" thin "km/h"$.
]

#vp-example(num: "A8.3")[Lúc 12 giờ, kim giờ và kim phút trùng nhau. Hỏi sau bao lâu hai kim lại trùng nhau lần tiếp theo? Lần đầu tiên chúng vuông góc với nhau là lúc nào?][
  Tốc độ góc tương đối là $omega_p - omega_g = 2 pi (frac(1, 60) - frac(1, 720)) = frac(11 dot 2 pi, 720)$ rad/phút. Để trùng nhau lần nữa, kim phút phải "đuổi" thêm $2 pi$, nên $t = frac(720, 11) approx "65,45"$ phút, tức khoảng 13 giờ 5 phút 27 giây. Để vuông góc lần đầu, kim phút cần vượt lên $pi / 2$, nên $t = frac(180, 11) approx "16,36"$ phút, tức khoảng 12 giờ 16 phút 22 giây.
]

#vp-practice(
  ([Một đĩa quay đều 300 vòng/phút. Tìm tốc độ góc, tốc độ dài và gia tốc của một điểm cách tâm $10 thin "cm"$.], [$omega = 10 pi approx "31,4" thin "rad/s"$; $v approx "3,14" thin "m/s"$; $a = omega^2 r approx "98,7" thin "m/s"^2$.]),
  ([Vệ tinh bay tròn sát mặt đất ($R = 6400 thin "km"$), gia tốc hướng tâm bằng $g = "9,8" thin "m/s"^2$. Tìm tốc độ và chu kì quay của vệ tinh.], [$v = sqrt(g R) approx "7,9" thin "km/s"$; $T approx 5080 thin "s" approx "84,6"$ phút.]),
  ([Bánh đà tăng tốc đều từ trạng thái nghỉ, sau 10 s đạt 600 vòng/phút. Tìm gia tốc góc và số vòng bánh đà quay được trong 10 s đó.], [$gamma = 2 pi approx "6,28" thin "rad/s"^2$; $phi = frac(1, 2) gamma t^2 = 100 pi thin "rad"$, tức 50 vòng.]),
  ([Một điểm trên xích đạo quay theo Trái Đất ($R = 6400 thin "km"$, chu kì 24 h). Tính tốc độ và gia tốc hướng tâm của điểm đó, và tốc độ của một điểm ở vĩ độ $60 degree$.], [$v approx 465 thin "m/s"$; $a approx "0,034" thin "m/s"^2$; ở vĩ độ $60 degree$ thì $v approx 233 thin "m/s"$.]),
  ([Bánh xe bán kính $R$ lăn không trượt, tâm chuyển động với tốc độ $v_0$. Tìm tốc độ (đối với mặt đất) của điểm cao nhất và của điểm tiếp xúc với mặt đất.], [Điểm cao nhất có tốc độ $2 v_0$, điểm tiếp xúc có tốc độ $0$. Đây là nền tảng của "tâm quay tức thời" ở Phần B, trụ cột 6.]),
)

== A9. Tổng kết Phần A — bảng công thức và quy trình giải bài #vp-level(1)

#align(center, table(
  columns: (auto, 1fr, 1fr),
  inset: (x: 7pt, y: 5pt),
  align: (left + horizon, left + horizon, left + horizon),
  stroke: 0.5pt + luma(70%),
  fill: (x, y) => if y == 0 { rgb("#e8f0f8") },
  [*Chuyển động*], [*Phương trình*], [*Mẹo then chốt*],
  [Thẳng đều], [$x = x_0 + v (t - t_0)$], [Dùng vận tốc tương đối để tìm $t_"gặp"$],
  [Biến đổi đều], [$v = v_0 + a t$; $x = x_0 + v_0 t + frac(1, 2) a t^2$; $v^2 - v_0^2 = 2 a s$], [Chọn công thức theo "đại lượng vắng mặt"; tính $t_"dừng"$ trước khi thay số],
  [Rơi tự do, ném đứng], [$y = v_0 t - frac(1, 2) g t^2$; $H = frac(v_0^2, 2 g)$], [Tính đối xứng; quy tắc số lẻ $1 : 3 : 5$],
  [Ném ngang], [$x = v_0 t$; $y = frac(1, 2) g t^2$], [$tan theta = 2 tan beta$],
  [Ném xiên], [$L = frac(v_0^2 sin 2 alpha, g)$; $H = frac(v_0^2 sin^2 alpha, 2 g)$], [Hai góc phụ nhau cho cùng tầm xa; $H / L = tan alpha / 4$],
  [Tròn đều], [$v = omega R$; $a = frac(v^2, R) = omega^2 R$], [Truyền động: cùng $v$ ở vành hoặc cùng $omega$ trên trục],
  [Cộng vận tốc], [$bold(v)_(13) = bold(v)_(12) + bold(v)_(23)$], [Đứng trên một vật mà nhìn vật kia],
))

#vp-callout(kind: "tip", title: [Quy trình 6 bước giải mọi bài động học])[
  + *Đọc đề và vẽ hình*, ghi rõ các dữ kiện, đổi mọi đại lượng về đơn vị SI.
  + *Chọn hệ quy chiếu:* gốc tọa độ, các trục, chiều dương, gốc thời gian, dùng chung cho cả bài.
  + *Chia giai đoạn:* nhận ra trong mỗi giai đoạn vật chuyển động kiểu gì.
  + *Viết phương trình*, nhớ dấu của vận tốc và gia tốc.
  + *Giải và chọn nghiệm hợp lí:* $t >= 0$; kiểm tra vật đã dừng hay đổi chiều chưa.
  + *Kiểm tra kết quả:* đơn vị có đúng không, độ lớn có hợp lí không, các trường hợp đặc biệt có cho kết quả quen thuộc không.
]

Đến đây học sinh đã có đủ nền tảng để học sâu hơn. Phần B không đưa ra kiến thức "mới" về bản chất. Nó dạy *cách nhìn mới*: đổi hệ quy chiếu khéo léo, dùng hình học thay cho đại số, dùng đồ thị thay cho tính toán, để những bài tưởng như rất khó có lời giải ngắn gọn.

#pagebreak()

// ============================================================================
// PHẦN B: TÁM TRỤ CỘT PHƯƠNG PHÁP NÂNG CAO
// ============================================================================
= PHẦN B. NÂNG CAO — TÁM TRỤ CỘT PHƯƠNG PHÁP

Động học ở trình độ học sinh giỏi tập trung vào việc *lựa chọn công cụ toán học, hệ quy chiếu và mô hình hình học tối ưu* để rút gọn bản chất chuyển động thay vì biến đổi đại số cồng kềnh. Dưới đây là tám trụ cột phương pháp luận cốt lõi. Mỗi trụ cột gồm khung kiến thức, khung *Chứng minh chi tiết* (để không phải tra cứu thêm ở nơi khác) và các mẹo áp dụng; công cụ đạo hàm, tích phân cần dùng đã được chuẩn bị ở mục A0.

== B1. Giải tích động học, phương pháp đồ thị và đảo ngược thời gian #vp-level(2)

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

#vp-callout(kind: "proof", title: [Vì sao $a = v frac(d v, d x)$ và cách dùng])[
  Coi $v$ là hàm của $x$, còn $x$ là hàm của $t$. Theo quy tắc đạo hàm hàm hợp (mục A0):
  $ a = frac(d v, d t) = frac(d v, d x) dot frac(d x, d t) = v frac(d v, d x). $
  Viết lại thành $v thin d v = a(x) thin d x$ rồi lấy tích phân hai vế, ta được $frac(v^2, 2) - frac(v_0^2, 2) = integral_(x_0)^x a thin d x$. Khi gia tốc không đổi, đây chính là công thức độc lập thời gian $v^2 - v_0^2 = 2 a s$ ở mục A3; công thức tích phân là dạng tổng quát của nó khi gia tốc thay đổi theo vị trí. Nếu đề cho gia tốc theo vận tốc, $a = a(v)$, thì tách biến theo một trong hai cách:
  $ d t = frac(d v, a(v)) quad ("để tìm thời gian"), quad quad d x = frac(v thin d v, a(v)) quad ("để tìm quãng đường"). $
  *Ví dụ nhỏ:* vật trượt trong chất lỏng với $a = -k v$. Tìm quãng đường: $d x = frac(v thin d v, -k v) = -frac(d v, k)$, nên vật đi được $s = v_0 / k$ đến khi dừng, một quãng hữu hạn. Tìm thời gian: $d t = -frac(d v, k v)$, nên $t = frac(1, k) ln frac(v_0, v) -> infinity$ khi $v -> 0$. Như vậy vật đi một quãng đường hữu hạn nhưng *không bao giờ dừng hẳn*.
]

*Các mẹo xử lý đồ thị và cực trị thời gian:*
- Độ dời $Delta x = integral_(t_1)^(t_2) v(t) thin d t$ bằng diện tích đại số dưới đường cong $v(t)$; độ biến thiên vận tốc $Delta v = integral_(t_1)^(t_2) a(t) thin d t$ bằng diện tích dưới đường cong $a(t)$; thời gian $t$ bằng diện tích dưới đồ thị $1 / v$ theo $x$.
- Ràng buộc $-a_2 <= a(t) <= a_1$ và $v <= v_max$ tương đương đồ thị $v(t)$ phải nằm gọn trong hình thang (hoặc tam giác) bao bởi hai cạnh có độ dốc $+a_1, -a_2$ và đường ngang $v = v_max$.
- *Mẹo đảo ngược thời gian:* Quá trình vật chuyển động chậm dần đều đến khi dừng lại tương đương hoàn toàn với quá trình đảo ngược thời gian — vật bắt đầu từ trạng thái nghỉ và tăng tốc với cùng độ lớn gia tốc.

#vp-callout(kind: "insight", title: [Vì sao đồ thị hình thang là nhanh nhất?])[
  Diện tích dưới đồ thị $v(t)$ chính là quãng đường $S$ đã cho. Muốn đi hết $S$ trong thời gian ngắn nhất thì *tại mọi thời điểm* vận tốc phải lớn nhất có thể. Có ba "trần" mà mọi đồ thị cho phép đều phải nằm dưới: đường tăng tốc dốc nhất (độ dốc $a_1$) đi ra từ gốc $(0, 0)$, đường hãm dốc nhất (độ dốc $-a_2$) đi tới điểm $(T, 0)$, và đường ngang $v = v_max$. Đồ thị nhanh nhất chạy sát cả ba trần. Một đồ thị khác có cùng thời gian $T$ sẽ nằm thấp hơn ở đâu đó, nên có diện tích nhỏ hơn và không đi hết được $S$ (đường đứt nét màu đỏ trên Hình 1b).
]

#vp-figure(
  hinh-do-thi-vt(),
  caption: [Hình 1. Đồ thị $v(t)$ tối ưu thời gian khi bị giới hạn gia tốc $a_1, a_2$ và tốc độ cực đại $v_max$.],
)

== B2. Chuyển hệ quy chiếu: Quán tính, rơi tự do và hệ quy chiếu quay #vp-level(2)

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

#vp-callout(kind: "proof", title: [Cơ sở của ba mẹo đổi hệ quy chiếu])[
  - *Hệ quy chiếu rơi tự do.* Lấy đạo hàm theo thời gian hai vế của $bold(v) = bold(v)' + bold(V)$, ta được $bold(a) = bold(a)' + bold(A)$. Mọi vật chỉ chịu trọng lực đều có $bold(a) = bold(g)$, nên nếu chọn $bold(A) = bold(g)$ thì $bold(a)' = bold(0)$. Nói cách khác, *mọi vật ném tự do chuyển động thẳng đều đối với nhau*. Đây là mẹo "hai vật cùng rơi" ở mục A4 viết cho trường hợp tổng quát. Nhờ đó, bài toán hai vật bay trong trọng trường gặp nhau hay va chạm quy về bài toán hai chất điểm chuyển động thẳng đều.
  - *Vòng tròn vận tốc.* Ta có $bold(v)_b = bold(u) + bold(v)$, trong đó $bold(u)$ cố định còn $|bold(v)| = v$ cố định. Đặt $bold(u)$ đi từ $O$ đến $C$; ngọn của $bold(v)_b$ trùng với ngọn của $bold(v)$ khi đặt $bold(v)$ tại $C$, nên nằm trên đường tròn tâm $C$, bán kính $v$. Khi $v < u$, góc giữa $bold(v)_b$ và $bold(u)$ lớn nhất khi tia $O T$ *tiếp xúc* với đường tròn. Vì tiếp tuyến vuông góc với bán kính $C T$, ta có $bold(v) perp bold(v)_b$, và góc lệch lớn nhất thỏa mãn $sin = v / u$.
  - *Hệ quy chiếu quay.* Một điểm đứng yên trên đĩa quay đều, ở vị trí $bold(r)$ so với tâm, có vận tốc độ lớn $omega r$, hướng vuông góc với $bold(r)$ theo chiều quay; viết gọn là $bold(omega) times bold(r)$. Nếu điểm đó còn chuyển động so với đĩa với vận tốc $bold(v)_("quay")$ thì theo công thức cộng vận tốc (mục A6): $bold(v)_("đất") = bold(v)_("quay") + bold(omega) times bold(r)$.
]

#vp-figure(
  hinh-vong-tron-van-toc(),
  caption: [Hình 2. Phương pháp vòng tròn vận tốc tìm hướng mũi thuyền để góc lệch $gamma$ nhỏ nhất khi $v < u$.],
)

== B3. Hình học ném xiên: Tam giác vận tốc, Parabol an toàn & Trọng trường hiệu dụng #vp-level(3)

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

#vp-callout(kind: "proof", title: [Tam giác vận tốc, parabol an toàn và trọng trường hiệu dụng])[
  *Tam giác vận tốc.* Từ $bold(v) = bold(v)_0 + bold(g) t$, ba vectơ $bold(v)_0$, $bold(g) t$ và $bold(v)$ khép kín thành một tam giác. Áp dụng công thức (4) của mục A3 cho từng thành phần, ta có $bold(r) = frac(bold(v)_0 + bold(v), 2) t$. Vậy vectơ $bold(r) / t$ chính là *trung tuyến* của tam giác. Diện tích tam giác bằng nửa độ lớn tích có hướng của hai cạnh. Vì $bold(g)$ thẳng đứng nên chỉ thành phần ngang $v_0 cos alpha$ của $bold(v)_0$ góp vào tích có hướng, và $v_0 cos alpha dot t = x$:
  $ S_Delta = frac(1, 2) |bold(v)_0 times bold(g) t| = frac(1, 2) (v_0 cos alpha) (g t) = frac(1, 2) g x. $
  Mặt khác $S_Delta = frac(1, 2) v_0 v sin gamma$, với $gamma$ là góc giữa $bold(v)_0$ và $bold(v)$. Suy ra $x = frac(v_0 v sin gamma, g)$: với $v_0$ và $v$ cho trước, độ dời ngang lớn nhất khi $gamma = 90 degree$.

  *Parabol an toàn.* Viết phương trình quỹ đạo (mục A7) theo ẩn $T = tan alpha$, dùng $frac(1, cos^2 alpha) = 1 + T^2$:
  $ y = x T - frac(g x^2, 2 v_0^2) (1 + T^2) quad arrow.l.r.double quad frac(g x^2, 2 v_0^2) T^2 - x T + (y + frac(g x^2, 2 v_0^2)) = 0. $
  Điểm $(x, y)$ tới được khi và chỉ khi tồn tại góc ném, tức phương trình bậc hai này có nghiệm $T$. Điều kiện là $Delta >= 0$:
  $ x^2 - frac(2 g x^2, v_0^2) (y + frac(g x^2, 2 v_0^2)) >= 0 quad arrow.l.r.double quad y <= frac(v_0^2, 2 g) - frac(g x^2, 2 v_0^2). $
  Khi $Delta > 0$ có *hai góc ném* tới cùng một điểm (một quỹ đạo thấp, một quỹ đạo cao). Khi $Delta = 0$ chỉ có một góc: điểm đó nằm đúng trên đường bao, và đó cũng là cách tới điểm ấy với $v_0$ nhỏ nhất. Đây chính là "phương pháp miền giá trị" ở mục A0.

  *Trọng trường hiệu dụng.* Nếu gia tốc toàn phần là một hằng số $bold(g)_("hd") = bold(g) + bold(a)_0$ thì mọi tính toán ở trên vẫn đúng khi thay $bold(g)$ bằng $bold(g)_("hd")$. Chỉ cần xoay hình cho $bold(g)_("hd")$ thẳng đứng; khi đó "mặt đất" trở thành một mặt phẳng nghiêng (xem Phần D, Bài 9).
]

== B4. Định lý dây cung đẳng thời và Nguyên lý Fermat – Khúc xạ Snell #vp-level(3)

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

#vp-callout(kind: "proof", title: [Định lí dây cung đẳng thời])[
  Xét dây cung $A B$ hợp với đường kính thẳng đứng $A C$ một góc $theta$. Tam giác $A B C$ nội tiếp nửa đường tròn nên vuông tại $B$, do đó $A B = A C cos theta = 2 R cos theta$. Trên máng $A B$, gia tốc dọc máng bằng thành phần của $bold(g)$ dọc theo máng, tức $g cos theta$. Vật xuất phát từ trạng thái nghỉ nên:
  $ 2 R cos theta = frac(1, 2) (g cos theta) t^2 quad arrow.r.double quad t = 2 sqrt(frac(R, g)), $
  không phụ thuộc $theta$. Như vậy *đường tròn có điểm cao nhất tại $A$ và bán kính $R$ là tập hợp các điểm tới được sau đúng thời gian $2 sqrt(R / g)$*. Đường tròn càng lớn thì thời gian càng dài.

  *Vì sao đường tròn tiếp xúc cho thời gian ngắn nhất?* Hãy tưởng tượng "thổi phồng" đường tròn từ điểm $A$. Điểm đầu tiên mà đường tròn chạm tới trên đường đích là điểm tới được sớm nhất. Mọi điểm khác của đường đích nằm ngoài đường tròn này, nên chỉ thuộc những đường tròn lớn hơn, tức cần thời gian dài hơn.

  *Fermat – Snell.* Lời giải bằng đạo hàm có ở Ví dụ 5. Ý nghĩa vật lí: ánh sáng truyền theo đường mất ít thời gian nhất, nên bài toán "chạy trên bờ rồi bơi" tối ưu có cùng lời giải với bài khúc xạ ánh sáng. Tỉ số $v_1 / v_2$ đóng vai trò chiết suất tỉ đối.
]

== B5. Không gian vận tốc (Đồ thị Hodograph) #vp-level(3)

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

#vp-callout(kind: "insight", title: [Vì sao "vận tốc" của điểm biểu diễn lại là gia tốc?])[
  Trong không gian vận tốc, "vị trí" của điểm biểu diễn là $bold(v)$, nên tốc độ thay đổi của "vị trí" ấy là $d bold(v) \/ d t = bold(a)$, giống như trong không gian thường vận tốc là $d bold(r) \/ d t$. Nhờ vậy mọi kĩ năng của động học thường (chuyển động thẳng đều, quỹ đạo, khoảng cách ngắn nhất) dùng lại được trong không gian vận tốc.

  *Ví dụ:* ném xiên không có lực cản thì $bold(a) = bold(g)$ không đổi, nên điểm biểu diễn "chuyển động thẳng đều" theo phương thẳng đứng với tốc độ $g$. Tốc độ nhỏ nhất trên quỹ đạo bằng khoảng cách từ gốc $O_v$ đến đường thẳng này, tức $v_0 cos alpha$, đúng như ở mục A7.
]

== B6. Liên kết động học, Tâm quay tức thời (ICR) và Vận tốc giao điểm #vp-level(2)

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

#vp-callout(kind: "proof", title: [Quy tắc hình chiếu và tâm quay tức thời])[
  *Hình chiếu vận tốc dọc thanh.* Độ dài $A B = ell$ không đổi, nên $(bold(r)_B - bold(r)_A)^2 = ell^2$. Lấy đạo hàm theo thời gian: $2 (bold(r)_B - bold(r)_A) dot (bold(v)_B - bold(v)_A) = 0$. Gọi $hat(e)$ là vectơ đơn vị dọc $A B$, ta được $bold(v)_A dot hat(e) = bold(v)_B dot hat(e)$. Nói đơn giản: *thanh không co giãn nên hai đầu không thể tiến lại gần hay ra xa nhau*.

  *Tâm quay tức thời.* Tại mỗi thời điểm, chuyển động phẳng của vật rắn là tổng của chuyển động tịnh tiến theo một điểm $A$ và chuyển động quay với tốc độ góc $omega$ quanh $A$: $bold(v)_P = bold(v)_A + bold(omega) times arrow(A P)$. Nếu $omega != 0$ thì luôn tìm được đúng một điểm $I$ có $bold(v)_I = bold(0)$. Điểm này nằm trên đường thẳng qua $A$ vuông góc với $bold(v)_A$, cách $A$ một đoạn $v_A / omega$. Khi đó $bold(v)_P = bold(omega) times arrow(I P)$: *tại thời điểm đó, mọi điểm của vật quay quanh $I$ như quanh một trục cố định*. Vì vậy $bold(v)_P perp I P$ và $v_P = omega dot I P$, nên $I$ nằm trên đường vuông góc với vận tốc của mọi điểm.

  Với bánh xe lăn không trượt (mục A8, Tự luyện 5), điểm tiếp xúc đứng yên nên nó chính là $I$. Điểm cao nhất cách $I$ một đoạn $2 R$, nên có tốc độ $omega dot 2 R = 2 v_0$.
]

#vp-knowledge-box(
  type: "warning",
  title: "Lưu ý quan trọng về gia tốc của tâm quay tức thời",
  content: [
    Tâm quay tức thời $I$ chỉ có *vận tốc* tức thời bằng $bold(0)$, nhưng *gia tốc* của nó nói chung khác $bold(0)$! Với bánh xe bán kính $R$ lăn không trượt ở vận tốc tâm $v_0$ không đổi, điểm tiếp xúc $I$ có gia tốc hướng tâm $a_I = v_0^2 / R$ hướng thẳng lên tâm $O$. Vì vậy chỉ dùng $I$ để phân tích vận tốc, không dùng $I$ như trục quay cố định để tính gia tốc.
  ],
)

== B7. Hệ tọa độ tự nhiên, Hệ tọa độ cực và Mẹo tính bán kính cong #vp-level(3)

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

#vp-callout(kind: "proof", title: [Gia tốc trong tọa độ cực và công thức bán kính cong])[
  Đặt $hat(e)_r = (cos phi, sin phi)$ và $hat(e)_phi = (-sin phi, cos phi)$. Lấy đạo hàm theo thời gian bằng quy tắc hàm hợp:
  $ frac(d hat(e)_r, d t) = dot(phi) (-sin phi, cos phi) = dot(phi) hat(e)_phi, quad quad frac(d hat(e)_phi, d t) = dot(phi) (-cos phi, -sin phi) = -dot(phi) hat(e)_r. $
  Từ $bold(r) = r hat(e)_r$ ta có $bold(v) = dot(r) hat(e)_r + r dot(phi) hat(e)_phi$. Lấy đạo hàm thêm một lần, dùng quy tắc đạo hàm của tích:
  $ bold(a) = dot.double(r) hat(e)_r + dot(r) dot(phi) hat(e)_phi + (dot(r) dot(phi) + r dot.double(phi)) hat(e)_phi - r dot(phi)^2 hat(e)_r = (dot.double(r) - r dot(phi)^2) hat(e)_r + (r dot.double(phi) + 2 dot(r) dot(phi)) hat(e)_phi. $
  *Kiểm tra:* với chuyển động tròn đều ($r = R$, $dot(phi) = omega$) ta được $bold(a) = -R omega^2 hat(e)_r$, đúng là gia tốc hướng tâm ở mục A8. Số hạng $2 dot(r) dot(phi)$ xuất hiện khi vật vừa ra xa tâm vừa quay, ví dụ hạt cườm trượt trên thanh quay (Phần D, Bài 15).

  *Bán kính cong tổng quát.* Gia tốc pháp tuyến là thành phần của $bold(a)$ vuông góc với $bold(v)$, nên $a_n = frac(|bold(v) times bold(a)|, v) = frac(|v_x a_y - v_y a_x|, v)$. Do đó:
  $ R = frac(v^2, a_n) = frac(v^3, |v_x a_y - v_y a_x|). $
  Với một đường cong $y(x)$, hãy gán cho nó chuyển động $x = t$. Khi đó $v_x = 1$, $a_x = 0$, $v_y = y'$, $a_y = y''$, và ta được ngay $R = frac((1 + y'^2)^(3 slash 2), |y''|)$.
]

== B8. Bài toán đuổi bắt và Chiến lược kiểm chứng kết quả #vp-level(2)

Trong bài toán đuổi bắt (vectơ vận tốc $bold(v)$ của vật đuổi luôn hướng về mục tiêu chuyển động đều với vận tốc $bold(u)$), tránh tìm phương trình quỹ đạo phức tạp; thay vào đó hãy chiếu vận tốc lên *đường nối hai vật* (tính $frac(d r, d t)$) và lên *phương chuyển động của mục tiêu* (tính $frac(d (Delta x), d t)$), rồi lấy tích phân để khử đại lượng trung gian $integral_0^T cos theta thin d t$.

#vp-callout(kind: "tip", title: [Khi nào dùng cách "chiếu lên hai phương rồi khử tích phân"?])[
  Dấu hiệu nhận biết:
  - Đề chỉ hỏi *thời gian* hoặc *quãng đường tổng*, không hỏi hình dạng quỹ đạo.
  - Có một đại lượng biến thiên phức tạp (ở đây là $cos theta$) xuất hiện trong *cả hai* phương trình.

  Cách làm: viết hai phương trình cho tốc độ thay đổi của khoảng cách và của một tọa độ, lấy tích phân từ lúc đầu đến lúc cuối, rồi khử đại lượng chung $integral cos theta thin d t$. Ta không cần biết đại lượng đó bằng bao nhiêu tại từng thời điểm. Với các bài đối xứng (ba hoặc bốn vật đuổi nhau trên đa giác đều), chỉ cần phương trình khoảng cách là đủ, vì tốc độ thu hẹp khoảng cách không đổi (Phần D, Bài 7).
]

#v(14pt)
#vp-note(title: "Kỹ năng kiểm chứng nhanh kết quả giải tích")[
  Sau khi thu được biểu thức cuối cùng, luôn thực hiện ba bước kiểm tra:
  1. *Phân tích thứ nguyên:* Đảm bảo hai vế cùng đơn vị; mọi đối số của $sin, cos, ln, exp$ đều không thứ nguyên.
  2. *Trường hợp giới hạn:* Cho các tham số tiến về $0, infinity$ hoặc giá trị biên (ví dụ $beta -> 0$, $beta -> 90 degree$, $k -> 0$, $u -> v$) để đối chiếu trực giác vật lý.
  3. *Tính đối xứng:* Nếu hai đại lượng đóng vai trò đối xứng (như $a_1, a_2$ trong bài toán đồ thị), biểu thức kết quả phải bất biến khi hoán đổi chúng.
]

#v(10pt)
#vp-knowledge-box(
  type: "definition",
  title: "Bảng chọn phương pháp nhanh — đọc dấu hiệu trong đề",
  color: mau-chinh,
  content: [
    #set par(justify: false)
    #table(
      columns: (1.25fr, 1fr),
      inset: (x: 7pt, y: 5pt),
      stroke: 0.5pt + luma(72%),
      fill: (x, y) => if y == 0 { rgb("#dbe7f3") } else if calc.odd(y) { white } else { rgb("#f6f9fc") },
      [*Dấu hiệu trong đề*], [*Công cụ nên nghĩ tới*],
      [Giới hạn gia tốc, tốc độ; hỏi thời gian ngắn nhất], [Đồ thị $v(t)$ và diện tích — B1],
      [Gia tốc cho theo vị trí $a(x)$ hoặc theo vận tốc $a(v)$], [Đổi biến $a = v thin d v \/ d x$ — B1],
      [Chậm dần đến dừng; hỏi đoạn cuối], [Đảo ngược thời gian — A3, B1],
      [Hai vật cùng bay trong trọng trường; hỏi khoảng cách, va chạm], [Hệ quy chiếu rơi tự do — B2],
      [Vận tốc có độ lớn cố định, hướng tùy chọn (thuyền, đón đầu)], [Vòng tròn vận tốc — B2],
      [Ném với $v_0$ cho trước; hỏi tầm xa lớn nhất, $v_0$ nhỏ nhất, vùng tới được], [Tam giác vận tốc, parabol an toàn — B3],
      [Có thêm gia tốc không đổi (gió, điện trường, hệ quy chiếu có gia tốc)], [Trọng trường hiệu dụng — B3],
      [Máng thẳng nhanh nhất từ một điểm tới một đường], [Đường tròn dây cung đẳng thời — B4],
      [Hai miền có tốc độ khác nhau; hỏi đường đi nhanh nhất], [Fermat – Snell — B4],
      [Lực cản tỉ lệ $v$; hỏi vận tốc giới hạn, tầm xa], [Hodograph — B5],
      [Thanh, dây, bánh xe, ống chỉ; hỏi vận tốc các điểm], [Hình chiếu dọc thanh, tâm quay tức thời — B6],
      [Hỏi bán kính cong của quỹ đạo], [$R = v^2 \/ a_n$, gán chuyển động quen thuộc — B7],
      [Vật vừa quay quanh tâm vừa thay đổi khoảng cách tới tâm], [Tọa độ cực — B7],
      [Vật luôn hướng vận tốc về phía vật khác], [Chiếu lên đường nối rồi khử tích phân — B8],
    )
  ],
)

#pagebreak()

// ============================================================================
// PHẦN C: VÍ DỤ MINH HỌA NÂNG CAO (10 VÍ DỤ CHO TỪNG PHƯƠNG PHÁP)
// ============================================================================
= PHẦN C. VÍ DỤ MINH HỌA NÂNG CAO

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
// PHẦN D: BÀI TẬP VẬN DỤNG (15 BÀI TẬP CHỌN LỌC TỪ CƠ BẢN ĐẾN NÂNG CAO)
// ============================================================================
= PHẦN D. BÀI TẬP VẬN DỤNG

#vp-show-sol.update(false)
#vp-show-ans.update(false)
#vp-set-question-style(prefix: "Bài", lines: 0)
#vp-instructions(reset: true)[Vận dụng linh hoạt các phương pháp ở Phần B để giải 15 bài tập sau (mức độ tăng dần từ bồi dưỡng tỉnh đến chọn đội tuyển HSG Quốc gia). Luôn kiểm tra thứ nguyên và các trường hợp giới hạn cho mọi kết quả.]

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
