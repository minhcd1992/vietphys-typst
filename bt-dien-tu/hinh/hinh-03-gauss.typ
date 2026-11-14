// Hình CeTZ cho Phần 1, mục 3 (Định luật Gauss) và mục 4 (Tụ điện — Điện môi).
#import "cong-cu.typ": *

#let _tim-dut = (paint: mau.tim, dash: "dashed", thickness: 0.8pt)

// ---------------------------------------------------------------------------
// Bài 3.11: quả cầu tích điện đều mật độ ρ; hốc cầu khoét bên trong.
// ---------------------------------------------------------------------------
#let ve-de-cau-hoc-3-11 = hinh({
  import draw: *
  circle((0, 0), radius: 1.7, fill: nen.cam, stroke: 0.9pt + mau.cam)
  circle((0.65, 0.3), radius: 0.7, fill: white, stroke: (paint: mau.cam, thickness: 0.8pt, dash: "dashed"))
  diem((0, 0), ten: $O$, vt: "south-west")
  content((-0.85, 0.9), text(fill: mau.cam, $rho$))
  content((0.65, 0.3), text(size: 7pt)[hốc])
  line((0, 0), cuc(1.7, -50deg), stroke: 0.5pt)
  content(cuc(1.0, -32deg), $R$)
})

// Câu a: mặt Gauss cầu bán kính r < R đồng tâm với quả cầu.
#let ve-giai-gauss-3-11 = hinh({
  import draw: *
  circle((0, 0), radius: 1.7, fill: nen.cam, stroke: 0.9pt + mau.cam)
  circle((0, 0), radius: 1.0, fill: rgb("#fdba74"), stroke: _tim-dut)
  for g in (20deg, 80deg, 140deg, 200deg, 260deg, 320deg) {
    mt(cuc(1.0, g), cuc(1.48, g), w: 1pt)
  }
  content(cuc(1.62, 80deg), text(fill: mau.do, $arrow(E)$), anchor: "west", padding: 0.08)
  line((0, 0), cuc(1.0, -20deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(0.5, 8deg), $r$)
  line((0, 0), cuc(1.7, 170deg), stroke: 0.5pt)
  content(cuc(1.35, 162deg), $R$)
  diem((0, 0), ten: $O$, vt: "south")
  content((1.15, -1.75), text(fill: mau.tim)[mặt Gauss $S$])
  content((-1.0, 1.72), text(fill: mau.cam, $rho$))
})

// Câu b: chồng chất quả cầu đặc (ρ, tâm O) và quả cầu bù (−ρ, tâm O′).
#let ve-giai-cau-hoc-3-11 = hinh({
  import draw: *
  let (O, Op, M) = ((0, 0), (1.05, 0.35), (0.85, 1.25))
  circle(O, radius: 2.5, fill: nen.cam, stroke: 0.9pt + mau.cam)
  circle(Op, radius: 1.25, fill: white, stroke: 0.8pt + mau.cam)
  // Điện trường đều trong hốc, song song OO′.
  let u = (0.949, 0.316)
  for (x, y) in ((0.55, -0.45), (1.25, -0.5), (1.55, 0.05), (1.5, 0.75)) {
    mt((x, y), (x + 0.5 * u.at(0), y + 0.5 * u.at(1)), w: 0.9pt)
  }
  content((2.0, -0.42), text(fill: mau.do, $arrow(E)$))
  mt(O, Op, c: mau.tim, w: 1.1pt)
  content((0.6, 0.02), text(fill: mau.tim, $arrow(a)$))
  mt(O, M, c: mau.xanh, w: 0.9pt)
  content((0.22, 0.72), text(fill: mau.xanh, $arrow(r)$))
  mt(Op, M, c: mau.luc, w: 0.9pt)
  content((1.2, 0.85), text(fill: mau.luc, $arrow(r)'$))
  diem(O, ten: $O$, vt: "south-west")
  diem(Op, ten: $O'$, vt: "south-east")
  diem(M, ten: $M$, vt: "north")
  content((-1.3, 1.3), text(fill: mau.cam, $rho$))
  content((-1.0, -1.3), $arrow(r) = arrow(a) + arrow(r)'$)
})

// ---------------------------------------------------------------------------
// Bài 3.14: mật độ ρ(r) = ρ0 (1 − r/R).
// ---------------------------------------------------------------------------
#let ve-de-mat-do-3-14 = hinh({
  import draw: *
  truc(x: (0, 3.3), y: (0, 2.2), nx: $r$, ny: $rho$)
  line((0, 1.7), (2.2, 0), stroke: 1.3pt + mau.cam)
  line((2.2, 0), (3.0, 0), stroke: 1.3pt + mau.cam)
  nhan((0, 1.7), $rho_0$, vt: "west")
  nhan((2.2, 0), $R$)
  nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((1.75, 1.2), text(fill: mau.cam, size: 7pt, $rho_0 (1 - r\/R)$))
})

// Lớp cầu mỏng bán kính s, bề dày ds và mặt Gauss bán kính r.
#let ve-giai-lop-cau-3-14 = hinh({
  import draw: *
  // Tô đậm dần về tâm: mật độ giảm tuyến tính theo bán kính.
  let n = 8
  for i in range(n) {
    let rr = 1.9 * (n - i) / n
    circle((0, 0), radius: rr, fill: rgb("#ea580c").transparentize(100% - 9% * (i + 1)), stroke: none)
  }
  circle((0, 0), radius: 1.9, stroke: 0.9pt + mau.cam)
  circle((0, 0), radius: 0.8, stroke: 0.7pt + mau.dam)
  circle((0, 0), radius: 0.95, stroke: 0.7pt + mau.dam)
  circle((0, 0), radius: 1.4, stroke: _tim-dut)
  line((0, 0), cuc(0.8, 150deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(0.5, 122deg), $s$)
  line(cuc(0.88, -35deg), cuc(2.3, -35deg), stroke: 0.4pt + luma(40%))
  content(cuc(2.35, -35deg), text(size: 7pt)[lớp cầu $dif q = rho(s) dot 4 pi s^2 dif s$], anchor: "west")
  line((0, 0), cuc(1.4, 40deg), stroke: 0.6pt + mau.tim, mark: (end: "stealth", fill: mau.tim, scale: 0.45))
  content(cuc(1.05, 58deg), text(fill: mau.tim, $r$))
  line((0, 0), cuc(1.9, -100deg), stroke: 0.5pt)
  content(cuc(1.55, -88deg), $R$)
  diem((0, 0), ten: $O$, vt: "south-west")
  content((2.35, 0.95), text(fill: mau.tim, size: 7pt)[mặt Gauss], anchor: "west")
  line(cuc(1.4, 25deg), (2.3, 0.95), stroke: 0.4pt + mau.tim)
})

// Đồ thị E(r) theo đơn vị kQ/R²: trong cầu x(4 − 3x), ngoài cầu 1/x².
#let ve-giai-do-thi-3-14 = hinh({
  import draw: *
  let (sx, sy) = (2.0, 1.5)
  truc(x: (0, 5.4), y: (0, 2.6), nx: $r$, ny: $E$)
  let trong = ham(x => x * (4 - 3 * x) * sy, 0, 1, n: 50).map(((x, y)) => (x * sx, y))
  let ngoai = ham(x => sy / (x * x), 1, 2.55, n: 60).map(((x, y)) => (x * sx, y))
  line(..trong, stroke: 1.3pt + mau.do)
  line(..ngoai, stroke: 1.3pt + mau.xanh)
  let xm = 2 / 3 * sx
  let ym = 4 / 3 * sy
  line((xm, 0), (xm, ym), (0, ym), stroke: dut)
  line((sx, 0), (sx, sy), (0, sy), stroke: dut)
  diem((xm, ym)); diem((sx, sy))
  nhan((xm, 0), $2R\/3$); nhan((sx, 0), $R$)
  nhan((0, ym), $4 k Q\/(3 R^2)$, vt: "west")
  nhan((0, sy), $k Q\/R^2$, vt: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((0.75, 0.75), text(fill: mau.do, size: 7pt)[trong cầu], anchor: "west")
  content((3.3, 0.95), text(fill: mau.xanh, size: 7pt, $E = k Q\/r^2$), anchor: "west")
})

// ---------------------------------------------------------------------------
// Bài 3.16: quả cầu kim loại R1 đồng tâm với vỏ cầu kim loại R2–R3.
// ---------------------------------------------------------------------------
#let _vo-cau-3-16(ve-ve, R1: 0.75, R2: 1.4, R3: 2.0) = hinh({
  import draw: *
  circle((0, 0), radius: R3, fill: nen.xam, stroke: 1.2pt + mau.dam)
  circle((0, 0), radius: R2, fill: white, stroke: 1.2pt + mau.dam)
  circle((0, 0), radius: R1, fill: nen.vang, stroke: 1pt + mau.dam)
  ve-ve(R1, R2, R3)
})
#let ve-de-vo-cau-3-16 = _vo-cau-3-16((R1, R2, R3) => {
  import draw: *
  let m = (end: "stealth", fill: black, scale: 0.5)
  line((0, 0), cuc(R1, 215deg), stroke: 0.6pt, mark: m)
  content(cuc(0.42, 255deg), $R_1$)
  line((0, 0), cuc(R2, 30deg), stroke: 0.6pt, mark: m)
  content(cuc(1.08, 47deg), $R_2$)
  line((0, 0), cuc(R3, -62deg), stroke: 0.6pt, mark: m)
  content(cuc(1.68, -47deg), $R_3$)
  diem((0, 0), ten: $O$, vt: "north")
  content((-0.1, 0.55), text(size: 7pt, $q$))
  content(cuc(1.7, 140deg), text(size: 7pt, $Q$))
})

// Phân bố điện tích trên ba mặt và chiều điện trường trong từng miền.
#let ve-giai-dien-tich-3-16 = _vo-cau-3-16((R1, R2, R3) => {
  import draw: *
  for i in range(8) {
    let g = i * 45deg + 22.5deg
    content(cuc(R1 - 0.13, g), text(fill: mau.xanh, size: 7pt, weight: "bold", $-$))
    content(cuc(R2 + 0.13, g), text(fill: mau.do, size: 7pt, weight: "bold", $+$))
  }
  for i in range(4) {
    content(cuc(R3 - 0.13, i * 90deg + 45deg), text(fill: mau.do, size: 7pt, weight: "bold", $+$))
  }
  // Trong khe: E hướng vào tâm; ngoài vỏ: E hướng ra.
  for g in (0deg, 90deg, 180deg, 270deg) {
    mt(cuc(R2 - 0.08, g), cuc(R1 + 0.1, g), c: mau.xanh, w: 0.9pt)
    mt(cuc(R3 + 0.08, g), cuc(R3 + 0.6, g), w: 0.9pt)
  }
  diem((0, 0), ten: $O$, vt: "south")
  content((0, 0.33), text(size: 6.5pt, $E = 0$))
  content((0, (R2 + R3) / 2), text(size: 6.5pt, $E = 0$))
  line(cuc(R1 - 0.1, 200deg), (-2.75, -1.3), stroke: 0.4pt + luma(40%))
  content((-2.75, -1.3), text(fill: mau.xanh, size: 7pt, $q_1 = -2 thin "nC"$), anchor: "north")
  line(cuc(R2 + 0.1, 150deg), (-2.75, 1.35), stroke: 0.4pt + luma(40%))
  content((-2.75, 1.35), text(fill: mau.do, size: 7pt, $q_2 = +2 thin "nC"$), anchor: "south")
  line(cuc(R3 - 0.1, 50deg), (2.75, 1.55), stroke: 0.4pt + luma(40%))
  content((2.75, 1.55), text(fill: mau.do, size: 7pt, $q_3 = +1 thin "nC"$), anchor: "south")
})

// Đồ thị hình chiếu E_r(r), minh họa với R1 : R2 : R3 = 1 : 1.5 : 1.9.
#let ve-giai-do-thi-3-16 = hinh({
  import draw: *
  let sx = 1.3
  let (R1, R2, R3) = (1, 1.5, 1.9)
  let A = 1.9 // độ cao ứng với k|q|/R1²
  line((0, 0), (5.4, 0), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  line((0, -2.3), (0, 1.3), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan((5.4, 0), $r$, vt: "east", r: 0.05)
  nhan((0, 1.3), $E_r$, vt: "north", r: 0.05)
  line((0, 0), (R1 * sx, 0), stroke: 1.4pt + mau.dam)
  line((R2 * sx, 0), (R3 * sx, 0), stroke: 1.4pt + mau.dam)
  let khe = ham(x => -A / (x * x), R1, R2, n: 30).map(((x, y)) => (x * sx, y))
  let ngoai = ham(x => A / 2 / (x * x), R3, 4.0, n: 50).map(((x, y)) => (x * sx, y))
  line(..khe, stroke: 1.3pt + mau.xanh)
  line(..ngoai, stroke: 1.3pt + mau.do)
  for (x, y) in ((R1, -A), (R2, -A / (R2 * R2)), (R3, A / 2 / (R3 * R3))) {
    line((x * sx, 0), (x * sx, y), stroke: dut)
  }
  nhan((R1 * sx, 0), $R_1$, vt: "north"); nhan((R2 * sx, 0), $R_2$, vt: "north"); nhan((R3 * sx, 0), $R_3$, vt: "south")
  nhan((0, 0), $O$, vt: "west", r: 0.08)
  line((0, -A), (R1 * sx, -A), stroke: dut)
  nhan((0, -A), $-k abs(q)\/R_1^2$, vt: "west")
  content((2.1, -1.2), text(fill: mau.xanh, $-k abs(q)\/r^2$), anchor: "west")
  content((2.9, 0.62), text(fill: mau.do, $k(q + Q)\/r^2$), anchor: "west")
})

// ---------------------------------------------------------------------------
// Bài 4.6: quả cầu kim loại cô lập.
// ---------------------------------------------------------------------------
#let _cau-kl-4-6(ve-ve) = hinh({
  import draw: *
  circle((0, 0), radius: 1.1, fill: nen.xam, stroke: 1pt + mau.dam)
  for i in range(8) {
    content(cuc(0.93, i * 45deg), text(fill: mau.do, size: 7pt, weight: "bold", $+$))
  }
  ve-ve()
})
#let ve-de-cau-kim-loai-4-6 = _cau-kl-4-6(() => {
  import draw: *
  line((0, 0), cuc(1.1, 30deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(0.5, 55deg), $R$)
  diem((0, 0), ten: $O$, vt: "south")
  content((0, -1.4), $q = 10^(-6) thin "C"$)
})
#let ve-giai-cau-kim-loai-4-6 = _cau-kl-4-6(() => {
  import draw: *
  for i in range(8) { mt(cuc(1.2, i * 45deg + 22.5deg), cuc(2.0, i * 45deg + 22.5deg), w: 0.9pt) }
  content(cuc(2.2, 22.5deg), text(fill: mau.do, $arrow(E)$))
  diem((0, 0), ten: $O$, vt: "south")
  content((0, 0.35), text(size: 7pt, $E = 0$))
  line((0, 0), cuc(1.1, 180deg), stroke: 0.6pt)
  content((-0.55, -0.17), $R$)
  line((1.1, 0), (2.9, 0), stroke: (paint: mau.tim, dash: "dashed", thickness: 0.7pt), mark: (end: "stealth", fill: mau.tim, scale: 0.5))
  content((2.95, 0), text(fill: mau.tim, size: 7pt)[$r -> infinity$, $V = 0$], anchor: "west")
  content((0, -2.3), text(size: 7pt)[$V = k q\/R$ tại mọi điểm của quả cầu])
})

// ---------------------------------------------------------------------------
// Bài 4.7: quả cầu tích điện đều theo thể tích; năng lượng điện trường.
// ---------------------------------------------------------------------------
#let ve-de-cau-deu-4-7 = hinh({
  import draw: *
  circle((0, 0), radius: 1.2, fill: nen.cam, stroke: 0.9pt + mau.cam)
  line((0, 0), cuc(1.2, 30deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(0.55, 57deg), $R$)
  diem((0, 0), ten: $O$, vt: "south")
  content((-0.45, -0.6), $q$)
  content((1.75, 0.9), $epsilon_0$)
  content((0.45, -0.75), $epsilon_0$)
})
// Các lớp cầu mỏng bên trong và bên ngoài dùng để lấy tích phân năng lượng.
#let ve-giai-lop-cau-4-7 = hinh({
  import draw: *
  let R = 1.25
  circle((0, 0), radius: 2.35, fill: rgb("#eff6ff"), stroke: none)
  circle((0, 0), radius: 2.05, fill: nen.xanh, stroke: 0.6pt + mau.xanh)
  circle((0, 0), radius: 1.85, fill: rgb("#eff6ff"), stroke: 0.6pt + mau.xanh)
  circle((0, 0), radius: R, fill: nen.cam, stroke: 0.9pt + mau.cam)
  circle((0, 0), radius: 0.8, fill: rgb("#fdba74"), stroke: 0.6pt + mau.cam)
  circle((0, 0), radius: 0.62, fill: nen.cam, stroke: 0.6pt + mau.cam)
  line((0, 0), cuc(0.62, 140deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(0.36, 105deg), $r$)
  line((0, 0), cuc(1.85, 35deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(1.5, 46deg), $r$)
  line((0, 0), cuc(R, -90deg), stroke: 0.5pt)
  content((0.16, -0.95), $R$)
  diem((0, 0), ten: $O$, vt: "south-west")
  line(cuc(0.71, -25deg), (2.6, -1.25), stroke: 0.4pt + luma(40%))
  content((2.6, -1.25), text(size: 7pt)[lớp trong: $E = k q r\/R^3$], anchor: "west")
  line(cuc(1.95, 10deg), (2.6, 0.75), stroke: 0.4pt + luma(40%))
  content((2.6, 0.75), text(size: 7pt)[lớp ngoài: $E = k q\/r^2$], anchor: "west")
  content((2.6, -0.25), text(size: 7pt)[$dif V = 4 pi r^2 dif r$], anchor: "west")
})
// Đồ thị E(r) của quả cầu tích điện đều (đơn vị kq/R²).
#let ve-giai-do-thi-4-7 = hinh({
  import draw: *
  let (sx, sy) = (1.6, 1.7)
  truc(x: (0, 5.2), y: (0, 2.3), nx: $r$, ny: $E$)
  let ngoai = ham(x => sy / (x * x), 1, 3.05, n: 60).map(((x, y)) => (x * sx, y))
  line((0, 0), (sx, sy), stroke: 1.3pt + mau.cam)
  line(..ngoai, stroke: 1.3pt + mau.xanh)
  line((sx, 0), (sx, sy), (0, sy), stroke: dut)
  diem((sx, sy))
  nhan((sx, 0), $R$); nhan((0, sy), $k q\/R^2$, vt: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((1.05, 0.5), text(fill: mau.cam, $k q r\/R^3$), anchor: "west")
  content((2.75, 0.85), text(fill: mau.xanh, $k q\/r^2$), anchor: "west")
})

// ---------------------------------------------------------------------------
// Bài 4.8: tụ phẳng có lớp điện môi dày d/3 sát bản trên (như hình gốc).
// ---------------------------------------------------------------------------
#let _tu-4-8(ve-ve) = hinh({
  import draw: *
  let (w, d) = (3.2, 2.1)
  // Lớp điện môi sát bản trên.
  rect((0, d * 2 / 3), (w, d), fill: nen.vang, stroke: 0.5pt + mau.vang)
  rect((0, d), (w, d + 0.14), fill: luma(80%), stroke: 0.6pt + luma(30%))
  rect((0, -0.14), (w, 0), fill: luma(80%), stroke: 0.6pt + luma(30%))
  line((w / 2, d + 0.14), (w / 2, d + 0.6), stroke: 1.6pt + luma(55%))
  line((w / 2, -0.14), (w / 2, -0.6), stroke: 1.6pt + luma(55%))
  ve-ve(w, d)
})
#let ve-de-tu-lop-4-8 = _tu-4-8((w, d) => {
  import draw: *
  content((w / 2, d * 5 / 6), $kappa$)
  content((w / 2, d / 3), text(size: 7pt)[không khí])
  kc((0, d * 2 / 3), (0, d), $d\/3$, d: 0.35)
  kc((0, 0), (0, d * 2 / 3), $2d\/3$, d: 0.35)
  kc((w, 0), (w, d), $d$, d: -0.35)
})
#let ve-giai-tu-lop-4-8 = _tu-4-8((w, d) => {
  import draw: *
  for i in range(6) {
    let x = w * (i + 0.5) / 6
    content((x, d + 0.07), text(fill: mau.do, size: 6pt, weight: "bold", $+$))
    content((x, -0.07), text(fill: mau.xanh, size: 6pt, weight: "bold", $-$))
  }
  for x in (0.55, 1.6, 2.65) {
    mt((x, d - 0.08), (x, d * 2 / 3 + 0.1), c: mau.cam, w: 0.9pt)
    mt((x - 0.27, d * 2 / 3 - 0.1), (x - 0.27, 0.08), w: 0.9pt)
    mt((x + 0.27, d * 2 / 3 - 0.1), (x + 0.27, 0.08), w: 0.9pt)
  }
  line((-0.15, d * 2 / 3), (w + 0.15, d * 2 / 3), stroke: _tim-dut)
  content((w + 0.2, d * 5 / 6), text(fill: mau.cam, size: 7pt, $E = sigma\/(kappa epsilon_0)$), anchor: "west")
  content((w + 0.2, d / 3), text(fill: mau.do, size: 7pt, $E_0 = sigma\/epsilon_0$), anchor: "west")
  content((w + 0.2, d * 2 / 3), text(fill: mau.tim, size: 7pt)[mặt đẳng thế], anchor: "west")
  content((w + 0.2, d + 0.07), text(fill: mau.do, size: 7pt, $+Q$), anchor: "west")
  content((w + 0.2, -0.07), text(fill: mau.xanh, size: 7pt, $-Q$), anchor: "west")
  kc((0, d * 2 / 3), (0, d), $d\/3$, d: 0.35)
  kc((0, 0), (0, d * 2 / 3), $2d\/3$, d: 0.35)
})
// Sơ đồ tương đương: hai tụ C1 (điện môi) và C2 (không khí) mắc nối tiếp.
#let ve-giai-tu-noi-tiep-4-8 = hinh({
  import draw: *
  let tu(y, ten, mau-nen) = {
    rect((-0.55, y - 0.09), (0.55, y + 0.09), fill: mau-nen, stroke: none)
    line((-0.55, y + 0.09), (0.55, y + 0.09), stroke: 1.4pt)
    line((-0.55, y - 0.09), (0.55, y - 0.09), stroke: 1.4pt)
    content((0.75, y), ten, anchor: "west")
  }
  line((0, 2.5), (0, 1.79), stroke: 0.8pt)
  line((0, 1.61), (0, 0.79), stroke: 0.8pt)
  line((0, 0.61), (0, -0.1), stroke: 0.8pt)
  tu(1.7, $C_1 = 3 kappa C_0$, nen.vang)
  tu(0.7, $C_2 = 3 C_0\/2$, white)
  circle((0, 2.5), radius: 0.05, fill: white, stroke: 0.7pt)
  circle((0, -0.1), radius: 0.05, fill: white, stroke: 0.7pt)
  content((-0.75, 1.7), text(size: 7pt)[$kappa$, $d\/3$], anchor: "east")
  content((-0.75, 0.7), text(size: 7pt)[không khí, $2d\/3$], anchor: "east")
})
