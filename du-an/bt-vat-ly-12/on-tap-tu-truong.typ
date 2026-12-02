// Ôn tập Chương III. Từ trường — Vật lí 12, Chương trình GDPT 2018 (theo SGK Kết nối tri thức, Bài 14–20),
// bổ sung kiến thức nâng cao từ MIT 8.02 (chương 8–10) và tài liệu HSG của dự án.
// Bản giáo viên (có đáp án, lời giải): typst compile du-an/bt-vat-ly-12/on-tap-tu-truong.typ --root .
// Bản học sinh (chỉ có bảng đáp án):   typst compile du-an/bt-vat-ly-12/on-tap-tu-truong.typ --root . --input loi-giai=khong
// Lưu ý gõ số thập phân dấu phẩy trong công thức: đặt số trong ngoặc khi đứng cạnh "/" hoặc "^", ví dụ (0,5)/2, (0,2)^2.
#import "../../vietphys.typ": *

// Cấu hình trang riêng của tài liệu (trước đây dùng chung cau-hinh.typ của bt-dien-tu).
#let co-loi-giai = sys.inputs.at("loi-giai", default: "co") != "khong"
#let on-tap-page = (
  font: "Times New Roman", font-size: 11pt,
  margin: (x: 19mm, top: 22mm, bottom: 20mm),
  leading: 0.5em, header-ascent: 8pt, footer-descent: 8pt,
  theme-preset: "ocean", hierarchy: "standalone",
  heading-theme: vp-heading-theme-native.with(paragraph-indent: 0pt, numbering: none),
)
#let on-tap-questions = (
  show-solutions: co-loi-giai, show-answers: co-loi-giai,
  show-sources: false, show-levels: false,
  q-spacing: 9pt, stem-spacing: 6pt,
  keep-together: ("mcq", "tf", "short"),
)
#let on-tap-footer = vp-footer(
  center-text: context counter(page).display("1"),
  color: rgb("52636b"), line-width: 0.4pt,
)

#show: vp-workbook.with(
  title: "Ôn tập Chương III. Từ trường",
  page: on-tap-page,
  questions: on-tap-questions,
  header: vp-header(
    left-text: "Vật lí 12 — CT GDPT 2018",
    center-text: "CHƯƠNG III. TỪ TRƯỜNG",
    right-text: if co-loi-giai { "Bản có lời giải" } else { "Bản học sinh" },
    color: rgb("52636b"),
    line-width: 0.4pt,
  ),
  footer: on-tap-footer,
)

#let xanh = rgb("#124874")
#let do = rgb("#CF373D")
#let la = rgb("#1f7a4d")
#let cam = rgb("#c2410c")
#let xam = luma(40%)
#set par(first-line-indent: 0pt, justify: true)
#show math.equation.where(block: true): set block(above: 6pt, below: 6pt)
#show figure: set block(breakable: false)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(width: 100%, fill: xanh, inset: (x: 12pt, y: 9pt), radius: 3pt, below: 10pt,
    text(fill: white, size: 15pt, weight: "bold", it.body))
}
#show heading.where(level: 2): it => block(above: 14pt, below: 8pt,
  text(fill: xanh, size: 12.5pt, weight: "bold", it.body) + v(-7pt) + line(length: 100%, stroke: 0.6pt + xanh.lighten(50%)))
#show heading.where(level: 3): it => block(above: 10pt, below: 6pt, text(fill: xanh.darken(10%), size: 11pt, weight: "bold", it.body))

#let bang(cot: (1fr, 1fr), dau: (), can: left, ..o) = {
  set text(size: 10pt)
  set par(justify: false)
  set table.cell(breakable: false)
  table(
    columns: cot,
    align: (x, y) => if y == 0 { center + horizon } else { can + horizon },
    inset: (x: 6pt, y: 5pt),
    stroke: 0.4pt + luma(75%),
    fill: (x, y) => if y == 0 { xanh } else if calc.even(y) { rgb("#f3f7fb") },
    table.header(..dau.map(d => text(fill: white, weight: "bold", d))),
    ..o.pos(),
  )
}
#let khung(tieu-de, noi-dung, c: xanh) = block(
  width: 100%, breakable: false, fill: c.lighten(93%), stroke: (left: 3pt + c), inset: (x: 10pt, y: 7pt), above: 9pt, below: 9pt,
)[#text(fill: c, weight: "bold", tieu-de) #h(3pt) #noi-dung]
#let yeu-cau(body) = khung([Yêu cầu cần đạt (CT 2018).], c: la, body)
#let ghi-nho(body) = khung([Ghi nhớ.], c: xanh, body)
#let bay(body) = khung([Lỗi thường gặp.], c: do, body)
#let nang-cao-tag = vp-badge(fill: cam)[NÂNG CAO]
#let hinh(body, chu-thich) = figure(body, caption: text(size: 9.5pt, chu-thich), kind: image, supplement: none, numbering: none)
#let vi-du(ten, de, loi-giai) = {
  block(width: 100%, breakable: true, above: 11pt, below: 5pt)[#text(fill: xanh, weight: "bold")[Ví dụ #ten.] #de]
  block(width: 100%, breakable: true, fill: rgb("#f5f8fc"), stroke: (left: 2.5pt + xanh.lighten(35%)), inset: (x: 10pt, y: 7pt), below: 10pt)[
    #text(fill: xanh, weight: "bold")[Lời giải.] #loi-giai
  ]
}
#let phan-de(t) = block(sticky: true, above: 10pt, below: 6pt, text(fill: cam, weight: "bold", size: 10.5pt, t))

// Hình dùng lại từ du-an/tai-lieu-hsg/tu-truong.typ (đã kiểm tra chiều vectơ).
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


// ============================================================================
// TRANG ĐẦU
// ============================================================================
#vp-show-sol.update(co-loi-giai)
#vp-set-question-style(prefix: "Câu", lines: 0)
#vp-q-counter.update(0)

#align(center)[
  #text(size: 19pt, weight: "bold", fill: xanh)[ÔN TẬP CHƯƠNG III. TỪ TRƯỜNG]
  #v(-6pt)
  #text(size: 10.5pt, fill: xam)[Vật lí 12 #sym.dot.c Chương trình GDPT 2018 #sym.dot.c Bám sát SGK Kết nối tri thức (Bài 14 – Bài 20)]
]

#khung([Cách dùng tài liệu.])[
  Tài liệu viết theo từng bài học của SGK. Mỗi bài gồm năm mục:
  #grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 5pt,
    [*I. Kiến thức cơ bản*], [nội dung bắt buộc của chương trình, đủ cho đề kiểm tra và phần lớn đề thi tốt nghiệp;],
    [*II. Kiến thức nâng cao* #nang-cao-tag], [đào sâu bản chất và mở rộng cho học sinh khá, giỏi (thi đánh giá năng lực, học sinh giỏi);],
    [*III. Ghi nhớ*], [công thức và kết luận cần thuộc;],
    [*IV. Ví dụ minh họa*], [bài mẫu có lời giải chi tiết;],
    [*V. Luyện tập*], [câu hỏi theo ba dạng của đề thi tốt nghiệp THPT: trắc nghiệm nhiều phương án, đúng/sai, trả lời ngắn.],
  )
  Bảng đáp án cho toàn bộ phần luyện tập ở cuối tài liệu#if co-loi-giai [; lời giải chi tiết in ngay dưới từng câu].
]

#bang(
  cot: (auto, 1fr, 1fr),
  dau: ([Bài], [Nội dung chính], [Phần nâng cao]),
  [14. Từ trường], [Tương tác từ, cảm ứng từ, đường sức từ, quy tắc nắm tay phải], [Cảm ứng từ của dòng thẳng, dòng tròn, ống dây; nguyên lí chồng chất],
  [15. Lực từ. Cảm ứng từ], [$F = B I L sin alpha$, quy tắc bàn tay trái, đo $B$ bằng cân dòng điện], [Mômen lực lên khung dây, lực giữa hai dây song song, lực Lorentz],
  [16. Từ thông. Cảm ứng điện từ], [$Phi = B S cos alpha$, định luật Lenz, định luật Faraday], [Suất điện động của thanh chuyển động, điện lượng, đồ thị],
  [17. Máy phát điện xoay chiều], [$e = N B S omega sin omega t$, giá trị hiệu dụng, máy phát], [Máy phát nhiều cặp cực, ba pha, đọc đồ thị],
  [18. Ứng dụng cảm ứng điện từ], [Máy biến áp, sạc không dây, ghi ta điện, dòng Foucault], [Truyền tải điện năng đi xa, bếp từ],
  [19. Điện từ trường. Sóng điện từ], [Điện trường xoáy, điện từ trường, mô hình sóng điện từ], [Điện trường xoáy định lượng, hệ Maxwell, $E = c B$],
  [20. Ôn tập chương], [Bảng công thức tổng hợp, bảng đáp án], [],
)


// ============================================================================
// BÀI 14. TỪ TRƯỜNG
// ============================================================================
// Hình 14.1: đường sức từ của nam châm thẳng, hai cực khác tên, hai cực cùng tên (từ phổ).
// Vẽ bằng mô hình hai "từ tích" ±1 đặt gần hai đầu thanh (trường 1/r^2 như không gian 3 chiều):
// đường xuất phát từ cực N đi xuôi trường; đường vào cực S được dò ngược trường và chỉ giữ khi chạm biên khung.
#let hinh-14-nam-cham() = vp-canvas(length: 0.8cm, text-size: 8.8pt, {
  import vp-draw: *
  let mau(t) = if t == "N" { rgb("#e53935") } else { rgb("#1e63c4") }
  let thanh(x0, x1, trai, phai) = {
    let xm = (x0 + x1) / 2
    draw.rect((x0, -0.19), (xm, 0.19), fill: mau(trai), stroke: 0.6pt + luma(25%))
    draw.rect((xm, -0.19), (x1, 0.19), fill: mau(phai), stroke: 0.6pt + luma(25%))
    draw.content(((x0 + xm) / 2, 0), text(fill: white, weight: "bold", size: 8pt, trai))
    draw.content(((xm + x1) / 2, 0), text(fill: white, weight: "bold", size: 8pt, phai))
  }
  let duong-suc(cuc, cx, bx, by, n: 12) = {
    let huong(p) = {
      let (ex, ey) = (0, 0)
      for (c, q) in cuc {
        let (dx, dy) = (p.at(0) - c.at(0), p.at(1) - c.at(1))
        let r3 = calc.pow(dx * dx + dy * dy, 1.5)
        ex += q * dx / r3
        ey += q * dy / r3
      }
      let l = calc.sqrt(ex * ex + ey * ey)
      if l == 0 { (0, 0) } else { (ex / l, ey / l) }
    }
    let ngoai(p) = calc.abs(p.at(0) - cx) > bx or calc.abs(p.at(1)) > by
    let do-tim(p0, s, dich) = {
      let h = 0.025
      let p = p0
      let pts = (p,)
      let cham-bien = false
      for i in range(900) {
        let u = huong(p)
        let v = huong((p.at(0) + s * u.at(0) * h / 2, p.at(1) + s * u.at(1) * h / 2))
        p = (p.at(0) + s * v.at(0) * h, p.at(1) + s * v.at(1) * h)
        pts.push(p)
        if ngoai(p) { cham-bien = true; break }
        if cuc.any(((c, q)) => q == dich and dist(p, c) < 0.1) { break }
      }
      (pts, cham-bien)
    }
    let ve(pts, nguoc) = {
      draw.line(..pts, stroke: (paint: pal.bfield, thickness: 0.55pt, cap: "round"))
      let j = calc.min(calc.floor(pts.len() * 0.5), pts.len() - 2)
      let (a, b) = if nguoc { (pts.at(j + 1), pts.at(j)) } else { (pts.at(j), pts.at(j + 1)) }
      draw.line(a, b, stroke: 0.55pt + pal.bfield, mark: head(pal.bfield, size: 0.75))
    }
    for (c, q) in cuc {
      for k in range(n) {
        let p0 = polar(0.1, (k + 0.5) * 360deg / n, origin: c)
        if q > 0 {
          let (pts, b) = do-tim(p0, 1, -1)
          ve(pts, false)
        } else {
          let (pts, b) = do-tim(p0, -1, 1)
          if b { ve(pts, true) }
        }
      }
    }
  }
  // (a) nam châm thẳng
  duong-suc((((-0.75, 0), -1), ((0.75, 0), 1)), 0, 2.3, 1.9)
  thanh(-0.95, 0.95, "S", "N")
  draw.content((0, -2.3), text(size: 8.5pt)[(a) Nam châm thẳng])
  // (b) hai cực khác tên đặt gần nhau
  let cb = 5.25
  duong-suc((((cb - 1.9, 0), -1), ((cb - 0.6, 0), 1), ((cb + 0.6, 0), -1), ((cb + 1.9, 0), 1)), cb, 2.6, 1.9)
  thanh(cb - 2.05, cb - 0.45, "S", "N")
  thanh(cb + 0.45, cb + 2.05, "S", "N")
  draw.content((cb, -2.3), text(size: 8.5pt)[(b) Hai cực khác tên: hút nhau])
  // (c) hai cực cùng tên đặt gần nhau
  let cc = 10.85
  duong-suc((((cc - 1.9, 0), -1), ((cc - 0.6, 0), 1), ((cc + 0.6, 0), 1), ((cc + 1.9, 0), -1)), cc, 2.6, 1.9)
  thanh(cc - 2.05, cc - 0.45, "S", "N")
  thanh(cc + 0.45, cc + 2.05, "N", "S")
  draw.content((cc, -2.3), text(size: 8.5pt)[(c) Hai cực cùng tên: đẩy nhau])
})

// Hình 14.2: (a) đường sức từ của dòng điện thẳng (phối cảnh); (b) ống dây cắt dọc.
#let hinh-14-dong-dien() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  // ---- (a) dòng điện thẳng, chiều từ dưới lên ----
  let O = (0, 0)
  draw.line((0, -1.75), (0, 0), stroke: 1.7pt + pal.current)
  draw.line((-2.0, -0.6), (1.3, -0.6), (2.0, 0.6), (-1.3, 0.6), close: true, fill: rgb(219, 234, 254, 60%), stroke: 0.5pt + luma(55%))
  for (rx, ry) in ((0.45, 0.15), (0.85, 0.28), (1.25, 0.41)) {
    draw.circle(O, radius: (rx, ry), stroke: 0.8pt + pal.bfield)
    draw.arc(O, start: 292deg, stop: 318deg, radius: (rx, ry), anchor: "origin", stroke: 0.8pt + pal.bfield, mark: head(pal.bfield, size: 0.75))
    draw.arc(O, start: 112deg, stop: 138deg, radius: (rx, ry), anchor: "origin", stroke: 0.8pt + pal.bfield, mark: head(pal.bfield, size: 0.75))
  }
  draw.line((0, 0), (0, 1.9), stroke: 1.7pt + pal.current)
  draw.line((0.2, 0.75), (0.2, 1.45), stroke: 1pt + pal.current, mark: head(pal.current, size: 0.8))
  draw.content((0.45, 1.15), text(fill: pal.current)[$I$])
  draw.line((1.12, -0.2), (1.55, -1.05), stroke: 0.4pt + luma(40%))
  draw.content((1.75, -1.25), text(size: 8pt)[đường sức từ])
  draw.content((0, -2.35), text(size: 8.5pt)[(a) Dòng điện thẳng])
  // ---- (b) ống dây cắt dọc: phía trên dòng điện ra, phía dưới dòng điện vào ----
  let cx = 6.6
  for (y0, h) in ((0.3, 1.5), (0.42, 2.3)) {
    for s in (1, -1) {
      let p0 = (cx + 1.85, s * y0)
      let p3 = (cx - 1.85, s * y0)
      draw.bezier(p0, p3, (cx + 3.5, s * h), (cx - 3.5, s * h), stroke: 0.7pt + pal.bfield)
      let ym = s * (2 * y0 + 6 * h) / 8
      draw.line((cx + 0.06, ym), (cx - 0.06, ym), stroke: 0.7pt + pal.bfield, mark: head(pal.bfield, size: 0.75))
    }
  }
  for yy in (-0.2, 0, 0.2) { marked-line((cx - 1.85, yy), (cx + 1.85, yy), color: pal.bfield, width: 0.7pt, marks: (0.78,)) }
  for i in range(9) {
    let xx = cx - 1.6 + i * 0.4
    b-out((xx, 0.55), radius: 0.1, color: pal.current)
    b-in((xx, -0.55), radius: 0.1, color: pal.current)
  }
  draw.content((cx + 2.12, 0), text(fill: rgb("#e53935"), weight: "bold")[N])
  draw.content((cx - 2.12, 0), text(fill: rgb("#1e63c4"), weight: "bold")[S])
  draw.content((cx, -2.35), text(size: 8.5pt)[(b) Ống dây (cắt dọc theo trục)])
})

// Hình 14.3 (Ví dụ 14.2): hai dây dẫn thẳng dài vuông góc mặt phẳng hình, dòng ngược chiều.
#let hinh-14-hai-day() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let A = (0, 0)
  let Bw = (3.0, 0)
  let M = (1.5, 0)
  draw.circle(A, radius: 1.5, stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dashed"))
  draw.circle(Bw, radius: 1.5, stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dashed"))
  draw.line(A, Bw, stroke: 0.4pt + luma(50%))
  wire-section(A, dir: "out", label: $I_1$, pos: "south-west")
  wire-section(Bw, dir: "in", label: $I_2$, pos: "south-east")
  vector(M, (1.5, 0.8), label: $arrow(B)_1$, kind: "bfield", pos: "west")
  vector((1.5, 0.8), (1.5, 1.6), label: $arrow(B)_2$, kind: "bfield", pos: "west")
  dot(M, label: $M$, pos: "south-east")
  draw.content((3.3, 1.85), text(size: 8.5pt)[$arrow(B)_M = arrow(B)_1 + arrow(B)_2$])
  dimension(A, Bw, $d$, offset: -1.0)
})

= Bài 14. Từ trường

#yeu-cau[
  - Thực hiện thí nghiệm để mô tả được các hiện tượng chứng tỏ sự tồn tại của từ trường.
  - Nêu được từ trường là trường lực gây ra bởi dòng điện hoặc nam châm, là một dạng vật chất tồn tại xung quanh dòng điện hoặc nam châm, biểu hiện cụ thể là sự xuất hiện lực từ tác dụng lên dòng điện hay nam châm khác đặt trong nó.
  - Thực hiện thí nghiệm để biểu diễn từ phổ; vẽ được đường sức từ của nam châm thẳng, nam châm chữ U, dòng điện thẳng, ống dây.
]

== I. Kiến thức cơ bản

=== 1. Tương tác từ
- *Nam châm – nam châm:* mỗi nam châm có hai cực Bắc (N) và Nam (S). Các cực cùng tên đẩy nhau, khác tên hút nhau. Không thể tách riêng một cực: bẻ đôi nam châm luôn được hai nam châm mới, mỗi nam châm đều có đủ hai cực.
- *Dòng điện – nam châm* (thí nghiệm Oersted, 1820): dây dẫn có dòng điện làm kim nam châm đặt gần nó lệch khỏi hướng Bắc – Nam; đổi chiều dòng điện thì kim lệch theo chiều ngược lại.
- *Dòng điện – dòng điện:* hai dây dẫn song song có dòng điện *cùng chiều thì hút nhau, ngược chiều thì đẩy nhau*.

Tương tác giữa nam châm với nam châm, dòng điện với nam châm và dòng điện với dòng điện đều gọi là *tương tác từ*; lực tương tác gọi là *lực từ*.

=== 2. Từ trường và cảm ứng từ
- *Từ trường* là trường lực gây ra bởi dòng điện hoặc nam châm; là một dạng vật chất tồn tại xung quanh dòng điện hoặc nam châm, biểu hiện cụ thể là sự xuất hiện lực từ tác dụng lên một dòng điện hay một nam châm khác đặt trong nó.
- *Tính chất cơ bản:* từ trường tác dụng lực từ lên nam châm hay dòng điện đặt trong nó. Nhờ tính chất này, người ta dùng *nam châm thử* (kim nam châm nhỏ) để phát hiện từ trường.
- Từ trường tại mỗi điểm được đặc trưng bởi *vectơ cảm ứng từ* $arrow(B)$:
  - *phương:* trùng với trục của nam châm thử nằm cân bằng tại điểm đó;
  - *chiều:* quy ước là chiều từ cực Nam sang cực Bắc của nam châm thử;
  - *độ lớn:* điểm nào lực từ lên dòng điện (hay nam châm) lớn hơn thì $B$ lớn hơn; công thức định lượng ở Bài 15. Đơn vị: tesla (T).
- *Từ trường đều* là từ trường có $arrow(B)$ như nhau (cùng phương, chiều, độ lớn) tại mọi điểm; ví dụ: khoảng giữa hai cực của nam châm chữ U, trong lòng ống dây dài.

=== 3. Từ phổ và đường sức từ
Rắc mạt sắt quanh nam châm hay dòng điện: mỗi mạt sắt bị từ hóa thành một kim nam châm nhỏ và xếp thành các đường cong gọi là *từ phổ* — hình ảnh trực quan của từ trường.

*Đường sức từ* là những đường vẽ trong không gian có từ trường sao cho tiếp tuyến với nó tại mỗi điểm trùng với phương của vectơ cảm ứng từ tại điểm đó. Chiều của đường sức từ là chiều của vectơ cảm ứng từ. Đặc điểm:
+ Qua mỗi điểm trong từ trường chỉ vẽ được *một* đường sức từ (các đường sức không cắt nhau).
+ Các đường sức từ là những *đường cong khép kín* hoặc vô hạn ở hai đầu. Bên ngoài nam châm, đường sức đi ra ở cực Bắc, đi vào ở cực Nam; bên trong nam châm chúng đi từ cực Nam sang cực Bắc để khép kín.
+ Nơi từ trường mạnh, đường sức vẽ *mau* (dày) hơn; nơi từ trường yếu, đường sức vẽ *thưa* hơn.

#hinh(hinh-14-nam-cham(), [Hình 14.1. Đường sức từ (vẽ theo từ phổ): đường sức đi ra ở cực N, đi vào ở cực S.])

=== 4. Từ trường của dòng điện — quy tắc nắm tay phải
- *Dòng điện thẳng dài:* đường sức từ là những đường tròn đồng tâm nằm trong mặt phẳng vuông góc với dây, tâm nằm trên dây. Càng gần dây, đường sức càng mau.

  _Quy tắc nắm tay phải:_ giơ ngón cái của bàn tay phải hướng theo chiều dòng điện, khum bốn ngón tay kia xung quanh dây dẫn thì chiều từ cổ tay đến bốn ngón tay là chiều của đường sức từ.
- *Dòng điện tròn và ống dây:* khum bàn tay phải sao cho chiều từ cổ tay đến các ngón tay trùng với chiều dòng điện chạy qua các vòng dây thì ngón cái choãi ra chỉ chiều của đường sức từ *trong lòng* vòng dây (ống dây).
- Trong lòng ống dây dài, đường sức là những đường thẳng song song cách đều (từ trường đều); bên ngoài, đường sức giống của nam châm thẳng. Đầu ống dây có đường sức đi ra là cực Bắc.
- *Mẹo xác định mặt Bắc – mặt Nam:* nhìn vào một mặt của vòng dây (ống dây), nếu thấy dòng điện chạy *ngược chiều kim đồng hồ* thì đó là mặt *Bắc*, *cùng chiều kim đồng hồ* là mặt *Nam*.

#hinh(hinh-14-dong-dien(), [Hình 14.2. (a) Dòng điện hướng lên: nhìn từ trên xuống, đường sức quay ngược chiều kim đồng hồ; (b) ống dây: $times.o$ dòng điện đi vào, $dot.o$ dòng điện đi ra mặt phẳng hình.])

== II. Kiến thức nâng cao #nang-cao-tag

=== 1. Nguyên lí chồng chất từ trường
Nếu tại một điểm có nhiều từ trường do các nguồn khác nhau gây ra thì từ trường tổng hợp là tổng vectơ:
$ arrow(B) = arrow(B)_1 + arrow(B)_2 + dots + arrow(B)_n. $
Từ trường của một dây dẫn bất kì có thể coi là tổng từ trường của các đoạn rất nhỏ $I Delta arrow(l)$. Mỗi đoạn gây ra tại điểm cách nó $r$ một cảm ứng từ có độ lớn (định luật Biot – Savart)
$ Delta B = mu_0/(4 pi) (I Delta l sin theta)/r^2, quad mu_0 = 4 pi dot 10^(-7) thin "T" dot "m/A" quad "(hằng số từ)," $
với $theta$ là góc giữa đoạn dây và đường nối đoạn dây với điểm khảo sát. Hệ quả: $B$ tỉ lệ thuận với $I$ và giảm nhanh theo khoảng cách.

=== 2. Cảm ứng từ của dòng điện có hình dạng đặc biệt (trong không khí)
#bang(
  cot: (1.2fr, 1.5fr, 1.6fr),
  dau: ([Dòng điện], [Độ lớn $B$], [Ghi chú]),
  [Thẳng, dài vô hạn], [$B = 2 dot 10^(-7) I/r$], [$r$: khoảng cách từ điểm đến dây],
  [Tròn, $N$ vòng, tại tâm], [$B = 2 pi dot 10^(-7) (N I)/R$], [$R$: bán kính vòng dây],
  [Ống dây dài $l$, $N$ vòng], [$B = 4 pi dot 10^(-7) n I$, $n = N/l$], [$n$: số vòng trên một mét; $B$ đều trong lòng ống],
)
Các kết quả này suy ra từ định luật Biot – Savart (hoặc định luật Ampère $sum B Delta l = mu_0 I$ cho đường cong kín bao quanh dòng điện). Chiều của $arrow(B)$ luôn xác định bằng quy tắc nắm tay phải.

=== 3. Vì sao đường sức từ khép kín?
Điện trường tĩnh có "nguồn" là điện tích: đường sức xuất phát ở điện tích dương, kết thúc ở điện tích âm. Từ trường *không có* "từ tích" (không có cực từ đơn lẻ), nên đường sức từ không có điểm đầu, điểm cuối — chúng khép kín. Hệ quả quan trọng (dùng ở Bài 16): *từ thông qua một mặt kín bất kì luôn bằng 0* — mỗi đường sức đi vào mặt kín thì cũng đi ra khỏi nó.

=== 4. Từ trường Trái Đất. Vật liệu từ
- Trái Đất là một nam châm khổng lồ: cực Bắc địa lí nằm gần *cực Nam* của nam châm Trái Đất (vì thế cực Bắc của kim la bàn chỉ về phía Bắc). Cảm ứng từ ở mặt đất cỡ $(2 tilde 7) dot 10^(-5) thin "T"$; đường sức nghiêng so với mặt đất (độ từ khuynh), ở Việt Nam góc này nhỏ.
- Đặt lõi sắt vào ống dây, cảm ứng từ trong lòng tăng lên hàng trăm, hàng nghìn lần do lõi bị từ hóa mạnh (vật liệu *sắt từ*) — đó là *nam châm điện*. Các chất *thuận từ* (nhôm, oxi…) chỉ làm $B$ tăng rất ít; chất *nghịch từ* (đồng, bitmut, nước…) làm $B$ giảm rất ít.

#ghi-nho[
  Chiều $arrow(B)$ = chiều S #sym.arrow N của kim nam châm thử. Đường sức: không cắt nhau, khép kín, mau ở nơi từ trường mạnh, bên ngoài nam châm ra Bắc vào Nam. Dòng thẳng: đường tròn đồng tâm (nắm tay phải, ngón cái theo $I$). Ống dây: trong lòng đều, mặt thấy dòng ngược chiều kim đồng hồ là mặt Bắc.
  #nang-cao-tag $B_("thẳng") = 2 dot 10^(-7) I\/r$; $B_("tâm vòng") = 2 pi dot 10^(-7) N I\/R$; $B_("ống") = 4 pi dot 10^(-7) n I$; $arrow(B) = sum arrow(B)_i$.
]

#bay[
  (1) Nhầm chiều $arrow(B)$ là chiều N #sym.arrow S của kim nam châm. (2) Cho rằng đường sức từ "bắt đầu" ở cực N và "kết thúc" ở cực S — thực ra chúng khép kín qua lòng nam châm. (3) Cộng độ lớn các cảm ứng từ thay vì cộng vectơ.
]

== III. Ví dụ minh họa

#vi-du([14.1])[
  Một ống dây được quấn sao cho khi nhìn từ đầu bên phải, dòng điện trong các vòng dây chạy ngược chiều kim đồng hồ. (a) Đầu nào của ống dây là cực Bắc? (b) Đặt một kim nam châm nhỏ trong lòng ống dây và một kim khác ở phía trên, gần trung điểm của ống (bên ngoài). Cực Bắc của mỗi kim chỉ về phía nào?
][
  (a) Nhìn vào đầu bên phải thấy dòng điện ngược chiều kim đồng hồ nên đầu bên phải là mặt Bắc (N), đầu bên trái là cực Nam (S). Có thể kiểm tra bằng quy tắc nắm tay phải: bốn ngón tay theo chiều dòng điện thì ngón cái chỉ sang phải — đường sức trong lòng ống hướng sang phải và đi ra ở đầu phải (Hình 14.2b).

  (b) Kim nam châm nằm cân bằng theo chiều của $arrow(B)$ (S #sym.arrow N của kim). Trong lòng ống, $arrow(B)$ hướng sang phải nên cực Bắc của kim chỉ *sang phải*. Bên ngoài, đường sức đi ra ở đầu phải rồi vòng về đầu trái, nên ở phía trên trung điểm ống $arrow(B)$ hướng *sang trái*: cực Bắc của kim thứ hai chỉ sang trái.
]

#vi-du([14.2 #nang-cao-tag])[
  Hai dây dẫn thẳng dài, song song, đặt vuông góc với mặt phẳng hình, cách nhau $d = 10 thin "cm"$ trong không khí, mang hai dòng điện ngược chiều $I_1 = I_2 = 5 thin "A"$ (Hình 14.3). (a) Tính cảm ứng từ tại trung điểm $M$ của đoạn nối hai dây. (b) Kết quả thay đổi thế nào nếu hai dòng điện cùng chiều? (c) Tính cảm ứng từ tại điểm $N$ cách mỗi dây $10 thin "cm"$ khi hai dòng điện ngược chiều.
  #align(center, hinh-14-hai-day())
  #align(center, text(size: 9.5pt)[Hình 14.3])
][
  (a) Mỗi dòng điện gây ra tại $M$ ($r = 5 thin "cm"$):
  $ B_1 = B_2 = 2 dot 10^(-7) dot 5/(0,05) = 2 dot 10^(-5) thin "T". $
  Theo quy tắc nắm tay phải: $I_1$ hướng ra khỏi mặt phẳng hình nên đường sức quanh nó quay ngược chiều kim đồng hồ, tại $M$ (bên phải dây 1) $arrow(B)_1$ hướng lên; $I_2$ hướng vào nên đường sức quay cùng chiều kim đồng hồ, tại $M$ (bên trái dây 2) $arrow(B)_2$ cũng hướng lên. Hai vectơ cùng chiều:
  $ B_M = B_1 + B_2 = 4 dot 10^(-5) thin "T", quad "hướng vuông góc với đoạn nối hai dây." $
  (b) Nếu hai dòng điện cùng chiều thì $arrow(B)_1$ và $arrow(B)_2$ tại $M$ ngược chiều, cùng độ lớn: $B_M = 0$.

  (c) Tại $N$: $B_1 = B_2 = 2 dot 10^(-7) dot 5/(0,1) = 10^(-5) thin "T"$. Mỗi vectơ vuông góc với đường nối dây tương ứng với $N$; hai đường nối hợp nhau góc $60 degree$ (tam giác đều), và với hai dòng ngược chiều thì hai vectơ cảm ứng từ hợp nhau góc $120 degree$. Tổng hai vectơ cùng độ lớn hợp nhau $120 degree$ có độ lớn bằng mỗi vectơ:
  $ B_N = 2 B_1 cos 60 degree = 10^(-5) thin "T". $
  Thành phần song song với đường nối hai dây của hai vectơ triệt tiêu nhau, nên $arrow(B)_N$ vuông góc với đường nối hai dây, cùng hướng với $arrow(B)_M$.
]

== IV. Luyện tập

#phan-de[Phần I. Trắc nghiệm nhiều phương án]

#vp-question(
  [Từ trường *không* tồn tại xung quanh],
  options: ([nam châm vĩnh cửu.], [dây dẫn mang dòng điện.], [điện tích đứng yên.], [Trái Đất.]),
  ans: "C",
  sol: [Từ trường tồn tại quanh nam châm và quanh điện tích *chuyển động* (dòng điện). Điện tích đứng yên chỉ gây ra điện trường. Trái Đất là một nam châm khổng lồ. *Chọn C.*],
)

#vp-question(
  [Chiều của vectơ cảm ứng từ tại một điểm trong từ trường được quy ước là],
  options: ([chiều từ cực Nam sang cực Bắc của nam châm thử nằm cân bằng tại điểm đó.], [chiều từ cực Bắc sang cực Nam của nam châm thử nằm cân bằng tại điểm đó.], [chiều của lực từ tác dụng lên dòng điện đặt tại điểm đó.], [chiều của dòng điện gây ra từ trường.]),
  ans: "A",
  sol: [Theo quy ước (SGK): chiều của $arrow(B)$ là chiều từ cực Nam sang cực Bắc của nam châm thử. Lực từ lên dòng điện vuông góc với $arrow(B)$ nên C sai. *Chọn A.*],
)

#vp-question(
  [Phát biểu nào sau đây về đường sức từ là *sai*?],
  options: ([Qua mỗi điểm trong từ trường chỉ vẽ được một đường sức từ.], [Nơi từ trường mạnh thì đường sức từ được vẽ mau hơn.], [Các đường sức từ không cắt nhau.], [Đường sức từ là đường cong hở, xuất phát ở cực Bắc và kết thúc ở cực Nam của nam châm.]),
  ans: "D",
  sol: [Đường sức từ là đường cong *khép kín*: bên ngoài nam châm đi từ cực Bắc sang cực Nam, bên trong nam châm đi tiếp từ cực Nam sang cực Bắc. *Chọn D.*],
)

#vp-question(
  [Từ trường đều là từ trường có các đường sức từ],
  options: ([là những đường tròn đồng tâm.], [song song, cùng chiều và cách đều nhau.], [xuất hiện xung quanh dòng điện thẳng dài.], [mau dần theo chiều của đường sức.]),
  ans: "B",
  sol: [Từ trường đều có $arrow(B)$ như nhau tại mọi điểm nên đường sức song song (cùng phương), cùng chiều, cách đều (cùng độ lớn). Từ trường của dòng thẳng không đều. *Chọn B.*],
)

#vp-question(
  [Một dây dẫn thẳng dài đặt thẳng đứng, dòng điện chạy từ dưới lên. Điểm $M$ nằm trên mặt phẳng nằm ngang, ở phía Đông của dây. Vectơ cảm ứng từ do dòng điện gây ra tại $M$ hướng về phía],
  options: ([Tây.], [Đông.], [Nam.], [Bắc.]),
  ans: "D",
  sol: [Ngón cái chỉ lên trên theo dòng điện, bốn ngón khum lại cho đường sức quay *ngược chiều kim đồng hồ* khi nhìn từ trên xuống (Hình 14.2a). Đi ngược chiều kim đồng hồ từ điểm phía Đông thì hướng chuyển động là phía Bắc; $arrow(B)$ tại $M$ tiếp tuyến với đường tròn nên hướng về phía *Bắc*. *Chọn D.*],
)

#vp-question(
  [#nang-cao-tag Hai dây dẫn thẳng dài song song cách nhau $20 thin "cm"$ trong không khí, mang hai dòng điện cùng chiều $I_1 = I_2 = 10 thin "A"$. Điểm $M$ nằm trong mặt phẳng hai dây, ngoài khoảng giữa hai dây, cách dây 1 là $10 thin "cm"$ và cách dây 2 là $30 thin "cm"$. Cảm ứng từ tại $M$ có độ lớn],
  options: ($1,33 dot 10^(-5) thin "T"$, $2,67 dot 10^(-5) thin "T"$, $4,0 dot 10^(-5) thin "T"$, $0$),
  ans: "B",
  sol: [
    $B_1 = 2 dot 10^(-7) dot 10/(0,1) = 2 dot 10^(-5) thin "T"$, $B_2 = 2 dot 10^(-7) dot 10/(0,3) approx 0,67 dot 10^(-5) thin "T"$. Với hai dòng cùng chiều, tại điểm nằm *ngoài* khoảng giữa hai dây, hai vectơ cùng chiều (ở giữa hai dây thì ngược chiều): $B = B_1 + B_2 approx 2,67 dot 10^(-5) thin "T"$. *Chọn B.* _Bẫy:_ $1,33 dot 10^(-5)$ là trừ hai giá trị như thể $M$ nằm giữa hai dây.
  ],
)

#phan-de[Phần II. Trắc nghiệm đúng/sai]

#vp-question(
  [Một ống dây dài $20 thin "cm"$ gồm $1000$ vòng quấn đều, đặt trong không khí, có dòng điện $0,5 thin "A"$ chạy qua.],
  type: "tf",
  statements: (
    [Trong lòng ống dây (xa hai đầu), các đường sức từ là những đường thẳng song song cách đều.],
    [Đầu ống dây mà khi nhìn vào thấy dòng điện chạy cùng chiều kim đồng hồ là cực Bắc.],
    [#nang-cao-tag Cảm ứng từ trong lòng ống dây có độ lớn khoảng $3,1 thin "mT"$.],
    [Nếu luồn một lõi sắt vào trong ống dây thì cảm ứng từ trong lòng ống giảm.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S"),
  sol: [
    a) Đúng: trong lòng ống dây dài từ trường đều. \
    b) Sai: thấy dòng điện cùng chiều kim đồng hồ là mặt *Nam*. \
    c) Đúng: $n = 1000/(0,2) = 5000$ vòng/m, $B = 4 pi dot 10^(-7) dot 5000 dot 0,5 approx 3,14 dot 10^(-3) thin "T"$. \
    d) Sai: lõi sắt bị từ hóa mạnh làm cảm ứng từ *tăng* rất nhiều (nam châm điện).
  ],
)

#phan-de[Phần III. Trắc nghiệm trả lời ngắn]

#vp-question(
  [#nang-cao-tag Một dây dẫn thẳng dài đặt trong không khí có dòng điện $5 thin "A"$. Cảm ứng từ tại điểm cách dây $4 thin "cm"$ bằng bao nhiêu micrôtesla (μT)?],
  type: "short", ans: "25",
  sol: [$B = 2 dot 10^(-7) dot 5/(0,04) = 2,5 dot 10^(-5) thin "T" = 25 thin "μT"$. *Đáp án: 25.*],
)

#vp-question(
  [#nang-cao-tag Một khung dây tròn bán kính $10 thin "cm"$ gồm $50$ vòng dây đặt trong không khí. Để cảm ứng từ tại tâm khung bằng $3,14 dot 10^(-4) thin "T"$ thì cường độ dòng điện qua mỗi vòng dây bằng bao nhiêu ampe (làm tròn đến hàng phần mười)?],
  type: "short", ans: "1,0",
  sol: [$I = (B R)/(2 pi dot 10^(-7) N) = (3,14 dot 10^(-4) dot 0,1)/(2 pi dot 10^(-7) dot 50) approx 1,0 thin "A"$. *Đáp án: 1,0.*],
)


// ============================================================================
// BÀI 15. LỰC TỪ TÁC DỤNG LÊN DÂY DẪN MANG DÒNG ĐIỆN. CẢM ỨNG TỪ
// ============================================================================
// Hình 15.1: dây dẫn giữa hai cực nam châm (B hướng từ N sang S, tức sang phải).
// (a) dòng điện vào trang: F = I(-z) x B(+x) hướng xuống; (b) dòng ra trang: F hướng lên;
// (c) dây trong mặt phẳng hình hợp với B góc alpha: F = I(cos a, sin a, 0) x (1,0,0) hướng vào trang.
#let hinh-15-luc-tu() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  let panel(cx, chieu) = {
    draw.rect((cx - 2.0, -1.05), (cx - 1.45, 1.05), fill: rgb("#e53935"), stroke: 0.6pt + luma(25%))
    draw.rect((cx + 1.45, -1.05), (cx + 2.0, 1.05), fill: rgb("#1e63c4"), stroke: 0.6pt + luma(25%))
    draw.content((cx - 1.72, 0), text(fill: white, weight: "bold")[N])
    draw.content((cx + 1.72, 0), text(fill: white, weight: "bold")[S])
    for yy in (-0.75, 0.75) { marked-line((cx - 1.45, yy), (cx + 1.45, yy), color: pal.bfield, width: 0.7pt, marks: (0.85,)) }
    marked-line((cx - 1.45, 0), (cx - 0.3, 0), color: pal.bfield, width: 0.7pt, marks: (0.55,))
    marked-line((cx + 0.3, 0), (cx + 1.45, 0), color: pal.bfield, width: 0.7pt, marks: (0.6,))
    draw.content((cx + 1.15, 1.0), text(fill: pal.bfield)[$arrow(B)$])
    wire-section((cx, 0), dir: chieu, radius: 0.17)
    if chieu == "in" {
      force((cx, -0.2), (cx, -1.15), label: $arrow(F)$, pos: "east")
    } else {
      force((cx, 0.2), (cx, 1.15), label: $arrow(F)$, pos: "east")
    }
  }
  panel(0, "in")
  draw.content((0, -1.65), text(size: 8.5pt)[(a) $I$ đi vào: $arrow(F)$ hướng xuống])
  panel(4.7, "out")
  draw.content((4.7, -1.65), text(size: 8.5pt)[(b) $I$ đi ra: $arrow(F)$ hướng lên])
  // (c)
  let cx = 9.5
  for yy in (-0.9, -0.3, 0.3, 0.9) { marked-line((cx - 1.9, yy), (cx + 1.9, yy), color: pal.bfield, width: 0.7pt, marks: (0.9,)) }
  draw.content((cx + 2.15, 0.9), text(fill: pal.bfield)[$arrow(B)$])
  let (a, b) = ((cx - 1.0, -1.05), (cx + 1.0, 1.05))
  let v = normal(a, b)
  draw.line(add(a, v, s: 0.06), add(b, v, s: 0.06), add(b, v, s: -0.06), add(a, v, s: -0.06), close: true, fill: materials.metal, stroke: 0.4pt + luma(40%))
  let o = add(lerp(a, b, 0.3), v, s: -0.24)
  let u = unit(a, b)
  draw.line(add(o, u, s: -0.25), add(o, u, s: 0.25), stroke: 1pt + pal.current, mark: head(pal.current, size: 0.7))
  draw.content(add(add(o, v, s: -0.22), u, s: -0.1), text(fill: pal.current)[$I$])
  draw.line((cx, 0), (cx + 1.0, 0), stroke: (paint: luma(35%), thickness: 0.5pt, dash: "dashed"))
  arc-mark((cx, 0), 0.6, 0deg, 46.4deg, label: $alpha$, label-gap: 0.2)
  b-in((cx, 0), radius: 0.15, color: pal.force)
  draw.content((cx + 0.95, -0.55), halo(text(fill: pal.force)[$arrow(F)$ vào]))
  draw.content((cx, -1.65), text(size: 8.5pt)[(c) $F = B I L sin alpha$])
})

// Hình 15.2: đồ thị F theo I (số liệu Ví dụ 15.2), đường thẳng qua gốc F = 0,1005 I.
#let hinh-15-do-thi() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let (sx, sy) = (5, 30)
  for k in range(1, 6) {
    draw.line((k * 0.2 * sx, 0), (k * 0.2 * sx, 3.3), stroke: 0.3pt + luma(85%))
    draw.line((0, k * 0.02 * sy), (5.6, k * 0.02 * sy), stroke: 0.3pt + luma(85%))
  }
  axes(origin: (0, 0), x: (0, 1.2), y: (0, 0.118), scale: (sx, sy), x-label: $I thin ("A")$, y-label: $F thin ("N")$, origin-label: $O$)
  for (k, nhan) in ((1, $0,2$), (2, $0,4$), (3, $0,6$), (4, $0,8$), (5, $1,0$)) {
    tag((k * 0.2 * sx, 0), nhan, pos: "south", gap: 0.12)
  }
  for (k, nhan) in ((1, $0,02$), (2, $0,04$), (3, $0,06$), (4, $0,08$), (5, $0,10$)) {
    tag((0, k * 0.02 * sy), nhan, pos: "west", gap: 0.1)
  }
  draw.line((0, 0), (1.1 * sx, 0.1005 * 1.1 * sy), stroke: 1.1pt + colors.red)
  for (i, f) in ((0.2, 0.021), (0.4, 0.039), (0.6, 0.062), (0.8, 0.079), (1.0, 0.101)) {
    draw.circle((i * sx, f * sy), radius: 0.07, fill: pal.current, stroke: none)
  }
})

// Hình 15.3 (Ví dụ 15.3): thanh treo bằng dây mảnh (nhìn dọc theo thanh), dòng điện đi vào trang,
// B thẳng đứng hướng lên => F = I(-z) x B(+y) hướng sang phải; P = 0,196 N, F = 0,1 N, T = 0,22 N.
#let hinh-15-thanh-treo() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  let T0 = (0, 2.6)
  let th = 27deg
  let R = (T0.at(0) + 2.2 * calc.sin(th), T0.at(1) - 2.2 * calc.cos(th))
  support((-0.8, 2.6), (1.4, 2.6), side: "up")
  draw.line(T0, (0, 0.1), stroke: (paint: luma(45%), thickness: 0.5pt, dash: "dashed"))
  draw.line(T0, R, stroke: 0.9pt + luma(30%))
  arc-mark(T0, 0.55, 270deg, 270deg + th, label: $theta$, label-gap: 0.2)
  for xx in (-1.3, 2.5) { marked-line((xx, -0.2), (xx, 2.3), color: pal.bfield, width: 0.8pt, marks: (0.6,)) }
  draw.content((2.75, 2.1), text(fill: pal.bfield)[$arrow(B)$])
  force(R, (R.at(0), R.at(1) - 1.0), label: $arrow(P)$, pos: "south")
  force(R, (R.at(0) + 0.51, R.at(1)), label: $arrow(F)$, pos: "east")
  force(R, (R.at(0) - 0.508, R.at(1) + 0.998), label: $arrow(T)$, pos: "east")
  wire-section(R, dir: "in", radius: 0.17)
})

// Hình 15.4: hai dây dẫn song song: (a) cùng chiều hút nhau; (b) ngược chiều đẩy nhau.
#let hinh-15-hai-day() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  current-wire((0, 0), (0, 2.6), label: $I_1$)
  current-wire((1.9, 0), (1.9, 2.6), label: $I_2$)
  force((0.08, 0.5), (0.8, 0.5), label: $arrow(F)_(21)$, pos: "north")
  force((1.82, 0.5), (1.1, 0.5), label: $arrow(F)_(12)$, pos: "south")
  b-in((2.4, 2.15), radius: 0.12)
  draw.content((2.85, 2.15), text(fill: pal.bfield)[$arrow(B)_1$])
  draw.content((0.95, -0.55), text(size: 8.5pt)[(a) Cùng chiều: hút nhau])
  current-wire((5.0, 0), (5.0, 2.6), label: $I_1$)
  current-wire((6.9, 2.6), (6.9, 0), label: $I_2$)
  force((4.92, 0.5), (4.2, 0.5), label: $arrow(F)_(21)$, pos: "north")
  force((6.98, 0.5), (7.7, 0.5), label: $arrow(F)_(12)$, pos: "north")
  draw.content((5.95, -0.55), text(size: 8.5pt)[(b) Ngược chiều: đẩy nhau])
})

= Bài 15. Lực từ tác dụng lên dây dẫn mang dòng điện. Cảm ứng từ

#yeu-cau[
  - Thực hiện thí nghiệm để mô tả được hướng của lực từ tác dụng lên đoạn dây dẫn mang dòng điện đặt trong từ trường.
  - Xác định được độ lớn và hướng của lực từ tác dụng lên đoạn dây dẫn mang dòng điện đặt trong từ trường.
  - Định nghĩa được cảm ứng từ $B$ và đơn vị tesla. Vận dụng được biểu thức $F = B I L sin theta$.
  - Thảo luận để thiết kế, lựa chọn và thực hiện phương án đo được (hoặc mô tả được phương pháp đo) cảm ứng từ bằng cân "dòng điện".
]

== I. Kiến thức cơ bản

=== 1. Thí nghiệm
Treo một khung dây (cạnh dưới nằm ngang) vào đòn cân sao cho cạnh dưới nằm trong lòng nam châm điện. Khi cho dòng điện $I$ chạy qua khung, cạnh dưới chịu một lực từ $arrow(F)$ làm đòn cân lệch. Đổi chiều dòng điện (hoặc đổi chiều từ trường) thì lực từ đổi chiều. Kết quả: lực từ vuông góc với đoạn dây và vuông góc với đường sức từ (Hình 15.1).

=== 2. Đặc điểm của lực từ tác dụng lên đoạn dây dẫn
Đoạn dây dẫn thẳng dài $L$ mang dòng điện $I$, đặt trong từ trường đều $arrow(B)$, hợp với $arrow(B)$ góc $alpha$, chịu lực từ $arrow(F)$:
- *Điểm đặt:* trung điểm của đoạn dây.
- *Phương:* vuông góc với mặt phẳng chứa đoạn dây và $arrow(B)$.
- *Chiều:* theo *quy tắc bàn tay trái* — đặt bàn tay trái sao cho các đường sức từ hướng vào lòng bàn tay, chiều từ cổ tay đến các ngón tay trùng với chiều dòng điện, thì ngón cái choãi ra $90 degree$ chỉ chiều của lực từ.
- *Độ lớn* (định luật Ampère về lực từ):
  $ F = B I L sin alpha. $
  $F = 0$ khi dây song song với đường sức ($alpha = 0$ hoặc $180 degree$); $F_max = B I L$ khi dây vuông góc với đường sức.

#hinh(hinh-15-luc-tu(), [Hình 15.1. Lực từ lên dây dẫn đặt giữa hai cực nam châm; $times.o$ dòng điện đi vào, $dot.o$ đi ra mặt phẳng hình.])

=== 3. Cảm ứng từ
Thí nghiệm cho thấy với một từ trường xác định, thương số $F/(I L sin alpha)$ không đổi — nó chỉ phụ thuộc từ trường tại vị trí đặt dây. Thương số này là *độ lớn của cảm ứng từ*:
$ B = F/(I L sin alpha). $
Đơn vị: *tesla* (T). $1 thin "T"$ là cảm ứng từ của từ trường đều tác dụng lực $1 thin "N"$ lên mỗi mét dây dẫn mang dòng điện $1 thin "A"$ đặt vuông góc với đường sức: $1 thin "T" = 1 thin "N"/("A" dot "m") = 1 thin "kg"/("A" dot "s"^2)$.

Tóm lại, vectơ cảm ứng từ $arrow(B)$ tại một điểm: phương trùng với trục nam châm thử nằm cân bằng, chiều từ cực Nam sang cực Bắc của nam châm thử, độ lớn $B = F/(I L sin alpha)$.

#bang(
  cot: (1.4fr, 1fr),
  dau: ([Nguồn từ trường], [Cảm ứng từ cỡ]),
  can: center,
  [Từ trường Trái Đất ở mặt đất], [$(2 tilde 7) dot 10^(-5) thin "T"$],
  [Nam châm tủ lạnh], [$10^(-2) thin "T"$],
  [Nam châm điện trong phòng thí nghiệm, máy cộng hưởng từ (MRI)], [$0,1 tilde 3 thin "T"$],
)

=== 4. Thực hành: đo cảm ứng từ bằng cân "dòng điện"
- *Mục đích:* xác định $B$ của từ trường đều trong lòng nam châm điện.
- *Dụng cụ:* nam châm điện, khung dây $N$ vòng có cạnh dưới dài $l$ (tổng chiều dài dây chịu lực $L = N l$), lực kế (hoặc cân điện tử), hai ampe kế, biến trở, nguồn một chiều, công tắc.
- *Phương án:* đo $F$, $I$, $L$ rồi tính $B = F/(I L)$. Đặt cạnh dưới khung *vuông góc* với $arrow(B)$ ($alpha = 90 degree$) để lực từ lớn nhất và $sin alpha = 1$, sai số tỉ đối khi đo lực nhỏ nhất.
- *Tiến hành:* treo khung, chỉnh lực kế về giá trị ban đầu; bật nguồn nam châm điện; tăng dần $I$ qua khung (mỗi lần $0,1 thin "A"$ hoặc $0,2 thin "A"$), ghi lực từ $F$ (độ thay đổi số chỉ lực kế).
- *Xử lí số liệu:* tính $B_i = F_i/(I_i L)$ cho từng lần đo, lấy giá trị trung bình $overline(B)$ và sai số $Delta B$; hoặc vẽ đồ thị $F$ theo $I$ — là đường thẳng qua gốc tọa độ có hệ số góc $k = B L$ (Hình 15.2), suy ra $B = k/L$.

== II. Kiến thức nâng cao #nang-cao-tag

=== 1. Dạng vectơ của lực từ. Dây cong và khung kín
Lực từ có thể viết gọn $arrow(F) = I arrow(L) times arrow(B)$ (tích có hướng; $arrow(L)$ cùng chiều dòng điện) — quy tắc bàn tay trái chính là quy tắc xác định chiều của tích có hướng này. Hệ quả:
- Một dây cong bất kì đặt trong từ trường *đều* chịu lực từ bằng lực lên đoạn thẳng nối hai đầu dây (Hình 15.4a).
- Một *khung dây kín* bất kì trong từ trường đều chịu hợp lực từ *bằng 0* — nhưng có thể chịu *mômen lực* làm khung quay.

=== 2. Mômen lực từ tác dụng lên khung dây — động cơ điện
Khung phẳng $N$ vòng, diện tích $S$, dòng điện $I$, đặt trong từ trường đều; gọi $theta$ là góc giữa pháp tuyến $arrow(n)$ của khung và $arrow(B)$. Hai cạnh song song với trục quay chịu hai lực ngược chiều tạo thành ngẫu lực có mômen
$ tau = N B I S sin theta. $
Mômen cực đại khi mặt khung song song với đường sức ($theta = 90 degree$), bằng 0 khi mặt khung vuông góc với đường sức. Ngẫu lực luôn quay khung về vị trí $arrow(n)$ cùng chiều $arrow(B)$ (Hình 15.4b). Đại lượng $mu = N I S$ gọi là *mômen từ* của khung. Đây là nguyên tắc của *động cơ điện một chiều* (có bộ góp đảo chiều dòng điện mỗi nửa vòng để khung quay liên tục) và *điện kế khung quay*.

#hinh(hinh-luc-ampere(), [Hình 15.4. (a) Dây cong $a b$ chịu lực như đoạn thẳng $a b$; (b) khung dây nhìn nghiêng: ngẫu lực $arrow(F)_2$, $arrow(F)_4$ quay mômen từ $bold(mu)$ về phía $arrow(B)$.])

=== 3. Lực tương tác giữa hai dây dẫn song song
Dây 1 gây ra tại dây 2 (cách $r$) cảm ứng từ $B_1 = 2 dot 10^(-7) I_1/r$ vuông góc với dây 2, nên đoạn dài $L$ của dây 2 chịu lực
$ F = 2 dot 10^(-7) (I_1 I_2 L)/r. $
*Hai dòng điện cùng chiều thì hút nhau, ngược chiều thì đẩy nhau* (Hình 15.5) — đúng như thí nghiệm hai tấm kim loại mỏng ở Bài 14.

#hinh(hinh-15-hai-day(), [Hình 15.5. Lực tương tác giữa hai dây dẫn song song; $arrow(B)_1$ là từ trường của dây 1 tại vị trí dây 2.])

=== 4. Lực Lorentz — bản chất của lực từ
Dòng điện là dòng các hạt mang điện chuyển động có hướng, nên lực từ lên dây dẫn là tổng các lực từ lên từng hạt. Một hạt điện tích $q$ chuyển động với vận tốc $arrow(v)$ hợp với $arrow(B)$ góc $alpha$ chịu *lực Lorentz*:
$ f = |q| v B sin alpha. $
Chiều: quy tắc bàn tay trái với chiều từ cổ tay đến ngón tay là chiều của $arrow(v)$ nếu $q > 0$, ngược chiều $arrow(v)$ nếu $q < 0$.

_Liên hệ với lực lên dây dẫn:_ dây có mật độ hạt tải điện $n$, tiết diện $S$ thì $I = n |q| v S$ và đoạn dài $L$ chứa $N = n S L$ hạt, nên tổng lực $N f = n S L |q| v B = B I L$ — đúng công thức Ampère.

Lực Lorentz luôn vuông góc với $arrow(v)$ nên *không sinh công*, không làm thay đổi tốc độ. Khi $arrow(v) perp arrow(B)$, hạt chuyển động tròn đều (Hình 15.6a):
$ |q| v B = (m v^2)/R quad arrow.r.double quad R = (m v)/(|q| B), quad T = (2 pi m)/(|q| B). $
Chu kì không phụ thuộc tốc độ — nguyên tắc của máy gia tốc cyclotron. Ứng dụng khác: khối phổ kế (tách đồng vị theo khối lượng), ống phóng điện tử, hiện tượng cực quang (hạt mang điện từ Mặt Trời chuyển động xoắn theo đường sức từ Trái Đất về hai cực). Nếu có thêm điện trường $arrow(E) perp arrow(B)$, hạt có tốc độ $v = E/B$ đi thẳng (*bộ lọc vận tốc*).

#hinh(hinh-lorentz(), [Hình 15.6. (a) Hạt mang điện dương trong từ trường hướng vào mặt phẳng hình chuyển động tròn; (b) tham khảo: thêm điện trường vuông góc, hạt chuyển động theo đường cycloid.])

#ghi-nho[
  $F = B I L sin alpha$ (bàn tay trái: $arrow(B)$ vào lòng bàn tay, ngón tay theo $I$, ngón cái chỉ $arrow(F)$); $B = F/(I L sin alpha)$, $1 thin "T" = 1 thin "N"/("A" dot "m")$. Đồ thị $F(I)$ là đường thẳng qua gốc, hệ số góc $B L$.
  #nang-cao-tag Khung kín trong từ trường đều: hợp lực bằng 0, mômen $tau = N B I S sin theta$. Hai dây song song: $F = 2 dot 10^(-7) I_1 I_2 L/r$. Lực Lorentz $f = |q| v B sin alpha$; $R = m v/(|q| B)$, $T = 2 pi m/(|q| B)$.
]

#bay[
  (1) Dùng $cos alpha$ thay cho $sin alpha$, hoặc lấy nhầm góc giữa dây với *pháp tuyến*. (2) Quên đổi $"cm"$ ra $"m"$. (3) Dùng bàn tay *phải* để tìm chiều lực từ. (4) Với điện tích âm, quên đảo chiều lực Lorentz.
]

== III. Ví dụ minh họa

#vi-du([15.1])[
  Đoạn dây dẫn thẳng dài $20 thin "cm"$ mang dòng điện $5 thin "A"$ đặt trong từ trường đều có $B = 0,04 thin "T"$. (a) Tính lực từ khi dây vuông góc với đường sức. (b) Khi lực từ có độ lớn $0,02 thin "N"$, dây hợp với đường sức góc bao nhiêu?
][
  (a) $F = B I L = 0,04 dot 5 dot 0,2 = 0,04 thin "N"$. Lực vuông góc với mặt phẳng chứa dây và $arrow(B)$, chiều theo quy tắc bàn tay trái.

  (b) $sin alpha = F/(B I L) = (0,02)/(0,04) = 0,5$, nên $alpha = 30 degree$ (hoặc $150 degree$ — đổi chiều dòng điện so với trường hợp $30 degree$).
]

#vi-du([15.2])[
  Đo cảm ứng từ bằng cân dòng điện với khung dây $100$ vòng, cạnh dưới dài $5 thin "cm"$ đặt vuông góc với từ trường, thu được bảng số liệu sau. Xác định $B$ và sai số.
  #align(center, table(columns: 6, inset: (x: 7pt, y: 4pt), stroke: 0.4pt + luma(70%), align: center,
    [$I thin ("A")$], [$0,20$], [$0,40$], [$0,60$], [$0,80$], [$1,00$],
    [$F thin ("N")$], [$0,021$], [$0,039$], [$0,062$], [$0,079$], [$0,101$],
  ))
][
  Chiều dài dây chịu lực $L = N l = 100 dot 0,05 = 5 thin "m"$. Tính $B_i = F_i/(I_i L)$:
  $ B_i approx 0,0210; quad 0,0195; quad 0,0207; quad 0,0198; quad 0,0202 thin ("T"). $
  Giá trị trung bình $overline(B) = 0,0202 thin "T"$; sai số tuyệt đối trung bình
  $ Delta B = (0,0008 + 0,0007 + 0,0005 + 0,0004 + 0,0000)/5 approx 0,0005 thin "T". $
  Kết quả:
  $ B = (20,2 plus.minus 0,5) thin "mT". $
  Cách khác: vẽ đồ thị $F(I)$ (Hình 15.2). Các điểm nằm gần một đường thẳng qua gốc có hệ số góc $k approx 0,1005 thin "N/A"$, suy ra $B = k/L approx 0,0201 thin "T"$ — phù hợp với cách tính trên.
  #hinh(hinh-15-do-thi(), [Hình 15.2. Đồ thị lực từ theo cường độ dòng điện.])
]

#vi-du([15.3 #nang-cao-tag])[
  Thanh kim loại $M N$ dài $20 thin "cm"$, khối lượng $20 thin "g"$ được treo nằm ngang bằng hai dây mảnh, nhẹ, trong từ trường đều $B = 0,5 thin "T"$ có đường sức thẳng đứng hướng lên. Cho dòng điện $I = 1 thin "A"$ chạy qua thanh. Lấy $g = 9,8 thin "m/s"^2$. Tính góc lệch $theta$ của dây treo so với phương thẳng đứng khi thanh cân bằng và tổng lực căng của hai dây.
][
  Thanh chịu trọng lực $P = m g = 0,196 thin "N"$ (thẳng đứng), lực căng $arrow(T)$ (dọc dây) và lực từ $F = B I L = 0,5 dot 1 dot 0,2 = 0,1 thin "N"$. Vì $arrow(B)$ thẳng đứng, dây nằm ngang nên $arrow(F)$ nằm ngang (Hình 15.3: dòng điện đi vào mặt phẳng hình, $arrow(F)$ hướng sang phải). Cân bằng:
  $ tan theta = F/P = (0,1)/(0,196) approx 0,51 quad arrow.r.double quad theta approx 27 degree, quad T = sqrt(F^2 + P^2) approx 0,22 thin "N". $
  #hinh(hinh-15-thanh-treo(), [Hình 15.3. Thanh treo nhìn dọc theo thanh.])
]

== IV. Luyện tập

#phan-de[Phần I. Trắc nghiệm nhiều phương án]

#vp-question(
  [Lực từ tác dụng lên một đoạn dây dẫn mang dòng điện đặt trong từ trường đều bằng $0$ khi đoạn dây],
  options: ([song song với đường sức từ.], [vuông góc với đường sức từ.], [hợp với đường sức từ góc $45 degree$.], [có dòng điện rất lớn chạy qua.]),
  ans: "A",
  sol: [$F = B I L sin alpha = 0$ khi $sin alpha = 0$, tức dây song song với đường sức từ. *Chọn A.*],
)

#vp-question(
  [Một đoạn dây dẫn nằm ngang trong mặt phẳng hình, dòng điện chạy từ trái sang phải, đặt trong từ trường đều có đường sức vuông góc với mặt phẳng hình, hướng vào trong. Lực từ tác dụng lên đoạn dây],
  options: ([hướng xuống dưới.], [hướng ra ngoài mặt phẳng hình.], [hướng lên trên.], [hướng sang trái.]),
  ans: "C",
  sol: [Đặt bàn tay trái để $arrow(B)$ đâm vào lòng bàn tay (lòng bàn tay hướng ra phía người nhìn), bốn ngón tay chỉ sang phải theo $I$: ngón cái chỉ *lên trên*. (Kiểm tra bằng tích có hướng: $hat(x) times (-hat(z)) = +hat(y)$.) *Chọn C.*],
)

#vp-question(
  [Đoạn dây dẫn dài $20 thin "cm"$ mang dòng điện $5 thin "A"$ đặt trong từ trường đều $B = 0,08 thin "T"$, hợp với đường sức từ góc $30 degree$. Lực từ tác dụng lên đoạn dây có độ lớn],
  options: ($0,069 thin "N"$, $0,08 thin "N"$, $4 thin "N"$, $0,04 thin "N"$),
  ans: "D",
  sol: [$F = B I L sin alpha = 0,08 dot 5 dot 0,2 dot 0,5 = 0,04 thin "N"$. *Chọn D.* _Bẫy:_ $0,069 thin "N"$ là dùng $cos 30 degree$; $0,08 thin "N"$ là bỏ $sin alpha$; $4 thin "N"$ là không đổi $20 thin "cm"$ ra mét.],
)

#vp-question(
  [Đơn vị tesla (T) bằng],
  options: ($1 thin "N" dot "A/m"$, $1 thin "N"/("A" dot "m")$, $1 thin "kg"/("A" dot "s")$, $1 thin "A" dot "m/N"$),
  ans: "B",
  sol: [Từ $B = F/(I L)$: $1 thin "T" = 1 thin "N"/("A" dot "m") = 1 thin "kg"/("A" dot "s"^2)$. *Chọn B.*],
)

#vp-question(
  [Khi đo cảm ứng từ bằng cân "dòng điện", người ta đặt đoạn dây chịu lực vuông góc với đường sức từ vì khi đó],
  options: ([lực từ lớn nhất nên sai số tỉ đối của phép đo lực nhỏ nhất.], [lực từ bằng 0 nên dễ đọc số chỉ lực kế.], [không cần đo cường độ dòng điện.], [từ trường của nam châm điện trở thành từ trường đều.]),
  ans: "A",
  sol: [Với $alpha = 90 degree$: $sin alpha = 1$ (không cần đo góc) và $F = B I L$ lớn nhất, nên cùng sai số dụng cụ thì sai số tỉ đối của $F$ nhỏ nhất. *Chọn A.*],
)

#vp-question(
  [#nang-cao-tag Một electron bay vào từ trường đều $B = 2 dot 10^(-3) thin "T"$ với vận tốc $2 dot 10^6 thin "m/s"$ vuông góc với đường sức. Biết $m_e = 9,1 dot 10^(-31) thin "kg"$, $|e| = 1,6 dot 10^(-19) thin "C"$. Bán kính quỹ đạo của electron là],
  options: ($0,57 thin "mm"$, $11 thin "mm"$, $5,7 thin "mm"$, $10 thin "m"$),
  ans: "C",
  sol: [$R = (m v)/(|e| B) = (9,1 dot 10^(-31) dot 2 dot 10^6)/(1,6 dot 10^(-19) dot 2 dot 10^(-3)) approx 5,7 dot 10^(-3) thin "m"$. *Chọn C.* _Bẫy:_ $11 thin "mm"$ là đường kính; $10 thin "m"$ là dùng khối lượng proton.],
)

#phan-de[Phần II. Trắc nghiệm đúng/sai]

#vp-question(
  [Thanh kim loại $M N$ dài $25 thin "cm"$, khối lượng $10 thin "g"$ được treo nằm ngang bằng hai dây mảnh, nhẹ trong từ trường đều $B = 0,04 thin "T"$ có đường sức thẳng đứng hướng lên. Cho dòng điện $2 thin "A"$ chạy qua thanh. Lấy $g = 9,8 thin "m/s"^2$.],
  type: "tf",
  statements: (
    [Lực từ tác dụng lên thanh có phương thẳng đứng.],
    [Lực từ tác dụng lên thanh có độ lớn $0,02 thin "N"$.],
    [Khi thanh cân bằng, dây treo lệch khỏi phương thẳng đứng một góc khoảng $11,5 degree$.],
    [Nếu đổi chiều dòng điện thì góc lệch của dây treo tăng lên.],
  ),
  ans-tf: ("S", "Đ", "Đ", "S"),
  sol: [
    a) Sai: $arrow(F)$ vuông góc với $arrow(B)$ (thẳng đứng) nên nằm ngang. \
    b) Đúng: $F = B I L = 0,04 dot 2 dot 0,25 = 0,02 thin "N"$. \
    c) Đúng: $tan theta = F/(m g) = (0,02)/(0,098) approx 0,204$, nên $theta approx 11,5 degree$. \
    d) Sai: đổi chiều dòng điện thì lực từ đổi chiều, cùng độ lớn — dây lệch sang phía bên kia một góc như cũ.
  ],
)

#phan-de[Phần III. Trắc nghiệm trả lời ngắn]

#vp-question(
  [Đo cảm ứng từ bằng cân dòng điện: khung dây $50$ vòng có cạnh dưới dài $4 thin "cm"$ nằm ngang, vuông góc với từ trường. Khi dòng điện qua khung là $0,5 thin "A"$ thì số chỉ lực kế tăng thêm $0,024 thin "N"$. Cảm ứng từ bằng bao nhiêu militesla (mT)?],
  type: "short", ans: "24",
  sol: [$B = F/(I N l) = (0,024)/(0,5 dot 50 dot 0,04) = 0,024 thin "T" = 24 thin "mT"$. *Đáp án: 24.*],
)

#vp-question(
  [#nang-cao-tag Hai dây dẫn thẳng dài song song cách nhau $10 thin "cm"$ trong không khí, mỗi dây mang dòng điện $10 thin "A"$. Lực từ tác dụng lên mỗi mét chiều dài của mỗi dây bằng bao nhiêu $10^(-4) thin "N"$?],
  type: "short", ans: "2",
  sol: [$F/L = 2 dot 10^(-7) (I_1 I_2)/r = 2 dot 10^(-7) dot 100/(0,1) = 2 dot 10^(-4) thin "N"$. *Đáp án: 2.*],
)


// ============================================================================
// BÀI 16. TỪ THÔNG. HIỆN TƯỢNG CẢM ỨNG ĐIỆN TỪ
// ============================================================================
// Hình 16.1: khung dây nhìn từ cạnh (đoạn xanh), pháp tuyến n hợp với B góc alpha.
#let hinh-16-tu-thong() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  let panel(cx, a, nhan) = {
    for yy in (-1.0, -0.33, 0.33, 1.0) { marked-line((cx - 1.7, yy), (cx + 1.7, yy), color: pal.bfield, width: 0.6pt, marks: (0.93,)) }
    draw.content((cx + 1.95, 1.0), text(fill: pal.bfield)[$arrow(B)$])
    let C = (cx, 0)
    let d = (calc.cos(a + 90deg), calc.sin(a + 90deg))
    draw.line(C, (cx + 1.05, 0), stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dashed"))
    draw.line(add(C, d, s: 0.95), add(C, d, s: -0.95), stroke: 2.6pt + colors.green)
    vector(C, polar(1.1, a, origin: C), label: $arrow(n)$, color: colors.red, width: 1.1pt, pos: "north")
    arc-mark(C, 0.42, 0deg, a, label: $alpha$, label-gap: 0.18)
    draw.content((cx, -1.5), text(size: 8.5pt, nhan))
  }
  panel(0, 40deg, [(a) $alpha < 90 degree$: $Phi > 0$])
  panel(4.6, 90deg, [(b) $alpha = 90 degree$: $Phi = 0$])
  panel(9.2, 140deg, [(c) $alpha > 90 degree$: $Phi < 0$])
})

// Hình 16.2 (dùng cho Câu đúng/sai): từ thông theo thời gian.
#let hinh-16-do-thi-phi() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  let (sx, sy) = (13, 30)
  for k in range(1, 6) { draw.line((k * 0.1 * sx, 0), (k * 0.1 * sx, 2.1), stroke: 0.3pt + luma(85%)) }
  axes(origin: (0, 0), x: (0, 0.6), y: (0, 0.075), scale: (sx, sy), x-label: $t thin ("s")$, y-label: $Phi thin ("Wb")$, origin-label: $O$)
  for (k, nhan) in ((1, $0,1$), (2, $0,2$), (3, $0,3$), (4, $0,4$), (5, $0,5$)) { tag((k * 0.1 * sx, 0), nhan, pos: "south", gap: 0.12) }
  draw.line((0, 0.06 * sy), (0.2 * sx, 0.06 * sy), stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dashed"))
  tag((0, 0.06 * sy), $0,06$, pos: "west", gap: 0.1)
  draw.line((0, 0), (0.2 * sx, 0.06 * sy), (0.4 * sx, 0.06 * sy), (0.5 * sx, 0), stroke: 1.3pt + colors.red)
})

// Hình 16.4 (Ví dụ 16.4): khung vuông cạnh a đi vào vùng từ trường rộng 2a (B hướng vào).
#let hinh-16-khung-vao() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((2.0, -0.25), (4.0, 1.55), fill: rgb(219, 234, 254, 60%), stroke: none)
  draw.line((2.0, -0.35), (2.0, 1.65), stroke: 0.6pt + luma(40%))
  draw.line((4.0, -0.35), (4.0, 1.65), stroke: 0.6pt + luma(40%))
  field-symbols((2.0, -0.25), (4.0, 1.55), dir: "in", nx: 4, ny: 3, size: 0.09)
  draw.rect((0.6, 0.15), (1.6, 1.15), stroke: 1.5pt + colors.green)
  velocity((0.75, 1.45), (1.45, 1.45), label: $arrow(v)$, pos: "east")
  dimension((0.6, 0.15), (1.6, 0.15), $a$, offset: -0.45)
  dimension((2.0, -0.25), (4.0, -0.25), $2 a$, offset: -0.35)
  draw.content((4.35, 1.4), text(fill: pal.bfield)[$arrow(B)$])
})

// Hình 16.5: dòng điện cảm ứng theo thời gian (dương = ngược chiều kim đồng hồ).
#let hinh-16-do-thi-i() = vp-canvas(length: 0.95cm, text-size: 8.8pt, {
  import vp-draw: *
  axes(origin: (0, 0), x: (0, 4.3), y: (-1.2, 1.3), x-label: $t$, y-label: $i$, origin-label: $O$)
  draw.line((0, 0.8), (1.2, 0.8), (1.2, 0), (2.4, 0), (2.4, -0.8), (3.6, -0.8), (3.6, 0), (4.1, 0), stroke: 1.4pt + colors.red)
  tag((0, 0.8), $I_0$, pos: "west", gap: 0.1)
  tag((0, -0.8), $-I_0$, pos: "west", gap: 0.1)
  draw.line((0, -0.8), (2.4, -0.8), stroke: (paint: luma(55%), thickness: 0.4pt, dash: "dashed"))
  tag((1.2, 0), $a/v$, pos: "south-east", gap: 0.1)
  tag((2.4, 0), $(2 a)/v$, pos: "north", gap: 0.12)
  tag((3.6, 0), $(3 a)/v$, pos: "north", gap: 0.12)
})

= Bài 16. Từ thông. Hiện tượng cảm ứng điện từ

#yeu-cau[
  - Định nghĩa được từ thông và đơn vị weber.
  - Tiến hành các thí nghiệm đơn giản minh họa được hiện tượng cảm ứng điện từ.
  - Vận dụng được định luật Faraday và định luật Lenz về cảm ứng điện từ.
]

== I. Kiến thức cơ bản

=== 1. Từ thông
Xét một mặt phẳng diện tích $S$ giới hạn bởi một vòng dây kín, đặt trong từ trường đều $arrow(B)$. Vẽ vectơ pháp tuyến đơn vị $arrow(n)$ của mặt $S$ (chiều chọn tùy ý) và gọi $alpha$ là góc giữa $arrow(n)$ và $arrow(B)$. Đại lượng
$ Phi = B S cos alpha $
gọi là *từ thông* qua diện tích $S$. Đơn vị: *vêbe* (Wb), $1 thin "Wb" = 1 thin "T" dot "m"^2$. Với cuộn dây $N$ vòng giống nhau, từ thông qua cả cuộn là $N Phi$.

- *Ý nghĩa:* từ thông biểu diễn *số đường sức từ xuyên qua* diện tích $S$. Khi $arrow(B) perp S$ ($alpha = 0$): $Phi = B S$ lớn nhất.
- *Dấu:* $alpha$ nhọn thì $Phi > 0$; $alpha = 90 degree$ (mặt $S$ song song với đường sức) thì $Phi = 0$; $alpha$ tù thì $Phi < 0$ (Hình 16.1).

#hinh(hinh-16-tu-thong(), [Hình 16.1. Khung dây (nét xanh lá) nhìn từ cạnh; $alpha$ là góc giữa pháp tuyến $arrow(n)$ và $arrow(B)$.])

#khung([Chú ý.], c: do)[Đề bài thường cho góc giữa $arrow(B)$ và *mặt phẳng khung* (gọi là $beta$). Khi đó $alpha = 90 degree - beta$ và $Phi = B S sin beta$.]

=== 2. Hiện tượng cảm ứng điện từ
Từ $Phi = B S cos alpha$, có ba cách làm từ thông qua mạch kín biến thiên: thay đổi $B$ (đưa nam châm lại gần hoặc ra xa cuộn dây; đóng, ngắt hoặc thay đổi dòng điện qua nam châm điện), thay đổi $S$ (biến dạng khung, thanh dẫn trượt), thay đổi $alpha$ (quay khung).

*Thí nghiệm:* nối cuộn dây với điện kế thành mạch kín.
- Đưa cực Bắc nam châm lại gần hoặc ra xa cuộn dây: kim điện kế lệch, lệch theo hai chiều ngược nhau. Nam châm đứng yên: kim chỉ số 0.
- Thay nam châm bằng nam châm điện: kim điện kế chỉ lệch *trong lúc* đóng, ngắt khóa K hoặc dịch chuyển con chạy biến trở.

*Kết luận:* khi từ thông qua mạch kín biến thiên thì trong mạch xuất hiện dòng điện gọi là *dòng điện cảm ứng*. Hiện tượng xuất hiện dòng điện cảm ứng gọi là *hiện tượng cảm ứng điện từ*; nó chỉ tồn tại *trong khoảng thời gian từ thông biến thiên*.

=== 3. Định luật Lenz về chiều dòng điện cảm ứng
#khung([Định luật Lenz.], c: xanh)[Dòng điện cảm ứng xuất hiện trong mạch kín có chiều sao cho từ trường do nó sinh ra có tác dụng *chống lại sự biến thiên* của từ thông qua mạch kín đó.]

*Các bước xác định chiều dòng điện cảm ứng:*
+ Xác định chiều của từ trường ngoài $arrow(B)_0$ qua mạch và xét từ thông tăng hay giảm.
+ Từ thông *tăng* thì từ trường cảm ứng $arrow(B)_c$ *ngược chiều* $arrow(B)_0$; từ thông *giảm* thì $arrow(B)_c$ *cùng chiều* $arrow(B)_0$.
+ Dùng quy tắc nắm tay phải (ngón cái theo $arrow(B)_c$) suy ra chiều dòng điện cảm ứng.

*Hệ quả:* nam châm tiến lại gần vòng dây thì mặt vòng dây đối diện là cực *cùng tên* (đẩy nam châm ra); nam châm ra xa thì mặt đối diện là cực *khác tên* (hút nam châm lại). Dòng cảm ứng luôn *cản trở chuyển động* sinh ra nó (Hình 16.2) — muốn duy trì dòng điện phải tốn công: định luật Lenz là hệ quả của định luật bảo toàn năng lượng.

#hinh(hinh-lenz(), [Hình 16.2. Nam châm thẳng đứng (cực N ở dưới) và vòng dây nằm ngang: (a) lại gần thì bị đẩy, (b) ra xa thì bị hút.])

=== 4. Định luật Faraday về suất điện động cảm ứng
Dòng điện cảm ứng chứng tỏ trong mạch có một *suất điện động cảm ứng* $e_c$. Thực nghiệm cho thấy độ lớn của $e_c$ tỉ lệ với tốc độ biến thiên của từ thông qua mạch. Kết hợp với định luật Lenz:
$ e_c = -N (Delta Phi)/(Delta t), quad |e_c| = N lr(|(Delta Phi)/(Delta t)|), $
trong đó $N$ là số vòng dây, $Phi$ là từ thông qua một vòng. Dấu trừ thể hiện định luật Lenz. Nếu mạch kín có điện trở $R$: $i_c = |e_c|/R$.

*Chuyển hóa năng lượng:* khi cho nam châm rơi qua cuộn dây kín, cơ năng của nam châm chuyển hóa thành điện năng. Bản chất của hiện tượng cảm ứng điện từ là quá trình chuyển hóa cơ năng (hoặc năng lượng từ trường) thành điện năng — cơ sở của máy phát điện.

== II. Kiến thức nâng cao #nang-cao-tag

=== 1. Đồ thị: suất điện động là "độ dốc" của từ thông
Khi $Delta t -> 0$, $e_c = -N Phi'(t)$: trên đồ thị $Phi(t)$, $|e_c|$ tỉ lệ với *độ dốc* của đồ thị. Đoạn $Phi$ tăng đều cho $e_c$ không đổi; đoạn $Phi$ không đổi cho $e_c = 0$; đoạn dốc hơn cho $|e_c|$ lớn hơn; $Phi$ đổi từ tăng sang giảm thì $e_c$ đổi dấu.

Ví dụ: nam châm rơi xuyên qua một cuộn dây — khi tiến lại gần cuộn dây, từ thông tăng; khi rời xa, từ thông giảm. Đồ thị $e_c(t)$ có hai xung trái dấu; xung sau có độ lớn lớn hơn và hẹp hơn vì nam châm đã rơi nhanh hơn.

=== 2. Suất điện động cảm ứng trong thanh dẫn chuyển động
Thanh dẫn dài $l$ chuyển động với vận tốc $arrow(v)$ vuông góc với thanh, trong từ trường đều $arrow(B)$ vuông góc với mặt phẳng chứa thanh và $arrow(v)$. Trong thời gian $Delta t$ thanh quét diện tích $Delta S = l v Delta t$, nên
$ |e_c| = (B Delta S)/(Delta t) = B l v quad ("tổng quát:" e_c = B l v sin theta, thin theta = (arrow(v), arrow(B))). $
*Bản chất:* các electron trong thanh chuyển động cùng thanh chịu lực Lorentz dồn về một đầu — thanh trở thành một nguồn điện. Chiều dòng điện trong thanh xác định bằng *quy tắc bàn tay phải*: đặt bàn tay phải hứng các đường sức từ, ngón cái choãi ra $90 degree$ chỉ chiều chuyển động của thanh, thì bốn ngón tay chỉ chiều dòng điện cảm ứng trong thanh (từ cực âm sang cực dương của "nguồn").

*Thanh trượt trên hai ray* nối điện trở $R$ (thanh có điện trở $r$, Hình 16.3):
$ I = (B l v)/(R + r), quad F_("từ") = B I l = (B^2 l^2 v)/(R + r) quad ("lực hãm, ngược chiều" arrow(v)). $
Muốn thanh chuyển động đều phải tác dụng lực kéo $F = F_("từ")$; công suất kéo $P = F v = I^2 (R + r)$ — toàn bộ công của lực kéo chuyển thành nhiệt.

#hinh(hinh-thanh-ray(), [Hình 16.3. Thanh trượt sang phải trên hai ray, $arrow(B)$ hướng vào: dòng cảm ứng ngược chiều kim đồng hồ, lực từ $arrow(F)_t$ hãm chuyển động.])

=== 3. Điện lượng chạy qua mạch
Trong thời gian $Delta t$: $q = i_c Delta t = (N |Delta Phi|)/R$ — *chỉ phụ thuộc độ biến thiên từ thông*, không phụ thuộc biến thiên nhanh hay chậm. Đây là nguyên tắc của "điện kế xung kích" dùng để đo cảm ứng từ.

=== 4. Thanh rơi thẳng đứng — vận tốc giới hạn
Thanh khối lượng $m$ trượt không ma sát trên hai ray thẳng đứng (nối điện trở $R$) trong từ trường nằm ngang vuông góc mặt phẳng ray. Khi rơi, lực từ hãm $B^2 l^2 v/R$ tăng theo $v$; thanh đạt vận tốc không đổi khi lực hãm cân bằng trọng lực:
$ v_max = (m g R)/(B^2 l^2). $
Khi đó công suất của trọng lực bằng công suất tỏa nhiệt: $m g v_max = I^2 R$.

=== 5. Thanh quay trong từ trường
Thanh dài $l$ quay đều quanh một đầu với tốc độ góc $omega$ trong mặt phẳng vuông góc với $arrow(B)$: mỗi vòng thanh quét diện tích $pi l^2$ trong thời gian $2 pi/omega$, nên
$ |e_c| = B (pi l^2)/(2 pi \/ omega) = (B omega l^2)/2. $

#ghi-nho[
  $Phi = B S cos alpha$ ($alpha = (arrow(n), arrow(B))$), $1 thin "Wb" = 1 thin "T" dot "m"^2$. Lenz: $Phi$ tăng thì $arrow(B)_c$ ngược $arrow(B)_0$, $Phi$ giảm thì $arrow(B)_c$ cùng $arrow(B)_0$; dòng cảm ứng cản trở nguyên nhân sinh ra nó. Faraday: $e_c = -N (Delta Phi)/(Delta t)$, $i_c = |e_c|/R$.
  #nang-cao-tag $e_c = B l v sin theta$ (bàn tay phải); thanh trên ray: $I = B l v/(R + r)$, $F_("từ") = B^2 l^2 v/(R + r)$; $q = N |Delta Phi|/R$; $v_max = m g R/(B^2 l^2)$; thanh quay $e = B omega l^2/2$.
]

#bay[
  (1) Lấy góc giữa $arrow(B)$ và *mặt phẳng* khung làm $alpha$. (2) Quên số vòng $N$, hoặc quên đổi $"cm"^2$ ra $"m"^2$ ($1 thin "cm"^2 = 10^(-4) thin "m"^2$). (3) Cho rằng $arrow(B)_c$ luôn ngược chiều $arrow(B)_0$ — chỉ đúng khi từ thông *tăng*. (4) Khi khung quay $180 degree$ thì $|Delta Phi| = 2 B S$ chứ không phải $0$.
]

== III. Ví dụ minh họa

#vi-du([16.1])[
  Khung dây phẳng gồm $100$ vòng, diện tích mỗi vòng $50 thin "cm"^2$, đặt trong từ trường đều $B = 0,2 thin "T"$; mặt phẳng khung hợp với đường sức từ góc $30 degree$. (a) Tính từ thông qua một vòng dây. (b) Trong $0,05 thin "s"$, quay khung đều đến vị trí mặt phẳng khung vuông góc với đường sức. Tính độ lớn suất điện động cảm ứng trung bình.
][
  (a) Mặt phẳng khung hợp với $arrow(B)$ góc $30 degree$ nên pháp tuyến hợp với $arrow(B)$ góc $alpha = 60 degree$:
  $ Phi_1 = B S cos 60 degree = 0,2 dot 50 dot 10^(-4) dot 0,5 = 5 dot 10^(-4) thin "Wb". $
  (b) Lúc sau $alpha = 0$: $Phi_2 = B S = 10^(-3) thin "Wb"$. Suất điện động trung bình:
  $ |e_c| = N (|Phi_2 - Phi_1|)/(Delta t) = 100 dot (5 dot 10^(-4))/(0,05) = 1 thin "V". $
]

#vi-du([16.2])[
  Một vòng dây kín nằm ngang. Thả một thanh nam châm thẳng đứng, cực Bắc ở dưới, rơi xuyên qua tâm vòng dây. Nhìn từ trên xuống, xác định chiều dòng điện cảm ứng trong vòng dây khi nam châm (a) đang tiến lại gần vòng dây, (b) đã đi qua và đang rời xa vòng dây. Lực từ do vòng dây tác dụng lên nam châm hướng thế nào trong mỗi giai đoạn?
][
  Đường sức của nam châm đi ra ở cực Bắc (phía dưới) nên qua vòng dây $arrow(B)_0$ luôn hướng *xuống* (cả khi nam châm ở trên lẫn ở dưới vòng).

  (a) Nam châm tiến lại gần: từ thông hướng xuống *tăng* nên $arrow(B)_c$ hướng *lên*. Ngón cái chỉ lên thì bốn ngón tay quay *ngược chiều kim đồng hồ* (nhìn từ trên). Mặt trên của vòng là mặt Bắc, đẩy cực Bắc của nam châm: lực từ lên nam châm *hướng lên* (Hình 16.2a).

  (b) Nam châm rời xa (đang ở dưới vòng): từ thông hướng xuống *giảm* nên $arrow(B)_c$ hướng *xuống*: dòng điện *cùng chiều kim đồng hồ*. Mặt dưới của vòng là mặt Bắc, hút cực Nam (phía trên) của nam châm: lực từ lên nam châm vẫn *hướng lên*.

  Cả hai giai đoạn, lực từ đều cản trở chuyển động rơi: nam châm rơi với gia tốc nhỏ hơn $g$ — một phần cơ năng chuyển thành điện năng.
]

#vi-du([16.3 #nang-cao-tag])[
  Thanh dẫn dài $l = 20 thin "cm"$, điện trở $r = 0,1 thin Omega$ trượt đều với tốc độ $v = 4 thin "m/s"$ trên hai ray nằm ngang nối với điện trở $R = 0,3 thin Omega$ (Hình 16.3), trong từ trường đều $B = 0,5 thin "T"$ hướng vào mặt phẳng hình. Bỏ qua ma sát và điện trở ray. Tính cường độ dòng điện, hiệu điện thế giữa hai đầu $R$, lực kéo và công suất của lực kéo; xác định chiều dòng điện.
][
  $e_c = B l v = 0,5 dot 0,2 dot 4 = 0,4 thin "V"$, $I = e_c/(R + r) = (0,4)/(0,4) = 1 thin "A"$, $U_R = I R = 0,3 thin "V"$.

  Lực kéo cân bằng lực từ: $F = B I l = 0,5 dot 1 dot 0,2 = 0,1 thin "N"$; công suất $P = F v = 0,4 thin "W" = I^2 (R + r)$.

  Chiều: thanh chạy sang phải làm diện tích mạch tăng, từ thông hướng vào tăng nên $arrow(B)_c$ hướng ra: dòng điện ngược chiều kim đồng hồ — trong thanh chạy từ dưới lên, qua $R$ từ trên xuống. (Kiểm tra bằng quy tắc bàn tay phải: đường sức đâm vào lòng bàn tay, ngón cái sang phải, bốn ngón chỉ lên.)
]

#vi-du([16.4 #nang-cao-tag])[
  Khung dây vuông cạnh $a = 10 thin "cm"$, điện trở $R = 0,5 thin Omega$ chuyển động đều với tốc độ $v = 2 thin "m/s"$ xuyên qua vùng từ trường đều $B = 0,5 thin "T"$ có bề rộng $2 a$ (Hình 16.4). Chọn $t = 0$ lúc cạnh phải của khung bắt đầu vào vùng từ trường; chiều dương của dòng điện là ngược chiều kim đồng hồ. Vẽ đồ thị dòng điện cảm ứng theo thời gian và tính nhiệt lượng tỏa ra.
  #hinh(hinh-16-khung-vao(), [Hình 16.4. Khung dây đi vào vùng từ trường bề rộng $2 a$.])
][
  - $0 < t < a/v = 0,05 thin "s"$: cạnh phải trong từ trường, diện tích có từ trường tăng; $e_c = B a v = 0,1 thin "V"$, $I_0 = 0,2 thin "A"$. Từ thông hướng vào tăng nên dòng điện ngược chiều kim đồng hồ: $i = +0,2 thin "A"$.
  - $0,05 thin "s" < t < 0,1 thin "s"$: khung nằm hoàn toàn trong từ trường, từ thông không đổi: $i = 0$ (hai cạnh dọc sinh hai suất điện động bằng nhau, ngược chiều trong mạch).
  - $0,1 thin "s" < t < 0,15 thin "s"$: khung đi ra, từ thông giảm: $i = -0,2 thin "A"$ (cùng chiều kim đồng hồ).
  Nhiệt lượng: $Q = I_0^2 R dot (2 a/v) = 0,04 dot 0,5 dot 0,1 = 2 dot 10^(-3) thin "J"$ — đúng bằng công của lực kéo $F dot 2 a = (B I_0 a) dot 2 a = 0,01 dot 0,2 = 2 dot 10^(-3) thin "J"$.
  #hinh(hinh-16-do-thi-i(), [Hình 16.5. Dòng điện cảm ứng trong khung theo thời gian.])
]

== IV. Luyện tập

#phan-de[Phần I. Trắc nghiệm nhiều phương án]

#vp-question(
  [Từ thông qua một diện tích phẳng $S$ đặt trong từ trường đều *không* phụ thuộc vào],
  options: ([độ lớn cảm ứng từ.], [diện tích $S$.], [góc giữa pháp tuyến của $S$ và vectơ cảm ứng từ.], [hình dạng của mặt $S$.]),
  ans: "D",
  sol: [$Phi = B S cos alpha$ chỉ phụ thuộc $B$, $S$ và $alpha$; mặt $S$ tròn hay vuông có cùng diện tích thì từ thông như nhau. *Chọn D.*],
)

#vp-question(
  [Đơn vị vêbe (Wb) bằng],
  options: ($1 thin "T"/"m"^2$, $1 thin "T" dot "m"^2$, $1 thin "T" dot "m"$, $1 thin "T" dot "A"$),
  ans: "B",
  sol: [$Phi = B S$ nên $1 thin "Wb" = 1 thin "T" dot "m"^2$. *Chọn B.*],
)

#vp-question(
  [Khung dây phẳng diện tích $20 thin "cm"^2$ đặt trong từ trường đều $B = 0,1 thin "T"$, vectơ pháp tuyến của khung hợp với $arrow(B)$ góc $60 degree$. Từ thông qua khung là],
  options: ($1,0 dot 10^(-4) thin "Wb"$, $1,7 dot 10^(-4) thin "Wb"$, $2,0 dot 10^(-4) thin "Wb"$, $1,0 thin "Wb"$),
  ans: "A",
  sol: [$Phi = B S cos alpha = 0,1 dot 20 dot 10^(-4) dot 0,5 = 10^(-4) thin "Wb"$. *Chọn A.* _Bẫy:_ $1,7 dot 10^(-4)$ là dùng $sin 60 degree$; $1,0 thin "Wb"$ là không đổi $"cm"^2$ ra $"m"^2$.],
)

#vp-question(
  [Một thanh nam châm thẳng đặt nằm ngang trên trục của một vòng dây kín, cực Nam (S) hướng về phía vòng dây, đang được đưa lại gần vòng dây. Nhìn từ phía nam châm, dòng điện cảm ứng trong vòng dây và tương tác giữa vòng dây với nam châm là],
  options: ([ngược chiều kim đồng hồ; vòng dây bị hút.], [cùng chiều kim đồng hồ; vòng dây bị hút.], [cùng chiều kim đồng hồ; vòng dây bị đẩy ra xa.], [ngược chiều kim đồng hồ; vòng dây bị đẩy ra xa.]),
  ans: "C",
  sol: [Nam châm lại gần thì vòng dây đẩy nó: mặt vòng dây đối diện nam châm phải là cực cùng tên, tức mặt *Nam*. Nhìn vào mặt Nam thấy dòng điện *cùng chiều kim đồng hồ*. (Theo Lenz: đường sức đi vào cực S, qua vòng dây hướng về phía nam châm và tăng, nên $arrow(B)_c$ hướng ra xa nam châm.) *Chọn C.*],
)

#vp-question(
  [Cuộn dây $100$ vòng, diện tích mỗi vòng $50 thin "cm"^2$, đặt trong từ trường đều có đường sức vuông góc với mặt phẳng các vòng dây. Cảm ứng từ tăng đều từ $0,1 thin "T"$ đến $0,5 thin "T"$ trong $0,2 thin "s"$. Độ lớn suất điện động cảm ứng trong cuộn dây là],
  options: ($0,01 thin "V"$, $1,25 thin "V"$, $0,2 thin "V"$, $1,0 thin "V"$),
  ans: "D",
  sol: [$|e_c| = N S (Delta B)/(Delta t) = 100 dot 50 dot 10^(-4) dot (0,4)/(0,2) = 1,0 thin "V"$. *Chọn D.* _Bẫy:_ $0,01 thin "V"$ là quên $N$; $1,25 thin "V"$ là dùng $B = 0,5 thin "T"$ thay cho $Delta B$; $0,2 thin "V"$ là quên chia $Delta t$.],
)

#vp-question(
  [#nang-cao-tag Thanh dẫn dài $20 thin "cm"$ chuyển động tịnh tiến với tốc độ $5 thin "m/s"$ trong từ trường đều $B = 0,4 thin "T"$; thanh vuông góc với cả $arrow(B)$ và $arrow(v)$, còn $arrow(v)$ hợp với $arrow(B)$ góc $30 degree$. Suất điện động cảm ứng giữa hai đầu thanh có độ lớn],
  options: ($0,35 thin "V"$, $0,20 thin "V"$, $0,40 thin "V"$, $20 thin "V"$),
  ans: "B",
  sol: [$e_c = B l v sin theta = 0,4 dot 0,2 dot 5 dot 0,5 = 0,2 thin "V"$. Chỉ thành phần vận tốc vuông góc với $arrow(B)$ làm thanh "cắt" đường sức. *Chọn B.* _Bẫy:_ $0,35 thin "V"$ là dùng $cos 30 degree$; $20 thin "V"$ là không đổi $"cm"$ ra $"m"$.],
)

#phan-de[Phần II. Trắc nghiệm đúng/sai]

#vp-question(
  [Từ thông qua một vòng dây kín có điện trở $2 thin Omega$ biến thiên theo thời gian như đồ thị dưới đây.
    #align(center, hinh-16-do-thi-phi())],
  type: "tf",
  statements: (
    [Trong khoảng $0 - 0,2 thin "s"$, suất điện động cảm ứng có độ lớn $0,3 thin "V"$.],
    [Trong khoảng $0,2 - 0,4 thin "s"$, dòng điện cảm ứng có cường độ $0,15 thin "A"$.],
    [Dòng điện cảm ứng trong khoảng $0,4 - 0,5 thin "s"$ ngược chiều với dòng điện trong khoảng $0 - 0,2 thin "s"$.],
    [Cường độ dòng điện cảm ứng trong khoảng $0,4 - 0,5 thin "s"$ gấp đôi trong khoảng $0 - 0,2 thin "s"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    a) Đúng: $|e_1| = (0,06)/(0,2) = 0,3 thin "V"$. \
    b) Sai: từ thông không đổi nên $e_c = 0$, không có dòng cảm ứng. \
    c) Đúng: từ thông tăng rồi giảm nên $e_c$ đổi dấu. \
    d) Đúng: $|e_3| = (0,06)/(0,1) = 0,6 thin "V" = 2 |e_1|$, nên $i_3 = 0,3 thin "A" = 2 i_1$.
  ],
)

#phan-de[Phần III. Trắc nghiệm trả lời ngắn]

#vp-question(
  [Một vòng dây dẫn kín diện tích $0,02 thin "m"^2$, điện trở $0,5 thin Omega$ đặt vuông góc với đường sức của một từ trường đều. Cảm ứng từ tăng đều từ $0$ đến $0,5 thin "T"$ trong $0,1 thin "s"$. Cường độ dòng điện cảm ứng bằng bao nhiêu ampe?],
  type: "short", ans: "0,2",
  sol: [$|e_c| = S (Delta B)/(Delta t) = 0,02 dot (0,5)/(0,1) = 0,1 thin "V"$; $i = (0,1)/(0,5) = 0,2 thin "A"$. *Đáp án: 0,2.*],
)

#vp-question(
  [#nang-cao-tag Một cuộn dây $100$ vòng, diện tích mỗi vòng $10 thin "cm"^2$, điện trở $2 thin Omega$ được nối kín và đặt vuông góc với từ trường đều $B = 0,4 thin "T"$. Quay cuộn dây $180 degree$ quanh một đường kính. Điện lượng chạy qua cuộn dây bằng bao nhiêu milicoulomb (mC)?],
  type: "short", ans: "40",
  sol: [Từ thông qua một vòng đổi từ $+B S$ sang $-B S$: $|Delta Phi| = 2 B S = 8 dot 10^(-4) thin "Wb"$. $q = (N |Delta Phi|)/R = (100 dot 8 dot 10^(-4))/2 = 0,04 thin "C" = 40 thin "mC"$. *Đáp án: 40.*],
)


// ============================================================================
// BÀI 17. MÁY PHÁT ĐIỆN XOAY CHIỀU
// ============================================================================
// Hình 17.1: (a) khung quay đều quanh trục vuông góc B (nhìn dọc trục), alpha = omega t;
// (b) Phi = Phi0 cos(omega t) (nét đứt) và e = E0 sin(omega t) (nét liền) trong một chu kì.
#let hinh-17-khung-quay() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  for yy in (-1.1, -0.37, 0.37, 1.1) { marked-line((-1.9, yy), (1.9, yy), color: pal.bfield, width: 0.6pt, marks: (0.93,)) }
  draw.content((2.15, 1.1), text(fill: pal.bfield)[$arrow(B)$])
  let a = 50deg
  let C = (0, 0)
  let d = (calc.cos(a + 90deg), calc.sin(a + 90deg))
  draw.line(C, (1.1, 0), stroke: (paint: luma(40%), thickness: 0.5pt, dash: "dashed"))
  draw.line(add(C, d, s: 1.0), add(C, d, s: -1.0), stroke: 2.6pt + colors.green)
  vector(C, polar(1.2, a, origin: C), label: $arrow(n)$, color: colors.red, width: 1.1pt, pos: "north")
  arc-mark(C, 0.45, 0deg, a, label: $omega t$, label-gap: 0.25)
  draw.circle(C, radius: 0.09, fill: white, stroke: 0.7pt)
  draw.circle(C, radius: 0.03, fill: black)
  angle-arrow(C, 1.45, 105deg, 155deg, label: $omega$, label-gap: 0.25)
  draw.content((0, -2.05), text(size: 8.5pt)[(a) Khung quay quanh trục $perp arrow(B)$ (nhìn dọc trục)])
  // (b)
  let O = (4.0, 0)
  let T = 4.4
  let (p0, e0) = (0.8, 1.1)
  for k in (1, 2, 3, 4) { draw.line(add(O, (k * T / 4, -1.25)), add(O, (k * T / 4, 1.25)), stroke: 0.3pt + luma(85%)) }
  axes(origin: O, x: (0, T + 0.6), y: (-1.35, 1.45), x-label: $t$, y-label: [], origin-label: $O$)
  plot(x => p0 * calc.cos(2 * calc.pi * x / T), domain: (0, T), origin: O, samples: 100, stroke: (paint: colors.blue, thickness: 1.1pt, dash: "dashed"))
  plot(x => e0 * calc.sin(2 * calc.pi * x / T), domain: (0, T), origin: O, samples: 100, stroke: 1.3pt + colors.red)
  tag(add(O, (0, p0)), text(fill: colors.blue)[$Phi_0$], pos: "west", gap: 0.08)
  tag(add(O, (0, e0)), text(fill: colors.red)[$E_0$], pos: "west", gap: 0.08)
  for (k, nhan) in ((1, $T/4$), (2, $T/2$), (3, $(3 T)/4$), (4, $T$)) { tag(add(O, (k * T / 4, -1.28)), text(size: 7.5pt, nhan), pos: "south", gap: 0.04) }
  draw.content(add(O, (0.55, 1.05)), text(fill: colors.blue, size: 8pt)[$Phi$])
  draw.content(add(O, (1.45, 1.35)), text(fill: colors.red, size: 8pt)[$e$])
  draw.content(add(O, (2.4, -2.05)), text(size: 8.5pt)[(b) $Phi = Phi_0 cos omega t$, $e = E_0 sin omega t$])
})

// Hình 17.2 (Ví dụ 17.2): i = 4 cos(100 pi t - pi/3) (A), t tính bằng ms.
#let hinh-17-do-thi-i() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let (sx, sy) = (0.24, 0.4)
  for k in range(1, 6) { draw.line((k * 5 * sx, -4.3 * sy), (k * 5 * sx, 4.3 * sy), stroke: 0.3pt + luma(85%)) }
  for v in (-4, -2, 2, 4) { draw.line((0, v * sy), (26 * sx, v * sy), stroke: 0.3pt + luma(85%)) }
  axes(origin: (0, 0), x: (0, 28), y: (-4.6, 5.0), scale: (sx, sy), x-label: $t thin ("ms")$, y-label: $i thin ("A")$, origin-label: $O$)
  plot(x => 4 * calc.cos(calc.pi * x / 10 - calc.pi / 3), domain: (0, 25), scale: (sx, sy), samples: 160, stroke: 1.3pt + colors.red)
  for k in range(1, 6) { tag((k * 5 * sx, 0), text(size: 7.5pt)[#(k * 5)], pos: "south-east", gap: 0.05) }
  for (v, nhan) in ((-4, $-4$), (-2, $-2$), (2, $2$), (4, $4$)) { tag((0, v * sy), text(size: 7.5pt, nhan), pos: "west", gap: 0.08) }
})

= Bài 17. Máy phát điện xoay chiều

#yeu-cau[
  - Thảo luận để thiết kế phương án (hoặc mô tả được phương án) tạo ra dòng điện xoay chiều.
  - Nêu được: chu kì, tần số, giá trị cực đại, giá trị hiệu dụng của cường độ dòng điện và điện áp xoay chiều.
  - Thảo luận để nêu được một số ứng dụng của dòng điện xoay chiều trong cuộc sống, tầm quan trọng của việc tuân thủ quy tắc an toàn điện.
]

== I. Kiến thức cơ bản

=== 1. Nguyên tắc tạo ra dòng điện xoay chiều
Cho khung dây phẳng $N$ vòng, diện tích mỗi vòng $S$, quay đều với tốc độ góc $omega$ quanh trục vuông góc với các đường sức của từ trường đều $arrow(B)$. Chọn $t = 0$ lúc pháp tuyến $arrow(n)$ cùng hướng $arrow(B)$; lúc $t$, góc giữa $arrow(n)$ và $arrow(B)$ là $alpha = omega t$ (Hình 17.1a). Từ thông qua khung:
$ Phi = N B S cos omega t = Phi_0 cos omega t, quad Phi_0 = N B S. $
Từ thông biến thiên điều hòa nên trong khung xuất hiện suất điện động cảm ứng (định luật Faraday):
$ e = -Phi'(t) = omega N B S sin omega t = E_0 cos(omega t - pi/2), quad E_0 = omega N B S = omega Phi_0. $
Tổng quát, $e = E_0 cos(omega t + phi_0)$ — gọi là *suất điện động xoay chiều*, với chu kì và tần số
$ T = (2 pi)/omega, quad f = 1/T = omega/(2 pi). $
Nối hai đầu khung với mạch ngoài kín, trong mạch có dòng điện biến thiên cùng tần số — *dòng điện xoay chiều*. Vậy: *nguyên tắc tạo ra dòng điện xoay chiều dựa trên hiện tượng cảm ứng điện từ*, làm cho từ thông qua khung dây biến thiên điều hòa.

#hinh(hinh-17-khung-quay(), [Hình 17.1. Khi mặt khung vuông góc với $arrow(B)$ ($Phi$ cực đại) thì $e = 0$; khi mặt khung song song với $arrow(B)$ ($Phi = 0$) thì $|e|$ cực đại.])

=== 2. Dòng điện xoay chiều
Điện áp và cường độ dòng điện xoay chiều biến thiên theo hàm cosin (hoặc sin) của thời gian:
$ u = U_0 cos(omega t + phi_u), quad i = I_0 cos(omega t + phi_i). $
- $u$, $i$: giá trị tức thời; $U_0$, $I_0$: giá trị cực đại (biên độ); $omega$: tần số góc (rad/s);
- $(omega t + phi)$: pha; $phi_u$, $phi_i$: pha ban đầu; $Delta phi = phi_u - phi_i$: độ lệch pha giữa $u$ và $i$.

=== 3. Giá trị hiệu dụng
Dòng điện xoay chiều cũng có tác dụng nhiệt như dòng điện không đổi. *Cường độ hiệu dụng* $I$ của dòng điện xoay chiều là cường độ của dòng điện không đổi mà khi cùng chạy qua một điện trở trong cùng một thời gian (đủ dài so với chu kì) thì tỏa ra cùng nhiệt lượng:
$ I = I_0/sqrt(2), quad U = U_0/sqrt(2), quad E = E_0/sqrt(2). $
- Ampe kế, vôn kế xoay chiều chỉ *giá trị hiệu dụng*. Các số ghi trên thiết bị điện (như $220 thin "V" - 50 thin "Hz"$) là giá trị hiệu dụng: điện áp lưới có $U_0 = 220 sqrt(2) approx 311 thin "V"$.
- Công suất tỏa nhiệt trên điện trở: $P = I^2 R = (I_0^2 R)/2$.

=== 4. Máy phát điện xoay chiều
- *Cấu tạo:* hai bộ phận chính là *phần cảm* (nam châm điện hoặc nam châm vĩnh cửu, tạo ra từ trường) và *phần ứng* (các cuộn dây, nơi xuất hiện suất điện động cảm ứng). Bộ phận đứng yên gọi là *stato*, bộ phận quay gọi là *rôto*.
- *Cách 1:* stato là nam châm, rôto là khung dây. Để đưa điện ra mạch ngoài, mỗi đầu khung nối với một *vành khuyên* quay cùng khung; hai *chổi quét* tì lên hai vành khuyên dẫn điện ra ngoài.
- *Cách 2:* rôto là nam châm (thường là nam châm điện nuôi bằng dòng một chiều), stato gồm nhiều cuộn dây có lõi thép xếp thành vòng tròn. Điện được lấy trực tiếp từ các cuộn dây đứng yên, không cần vành khuyên, chổi quét — thích hợp cho máy công suất lớn (thủy điện, nhiệt điện) vì chổi quét nhanh mòn khi quay nhanh.

=== 5. Ứng dụng và an toàn điện
- Dòng điện xoay chiều dễ biến đổi điện áp bằng máy biến áp, nên được dùng để truyền tải điện năng đi xa và trong sinh hoạt, sản xuất; nhờ các tác dụng nhiệt, từ, phát sáng, sinh lí… (đèn, động cơ, bếp điện, máy chụp X-quang, máy siêu âm, máy sốc điện…).
- *Quy tắc an toàn:* tuân thủ biển báo; tuyệt đối không chạm vào chỗ hở của dây điện hay cắm vật kim loại vào ổ điện; tránh xa khu vực có điện thế nguy hiểm; kiểm tra, bảo trì thiết bị định kì; ngắt nguồn khi có thiên tai, sấm sét; không dùng thiết bị điện khi đang sạc pin; lắp thiết bị đóng ngắt (cầu dao, aptomat) ở vị trí dễ tiếp cận.

== II. Kiến thức nâng cao #nang-cao-tag

=== 1. Vì sao $I = I_0/sqrt(2)$?
Nhiệt lượng tỏa ra trên $R$ trong một chu kì: $Q = R integral_0^T I_0^2 cos^2(omega t) thin d t = R I_0^2 T/2$ (vì giá trị trung bình của $cos^2$ trong một chu kì bằng $1/2$). Cho bằng nhiệt lượng $I^2 R T$ của dòng không đổi, ta được $I^2 = I_0^2/2$.

=== 2. Mối liên hệ giữa $e$ và $Phi$
$e$ trễ pha $pi/2$ so với $Phi$, nên tại mọi thời điểm
$ (e/E_0)^2 + (Phi/Phi_0)^2 = 1. $
Đồ thị $e(t)$ là "độ dốc" của đồ thị $Phi(t)$ đổi dấu (Hình 17.1b): khi $Phi$ qua giá trị $0$ thì $|e|$ cực đại.

=== 3. Máy phát nhiều cặp cực. Máy phát ba pha
- Rôto có $p$ cặp cực quay với tốc độ $n$ vòng/giây: mỗi vòng quay từ thông qua mỗi cuộn dây biến thiên $p$ chu kì, nên $f = p n$ (nếu $n$ tính bằng vòng/phút thì $f = (p n)/60$). Nhờ đó máy quay chậm vẫn cho tần số $50 thin "Hz"$.
- *Máy phát ba pha:* stato có ba cuộn dây đặt lệch nhau $120 degree$ trên vòng tròn, rôto là nam châm quay. Ba suất điện động cùng biên độ, cùng tần số, lệch pha nhau $(2 pi)/3$:
  $ e_1 = E_0 cos omega t, quad e_2 = E_0 cos(omega t - (2 pi)/3), quad e_3 = E_0 cos(omega t + (2 pi)/3), $
  và $e_1 + e_2 + e_3 = 0$ tại mọi thời điểm. Dòng ba pha truyền tải tiết kiệm dây dẫn và tạo được từ trường quay cho động cơ không đồng bộ.

=== 4. Đọc đồ thị và viết biểu thức
Từ đồ thị $i(t)$ (hoặc $u(t)$): biên độ $I_0$ = giá trị cực đại; chu kì $T$ = khoảng thời gian giữa hai đỉnh liên tiếp; pha ban đầu $phi$ xác định từ $i(0) = I_0 cos phi$ và chiều biến thiên lúc $t = 0$: đồ thị *đi lên* thì $phi < 0$, *đi xuống* thì $phi > 0$.

=== 5. Năng lượng trong máy phát
Khi máy phát cấp điện cho mạch ngoài, dòng điện trong khung chịu lực từ tạo mômen cản (định luật Lenz). Muốn khung quay đều, động cơ (tua bin) phải cung cấp công suất cơ đúng bằng công suất điện: máy phát là thiết bị biến đổi cơ năng thành điện năng.

#ghi-nho[
  $Phi = N B S cos(omega t + phi)$; $e = E_0 cos(omega t + phi - pi/2)$, $E_0 = omega N B S$; $T = 2 pi/omega$, $f = 1/T$. Giá trị hiệu dụng $= "cực đại"/sqrt(2)$; dụng cụ đo và số ghi trên thiết bị là giá trị hiệu dụng. Máy phát: phần cảm tạo từ trường, phần ứng tạo suất điện động.
  #nang-cao-tag $(e/E_0)^2 + (Phi/Phi_0)^2 = 1$; $f = p n$; ba pha lệch nhau $2 pi/3$, tổng bằng 0; $P = I^2 R = I_0^2 R/2$.
]

#bay[
  (1) Nhầm $omega$ (rad/s) với số vòng quay mỗi giây $n$: $omega = 2 pi n$. (2) Cho rằng khung ở vị trí mặt phẳng vuông góc $arrow(B)$ thì suất điện động cực đại — thực ra lúc đó $e = 0$. (3) Lấy $I_0$ thay cho $I$ khi tính nhiệt lượng. (4) Quên đổi $"cm"^2$ ra $"m"^2$.
]

== III. Ví dụ minh họa

#vi-du([17.1])[
  Khung dây phẳng $100$ vòng, diện tích mỗi vòng $50 thin "cm"^2$, quay đều với tốc độ $50$ vòng/s quanh trục vuông góc với từ trường đều $B = 0,2 thin "T"$. Chọn $t = 0$ lúc pháp tuyến của khung cùng hướng với $arrow(B)$. (a) Viết biểu thức từ thông qua khung và suất điện động trong khung. (b) Tính suất điện động hiệu dụng. (c) Tính $e$ và $Phi$ tại $t = 1/600 thin "s"$.
][
  (a) $omega = 2 pi n = 100 pi thin "rad/s"$; $Phi_0 = N B S = 100 dot 0,2 dot 50 dot 10^(-4) = 0,1 thin "Wb"$; $E_0 = omega Phi_0 = 10 pi approx 31,4 thin "V"$.
  $ Phi = 0,1 cos(100 pi t) thin ("Wb"), quad e = 31,4 sin(100 pi t) = 31,4 cos(100 pi t - pi/2) thin ("V"). $
  (b) $E = E_0/sqrt(2) approx 22,2 thin "V"$.

  (c) $100 pi dot 1/600 = pi/6$: $e = 31,4 sin(pi/6) = 15,7 thin "V"$; $Phi = 0,1 cos(pi/6) approx 0,087 thin "Wb"$. Kiểm tra: $((15,7)/(31,4))^2 + ((0,0866)/(0,1))^2 = 0,25 + 0,75 = 1$.
]

#vi-du([17.2])[
  Đồ thị cường độ dòng điện xoay chiều chạy qua một điện trở như Hình 17.2. (a) Xác định $I_0$, $I$, $T$, $f$ và pha ban đầu; viết biểu thức $i(t)$. (b) Tìm thời điểm đầu tiên dòng điện đạt cực đại và thời điểm đầu tiên dòng điện bằng $0$.
  #hinh(hinh-17-do-thi-i(), [Hình 17.2. Đồ thị $i(t)$.])
][
  (a) Đọc đồ thị: $I_0 = 4 thin "A"$, nên $I = 2 sqrt(2) approx 2,83 thin "A"$. Hai đỉnh liên tiếp cách nhau $T = 20 thin "ms"$, nên $f = 50 thin "Hz"$, $omega = 100 pi thin "rad/s"$. Lúc $t = 0$: $i = 2 thin "A" = I_0/2$ và đang tăng, nên $cos phi = 1/2$ với $phi < 0$: $phi = -pi/3$.
  $ i = 4 cos(100 pi t - pi/3) thin ("A"). $
  (b) $i = I_0$ khi $100 pi t - pi/3 = 0$, tức $t = 1/300 thin "s" approx 3,3 thin "ms"$. $i = 0$ lần đầu khi $100 pi t - pi/3 = pi/2$, tức $t = 1/120 thin "s" approx 8,3 thin "ms"$ — khớp với đồ thị.
]

== IV. Luyện tập

#phan-de[Phần I. Trắc nghiệm nhiều phương án]

#vp-question(
  [Nguyên tắc tạo ra dòng điện xoay chiều dựa trên],
  options: ([hiện tượng cảm ứng điện từ.], [tác dụng nhiệt của dòng điện.], [tác dụng từ của dòng điện.], [hiện tượng nhiễm điện do hưởng ứng.]),
  ans: "A",
  sol: [Làm từ thông qua khung dây biến thiên điều hòa thì trong khung xuất hiện suất điện động cảm ứng xoay chiều — hiện tượng cảm ứng điện từ. *Chọn A.*],
)

#vp-question(
  [Trên một ấm điện có ghi $220 thin "V" - 1000 thin "W"$. Số $220 thin "V"$ là],
  options: ([điện áp cực đại.], [điện áp tức thời.], [điện áp hiệu dụng.], [điện áp trung bình.]),
  ans: "C",
  sol: [Các số ghi trên thiết bị dùng điện xoay chiều là giá trị hiệu dụng. Điện áp cực đại là $220 sqrt(2) approx 311 thin "V"$. *Chọn C.*],
)

#vp-question(
  [Dòng điện xoay chiều có biểu thức $i = 2 sqrt(2) cos(100 pi t + pi/6) thin ("A")$. Cường độ hiệu dụng và tần số của dòng điện là],
  options: ([$2 sqrt(2) thin "A"$; $50 thin "Hz"$.], [$2 thin "A"$; $100 thin "Hz"$.], [$2 sqrt(2) thin "A"$; $100 pi thin "Hz"$.], [$2 thin "A"$; $50 thin "Hz"$.]),
  ans: "D",
  sol: [$I = I_0/sqrt(2) = 2 thin "A"$; $f = omega/(2 pi) = (100 pi)/(2 pi) = 50 thin "Hz"$. *Chọn D.* _Bẫy:_ $2 sqrt(2) thin "A"$ là giá trị cực đại; $100 pi$ là tần số góc (rad/s).],
)

#vp-question(
  [Khung dây $200$ vòng, diện tích mỗi vòng $100 thin "cm"^2$, quay đều với tốc độ $3000$ vòng/phút quanh trục vuông góc với từ trường đều $B = 0,05 thin "T"$. Suất điện động hiệu dụng trong khung xấp xỉ bằng],
  options: ($31,4 thin "V"$, $3,5 thin "V"$, $22,2 thin "V"$, $44,4 thin "V"$),
  ans: "C",
  sol: [$n = 50$ vòng/s, $omega = 100 pi thin "rad/s"$; $E_0 = omega N B S = 100 pi dot 200 dot 0,05 dot 0,01 = 10 pi approx 31,4 thin "V"$; $E = E_0/sqrt(2) approx 22,2 thin "V"$. *Chọn C.* _Bẫy:_ $31,4 thin "V"$ là giá trị cực đại; $3,5 thin "V"$ là lấy $omega = 50 thin "rad/s"$; $44,4 thin "V"$ là nhân thay vì chia $sqrt(2)$.],
)

#vp-question(
  [Một khung dây quay đều trong từ trường đều quanh trục vuông góc với đường sức từ. Suất điện động cảm ứng trong khung bằng $0$ khi],
  options: ([mặt phẳng khung vuông góc với đường sức từ.], [mặt phẳng khung song song với đường sức từ.], [vectơ pháp tuyến của khung vuông góc với đường sức từ.], [từ thông qua khung bằng $0$.]),
  ans: "A",
  sol: [$e = E_0 sin omega t = 0$ khi $omega t = 0$ hoặc $pi$, tức $arrow(n)$ song song với $arrow(B)$: mặt phẳng khung vuông góc với đường sức, từ thông có độ lớn cực đại. Ba phương án còn lại cùng là vị trí $Phi = 0$, khi đó $|e|$ cực đại. *Chọn A.*],
)

#vp-question(
  [#nang-cao-tag Một máy phát điện xoay chiều có rôto gồm $4$ cặp cực. Để máy phát ra dòng điện tần số $60 thin "Hz"$ thì rôto phải quay với tốc độ],
  options: ([$15$ vòng/phút.], [$900$ vòng/phút.], [$240$ vòng/phút.], [$1800$ vòng/phút.]),
  ans: "B",
  sol: [$f = (p n)/60$ với $n$ tính bằng vòng/phút: $n = (60 f)/p = (60 dot 60)/4 = 900$ vòng/phút. *Chọn B.* _Bẫy:_ $15$ là số vòng mỗi *giây*; $240$ là tích $f p$.],
)

#phan-de[Phần II. Trắc nghiệm đúng/sai]

#vp-question(
  [Dòng điện $i = 4 cos(100 pi t) thin ("A")$ chạy qua một điện trở $R = 50 thin Omega$.],
  type: "tf",
  statements: (
    [Tần số của dòng điện là $50 thin "Hz"$.],
    [Cường độ hiệu dụng của dòng điện là $4 thin "A"$.],
    [Nhiệt lượng tỏa ra trên điện trở trong $1$ phút là $24 thin "kJ"$.],
    [Tại thời điểm $t = 0,005 thin "s"$, cường độ dòng điện bằng $4 thin "A"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S"),
  sol: [
    a) Đúng: $f = (100 pi)/(2 pi) = 50 thin "Hz"$. \
    b) Sai: $I = 4/sqrt(2) = 2 sqrt(2) thin "A"$. \
    c) Đúng: $Q = I^2 R t = 8 dot 50 dot 60 = 24 thin 000 thin "J"$. \
    d) Sai: $i = 4 cos(pi/2) = 0$ (sau một phần tư chu kì).
  ],
)

#phan-de[Phần III. Trắc nghiệm trả lời ngắn]

#vp-question(
  [Điện áp xoay chiều $u = 220 sqrt(2) cos(100 pi t) thin ("V")$. Điện áp cực đại bằng bao nhiêu vôn (làm tròn đến hàng đơn vị)?],
  type: "short", ans: "311",
  sol: [$U_0 = 220 sqrt(2) approx 311 thin "V"$. *Đáp án: 311.*],
)

#vp-question(
  [Khung dây $100$ vòng, diện tích mỗi vòng $60 thin "cm"^2$, quay đều $50$ vòng/s trong từ trường đều $B = 0,2 thin "T"$ quanh trục vuông góc với đường sức. Suất điện động cực đại trong khung bằng bao nhiêu vôn (làm tròn đến hàng phần mười)?],
  type: "short", ans: "37,7",
  sol: [$E_0 = omega N B S = 100 pi dot 100 dot 0,2 dot 60 dot 10^(-4) = 12 pi approx 37,7 thin "V"$. *Đáp án: 37,7.*],
)


// ============================================================================
// BÀI 18. ỨNG DỤNG HIỆN TƯỢNG CẢM ỨNG ĐIỆN TỪ
// ============================================================================
// Hình 18.1: máy biến áp — lõi thép khép kín, cuộn sơ cấp N1 nối nguồn xoay chiều, cuộn thứ cấp N2 nối tải R.
#let hinh-18-may-bien-ap() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  draw.rect((0, 0), (4.4, 3.0), fill: luma(80%), stroke: 0.6pt + luma(35%))
  draw.rect((0.75, 0.75), (3.65, 2.25), fill: white, stroke: 0.6pt + luma(35%))
  for k in (0.25, 0.5) {
    draw.rect((k, k), (4.4 - k, 3.0 - k), stroke: 0.25pt + luma(60%))
  }
  marked-line((0.375, 0.375), (4.025, 0.375), (4.025, 2.625), (0.375, 2.625), (0.375, 0.375), color: pal.bfield, width: 0.8pt, marks: (0.13, 0.38, 0.63, 0.88), dash: "dashed")
  draw.content((2.2, 3.3), text(fill: pal.bfield)[$Phi$ (từ thông chung)])
  for i in range(7) {
    let y = 0.95 + i * 0.18
    draw.line((-0.13, y - 0.05), (0.88, y + 0.05), stroke: 1.5pt + colors.orange)
  }
  for i in range(4) {
    let y = 1.15 + i * 0.22
    draw.line((3.52, y - 0.05), (4.53, y + 0.05), stroke: 1.5pt + colors.orange)
  }
  wire((-0.13, 0.9), (-1.3, 0.9), (-1.3, 1.22))
  wire((-0.13, 2.08), (-1.3, 2.08), (-1.3, 1.78))
  draw.circle((-1.3, 1.5), radius: 0.28, fill: white, stroke: 0.8pt)
  draw.content((-1.3, 1.5), text(size: 11pt)[$tilde$])
  draw.content((-2.0, 1.5), $U_1$)
  wire((4.53, 1.1), (5.7, 1.1), (5.7, 1.12))
  wire((4.53, 1.86), (5.7, 1.86), (5.7, 1.84))
  element((5.7, 1.12), (5.7, 1.84), kind: "resistor", label: $R$, side: -1)
  draw.content((5.05, 1.48), $U_2$)
  draw.content((1.15, 1.5), text(fill: colors.orange)[$N_1$])
  draw.content((3.25, 1.5), text(fill: colors.orange)[$N_2$])
  draw.content((2.2, -0.35), text(size: 8.5pt)[lõi thép kĩ thuật điện (các lá thép mỏng ghép cách điện)])
})

// Hình 18.2: thí nghiệm dòng Foucault — tấm kim loại dao động qua vùng từ trường (B hướng vào);
// tấm đang đi sang phải ra khỏi vùng từ trường: từ thông vào giảm, dòng xoáy cùng chiều kim đồng hồ.
#let hinh-18-foucault() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  let panel(cx, xe-ranh) = {
    draw.rect((cx - 1.2, -0.4), (cx + 0.6, 1.5), fill: rgb(219, 234, 254, 70%), stroke: 0.5pt + pal.bfield)
    field-symbols((cx - 1.2, -0.4), (cx + 0.6, 1.5), dir: "in", nx: 4, ny: 4, size: 0.07)
    let T = (cx, 3.6)
    let P = (cx + 0.6, 0.55)
    draw.line(T, (P.at(0), P.at(1) + 0.6), stroke: 1pt + luma(35%))
    draw.circle(T, radius: 0.06, fill: black)
    draw.rect((P.at(0) - 0.6, P.at(1) - 0.6), (P.at(0) + 0.6, P.at(1) + 0.6), fill: rgb(200, 200, 205, 75%), stroke: 0.7pt + luma(30%))
    if xe-ranh {
      for dx in (-0.3, 0, 0.3) {
        draw.rect((P.at(0) + dx - 0.05, P.at(1) - 0.62), (P.at(0) + dx + 0.05, P.at(1) + 0.35), fill: white, stroke: 0.5pt + luma(30%))
      }
      for dx in (-0.45, -0.15) {
        draw.circle((P.at(0) + dx, P.at(1) - 0.1), radius: (0.07, 0.22), stroke: 0.9pt + colors.orange)
      }
    } else {
      draw.circle(P, radius: (0.38, 0.42), stroke: 1.1pt + colors.orange)
      draw.arc(P, start: 110deg, stop: 70deg, radius: (0.38, 0.42), anchor: "origin", stroke: 1.1pt + colors.orange, mark: head(colors.orange, size: 0.8))
    }
    velocity((P.at(0) + 0.7, P.at(1) + 0.75), (P.at(0) + 1.4, P.at(1) + 0.75), label: $arrow(v)$, pos: "east")
  }
  panel(0, false)
  draw.content((0, -0.9), text(size: 8.5pt)[(a) Tấm liền: dừng lại nhanh])
  panel(5.2, true)
  draw.content((5.2, -0.9), text(size: 8.5pt)[(b) Tấm xẻ rãnh: dao động lâu hơn])
})

// Hình 18.3: sơ đồ truyền tải điện năng đi xa.
#let hinh-18-truyen-tai() = vp-canvas(length: 0.78cm, text-size: 8.5pt, {
  import vp-draw: *
  let hop(x0, x1, nhan, c) = {
    draw.rect((x0, -0.5), (x1, 0.5), radius: 0.12, fill: c.lighten(85%), stroke: 0.8pt + c)
    draw.content(((x0 + x1) / 2, 0), align(center, text(size: 8pt, nhan)))
  }
  hop(0, 2.2, [Nhà máy\ điện], colors.green)
  hop(3.0, 5.2, [Máy biến áp\ tăng áp], colors.blue)
  hop(9.0, 11.2, [Máy biến áp\ hạ áp], colors.blue)
  hop(12.0, 14.2, [Nơi\ tiêu thụ], colors.green)
  for (a, b) in ((2.2, 3.0), (11.2, 12.0)) { draw.line((a, 0), (b, 0), stroke: 1pt, mark: head(black, size: 0.8)) }
  draw.line((5.2, 0.22), (9.0, 0.22), stroke: 1.4pt + colors.orange)
  draw.line((5.2, -0.22), (9.0, -0.22), stroke: 1.4pt + colors.orange)
  draw.content((7.1, 0.65), text(size: 8pt)[đường dây tải điện, điện trở $R$])
  draw.content((7.1, -0.7), text(size: 8pt)[$P_("hp") = I^2 R$])
  draw.content((4.1, -0.85), text(size: 8pt)[$U$ tăng, $I$ giảm])
  draw.content((10.1, -0.85), text(size: 8pt)[$U$ giảm về $220 thin "V"$])
})

= Bài 18. Ứng dụng hiện tượng cảm ứng điện từ

#yeu-cau[
  - Giải thích được nguyên tắc hoạt động của máy biến áp, sạc không dây, đàn ghi ta điện; vận dụng được $U_1/U_2 = N_1/N_2$.
  - Vận dụng định luật Faraday và định luật Lenz để giải thích một số ứng dụng của hiện tượng cảm ứng điện từ trong cuộc sống: phanh điện từ, bếp từ, dòng điện Foucault…
]

== I. Kiến thức cơ bản

=== 1. Máy biến áp
- *Công dụng:* biến đổi điện áp xoay chiều (tăng hoặc giảm) mà không làm thay đổi tần số.
- *Cấu tạo:* một *lõi thép* khép kín (gồm nhiều lá thép silic mỏng ghép cách điện với nhau) và hai cuộn dây đồng có số vòng khác nhau quấn trên lõi. Cuộn nối với nguồn điện xoay chiều là *cuộn sơ cấp* ($N_1$ vòng); cuộn nối với tải tiêu thụ là *cuộn thứ cấp* ($N_2$ vòng) (Hình 18.1).
- *Nguyên tắc hoạt động:* dựa trên hiện tượng cảm ứng điện từ. Dòng điện xoay chiều trong cuộn sơ cấp tạo ra từ thông biến thiên trong lõi thép; lõi dẫn gần như toàn bộ đường sức từ nên từ thông $Phi$ qua *mỗi vòng* của hai cuộn là như nhau. Trong cuộn thứ cấp xuất hiện suất điện động cảm ứng xoay chiều cùng tần số.
- *Công thức:* $e_1 = -N_1 Phi'$, $e_2 = -N_2 Phi'$; bỏ qua điện trở các cuộn dây thì
  $ U_1/U_2 = N_1/N_2. $
  $N_2 > N_1$: *máy tăng áp*; $N_2 < N_1$: *máy hạ áp*.
- Máy biến áp *không* hoạt động với dòng điện một chiều không đổi (từ thông không biến thiên).

#hinh(hinh-18-may-bien-ap(), [Hình 18.1. Sơ đồ cấu tạo máy biến áp.])

=== 2. Sạc không dây
Đế sạc chứa một cuộn dây có dòng điện xoay chiều (đóng vai trò cuộn sơ cấp); trong điện thoại có một cuộn dây nối với pin (cuộn thứ cấp). Khi đặt điện thoại lên đế, từ trường biến thiên của cuộn trong đế làm xuất hiện suất điện động cảm ứng trong cuộn của điện thoại để sạc pin — hoạt động như một máy biến áp không có lõi thép, nên hai cuộn phải đặt sát và thẳng hàng.

=== 3. Đàn ghi ta điện
Dưới các dây đàn bằng thép có các cuộn cảm ứng; mỗi cuộn quấn quanh một nam châm vĩnh cửu nhỏ. Đoạn dây đàn ngay trên nam châm bị từ hóa thành một nam châm nhỏ. Khi gảy, dây dao động làm từ thông qua cuộn dây biến thiên với cùng tần số dao động của dây, nên trong cuộn xuất hiện dòng điện cảm ứng có tần số bằng tần số âm; tín hiệu được đưa đến máy tăng âm và loa. Vì vậy dây đàn phải làm bằng thép (vật liệu sắt từ); gảy mạnh thì dây dao động với biên độ lớn, $lr(|(Delta Phi)/(Delta t)|)$ lớn, âm phát ra to hơn.

=== 4. Dòng điện Foucault (dòng điện xoáy)
Dòng điện cảm ứng xuất hiện trong *khối vật dẫn* khi nó chuyển động trong từ trường hoặc đặt trong từ trường biến thiên gọi là *dòng điện Foucault*. Dòng Foucault chạy theo các đường cong kín trong khối vật dẫn (tính chất xoáy).
- *Tác dụng cản trở chuyển động* (định luật Lenz): tấm kim loại dao động giữa hai cực nam châm dừng lại nhanh (Hình 18.2a). Nếu xẻ rãnh tấm kim loại, điện trở đối với dòng xoáy tăng, dòng Foucault giảm, tấm dao động lâu hơn (Hình 18.2b). Ứng dụng: *phanh điện từ* (xe tải nặng, tàu điện), làm tắt nhanh dao động của kim đồng hồ đo điện, công tơ điện.
- *Tác dụng nhiệt:* dòng Foucault làm vật dẫn nóng lên. Có lợi: *bếp từ*, lò cảm ứng luyện kim. Có hại: làm nóng lõi máy biến áp, động cơ, gây hao phí điện năng. Cách giảm: dùng lõi gồm nhiều lá thép mỏng phủ sơn cách điện, ghép song song với đường sức từ.

#hinh(hinh-18-foucault(), [Hình 18.2. Thí nghiệm về dòng điện Foucault: $arrow(B)$ hướng vào mặt phẳng hình, nét cam là dòng điện xoáy.])

=== 5. Một số ứng dụng khác
Micrô điện động (màng rung gắn cuộn dây dao động trong từ trường nam châm — âm thanh thành tín hiệu điện); máy phát điện; cổng từ an ninh; đầu đọc thẻ từ; phanh điện từ; công tơ điện.

== II. Kiến thức nâng cao #nang-cao-tag

=== 1. Máy biến áp lí tưởng và máy biến áp thực
- *Lí tưởng* (hiệu suất 100%): công suất sơ cấp bằng công suất thứ cấp, $U_1 I_1 = U_2 I_2$, nên
  $ I_1/I_2 = U_2/U_1 = N_2/N_1. $
  Máy tăng áp thì giảm cường độ dòng điện và ngược lại: cuộn có điện áp cao dùng dây nhỏ, cuộn có điện áp thấp dùng dây to.
- *Thực:* có hao phí do điện trở cuộn dây (tỏa nhiệt), dòng Foucault và sự từ hóa lại lõi thép; hiệu suất $H = P_2/P_1$ thường trên 95%.

=== 2. Truyền tải điện năng đi xa
Nhà máy phát công suất $P$ với điện áp $U$ (hệ số công suất $cos phi$), đường dây có điện trở tổng $R$. Cường độ dòng điện trên dây $I = P/(U cos phi)$, công suất hao phí do tỏa nhiệt:
$ P_("hp") = I^2 R = (P^2 R)/(U^2 cos^2 phi). $
Với $P$ và $R$ xác định, *tăng điện áp $U$ lên $k$ lần thì hao phí giảm $k^2$ lần*. Vì vậy ở đầu đường dây đặt máy tăng áp (lên hàng trăm kV), đến nơi tiêu thụ dùng máy hạ áp (Hình 18.3). Hiệu suất truyền tải $H = 1 - P_("hp")/P$; độ giảm điện áp trên dây $Delta U = I R$.

#hinh(hinh-18-truyen-tai(), [Hình 18.3. Sơ đồ truyền tải điện năng đi xa.])

=== 3. Vì sao bếp từ dùng dòng điện tần số cao?
Cuộn dây dưới mặt bếp có dòng điện xoay chiều tần số khoảng $20 - 100 thin "kHz"$. Tần số lớn làm từ thông qua đáy nồi biến thiên rất nhanh, suất điện động cảm ứng và dòng Foucault trong đáy nồi lớn, công suất tỏa nhiệt lớn. Đáy nồi phải làm bằng vật liệu sắt từ (thép, gang) để từ trường tập trung qua đáy; nồi nhôm, đồng, thủy tinh không dùng được. Mặt bếp (kính) không bị nóng do dòng điện, chỉ nóng vì tiếp xúc với đáy nồi.

#ghi-nho[
  Máy biến áp: $U_1/U_2 = N_1/N_2$; chỉ hoạt động với dòng xoay chiều; lõi gồm các lá thép mỏng cách điện để giảm dòng Foucault. Dòng Foucault: cản trở chuyển động (phanh điện từ) và tỏa nhiệt (bếp từ, hao phí trong lõi thép).
  #nang-cao-tag Lí tưởng: $I_1/I_2 = N_2/N_1$. Truyền tải: $P_("hp") = P^2 R/(U cos phi)^2$; tăng $U$ lên $k$ lần thì hao phí giảm $k^2$ lần; $H = 1 - P_("hp")/P$.
]

#bay[
  (1) Đảo tỉ số: $U_1/U_2 = N_1/N_2$ nhưng $I_1/I_2 = N_2/N_1$. (2) Cho rằng máy biến áp làm thay đổi tần số hoặc dùng được với nguồn một chiều. (3) Nghĩ rằng tăng $U$ lên $k$ lần thì hao phí giảm $k$ lần.
]

== III. Ví dụ minh họa

#vi-du([18.1])[
  Một máy biến áp lí tưởng có cuộn sơ cấp $2000$ vòng, cuộn thứ cấp $100$ vòng. Đặt vào cuộn sơ cấp điện áp xoay chiều $220 thin "V"$. (a) Đây là máy tăng áp hay hạ áp? Tính điện áp hiệu dụng ở cuộn thứ cấp. (b) Cuộn thứ cấp nối với một bóng đèn có dòng điện $2 thin "A"$. Tính cường độ dòng điện ở cuộn sơ cấp.
][
  (a) $N_2 < N_1$ nên là máy hạ áp: $U_2 = U_1 N_2/N_1 = 220 dot 100/2000 = 11 thin "V"$.

  (b) Máy lí tưởng: $I_1 = I_2 N_2/N_1 = 2 dot 100/2000 = 0,1 thin "A"$. Kiểm tra: $U_1 I_1 = 22 thin "W" = U_2 I_2$.
]

#vi-du([18.2 #nang-cao-tag])[
  Một nhà máy điện truyền đi công suất $500 thin "kW"$ dưới điện áp $25 thin "kV"$ trên đường dây có điện trở tổng $20 thin Omega$ (hệ số công suất bằng 1). (a) Tính công suất hao phí, hiệu suất truyền tải và độ giảm điện áp trên dây. (b) Nếu tăng điện áp truyền tải lên $50 thin "kV"$ thì hiệu suất là bao nhiêu?
][
  (a) $I = P/U = (500 thin 000)/(25 thin 000) = 20 thin "A"$; $P_("hp") = I^2 R = 400 dot 20 = 8000 thin "W" = 8 thin "kW"$.
  $ H = 1 - 8/500 = 98,4 %, quad Delta U = I R = 400 thin "V". $
  (b) $U$ tăng 2 lần thì hao phí giảm 4 lần: $P_("hp") = 2 thin "kW"$, $H = 1 - 2/500 = 99,6 %$.
]

== IV. Luyện tập

#phan-de[Phần I. Trắc nghiệm nhiều phương án]

#vp-question(
  [Máy biến áp hoạt động dựa trên],
  options: ([tác dụng nhiệt của dòng điện.], [tác dụng của lực từ lên dòng điện.], [hiện tượng cảm ứng điện từ.], [hiện tượng quang điện.]),
  ans: "C",
  sol: [Dòng điện xoay chiều ở cuộn sơ cấp tạo từ thông biến thiên trong lõi, làm xuất hiện suất điện động cảm ứng ở cuộn thứ cấp. *Chọn C.*],
)

#vp-question(
  [Lõi của máy biến áp được ghép từ nhiều lá thép mỏng cách điện với nhau nhằm],
  options: ([tăng từ thông qua cuộn thứ cấp.], [giảm điện trở của các cuộn dây.], [cách điện giữa hai cuộn dây.], [giảm hao phí do dòng điện Foucault.]),
  ans: "D",
  sol: [Các lá thép mỏng cách điện làm tăng điện trở đối với dòng điện xoáy, giảm dòng Foucault và hao phí tỏa nhiệt trong lõi. *Chọn D.*],
)

#vp-question(
  [Một máy biến áp lí tưởng có cuộn sơ cấp $1100$ vòng, cuộn thứ cấp $50$ vòng. Đặt vào cuộn sơ cấp điện áp xoay chiều $220 thin "V"$ thì điện áp hiệu dụng ở hai đầu cuộn thứ cấp để hở là],
  options: ($10 thin "V"$, $4840 thin "V"$, $22 thin "V"$, $5 thin "V"$),
  ans: "A",
  sol: [$U_2 = U_1 N_2/N_1 = 220 dot 50/1100 = 10 thin "V"$. *Chọn A.* _Bẫy:_ $4840 thin "V"$ là đảo tỉ số.],
)

#vp-question(
  [Nối cuộn sơ cấp của một máy biến áp với nguồn điện *một chiều* không đổi. Khi dòng điện trong cuộn sơ cấp đã ổn định, điện áp giữa hai đầu cuộn thứ cấp],
  options: ([bằng $U_1 N_2/N_1$.], [bằng $0$.], [bằng $U_1$.], [lớn gấp $sqrt(2)$ lần $U_1 N_2/N_1$.]),
  ans: "B",
  sol: [Dòng điện không đổi tạo từ thông không đổi trong lõi, nên không có suất điện động cảm ứng ở cuộn thứ cấp (chỉ xuất hiện trong khoảnh khắc đóng, ngắt mạch). *Chọn B.*],
)

#vp-question(
  [Trường hợp nào sau đây tác dụng nhiệt của dòng điện Foucault là *có lợi*?],
  options: ([Làm nóng lõi máy biến áp.], [Làm nóng lõi động cơ điện.], [Làm nóng đáy nồi trên bếp từ.], [Làm nóng lõi máy phát điện.]),
  ans: "C",
  sol: [Bếp từ dùng chính dòng Foucault trong đáy nồi để đun nấu. Ở máy biến áp, động cơ, máy phát, nhiệt do dòng Foucault là hao phí. *Chọn C.*],
)

#vp-question(
  [#nang-cao-tag Với cùng công suất truyền đi và cùng đường dây, nếu tăng điện áp ở nơi truyền đi lên $10$ lần thì công suất hao phí trên đường dây],
  options: ([giảm $10$ lần.], [tăng $100$ lần.], [giảm $sqrt(10)$ lần.], [giảm $100$ lần.]),
  ans: "D",
  sol: [$P_("hp") = (P^2 R)/(U^2 cos^2 phi)$ tỉ lệ nghịch với $U^2$: tăng $U$ lên $10$ lần thì hao phí giảm $100$ lần. *Chọn D.*],
)

#phan-de[Phần II. Trắc nghiệm đúng/sai]

#vp-question(
  [Một máy biến áp lí tưởng có cuộn sơ cấp $500$ vòng, cuộn thứ cấp $2000$ vòng. Đặt vào hai đầu cuộn sơ cấp điện áp xoay chiều $110 thin "V"$; cuộn thứ cấp nối với điện trở $R = 220 thin Omega$.],
  type: "tf",
  statements: (
    [Máy biến áp này là máy tăng áp.],
    [Điện áp hiệu dụng giữa hai đầu cuộn thứ cấp là $27,5 thin "V"$.],
    [Cường độ dòng điện hiệu dụng qua cuộn sơ cấp là $8 thin "A"$.],
    [Nếu thay nguồn bằng nguồn điện một chiều $110 thin "V"$ thì điện áp ở cuộn thứ cấp vẫn là $440 thin "V"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S"),
  sol: [
    a) Đúng: $N_2 > N_1$. \
    b) Sai: $U_2 = 110 dot 2000/500 = 440 thin "V"$. \
    c) Đúng: $I_2 = 440/220 = 2 thin "A"$, $I_1 = I_2 N_2/N_1 = 8 thin "A"$. \
    d) Sai: máy biến áp không hoạt động với dòng điện một chiều.
  ],
)

#phan-de[Phần III. Trắc nghiệm trả lời ngắn]

#vp-question(
  [Một máy hạ áp lí tưởng biến đổi điện áp $220 thin "V"$ thành $12 thin "V"$ để sạc ắc quy. Cuộn thứ cấp có $60$ vòng. Số vòng của cuộn sơ cấp là bao nhiêu?],
  type: "short", ans: "1100",
  sol: [$N_1 = N_2 U_1/U_2 = 60 dot 220/12 = 1100$ vòng. *Đáp án: 1100.*],
)

#vp-question(
  [#nang-cao-tag Một nhà máy truyền đi công suất $1 thin "MW"$ dưới điện áp $50 thin "kV"$ trên đường dây có điện trở tổng $25 thin Omega$ (hệ số công suất bằng 1). Hiệu suất truyền tải bằng bao nhiêu phần trăm?],
  type: "short", ans: "99",
  sol: [$I = P/U = 20 thin "A"$, $P_("hp") = I^2 R = 400 dot 25 = 10 thin "kW"$; $H = 1 - 10/1000 = 99 %$. *Đáp án: 99.*],
)


// ============================================================================
// BÀI 19. ĐIỆN TỪ TRƯỜNG. MÔ HÌNH SÓNG ĐIỆN TỪ
// ============================================================================
// Hình 19.2: điện trường giữa hai bản tụ (nhìn dọc trục) hướng vào và đang tăng => từ trường khép kín
// quay cùng chiều kim đồng hồ (quy tắc nắm tay phải với dE/dt), ngược với trường hợp điện trường xoáy.
#let hinh-19-tu-dien() = vp-canvas(length: 0.85cm, text-size: 8.8pt, {
  import vp-draw: *
  let C = (0, 0)
  draw.circle(C, radius: 0.95, fill: rgb(255, 237, 213, 80%), stroke: 0.8pt + pal.efield)
  for p in ((-0.42, 0.42), (0.42, 0.42), (-0.42, -0.42), (0.42, -0.42), (0, 0)) { b-in(p, radius: 0.09, color: pal.efield) }
  for r in (1.3, 1.7) {
    draw.circle(C, radius: r, stroke: 0.9pt + pal.bfield)
    for a in (0deg, 90deg, 180deg, 270deg) {
      draw.arc(C, start: a + 55deg, stop: a + 35deg, radius: r, anchor: "origin", stroke: 0.9pt + pal.bfield, mark: head(pal.bfield, size: 0.8))
    }
  }
  draw.content((2.55, 1.45), text(fill: pal.bfield)[$arrow(B)$])
  draw.content((0, -2.1), text(size: 8.5pt)[$arrow(E)$ hướng vào, đang tăng])
})

// Hình 19.3: sóng điện từ — E dao động theo Oy, B theo Oz (Oz vẽ xiên, hướng về phía người nhìn), truyền theo Ox.
#let hinh-19-song-dien-tu() = vp-canvas(length: 0.9cm, text-size: 8.8pt, {
  import vp-draw: *
  let lam = 4.0
  let k = 2 * calc.pi / lam
  let (ae, ab) = (1.2, 0.95)
  let (zx, zy) = (-0.36, -0.46)
  let xmax = 8.6
  draw.line((-0.2, 0), (xmax + 0.6, 0), stroke: 0.6pt, mark: head(black, size: 0.7))
  draw.content((xmax + 0.85, 0), $x$)
  draw.line((0, 0), (0, 1.75), stroke: 0.6pt, mark: head(black, size: 0.7))
  draw.content((0, 1.95), $y$)
  draw.line((0, 0), (zx * 1.75, zy * 1.75), stroke: 0.6pt, mark: head(black, size: 0.7))
  draw.content((zx * 1.75 - 0.15, zy * 1.75 - 0.15), $z$)
  for i in range(1, 35) {
    let x = i * 0.25
    let b = ab * calc.sin(k * x)
    if calc.abs(b) > 0.12 { draw.line((x, 0), (x + zx * b, zy * b), stroke: 0.5pt + pal.bfield, mark: head(pal.bfield, size: 0.45)) }
  }
  parametric(t => t + zx * ab * calc.sin(k * t), t => zy * ab * calc.sin(k * t), domain: (0, xmax), samples: 160, stroke: 1.2pt + pal.bfield)
  for i in range(1, 35) {
    let x = i * 0.25
    let e = ae * calc.sin(k * x)
    if calc.abs(e) > 0.12 { draw.line((x, 0), (x, e), stroke: 0.5pt + pal.efield, mark: head(pal.efield, size: 0.45)) }
  }
  plot(x => ae * calc.sin(k * x), domain: (0, xmax), samples: 160, stroke: 1.3pt + pal.efield)
  draw.content((1.0, ae + 0.28), text(fill: pal.efield)[$arrow(E)$])
  draw.content((1.0 + zx * ab - 0.3, zy * ab - 0.15), text(fill: pal.bfield)[$arrow(B)$])
  dimension((3.0, -1.55), (7.0, -1.55), $lambda$, offset: 0)
  draw.line((5.6, 1.55), (7.6, 1.55), stroke: 1.2pt + colors.green, mark: head(colors.green, size: 0.9))
  draw.content((6.6, 1.85), text(size: 8.5pt, fill: colors.green)[phương truyền sóng])
})

// Hình 19.4: thang sóng điện từ theo bước sóng (thang logarit; ranh giới giữa các vùng chỉ gần đúng).
#let hinh-19-thang-song() = vp-canvas(length: 0.82cm, text-size: 8.5pt, {
  import vp-draw: *
  let X(lg) = (4 - lg) * 0.8
  let vung = (
    ([Sóng vô tuyến], 4, -3, rgb("#bfdbfe")),
    ([Hồng ngoại], -3, -6.12, rgb("#fecaca")),
    ([Tử ngoại], -6.42, -8, rgb("#ddd6fe")),
    ([Tia X], -8, -11, rgb("#c7d2fe")),
    ([Tia gamma], -11, -14, rgb("#bbf7d0")),
  )
  for (ten, a, b, c) in vung {
    draw.rect((X(a), 0), (X(b), 0.75), fill: c, stroke: 0.5pt + luma(45%))
    draw.content(((X(a) + X(b)) / 2, 0.375), text(size: 7.8pt, ten))
  }
  let cau-vong = gradient.linear(rgb("#d62728"), rgb("#ff7f0e"), rgb("#ffd700"), rgb("#2ca02c"), rgb("#1f77b4"), rgb("#7b2cbf"))
  draw.rect((X(-6.12), 0), (X(-6.42), 0.75), fill: cau-vong, stroke: 0.5pt + luma(45%))
  // phóng to vùng ánh sáng nhìn thấy
  draw.rect((7.1, 1.35), (9.5, 1.7), fill: cau-vong, stroke: 0.5pt + luma(45%))
  draw.line((X(-6.12), 0.75), (7.1, 1.35), stroke: 0.4pt + luma(45%))
  draw.line((X(-6.42), 0.75), (9.5, 1.35), stroke: 0.4pt + luma(45%))
  draw.content((8.3, 1.95), text(size: 7.8pt)[ánh sáng nhìn thấy])
  draw.content((6.55, 1.52), text(size: 7pt)[$760 thin "nm"$])
  draw.content((10.05, 1.52), text(size: 7pt)[$380 thin "nm"$])
  // vi ba
  draw.line((X(0), 0.85), (X(0), 1.0), (X(-3), 1.0), (X(-3), 0.85), stroke: 0.5pt)
  draw.content(((X(0) + X(-3)) / 2, 1.25), text(size: 7.8pt)[vi ba])
  // trục bước sóng
  draw.line((0, -0.1), (X(-14) + 0.4, -0.1), stroke: 0.6pt, mark: head(black, size: 0.6))
  for (lg, nhan) in ((4, $10^4$), (2, $10^2$), (0, $1$), (-2, $10^(-2)$), (-4, $10^(-4)$), (-6, $10^(-6)$), (-8, $10^(-8)$), (-10, $10^(-10)$), (-12, $10^(-12)$), (-14, $10^(-14)$)) {
    draw.line((X(lg), -0.1), (X(lg), -0.2), stroke: 0.6pt)
    tag((X(lg), -0.2), text(size: 7.5pt, nhan), pos: "south", gap: 0.05)
  }
  draw.content((X(-14) + 0.75, -0.1), $lambda thin ("m")$)
  draw.line((4.0, -1.05), (9.6, -1.05), stroke: 0.8pt, mark: head(black, size: 0.7))
  draw.content((6.8, -1.3), text(size: 8pt)[bước sóng giảm, tần số tăng])
})

= Bài 19. Điện từ trường. Mô hình sóng điện từ

#yeu-cau[
  - Nêu được: một từ trường biến thiên theo thời gian sinh ra một điện trường xoáy; một điện trường biến thiên theo thời gian sinh ra một từ trường.
  - Mô tả được mô hình sóng điện từ và ứng dụng để giải thích sự tạo thành và lan truyền của các sóng điện từ trong thang sóng điện từ.
]

== I. Kiến thức cơ bản

=== 1. Từ trường biến thiên và điện trường xoáy
Khi nam châm rơi qua một ống dây kín, dòng điện cảm ứng xuất hiện chứng tỏ trong dây dẫn có một điện trường làm các electron chuyển động. Đường sức của điện trường này là những *đường cong kín* — gọi là *điện trường xoáy*. Maxwell cho rằng điện trường xoáy xuất hiện ngay cả khi không có vòng dây; vòng dây chỉ giúp ta phát hiện ra nó.

#khung([Kết luận của Maxwell (1).], c: xanh)[Trong vùng không gian có từ trường biến thiên theo thời gian thì trong vùng đó xuất hiện một điện trường xoáy.]

#bang(
  cot: (1fr, 1.3fr, 1.3fr),
  dau: ([], [Điện trường tĩnh], [Điện trường xoáy]),
  [Nguồn gốc], [Điện tích đứng yên], [Từ trường biến thiên theo thời gian],
  [Đường sức], [Đường hở: đi ra từ điện tích dương, kết thúc ở điện tích âm], [Đường cong khép kín, bao quanh các đường sức từ],
  [Công làm di chuyển điện tích theo đường cong kín], [Bằng 0 (trường thế)], [Khác 0 — đó chính là suất điện động cảm ứng],
)

#hinh(hinh-dien-truong-xoay(), [Hình 19.1. (a) Từ trường hướng vào, đang tăng trong vùng tròn bán kính $R$: điện trường xoáy có đường sức tròn khép kín, tồn tại cả ngoài vùng có từ trường; (b) độ lớn $E$ theo khoảng cách $r$ (xem phần nâng cao).])

=== 2. Điện trường biến thiên và từ trường
Khi tụ điện đang tích điện hay phóng điện, điện trường giữa hai bản biến thiên. Thí nghiệm cho thấy xung quanh vùng đó có từ trường, giống như có một dòng điện chạy qua khoảng giữa hai bản — Maxwell gọi là *dòng điện dịch*. Đường sức của từ trường này bao quanh các đường sức của điện trường biến thiên và luôn khép kín (Hình 19.2).

#khung([Kết luận của Maxwell (2).], c: xanh)[Trong vùng không gian có điện trường biến thiên theo thời gian thì trong vùng đó xuất hiện một từ trường.]

#hinh(hinh-19-tu-dien(), [Hình 19.2. Điện trường biến thiên giữa hai bản tụ điện (nhìn dọc theo trục) sinh ra từ trường có đường sức khép kín.])

=== 3. Điện từ trường
Điện trường biến thiên và từ trường biến thiên luôn cùng tồn tại, chuyển hóa lẫn nhau trong một trường thống nhất gọi là *điện từ trường*. Tại mỗi điểm, vectơ $arrow(E)$ luôn vuông góc với vectơ $arrow(B)$. Điện trường tĩnh và từ trường tĩnh chỉ là những trường hợp riêng của điện từ trường.

=== 4. Mô hình sóng điện từ
- *Sự tạo thành:* tại điểm $O$ có điện trường biến thiên $arrow(E)_1$ thì ở vùng lân cận xuất hiện từ trường biến thiên $arrow(B)_1$; từ trường này lại sinh ra điện trường biến thiên $arrow(E)_2$ ở vùng lân cận tiếp theo… Quá trình lan truyền điện từ trường trong không gian gọi là *sóng điện từ*.
- *Đặc điểm* (Hình 19.3):
  + Tại mỗi điểm, $arrow(E)$, $arrow(B)$ và phương truyền sóng đôi một vuông góc: *sóng điện từ là sóng ngang*.
  + $arrow(E)$ và $arrow(B)$ biến thiên điều hòa theo thời gian và không gian, *cùng tần số và cùng pha*.
  + Sóng điện từ truyền được trong mọi môi trường, *kể cả chân không* (khác sóng cơ). Tốc độ trong chân không bằng tốc độ ánh sáng $c approx 3 dot 10^8 thin "m/s"$; bước sóng $lambda = c T = c/f$.
  + Sóng điện từ mang năng lượng; tần số càng cao, khả năng đâm xuyên và truyền đi xa càng lớn.
  + Sóng điện từ tuân theo các quy luật truyền thẳng, phản xạ, khúc xạ, giao thoa, nhiễu xạ như sóng cơ.

#hinh(hinh-19-song-dien-tu(), [Hình 19.3. Mô hình sóng điện từ truyền theo trục $O x$: $arrow(E)$ dao động theo $O y$, $arrow(B)$ dao động theo $O z$, cùng pha.])

=== 5. Thang sóng điện từ
Ánh sáng nhìn thấy, tia hồng ngoại, tia tử ngoại, tia X… đều là sóng điện từ, chỉ khác nhau về bước sóng (tần số), nên có tính chất và ứng dụng khác nhau.

#hinh(hinh-19-thang-song(), [Hình 19.4. Thang sóng điện từ (thang logarit; ranh giới giữa các vùng chỉ là gần đúng).])

#bang(
  cot: (1fr, 1.1fr, 2fr),
  dau: ([Vùng], [Bước sóng (gần đúng)], [Ứng dụng tiêu biểu]),
  [Sóng vô tuyến], [trên $1 thin "mm"$], [Phát thanh, truyền hình, điện thoại di động, Wi-Fi, radar; vi ba ($1 thin "mm" - 1 thin "m"$) trong lò vi sóng],
  [Hồng ngoại], [$760 thin "nm" - 1 thin "mm"$], [Sưởi ấm, sấy khô, điều khiển từ xa, camera nhìn đêm],
  [Ánh sáng nhìn thấy], [$380 - 760 thin "nm"$], [Chiếu sáng, quang hợp, thông tin quang],
  [Tử ngoại], [$10 - 380 thin "nm"$], [Diệt khuẩn, khử trùng, phát hiện vết nứt, tổng hợp vitamin D],
  [Tia X], [$10^(-11) - 10^(-8) thin "m"$], [Chụp X-quang, kiểm tra hành lí, nghiên cứu cấu trúc tinh thể],
  [Tia gamma], [dưới $10^(-11) thin "m"$], [Xạ trị ung thư, khử trùng thực phẩm],
)

== II. Kiến thức nâng cao #nang-cao-tag

=== 1. Điện trường xoáy — định lượng
Suất điện động cảm ứng trong một vòng dây chính là công của điện trường xoáy làm dịch chuyển điện tích $+1 thin "C"$ một vòng: với đường tròn bán kính $r$ đồng tâm với vùng từ trường đều (bán kính $R$) biến thiên đều,
$ E dot 2 pi r = lr(|(Delta Phi)/(Delta t)|) quad arrow.r.double quad E = r/2 lr(|(Delta B)/(Delta t)|) thin (r < R), quad E = R^2/(2 r) lr(|(Delta B)/(Delta t)|) thin (r > R). $
$E$ tăng tuyến tính trong vùng từ trường, cực đại ở biên, rồi giảm theo $1/r$ ở ngoài (Hình 19.1b). *Ngoài vùng có từ trường vẫn có điện trường xoáy* — nhưng suất điện động trong một vòng dây bao quanh vùng từ trường chỉ phụ thuộc từ thông qua vùng $pi R^2$.

=== 2. Chiều của các trường — so sánh hai kết luận Maxwell
- Từ trường *tăng* sinh điện trường xoáy có chiều theo định luật Lenz: nếu đặt vòng dây ở đó thì dòng cảm ứng chống lại sự tăng từ thông (Hình 19.1a: $arrow(B)$ vào và tăng, điện trường xoáy ngược chiều kim đồng hồ).
- Điện trường *tăng* sinh từ trường có chiều theo quy tắc nắm tay phải với "dòng điện dịch" cùng chiều $Delta arrow(E)$ (Hình 19.2: $arrow(E)$ vào và tăng, đường sức từ cùng chiều kim đồng hồ). Hai quy tắc trái dấu nhau — nhờ đó sóng điện từ lan truyền ổn định mà không tự khuếch đại.

=== 3. Hệ Maxwell (dạng lời) và tốc độ ánh sáng
+ Điện tích sinh ra điện trường; đường sức điện bắt đầu ở điện tích dương, kết thúc ở điện tích âm.
+ Không có "từ tích": đường sức từ khép kín, từ thông qua mặt kín bằng 0.
+ Từ trường biến thiên sinh ra điện trường xoáy (định luật Faraday).
+ Dòng điện và điện trường biến thiên sinh ra từ trường (định luật Ampère – Maxwell).
Từ hệ này Maxwell tiên đoán sóng điện từ truyền với tốc độ $c = 1/sqrt(epsilon_0 mu_0) approx 3 dot 10^8 thin "m/s"$ — đúng bằng tốc độ ánh sáng đã đo, từ đó kết luận ánh sáng là sóng điện từ. Hertz xác nhận bằng thực nghiệm năm 1887.

=== 4. Một số hệ thức trong sóng điện từ
- Độ lớn tức thời: $E = c B$ (trong chân không).
- Chiều: $arrow(E)$, $arrow(B)$, $arrow(v)$ theo thứ tự tạo thành tam diện thuận — quay từ $arrow(E)$ sang $arrow(B)$ theo góc nhỏ, chiều tiến của đinh ốc là chiều truyền sóng (Hình 19.3: $arrow(E)$ theo $+O y$, $arrow(B)$ theo $+O z$ thì sóng truyền theo $+O x$).
- Khi truyền từ chân không vào môi trường chiết suất $n$: tần số *không đổi*, tốc độ $v = c/n$, bước sóng $lambda' = lambda/n$.

#ghi-nho[
  $arrow(B)$ biến thiên sinh $arrow(E)$ xoáy (đường sức khép kín); $arrow(E)$ biến thiên sinh $arrow(B)$. Sóng điện từ: sóng ngang, $arrow(E) perp arrow(B) perp arrow(v)$, $arrow(E)$ và $arrow(B)$ cùng pha, truyền được trong chân không với $c = 3 dot 10^8 thin "m/s"$, $lambda = c/f$. Thứ tự bước sóng giảm dần: vô tuyến, hồng ngoại, nhìn thấy, tử ngoại, X, gamma.
  #nang-cao-tag $E_("xoáy") = r/2 lr(|(Delta B)/(Delta t)|)$ ($r < R$); $E = c B$; $c = 1/sqrt(epsilon_0 mu_0)$; vào môi trường: $f$ không đổi, $lambda' = lambda/n$.
]

#bay[
  (1) Cho rằng sóng điện từ không truyền được trong chân không, hoặc $arrow(E)$ và $arrow(B)$ lệch pha nhau. (2) Nhầm thứ tự thang sóng. (3) Cho rằng tần số thay đổi khi sóng truyền sang môi trường khác. (4) Nghĩ rằng ngoài vùng có từ trường thì không có điện trường xoáy.
]

== III. Ví dụ minh họa

#vi-du([19.1])[
  Tính bước sóng trong chân không của: (a) sóng đài phát thanh FM tần số $100 thin "MHz"$; (b) vi sóng trong lò vi sóng tần số $2,45 thin "GHz"$. (c) Tính tần số của ánh sáng vàng bước sóng $589 thin "nm"$.
][
  (a) $lambda = c/f = (3 dot 10^8)/(10^8) = 3 thin "m"$. \
  (b) $lambda = (3 dot 10^8)/(2,45 dot 10^9) approx 0,122 thin "m" = 12,2 thin "cm"$ (vùng vi ba). \
  (c) $f = c/lambda = (3 dot 10^8)/(589 dot 10^(-9)) approx 5,09 dot 10^14 thin "Hz"$.
]

#vi-du([19.2 #nang-cao-tag])[
  Từ trường đều trong một vùng hình trụ bán kính $R = 10 thin "cm"$ tăng đều với tốc độ $0,5 thin "T/s"$. (a) Tính suất điện động cảm ứng trong một vòng dây bán kính $5 thin "cm"$ đặt đồng trục với vùng từ trường. (b) Tính độ lớn điện trường xoáy tại các điểm cách trục $5 thin "cm"$ và $20 thin "cm"$.
][
  (a) Vòng dây nằm trong vùng từ trường: $|e| = pi r^2 dot (Delta B)/(Delta t) = pi dot (0,05)^2 dot 0,5 approx 3,93 dot 10^(-3) thin "V"$.

  (b) Tại $r = 5 thin "cm" < R$: $E = r/2 dot (Delta B)/(Delta t) = (0,05)/2 dot 0,5 = 0,0125 thin "V/m"$. \
  Tại $r = 20 thin "cm" > R$: $E = R^2/(2 r) dot (Delta B)/(Delta t) = (0,01)/(0,4) dot 0,5 = 0,0125 thin "V/m"$. \
  Hai điểm $r = R/2$ và $r = 2 R$ có cùng độ lớn điện trường xoáy (xem Hình 19.1b).
]

== IV. Luyện tập

#phan-de[Phần I. Trắc nghiệm nhiều phương án]

#vp-question(
  [Khi một từ trường biến thiên theo thời gian thì trong không gian xung quanh xuất hiện],
  options: ([một điện trường xoáy.], [một điện trường tĩnh.], [một từ trường đều.], [một dòng điện không đổi.]),
  ans: "A",
  sol: [Theo Maxwell: từ trường biến thiên theo thời gian sinh ra điện trường xoáy. *Chọn A.*],
)

#vp-question(
  [Đường sức của điện trường xoáy],
  options: ([là những đường thẳng song song cách đều.], [là những đường cong khép kín.], [xuất phát từ điện tích dương, kết thúc ở điện tích âm.], [xuất phát từ cực Bắc, kết thúc ở cực Nam.]),
  ans: "B",
  sol: [Điện trường xoáy không do điện tích sinh ra, đường sức của nó là những đường cong khép kín bao quanh các đường sức từ. *Chọn B.*],
)

#vp-question(
  [Phát biểu nào sau đây về sóng điện từ là *sai*?],
  options: ([Sóng điện từ truyền được trong chân không.], [Sóng điện từ là sóng ngang.], [Sóng điện từ mang năng lượng.], [Tại mỗi điểm, $arrow(E)$ và $arrow(B)$ dao động vuông pha với nhau.]),
  ans: "D",
  sol: [Tại mỗi điểm, $arrow(E)$ và $arrow(B)$ dao động *cùng pha* (nhưng có phương vuông góc với nhau). *Chọn D.*],
)

#vp-question(
  [Một đài phát thanh FM phát sóng có tần số $99,9 thin "MHz"$. Bước sóng của sóng này trong không khí xấp xỉ bằng],
  options: ($0,33 thin "m"$, $30 thin "m"$, $3,0 thin "m"$, $3,0 thin "km"$),
  ans: "C",
  sol: [$lambda = c/f = (3 dot 10^8)/(99,9 dot 10^6) approx 3,0 thin "m"$. *Chọn C.*],
)

#vp-question(
  [Các bức xạ sau được sắp xếp theo thứ tự *bước sóng giảm dần*:],
  options: ([sóng vô tuyến, tia hồng ngoại, ánh sáng nhìn thấy, tia tử ngoại, tia X.], [tia X, tia tử ngoại, ánh sáng nhìn thấy, tia hồng ngoại, sóng vô tuyến.], [sóng vô tuyến, ánh sáng nhìn thấy, tia hồng ngoại, tia tử ngoại, tia X.], [tia hồng ngoại, sóng vô tuyến, ánh sáng nhìn thấy, tia X, tia tử ngoại.]),
  ans: "A",
  sol: [Theo thang sóng điện từ (Hình 19.4), bước sóng giảm dần: vô tuyến > hồng ngoại > nhìn thấy > tử ngoại > X > gamma. *Chọn A.*],
)

#vp-question(
  [#nang-cao-tag Một sóng điện từ truyền trong chân không theo chiều dương của trục $O x$ (hệ trục $O x y z$ là tam diện thuận). Tại điểm $M$, ở một thời điểm, vectơ cường độ điện trường hướng theo chiều dương của trục $O y$. Khi đó vectơ cảm ứng từ tại $M$ hướng theo],
  options: ([chiều âm của trục $O z$.], [chiều dương của trục $O z$.], [chiều dương của trục $O x$.], [chiều âm của trục $O y$.]),
  ans: "B",
  sol: [$arrow(E)$, $arrow(B)$, $arrow(v)$ tạo tam diện thuận: $hat(y) times hat(z) = hat(x)$, nên $arrow(B)$ theo $+O z$ (Hình 19.3). $arrow(B)$ không thể song song với phương truyền. *Chọn B.*],
)

#phan-de[Phần II. Trắc nghiệm đúng/sai]

#vp-question(
  [Mạng Wi-Fi dùng sóng điện từ tần số $2,4 thin "GHz"$. Lấy $c = 3 dot 10^8 thin "m/s"$.],
  type: "tf",
  statements: (
    [Bước sóng của sóng này trong chân không là $12,5 thin "cm"$.],
    [Sóng này thuộc vùng tia hồng ngoại.],
    [Khi truyền vào tấm kính, tần số của sóng giảm.],
    [Tại mỗi điểm, vectơ $arrow(E)$ vuông góc với vectơ $arrow(B)$ và cả hai vuông góc với phương truyền sóng.],
  ),
  ans-tf: ("Đ", "S", "S", "Đ"),
  sol: [
    a) Đúng: $lambda = (3 dot 10^8)/(2,4 dot 10^9) = 0,125 thin "m"$. \
    b) Sai: bước sóng $12,5 thin "cm"$ thuộc vùng sóng vô tuyến (vi ba). \
    c) Sai: tần số do nguồn quyết định, không đổi khi truyền qua các môi trường. \
    d) Đúng: sóng điện từ là sóng ngang, $arrow(E) perp arrow(B) perp arrow(v)$.
  ],
)

#phan-de[Phần III. Trắc nghiệm trả lời ngắn]

#vp-question(
  [Một bức xạ hồng ngoại có bước sóng $1,5 thin mu"m"$ trong chân không. Tần số của bức xạ này bằng bao nhiêu $10^14 thin "Hz"$?],
  type: "short", ans: "2",
  sol: [$f = c/lambda = (3 dot 10^8)/(1,5 dot 10^(-6)) = 2 dot 10^14 thin "Hz"$. *Đáp án: 2.*],
)

#vp-question(
  [#nang-cao-tag Từ trường đều trong một vùng hình trụ bán kính $20 thin "cm"$ tăng đều với tốc độ $0,1 thin "T/s"$. Một vòng dây bán kính $30 thin "cm"$ đặt đồng trục với vùng từ trường. Suất điện động cảm ứng trong vòng dây bằng bao nhiêu milivôn (làm tròn đến hàng phần mười)?],
  type: "short", ans: "12,6",
  sol: [Từ thông chỉ đi qua phần diện tích có từ trường $pi R^2$: $|e| = pi R^2 (Delta B)/(Delta t) = pi dot 0,04 dot 0,1 approx 1,26 dot 10^(-2) thin "V" = 12,6 thin "mV"$. *Đáp án: 12,6.* _Bẫy:_ dùng bán kính vòng dây $30 thin "cm"$ sẽ ra $28,3 thin "mV"$.],
)


// ============================================================================
// BÀI 20. ÔN TẬP CHƯƠNG — BẢNG CÔNG THỨC VÀ ĐÁP ÁN
// ============================================================================
= Bài 20. Ôn tập chương III

== I. Lưu ý khi giải bài tập về từ trường
- *Bài tập định tính:* mô tả từ trường, xác định phương, chiều của $arrow(B)$ (quy tắc nắm tay phải), của lực từ (quy tắc bàn tay trái), của dòng điện cảm ứng (định luật Lenz hoặc quy tắc bàn tay phải cho thanh chuyển động); mô tả sự lan truyền sóng điện từ; giải thích các ứng dụng.
- *Bài tập định lượng:* vận dụng các công thức lực từ, cảm ứng từ, từ thông, suất điện động cảm ứng, suất điện động xoay chiều, giá trị hiệu dụng, máy biến áp, bước sóng. Luôn đổi đơn vị về SI trước khi thay số ($"cm" -> "m"$, $"cm"^2 -> 10^(-4) thin "m"^2$, vòng/phút $->$ rad/s).
- *Bài tập thí nghiệm và đồ thị:* chọn trục, đơn vị phù hợp; đọc hệ số góc (ví dụ đồ thị $F(I)$ có hệ số góc $B L$, đồ thị $Phi(t)$ có hệ số góc $-e_c\/N$); tính giá trị trung bình và sai số.

== II. Bảng công thức tổng hợp

#bang(
  cot: (1.15fr, 1.7fr, 1.35fr),
  dau: ([Nội dung], [Công thức], [Ghi chú]),
  [Lực từ lên đoạn dây], [$F = B I L sin alpha$], [Bàn tay trái; $alpha = (arrow(B), I)$],
  [Cảm ứng từ], [$B = F/(I L sin alpha)$], [$1 thin "T" = 1 thin "N"\/("A" dot "m")$],
  [#nang-cao-tag Dòng thẳng, tâm vòng, ống dây], [$2 dot 10^(-7) I/r$; $2 pi dot 10^(-7) N I/R$; $4 pi dot 10^(-7) n I$], [Nắm tay phải; $arrow(B) = sum arrow(B)_i$],
  [#nang-cao-tag Mômen lực lên khung], [$tau = N B I S sin theta$], [$theta = (arrow(n), arrow(B))$],
  [#nang-cao-tag Hai dây song song], [$F = 2 dot 10^(-7) (I_1 I_2 L)/r$], [Cùng chiều hút, ngược chiều đẩy],
  [#nang-cao-tag Lực Lorentz], [$f = |q| v B sin alpha$; $R = (m v)/(|q| B)$; $T = (2 pi m)/(|q| B)$], [Không sinh công],
  [Từ thông], [$Phi = B S cos alpha$; cuộn $N$ vòng: $N Phi$], [$alpha = (arrow(n), arrow(B))$; $"Wb" = "T" dot "m"^2$],
  [Định luật Faraday], [$e_c = -N (Delta Phi)/(Delta t)$; $i_c = (|e_c|)/R$], [Lenz: chống lại sự biến thiên],
  [#nang-cao-tag Thanh chuyển động], [$e_c = B l v sin theta$; $F_("từ") = (B^2 l^2 v)/(R + r)$], [Bàn tay phải],
  [#nang-cao-tag Điện lượng], [$q = (N |Delta Phi|)/R$], [Không phụ thuộc thời gian],
  [Máy phát xoay chiều], [$Phi = N B S cos omega t$; $e = omega N B S sin omega t$], [$E_0 = omega N B S$; $f = p n$ #nang-cao-tag],
  [Dòng xoay chiều], [$i = I_0 cos(omega t + phi_i)$; $u = U_0 cos(omega t + phi_u)$], [$T = (2 pi)/omega$, $f = 1/T$],
  [Giá trị hiệu dụng], [$I = I_0/sqrt(2)$; $U = U_0/sqrt(2)$], [Số chỉ dụng cụ đo, số ghi trên thiết bị],
  [Máy biến áp], [$U_1/U_2 = N_1/N_2$; lí tưởng $I_1/I_2 = N_2/N_1$], [Chỉ dùng với dòng xoay chiều],
  [#nang-cao-tag Truyền tải điện], [$P_("hp") = (P^2 R)/(U^2 cos^2 phi)$], [$U$ tăng $k$ lần, hao phí giảm $k^2$ lần],
  [Sóng điện từ], [$lambda = c T = c/f$; $c = 3 dot 10^8 thin "m/s"$], [Sóng ngang, $arrow(E)$, $arrow(B)$ cùng pha],
  [#nang-cao-tag Điện trường xoáy], [$E = r/2 lr(|(Delta B)/(Delta t)|)$ ($r < R$); $E = R^2/(2 r) lr(|(Delta B)/(Delta t)|)$ ($r > R$)], [$E = c B$ trong sóng điện từ],
)

== III. Ba quy tắc xác định chiều

#bang(
  cot: (1fr, 1.4fr, 1.8fr),
  dau: ([Quy tắc], [Dùng để tìm], [Cách áp dụng]),
  [Nắm tay phải], [Chiều đường sức từ của dòng điện], [Dòng thẳng: ngón cái theo $I$, bốn ngón khum chỉ chiều đường sức. Dòng tròn, ống dây: bốn ngón theo $I$, ngón cái chỉ chiều $arrow(B)$ trong lòng.],
  [Bàn tay trái], [Chiều lực từ lên dòng điện (lực Lorentz lên hạt dương)], [$arrow(B)$ hướng vào lòng bàn tay, cổ tay #sym.arrow ngón tay theo $I$ (hoặc $arrow(v)$), ngón cái choãi $90 degree$ chỉ $arrow(F)$.],
  [Bàn tay phải (thanh chuyển động)], [Chiều dòng điện cảm ứng trong thanh], [Hứng đường sức vào lòng bàn tay, ngón cái choãi $90 degree$ theo $arrow(v)$, bốn ngón chỉ chiều dòng điện trong thanh.],
)

#khung([Định luật Lenz — cách nhớ nhanh.], c: do)[Từ thông *tăng*: $arrow(B)_c$ *ngược* $arrow(B)_0$, vật bị *đẩy*. Từ thông *giảm*: $arrow(B)_c$ *cùng* $arrow(B)_0$, vật bị *hút*. Dòng cảm ứng luôn cản trở nguyên nhân sinh ra nó.]

== IV. Bảng đáp án phần luyện tập

#vp-print-keys(title: none, mcq-columns: 6, short-columns: 4)
