// Hình CeTZ cho Phần 1, mục 3 (Định luật Gauss) và các bài 4.6, 4.7, 4.8.
#import "cong-cu.typ": *
#import "hinh-02-dien-the.typ": _cung3, _p3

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
  line((0, 0), cuc(1.7, -70deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(1.05, -55deg), $R$)
})

// Câu a: mặt Gauss cầu bán kính r < R đồng tâm với quả cầu.
#let ve-giai-gauss-3-11 = hinh({
  import draw: *
  circle((0, 0), radius: 1.7, fill: nen.cam, stroke: 0.9pt + mau.cam)
  circle((0, 0), radius: 1.0, fill: rgb("#fdba74"), stroke: _tim-dut)
  for g in (20deg, 80deg, 140deg, 200deg, 260deg, 320deg) {
    mt(cuc(1.0, g), cuc(1.48, g), w: 1pt)
  }
  content((0.5, 1.28), text(fill: mau.do, $arrow(E)$))
  line((0, 0), cuc(1.0, -20deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(0.5, 8deg), $r$)
  line((0, 0), cuc(1.7, 170deg), stroke: 0.5pt)
  content(cuc(1.35, 162deg), $R$)
  diem((0, 0), ten: $O$, vt: "south")
  line(cuc(1.0, -45deg), (1.45, -1.75), stroke: 0.4pt + mau.tim)
  content((1.45, -1.78), text(fill: mau.tim)[mặt Gauss $S$], anchor: "north")
  content(cuc(1.35, 110deg), text(fill: mau.cam, $rho$))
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
  content((1.72, 0.42), text(fill: mau.do, $arrow(E)$))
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
  content(cuc(0.46, 118deg), $s$)
  line(cuc(0.88, -35deg), cuc(2.3, -35deg), stroke: 0.4pt + luma(40%))
  content(cuc(2.35, -35deg), text(size: 7pt)[lớp cầu $dif q = rho(s) dot 4 pi s^2 dif s$], anchor: "west")
  line((0, 0), cuc(1.4, 40deg), stroke: 0.6pt + mau.tim, mark: (end: "stealth", fill: mau.tim, scale: 0.45))
  content(cuc(1.12, 54deg), text(fill: mau.tim, $r$))
  line((0, 0), cuc(1.9, -100deg), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.45))
  content(cuc(1.62, -91deg), $R$)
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
  content((xm, ym + 0.22), text(fill: mau.do, size: 7pt)[trong cầu])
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
  content(cuc(0.45, 262deg), $R_1$)
  line((0, 0), cuc(R2, 30deg), stroke: 0.6pt, mark: m)
  content(cuc(1.08, 47deg), $R_2$)
  line((0, 0), cuc(R3, -62deg), stroke: 0.6pt, mark: m)
  content(cuc(1.68, -47deg), $R_3$)
  diem((0, 0), ten: $O$, vt: "north")
  content((-0.45, 0.28), text(size: 7pt, $q$))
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
  line(cuc(R1, 225deg), (-2.75, -1.3), stroke: 0.4pt + luma(40%))
  content((-2.75, -1.3), text(fill: mau.xanh, size: 7pt, $q_1 = -2 thin "nC"$), anchor: "north")
  line(cuc(R2, 135deg), (-2.75, 1.35), stroke: 0.4pt + luma(40%))
  content((-2.75, 1.35), text(fill: mau.do, size: 7pt, $q_2 = +2 thin "nC"$), anchor: "south")
  line(cuc(R3, 25deg), (2.75, 1.55), stroke: 0.4pt + luma(40%))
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
    content(cuc(0.93, i * 45deg + 11deg), text(fill: mau.do, size: 7pt, weight: "bold", $+$))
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
  content((-0.5, -0.17), $R$)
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
  let (sx, sy) = (2.0, 1.7)
  truc(x: (0, 5.2), y: (0, 2.3), nx: $r$, ny: $E$)
  let ngoai = ham(x => sy / (x * x), 1, 2.45, n: 60).map(((x, y)) => (x * sx, y))
  line((0, 0), (sx, sy), stroke: 1.3pt + mau.cam)
  line(..ngoai, stroke: 1.3pt + mau.xanh)
  line((sx, 0), (sx, sy), (0, sy), stroke: dut)
  diem((sx, sy))
  nhan((sx, 0), $R$); nhan((0, sy), $k q\/R^2$, vt: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((0.78, 0.4), text(fill: mau.cam, $k q r\/R^3$), anchor: "west")
  content((3.0, 1.05), text(fill: mau.xanh, $k q\/r^2$), anchor: "west")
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
  content((w + 0.2, d * 5 / 6 + 0.02), text(fill: mau.cam, size: 7pt, $E = sigma\/(kappa epsilon_0)$), anchor: "west")
  content((w + 0.2, d / 3), text(fill: mau.do, size: 7pt, $E_0 = sigma\/epsilon_0$), anchor: "west")
  content((w + 0.2, d * 2 / 3 - 0.08), text(fill: mau.tim, size: 7pt)[mặt đẳng thế], anchor: "west")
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

// ===========================================================================
// Các bài Định luật Gauss ngoài danh sách tối thiểu.
// ===========================================================================
#let _tr = (end: "stealth", fill: black, scale: 0.45)
#let _trt = (end: "stealth", fill: mau.tim, scale: 0.45)
#let _xam = luma(62%)
#let _nho(body, c: black) = text(size: 7pt, fill: c, body)
#let _dau(p, d, c, size: 7pt) = draw.content(p, text(fill: c, size: size, weight: "bold", d))

// ---------------------------------------------------------------------------
// Bài 3.1: bốn mặt kín, tọa độ (điểm ảnh) lấy theo hình gốc.
// ---------------------------------------------------------------------------
#let ve-de-mat-kin-3-1 = hinh({
  import draw: *
  let P(u, v) = ((u - 350) * 0.0098, (280 - v) * 0.0098)
  let kin(c, ..pts) = catmull(..pts.pos().map(((u, v)) => P(u, v)), close: true, tension: 0.5,
    stroke: (paint: c, thickness: 1.1pt, dash: "dashed"))
  kin(rgb("#0f9d6b"), (270, 58), (297, 78), (309, 130), (312, 210), (308, 310), (290, 370), (262, 405), (215, 428), (180, 408), (162, 340), (160, 270), (172, 180), (200, 105), (235, 68))
  kin(luma(15%), (272, 100), (330, 122), (400, 165), (480, 212), (522, 255), (530, 300), (505, 360), (450, 425), (390, 465), (330, 477), (275, 455), (230, 405), (205, 340), (200, 270), (208, 190), (230, 122))
  kin(rgb("#b4533f"), (435, 118), (485, 130), (500, 165), (482, 205), (464, 240), (480, 275), (505, 305), (510, 345), (470, 370), (410, 374), (345, 364), (295, 330), (263, 280), (265, 225), (300, 170), (360, 130))
  kin(rgb("#4db8e0"), (365, 290), (410, 302), (470, 345), (530, 405), (550, 450), (530, 485), (470, 503), (400, 498), (320, 470), (262, 432), (240, 385), (262, 340), (310, 302))
  for (p, t, d) in (((338, 217), $-2Q$, "-"), ((338, 325), $+Q$, "+"), ((338, 413), $-Q$, "-")) {
    let q = P(..p)
    dt(q, dau: d, r: 0.16)
    content((q.at(0) + 0.24, q.at(1)), text(size: 8pt, t), anchor: "west")
  }
  content(P(505, 100), text(fill: rgb("#b4533f"), $S_1$))
  content(P(490, 528), text(fill: rgb("#1d8cb8"), $S_2$))
  content(P(556, 272), $S_3$)
  content(P(132, 240), text(fill: rgb("#0f9d6b"), $S_4$))
})

// ---------------------------------------------------------------------------
// Bài 3.2: điện tích ở tâm lập phương cạnh 2l.
// ---------------------------------------------------------------------------
#let _lap-phuong(h, ve-ve) = hinh({
  import draw: *
  let p(x, y, z) = _p3(h * x, h * y, h * z)
  let net = 0.8pt + mau.dam
  let dutt = (paint: mau.dam, thickness: 0.5pt, dash: "dashed")
  // Ba cạnh khuất gặp nhau tại (-1, -1, -1).
  for q in ((1, -1, -1), (-1, 1, -1), (-1, -1, 1)) { line(p(-1, -1, -1), p(..q), stroke: dutt) }
  line(p(1, -1, -1), p(1, 1, -1), p(1, 1, 1), p(1, -1, 1), close: true, stroke: net)
  line(p(1, 1, -1), p(-1, 1, -1), p(-1, 1, 1), p(1, 1, 1), stroke: net)
  line(p(-1, 1, 1), p(-1, -1, 1), p(1, -1, 1), stroke: net)
  ve-ve(p)
})
#let ve-de-lap-phuong-3-2 = _lap-phuong(1.35, p => {
  dt((0, 0), r: 0.16)
  draw.content((0.2, 0), text(size: 7pt, $+Q$), anchor: "west")
  let (a, b) = (p(1, -1, -1), p(1, 1, -1))
  kc(a, b, $2l$, d: -0.3)
})
#let ve-giai-lap-phuong-3-2 = _lap-phuong(1.45, p => {
  import draw: *
  line(p(-1, -1, 1), p(1, -1, 1), p(1, 1, 1), p(-1, 1, 1), close: true, fill: nen.vang.transparentize(40%), stroke: 0.9pt + mau.vang)
  // Phần tử dS quanh M trên mặt z = l.
  let (x, y, e) = (-0.35, 0.35, 0.13)
  line(p(x - e, y - e, 1), p(x + e, y - e, 1), p(x + e, y + e, 1), p(x - e, y + e, 1), close: true, fill: mau.vang, stroke: none)
  let M = p(x, y, 1)
  let Ot = p(0, 0, 1)
  line((0, 0), Ot, stroke: dut)
  content((-0.08, 0.8), $l$, anchor: "east")
  line((0, 0), M, stroke: 0.7pt + mau.dam)
  content((M.at(0) * 0.62 + 0.1, M.at(1) * 0.56), $r$, anchor: "west")
  mt(M, (M.at(0), M.at(1) + 1.25), c: mau.tim)
  content((M.at(0) - 0.08, M.at(1) + 1.1), text(fill: mau.tim, $arrow(n)$), anchor: "east")
  let l = calc.sqrt(M.at(0) * M.at(0) + M.at(1) * M.at(1))
  mt(M, (M.at(0) + 1.15 * M.at(0) / l, M.at(1) + 1.15 * M.at(1) / l))
  content((M.at(0) + 0.58, M.at(1) + 1.0), text(fill: mau.do, $arrow(E)$), anchor: "west")
  let g = calc.atan2(M.at(0), M.at(1))
  goc(M, 0.62, g, 90deg)
  content((M.at(0) + 0.18, M.at(1) + 0.8), $theta$)
  content((M.at(0) + 0.28, M.at(1) - 0.02), _nho[$dif S$], anchor: "west")
  dt((0, 0), r: 0.13)
  content((-0.18, -0.12), $Q$, anchor: "east")
})

// ---------------------------------------------------------------------------
// Bài 3.3: điện tích ở tâm tứ diện đều (dáng như hình gốc).
// ---------------------------------------------------------------------------
#let ve-de-tu-dien-3-3 = hinh({
  import draw: *
  let (S, A, B, C) = ((1.79, 3.3), (0, 0.78), (3.6, 0.69), (1.55, 0))
  line(S, A, C, close: true, fill: rgb("#dbeefb"), stroke: none)
  line(S, C, B, close: true, fill: rgb("#a9d4f1"), stroke: none)
  line(A, B, stroke: (paint: mau.xanh, thickness: 0.5pt, dash: "dashed"))
  line(S, A, C, B, close: true, stroke: 0.9pt + mau.xanh)
  line(S, C, stroke: 0.9pt + mau.xanh)
  // Trọng tâm tứ diện.
  let G = ((S.at(0) + A.at(0) + B.at(0) + C.at(0)) / 4, (S.at(1) + A.at(1) + B.at(1) + C.at(1)) / 4)
  dt((G.at(0), G.at(1)), r: 0.17)
  content((G.at(0) + 0.25, G.at(1) + 0.18), $q$, anchor: "west")
})

// ---------------------------------------------------------------------------
// Bài 3.4: tế bào thần kinh mang điện âm; đường sức đi vào.
// ---------------------------------------------------------------------------
#let _te-bao-3-4(truong) = hinh({
  import draw: *
  let bien = range(24).map(i => { let g = i * 15deg; cuc(1.0 + 0.1 * calc.sin(3 * g) + 0.07 * calc.cos(2 * g), g) })
  catmull(..bien, close: true, fill: nen.xanh, stroke: 1pt + mau.xanh)
  for p in ((-0.45, 0.35), (0.35, 0.45), (0.1, -0.5), (-0.5, -0.3), (0.55, -0.15), (-0.05, 0.1)) { _dau(p, $-$, mau.xanh, size: 8pt) }
  if truong {
    for i in range(10) { let g = i * 36deg + 18deg; mt(cuc(1.8, g), cuc(1.18, g), w: 0.9pt) }
    content(cuc(2.0, 18deg), text(fill: mau.do, $arrow(E)$))
    content((0, -2.05), _nho[$q < 0$: $arrow(E)$ hướng vào, $Phi < 0$])
  } else { content((0, -1.35), $q = -8.65 thin "pC"$) }
})
#let ve-de-te-bao-3-4 = _te-bao-3-4(false)
#let ve-giai-te-bao-3-4 = _te-bao-3-4(true)

// ---------------------------------------------------------------------------
// Bài 3.5: tấm chữ nhật trong điện trường đều hợp với mặt tấm góc 20° (như hình gốc).
// ---------------------------------------------------------------------------
#let ve-de-tam-phang-3-5 = hinh({
  import draw: *
  let P(u, v) = ((u - 85) * 0.0085, (800 - v) * 0.0085)
  line(P(88, 708), P(472, 708), P(692, 801), P(312, 801), close: true, fill: rgb("#eee5dd"), stroke: 0.8pt + rgb("#a99886"))
  for u in (362, 440, 520) {
    let a = P(u, 757)
    mt(a, (a.at(0) - 2.0 * calc.cos(20deg), a.at(1) + 2.0 * calc.sin(20deg)), c: rgb("#e0007a"), w: 1.5pt)
  }
  line(P(180, 757), P(362, 757), stroke: (dash: "dashed", thickness: 0.6pt))
  goc(P(362, 757), 1.2, 160deg, 180deg)
  content((P(362, 757).at(0) - 1.28, P(362, 757).at(1) + 0.21), _nho[$20 degree$], anchor: "east")
  content(P(255, 630), text(fill: rgb("#e0007a"), $arrow(E)$))
  kc(P(88, 708), P(312, 801), $$, d: -0.28)
  content(P(168, 792), _nho[$0.400 thin "m"$], anchor: "east")
  kc(P(312, 801), P(692, 801), $0.600 thin "m"$, d: -0.28)
})
#let ve-giai-tam-phang-3-5 = hinh({
  import draw: *
  line((-2.0, 0), (1.4, 0), stroke: 2.4pt + rgb("#a99886"))
  content((1.4, -0.25), _nho[mặt tấm (nhìn ngang)], anchor: "east")
  mt((0, 0), cuc(2.1, 160deg), c: rgb("#e0007a"), w: 1.4pt)
  content(cuc(2.3, 157deg), text(fill: rgb("#e0007a"), $arrow(E)$))
  mt((0, 0), (0, 1.5), c: mau.tim)
  content((0.2, 1.4), text(fill: mau.tim, $arrow(n)$))
  goc((0, 0), 1.2, 160deg, 180deg)
  content((-1.52, 0.23), _nho[$20 degree$])
  goc((0, 0), 0.6, 90deg, 160deg)
  content(cuc(0.92, 122deg), _nho[$theta = 70 degree$])
})

// ---------------------------------------------------------------------------
// Bài 3.6: dây thẳng và mặt trụ đồng trục.
// ---------------------------------------------------------------------------
#let _tru-day(truong) = hinh({
  import draw: *
  let (L, r, e) = (2.8, 0.75, 0.24)
  rect((0, -r), (L, r), fill: nen.xanh.transparentize(50%), stroke: none)
  circle((L, 0), radius: (e, r), fill: nen.xanh.transparentize(30%), stroke: 0.8pt + mau.xanh)
  circle((0, 0), radius: (e, r), fill: nen.xanh.transparentize(30%), stroke: 0.8pt + mau.xanh)
  line((0, r), (L, r), stroke: 0.8pt + mau.xanh); line((0, -r), (L, -r), stroke: 0.8pt + mau.xanh)
  line((-0.9, 0), (L + 0.95, 0), stroke: 1.8pt + mau.do)
  for x in (-0.65, -0.38, 0.42, 0.75, 1.3, 1.7, 2.1, 2.45, 3.2, 3.5) { _dau((x, 0.13), $+$, mau.do, size: 6.5pt) }
  content((L + 0.95, 0.25), text(fill: mau.do, $lambda$))
  if truong {
    for x in (0.55, 1.4, 2.25) { mt((x, r), (x, r + 0.65), w: 1pt); mt((x, -r), (x, -r - 0.65), w: 1pt) }
    content((2.5, r + 0.5), text(fill: mau.do, $arrow(E)$))
    mt((L + e, -0.3), (L + e + 0.6, -0.3), c: mau.tim, w: 0.9pt)
    content((L + e + 0.35, -0.55), text(fill: mau.tim, $arrow(n)_"đáy"$), anchor: "west")
    line((1.0, 0), (1.0, -r), stroke: 0.6pt, mark: _tr)
    content((1.14, -0.4), $r$)
  } else {
    line((1.0, 0), (1.0, -r), stroke: 0.6pt, mark: _tr)
    content((1.14, -0.4), $r$)
    kc((0, -r), (L, -r), $l$, d: -0.28)
  }
})
#let ve-de-tru-3-6 = _tru-day(false)
#let ve-giai-tru-3-6 = _tru-day(true)

// ---------------------------------------------------------------------------
// Bài 3.7: trụ đặc vô hạn bán kính R.
// ---------------------------------------------------------------------------
#let ve-de-tru-dac-3-7 = hinh({
  import draw: *
  let (L, r, e) = (3.4, 0.8, 0.26)
  rect((0, -r), (L, r), fill: nen.cam, stroke: none)
  circle((0, 0), radius: (e, r), fill: nen.cam, stroke: 0.8pt + mau.cam)
  line((0, r), (L, r), stroke: 0.8pt + mau.cam); line((0, -r), (L, -r), stroke: 0.8pt + mau.cam)
  circle((L, 0), radius: (e, r), fill: rgb("#fdba74"), stroke: 0.8pt + mau.cam)
  line((-0.6, 0), (L + 0.8, 0), stroke: (paint: luma(40%), dash: "dash-dotted", thickness: 0.5pt))
  line((L, 0), (L, r), stroke: 0.6pt, mark: _tr)
  line((L, 0.45), (L + 0.6, 0.7), stroke: 0.4pt + luma(40%))
  content((L + 0.62, 0.72), $R$, anchor: "west")
  content((1.6, 0.4), text(fill: mau.cam, $rho > 0$))
})
#let ve-giai-gauss-3-7 = hinh({
  import draw: *
  circle((0, 0), radius: 1.2, fill: nen.cam, stroke: 0.9pt + mau.cam)
  for i in range(8) { mt(cuc(0.8, i * 45deg + 22.5deg), cuc(1.12, i * 45deg + 22.5deg), w: 0.8pt); mt(cuc(1.75, i * 45deg + 22.5deg), cuc(2.15, i * 45deg + 22.5deg), w: 0.8pt) }
  for r in (0.8, 1.75) { circle((0, 0), radius: r, stroke: _tim-dut) }
  line((0, 0), cuc(0.8, 180deg), stroke: 0.6pt + mau.tim, mark: _trt)
  content((-0.42, 0.15), text(fill: mau.tim, $r$))
  line((0, 0), cuc(1.75, 0deg), stroke: 0.6pt + mau.tim, mark: _trt)
  content((1.45, 0.15), text(fill: mau.tim, $r$))
  line((0, 0), (0, -1.2), stroke: 0.6pt, mark: _tr)
  content((0.16, -0.6), $R$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "north", r: 0.06)
  content(cuc(2.4, 22.5deg), text(fill: mau.do, $arrow(E)$))
})
// E theo đơn vị ρR/(2ε0): trong x, ngoài 1/x.
#let ve-giai-do-thi-3-7 = hinh({
  import draw: *
  let (sx, sy) = (1.3, 1.5)
  truc(x: (0, 4.4), y: (0, 2.2), nx: $r$, ny: $E$)
  line((sx, 0), (sx, sy), (0, sy), stroke: dut)
  line((0, 0), (sx, sy), stroke: 1.3pt + mau.cam)
  line(..ham(x => sy / x, 1, 3.15).map(((x, y)) => (x * sx, y)), stroke: 1.3pt + mau.xanh)
  diem((sx, sy)); nhan((sx, 0), $R$)
  nhan((0, sy), $rho R\/(2 epsilon_0)$, vt: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.04)
  content((0.45, 1.05), text(fill: mau.cam, $prop r$)); content((2.5, 1.15), text(fill: mau.xanh, $prop 1\/r$))
})

// ---------------------------------------------------------------------------
// Bài 3.8: đĩa tròn bán kính a, điểm trên trục cách tâm b.
// ---------------------------------------------------------------------------
#let _dia-3-8(giai) = hinh({
  import draw: *
  let (a, b) = (1.6, 1.6)
  line(.._cung3(a, 0deg, 360deg), close: true, fill: nen.xanh, stroke: 0.9pt + mau.xanh)
  if giai {
    line(.._cung3(1.1, 0deg, 360deg), close: true, fill: nen.cam, stroke: 0.6pt + mau.cam)
    line(.._cung3(0.92, 0deg, 360deg), close: true, fill: nen.xanh, stroke: 0.6pt + mau.cam)
  }
  let P = _p3(0, 0, b)
  line((0, 0), _p3(0, 0, if giai { 3.1 } else { 2.5 }), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan(_p3(0, 0, if giai { 3.1 } else { 2.5 }), $z$, vt: "east", r: 0.08)
  if giai {
    let q(g) = _p3(1.01 * calc.cos(g), 1.01 * calc.sin(g), 0)
    let (Q, T) = (q(150deg), q(330deg))
    for (X, c) in ((Q, mau.do), (T, mau.do)) {
      line(X, P, stroke: 0.6pt + luma(35%))
      let u = (P.at(0) - X.at(0), P.at(1) - X.at(1))
      let l = calc.sqrt(u.at(0) * u.at(0) + u.at(1) * u.at(1))
      mt(P, (P.at(0) + 0.55 * u.at(0), P.at(1) + 0.55 * u.at(1)), w: 1pt)
    }
    diem(Q)
    line(Q, (1.55, 0.95), stroke: 0.4pt + mau.cam)
    content((1.58, 1.0), text(fill: mau.cam, $dif q$), anchor: "west")
    line((0, 0), Q, stroke: 0.6pt)
    content((Q.at(0) * 0.45, Q.at(1) * 0.5 + 0.14), $s$)
    content(((P.at(0) + Q.at(0)) / 2 + 0.1, (P.at(1) + Q.at(1)) / 2 + 0.12), _nho[$sqrt(s^2 + b^2)$], anchor: "west")
    content((-0.5, 2.15), text(fill: mau.do, $dif arrow(E)$), anchor: "east")
    content((0.5, 2.3), text(fill: mau.do, $dif arrow(E)'$), anchor: "west")
  } else {
    let Q = _p3(a * calc.cos(150deg), a * calc.sin(150deg), 0)
    line((0, 0), Q, stroke: 0.6pt, mark: _tr)
    content((Q.at(0) * 0.5 - 0.05, Q.at(1) * 0.5 + 0.17), $a$)
    content((-0.85, 0.0), text(fill: mau.xanh, $sigma$))
  }
  diem(P); nhan(P, $P$, vt: "west", r: 0.12)
  nhan((0, if giai { 0.32 } else { 1.0 }), $b$, vt: "west", r: 0.08)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.06)
})
#let ve-de-dia-3-8 = _dia-3-8(false)
#let ve-giai-dia-3-8 = _dia-3-8(true)

// ---------------------------------------------------------------------------
// Bài 3.9: lớp cầu không dẫn a = 10 cm, b = 20 cm (đúng tỉ lệ).
// ---------------------------------------------------------------------------
#let _lop-cau-3-9(ve-ve) = hinh({
  import draw: *
  circle((0, 0), radius: 1.6, fill: nen.cam, stroke: 0.9pt + mau.cam)
  circle((0, 0), radius: 0.8, fill: white, stroke: 0.9pt + mau.cam)
  ve-ve()
})
#let ve-de-lop-cau-3-9 = _lop-cau-3-9(() => {
  import draw: *
  line((0, 0), cuc(0.8, 140deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.5, 112deg), $a$)
  line((0, 0), cuc(1.6, -30deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.2, -18deg), $b$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content(cuc(1.2, 90deg), text(fill: mau.cam, $rho$))
})
#let ve-giai-gauss-3-9 = _lop-cau-3-9(() => {
  import draw: *
  for r in (0.5, 1.2, 2.0) { circle((0, 0), radius: r, stroke: _tim-dut) }
  for i in range(6) { let g = i * 60deg; mt(cuc(1.2, g), cuc(1.5, g), w: 0.8pt); mt(cuc(2.0, g), cuc(2.35, g), w: 0.8pt) }
  line((0, 0), cuc(1.2, -30deg), stroke: 0.6pt + mau.tim, mark: _trt)
  content(cuc(0.95, -19deg), text(fill: mau.tim, $r$))
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.06)
  content((0, 0.64), _nho(c: mau.tim)[(1)]); content((0, 1.38), _nho(c: mau.tim)[(2)]); content((0, 2.18), _nho(c: mau.tim)[(3)])
  content(cuc(2.55, 0deg), text(fill: mau.do, $arrow(E)$))
})
// Đồ thị E(r), r tính bằng cm, E bằng kV/m; tính từ công thức từng miền.
#let ve-giai-do-thi-3-9 = hinh(size: 8pt, {
  import draw: *
  let (sx, sy) = (0.22, 0.4)
  let E(r) = { // r: cm
    let x = r / 100
    if r < 10 { 0 } else if r <= 20 { 37.648 * (x - 0.001 / (x * x)) } else { 0.26353 / (x * x) }
  }
  for v in (2, 4, 6) { line((0, v * sy), (6.8, v * sy), stroke: 0.3pt + luma(85%)); content((-0.12, v * sy), $#v$, anchor: "east") }
  truc(x: (0, 7.3), y: (0, 3.3), nx: [$r$ (cm)], ny: [$E$ (kV/m)])
  for (r, e) in ((20, 6.588), (30, 2.928)) { line((r * sx, 0), (r * sx, e * sy), (0, e * sy), stroke: dut) }
  line(..ham(E, 0, 30, n: 300).map(((x, y)) => (x * sx, y * sy)), stroke: 1.4pt + mau.do)
  for (r, e) in ((20, 6.588), (30, 2.928)) { diem((r * sx, e * sy)) }
  for (r, t) in ((10, $a = 10$), (20, $b = 20$), (30, $30$)) { line((r * sx, 0), (r * sx, -0.07), stroke: 0.5pt); nhan((r * sx, -0.05), t) }
  content((20 * sx + 0.1, 6.588 * sy + 0.2), _nho[$6.59$]); content((30 * sx + 0.05, 2.928 * sy + 0.2), _nho[$2.93$])
  nhan((0, 0), $O$, vt: "south-west", r: 0.04)
})

// ---------------------------------------------------------------------------
// Bài 3.10: ρ = ρs r/R (đậm dần ra mặt ngoài).
// ---------------------------------------------------------------------------
#let ve-de-cau-3-10 = hinh({
  import draw: *
  circle((0, 0), radius: 1.35, fill: gradient.radial(rgb("#fff7ed"), rgb("#fb923c")), stroke: 0.8pt + mau.cam)
  line((0, 0), cuc(1.35, 35deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.8, 54deg), $R$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((0, -1.68), $rho = rho_s thin r\/R$)
})
#let ve-giai-lop-cau-3-10 = hinh({
  import draw: *
  circle((0, 0), radius: 1.6, fill: gradient.radial(rgb("#fff7ed"), rgb("#fdba74")), stroke: 0.8pt + mau.cam)
  circle((0, 0), radius: 1.2, stroke: _tim-dut)
  for r in (0.62, 0.78) { circle((0, 0), radius: r, stroke: 0.6pt + mau.dam) }
  line((0, 0), cuc(0.62, 200deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.36, 235deg), $s$)
  line((0, 0), cuc(1.2, 60deg), stroke: 0.6pt + mau.tim, mark: _trt)
  content(cuc(0.98, 78deg), text(fill: mau.tim, $r$))
  line(cuc(0.7, -35deg), (1.75, -0.95), stroke: 0.4pt + luma(40%))
  content((1.78, -0.95), _nho[lớp cầu $dif q$], anchor: "west")
  line(cuc(1.2, 15deg), (1.75, 0.5), stroke: 0.4pt + mau.tim)
  content((1.78, 0.5), _nho(c: mau.tim)[mặt Gauss], anchor: "west")
  diem((0, 0)); nhan((0, 0), $O$, vt: "north-west", r: 0.04)
})
// E theo đơn vị ρs R/(4ε0): trong x², ngoài 1/x².
#let ve-giai-do-thi-3-10 = hinh({
  import draw: *
  let (sx, sy) = (1.4, 1.5)
  truc(x: (0, 4.2), y: (0, 2.2), nx: $r$, ny: $E$)
  line((sx, 0), (sx, sy), (0, sy), stroke: dut)
  line(..ham(x => x * x * sy, 0, 1).map(((x, y)) => (x * sx, y)), stroke: 1.3pt + mau.cam)
  line(..ham(x => sy / (x * x), 1, 2.75).map(((x, y)) => (x * sx, y)), stroke: 1.3pt + mau.xanh)
  diem((sx, sy)); nhan((sx, 0), $R$)
  nhan((0, sy), $rho_s R\/(4 epsilon_0)$, vt: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.04)
  content((0.55, 0.75), text(fill: mau.cam, $prop r^2$)); content((2.5, 1.0), text(fill: mau.xanh, $prop 1\/r^2$))
})

// ---------------------------------------------------------------------------
// Bài 3.12: hai ống trụ mỏng đồng trục (mặt cắt ngang).
// ---------------------------------------------------------------------------
#let _hai-ong-3-12(ve-ve) = hinh({
  import draw: *
  circle((0, 0), radius: 1.6, stroke: 1.3pt + mau.do)
  circle((0, 0), radius: 0.75, stroke: 1.3pt + mau.xanh)
  ve-ve()
})
#let ve-de-hai-ong-3-12 = _hai-ong-3-12(() => {
  import draw: *
  line((0, 0), cuc(0.75, 130deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.46, 95deg), $R_1$)
  line((0, 0), cuc(1.6, -40deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.18, -24deg), $R_2$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content(cuc(1.08, 165deg), text(fill: mau.xanh, $-lambda$))
  content(cuc(1.9, 45deg), text(fill: mau.do, $+lambda$))
})
#let ve-giai-hai-ong-3-12 = _hai-ong-3-12(() => {
  import draw: *
  for i in range(8) {
    let g = i * 45deg + 22.5deg
    _dau(cuc(0.62, g), $-$, mau.xanh); _dau(cuc(1.74, g), $+$, mau.do)
    if i != 0 { mt(cuc(1.55, g), cuc(0.8, g), c: mau.xanh, w: 0.8pt) }
  }
  for r in (0.4, 1.18, 2.05) { circle((0, 0), radius: r, stroke: _tim-dut) }
  line((0, 0), (1.18, 0), stroke: 0.6pt + mau.tim, mark: _trt)
  content((0.95, 0.15), text(fill: mau.tim, $r$))
  diem((0, 0))
  content((1.35, 0.35), text(fill: mau.xanh, $arrow(E)$))
  line((-0.12, 0.12), (-1.75, 1.75), stroke: 0.4pt + luma(40%))
  content((-1.75, 1.75), _nho[$E = 0$], anchor: "south-east", padding: 0.02); content((0, 2.25), _nho[$E = 0$])
})

// ---------------------------------------------------------------------------
// Bài 3.13: mặt phẳng vô hạn và điểm P (như hình gốc; a = √3 b đúng tỉ lệ ở hình giải).
// ---------------------------------------------------------------------------
#let _mat-phang-3-13(a, b, giai) = hinh({
  import draw: *
  let h = a + 0.75
  line((0, -h), (0, h), stroke: 1.1pt + mau.dam)
  if giai { line((0, -a), (0, a), stroke: 3pt + mau.cam) }
  for y in (a, -a) { line((-0.1, y), (0.1, y), stroke: 0.8pt) }
  content((-0.2, h - 0.1), text(fill: mau.dam, $sigma$), anchor: "east")
  line((0, 0), (b, 0), stroke: (dash: "dashed", thickness: 0.6pt))
  line((0, a), (b, 0), stroke: 0.7pt)
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.1)
  diem((b, 0), ten: $P$, vt: if giai { "south" } else { "east" })
  content((-0.2, a / 2), $a$, anchor: "east")
  content((b / 2, -0.2), $b$)
  content((b / 2 + 0.12, a / 2 + 0.12), if giai { $r = 2b$ } else { $r$ }, anchor: "west")
  let g = calc.atan2(b, a)
  goc((b, 0), if giai { 0.38 } else { 0.5 }, 180deg - g, 180deg)
  content((if giai { b - 0.52 } else { b - 0.68 }, 0.18), if giai { _nho[$60 degree$] } else { $theta.alt$ }, anchor: if giai { "east" } else { none })
  if giai { mt((b, 0), (b + 1.0, 0)); content((b + 0.9, 0.28), text(fill: mau.do, $arrow(E)_"đĩa"$)) }
})
#let ve-de-mat-phang-3-13 = _mat-phang-3-13(1.2, 1.9, false)
#let ve-giai-mat-phang-3-13 = _mat-phang-3-13(1.95, 1.126, true)

// ---------------------------------------------------------------------------
// Bài 3.15: điện tích điểm thả từ bề mặt quả cầu cách điện.
// ---------------------------------------------------------------------------
#let _cau-3-15(giai) = hinh({
  import draw: *
  circle((0, 0), radius: 1.1, fill: nen.cam, stroke: 0.9pt + mau.cam)
  line((0, 0), cuc(1.1, 130deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.62, 102deg), $R$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((-0.3, -0.65), text(fill: mau.cam, $rho$))
  if giai {
    line((1.4, 0), (4.0, 0), stroke: dut)
    mt((1.38, 0), (2.2, 0))
    content((1.9, 0.28), text(fill: mau.do, $arrow(F)$))
    content((1.65, -0.35), _nho[$V(R)$])
    circle((3.4, 0), radius: 0.13, fill: white, stroke: (paint: mau.do, dash: "dashed", thickness: 0.6pt))
    content((3.5, -0.35), _nho[$r -> infinity$, $V = 0$])
  }
  dt((1.24, 0), r: 0.13)
  nhan((1.24, 0.13), $q$, vt: "north", r: 0.06)
})
#let ve-de-cau-3-15 = _cau-3-15(false)
#let ve-giai-cau-3-15 = _cau-3-15(true)
