// Hình CeTZ cho Phần 1, mục 4 (Tụ điện — Điện môi), các bài ngoài danh sách tối thiểu.
// Hình của các bài 4.6, 4.7, 4.8 nằm trong hinh-03-gauss.typ.
#import "cong-cu.typ": *

#let _tr = (end: "stealth", fill: black, scale: 0.45)
#let _nho(body, c: black) = text(size: 7pt, fill: c, body)
#let _dau(p, d, c, size: 7pt) = draw.content(p, text(fill: c, size: size, weight: "bold", d))
#let _xam = luma(62%)
#let _kim-loai(a, b) = draw.rect(a, b, fill: luma(82%), stroke: 0.6pt + luma(30%))

// ---------------------------------------------------------------------------
// Bài 4.1: đám mây và mặt đất là hai bản tụ.
// ---------------------------------------------------------------------------
#let ve-de-may-dat-4-1 = hinh({
  import draw: *
  // Đám mây: các hình tròn chồng nhau, đáy phẳng.
  let may = rgb("#dbe4ee")
  for (x, y, r) in ((-1.35, 1.75, 0.42), (-0.75, 1.95, 0.55), (0, 2.02, 0.62), (0.75, 1.95, 0.52), (1.35, 1.75, 0.42)) { circle((x, y), radius: r, fill: may, stroke: none) }
  rect((-1.75, 1.35), (1.75, 1.8), fill: may, stroke: none)
  line((-1.75, 1.35), (1.75, 1.35), stroke: 1pt + mau.dam)
  rect((-1.95, -0.35), (1.95, 0), fill: rgb("#e6d7c3"), stroke: none)
  line((-1.95, 0), (1.95, 0), stroke: 1pt + mau.dam)
  for i in range(7) {
    let x = -1.5 + i * 0.5
    _dau((x, 1.5), $-$, mau.xanh, size: 8pt); _dau((x, -0.15), $+$, mau.do, size: 8pt)
  }
  content((0, 1.95), _nho[$A = 1.0 thin "km"^2$])
  for x in (-1.25, -0.25, 0.75) { mt((x, 0.02), (x, 1.32), c: _xam, w: 0.6pt) }
  content((0.25, 0.68), text(fill: luma(35%), $arrow(E)$))
  kc((1.95, 0), (1.95, 1.35), _nho[$d = 800 thin "m"$], d: -0.25)
})

// ---------------------------------------------------------------------------
// Bài 4.2, 4.3: tụ phẳng.
// ---------------------------------------------------------------------------
// Hai bản song song vẽ phối cảnh: bản dưới và bản trên là hình bình hành.
#let _tu-phang(w, h, d, ve-ve) = hinh({
  import draw: *
  let ban3(y, f) = line((0, y), (w, y), (w + h, y + 0.55 * h), (h, y + 0.55 * h), close: true, fill: f, stroke: 0.7pt + luma(30%))
  ban3(0, luma(86%)); ban3(d, luma(80%).transparentize(12%))
  ve-ve()
})
#let ve-de-tu-chip-4-2 = _tu-phang(2.4, 1.0, 1.0, () => {
  import draw: *
  content((1.75, 1.27), _nho[$A = 21.0 times 10^(-12) thin "m"^2$])
  kc((0, 0), (0, 1.0), $d$, d: 0.25)
  content((1.2, 0.72), _nho[$C = 60.0 times 10^(-15) thin "F"$])
})
#let ve-de-tam-lech-4-3 = hinh({
  import draw: *
  let (L, d) = (3.0, 1.1)
  _kim-loai((0, d), (L, d + 0.13)); _kim-loai((0, -0.13), (L, 0))
  for x in (0.5, 1.5, 2.5) { mt((x, d), (x, 0), c: _xam, w: 0.6pt) }
  line((-0.9, d / 2), (0, d / 2), stroke: (paint: mau.xanh, thickness: 0.9pt, dash: "dashed"))
  line(..ham(x => d / 2 + 0.42 * x * x / (L * L), 0, L), (L + 0.4, d / 2 + 0.42 + 0.4 * 0.28), stroke: (paint: mau.xanh, thickness: 0.9pt, dash: "dashed"))
  dt((-0.9, d / 2), dau: "-", r: 0.1)
  content((-0.95, d / 2 - 0.3), _nho(c: mau.xanh)[tia electron])
  kc((0, -0.13), (L, -0.13), $3.0 thin "cm"$, d: -0.25)
  kc((L, 0), (L, d), $5.0 thin "mm"$, d: -0.65)
  content((0.25, 0.28), text(fill: luma(35%), $arrow(E)$))
})

// ---------------------------------------------------------------------------
// Bài 4.4: màng tế bào (như hình gốc).
// ---------------------------------------------------------------------------
#let _mang-4-4(h, ve-ve) = hinh({
  import draw: *
  let w = 4.2
  rect((0, -0.95), (w, 0), fill: gradient.linear(rgb("#eaf4fb"), rgb("#cfe4f3"), angle: 90deg), stroke: none)
  rect((0, 0), (w, h), fill: rgb("#fbd88b"), stroke: 0.8pt + rgb("#c98b1e"))
  for i in range(11) {
    let x = 0.2 + i * 0.38
    _dau((x, h + 0.15), $+$, mau.do, size: 8pt)
    _dau((x, -0.13), $-$, mau.xanh, size: 8pt)
  }
  ve-ve(w, h)
})
#let ve-de-mang-4-4 = _mang-4-4(0.55, (w, h) => {
  import draw: *
  content((w / 2, h / 2), _nho[màng tế bào, $kappa = 10$])
  content((w - 0.05, h + 0.5), _nho[ngoài tế bào], anchor: "east")
  content((w - 0.05, -0.6), _nho[trong tế bào], anchor: "east")
  kc((0, 0), (0, h), _nho[$7.5 thin "nm"$], d: 0.3)
})
#let ve-giai-mang-4-4 = _mang-4-4(1.1, (w, h) => {
  import draw: *
  for x in (0.6, 1.4, 2.8, 3.6) { mt((x, h - 0.04), (x, 0.04), c: mau.cam, w: 0.9pt) }
  content((2.1, h / 2), text(fill: mau.cam, $arrow(E)$))
  content((w / 2, h + 0.5), _nho(c: mau.do)[mặt ngoài $+sigma$])
  content((w / 2, -0.6), _nho(c: mau.xanh)[mặt trong $-sigma$])
  kc((w, 0), (w, h), $d$, d: -0.28)
})

// ---------------------------------------------------------------------------
// Bài 4.5: hồng cầu mô hình cầu, màng dày t (bề dày phóng đại).
// ---------------------------------------------------------------------------
#let ve-de-hong-cau-4-5 = hinh({
  import draw: *
  let (r, t) = (1.3, 0.22)
  circle((0, 0), radius: r + t, fill: rgb("#fbd88b"), stroke: 0.8pt + mau.xanh)
  circle((0, 0), radius: r, fill: nen.do, stroke: 0.8pt + mau.do)
  for i in range(12) {
    let g = i * 30deg + 15deg
    _dau(cuc(r - 0.15, g), $+$, mau.do); _dau(cuc(r + t + 0.15, g), $-$, mau.xanh)
  }
  line((0, 0), cuc(r, 60deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.62, 82deg), $r$)
  diem((0, 0))
  // Bề dày t chỉ bằng hai mũi tên hướng tâm.
  line(cuc(0.75, 0deg), cuc(r, 0deg), stroke: 0.6pt, mark: _tr)
  line(cuc(r + t + 0.6, 0deg), cuc(r + t, 0deg), stroke: 0.6pt, mark: _tr)
  content(cuc(r + t + 0.75, 0deg), $t$)
  content((0, -0.55), _nho[chất lỏng])
  content((0, -1.95), _nho[$U = 100 thin "mV"$, $kappa = 5.00$])
})
// Khi t ≪ r, một mảnh màng xem như tụ phẳng.
#let ve-giai-mang-4-5 = hinh({
  import draw: *
  rect((0, 0), (2.8, 0.7), fill: rgb("#fbd88b"), stroke: none)
  line((0, 0.7), (2.8, 0.7), stroke: 1pt + mau.xanh); line((0, 0), (2.8, 0), stroke: 1pt + mau.do)
  for i in range(6) { let x = 0.25 + i * 0.46; _dau((x, 0.85), $-$, mau.xanh); _dau((x, -0.15), $+$, mau.do) }
  for x in (0.5, 1.9, 2.4) { mt((x, 0.04), (x, 0.66), c: mau.cam, w: 0.8pt) }
  content((1.15, 0.35), _nho[$kappa = 5.00$])
  kc((2.8, 0), (2.8, 0.7), $t$, d: -0.25)
  content((1.4, 1.15), _nho(c: mau.xanh)[mặt ngoài $-abs(Q)$]); content((1.4, -0.45), _nho(c: mau.do)[mặt trong $+abs(Q)$])
})

// ---------------------------------------------------------------------------
// Bài 4.9: tụ cầu hai lớp điện môi (như hình gốc).
// ---------------------------------------------------------------------------
#let _tu-cau-4-9(ve-ve) = hinh({
  import draw: *
  let (a, b, c) = (0.6, 1.2, 1.9)
  circle((0, 0), radius: c, fill: rgb("#cfe8f7"), stroke: 1.4pt + mau.xanh)
  circle((0, 0), radius: b, fill: rgb("#8fcf8a"), stroke: 0.6pt + rgb("#3f8f3a"))
  circle((0, 0), radius: a, fill: luma(92%), stroke: 1.4pt + mau.dam)
  ve-ve(a, b, c)
})
#let ve-de-tu-cau-4-9 = _tu-cau-4-9((a, b, c) => {
  import draw: *
  line((0, 0), cuc(a, 140deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.36, 100deg), $a$)
  line((0, 0), cuc(b, 205deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.92, 219deg), $b$)
  line((0, 0), cuc(c, -55deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.5, -44deg), $c$)
  diem((0, 0))
  content((-0.1, -0.32), _nho(c: mau.do)[$+Q$])
  content(cuc(0.9, 50deg), $kappa_1$); content(cuc(1.55, 50deg), $kappa_2$)
})
#let ve-giai-tu-cau-4-9 = _tu-cau-4-9((a, b, c) => {
  import draw: *
  for i in range(8) {
    let g = i * 45deg + 22.5deg
    mt(cuc(a + 0.04, g), cuc(b - 0.03, g), w: 0.8pt)
    mt(cuc(b + 0.06, g), cuc(c - 0.06, g), w: 0.8pt)
    _dau(cuc(a - 0.14, g), $+$, mau.do, size: 6.5pt)
    _dau(cuc(c + 0.15, g), $-$, mau.xanh, size: 6.5pt)
  }
  circle((0, 0), radius: 1.5, stroke: (paint: mau.tim, dash: "dashed", thickness: 0.8pt))
  line((0, 0), (1.5, 0), stroke: 0.6pt + mau.tim, mark: (end: "stealth", fill: mau.tim, scale: 0.45))
  content((1.02, 0.15), text(fill: mau.tim, $r$))
  diem((0, 0))
  content((0, 0.9), _nho[$kappa_1$]); content((0, 1.7), _nho[$kappa_2$])
  content((0, -2.25), _nho(c: mau.tim)[mặt Gauss bán kính $r$])
})

// Ký hiệu tụ điện đặt đứng tại (x, y), hai bản nằm ngang.
#let _tu(x, y, ten, f, vt: "east") = {
  draw.rect((x - 0.5, y - 0.09), (x + 0.5, y + 0.09), fill: f, stroke: none)
  for s in (0.09, -0.09) { draw.line((x - 0.5, y + s), (x + 0.5, y + s), stroke: 1.4pt) }
  if vt == "east" { draw.content((x + 0.65, y), ten, anchor: "west") } else { draw.content((x - 0.65, y), ten, anchor: "east") }
}
#let ve-giai-noi-tiep-4-9 = hinh({
  import draw: *
  line((0, 2.2), (0, 1.59), stroke: 0.8pt); line((0, 1.41), (0, 0.79), stroke: 0.8pt); line((0, 0.61), (0, 0), stroke: 0.8pt)
  _tu(0, 1.5, $C_1$, rgb("#8fcf8a")); _tu(0, 0.7, $C_2$, rgb("#cfe8f7"))
  for y in (2.2, 0) { circle((0, y), radius: 0.05, fill: white, stroke: 0.7pt) }
  content((-0.65, 1.5), _nho[$a < r < b$], anchor: "east"); content((-0.65, 0.7), _nho[$b < r < c$], anchor: "east")
})

// ---------------------------------------------------------------------------
// Bài 4.10: hai điện môi đặt cạnh nhau (như hình gốc).
// ---------------------------------------------------------------------------
#let ve-de-tu-canh-nhau-4-10 = hinh({
  import draw: *
  let (w, d, sx, sy) = (3.2, 0.5, 1.5, 0.85)
  let net = 0.7pt + luma(30%)
  // Mặt trước hai điện môi và mặt bên phải.
  rect((0, 0), (w / 2, d), fill: rgb("#f4a769"), stroke: none)
  rect((w / 2, 0), (w, d), fill: rgb("#fbe64d"), stroke: none)
  line((w, 0), (w + sx, sy), (w + sx, sy + d), (w, d), close: true, fill: rgb("#fdf3a0"), stroke: 0.5pt + luma(50%))
  // Hai bản kim loại: bản dưới (mép trước và mép phải), bản trên.
  rect((0, -0.1), (w, 0), fill: luma(75%), stroke: net)
  line((w, -0.1), (w + sx, sy - 0.1), (w + sx, sy), (w, 0), close: true, fill: luma(65%), stroke: net)
  rect((0, d), (w, d + 0.1), fill: luma(80%), stroke: net)
  line((w, d), (w + sx, sy + d), (w + sx, sy + d + 0.1), (w, d + 0.1), close: true, fill: luma(65%), stroke: net)
  line((0, d + 0.1), (w, d + 0.1), (w + sx, sy + d + 0.1), (sx, sy + d + 0.1), close: true, fill: luma(88%), stroke: net)
  line((w / 2, d + 0.1), (w / 2 + sx, sy + d + 0.1), stroke: (dash: "dashed", thickness: 0.6pt))
  content((w / 4, d / 2), $kappa_1$); content((3 * w / 4, d / 2), $kappa_2$)
  kc((0, 0), (0, d), $d$, d: 0.25)
})
#let ve-giai-tu-canh-nhau-4-10 = hinh({
  import draw: *
  let (w, d) = (3.4, 1.2)
  rect((0, 0), (w / 2, d), fill: rgb("#f9cfa9"), stroke: none); rect((w / 2, 0), (w, d), fill: rgb("#fdf3a0"), stroke: none)
  _kim-loai((0, d), (w, d + 0.14)); _kim-loai((0, -0.14), (w, 0))
  for x in (0.35, 1.35, 2.05, 3.05) { mt((x, d - 0.03), (x, 0.03), w: 0.9pt) }
  content((w / 4, d / 2), $kappa_1, arrow(E)$); content((3 * w / 4, d / 2), $kappa_2, arrow(E)$)
  content((w / 4, d + 0.36), _nho(c: mau.do)[$+Q_1$ (trên $A\/2$)]); content((3 * w / 4, d + 0.36), _nho(c: mau.do)[$+Q_2$ (trên $A\/2$)])
  content((w / 4, -0.36), _nho(c: mau.xanh)[$-Q_1$]); content((3 * w / 4, -0.36), _nho(c: mau.xanh)[$-Q_2$])
  kc((w, 0), (w, d), $d$, d: -0.25)
})
#let ve-giai-song-song-4-10 = hinh({
  import draw: *
  for x in (0, 1.9) { line((x, 1.4), (x, 0.79), stroke: 0.8pt); line((x, 0.61), (x, 0), stroke: 0.8pt) }
  line((0, 1.4), (1.9, 1.4), stroke: 0.8pt); line((0, 0), (1.9, 0), stroke: 0.8pt)
  line((0.95, 1.4), (0.95, 1.8), stroke: 0.8pt); line((0.95, 0), (0.95, -0.4), stroke: 0.8pt)
  _tu(0, 0.7, $C_1$, rgb("#f9cfa9"), vt: "west"); _tu(1.9, 0.7, $C_2$, rgb("#fdf3a0"))
  for y in (1.8, -0.4) { circle((0.95, y), radius: 0.05, fill: white, stroke: 0.7pt) }
  diem((0.95, 1.4)); diem((0.95, 0))
})
