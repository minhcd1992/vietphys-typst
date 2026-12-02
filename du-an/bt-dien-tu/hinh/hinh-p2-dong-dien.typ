// Hình CeTZ cho Phần 2: Dòng điện không đổi. Sơ đồ dựng lại đúng cấu trúc và cực nguồn của hình gốc.
// Quy ước: vạch dài, mảnh của nguồn là cực dương (có ghi thêm dấu + và −).
#import "cong-cu.typ": *
#import "../../../components/drawing/circuit.typ": element

#let _day = 0.8pt
#let _xam = luma(72%)
#let _nut(p, ten: none, vt: "south") = diem(p, ten: ten, vt: vt, r: 0.05)
// Nguồn điện từ a (cực dương) đến b (cực âm), có ghi dấu cực.
#let _nguon(a, b, ten: none, ben: 1, dau: true) = {
  element(a, b, kind: "battery", label: ten, side: ben)
  if dau {
    let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    let l = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
    let u = ((b.at(0) - a.at(0)) / l, (b.at(1) - a.at(1)) / l)
    let v = (-u.at(1) * ben, u.at(0) * ben)
    let o(t) = (m.at(0) + u.at(0) * t - v.at(0) * 0.3, m.at(1) + u.at(1) * t - v.at(1) * 0.3)
    draw.content(o(-0.25), text(size: 6.5pt, fill: mau.do, $+$))
    draw.content(o(0.25), text(size: 6.5pt, fill: mau.xanh, $-$))
  }
}

// ---------------------------------------------------------------------------
// Bài 2.3: mạch cầu R1–R3 / R2–R4, ampe kế (hoặc vôn kế) nối M với N.
// ---------------------------------------------------------------------------
#let _mach-2-3(che-do) = hinh({
  import draw: *
  let (A, B, M, N) = ((0.8, 1), (5.8, 1), (3.3, 2), (3.3, 0))
  line(A, (0, 1), (0, 3.3), stroke: _day)
  line(B, (6.6, 1), (6.6, 3.3), stroke: _day)
  _nguon((0, 3.3), (6.6, 3.3), ten: $xi, r$)
  line((0.8, 0), (0.8, 2), stroke: _day)
  line((5.8, 0), (5.8, 2), stroke: _day)
  element((0.8, 2), M, label: $R_1$)
  element(M, (5.8, 2), label: $R_3$)
  element((0.8, 0), N, label: $R_2$)
  element(N, (5.8, 0), label: $R_4$)
  element(N, M, kind: "meter", symbol: if che-do == "von" { [V] } else { [A] })
  _nut(A, ten: $A$, vt: "south-west")
  _nut(B, ten: $B$, vt: "south-east")
  _nut(M, ten: $M$, vt: "north")
  _nut(N, ten: $N$, vt: "south")
  if che-do == "ampe" {
    chieu((0, 2.3), -90deg, ten: $I$, vt: "west")
    chieu((6.6, 2.3), 90deg, ten: $I$, vt: "east")
    chieu((1.3, 2), 0deg, ten: $I_1$, vt: "south")
    chieu((5.25, 2), 0deg, ten: $I_3$, vt: "south")
    chieu((1.3, 0), 0deg, ten: $I_2$, vt: "south")
    chieu((5.25, 0), 0deg, ten: $I_4$, vt: "south")
    chieu((3.3, 1.58), 90deg, ten: $I_A$, vt: "east", c: mau.tim)
  } else if che-do == "von" {
    chieu((0, 2.3), -90deg, ten: $I$, vt: "west")
    chieu((6.6, 2.3), 90deg, ten: $I$, vt: "east")
    chieu((1.3, 2), 0deg, ten: $I_(13)$, vt: "south")
    chieu((5.25, 2), 0deg, ten: $I_(13)$, vt: "south")
    chieu((1.3, 0), 0deg, ten: $I_(24)$, vt: "south")
    chieu((5.25, 0), 0deg, ten: $I_(24)$, vt: "south")
    content((3.55, 0.55), text(fill: mau.do, size: 7pt, $+$))
    content((3.55, 1.45), text(fill: mau.xanh, size: 7pt, $-$))
  }
})
#let ve-de-mach-2-3 = _mach-2-3("de")
#let ve-giai-ampe-2-3 = _mach-2-3("ampe")
#let ve-giai-von-2-3 = _mach-2-3("von")
// Mạch tương đương khi M và N chập nhau: (R1 // R2) nối tiếp (R3 // R4).
#let ve-giai-tuong-duong-2-3 = hinh({
  import draw: *
  let khoi(x0, x1, tren, duoi) = {
    line((x0, 0), (x0, 1.1), stroke: _day)
    line((x1, 0), (x1, 1.1), stroke: _day)
    element((x0, 1.1), (x1, 1.1), label: tren)
    element((x0, 0), (x1, 0), label: duoi, side: -1)
  }
  khoi(0.7, 2.5, $R_1$, $R_2$)
  khoi(3.9, 5.7, $R_3$, $R_4$)
  line((0, 0.55), (0.7, 0.55), stroke: _day)
  line((2.5, 0.55), (3.9, 0.55), stroke: _day)
  line((5.7, 0.55), (6.4, 0.55), stroke: _day)
  _nut((0, 0.55), ten: $A$, vt: "north")
  _nut((3.2, 0.55), ten: $M equiv N$, vt: "north")
  _nut((6.4, 0.55), ten: $B$, vt: "north")
  chieu((0.38, 0.55), 0deg, ten: $I$, vt: "south")
})

// ---------------------------------------------------------------------------
// Bài 2.4: hai mạch (a), (b). tt = 0: như đề; 1: K1 đóng, K2 mở; 2: K1 mở, K2 đóng.
// Phần mạch không có dòng điện được vẽ nhạt.
// ---------------------------------------------------------------------------
#let _khoa(a, b, dong, ten, ben: 1, net: 0.8pt) = {
  element(a, b, kind: if dong { "switch-closed" } else { "switch" }, stroke: net)
  // Nhãn đặt cách xa cần gạt của khóa mở.
  let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  let l = calc.sqrt(calc.pow(b.at(0) - a.at(0), 2) + calc.pow(b.at(1) - a.at(1), 2))
  let v = (-(b.at(1) - a.at(1)) / l * ben, (b.at(0) - a.at(0)) / l * ben)
  let k = if ben == 1 { 0.55 } else { 0.4 }
  draw.content((m.at(0) + v.at(0) * k, m.at(1) + v.at(1) * k), ten)
}
#let _ve-2-4(kieu, tt, dx, chu-thich) = {
  import draw: *
  let p(x, y) = (x + dx, y)
  let (W, H, yc) = (4.6, 3.1, 2.2)
  let net(tat) = if tat { 0.8pt + _xam } else { 0.8pt + black }
  let chu(tat, b) = if tat { text(fill: _xam, b) } else { b }
  let k1-tat = tt == 2
  // Khung ngoài, nhánh K1 và điện trở R.
  line(p(0, H), p(0, yc), stroke: net(k1-tat))
  line(p(W, H), p(W, yc), stroke: net(k1-tat))
  _khoa(p(0, H), p(W, H), tt == 1, chu(k1-tat, $K_1$), net: net(k1-tat))
  element(p(W, yc), p(W, 0), label: $R$)
  line(p(0, 0), p(W, 0), stroke: _day)
  if kieu == "a" {
    // Cực U ở trên, ampe kế phía dưới.
    line(p(0, yc), p(0, 1.95), stroke: _day)
    element(p(0, 1.35), p(0, 0), kind: "meter", symbol: [A])
    for y in (1.95, 1.35) { circle(p(0, y), radius: 0.055, fill: black) }
    content(p(-0.3, 1.65), $U$)
    let tat = tt == 1
    element(p(0, yc), p(2.3, yc), label: chu(tat, $r$), stroke: net(tat))
    element(p(2.3, yc), p(W, yc), label: chu(tat, $r$), stroke: net(tat))
    element(p(2.3, yc), p(2.3, 1.1), label: chu(tat, $r$), stroke: net(tat))
    _khoa(p(2.3, 1.1), p(2.3, 0), tt == 2, chu(tat, $K_2$), ben: -1, net: net(tat))
    for q in (p(0, yc), p(W, yc), p(2.3, 0)) { _nut(q) }
    circle(p(2.3, yc), radius: 0.05, fill: if tat { _xam } else { black }, stroke: none)
  } else {
    // Ampe kế ở trên, cực U phía dưới.
    element(p(0, yc), p(0, 1.15), kind: "meter", symbol: [A])
    line(p(0, 0.5), p(0, 0), stroke: _day)
    for y in (1.15, 0.5) { circle(p(0, y), radius: 0.055, fill: black) }
    content(p(-0.3, 0.82), $U$)
    let tat = tt == 1
    line(p(0, yc), p(1.1, yc), stroke: _day)
    line(p(3.5, yc), p(W, yc), stroke: _day)
    element(p(1.1, yc), p(3.5, yc), label: chu(tat, $r$), stroke: net(tat))
    element(p(1.1, yc), p(1.1, 1.0), label: chu(tat, $r$), stroke: net(tat))
    element(p(3.5, yc), p(3.5, 1.0), label: chu(tat, $r$), side: -1, stroke: net(tat))
    line(p(1.1, 1.0), p(3.5, 1.0), stroke: net(tat))
    _khoa(p(2.3, 1.0), p(2.3, 0), tt == 2, chu(tat, $K_2$), ben: -1, net: net(tat))
    for q in (p(0, yc), p(W, yc), p(1.1, yc), p(3.5, yc), p(2.3, 0)) { _nut(q) }
    circle(p(2.3, 1.0), radius: 0.05, fill: if tat { _xam } else { black }, stroke: none)
    if tt != 0 {
      content(p(0.55, yc + 0.22), text(fill: mau.tim, size: 7pt, $P$))
      content(p(4.05, yc + 0.22), text(fill: mau.tim, size: 7pt, $Q$))
    }
  }
  content(p(W / 2, -0.5), text(size: 7.5pt, chu-thich))
}
#let ve-de-mach-2-4 = hinh({
  _ve-2-4("a", 0, 0, [(a)])
  _ve-2-4("b", 0, 6.2, [(b)])
})
#let ve-giai-mach-2-4(kieu) = hinh({
  _ve-2-4(kieu, 1, 0, [$K_1$ đóng, $K_2$ mở])
  _ve-2-4(kieu, 2, 6.2, [$K_1$ mở, $K_2$ đóng])
})

// ---------------------------------------------------------------------------
// Bài 2.5: hai nguồn nối tiếp, R1, đèn Đ nối tiếp R2, song song với R3 nối tiếp biến trở R4.
// ---------------------------------------------------------------------------
#let _mach-2-5(giai) = hinh({
  import draw: *
  let (xl, xr, yt, yv, yn) = (0, 6.8, 4.1, 2.25, 0.9)
  element((1.9, yt), (xl, yt), kind: "meter", symbol: [A])
  _nguon((1.9, yt), (3.6, yt), ten: $xi_1, r_1$)
  _nguon((3.6, yt), (5.5, yt), ten: $xi_2, r_2$)
  line((5.5, yt), (xr, yt), (xr, yn), (5.9, yn), stroke: _day)
  element((xl, yt), (xl, yv), label: $R_1$)
  line((xl, yv), (xl, yn), (0.9, yn), stroke: _day)
  element((xl, yv), (xr, yv), kind: "meter", symbol: [V])
  line((0.9, 0.3), (0.9, 1.5), stroke: _day)
  line((5.9, 0.3), (5.9, 1.5), stroke: _day)
  element((0.9, 1.5), (3.4, 1.5), kind: "lamp", label: [Đ])
  element((3.4, 1.5), (5.9, 1.5), label: $R_2$)
  element((0.9, 0.3), (3.4, 0.3), label: $R_3$, side: -1)
  element((3.4, 0.3), (5.9, 0.3), kind: "rheostat")
  content((4.65, -0.22), $R_4$)
  _nut((xl, yv), ten: $A$, vt: "west")
  _nut((xr, yv), ten: $B$, vt: "east")
  _nut((3.4, 1.5), ten: $M$, vt: "south")
  _nut((3.4, 0.3), ten: $N$, vt: "south")
  if giai {
    chieu((xl, 1.55), -90deg, ten: $I$, vt: "west")
    chieu((xr, 3.2), 90deg, ten: $I$, vt: "east")
    chieu((1.35, 1.5), 0deg, ten: $I_Đ$, vt: "south")
    chieu((1.35, 0.3), 0deg, ten: $I_(34)$, vt: "north")
    chieu((5.4, 1.5), 0deg)
    chieu((5.4, 0.3), 0deg)
  }
})
#let ve-de-mach-2-5 = _mach-2-5(false)
#let ve-giai-mach-2-5 = _mach-2-5(true)

// ---------------------------------------------------------------------------
// Bài 2.8 và 2.9: các nhánh chứa nguồn mắc song song giữa A và B.
// ---------------------------------------------------------------------------
// nhanh: mảng (y, chỉ số, cực dương ở phía A?).
#let _nhanh-nguon(y, i, duong-o-a, ten-nguon: auto) = {
  let ten = if ten-nguon == auto { $E_#i, r_#i$ } else { ten-nguon }
  if duong-o-a { _nguon((0, y), (2.7, y), ten: ten) } else { _nguon((2.7, y), (0, y), ten: ten, ben: -1) }
  element((2.7, y), (6, y), label: $R_#i$)
}
#let _khung-ab(y0, y1) = {
  draw.line((0, y0), (0, y1), stroke: _day)
  draw.line((6, y0), (6, y1), stroke: _day)
  _nut((0, 1.6), ten: $A$, vt: "west")
  _nut((6, 1.6), ten: $B$, vt: "east")
}
#let _mach-2-8(giai) = hinh({
  import draw: *
  _khung-ab(0, 3.2)
  _nhanh-nguon(3.2, 1, true)
  _nhanh-nguon(1.6, 2, false)
  _nhanh-nguon(0, 3, true)
  if giai {
    chieu((3.35, 3.2), 180deg, ten: $I_1$, vt: "south")
    chieu((3.35, 1.6), 0deg, ten: $I_2$, vt: "south")
    chieu((3.35, 0), 180deg, ten: $I_3$, vt: "south")
    content((5.35, 2.85), text(fill: mau.do, size: 7pt, $10\/3 thin "A"$))
    content((5.35, 1.25), text(fill: mau.do, size: 7pt, $11\/3 thin "A"$))
    content((5.35, -0.35), text(fill: mau.do, size: 7pt, $1\/3 thin "A"$))
  }
})
#let ve-de-mach-2-8 = _mach-2-8(false)
#let ve-giai-mach-2-8 = _mach-2-8(true)

#let _mach-2-9(giai) = hinh({
  import draw: *
  _khung-ab(0, 3.2)
  _nhanh-nguon(3.2, 1, true)
  _nhanh-nguon(0, 2, false)
  element((0, 1.6), (6, 1.6), kind: "rheostat")
  content((3.0, 2.0), $R$)
  if giai {
    chieu((3.35, 3.2), 180deg, ten: $I_1$, vt: "south")
    chieu((3.35, 0), 0deg, ten: $I_2$, vt: "south")
    chieu((1.6, 1.6), 0deg, ten: $I_R$, vt: "south")
  }
})
#let ve-de-mach-2-9 = _mach-2-9(false)
#let ve-giai-mach-2-9 = _mach-2-9(true)
// Nguồn tương đương nhìn từ hai đầu A, B.
#let ve-giai-nguon-td-2-9 = hinh({
  import draw: *
  _nguon((0, 2), (1.9, 2), ten: $E_"tđ" = 4 thin "V"$)
  element((1.9, 2), (4, 2), label: $r_"tđ" = 2 thin "Ω"$)
  line((0, 2), (0, 0), stroke: _day)
  line((4, 2), (4, 0), stroke: _day)
  element((0, 0), (4, 0), kind: "rheostat")
  content((2.0, -0.5), $R$)
  _nut((0, 1), ten: $A$, vt: "west")
  _nut((4, 1), ten: $B$, vt: "east")
  chieu((0.9, 0), 0deg, ten: $I_R$, vt: "north")
})
// Đồ thị công suất P(R) = 16R/(R + 2)².
#let ve-giai-do-thi-2-9 = hinh({
  import draw: *
  let (sx, sy) = (0.4, 1.0)
  truc(x: (0, 5.6), y: (0, 2.7), nx: [$R$ (Ω)], ny: [$P$ (W)])
  line(..ham(x => 16 * x / calc.pow(x + 2, 2) * sy, 0, 13, n: 80).map(((x, y)) => (x * sx, y)), stroke: 1.3pt + mau.do)
  line((2 * sx, 0), (2 * sx, 2 * sy), (0, 2 * sy), stroke: dut)
  diem((2 * sx, 2 * sy))
  for x in (2, 4, 6, 8, 10, 12) {
    line((x * sx, 0), (x * sx, -0.07), stroke: 0.5pt)
    nhan((x * sx, -0.05), text(size: 7pt, str(x)))
  }
  for y in (1, 2) {
    line((0, y * sy), (-0.07, y * sy), stroke: 0.5pt)
    nhan((-0.05, y * sy), text(size: 7pt, str(y)), vt: "west")
  }
  nhan((0, 0), text(size: 7pt)[0], vt: "south-west", r: 0.05)
  content((2 * sx + 0.15, 2 * sy + 0.25), text(fill: mau.do, size: 7pt, $P_max = 2 thin "W"$), anchor: "west")
})

// ---------------------------------------------------------------------------
// Bài 2.11: ba tụ C1, C2, C3 và hai điện trở R1, R2.
// ---------------------------------------------------------------------------
#let _mach-2-11(giai) = hinh({
  import draw: *
  let (yt, ym, yb) = (3.3, 1.7, 0.3)
  line((0, yt), (0, yb), stroke: _day)
  line((6, yt), (6, yb), stroke: _day)
  element((0, yt), (3, yt), kind: "capacitor", label: $C_1$)
  element((3, yt), (6, yt), kind: "capacitor", label: $C_2$)
  element((3, yt), (3, ym), kind: "capacitor", label: $C_3$)
  element((0, ym), (3, ym), label: $R_1$)
  element((3, ym), (6, ym), label: $R_2$)
  _nguon((0, yb), (6, yb), ten: $xi, r$)
  _nut((0, ym)); _nut((6, ym)); _nut((3, yt)); _nut((3, ym))
  if giai {
    let tim(b) = text(fill: mau.tim, size: 7pt, b)
    nhan((0, ym), [$A$ #tim[(2 V)]], vt: "west", r: 0.12)
    nhan((6, ym), [$B$ #tim[(0 V)]], vt: "east", r: 0.12)
    nhan((3, yt), [$N$ #tim[(0.75 V)]], vt: "north", r: 0.12)
    nhan((3, ym), [$M$ #tim[(0.5 V)]], vt: "south", r: 0.12)
    chieu((0.6, ym), 0deg, ten: $I$, vt: "south")
    chieu((5.4, ym), 0deg, ten: $I$, vt: "south")
    let dau(p, d) = content(p, text(fill: if d == "+" { mau.do } else { mau.xanh }, size: 7pt, weight: "bold", if d == "+" { $+$ } else { $-$ }))
    dau((1.27, yt - 0.38), "+"); dau((1.73, yt - 0.38), "-")
    dau((4.27, yt - 0.38), "+"); dau((4.73, yt - 0.38), "-")
    dau((2.62, (yt + ym) / 2 + 0.2), "+"); dau((2.62, (yt + ym) / 2 - 0.2), "-")
  }
})
#let ve-de-mach-2-11 = _mach-2-11(false)
#let ve-giai-mach-2-11 = _mach-2-11(true)
