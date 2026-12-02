// Hình CeTZ cho Phần 1, mục 2: Điện thế.
// Quy ước tên: ve-de-… (hình đề), ve-giai-… (hình lời giải); bề ngang tối đa khoảng 6,4 cm.
#import "cong-cu.typ": *

#let _cham = (dash: "dotted", thickness: 0.7pt)
#let _tim-dut = (paint: mau.tim, dash: "dashed", thickness: 0.7pt)
#let _tr = (end: "stealth", fill: black, scale: 0.45)
#let _trt = (end: "stealth", fill: mau.tim, scale: 0.45)
#let _xam = luma(62%)
#let _nho(body, c: black) = text(size: 7pt, fill: c, body)
#let _nen(body) = box(fill: white, inset: 1pt, body)
#let _dau(p, d, c, size: 7pt) = draw.content(p, text(fill: c, size: size, weight: "bold", d))

// Đoạn có mũi tên đặt ở giữa, dùng chỉ chiều đi trên đường.
#let _giua(a, b, c: black, w: 0.9pt, t: 0.55) = {
  let m = (a.at(0) + t * (b.at(0) - a.at(0)), a.at(1) + t * (b.at(1) - a.at(1)))
  draw.line(a, b, stroke: w + c)
  draw.line(a, m, stroke: w + c, mark: (end: "stealth", fill: c, scale: 0.5))
}

// Các đường sức nằm ngang hướng sang phải, nhãn E đặt sau đầu mũi tên trên cùng.
#let _truong-ngang(x0, x1, ys) = {
  for y in ys { mt((x0, y), (x1, y), c: _xam, w: 0.6pt) }
  draw.content((x1 + 0.08, ys.last()), text(fill: luma(40%), $arrow(E)$), anchor: "west")
}

// Phép chiếu trực giao không gian: x hướng ra trước–trái, y sang phải, z lên trên (tam diện thuận).
#let _nghieng = 0.42
#let _p3(x, y, z) = {
  let f = 25deg
  (-x * calc.sin(f) + y * calc.cos(f), -_nghieng * (x * calc.cos(f) + y * calc.sin(f)) + 0.9075 * z)
}
// Cung tròn bán kính r trong mặt phẳng xOy, góc từ a0 đến a1.
#let _cung3(r, a0, a1, n: 48) = range(n + 1).map(i => {
  let a = a0 + (a1 - a0) * i / n
  _p3(r * calc.cos(a), r * calc.sin(a), 0)
})
#let _truc3(lx, ly, lz) = {
  for (p, t, vt) in ((_p3(lx, 0, 0), $x$, "south-west"), (_p3(0, ly, 0), $y$, "east"), (_p3(0, 0, lz), $z$, "north")) {
    draw.line((0, 0), p, stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
    nhan(p, t, vt: vt, r: 0.05)
  }
}

// ---------------------------------------------------------------------------
// Bài 2.1: màng tế bào, ion Na+ đi từ mặt trong ra mặt ngoài.
// ---------------------------------------------------------------------------
#let _mang-2-1(h, ve-ve) = hinh({
  import draw: *
  let w = 2.0
  rect((-w, -h), (w, h), fill: nen.vang, stroke: none)
  line((-w, h), (w, h), stroke: 0.8pt + mau.vang)
  line((-w, -h), (w, -h), stroke: 0.8pt + mau.vang)
  for i in range(9) {
    let x = -w + 0.22 + i * 0.445
    if calc.abs(x) > 0.25 {
      _dau((x, h + 0.14), $+$, mau.do)
      _dau((x, -h - 0.14), $-$, mau.xanh)
    }
  }
  ve-ve(w, h)
})
#let _ion(p, mo: false) = {
  draw.circle(p, radius: 0.25, fill: if mo { white } else { nen.do }, stroke: (paint: mau.do, thickness: 0.8pt, dash: if mo { "dashed" } else { none }))
  draw.content(p, text(size: 6.5pt, $"Na"^+$))
}
#let ve-de-mang-te-bao-2-1 = _mang-2-1(0.35, (w, h) => {
  import draw: *
  content((-w, h + 0.8), _nho(c: mau.do)[Ngoài ($V_2$)], anchor: "west")
  content((-w, -h - 0.8), _nho(c: mau.xanh)[Trong ($V_1$)], anchor: "west")
  content((-1.1, 0), _nho[màng tế bào])
  line((0, -0.88), (0, 0.86), stroke: (paint: mau.luc, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: mau.luc, scale: 0.55))
  _ion((0, -1.15))
  _ion((0, 1.15), mo: true)
  content((w + 0.12, 0), _nho[$V_2 - V_1$ \ $= 90 thin "mV"$], anchor: "west")
})
#let ve-giai-mang-te-bao-2-1 = _mang-2-1(1.0, (w, h) => {
  import draw: *
  for x in (-1.6, -0.9, 0.9, 1.6) { mt((x, h - 0.05), (x, -h + 0.05), c: _xam, w: 0.6pt) }
  content((1.25, 0), text(fill: luma(35%), $arrow(E)$))
  mt((0, 0.25), (0, 0.9))
  content((0.12, 0.6), text(fill: mau.do, $arrow(F)_"ng"$), anchor: "west")
  mt((0, -0.25), (0, -0.9), c: mau.xanh)
  content((0.12, -0.62), text(fill: mau.xanh, $arrow(F)_"đ"$), anchor: "west")
  _ion((0, 0))
  content((0, h + 0.42), _nho(c: mau.do)[mặt ngoài, điện thế cao $V_2$])
  content((0, -h - 0.42), _nho(c: mau.xanh)[mặt trong, điện thế thấp $V_1$])
})

// ---------------------------------------------------------------------------
// Bài 2.2: điện tích q > 0 dời từ A đến B cùng chiều E (như hình gốc).
// ---------------------------------------------------------------------------
#let ve-de-dien-tich-d-2-2 = hinh({
  import draw: *
  mt((-1.5, 0.85), (1.6, 0.85), c: mau.cam, w: 1.6pt)
  content((0.05, 1.12), text(fill: mau.cam, $arrow(E)$))
  dt((-1.5, 0), r: 0.17)
  circle((1.5, 0), radius: 0.17, fill: white, stroke: (paint: mau.do, thickness: 0.7pt, dash: "dashed"))
  _dau((1.5, 0), $+$, mau.do)
  nhan((-1.5, 0.17), $A$, vt: "north"); nhan((1.5, 0.17), $B$, vt: "north")
  nhan((-1.67, 0), $q$, vt: "west")
  kc((-1.5, -0.2), (1.5, -0.2), $d = 0.180 thin "m"$, d: -0.3)
})
#let ve-giai-dien-tich-d-2-2 = hinh({
  import draw: *
  _truong-ngang(-2.0, 2.0, (-0.75, 0.75))
  for (x, t) in ((-1.3, $V_A$), (1.2, $V_B$)) {
    line((x, -1.0), (x, 1.05), stroke: _tim-dut)
    nhan((x, 1.05), text(fill: mau.tim, t), vt: "north", r: 0.05)
  }
  line((-1.3, 0), (1.2, 0), stroke: _cham)
  diem((-1.3, 0), ten: $A$, vt: "west"); diem((1.2, 0), ten: $B$, vt: "east")
  mt((-0.5, 0), (0.45, 0), w: 1.3pt)
  content((0.1, 0.3), text(fill: mau.do, $arrow(F) = q arrow(E)$))
  dt((-0.55, 0), r: 0.14)
  content((0, -1.25), $V_A > V_B$)
})

// ---------------------------------------------------------------------------
// Bài 2.3: electron bay cùng chiều đường sức, bị hãm.
// ---------------------------------------------------------------------------
#let ve-de-electron-ham-2-3 = hinh({
  import draw: *
  _truong-ngang(-1.9, 1.9, (-0.6, 0.6))
  mt((-1.07, 0), (0, 0), c: mau.luc)
  content((-0.35, 0.27), text(fill: mau.luc, $arrow(v)_0$))
  dt((-1.2, 0), dau: "-", r: 0.14)
  nhan((-1.34, 0), $-e$, vt: "west", r: 0.06)
})
#let ve-giai-electron-ham-2-3 = hinh({
  import draw: *
  _truong-ngang(-2.0, 2.0, (-1.0, 0.85))
  line((-1.0, 0), (1.5, 0), stroke: _cham)
  mt((-0.86, 0), (0.1, 0), c: mau.luc)
  content((-0.2, 0.28), text(fill: mau.luc, $arrow(v)_0$))
  mt((-1.14, 0), (-1.95, 0))
  content((-1.6, 0.28), text(fill: mau.do, $arrow(F)$))
  dt((-1.0, 0), dau: "-", r: 0.14)
  circle((1.5, 0), radius: 0.14, fill: white, stroke: (paint: mau.xanh, dash: "dashed", thickness: 0.6pt))
  nhan((1.5, 0.14), $v = 0$, vt: "north")
  kc((-1.0, -0.15), (1.5, -0.15), $s$, d: -0.32)
})

// ---------------------------------------------------------------------------
// Bài 2.4: tam giác ABC vuông tại A, E song song BA, chiều từ B tới A (BA = 1,5 đơn vị hình).
// ---------------------------------------------------------------------------
#let _tam-giac-2-4(ve-ve, ys: (-0.55, 1.45, 2.95), xe: 2.9) = hinh({
  import draw: *
  let (B, A, C) = ((0, 0), (1.5, 0), (1.5, 2.598))
  _truong-ngang(-0.5, xe, ys)
  line(B, A, C, close: true, stroke: 0.9pt)
  line((1.34, 0), (1.34, 0.16), (1.5, 0.16), stroke: 0.5pt)
  goc(B, 0.4, 0deg, 60deg, ten: $60 degree$, rt: 0.27)
  content((0.55, 1.12), $6 thin "cm"$, anchor: "east")
  diem(B, ten: $B$, vt: "west")
  ve-ve(A, C)
})
#let ve-de-tam-giac-abc-2-4 = _tam-giac-2-4((A, C) => {
  diem(A, ten: $A$, vt: "south")
  diem(C, ten: $C$, vt: "east")
})
// Câu a: AC nằm trên mặt đẳng thế, hình chiếu của BC lên phương E là BA.
#let ve-giai-dang-the-2-4 = _tam-giac-2-4((A, C) => {
  draw.line((1.5, -0.95), (1.5, 3.3), stroke: _tim-dut)
  diem(A, ten: $A$, vt: "south-east")
  diem(C, ten: $C$, vt: "east")
  draw.content((1.5, 3.36), _nho(c: mau.tim)[mặt đẳng thế $V_A = V_C$], anchor: "south")
  kc((0, -0.2), (1.5, -0.2), $3 thin "cm"$, d: -0.35)
  draw.content((1.62, 0.8), _nho[$3 sqrt(3) thin "cm"$], anchor: "west")
}, ys: (1.45, 2.95))
// Câu b: tổng hợp điện trường tại A, độ dài vector đúng tỉ lệ 4000 : 2997.
#let ve-giai-tam-giac-abc-2-4 = _tam-giac-2-4((A, C) => {
  import draw: *
  dt(C, r: 0.14, ten: $q$, vt: "east")
  content((1.3, 2.68), $C$, anchor: "east")
  let (e, eq) = (1.5, -1.5 * 2997 / 4000)
  let (x, y) = (A.at(0) + e, eq)
  line((x, 0), (x, y), (A.at(0), y), stroke: dut)
  mt(A, (x, 0))
  content((x + 0.06, 0.05), text(fill: mau.do, $arrow(E)$), anchor: "west")
  mt(A, (A.at(0), y), c: mau.xanh)
  content((A.at(0) - 0.08, y + 0.15), text(fill: mau.xanh, $arrow(E)_q$), anchor: "east")
  mt(A, (x, y), c: mau.tim, w: 1.5pt)
  content((x + 0.06, y - 0.02), text(fill: mau.tim, $arrow(E)_A$), anchor: "west")
  goc(A, 0.55, -36.84deg, 0deg)
  content((A.at(0) + 0.74, -0.24), $beta$)
  diem(A)
  nhan((1.46, 0), $A$, vt: "south-west", r: 0.09)
}, ys: (1.45, 2.95))

// ---------------------------------------------------------------------------
// Bài 2.5: hạt dương tăng tốc từ bản dương sang bản âm.
// ---------------------------------------------------------------------------
#let _hai-ban-2-5(ve-ve) = hinh({
  import draw: *
  ban((-0.18, -1.1), (0, 1.1), "+", n: 5)
  ban((2.6, -1.1), (2.78, 1.1), "-", n: 5)
  for y in (-0.75, 0.75) { mt((0, y), (2.6, y), c: _xam, w: 0.6pt) }
  content((1.3, 0.98), text(fill: luma(40%), $arrow(E)$))
  kc((0, -1.1), (2.6, -1.1), $d = 2 thin "cm"$, d: -0.25)
  ve-ve()
})
#let ve-de-hai-ban-tang-toc-2-5 = _hai-ban-2-5(() => {
  dt((0.16, 0), r: 0.14)
  draw.content((0.42, 0), $q, m, thin v_0 = 0$, anchor: "west")
})
#let ve-giai-hai-ban-tang-toc-2-5 = _hai-ban-2-5(() => {
  import draw: *
  line((0.3, 0), (2.45, 0), stroke: _cham)
  mt((0.3, 0), (1.15, 0), w: 1.3pt)
  content((0.8, 0.3), text(fill: mau.do, $arrow(F) = q arrow(E)$))
  dt((0.16, 0), r: 0.14)
  circle((2.45, 0), radius: 0.14, fill: white, stroke: (paint: mau.do, dash: "dashed", thickness: 0.6pt))
  mt((1.55, -0.3), (2.4, -0.3), c: mau.luc)
  content((1.38, -0.3), text(fill: mau.luc, $arrow(v)$))
})

// ---------------------------------------------------------------------------
// Bài 2.6: hạt alpha bay thẳng vào hạt nhân vàng (như hình gốc).
// ---------------------------------------------------------------------------
#let _alpha(p, mo: false) = {
  draw.circle(p, radius: 0.24, fill: if mo { rgb("#fff1f1") } else { nen.do }, stroke: 0.8pt + mau.do)
  for dx in (-0.1, 0.1) { _dau((p.at(0) + dx, p.at(1)), $+$, mau.do) }
}
#let _vang(p) = {
  draw.circle(p, radius: 0.6, fill: nen.do, stroke: 0.8pt + mau.do)
  _dau(p, $+$, mau.do)
  for i in range(6) { _dau(cuc(0.38, 30deg + i * 60deg, o: p), $+$, mau.do) }
}
#let ve-de-rutherford-2-6 = hinh({
  import draw: *
  line((0.95, 0), (1.94, 0), stroke: (dash: "dashed", thickness: 0.6pt))
  line((2.2, -0.26), (2.2, -0.42), (0.75, -0.42), stroke: (dash: "dashed", thickness: 0.6pt))
  line((0.9, -0.42), (0.75, -0.42), stroke: 0.6pt, mark: _tr)
  _alpha((0, 0)); _alpha((2.2, 0), mo: true); _vang((4.3, 0))
  mt((0.24, 0), (0.95, 0), w: 1.8pt)
  content((0.6, 0.25), text(fill: mau.do, $arrow(v)_0$))
  nhan((0, 0.24), $2e$, vt: "north"); nhan((2.2, 0.24), $v = 0$, vt: "north"); nhan((4.3, 0.6), $79e$, vt: "north")
  for (x, y) in ((2.2, -0.5), (4.3, -0.66)) { line((x, y), (x, -1.1), stroke: 0.4pt + luma(55%)) }
  kc((2.2, -0.95), (4.3, -0.95), $d$, d: 0)
})
#let ve-giai-rutherford-2-6 = hinh({
  import draw: *
  content((-0.35, 1.0), _nho[Đầu:], anchor: "east")
  _alpha((0, 1.0)); _vang((4.0, 1.0))
  mt((0.24, 1.0), (1.0, 1.0), c: mau.luc)
  content((0.65, 1.27), text(fill: mau.luc, $arrow(v)_0$))
  line((1.1, 1.0), (3.3, 1.0), stroke: dut)
  content((2.2, 1.18), _nho[$r -> infinity$])
  content((-0.35, -0.7), _nho[Cuối:], anchor: "east")
  _alpha((2.2, -0.7)); _vang((4.0, -0.7))
  mt((1.96, -0.7), (1.1, -0.7))
  content((1.35, -0.4), text(fill: mau.do, $arrow(F)$))
  nhan((2.2, -0.46), $v = 0$, vt: "north")
  for (x, y) in ((2.2, -1.0), (4.0, -1.35)) { line((x, y), (x, -1.75), stroke: 0.4pt + luma(55%)) }
  kc((2.2, -1.62), (4.0, -1.62), $d$, d: 0)
})

// ---------------------------------------------------------------------------
// Bài 2.7 và 2.16: vành tròn tích điện, điểm trên trục (dq ở phía sau–phải).
// ---------------------------------------------------------------------------
#let _vanh(R, z, ten-P: $P$, ten-R: $R$, ten-z: $z$, ten-r: none, dq: false, lam: none, lz: 2.7, yz: auto) = hinh({
  import draw: *
  _truc3(R + 0.9, R + 0.65, lz)
  line(.._cung3(R, 0deg, 360deg), close: true, stroke: 2.2pt + mau.cam)
  let P = _p3(0, 0, z)
  let g = 150deg
  let Q = _p3(R * calc.cos(g), R * calc.sin(g), 0)
  line((0, 0), Q, stroke: 0.6pt)
  content((Q.at(0) * 0.5 - 0.05, Q.at(1) * 0.5 + 0.17), ten-R)
  if dq {
    line(.._cung3(R, g - 5deg, g + 5deg, n: 6), stroke: 3.6pt + mau.do)
    content((Q.at(0) + 0.1, Q.at(1) + 0.14), text(fill: mau.do, $dif q$), anchor: "west")
    line(P, Q, stroke: 0.8pt + mau.do)
    content(((P.at(0) + Q.at(0)) / 2 + 0.1, (P.at(1) + Q.at(1)) / 2 + 0.1), text(fill: mau.do, ten-r), anchor: "west")
  }
  if lam != none { content((-R * 0.8 - 0.12, 0.62), text(fill: mau.cam, lam), anchor: "east") }
  diem(P, ten: ten-P, vt: "west")
  nhan((0, if yz == auto { P.at(1) / 2 + 0.12 } else { yz }), ten-z, vt: "west", r: 0.08)
  diem((0, 0))
  nhan((0, 0.02), $O$, vt: "north-west", r: 0.06)
})
#let ve-de-vanh-tron-2-7 = _vanh(1.5, 1.9, lam: $lambda$)
#let ve-giai-vanh-tron-2-7 = _vanh(1.5, 1.9, dq: true, ten-r: $r = sqrt(R^2 + z^2)$)
#let ve-de-vong-day-2-16 = _vanh(1.6, 1.2, ten-P: $M$, ten-R: $a$, ten-z: $h$, lam: $q$, lz: 2.0, yz: 0.86)
#let ve-giai-vong-day-2-16 = _vanh(1.6, 1.2, ten-P: $M$, ten-R: $a$, ten-z: $h$, dq: true, ten-r: $r = 5 thin "cm"$, lz: 2.0, yz: 0.86)

// ---------------------------------------------------------------------------
// Bài 2.8 và 2.17: đĩa (đủ hoặc một phần tư nằm giữa hai trục x, y).
// ---------------------------------------------------------------------------
#let _dia(a0, a1, vanh: false, z: 1.9) = hinh({
  import draw: *
  let R = 1.6
  let du = a1 - a0 >= 360deg
  let vien = _cung3(R, a0, a1)
  if not du { line(.._cung3(R, 0deg, 360deg), close: true, stroke: (paint: mau.xanh, dash: "dashed", thickness: 0.5pt)) }
  line(..if du { vien } else { ((0, 0),) + vien }, close: true, fill: nen.xanh, stroke: 0.9pt + mau.xanh)
  let P = _p3(0, 0, z)
  if vanh {
    let ngoai = _cung3(1.08, a0, a1)
    let trong = _cung3(0.88, a0, a1)
    if du {
      line(..ngoai, close: true, fill: nen.cam, stroke: 0.6pt + mau.cam)
      line(..trong, close: true, fill: nen.xanh, stroke: 0.6pt + mau.cam)
    } else {
      line(..ngoai, ..trong.rev(), close: true, fill: nen.cam, stroke: 0.6pt + mau.cam)
    }
  }
  _truc3(R + 0.85, R + 0.6, 2.75)
  if vanh {
    let g = if du { 150deg } else { 45deg }
    let Q = _p3(0.98 * calc.cos(g), 0.98 * calc.sin(g), 0)
    line((0, 0), Q, stroke: 0.6pt, mark: _tr)
    content(if du { (Q.at(0) * 0.5 - 0.05, Q.at(1) * 0.5 + 0.14) } else { (0.06, -0.3) }, $s$)
    line(P, Q, stroke: 0.8pt + mau.do)
    content(((P.at(0) + Q.at(0)) / 2 + 0.16, (P.at(1) + Q.at(1)) / 2 + 0.12), text(fill: mau.do, $r = sqrt(s^2 + z^2)$), anchor: "west")
    let V = _p3(0.98 * calc.cos(28deg), 0.98 * calc.sin(28deg), 0)
    line(V, (0.45, -1.15), stroke: 0.4pt + mau.cam)
    content((0.5, -1.18), _nho(c: mau.cam)[vành bán kính $s$, bề rộng $dif s$], anchor: "north")
  } else {
    let g = if du { 150deg } else { 45deg }
    let Q = _p3(R * calc.cos(g), R * calc.sin(g), 0)
    line((0, 0), Q, stroke: 0.6pt, mark: _tr)
    content(if du { (Q.at(0) * 0.6, Q.at(1) * 0.6 + 0.17) } else { (0.12, -0.42) }, $R$)
    content(if du { (-0.9, 0.02) } else { (0.85, -0.38) }, text(fill: mau.xanh, $sigma$))
  }
  diem(P, ten: $P$, vt: "west")
  nhan((0, P.at(1) / 2 + 0.1), $z$, vt: "west", r: 0.08)
  diem((0, 0))
  nhan((0, 0.02), $O$, vt: "north-west", r: 0.06)
})
#let ve-de-dia-tron-2-8 = _dia(0deg, 360deg)
#let ve-giai-dia-tron-2-8 = _dia(0deg, 360deg, vanh: true)
#let ve-de-phan-tu-dia-2-17 = _dia(0deg, 90deg)
#let ve-giai-phan-tu-dia-2-17 = _dia(0deg, 90deg, vanh: true)

// ---------------------------------------------------------------------------
// Bài 2.9: thanh trên trục z từ -d đến d; electron đi từ 4d về 3d (1 d = 0,75).
// ---------------------------------------------------------------------------
#let _thanh-2-9(ve-ve) = hinh({
  import draw: *
  let d = 0.75
  line((-1.25 * d - 0.2, 0), (4.75 * d + 0.3, 0), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan((4.75 * d + 0.3, 0), $z$, vt: "east", r: 0.05)
  rect((-d, -0.1), (d, 0.1), fill: nen.cam, stroke: 0.7pt + mau.cam)
  ve-ve(d)
})
#let ve-de-thanh-truc-z-2-9 = _thanh-2-9(d => {
  import draw: *
  for (x, t) in ((-1, $-d$), (0, $0$), (1, $d$), (3, $3d$), (4, $4d$)) {
    line((x * d, -0.1), (x * d, 0.1), stroke: 0.6pt)
    nhan((x * d, -0.12), t)
  }
  nhan((0, 0.1), text(fill: mau.cam, $Q > 0$), vt: "north")
  mt((4 * d, 0.62), (3 * d, 0.62), c: mau.luc, w: 0.9pt)
  dt((4 * d, 0), dau: "-", r: 0.12)
  nhan((4 * d, 0.12), text(fill: mau.xanh, $-e$), vt: "north", r: 0.06)
})
#let ve-giai-thanh-truc-z-2-9 = _thanh-2-9(d => {
  import draw: *
  rect((0.3, -0.12), (0.46, 0.12), fill: mau.cam, stroke: none)
  line((0.38, 0.12), (0.38, 0.55), stroke: 0.4pt + mau.cam)
  nhan((0.38, 0.55), text(fill: mau.cam, $dif q = lambda dif s$), vt: "north", r: 0.04)
  for (x, t) in ((-1, $-d$), (1, $d$)) { nhan((x * d, 0.1), t, vt: "north", r: 0.08) }
  diem((0, 0)); nhan((0, -0.1), $O$, r: 0.05)
  diem((3.2 * d, 0), ten: $P$, vt: "north")
  kc((0.38, -0.2), (3.2 * d, -0.2), $z - s$, d: -0.3)
  kc((0, -0.4), (3.2 * d, -0.4), $z$, d: -0.65)
})
// Câu b, c: electron bị thanh hút, đi từ 4d về 3d.
#let ve-giai-electron-2-9 = _thanh-2-9(d => {
  import draw: *
  for (x, t) in ((-1, $-d$), (1, $d$), (3, $3d$), (4, $4d$)) { nhan((x * d, -0.12), t) }
  for x in (-0.5, 0, 0.5) { _dau((x, 0), $+$, mau.do) }
  mt((4 * d - 0.12, 0), (3 * d + 0.16, 0))
  content((3.55 * d, 0.27), text(fill: mau.do, $arrow(F)$))
  dt((4 * d, 0), dau: "-", r: 0.12)
  circle((3 * d, 0), radius: 0.12, fill: white, stroke: (paint: mau.xanh, dash: "dashed", thickness: 0.7pt))
  mt((3 * d - 0.12, 0), (3 * d - 0.8, 0), c: mau.luc)
  content((3 * d - 0.55, 0.27), text(fill: mau.luc, $arrow(v)$))
})

// ---------------------------------------------------------------------------
// Bài 2.10: hạt nhân tách thành hai hạt con tiếp xúc nhau (bán kính đúng tỉ lệ 1 : 2^(-1/3)).
// ---------------------------------------------------------------------------
#let _cau(p, r, t) = {
  draw.circle(p, radius: r, fill: nen.do, stroke: 0.8pt + mau.do)
  draw.content(p, text(size: 7pt, t))
}
#let _R10 = 0.75
#let _r10 = _R10 * calc.pow(2, -1 / 3)
#let ve-de-phan-hach-u-2-10 = hinh({
  import draw: *
  _cau((0, 0), _R10, [])
  line((0, 0), cuc(_R10, 30deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.4, 65deg), $R$)
  diem((0, 0))
  content((-1.5, 0), _nho[Trước], anchor: "east")
  content((0.9, 0), $Q = +92e$, anchor: "west")
  line((0, -0.85), (0, -1.35), stroke: 1.4pt + luma(45%), mark: (end: "stealth", fill: luma(45%), scale: 0.6))
  _cau((-_r10, -2.05), _r10, $+46e$)
  _cau((_r10, -2.05), _r10, $+46e$)
  content((-1.5, -2.05), _nho[Sau], anchor: "east")
})
#let ve-giai-phan-hach-u-2-10 = hinh({
  import draw: *
  let r = 0.55
  content((-2.3, 1.0), _nho[Đầu:], anchor: "east")
  _cau((-r, 1.0), r, []); _cau((r, 1.0), r, [])
  content((-r, 1.22), _nho($46e$)); content((r, 1.22), _nho($46e$))
  for x in (-r, r) { diem((x, 1.0)); line((x, 0.92), (x, 0.15), stroke: 0.4pt + luma(55%)) }
  kc((-r, 0.27), (r, 0.27), $2r$, d: 0)
  mt((-2 * r, 1.0), (-2 * r - 0.6, 1.0)); mt((2 * r, 1.0), (2 * r + 0.6, 1.0))
  content((2 * r + 0.35, 1.27), text(fill: mau.do, $arrow(F)$)); content((-2 * r - 0.35, 1.27), text(fill: mau.do, $arrow(F)$))
  content((-2.3, -1.0), _nho[Cuối:], anchor: "east")
  _cau((-1.2, -1.0), 0.4, $46e$); _cau((1.2, -1.0), 0.4, $46e$)
  mt((-1.6, -1.0), (-2.2, -1.0), c: mau.luc); mt((1.6, -1.0), (2.2, -1.0), c: mau.luc)
  content((-1.9, -0.72), text(fill: mau.luc, $arrow(v)_1$)); content((1.9, -0.72), text(fill: mau.luc, $arrow(v)_2$))
  line((-0.75, -1.0), (0.75, -1.0), stroke: dut)
  content((0, -0.8), _nho[rất xa nhau])
})

// ---------------------------------------------------------------------------
// Bài 2.11: ellipsoid tròn xoay quanh Oz; vẽ với a < b (bán trục ngang lớn hơn).
// ---------------------------------------------------------------------------
#let ve-giai-ellipsoid-2-11 = hinh({
  import draw: *
  let (A, C) = (1.5, 1.0)
  // Đường bao của ellipsoid trong phép chiếu nghiêng.
  let cao = calc.sqrt(calc.pow(0.9075 * C, 2) + calc.pow(_nghieng * A, 2))
  circle((0, 0), radius: (A, cao), fill: nen.xanh.transparentize(35%), stroke: 0.9pt + mau.xanh)
  let cung(a0, a1) = range(41).map(i => { let a = a0 + (a1 - a0) * i / 40; (A * calc.cos(a), _nghieng * A * calc.sin(a)) })
  line(..cung(0deg, 180deg), stroke: (paint: mau.xanh, dash: "dashed", thickness: 0.5pt))
  line(..cung(180deg, 360deg), stroke: 0.6pt + mau.xanh)
  _truc3(2.5, 2.35, 1.85)
  diem((0, 0)); nhan((0, 0), $O$, vt: "north-west", r: 0.05)
  let (qy, qz) = (_p3(0, A, 0), _p3(0, 0, C))
  diem(qy); diem(qz)
  line(qz, (-0.75, 1.4), stroke: 0.4pt + luma(40%))
  content((-0.75, 1.4), _nho($sqrt(V_0\/b)$), anchor: "east", padding: 0.04)
  line(qy, (1.75, -0.85), stroke: 0.4pt + luma(40%))
  content((1.75, -0.85), _nho($sqrt(V_0\/a)$), anchor: "north", padding: 0.04)
  content((1.2, 1.0), text(fill: mau.xanh, $V = V_0$), anchor: "west")
})
// Mặt cắt xOz: E vuông góc mặt đẳng thế, hướng về phía điện thế giảm, độ dài tỉ lệ với |grad V|.
#let ve-giai-gradient-2-11 = hinh({
  import draw: *
  truc(o: (0, 0), x: (-2.2, 2.45), y: (-1.6, 1.85), nx: $x$, ny: $z$)
  let (A, C, s) = (1.15, 0.78, 1.6)
  for f in (1, s) { circle((0, 0), radius: (A * f, C * f), stroke: 0.9pt + mau.xanh) }
  for g in (35deg, 145deg, 215deg, 325deg) {
    let p = (A * s * calc.cos(g), C * s * calc.sin(g))
    let k = 0.24
    mt(p, (p.at(0) - k * p.at(0) / (A * A), p.at(1) - k * p.at(1) / (C * C)), w: 1.1pt)
  }
  content((0.1, 0.56), _nho(c: mau.xanh)[$V_1$], anchor: "west")
  content((0.1, 1.46), _nho(c: mau.xanh)[$V_2 > V_1$], anchor: "west")
  content((1.62, 0.95), text(fill: mau.do, $arrow(E)$), anchor: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.05)
})

// ---------------------------------------------------------------------------
// Bài 2.12: hai bản vuông song song.
// ---------------------------------------------------------------------------
#let ve-de-hai-ban-vuong-2-12 = hinh({
  import draw: *
  for (x, d) in ((0, "+"), (2.0, "-")) {
    let (c, f) = if d == "+" { (mau.do, nen.do) } else { (mau.xanh, nen.xanh) }
    line((x, 0), (x + 0.75, 0.55), (x + 0.75, 2.15), (x, 1.6), close: true, fill: f, stroke: 0.8pt + c)
    for (u, v) in ((0.22, 0.45), (0.22, 1.25), (0.53, 0.85), (0.53, 1.65)) {
      _dau((x + u, v), if d == "+" { $+$ } else { $-$ }, c)
    }
  }
  kc((0, 0), (2.0, 0), $d = 5.0 thin "mm"$, d: -0.3)
  kc((2.75, 0.55), (2.75, 2.15), $3.0 thin "cm"$, d: -0.25)
  nhan((0.375, 1.95), $+Q$, vt: "north", r: 0.15); nhan((2.375, 1.95), $-Q$, vt: "north", r: 0.15)
  content((1.375, 2.65), $U = 25.0 thin "V"$)
})
#let ve-giai-hai-ban-vuong-2-12 = hinh({
  import draw: *
  ban((-0.18, -1.05), (0, 1.05), "+", n: 5)
  ban((2.7, -1.05), (2.88, 1.05), "-", n: 5)
  for y in (-0.7, 0.7) { mt((0, y), (2.7, y), c: _xam, w: 0.6pt) }
  content((1.35, 0.92), text(fill: luma(40%), $arrow(E)$))
  line((0.3, 0), (2.4, 0), stroke: _cham)
  mt((2.42, 0), (1.5, 0))
  content((1.95, 0.3), text(fill: mau.do, $arrow(F) = -e arrow(E)$))
  dt((2.55, 0), dau: "-", r: 0.13)
  circle((0.16, 0), radius: 0.13, fill: white, stroke: (paint: mau.xanh, dash: "dashed", thickness: 0.6pt))
  mt((1.1, -0.3), (0.2, -0.3), c: mau.luc)
  content((1.28, -0.32), text(fill: mau.luc, $arrow(v)$))
  kc((0, -1.05), (2.7, -1.05), $d$, d: -0.25)
})

// ---------------------------------------------------------------------------
// Bài 2.13: ba điểm M, N, P trên ba mặt đẳng thế quanh q (bán kính đúng tỉ lệ 5 : 10 : 15).
// ---------------------------------------------------------------------------
#let _ba-diem-2-13(ve-ve, vt-q: "south") = hinh({
  import draw: *
  let t = 1.15
  let pts = (M: (1.0 * t, 75deg, "north-east"), N: (0.5 * t, 170deg, "west"), P: (1.5 * t, 325deg, "south-east"))
  for r in (0.5, 1.0, 1.5) { circle((0, 0), radius: r * t, stroke: dut) }
  let xy = pts.pairs().map(((k, (r, a, vt))) => (k, cuc(r, a), vt))
  ve-ve(xy.map(((k, p, vt)) => p))
  for (k, p, vt) in xy { diem(p, ten: eval("$" + k + "$"), vt: vt) }
  dt((0, 0), r: 0.14)
  nhan((0, 0), $q$, vt: vt-q, r: 0.19)
})
#let ve-de-tam-giac-mnp-2-13 = _ba-diem-2-13(((M, N, P)) => {
  import draw: *
  for p in (M, N, P) { line((0, 0), p, stroke: 0.4pt + luma(50%)) }
  for (r, t) in ((0.575, [5 cm]), (1.15, [10 cm]), (1.725, [15 cm])) { content((0, -r), _nen(_nho(t))) }
}, vt-q: "north-east")
#let ve-giai-tam-giac-mnp-2-13 = _ba-diem-2-13(((M, N, P)) => {
  _giua(M, N, c: mau.tim); _giua(N, P, c: mau.tim, t: 0.66); _giua(P, M, c: mau.tim)
  draw.content(cuc(1.4, 135deg), _nho(c: mau.xanh)[$V_M$])
  draw.content(cuc(0.84, 225deg), _nho(c: mau.xanh)[$V_N$])
  draw.content(cuc(1.97, 225deg), _nho(c: mau.xanh)[$V_P$])
}, vt-q: "north")

// ---------------------------------------------------------------------------
// Bài 2.14: điện tích tập trung, trên cung tròn, trên cả đường tròn; P là tâm.
// ---------------------------------------------------------------------------
#let _ba-cau-hinh(dq) = hinh({
  import draw: *
  let R = 0.85
  let (xa, xb, xc) = (0, 1.65, 4.25)
  diem((xa, 0)); nhan((xa, 0), $P$, vt: "west", r: 0.08)
  dt((xa + R, 0), r: 0.12, ten: $Q$, vt: "north")
  kc((xa, 0), (xa + R, 0), $R$, d: -0.35)
  arc((xb, 0), start: -45deg, stop: 45deg, radius: R, anchor: "origin", stroke: 2pt + mau.do)
  for a in (-45deg, 45deg) { line((xb, 0), cuc(R, a, o: (xb, 0)), stroke: dut) }
  goc((xb, 0), 0.28, -45deg, 45deg, ten: $alpha$, rt: 0.15)
  content((xb + 0.18, 0.46), $R$)
  diem((xb, 0)); nhan((xb, 0), $P$, vt: "west", r: 0.08)
  content((xb + R + 0.02, 0.45), text(fill: mau.do, $Q$), anchor: "west")
  circle((xc, 0), radius: R, stroke: 2pt + mau.do)
  line((xc, 0), cuc(R, 35deg, o: (xc, 0)), stroke: 0.6pt)
  content((xc + 0.28, 0.42), $R$)
  diem((xc, 0)); nhan((xc, 0), $P$, vt: "south", r: 0.08)
  content((xc + R * 0.75 + 0.08, 0.72), text(fill: mau.do, $Q$), anchor: "west")
  if dq {
    arc((xb, 0), start: -22deg, stop: -10deg, radius: R, anchor: "origin", stroke: 3.6pt + mau.xanh)
    content((xb + R + 0.1, -0.28), text(fill: mau.xanh, $dif q$), anchor: "west")
    arc((xc, 0), start: 140deg, stop: 152deg, radius: R, anchor: "origin", stroke: 3.6pt + mau.xanh)
    line((xc, 0), cuc(R, 146deg, o: (xc, 0)), stroke: 0.6pt + mau.xanh)
    content(cuc(R + 0.28, 144deg, o: (xc, 0)), text(fill: mau.xanh, $dif q$))
  }
  for (x, t) in ((xa + R / 2, [(a)]), (xb + R / 2, [(b)]), (xc, [(c)])) { content((x, -1.25), t) }
})
#let ve-de-ba-cau-hinh-2-14 = _ba-cau-hinh(false)
#let ve-giai-ba-cau-hinh-2-14 = _ba-cau-hinh(true)

// ---------------------------------------------------------------------------
// Bài 2.15: dây dài l, các điểm M, N trên đường kéo dài (l = 1,4).
// ---------------------------------------------------------------------------
#let _day-2-15(ve-ve) = hinh({
  import draw: *
  let l = 1.4
  line((-l / 2 - 0.4, 0), (2.5 * l + 0.75, 0), stroke: 0.5pt + luma(45%), mark: (end: "stealth", fill: luma(45%), scale: 0.5))
  nhan((2.5 * l + 0.75, 0), $r$, vt: "east", r: 0.05)
  rect((-l / 2, -0.09), (l / 2, 0.09), fill: nen.do, stroke: 0.7pt + mau.do)
  ve-ve(l)
})
#let ve-de-thanh-keo-dai-2-15 = _day-2-15(l => {
  diem((0, 0))
  nhan((-0.16, -0.09), $O$, vt: "south", r: 0.06)
  for (x, t) in ((1.5 * l, $M$), (2.5 * l, $N$)) { diem((x, 0), ten: t, vt: "north") }
  kc((-l / 2, 0.12), (l / 2, 0.12), $l$, d: 0.25)
  kc((0, 0), (1.5 * l, 0), $1.5 l$, d: -0.5, ext: false)
  kc((0, 0), (2.5 * l, 0), $2.5 l$, d: -1.05, ext: false)
  for (x, y) in ((0, -0.12), (1.5 * l, -0.12), (2.5 * l, -0.12)) {
    draw.line((x, y), (x, if x == 1.5 * l { -0.6 } else { -1.15 }), stroke: 0.4pt + luma(60%))
  }
})
#let ve-giai-thanh-keo-dai-2-15 = _day-2-15(l => {
  import draw: *
  rect((0.22, -0.11), (0.4, 0.11), fill: mau.cam, stroke: none)
  nhan((0.31, 0.11), text(fill: mau.cam, $dif q = lambda dif x$), vt: "north", r: 0.07)
  diem((0, 0))
  nhan((-0.16, -0.09), $O$, vt: "south", r: 0.06)
  diem((1.5 * l, 0)); nhan((1.5 * l, 0), $M$, vt: "north", r: 0.1)
  kc((0.31, -0.15), (1.5 * l, -0.15), $r - x$, d: -0.3)
  kc((0, -0.35), (1.5 * l, -0.35), $r$, d: -0.65, ext: false)
  for x in (0, 1.5 * l) { line((x, -0.62), (x, -1.1), stroke: 0.4pt + luma(60%)) }
  mt((1.5 * l, 0), (2.35 * l, 0))
  content((2.1 * l, 0.28), text(fill: mau.do, $arrow(E)$))
})

// ---------------------------------------------------------------------------
// Bài 2.18: hai trụ đồng trục (mặt cắt ngang đúng tỉ lệ 3 : 10).
// ---------------------------------------------------------------------------
#let _hai-tru(r1, r2, ve-ve) = hinh({
  import draw: *
  circle((0, 0), radius: r2, fill: nen.xanh.transparentize(50%), stroke: 1.3pt + mau.xanh)
  circle((0, 0), radius: r1, fill: white, stroke: 1.3pt + mau.do)
  ve-ve()
})
#let ve-de-hai-tru-2-18 = _hai-tru(0.54, 1.8, () => {
  import draw: *
  line((0, 0), cuc(0.54, 135deg), stroke: 0.6pt, mark: _tr)
  line(cuc(0.3, 135deg), (-0.85, 0.95), stroke: 0.4pt + luma(40%))
  content((-0.85, 0.95), $r_1$, anchor: "south-east", padding: 0.02)
  line((0, 0), cuc(1.8, -30deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.15, -18deg), $r_2$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south", r: 0.06)
  content((0, -2.05), $U = 450 thin "V"$)
})
#let ve-giai-hai-tru-2-18 = _hai-tru(0.54, 1.8, () => {
  import draw: *
  for i in range(8) {
    let a = i * 45deg + 22.5deg
    mt(cuc(0.58, a), cuc(1.74, a), c: _xam, w: 0.7pt)
    _dau(cuc(0.4, a), $+$, mau.do, size: 6.5pt)
    _dau(cuc(1.95, a), $-$, mau.xanh, size: 6.5pt)
  }
  circle((0, 0), radius: 1.17, stroke: (paint: mau.tim, dash: "dashed", thickness: 0.8pt))
  line((0, 0), (1.17, 0), stroke: 0.6pt + mau.tim, mark: _trt)
  content((0.86, 0.15), text(fill: mau.tim, $r$))
  diem((0, 0))
  content(cuc(1.48, -45deg), text(fill: luma(35%), $arrow(E)$))
  content((0, -2.25), _nho(c: mau.tim)[mặt Gauss: trụ bán kính $r$, dài $l$])
})

// ---------------------------------------------------------------------------
// Bài 2.19: ống đếm Geiger (như hình gốc: ống trụ, dây trục, nguồn, máy đếm).
// ---------------------------------------------------------------------------
#let ve-de-geiger-2-19 = hinh({
  import draw: *
  let (L, b, e) = (3.3, 0.72, 0.24)
  rect((0, -b), (L, b), fill: nen.xam.transparentize(30%), stroke: none)
  circle((0, 0), radius: (e, b), fill: nen.xam, stroke: 0.8pt + mau.dam)
  line((0, b), (L, b), stroke: 0.8pt + mau.dam)
  line((0, -b), (L, -b), stroke: 0.8pt + mau.dam)
  circle((L, 0), radius: (e, b), fill: nen.xanh, stroke: 0.8pt + mau.dam)
  line((-0.55, 0), (L - 0.28, 0), stroke: 1.3pt + mau.do)
  content((1.6, 0.25), _nho(c: mau.do)[dây trục])
  dt((2.3, -0.42), dau: "-", r: 0.09)
  mt((2.3, -0.32), (2.3, -0.05), c: mau.luc, w: 0.8pt)
  mt((4.15, -0.2), (2.42, -0.41), c: mau.tim, w: 0.8pt)
  content((4.18, -0.17), _nho(c: mau.tim)[bức xạ], anchor: "west")
  content((2.12, -0.44), _nho(c: mau.xanh)[electron], anchor: "east")
  // Mạch ngoài: cực dương nối dây trục, cực âm qua máy đếm về vỏ ống.
  line((-0.55, 0), (-0.55, -1.4), stroke: 0.7pt)
  line((-0.85, -1.4), (-0.25, -1.4), stroke: 1pt)
  line((-0.7, -1.55), (-0.4, -1.55), stroke: 2pt)
  line((-0.55, -1.55), (-0.55, -2.2), (1.2, -2.2), stroke: 0.7pt)
  content((-1.0, -1.3), text(fill: mau.do, $+$)); content((-1.0, -1.65), text(fill: mau.xanh, $-$))
  content((-0.15, -1.48), $U$, anchor: "west")
  rect((1.2, -2.45), (2.3, -1.95), fill: white, stroke: 0.7pt)
  content((1.75, -2.2), _nho[máy đếm])
  line((2.3, -2.2), (2.8, -2.2), (2.8, -b), stroke: 0.7pt)
})
#let ve-giai-mat-cat-2-19 = hinh({
  import draw: *
  let b = 1.6
  circle((0, 0), radius: b, fill: nen.xanh.transparentize(50%), stroke: 1.3pt + mau.xanh)
  for i in range(8) { mt(cuc(0.15, i * 45deg + 22.5deg), cuc(b - 0.04, i * 45deg + 22.5deg), c: _xam, w: 0.6pt) }
  circle((0, 0), radius: 1.07, stroke: (paint: mau.tim, dash: "dashed", thickness: 0.8pt))
  line((0, 0), (1.07, 0), stroke: 0.6pt + mau.tim, mark: _trt)
  content((0.72, 0.13), text(fill: mau.tim, $r$))
  line((0, 0), (0, b), stroke: 0.6pt, mark: _tr)
  content((0.14, 1.28), $b$)
  circle((0, 0), radius: 0.09, fill: nen.do, stroke: 1pt + mau.do)
  line((-0.07, -0.07), (-1.5, -1.5), stroke: 0.4pt + mau.do)
  content((-1.5, -1.5), _nho(c: mau.do)[dây, bán kính $a$], anchor: "north", padding: 0.05)
  content(cuc(1.33, -45deg), text(fill: luma(35%), $arrow(E)$))
})
// Đồ thị E(r) = U/(r ln(b/a)), E tính bằng kV/m: E·r = 240 V.
#let ve-giai-geiger-2-19 = hinh({
  import draw: *
  let (sx, sy) = (2.1, 0.022)
  truc(x: (0, 4.5), y: (0, 2.6), nx: [$r$ (cm)], ny: [$E$ (kV/m)])
  line(..ham(r => 24 / r, 0.22, 1.8).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1.3pt + mau.do)
  for (r, t, e) in ((1.2, $1.20$, $20.0$), (1.8, $b = 1.80$, $13.3$)) {
    let q = (r * sx, 24 / r * sy)
    line((r * sx, 0), q, stroke: dut)
    nhan((r * sx, 0), t)
    diem(q)
    content((q.at(0), q.at(1) + 0.2), _nho(e))
  }
  content((0.95, 1.75), _nho(c: mau.do)[$E prop 1\/r$, rất lớn ở sát dây], anchor: "west")
  nhan((0, 0), $O$, vt: "south-west", r: 0.04)
})

// ---------------------------------------------------------------------------
// Bài 2.20: hai vỏ cầu đồng tâm (đúng tỉ lệ 3 : 5, M ở 4 cm, N ở 6 cm).
// ---------------------------------------------------------------------------
#let _vo-2-20(ve-ve) = hinh({
  import draw: *
  let t = 0.36
  circle((0, 0), radius: 5 * t, fill: nen.xanh.transparentize(55%), stroke: 1.3pt + mau.xanh)
  circle((0, 0), radius: 3 * t, fill: white, stroke: 1.3pt + mau.do)
  ve-ve(t)
})
#let ve-de-hai-vo-cau-2-20 = _vo-2-20(t => {
  import draw: *
  line((0, 0), cuc(3 * t, 125deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.62, 95deg), $R_1$)
  line((0, 0), cuc(5 * t, -50deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.38, -35deg), $R_2$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.08)
  content(cuc(3 * t + 0.22, 150deg), text(fill: mau.do, $q_1$))
  content(cuc(5 * t + 0.22, 40deg), text(fill: mau.xanh, $q_2$))
})
#let ve-giai-vung-2-20 = _vo-2-20(t => {
  import draw: *
  for i in range(8) {
    _dau(cuc(3 * t - 0.14, i * 45deg + 22.5deg), $+$, mau.do, size: 6.5pt)
    _dau(cuc(5 * t + 0.14, i * 45deg + 22.5deg), $-$, mau.xanh, size: 6.5pt)
  }
  line((0, 0), (6.4 * t, 0), stroke: 0.5pt + luma(50%))
  for (r, s) in ((0, $O$), (4, $M$), (6, $N$)) { diem((r * t, 0)); nhan((r * t, 0), s, vt: "south", r: 0.08) }
  content((0, 0.6), _nho[(1)]); content((0, 4 * t), _nho[(2)]); content((0, 5 * t + 0.35), _nho[(3)])
})
// Đồ thị V(r) tính từ công thức từng miền, r tính bằng cm.
#let ve-giai-hai-vo-cau-2-20 = hinh({
  import draw: *
  let V(r) = if r <= 3 { 179.8 } else if r <= 5 { 8.99 * 6 / (r / 100) - 1618.2 } else { -8.99 * 3 / (r / 100) }
  let (sx, sy) = (0.4, 0.0042)
  line((0, 0), (4.9, 0), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  line((0, -2.6), (0, 1.3), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  content((4.75, 0.25), [$r$ (cm)])
  nhan((0, 1.3), [$V$ (V)], vt: "north", r: 0.05)
  let moc = ((3, 179.8), (4, -269.7), (5, -539.4), (6, -449.5))
  for (r, v) in moc {
    line((r * sx, 0), (r * sx, v * sy), stroke: dut)
    if r > 3 { line((0, v * sy), (r * sx, v * sy), stroke: dut) }
  }
  line(..ham(V, 0, 11.5, n: 230).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1.3pt + mau.do)
  for (r, v) in moc { diem((r * sx, v * sy)) }
  nhan((3 * sx, 0), _nho[3], vt: "south", r: 0.08)
  for r in (4, 5, 6) { nhan((r * sx, 0), _nho[#r], vt: "north", r: 0.08) }
  for (v, dy) in ((179.8, 0), (-269.7, 0), (-449.5, 0.04), (-539.4, -0.04)) { content((-0.1, v * sy + dy), _nho[$#v$], anchor: "east") }
  nhan((0, 0), _nho($O$), vt: "west", r: 0.1)
})

// ---------------------------------------------------------------------------
// Bài 2.21: hai quả cầu cùng điện thế, R_A = 3 R_B, E_B = 3 E_A.
// ---------------------------------------------------------------------------
#let _hai-qua-cau(truong) = hinh({
  import draw: *
  let (A, B, RA, RB) = ((0, 0), (3.2, 0), 1.2, 0.4)
  for (o, R) in ((A, RA), (B, RB)) { circle(o, radius: R, fill: nen.xam, stroke: 0.8pt + mau.dam) }
  if truong {
    for (o, R, l) in ((A, RA, 0.3), (B, RB, 0.9)) {
      for i in range(8) { mt(cuc(R, i * 45deg + 22.5deg, o: o), cuc(R + l, i * 45deg + 22.5deg, o: o), w: 0.8pt) }
    }
    content(A, $A$); content(B, $B$)
    content((0, -1.8), text(fill: mau.do, $E_A$)); content((3.2, -1.8), text(fill: mau.do, $E_B = 3 E_A$))
  } else {
    line(A, cuc(RA, 30deg), stroke: 0.6pt, mark: _tr)
    content(cuc(0.62, 58deg), $R_A$)
    diem(A)
    line(B, cuc(RB, 30deg, o: B), stroke: 0.6pt, mark: _tr)
    diem(B)
    line(cuc(0.25, 30deg, o: B), (3.5, 0.75), stroke: 0.4pt + luma(40%))
    content((3.5, 0.75), $R_B$, anchor: "south", padding: 0.04)
    content((0, -1.5), [$A$: $Q_A, E_A$]); content((3.2, -1.5), [$B$: $Q_B, E_B$])
  }
})
#let ve-de-hai-qua-cau-2-21 = _hai-qua-cau(false)
#let ve-giai-hai-qua-cau-2-21 = _hai-qua-cau(true)

// ---------------------------------------------------------------------------
// Bài 2.22: mật độ giảm tuyến tính từ tâm ra mặt.
// ---------------------------------------------------------------------------
#let ve-de-qua-cau-bien-thien-2-22 = hinh({
  import draw: *
  circle((0, 0), radius: 1.4, fill: gradient.radial(rgb("#f97316"), rgb("#fff7ed")), stroke: 0.8pt + mau.cam)
  line((0, 0), cuc(1.4, 35deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.85, 52deg), $R$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((0, -1.75), $rho = rho_0 (1 - r\/R)$)
})
#let ve-giai-gauss-2-22 = hinh({
  import draw: *
  circle((0, 0), radius: 1.4, fill: gradient.radial(rgb("#fdba74"), rgb("#fff7ed")), stroke: 0.8pt + mau.cam)
  for r in (0.95, 1.9) { circle((0, 0), radius: r, stroke: _tim-dut) }
  line((0, 0), cuc(0.95, 150deg), stroke: 0.6pt + mau.tim, mark: _trt)
  content(cuc(0.55, 122deg), text(fill: mau.tim, $r$))
  line((0, 0), cuc(1.9, 35deg), stroke: 0.6pt + mau.tim, mark: _trt)
  content(cuc(1.62, 46deg), text(fill: mau.tim, $r$))
  line((0, 0), (0, -1.4), stroke: 0.6pt, mark: _tr)
  content((0.17, -1.15), $R$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  content((0, -2.2), _nho(c: mau.tim)[hai mặt Gauss: $r < R$ và $r > R$])
})
// E theo kQ/R² và V theo kQ/R, x = r/R; khác đơn vị nên vẽ hai hình.
#let _do-thi-2-22(f, c, ten, moc, ten-moc, sy: 0.85) = hinh({
  import draw: *
  let sx = 1.15
  truc(x: (0, 4.2), y: (0, 2.2), nx: $r$, ny: text(fill: c, ten))
  for (x, t) in moc {
    let y = f(x)
    if x > 0 { line((x * sx, 0), (x * sx, y * sy), (0, y * sy), stroke: dut) }
    nhan((0, y * sy), _nho(t), vt: "west", r: 0.06)
  }
  line(..ham(f, 0, 3.3, n: 132).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1.3pt + c)
  for (x, t) in moc { diem((x * sx, f(x) * sy)) }
  for (x, t) in ten-moc { nhan((x * sx, 0), _nho(t)) }
  nhan((0, 0), $O$, vt: "south-west", r: 0.04)
})
#let ve-giai-do-thi-E-2-22 = _do-thi-2-22(x => if x <= 1 { 4 * x - 3 * x * x } else { 1 / (x * x) }, mau.do, $E$,
  ((2 / 3, $4 k Q\/(3 R^2)$), (1, $k Q\/R^2$)), ((2 / 3 - 0.05, $2R\/3$), (1.08, $R$)), sy: 1.35)
#let ve-giai-do-thi-V-2-22 = _do-thi-2-22(x => if x <= 1 { 2 - 2 * x * x + x * x * x } else { 1 / x }, mau.xanh, $V$,
  ((0, $2 k Q\/R$), (1, $k Q\/R$)), ((1, $R$),))
