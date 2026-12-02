// Hình của sáu đề trắc nghiệm tĩnh điện (de-trac-nghiem.typ).
#import "cong-cu.typ": *
#import "hinh-02-dien-the.typ": _p3, _cung3

#let _tr = (end: "stealth", fill: black, scale: 0.45)
#let _xam = luma(62%)
#let _nho(body, c: black) = text(size: 7pt, fill: c, body)

// ---------------------------------------------------------------------------
// Đề 1 – Câu 2: ba điện tích ở ba đỉnh tam giác vuông cân.
// ---------------------------------------------------------------------------
#let _ba-dt(ve-ve) = hinh({
  import draw: *
  let a = 2.0
  let (A, B, C) = ((0, 0), (0, a), (a, a))
  line(A, B, C, close: true, stroke: dut)
  line((0, a - 0.2), (0.2, a - 0.2), (0.2, a), stroke: 0.4pt + luma(40%))
  dt(A, dau: "+", ten: $q_1$, vt: "west")
  dt(B, dau: "-", ten: $q_2$, vt: "west")
  dt(C, dau: "+", ten: $q_3$, vt: "south-east")
  ve-ve(a, C)
})
#let tn-1-2-de = _ba-dt((a, C) => {
  nhan((0.02, a / 2), $a$, vt: "west", r: 0.1)
  nhan((a / 2, a), $a$, vt: "north", r: 0.1)
})
#let tn-1-2-giai = _ba-dt((a, C) => {
  import draw: *
  let s = 1.3
  let (x2, x1) = (-s, s * 0.3536)
  let T = (C.at(0) + x2 + x1, C.at(1) + x1)
  mt(C, (C.at(0) + x1, C.at(1) + x1), ten: $arrow(F)_1$, c: mau.cam, vt: "east", w: 1pt)
  mt(C, (C.at(0) + x2, C.at(1)), c: mau.xanh, w: 1pt)
  nhan((C.at(0) + x2 + 0.15, C.at(1)), text(fill: mau.xanh, $arrow(F)_2$), vt: "south", r: 0.12)
  line((C.at(0) + x1, C.at(1) + x1), T, stroke: dut)
  line((C.at(0) + x2, C.at(1)), T, stroke: dut)
  mt(C, T, ten: $arrow(F)$, c: mau.do, w: 1.4pt, vt: "north")
})

// ---------------------------------------------------------------------------
// Đề 1 – Câu 3: thanh tích điện và điểm P trên đường kéo dài.
// ---------------------------------------------------------------------------
#let _thanh-truc(ve-ve) = hinh({
  import draw: *
  let (l, a) = (2.6, 1.3)
  line((l, 0), (l + a, 0), stroke: dut)
  rect((0, -0.1), (l, 0.1), fill: nen.do, stroke: 0.7pt + mau.do)
  for i in range(7) { content((l * (i + 0.5) / 7, 0), text(size: 6.5pt, fill: mau.do, $+$)) }
  diem((l + a, 0), ten: $P$, vt: "north")
  ve-ve(l, a)
})
#let tn-1-3-de = _thanh-truc((l, a) => {
  nhan((l / 2, 0.1), text(fill: mau.do, $Q$), vt: "north")
  kc((0, -0.1), (l, -0.1), $l$, d: -0.3)
  kc((l, -0.1), (l + a, -0.1), $a$, d: -0.3)
})
#let tn-1-3-giai = _thanh-truc((l, a) => {
  import draw: *
  rect((1.0, -0.12), (1.16, 0.12), fill: mau.cam, stroke: none)
  nhan((1.08, 0.12), text(fill: mau.cam, $dif q = lambda dif x$), vt: "north")
  kc((1.08, -0.1), (l + a, -0.1), $x$, d: -0.3)
  mt((l + a, 0), (l + a + 0.9, 0), ten: $dif arrow(E)$, c: mau.do, vt: "south")
})

// ---------------------------------------------------------------------------
// Đề 1 – Câu 5: vành khuyên và điểm P trên trục.
// ---------------------------------------------------------------------------
#let tn-1-5-de = hinh({
  import draw: *
  let (a, b, z) = (0.65, 1.7, 1.75)
  line(.._cung3(b, 0deg, 360deg), close: true, fill: nen.xanh, stroke: 0.8pt + mau.xanh)
  line(.._cung3(a, 0deg, 360deg), close: true, fill: white, stroke: 0.8pt + mau.xanh)
  line((0, 0), _p3(0, 0, z + 0.55), stroke: 0.5pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan(_p3(0, 0, z + 0.55), $z$, vt: "east", r: 0.06)
  let A = _p3(a * calc.cos(165deg), a * calc.sin(165deg), 0)
  let B = _p3(b * calc.cos(50deg), b * calc.sin(50deg), 0)
  line((0, 0), A, stroke: 0.6pt, mark: _tr)
  nhan(A, $a$, vt: "north", r: 0.08)
  line((0, 0), B, stroke: 0.6pt, mark: _tr)
  content((B.at(0) * 0.75 + 0.2, B.at(1) * 0.75 + 0.14), $b$)
  let P = _p3(0, 0, z)
  diem(P, ten: $P$, vt: "west")
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.07)
  content(_p3(1.1 * calc.cos(-35deg), 1.1 * calc.sin(-35deg), 0), text(fill: mau.xanh, $sigma$))
})

// ---------------------------------------------------------------------------
// Đề 1 – Câu 6: thanh tích điện không đều λ = αx.
// ---------------------------------------------------------------------------
#let tn-1-6-de = hinh({
  import draw: *
  let (d, L) = (1.3, 2.6)
  truc(x: (-d - 0.3, L + 0.5), y: (-0.5, 0.9))
  rect((0, -0.1), (L, 0.1), fill: gradient.linear(white, rgb("#f87171")), stroke: 0.7pt + mau.do)
  diem((-d, 0), ten: $A$, vt: "north")
  nhan((0, 0), $O$, vt: "north-west", r: 0.1)
  nhan((L * 0.6, 0.1), text(fill: mau.do, $lambda = alpha x$), vt: "north")
  kc((-d, -0.1), (0, -0.1), $d$, d: -0.4)
  kc((0, -0.1), (L, -0.1), $L$, d: -0.4)
})

// ---------------------------------------------------------------------------
// Đề 1 – Câu 7: điện tích phía trên tâm hình vuông.
// ---------------------------------------------------------------------------
#let _vuong-dt(hop) = hinh({
  import draw: *
  let h = 1.1
  let goc4 = ((-h, -h), (h, -h), (h, h), (-h, h))
  if hop {
    for (x, y) in goc4 {
      line(_p3(x, y, 0), _p3(x, y, 2 * h), stroke: dut)
    }
    line(..goc4.map(((x, y)) => _p3(x, y, 2 * h)), close: true, stroke: dut)
  }
  line(..goc4.map(((x, y)) => _p3(x, y, 0)), close: true, fill: nen.vang, stroke: 0.8pt + mau.vang)
  line((0, 0), _p3(0, 0, h), stroke: dut)
  diem((0, 0))
  dt(_p3(0, 0, h), dau: "+", r: 0.13, ten: $Q$, vt: "east")
  if not hop { nhan(_p3(0, 0, h * 0.28), $a\/2$, vt: "east", r: 0.06) }
  nhan(_p3(h, 0, 0), $a$, vt: "south", r: 0.08)
  nhan(_p3(0, h, 0), $a$, vt: "east", r: 0.1)
})
#let tn-1-7-de = _vuong-dt(false)
#let tn-1-7-giai = _vuong-dt(true)

// ---------------------------------------------------------------------------
// Đề 1 – Câu 8: quả cầu kim loại đặt trong vỏ cầu kim loại.
// ---------------------------------------------------------------------------
#let _cau-vo(ve-ve) = hinh({
  import draw: *
  let (r1, r2, r3) = (0.55, 1.2, 1.6)
  circle((0, 0), radius: r3, fill: luma(82%), stroke: 0.7pt + luma(30%))
  circle((0, 0), radius: r2, fill: white, stroke: 0.7pt + luma(30%))
  circle((0, 0), radius: r1, fill: luma(82%), stroke: 0.7pt + luma(30%))
  ve-ve(r1, r2, r3)
})
#let tn-1-8-de = _cau-vo((r1, r2, r3) => {
  import draw: *
  for (r, g, t, gt, rt) in ((r1, 150deg, $R_1$, 195deg, 0.33), (r2, 15deg, $R_2$, 29deg, 0.88), (r3, -60deg, $R_3$, -44deg, 0.92)) {
    line((0, 0), cuc(r, g), stroke: 0.6pt, mark: _tr)
    content(cuc(rt, gt), t)
  }
  diem((0, 0))
  content(cuc(0.8, 90deg), text(fill: mau.do, $q_1$))
  content(cuc(1.4, 90deg), text(fill: mau.xanh, $q_2$))
})
#let tn-1-8-giai = _cau-vo((r1, r2, r3) => {
  import draw: *
  for i in range(8) {
    let g = i * 45deg + 22.5deg
    content(cuc(r1 - 0.12, g), text(size: 6.5pt, fill: mau.do, weight: "bold", $+$))
    content(cuc(r2 + 0.11, g), text(size: 6.5pt, fill: mau.xanh, weight: "bold", $-$))
  }
  for i in range(12) {
    content(cuc(r3 - 0.1, i * 30deg + 15deg), text(size: 6.5pt, fill: mau.xanh, weight: "bold", $-$))
  }
  content((0, 0), _nho(c: mau.do)[$q_1$])
  line(cuc(r2 + 0.02, 35deg), (1.95, 0.95), stroke: 0.4pt + mau.xanh)
  nhan((1.95, 0.95), _nho(c: mau.xanh)[mặt trong: $-q_1$], vt: "east", r: 0.04)
  line(cuc(r3, -20deg), (1.95, -0.75), stroke: 0.4pt + mau.xanh)
  nhan((1.95, -0.75), _nho(c: mau.xanh)[mặt ngoài: $q_1 + q_2$], vt: "east", r: 0.04)
})

// ---------------------------------------------------------------------------
// Đề 1 – Câu 9: mạch bốn tụ có khóa K.
// ---------------------------------------------------------------------------
// Tụ nằm trên dây ngang, tâm tại (x, y).
#let _tu-n(x, y, ten) = {
  draw.rect((x - 0.09, y - 0.05), (x + 0.09, y + 0.05), fill: white, stroke: none)
  for s in (-1, 1) { draw.line((x + s * 0.09, y - 0.27), (x + s * 0.09, y + 0.27), stroke: 1.3pt) }
  nhan((x, y + 0.27), ten, vt: "north", r: 0.06)
}
#let _mach-tu(dong) = hinh({
  import draw: *
  let (w, h) = (4.2, 1.4)
  let m = w / 2
  let day = 0.7pt
  line((0, -1.2), (0, h), (w, h), (w, -1.2), stroke: day)
  line((0, 0), (w, 0), stroke: day)
  line((0, -1.2), (m - 0.09, -1.2), stroke: day)
  line((m + 0.09, -1.2), (w, -1.2), stroke: day)
  line((m - 0.09, -1.5), (m - 0.09, -0.9), stroke: 0.9pt)
  line((m + 0.09, -1.36), (m + 0.09, -1.04), stroke: 2pt)
  content((m - 0.28, -1.0), _nho[$+$]); content((m + 0.28, -1.0), _nho[$-$])
  nhan((m, -1.5), $U$, r: 0.05)
  _tu-n(w / 4, h, $C_1$); _tu-n(3 * w / 4, h, $C_2$)
  _tu-n(w / 4, 0, $C_3$); _tu-n(3 * w / 4, 0, $C_4$)
  line((m, h), (m, h - 0.4), stroke: day)
  line((m, 0), (m, 0.4), stroke: day)
  line((m, 0.4), (m, h - 0.4), stroke: day + if dong { mau.do } else { black })
  for y in (0.4, h - 0.4) { circle((m, y), radius: 0.045, fill: white, stroke: 0.6pt) }
  nhan((m, h / 2), $K$, vt: "east", r: 0.1)
  for (p, t, vt) in (((0, 0), $A$, "west"), ((w, 0), $B$, "east")) { diem(p, ten: t, vt: vt) }
  for (p, t) in (((m, h), $M$), ((m, 0), $N$)) { diem(p) }
  nhan((m, h), $M$, vt: "north"); nhan((m, 0), $N$, vt: "south")
})
#let tn-1-9-de = _mach-tu(false)

// ---------------------------------------------------------------------------
// Đề 2 – Câu 2: electron lệch trong tụ rồi đập vào màn.
// ---------------------------------------------------------------------------
#let _lech(giai) = hinh({
  import draw: *
  let (L1, L2, h) = (1.5, 2.7, 0.62)
  ban((0, h), (L1, h + 0.14), "+", n: 5)
  ban((0, -h - 0.14), (L1, -h), "-", n: 5)
  line((-0.9, 0), (L1 + L2, 0), stroke: dut)
  line((L1 + L2, -1.0), (L1 + L2, 1.9), stroke: 1.6pt + luma(35%))
  nhan((L1 + L2, 1.9), [Màn], vt: "north", r: 0.05)
  let t = 0.36
  line(..ham(x => t * x * x / (2 * L1), 0, L1, n: 20), (L1 + L2, t * (L1 / 2 + L2)), stroke: 1pt + mau.xanh)
  circle((-0.75, 0), radius: 0.09, fill: nen.xanh, stroke: 0.8pt + mau.xanh)
  mt((-0.64, 0), (-0.1, 0), c: mau.xanh, w: 1pt)
  nhan((-0.45, 0), text(fill: mau.xanh, $arrow(v)_0$), vt: "north", r: 0.08)
  if not giai {
    mt((0.3, h - 0.06), (0.3, -h + 0.08), c: mau.do, w: 0.9pt)
    nhan((0.3, -0.3), text(fill: mau.do, $arrow(E)$), vt: "east", r: 0.08)
  } else {
    line((L1 / 2, 0), (L1, t * L1 / 2), stroke: (paint: mau.cam, dash: "dashed", thickness: 0.7pt))
    diem((L1 / 2, 0))
    goc((L1 / 2, 0), 1.5, 0deg, calc.atan(t), ten: $theta$, c: mau.cam, rt: 0.17)
  }
  let Y = t * (L1 / 2 + L2)
  line((L1 + L2, Y), (L1 + L2 + 0.4, Y), stroke: 0.4pt + luma(60%))
  line((L1 + L2, 0), (L1 + L2 + 0.4, 0), stroke: 0.4pt + luma(60%))
  kc((L1 + L2 + 0.3, 0), (L1 + L2 + 0.3, Y), $y$, d: 0, ext: false)
  kc((0, -h - 0.14), (L1, -h - 0.14), $L_1$, d: -0.35)
  kc((L1, -h - 0.14), (L1 + L2, -h - 0.14), $L_2$, d: -0.35)
})
#let tn-2-2-de = _lech(false)
#let tn-2-2-giai = _lech(true)

// ---------------------------------------------------------------------------
// Đề 2 – Câu 6: hai vỏ cầu mỏng đồng tâm.
// ---------------------------------------------------------------------------
#let tn-2-6-de = hinh({
  import draw: *
  let (r1, r2) = (0.55, 1.5)
  circle((0, 0), radius: r2, stroke: 1.2pt + mau.xanh)
  circle((0, 0), radius: r1, stroke: 1.2pt + mau.do)
  line((0, 0), cuc(r1, 150deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.34, 198deg), $R_1$)
  line((0, 0), cuc(r2, -50deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.05, -35deg), $R_2$)
  diem((0, 0))
  nhan(cuc(r1, 90deg), text(fill: mau.do, $q_1$), vt: "north", r: 0.07)
  nhan(cuc(r2, 90deg), text(fill: mau.xanh, $q_2$), vt: "north", r: 0.07)
})

// ---------------------------------------------------------------------------
// Đề 2 – Câu 7: hình trụ đặc, mặt Gauss ngoài.
// ---------------------------------------------------------------------------
#let tn-2-7-giai = hinh({
  import draw: *
  let (R, r, s) = (0.5, 1.0, 0.32)
  let L = 3.0
  // Trụ đặc nằm ngang, mặt Gauss trụ đồng trục dài h.
  rect((-0.6, -R), (L + 0.6, R), fill: nen.do, stroke: none)
  circle((L + 0.6, 0), radius: (R * s, R), fill: nen.do, stroke: 0.7pt + mau.do)
  circle((-0.6, 0), radius: (R * s, R), fill: nen.do, stroke: 0.7pt + mau.do)
  for y in (-R, R) { line((-0.6, y), (L + 0.6, y), stroke: 0.7pt + mau.do) }
  let td = (paint: mau.tim, dash: "dashed", thickness: 0.8pt)
  for x in (0.5, L - 0.5) { circle((x, 0), radius: (r * s, r), stroke: td) }
  for y in (-r, r) { line((0.5, y), (L - 0.5, y), stroke: td) }
  for x in (1.0, 2.0) { mt((x, r), (x, r + 0.6), c: mau.cam, w: 0.9pt) }
  nhan((2.0, r + 0.5), text(fill: mau.cam, $arrow(E)$), vt: "east", r: 0.1)
  line((1.5, 0), (1.5, r), stroke: 0.6pt, mark: _tr)
  nhan((1.5, 0.75), $r$, vt: "east", r: 0.06)
  kc((0.5, -r), (L - 0.5, -r), $h$, d: -0.3)
  content((L + 0.15, 0), text(fill: mau.do, $rho$))
})

// ---------------------------------------------------------------------------
// Đề 3 – Câu 3: điểm trên trung trực của đoạn dây.
// ---------------------------------------------------------------------------
#let _trung-truc(giai) = hinh({
  import draw: *
  let (l, y) = (3.2, 1.2)
  rect((-l / 2, -0.09), (l / 2, 0.09), fill: nen.do, stroke: 0.7pt + mau.do)
  for i in range(8) { content((-l / 2 + l * (i + 0.5) / 8, 0), text(size: 6.5pt, fill: mau.do, $+$)) }
  line((0, 0.09), (0, y), stroke: dut)
  diem((0, y))
  nhan((0, y), $M$, vt: if giai { "west" } else { "north-west" }, r: if giai { 0.3 } else { 0.1 })
  if not giai {
    nhan((0, y / 2), $y$, vt: "east", r: 0.08)
    kc((-l / 2, -0.09), (l / 2, -0.09), $l$, d: -0.35)
    nhan((l / 2, 0), text(fill: mau.do, $lambda$), vt: "east", r: 0.08)
  } else {
    for s in (-1, 1) {
      line((s * l / 2, 0.09), (0, y), stroke: 0.5pt + mau.xam)
      mt((0, y), (s * 0.48, y + 0.36), c: mau.cam, w: 0.9pt)
    }
    nhan((0.55, y + 0.36), text(fill: mau.cam, $dif arrow(E)$), vt: "east", r: 0.05)
    mt((0, y), (0, y + 0.95), ten: $arrow(E)$, c: mau.do, w: 1.3pt, vt: "east")
    goc((0, y), 0.42, -90deg, -90deg + calc.atan(l / 2 / y), ten: $theta_0$, rt: 0.2)
    nhan((0, y / 2 - 0.1), $y$, vt: "west", r: 0.06)
    kc((0, -0.09), (l / 2, -0.09), $l\/2$, d: -0.3)
  }
})
#let tn-3-3-de = _trung-truc(false)
#let tn-3-3-giai = _trung-truc(true)

// ---------------------------------------------------------------------------
// Đề 3 – Câu 4: đồ thị V(x).
// ---------------------------------------------------------------------------
#let tn-3-4-de = hinh({
  import draw: *
  let (sx, sy) = (0.42, 0.02)
  let P(x, v) = (x * sx, v * sy)
  for v in (-60, 40) { line(P(0, v), P(9.2, v), stroke: 0.4pt + luma(80%)) }
  for x in (2, 5, 9) { line(P(x, -60), P(x, 40), stroke: 0.4pt + luma(80%)) }
  truc(x: (-0.2, 4.3), y: (-1.5, 1.4), nx: $x$ + [ (cm)], ny: $V$ + [ (V)])
  line(P(0, 0), P(2, 40), P(5, 40), P(9, -60), stroke: 1.2pt + mau.xanh)
  for (v, t) in ((40, $40$), (-60, $-60$)) { nhan(P(0, v), _nho(t), vt: "west", r: 0.08) }
  for x in (2, 5, 9) { line(P(x, -3), P(x, 3), stroke: 0.6pt) }
  nhan(P(0, 0), _nho[$0$], vt: "south-west", r: 0.08)
  nhan(P(2, 0), _nho[$2$], r: 0.1)
  nhan(P(5, 0), _nho[$5$], r: 0.1)
  nhan(P(9, 0), _nho[$9$], vt: "north", r: 0.1)
})

// ---------------------------------------------------------------------------
// Đề 3 – Câu 6: hai quả cầu dẫn nối bằng dây mảnh.
// ---------------------------------------------------------------------------
#let tn-3-6-de = hinh({
  import draw: *
  let (r1, r2, x) = (0.35, 1.05, 3.4)
  line((r1, 0), (x - r2, 0), stroke: 0.7pt)
  for (c, r) in (((0, 0), r1), ((x, 0), r2)) { circle(c, radius: r, fill: luma(88%), stroke: 0.8pt + luma(30%)) }
  line((0, 0), cuc(r1, 120deg), stroke: 0.6pt, mark: _tr)
  line((x, 0), cuc(r2, 120deg, o: (x, 0)), stroke: 0.6pt, mark: _tr)
  nhan(cuc(r1, 120deg), $R_1$, vt: "north", r: 0.06)
  content((x + 0.02, 0.5), $R_2$)
  diem((0, 0)); diem((x, 0))
  nhan((1.3, 0), _nho[dây dẫn mảnh, dài], vt: "south", r: 0.08)
})

// ---------------------------------------------------------------------------
// Đề 3 – Câu 7: quả cầu đặc có hốc.
// ---------------------------------------------------------------------------
#let _cau-hoc(giai) = hinh({
  import draw: *
  let (R, b, rh) = if giai { (2.2, 1.1, 0.8) } else { (1.75, 0.7, 0.525) }
  circle((0, 0), radius: R, fill: nen.do, stroke: 0.8pt + mau.do)
  circle((b, 0), radius: rh, fill: white, stroke: 0.8pt + mau.do)
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.07)
  diem((b, 0))
  content((-0.8, 0.8), text(fill: mau.do, $rho$))
  if not giai {
    line((0, 0), (b, 0), stroke: dut)
    nhan((b, 0), $O'$, vt: "south", r: 0.06)
    diem((b + 0.02, 0.28), ten: $P$, vt: "east")
  } else {
    let P = (b + 0.12, 0.5)
    mt((0, 0), P, c: mau.cam, w: 0.9pt)
    mt((b, 0), P, c: mau.xanh, w: 0.9pt)
    mt((0, 0), (b, 0), c: mau.tim, w: 1.1pt)
    diem(P)
    nhan(P, $P$, vt: "east", r: 0.08)
    content((0.2, 0.36), text(fill: mau.cam, $arrow(r)$))
    nhan((b + 0.08, 0.24), text(fill: mau.xanh, $arrow(r)'$), vt: "east", r: 0.1)
    nhan((0.55, 0), text(fill: mau.tim, $arrow(a)$), vt: "south", r: 0.08)
    nhan((b, 0), $O'$, vt: "south", r: 0.06)
  }
})
#let tn-3-7-de = _cau-hoc(false)
#let tn-3-7-giai = _cau-hoc(true)

// ---------------------------------------------------------------------------
// Đề 3 – Câu 10: tụ phẳng có bản động treo bằng lò xo.
// ---------------------------------------------------------------------------
#let _tu-lo-xo(giai) = hinh({
  import draw: *
  let w = 2.4
  tran((-0.5, 2.6), (0.5, 2.6))
  lo-xo((0, 2.6), (0, 1.05), vong: 7, rong: 0.34, dau: 0.18)
  ban((-w / 2, 0.9), (w / 2, 1.05), "+", n: 7)
  ban((-w / 2, 0), (w / 2, 0.15), "-", n: 7)
  for x in (-0.9, 0.9) { line((x, 0), (x, -0.25), stroke: 0.8pt) }
  line((-w / 2, -0.25), (w / 2, -0.25), stroke: 0.8pt)
  nhan((0.2, 1.85), $k_0$, vt: "east", r: 0.08)
  nhan((w / 2, 0.97), text(fill: mau.do, $+Q$), vt: "east", r: 0.08)
  nhan((w / 2, 0.07), text(fill: mau.xanh, $-Q$), vt: "east", r: 0.08)
  if giai {
    mt((0.55, 0.9), (0.55, 0.28), c: mau.do, w: 1.2pt)
    nhan((0.55, 0.55), text(fill: mau.do, $arrow(F)_e$), vt: "east", r: 0.12)
    mt((-0.55, 1.05), (-0.55, 1.67), c: mau.luc, w: 1.2pt)
    nhan((-0.55, 1.5), text(fill: mau.luc, $arrow(F)_k$), vt: "west", r: 0.12)
  }
})
#let tn-3-10-de = _tu-lo-xo(false)
#let tn-3-10-giai = _tu-lo-xo(true)

// ---------------------------------------------------------------------------
// Đề 4 – Câu 2 và Đề 5 – Câu 2: vành tích điện và hạt trên trục.
// ---------------------------------------------------------------------------
// Nửa sau của vành vẽ trước, trục và hạt, rồi nửa trước che lên trục.
#let _vanh-ngang(r, ve-truc) = {
  import draw: *
  let e = 0.36
  let cung(a, b) = range(41).map(i => { let g = a + (b - a) * i / 40; (r * calc.cos(g), r * e * calc.sin(g)) })
  line(..cung(0deg, 180deg), stroke: 2pt + mau.cam)
  ve-truc
  line(..cung(180deg, 360deg), stroke: 2pt + mau.cam)
}
// Vành nhìn nghiêng, trục nằm ngang.
#let _vanh-dung(giai) = hinh({
  import draw: *
  let (R, e, z) = (1.15, 0.36, 1.5)
  let cung(a, b) = range(41).map(i => { let g = a + (b - a) * i / 40; (R * e * calc.sin(g), R * calc.cos(g)) })
  line(..cung(180deg, 360deg), stroke: 2pt + mau.cam)
  line((-1.4, 0), (2.9, 0), stroke: 0.6pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan((2.9, 0), $z$, vt: "east", r: 0.05)
  line(..cung(0deg, 180deg), stroke: 2pt + mau.cam)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.06)
  line((0, 0), (0, R), stroke: 0.6pt, mark: _tr)
  nhan((0, R * 0.55), $R$, vt: "west", r: 0.06)
  nhan((0, R), text(fill: mau.cam, $Q$), vt: "north", r: 0.1)
  dt((z, 0), dau: "-", r: 0.14)
  nhan((z, 0), text(fill: mau.xanh, $q$), vt: "north-east", r: 0.16)
  if giai {
    mt((z - 0.14, 0), (z - 0.95, 0), c: mau.do, w: 1.3pt)
    nhan((z - 0.6, 0), text(fill: mau.do, $arrow(F)$), vt: "north", r: 0.08)
    kc((0, -0.1), (z, -0.1), $z$, d: -0.5)
  }
})
#let tn-4-2-de = _vanh-dung(false)
#let tn-4-2-giai = _vanh-dung(true)

#let _vanh-nang(giai) = hinh({
  import draw: *
  let (R, z) = (1.25, 1.35)
  _vanh-ngang(R, {
    line((0, -0.6), (0, if giai { 2.45 } else { 2.0 }), stroke: 0.6pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  })
  nhan((0, if giai { 2.45 } else { 2.0 }), $z$, vt: "west", r: 0.1)
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.08)
  line((0, 0), (R, 0), stroke: 0.6pt, mark: _tr)
  nhan((R * 0.5, 0), $R$, vt: "south", r: 0.05)
  nhan((-R, 0), text(fill: mau.cam, $Q$), vt: "west", r: 0.1)
  if giai {
    mt((0, z), (0, z + 0.75), c: mau.do, w: 1.3pt)
    nhan((0, z + 0.7), text(fill: mau.do, $q arrow(E)$), vt: "east", r: 0.1)
    mt((0, z), (0, z - 0.75), c: mau.dam, w: 1.3pt)
    nhan((0, z - 0.42), text(fill: mau.dam, $m arrow(g)$), vt: "west", r: 0.1)
  }
  dt((0, z), dau: "+", r: 0.14)
  nhan((0, z), text(fill: mau.do, $q$), vt: "east", r: 0.22)
})
#let tn-5-2-de = _vanh-nang(false)
#let tn-5-2-giai = _vanh-nang(true)
// Đồ thị E(z) trên trục vành, cực đại tại R/√2.
#let tn-5-2-do-thi = hinh({
  import draw: *
  let f = z => 4.6 * z / calc.pow(1 + z * z, 1.5)
  let (sx, zm) = (1.1, calc.sqrt(0.5))
  truc(x: (0, 3.9), y: (0, 2.2), nx: $z$, ny: $E$)
  let m = (zm * sx, f(zm))
  line((m.at(0), 0), m, (0, m.at(1)), stroke: dut)
  line(..ham(z => f(z), 0, 3.3, n: 70).map(p => (p.at(0) * sx, p.at(1))), stroke: 1.2pt + mau.do)
  diem(m)
  nhan((m.at(0), 0), $R\/sqrt(2)$, r: 0.1)
  nhan((0, m.at(1)), $E_max$, vt: "west", r: 0.08)
  nhan((0, 0), $O$, vt: "south-west", r: 0.06)
})

// ---------------------------------------------------------------------------
// Đề 4 – Câu 3: hai thanh tích điện thẳng hàng.
// ---------------------------------------------------------------------------
#let _hai-thanh(giai) = hinh({
  import draw: *
  let (l, a) = (2.0, 1.1)
  line((l, 0), (l + a, 0), stroke: dut)
  for x0 in (0, l + a) {
    rect((x0, -0.1), (x0 + l, 0.1), fill: nen.do, stroke: 0.7pt + mau.do)
    for i in range(6) { content((x0 + l * (i + 0.5) / 6, 0), text(size: 6.5pt, fill: mau.do, $+$)) }
  }
  if not giai {
    nhan((l / 2, 0.1), text(fill: mau.do, $lambda$), vt: "north")
    nhan((l + a + l / 2, 0.1), text(fill: mau.do, $lambda$), vt: "north")
    kc((0, -0.1), (l, -0.1), $l$, d: -0.3)
    kc((l, -0.1), (l + a, -0.1), $a$, d: -0.3)
    kc((l + a, -0.1), (2 * l + a, -0.1), $l$, d: -0.3)
  } else {
    let xq = l + a + 1.1
    rect((xq - 0.08, -0.12), (xq + 0.08, 0.12), fill: mau.cam, stroke: none)
    nhan((xq, 0.12), text(fill: mau.cam, $dif q = lambda dif x$), vt: "north")
    kc((l, -0.1), (xq, -0.1), $x$, d: -0.3)
    kc((0, -0.1), (xq, -0.1), $x + l$, d: -0.85)
    mt((2 * l + a, 0), (2 * l + a + 0.9, 0), c: mau.do)
    nhan((2 * l + a + 0.55, 0), text(fill: mau.do, $dif arrow(F)$), vt: "south", r: 0.1)
  }
})
#let tn-4-3-de = _hai-thanh(false)
#let tn-4-3-giai = _hai-thanh(true)

// ---------------------------------------------------------------------------
// Đề 4 – Câu 4: proton bắn vào hạt alpha tự do.
// ---------------------------------------------------------------------------
#let tn-4-4-giai = hinh({
  import draw: *
  for (y, t) in ((0, [Ban đầu]), (-1.2, [Gần nhất])) { content((-1.0, y), t, anchor: "east") }
  let hat(p, t, r) = { circle(p, radius: r, fill: nen.do, stroke: 0.8pt + mau.do); nhan(p, t, vt: "south", r: r + 0.05) }
  line((0, 0), (5.2, 0), stroke: dut)
  line((0, -1.2), (5.2, -1.2), stroke: dut)
  mt((0.14, 0), (1.0, 0), c: mau.xanh, ten: $v_0$, w: 1.1pt, vt: "north")
  hat((0, 0), $p$, 0.12); hat((4.4, 0), $alpha$, 0.19)
  nhan((4.4, 0.19), [đứng yên], vt: "north", r: 0.05)
  kc((2.4, -1.2), (3.4, -1.2), $d$, d: 0.35)
  mt((1.7, -1.2), (2.28, -1.2), c: mau.xanh, w: 1.1pt)
  mt((3.6, -1.2), (4.18, -1.2), c: mau.xanh, w: 1.1pt)
  nhan((1.95, -1.2), text(fill: mau.xanh, $u$), vt: "north", r: 0.08)
  nhan((3.95, -1.2), text(fill: mau.xanh, $u$), vt: "north", r: 0.08)
  hat((2.4, -1.2), $p$, 0.12); hat((3.4, -1.2), $alpha$, 0.19)
})

// ---------------------------------------------------------------------------
// Đề 4 – Câu 5: đĩa tích điện không đều σ = αs.
// ---------------------------------------------------------------------------
#let _dia-s(giai) = hinh({
  import draw: *
  let (R, e) = (1.5, 0.36)
  for i in range(8) {
    let f = 1 - i / 8
    circle((0, 0), radius: (R * f, R * e * f), fill: mau.xanh.lighten(92% - 60% * f), stroke: none)
  }
  circle((0, 0), radius: (R, R * e), stroke: 0.8pt + mau.xanh)
  if giai {
    circle((0, 0), radius: (0.95, 0.95 * e), stroke: 2.4pt + mau.cam)
    line((0, 0), (0.95, 0), stroke: 0.7pt, mark: _tr)
    nhan((0.5, 0), $s$, vt: "south", r: 0.04)
    line((0.93 * calc.cos(50deg), 0.93 * e * calc.sin(50deg)), (1.5, 0.95), stroke: 0.4pt + mau.cam)
    nhan((1.5, 0.95), text(fill: mau.cam, $dif q = alpha s dot 2 pi s dif s$), vt: "east", r: 0.04)
    diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.06)
  } else {
    line((0, 0), (0, 1.75), stroke: dut)
    diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.06)
    line((0, 0), (R, 0), stroke: 0.6pt, mark: _tr)
    nhan((R * 0.5, 0), $R$, vt: "south", r: 0.04)
    dt((0, 1.75), dau: "-", r: 0.12)
    mt((0, 1.63), (0, 1.0), c: mau.do, w: 1.1pt)
    nhan((0, 1.2), text(fill: mau.do, $arrow(v)_0$), vt: "east", r: 0.1)
    nhan((0, 1.75), [electron], vt: "east", r: 0.18)
  }
})
#let tn-4-5-de = _dia-s(false)
#let tn-4-5-giai = _dia-s(true)

// ---------------------------------------------------------------------------
// Đề 4 – Câu 7: dây trên trục ống trụ dày ρ = α/r (mặt cắt ngang).
// ---------------------------------------------------------------------------
#let _ong-day(giai) = hinh({
  import draw: *
  let (a, b) = (0.7, 1.6)
  circle((0, 0), radius: b, fill: nen.cam, stroke: 0.8pt + mau.cam)
  circle((0, 0), radius: a, fill: white, stroke: 0.8pt + mau.cam)
  circle((0, 0), radius: 0.07, fill: mau.do, stroke: none)
  nhan((0, 0), text(fill: mau.do, $lambda$), vt: "north", r: 0.1)
  if not giai {
    line((0, 0), cuc(a, 200deg), stroke: 0.6pt, mark: _tr)
    content(cuc(0.42, 228deg), $a$)
    line((0, 0), cuc(b, -40deg), stroke: 0.6pt, mark: _tr)
    content(cuc(1.2, -26deg), $b$)
    content(cuc(1.15, 90deg), text(fill: mau.cam, $rho = alpha\/r$))
  } else {
    let r = 1.2
    circle((0, 0), radius: r, stroke: (paint: mau.tim, dash: "dashed", thickness: 0.8pt))
    line((0, 0), cuc(r, -40deg), stroke: 0.7pt + mau.tim, mark: (end: "stealth", fill: mau.tim, scale: 0.45))
    content(cuc(0.92, -24deg), text(fill: mau.tim, $r$))
    for g in (30deg, 110deg, 150deg, 220deg) { mt(cuc(r, g), cuc(r + 0.75, g), c: mau.do, w: 0.9pt) }
    nhan(cuc(r + 0.75, 30deg), text(fill: mau.do, $arrow(E)$), vt: "east", r: 0.05)
    nhan(cuc(r, -90deg), text(fill: mau.tim, size: 7pt)[mặt Gauss], vt: "south", r: 0.55)
    line(cuc(r, -90deg), (0, -r - 0.52), stroke: 0.4pt + mau.tim)
  }
})
#let tn-4-7-de = _ong-day(false)
#let tn-4-7-giai = _ong-day(true)

// ---------------------------------------------------------------------------
// Đề 4 – Câu 8: hai vỏ cầu, vỏ trong nối đất qua lỗ nhỏ ở vỏ ngoài.
// ---------------------------------------------------------------------------
#let _vo-noi-dat(giai) = hinh({
  import draw: *
  let (r1, r2) = (0.6, 1.5)
  arc((0, 0), start: 4deg - 90deg, stop: 270deg - 4deg, radius: r2, anchor: "origin", stroke: 1.4pt + mau.do)
  circle((0, 0), radius: r1, stroke: 1.4pt + mau.xanh)
  line((0, -r1), (0, -r2 - 0.35), stroke: 0.7pt)
  for (i, w) in (0.22, 0.14, 0.06).enumerate() { line((-w, -r2 - 0.35 - 0.09 * i), (w, -r2 - 0.35 - 0.09 * i), stroke: 0.8pt) }
  line((0, 0), cuc(r1, 150deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.36, 195deg), $R_1$)
  line((0, 0), cuc(r2, 20deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.05, 34deg), $R_2$)
  diem((0, 0))
  nhan(cuc(r2, 90deg), text(fill: mau.do, $q_2$), vt: "north", r: 0.07)
  if giai {
    nhan(cuc(r1, 90deg), text(fill: mau.xanh, $q_1$), vt: "north", r: 0.07)
    line(cuc(r1, -20deg), (1.75, -0.55), stroke: 0.4pt + mau.xanh)
    nhan((1.75, -0.55), _nho(c: mau.xanh)[$V = 0$], vt: "east", r: 0.04)
  }
})
#let tn-4-8-de = _vo-noi-dat(false)
#let tn-4-8-giai = _vo-noi-dat(true)

// ---------------------------------------------------------------------------
// Đề 4 – Câu 9: nối hai tụ đã tích điện, các bản trái dấu.
// ---------------------------------------------------------------------------
#let _noi-tu(sau) = hinh({
  import draw: *
  let (w, h) = (2.8, 1.9)
  let tu(x, ten, tr, vt) = {
    for s in (-1, 1) { line((x - 0.3, h / 2 + s * 0.09), (x + 0.3, h / 2 + s * 0.09), stroke: 1.4pt) }
    for s in (-1, 1) { line((x, h / 2 + s * 0.09), (x, h / 2 + s * h / 2), stroke: 0.7pt) }
    nhan((x, h / 2), ten, vt: vt, r: 0.4)
    if not sau {
      let (c1, c2) = if tr == "+" { (mau.do, mau.xanh) } else { (mau.xanh, mau.do) }
      content((x - 0.2, h / 2 + 0.27), text(fill: c1, weight: "bold", if tr == "+" { $+$ } else { $-$ }))
      content((x - 0.2, h / 2 - 0.27), text(fill: c2, weight: "bold", if tr == "+" { $-$ } else { $+$ }))
    }
  }
  tu(0, $C_1$, "+", "west"); tu(w, $C_2$, "-", "east")
  line((0, 0), (w, 0), stroke: 0.7pt)
  line((0, h), (w / 2 - 0.3, h), stroke: 0.7pt)
  line((w / 2 + 0.3, h), (w, h), stroke: 0.7pt)
  for s in (-1, 1) { circle((w / 2 + s * 0.3, h), radius: 0.045, fill: white, stroke: 0.6pt) }
  line((w / 2 - 0.27, h + 0.02), (w / 2 + 0.25, h + 0.3), stroke: 0.9pt)
  nhan((w / 2, h), $K$, vt: "south", r: 0.1)
})
#let tn-4-9-de = _noi-tu(false)

// ---------------------------------------------------------------------------
// Đề 4 – Câu 10: tụ phẳng chứa ba tấm điện môi.
// ---------------------------------------------------------------------------
#let tn-4-10-de = hinh({
  import draw: *
  let (w, h) = (3.2, 1.3)
  rect((0, 0), (w / 2, h), fill: nen.xanh, stroke: 0.6pt + mau.xanh)
  rect((w / 2, h / 2), (w, h), fill: nen.vang, stroke: 0.6pt + mau.vang)
  rect((w / 2, 0), (w, h / 2), fill: nen.luc, stroke: 0.6pt + mau.luc)
  for y in (0, h) { line((-0.1, y), (w + 0.1, y), stroke: 2pt) }
  content((w / 4, h / 2), $kappa_1$)
  content((0.75 * w, 0.75 * h), $kappa_2$)
  content((0.75 * w, 0.25 * h), $kappa_3$)
  kc((-0.15, 0), (-0.15, h), $d$, d: 0.25)
  kc((w + 0.15, h / 2), (w + 0.15, h), $d\/2$, d: -0.25)
  kc((w + 0.15, 0), (w + 0.15, h / 2), $d\/2$, d: -0.25)
  kc((0, -0.05), (w / 2, -0.05), $A\/2$, d: -0.25)
  kc((w / 2, -0.05), (w, -0.05), $A\/2$, d: -0.25)
})

// ---------------------------------------------------------------------------
// Đề 5 – Câu 1: thanh trên trục y, điểm P đối diện một đầu thanh.
// ---------------------------------------------------------------------------
#let _thanh-dau(giai) = hinh({
  import draw: *
  let (a, x) = (2.0, 1.5)
  truc(x: (-0.3, if giai { 3.6 } else { 2.5 }), y: (if giai { -1.1 } else { -0.35 }, 2.6))
  rect((-0.09, 0), (0.09, a), fill: nen.do, stroke: 0.7pt + mau.do)
  for i in range(6) { content((0, a * (i + 0.5) / 6), text(size: 6.5pt, fill: mau.do, $+$)) }
  line((0.09, a), (x, 0), stroke: dut)
  if not giai {
    diem((x, 0), ten: $P$, vt: "south")
    nhan((x / 2, 0), $x$, vt: "south", r: 0.08)
    kc((-0.09, 0), (-0.09, a), $a$, d: 0.3)
  } else {
    let (ex, ey) = (1.5, 0.75)
    nhan((x / 2, 0), $x$, vt: "south", r: 0.08)
    nhan((x / 2 + 0.05, a / 2), $d$, vt: "east", r: 0.14)
    mt((x, 0), (x + ex, 0), c: mau.cam, w: 1pt)
    nhan((x + ex, 0), text(fill: mau.cam, $arrow(E)_x$), vt: "north", r: 0.1)
    mt((x, 0), (x, -ey), c: mau.xanh, w: 1pt)
    nhan((x, -ey), text(fill: mau.xanh, $arrow(E)_y$), vt: "south", r: 0.06)
    line((x + ex, 0), (x + ex, -ey), (x, -ey), stroke: dut)
    mt((x, 0), (x + ex, -ey), c: mau.do, w: 1.4pt)
    nhan((x + ex, -ey), text(fill: mau.do, $arrow(E)$), vt: "east", r: 0.08)
    goc((x, 0), 0.75, -calc.atan(0.5), 0deg, ten: $beta$, rt: 0.18)
    diem((x, 0)); nhan((x, 0), $P$, vt: "north", r: 0.08)
  }
})
#let tn-5-1-de = _thanh-dau(false)
#let tn-5-1-giai = _thanh-dau(true)

// ---------------------------------------------------------------------------
// Đề 5 – Câu 3: dây dài uốn cong một phần tư đường tròn.
// ---------------------------------------------------------------------------
#let _day-uon(giai) = hinh({
  import draw: *
  let (R, L) = if giai { (1.75, 1.6) } else { (1.2, 1.6) }
  let net = 2pt + mau.cam
  line((-R, L), (-R, 0), stroke: net)
  arc((0, 0), start: 180deg, stop: 270deg, radius: R, anchor: "origin", stroke: net)
  line((0, -R), (L, -R), stroke: net)
  line((-R, L), (-R, L + 0.45), stroke: (paint: mau.cam, thickness: 2pt, dash: "dotted"))
  line((L, -R), (L + 0.45, -R), stroke: (paint: mau.cam, thickness: 2pt, dash: "dotted"))
  line((0, 0), (-R, 0), stroke: dut)
  line((0, 0), (0, -R), stroke: dut)
  diem((-R, 0)); nhan((-R, 0), $A$, vt: "west", r: 0.12)
  diem((0, -R)); nhan((0, -R), $B$, vt: "south", r: 0.12)
  nhan((-R, L - 0.2), text(fill: mau.cam, $lambda$), vt: "west", r: 0.12)
  if not giai {
    diem((0, 0)); nhan((0, 0), $O$, vt: "north-east", r: 0.06)
    nhan((-R / 2, 0), $R$, vt: "north", r: 0.06)
    nhan((0, -R / 2), $R$, vt: "east", r: 0.08)
  } else {
    let s = 0.8
    mt((0, 0), (s, s), c: mau.do, w: 1.5pt)
    nhan((s, s), text(fill: mau.do, $arrow(E)_"cung"$), vt: "north-east", r: 0.05)
    mt((0, 0), (-s, 0), c: mau.xanh, w: 0.9pt)
    mt((0, 0), (0, -s), c: mau.luc, w: 0.9pt)
    mt((0, 0.0), (s, 0), c: mau.luc, w: 0.9pt)
    mt((0, 0), (0, s), c: mau.xanh, w: 0.9pt)
    nhan((s, 0), text(fill: mau.luc, size: 7pt)[dây $A$ ($perp$)], vt: "east", r: 0.06)
    nhan((0, -s), text(fill: mau.luc, size: 7pt)[dây $A$ ($parallel$)], vt: "east", r: 0.06)
    nhan((0, s), text(fill: mau.xanh, size: 7pt)[dây $B$ ($perp$)], vt: "north", r: 0.06)
    nhan((-s + 0.0, 0), text(fill: mau.xanh, size: 7pt)[dây $B$ ($parallel$)], vt: "north", r: 0.1)
    diem((0, 0))
  }
})
#let tn-5-3-de = _day-uon(false)
#let tn-5-3-giai = _day-uon(true)

// ---------------------------------------------------------------------------
// Đề 5 – Câu 4: electron giữa dây và ống trụ đồng trục.
// ---------------------------------------------------------------------------
#let tn-5-4-de = hinh({
  import draw: *
  let (a, b) = (0.125, 2.0)
  circle((0, 0), radius: b, fill: rgb("#eff6ff"), stroke: 1.2pt + mau.xanh)
  circle((0, 0), radius: a, fill: nen.do, stroke: 1pt + mau.do)
  nhan((0, 0), text(fill: mau.do, $+$), vt: "west", r: 0.16)
  nhan(cuc(b, 45deg), text(fill: mau.xanh, $-$), vt: "north-east", r: 0.05)
  line((a, 0), (b, 0), stroke: dut)
  dt((1.0, 0), dau: "-", r: 0.11)
  mt((0.89, 0), (0.4, 0), c: mau.do, w: 1pt)
  diem((0.25, 0))
  nhan((0.28, 0), $N$, vt: "south", r: 0.1)
  nhan((1.0, 0), $M$, vt: "south", r: 0.16)
  line((0, 0), cuc(b, 130deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.95, 116deg), $b$)
})

// ---------------------------------------------------------------------------
// Đề 5 – Câu 5: ba hạt ở ba đỉnh tam giác đều.
// ---------------------------------------------------------------------------
#let tn-5-5-de = hinh({
  import draw: *
  let r = 0.85
  let P = (90deg, 210deg, 330deg).map(g => cuc(r, g))
  line(..P, close: true, stroke: dut)
  for (i, g) in (90deg, 210deg, 330deg).enumerate() {
    mt(cuc(r, g), cuc(r + 0.7, g), c: mau.xanh, w: 1.1pt)
    dt(P.at(i), dau: "+", r: 0.14)
  }
  nhan(cuc(r + 0.45, 90deg), text(fill: mau.xanh, $arrow(v)$), vt: "east", r: 0.1)
  nhan((P.at(1).at(0) / 2 + P.at(2).at(0) / 2, P.at(1).at(1)), $a$, vt: "south", r: 0.08)
  nhan(P.at(0), $m, q$, vt: "west", r: 0.2)
})

// ---------------------------------------------------------------------------
// Đề 5 – Câu 7: electron trong quả cầu điện tích dương.
// ---------------------------------------------------------------------------
#let tn-5-7-giai = hinh({
  import draw: *
  let (R, r) = (1.6, 0.95)
  circle((0, 0), radius: R, fill: nen.do, stroke: 0.8pt + mau.do)
  circle((0, 0), radius: r, stroke: (paint: mau.tim, dash: "dashed", thickness: 0.8pt))
  line((0, 0), cuc(R, 140deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.28, 128deg), $R$)
  diem((0, 0)); nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  let E = cuc(r, 25deg)
  line((0, 0), E, stroke: dut)
  mt(E, cuc(r * 0.3, 25deg), c: mau.do, w: 1.3pt)
  nhan(cuc(r * 0.45, 25deg), text(fill: mau.do, $arrow(F)$), vt: "north-west", r: 0.08)
  dt(E, dau: "-", r: 0.12)
  nhan(E, $-e$, vt: "east", r: 0.15)
  content(cuc(1.28, 70deg), text(fill: mau.do, $+e$))
  content(cuc(r + 0.28, -90deg), text(fill: mau.tim, size: 7pt)[mặt Gauss])
  content((0.5, -0.04), text(fill: mau.tim, $r$))
})

// ---------------------------------------------------------------------------
// Đề 5 – Câu 8: mặt phẳng tích điện và tấm dày.
// ---------------------------------------------------------------------------
#let _tam-mat(giai) = hinh({
  import draw: *
  let (d, h, x0) = if giai { (3.2, 1.1, 0.9) } else { (1.8, 1.0, 1.2) }
  truc(o: (0, 0), x: (-x0 - 0.5, d + 0.9), y: none)
  rect((0, -h), (d, h), fill: nen.do, stroke: 0.7pt + mau.do)
  line((-0.02, 0), (d + 0.7, 0), stroke: 0.5pt + luma(40%))
  line((-x0, -h), (-x0, h), stroke: 2pt + mau.xanh)
  nhan((-x0, h), text(fill: mau.xanh, $sigma < 0$), vt: "north", r: 0.06)
  content((if giai { 0.17 } else { 0.5 } * d, h - 0.25), text(fill: mau.do, $rho > 0$))
  nhan((0, 0), $O$, vt: "south-west", r: 0.05)
  kc((0, -h), (d, -h), $d$, d: -0.3)
  if giai {
    let (x, y) = (0.75 * d, 0.38)
    line((x, -h), (x, h), stroke: (paint: mau.tim, dash: "dashed", thickness: 0.7pt))
    mt((x, y), (x + 1.2, y), c: mau.do, w: 1.2pt)
    mt((x, y), (x - 0.4, y), c: mau.cam, w: 1.2pt)
    mt((x - 0.4, y), (x - 1.2, y), c: mau.xanh, w: 1.2pt)
    nhan((x + 1.2, y), text(fill: mau.do, $E_1$), vt: "east", r: 0.05)
    nhan((x - 0.22, y), text(fill: mau.cam, $E_2$), vt: "north", r: 0.07)
    nhan((x - 0.85, y), text(fill: mau.xanh, $E_3$), vt: "north", r: 0.07)
    diem((x, y)); diem((x, 0)); nhan((x, 0), $x$, vt: "south-west", r: 0.05)
    content((x / 2, -0.55), _nho(c: mau.do)[phần (1)])
    content(((x + d) / 2, -0.55), _nho(c: mau.cam)[(2)])
  }
})
#let tn-5-8-de = _tam-mat(false)
#let tn-5-8-giai = _tam-mat(true)

// ---------------------------------------------------------------------------
// Đề 5 – Câu 9: quả cầu kim loại bọc lớp điện môi.
// ---------------------------------------------------------------------------
#let tn-5-9-de = hinh({
  import draw: *
  let (R, b) = (0.6, 1.6)
  circle((0, 0), radius: b, fill: nen.vang, stroke: 0.8pt + mau.vang)
  circle((0, 0), radius: R, fill: luma(82%), stroke: 0.8pt + luma(30%))
  line((0, 0), cuc(R, 150deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.36, 200deg), $R$)
  line((0, 0), cuc(b, -35deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.15, -22deg), $b$)
  diem((0, 0))
  content(cuc(1.1, 90deg), text(fill: mau.vang, $kappa$))
  nhan(cuc(R, 48deg), text(fill: mau.do, $q$), vt: "north-east", r: 0.02)
})

// ---------------------------------------------------------------------------
// Đề 5 – Câu 10: hiệu điện thế lớn nhất của tụ trụ theo bán kính lõi.
// ---------------------------------------------------------------------------
#let tn-5-10-de = hinh({
  import draw: *
  let (a, b) = (0.55, 1.5)
  circle((0, 0), radius: b, fill: rgb("#eff6ff"), stroke: 1.3pt + mau.xanh)
  circle((0, 0), radius: a, fill: luma(85%), stroke: 1pt + luma(30%))
  line((0, 0), cuc(a, 150deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.34, 205deg), $a$)
  line((0, 0), cuc(b, -35deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.05, -20deg), $b$)
  diem((0, 0))
})
#let tn-5-10-giai = hinh({
  import draw: *
  let (sx, sy) = (3.6, 5.0)
  let f = x => -x * calc.ln(x)
  let xm = calc.exp(-1)
  truc(x: (0, 4.3), y: (0, 2.4), nx: $a$, ny: $U_max$)
  line((xm * sx, 0), (xm * sx, xm * sy), (0, xm * sy), stroke: dut)
  line((0, 0), ..ham(f, 0.005, 1, n: 80).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1.2pt + mau.do)
  diem((xm * sx, xm * sy))
  nhan((xm * sx, 0), $b\/e$, r: 0.1)
  nhan((sx, 0), $b$, r: 0.1)
  nhan((0, xm * sy), $E_d b\/e$, vt: "west", r: 0.08)
  nhan((0, 0), $O$, vt: "south-west", r: 0.06)
})

// ---------------------------------------------------------------------------
// Đề 6 – Câu 1: ba hạt trượt trên vòng tròn nhẵn.
// ---------------------------------------------------------------------------
#let _ba-hat-vong(giai) = hinh({
  import draw: *
  let R = 1.35
  let (A, B, C) = (cuc(R, 90deg), cuc(R, 190deg), cuc(R, -10deg))
  circle((0, 0), radius: R, stroke: 1.2pt + luma(45%))
  line(A, B, C, close: true, stroke: dut)
  goc(A, 0.5, -130deg, -50deg, ten: $80 degree$, rt: 0.24)
  diem((0, 0)); nhan((0, 0), $O$, vt: "north", r: 0.06)
  if giai {
    line((0, 0), cuc(R + 1.9, -10deg), stroke: (paint: luma(55%), dash: "dotted", thickness: 0.8pt))
    let tt(l) = (C.at(0) + l * calc.cos(80deg), C.at(1) + l * calc.sin(80deg))
    line(tt(-1.0), tt(1.0), stroke: (paint: mau.luc, dash: "dashed", thickness: 0.7pt))
    nhan(tt(1.0), text(fill: mau.luc, size: 7pt)[tiếp tuyến], vt: "east", r: 0.06)
    mt(C, (C.at(0) + 1.7, C.at(1)), c: mau.do, w: 1.2pt)
    nhan((C.at(0) + 1.7, C.at(1)), text(fill: mau.do, $arrow(F)_2$), vt: "north", r: 0.08)
    mt(C, (C.at(0) + 0.55 * calc.cos(50deg), C.at(1) - 0.55 * calc.sin(50deg)), c: mau.xanh, w: 1.2pt)
    nhan((C.at(0) + 0.55 * calc.cos(50deg), C.at(1) - 0.55 * calc.sin(50deg)), text(fill: mau.xanh, $arrow(F)_1$), vt: "south-east", r: 0.04)
  }
  dt(A, r: 0.12, ten: $q$, vt: "north")
  dt(B, r: 0.17, ten: $Q$, vt: "west")
  dt(C, r: 0.17)
  nhan(C, $Q$, vt: if giai { "south-west" } else { "east" }, r: if giai { 0.16 } else { 0.22 })
})
#let tn-6-1-de = _ba-hat-vong(false)
#let tn-6-1-giai = _ba-hat-vong(true)

// ---------------------------------------------------------------------------
// Đề 6 – Câu 2: con lắc khi bật đột ngột điện trường ngang.
// ---------------------------------------------------------------------------
#let _lac(giai) = hinh({
  import draw: *
  let (L, g) = (1.9, 30deg)
  tran((-0.6, 0), (0.6, 0))
  for y in (-0.5, -1.1, -1.7) { mt((-1.5, y), (-0.8, y), c: mau.cam, w: 0.9pt) }
  nhan((-1.15, -0.5), text(fill: mau.cam, $arrow(E)$), vt: "north", r: 0.06)
  let (A, B) = ((0, -L), (L * calc.sin(g), -L * calc.cos(g)))
  if giai {
    line((0, 0), A, stroke: dut)
    line((0, 0), B, stroke: 0.8pt)
    arc((0, 0), start: -90deg, stop: -30deg, radius: L, anchor: "origin", stroke: dut)
    goc((0, 0), 0.6, -90deg, -60deg, ten: $theta_0$, rt: 0.22)
    mt(B, (B.at(0) + 0.58, B.at(1)), c: mau.do, w: 1.2pt)
    nhan((B.at(0) + 0.58, B.at(1)), text(fill: mau.do, $q arrow(E)$), vt: "east", r: 0.06)
    mt(B, (B.at(0), B.at(1) - 1.0), c: mau.dam, w: 1.2pt)
    nhan((B.at(0), B.at(1) - 1.0), text(fill: mau.dam, $m arrow(g)$), vt: "west", r: 0.08)
    line((B.at(0), B.at(1) - 1.0), (B.at(0) + 0.58, B.at(1) - 1.0), (B.at(0) + 0.58, B.at(1)), stroke: dut)
    line(B, (B.at(0) + 0.58, B.at(1) - 1.0), stroke: (paint: mau.tim, dash: "dashed", thickness: 0.8pt))
    circle(A, radius: 0.12, stroke: dut)
    dt(B, r: 0.13)
  } else {
    line((0, 0), A, stroke: 0.8pt)
    dt(A, r: 0.13)
    nhan(A, $m, q$, vt: "east", r: 0.2)
    nhan((0, -L / 2), $l$, vt: "east", r: 0.08)
  }
})
#let tn-6-2-de = _lac(false)
#let tn-6-2-giai = _lac(true)

// ---------------------------------------------------------------------------
// Đề 6 – Câu 3: mặt phẳng rộng có lỗ tròn.
// ---------------------------------------------------------------------------
#let _binh-hanh(x0: 0, y0: 0, lo: none) = {
  import draw: *
  let P(x, y) = (x0 + x + 0.45 * y, y0 + 0.5 * y)
  line(P(-1.5, -0.9), P(1.5, -0.9), P(1.5, 0.9), P(-1.5, 0.9), close: true, fill: nen.do, stroke: 0.7pt + mau.do)
  if lo != none { circle((x0, y0), radius: (0.62, 0.26), fill: lo, stroke: 0.8pt + mau.do) }
}
#let tn-6-3-de = hinh({
  import draw: *
  _binh-hanh(lo: white)
  diem((0, 0)); nhan((0, 0), $O$, vt: "west", r: 0.05)
  line((0, 0), (0, 1.5), stroke: 0.6pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  line((0, 0), (0.62, 0), stroke: 0.6pt, mark: _tr)
  nhan((0.36, 0), $a$, vt: "south", r: 0.02)
  diem((0, 1.0)); nhan((0, 1.0), $P$, vt: "east", r: 0.08)
  nhan((0, 0.72), $z$, vt: "west", r: 0.08)
  content((0.95, -0.28), text(fill: mau.do, $sigma$))
})
#let tn-6-3-giai = hinh({
  import draw: *
  _binh-hanh(x0: 0, lo: white)
  content((2.25, 0), text(size: 12pt, $=$))
  _binh-hanh(x0: 4.5)
  content((4.5, 0), text(fill: mau.do, $sigma$))
  content((6.75, 0), text(size: 12pt, $+$))
  circle((8.0, 0), radius: (0.62, 0.26), fill: nen.xanh, stroke: 0.8pt + mau.xanh)
  content((8.0, 0), text(fill: mau.xanh, $-sigma$))
  mt((0, 0.35), (0, 0.95), c: mau.do, w: 1.2pt)
  nhan((0, 0.85), text(fill: mau.do, $E$), vt: "east", r: 0.08)
  mt((4.5, 0.35), (4.5, 1.35), c: mau.do, w: 1.2pt)
  nhan((4.5, 1.2), text(fill: mau.do, $sigma\/2 epsilon_0$), vt: "east", r: 0.08)
  mt((8.0, 1.0), (8.0, 0.6), c: mau.xanh, w: 1.2pt)
  nhan((8.0, 0.85), text(fill: mau.xanh, $E_"đĩa"$), vt: "east", r: 0.08)
})

// ---------------------------------------------------------------------------
// Đề 6 – Câu 4: mặt xung quanh hình nón.
// ---------------------------------------------------------------------------
#let _non(giai) = hinh({
  import draw: *
  let (R, h, e) = (1.2, 1.6, 0.26)
  let ell(y, r, a0, a1) = range(41).map(i => { let g = a0 + (a1 - a0) * i / 40; (r * calc.cos(g), y + r * e * calc.sin(g)) })
  line((-R, 0), (0, h), (R, 0), ..ell(0, R, 0deg, -180deg), close: true, fill: nen.cam, stroke: none)
  line(..ell(0, R, 0deg, 180deg), stroke: (paint: mau.cam, dash: "dashed", thickness: 0.7pt))
  line(..ell(0, R, 180deg, 360deg), stroke: 0.9pt + mau.cam)
  line((-R, 0), (0, h), (R, 0), stroke: 0.9pt + mau.cam)
  diem((0, h)); nhan((0, h), $S$, vt: "north", r: 0.08)
  if giai {
    let f = 0.62
    line(..ell(h * (1 - f), R * f, 180deg, 360deg), stroke: 2.2pt + mau.do)
    line(..ell(h * (1 - f), R * f, 0deg, 180deg), stroke: (paint: mau.do, dash: "dashed", thickness: 1pt))
    kc((0, h), (R * f, h * (1 - f)), $s$, d: 0.28)
    nhan((-R * f, h * (1 - f)), text(fill: mau.do, size: 7pt)[$dif q = sigma dot 2 pi (s sin alpha) dif s$], vt: "west", r: 0.12)
    line((0, h), (0, 0), stroke: dut)
    goc((0, h), 0.45, -90deg, -90deg + calc.atan(R / h), ten: $alpha$, rt: 0.17)
  } else {
    line((0, h), (0, 0), stroke: dut)
    line((0, 0), (R, 0), stroke: 0.6pt, mark: _tr)
    diem((0, 0))
    nhan((R * 0.55, 0), $R$, vt: "north", r: 0.04)
    nhan((0, h * 0.4), $h$, vt: "west", r: 0.06)
    content((-0.6, 0.02), text(fill: mau.cam, $sigma$))
  }
})
#let tn-6-4-de = _non(false)
#let tn-6-4-giai = _non(true)

// ---------------------------------------------------------------------------
// Đề 6 – Câu 5: electron quay quanh dây dài tích điện (nhìn dọc theo dây).
// ---------------------------------------------------------------------------
#let tn-6-5-de = hinh({
  import draw: *
  let (r1, r2) = (0.55, 1.65)
  circle((0, 0), radius: r1, stroke: 0.9pt + mau.xanh)
  circle((0, 0), radius: r2, stroke: (paint: mau.xanh, dash: "dashed", thickness: 0.9pt))
  circle((0, 0), radius: 0.08, fill: mau.do, stroke: none)
  nhan((0, 0), text(fill: mau.do, $lambda$), vt: "west", r: 0.1)
  line((0.05, 0), cuc(r2, -35deg), stroke: 0.6pt, mark: _tr)
  content(cuc(1.15, -22deg), $r_2$)
  line((0.02, 0.05), cuc(r1, 75deg), stroke: 0.6pt, mark: _tr)
  content(cuc(0.36, 40deg), $r_1$)
  dt(cuc(r1, 180deg), dau: "-", r: 0.1)
  mt(cuc(r1, 180deg, o: (0, 0.1)), cuc(r1, 180deg, o: (0, 0.62)), c: mau.do, w: 1pt)
  nhan(cuc(r1, 180deg, o: (0, 0.55)), text(fill: mau.do, $arrow(v)$), vt: "west", r: 0.08)
})

// ---------------------------------------------------------------------------
// Đề 6 – Câu 6: chuỗi ion xen kẽ dài vô hạn.
// ---------------------------------------------------------------------------
#let tn-6-6-de = hinh({
  import draw: *
  let a = 0.95
  line((-2.55 * a, 0), (2.55 * a, 0), stroke: dut)
  for i in range(-2, 3) { dt((i * a, 0), dau: if calc.even(i) { "+" } else { "-" }, r: 0.19) }
  circle((0, 0), radius: 0.29, stroke: 0.8pt + mau.tim)
  kc((0, -0.1), (a, -0.1), $a$, d: -0.4)
  kc((a, -0.1), (2 * a, -0.1), $a$, d: -0.4)
  for s in (-1, 1) { content((s * 2.8 * a, 0), $dots.c$) }
  nhan((0, 0.29), text(fill: mau.tim, size: 7pt)[ion đang xét], vt: "north", r: 0.06)
})

// ---------------------------------------------------------------------------
// Đề 6 – Câu 7: điện trường khí quyển.
// ---------------------------------------------------------------------------
#let _khi-quyen(giai) = hinh({
  import draw: *
  let (w, h) = (3.4, 1.9)
  rect((0, 0), (w, h + 0.5), fill: rgb("#eff6ff"), stroke: none)
  rect((0, -0.22), (w, 0), fill: rgb("#d6c7a8"), stroke: none)
  line((0, 0), (w, 0), stroke: 1pt)
  line((0, h), (w, h), stroke: dut)
  let xs = if giai { (0.95, 1.7, 2.45) } else { (0.5, 1.3, 2.1, 2.9) }
  for x in xs {
    mt((x, h + 0.14), (x, h - 0.14), c: mau.do, w: 1pt)
    mt((x, 0.92), (x, 0.08), c: mau.do, w: 1pt)
  }
  nhan((w, h), text(fill: mau.do, $E_2$), vt: "east", r: 0.15)
  nhan((w, 0.5), text(fill: mau.do, $E_1$), vt: "east", r: 0.15)
  kc((-0.1, 0), (-0.1, h), $h$, d: 0.25)
  if giai {
    let td = (paint: mau.tim, dash: "dashed", thickness: 0.9pt)
    rect((0.6, 0.06), (2.8, h), stroke: td)
    content((1.7, 1.28), text(fill: mau.tim)[$rho$, đáy $S$])
  }
})
#let tn-6-7-de = _khi-quyen(false)
#let tn-6-7-giai = _khi-quyen(true)

// ---------------------------------------------------------------------------
// Đề 6 – Câu 8: hộp lập phương trong điện trường không đều.
// ---------------------------------------------------------------------------
#let tn-6-8-de = hinh({
  import draw: *
  let (a, dx, dy) = (1.25, 0.5, 0.38)
  line((0, 0), (3.9, 0), stroke: 0.6pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan((3.9, 0), $x$, vt: "east", r: 0.05)
  line((0, 0), (0, 1.9), stroke: 0.6pt + luma(40%), mark: (end: "stealth", fill: luma(40%), scale: 0.5))
  nhan((0, 1.9), $y$, vt: "north", r: 0.05)
  nhan((0, 0), $O$, vt: "south-west", r: 0.04)
  let (p, q) = ((a, 0), (2 * a, a))
  line((a + dx, dy), (a + dx, a + dy), stroke: dut)
  line((a + dx, dy), (2 * a + dx, dy), stroke: dut)
  line((a, 0), (a + dx, dy), stroke: dut)
  line((2 * a, 0), (2 * a + dx, dy), (2 * a + dx, a + dy), (2 * a, a), close: true, fill: nen.vang.transparentize(40%), stroke: 0.8pt + mau.vang)
  rect(p, q, stroke: 0.8pt + mau.vang)
  line((a, a), (a + dx, a + dy), (2 * a + dx, a + dy), stroke: 0.8pt + mau.vang)
  mt((0.55, 0.75), (1.1, 0.75), c: mau.do, w: 1.1pt)
  mt((2 * a + dx + 0.08, 0.95), (2 * a + dx + 0.86, 0.95), c: mau.do, w: 1.1pt)
  nhan((2 * a + dx + 0.5, 0.95), text(fill: mau.do, $arrow(E)$), vt: "north", r: 0.08)
  nhan((a, 0), $a$, vt: "south", r: 0.1)
  nhan((2 * a, 0), $2 a$, vt: "south", r: 0.1)
})

// ---------------------------------------------------------------------------
// Đề 6 – Câu 9: cảm biến mức nhiên liệu kiểu tụ điện.
// ---------------------------------------------------------------------------
#let tn-6-9-de = hinh({
  import draw: *
  let (w, H, h) = (2.0, 2.1, 0.95)
  rect((0, 0), (w, h), fill: nen.vang, stroke: none)
  line((0, H + 0.25), (0, 0), (w, 0), (w, H + 0.25), stroke: 1.2pt + luma(35%))
  line((0, h), (w, h), stroke: 0.7pt + mau.vang)
  for x in (0.75, 1.25) { rect((x - 0.05, 0.06), (x + 0.05, H), fill: luma(45%), stroke: none) }
  line((0.75, H), (0.75, H + 0.5), stroke: 0.7pt)
  line((1.25, H), (1.25, H + 0.5), stroke: 0.7pt)
  for x in (0.75, 1.25) { circle((x, H + 0.54), radius: 0.045, fill: white, stroke: 0.6pt) }
  kc((w + 0.05, 0), (w + 0.05, H), $H$, d: -0.6)
  kc((w + 0.05, 0), (w + 0.05, h), $h$, d: -0.22)
  content((0.36, 0.45), text(fill: mau.vang, $kappa$))
})

// ---------------------------------------------------------------------------
// Đề 6 – Câu 10: thang tụ dài vô hạn.
// ---------------------------------------------------------------------------
#let _tu-d(x, y, ten) = {
  draw.rect((x - 0.05, y - 0.09), (x + 0.05, y + 0.09), fill: white, stroke: none)
  for s in (-1, 1) { draw.line((x - 0.24, y + s * 0.09), (x + 0.24, y + s * 0.09), stroke: 1.3pt) }
  nhan((x + 0.24, y), ten, vt: "east", r: 0.03)
}
#let tn-6-10-de = hinh({
  import draw: *
  let (b, h) = (1.35, 1.3)
  let n = 3
  line((0, h), (n * b + 0.35, h), stroke: 0.7pt)
  line((0, 0), (n * b + 0.35, 0), stroke: 0.7pt)
  for i in range(n) {
    line(((i + 1) * b, 0), ((i + 1) * b, h), stroke: 0.7pt)
    _tu-n((i + 0.5) * b, h, $C_1$)
    _tu-d((i + 1) * b, h / 2, $C_2$)
    diem(((i + 1) * b, 0)); diem(((i + 1) * b, h))
  }
  for y in (0, h) {
    circle((0, y), radius: 0.05, fill: white, stroke: 0.6pt)
    content((n * b + 0.62, y), $dots.c$)
  }
  nhan((0, h), $A$, vt: "west", r: 0.08)
  nhan((0, 0), $B$, vt: "west", r: 0.08)
})
#let tn-6-10-giai = hinh({
  import draw: *
  let (b, h) = (1.5, 1.3)
  line((0, h), (2 * b, h), (2 * b, 0), (0, 0), stroke: 0.7pt)
  line((b, 0), (b, h), stroke: 0.7pt)
  _tu-n(b / 2, h, $C_1$)
  _tu-d(b, h / 2, $C_2$)
  _tu-d(2 * b, h / 2, text(fill: mau.tim, $C_x$))
  diem((b, 0)); diem((b, h))
  for y in (0, h) { circle((0, y), radius: 0.05, fill: white, stroke: 0.6pt) }
  nhan((0, h), $A$, vt: "west", r: 0.08)
  nhan((0, 0), $B$, vt: "west", r: 0.08)
})
