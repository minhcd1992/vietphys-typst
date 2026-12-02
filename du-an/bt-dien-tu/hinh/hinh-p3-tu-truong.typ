// Hình CeTZ cho Phần 3: Từ trường. Quy ước: +x sang phải, +y lên trên, +z hướng ra khỏi trang.
#import "cong-cu.typ": *

#let _day-dut = (dash: "dashed", thickness: 0.5pt, paint: luma(35%))
// Ký hiệu dấu cộng trong vòng tròn như bản gốc (vector vuông góc và đi vào mặt phẳng hình).
#let _cong-tron(p, r: 0.3, c: black) = {
  draw.circle(p, radius: r, fill: white, stroke: 0.8pt + c)
  draw.line((p.at(0) - r, p.at(1)), (p.at(0) + r, p.at(1)), stroke: 0.8pt + c)
  draw.line((p.at(0), p.at(1) - r), (p.at(0), p.at(1) + r), stroke: 0.8pt + c)
}
// Hệ trục nhỏ x, y và z hướng ra khỏi trang, gốc tại o.
#let _he-truc(o) = {
  let m = (end: "stealth", fill: luma(35%), scale: 0.45)
  draw.line(o, (o.at(0) + 0.7, o.at(1)), stroke: 0.5pt + luma(35%), mark: m)
  draw.line(o, (o.at(0), o.at(1) + 0.7), stroke: 0.5pt + luma(35%), mark: m)
  nhan((o.at(0) + 0.7, o.at(1)), text(size: 7pt, $x$), vt: "east", r: 0.04)
  nhan((o.at(0), o.at(1) + 0.7), text(size: 7pt, $y$), vt: "north", r: 0.04)
  vt-ra(o, r: 0.09, c: luma(35%))
  nhan(o, text(size: 7pt, $z$), vt: "south-west", r: 0.1)
}

// ---------------------------------------------------------------------------
// Bài 3.3: dây 1 nằm trong mặt phẳng hình, dây 2 vuông góc mặt phẳng hình tại B. Tỉ lệ 2 đơn vị = 1 cm.
// ---------------------------------------------------------------------------
#let _hai-day-3-3(giai) = hinh({
  import draw: *
  let (M1, A, M2, B) = ((-2, 0), (0, 0), (2, 0), (4, 0))
  if giai {
    // Đường sức của dây 2: các đường tròn tâm B, chiều kim đồng hồ (dòng đi vào trang).
    arc(B, start: 120deg, stop: 240deg, radius: 2, anchor: "origin", stroke: (paint: rgb("#c4b5fd"), dash: "dashed", thickness: 0.6pt))
    arc(B, start: 160deg, stop: 200deg, radius: 6, anchor: "origin", stroke: (paint: rgb("#c4b5fd"), dash: "dashed", thickness: 0.6pt))
    chieu(cuc(2, 228deg, o: B), 138deg, c: rgb("#a78bfa"), l: 0.1)
    chieu(cuc(6, 196deg, o: B), 106deg, c: rgb("#a78bfa"), l: 0.1)
  }
  line((-2.6, 0), (3.7, 0), stroke: _day-dut)
  line((0, -1.9), (0, 2.3), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.7))
  content((0.35, 2.0), $I_1$)
  for (p, t) in ((M1, $M_1$), (M2, $M_2$)) {
    line((p.at(0), -0.12), (p.at(0), 0.12), stroke: 0.7pt)
    nhan((p.at(0) + if giai { 0.12 } else { 0 }, -0.15), t, vt: if giai { "south-east" } else { "south" })
  }
  nhan((0.08, -0.05), $A$, vt: "south-east")
  if giai {
    vt-vao(B, r: 0.3, c: black)
    content((4, 0.6), $I_2$); content((4, -0.6), $B$)
    // Tại M1: B1 hướng ra khỏi trang, B2 hướng +y. Tại M2: B1 hướng vào trang, B2 hướng +y.
    mt((-2, 0.16), (-2, 0.76), ten: $arrow(B)_2$, c: mau.tim, vt: "north")
    vt-ra(M1, c: mau.xanh, ten: $arrow(B)_1$, vt: "south-west")
    mt((2, 0.16), (2, 1.96), ten: $arrow(B)_2$, c: mau.tim, vt: "north")
    vt-vao(M2, c: mau.xanh, ten: $arrow(B)_1$, vt: "south-west")
    _he-truc((-2.9, -1.75))
  } else {
    _cong-tron(B)
    content((4, 0.6), $I_2$); content((4, -0.6), $B$)
    content((-1, 0.25), text(size: 7pt)[1 cm]); content((1, 0.25), text(size: 7pt)[1 cm])
    kc((0, -1.1), (4, -1.1), text(size: 7pt)[$A B = 2$ cm], d: 0)
    line((4, -0.85), (4, -1.2), stroke: 0.4pt + luma(60%))
  }
})
#let ve-de-hai-day-3-3 = _hai-day-3-3(false)
#let ve-giai-hai-day-3-3 = _hai-day-3-3(true)
// Tổng hợp B1 (dọc trục z) và B2 (dọc trục y) tại M1 và M2; tỉ lệ 0.32 đơn vị cho 10⁻⁵ T.
#let ve-giai-tong-hop-3-3 = hinh({
  import draw: *
  let k = 0.32
  let khung(o, b1z, b2y, ten, b) = {
    let (ox, oy) = o
    line((ox - 1.9, oy), (ox + 1.9, oy), stroke: 0.4pt + luma(60%), mark: (end: "stealth", fill: luma(60%), scale: 0.4))
    line((ox, oy - 0.3), (ox, oy + 2.5), stroke: 0.4pt + luma(60%), mark: (end: "stealth", fill: luma(60%), scale: 0.4))
    nhan((ox + 1.9, oy), text(size: 7pt, $z$), vt: "east", r: 0.04)
    nhan((ox, oy + 2.5), text(size: 7pt, $y$), vt: "north", r: 0.04)
    let (p1, p2) = ((ox + b1z * k, oy), (ox, oy + b2y * k))
    let p = (ox + b1z * k, oy + b2y * k)
    line(p1, p, p2, stroke: dut)
    mt(o, p1, ten: $arrow(B)_1$, c: mau.xanh, vt: "south")
    mt(o, p2, ten: $arrow(B)_2$, c: mau.tim, vt: if b1z > 0 { "west" } else { "east" })
    mt(o, p, ten: b, c: mau.do, w: 1.5pt, vt: if b1z > 0 { "north-east" } else { "north-west" })
    diem(o, ten: ten, vt: if b1z > 0 { "south-west" } else { "south-east" })
  }
  khung((0, 0), 4, 2, $M_1$, $arrow(B)_(M_1)$)
  khung((4.6, 0), -4, 6, $M_2$, $arrow(B)_(M_2)$)
})

// ---------------------------------------------------------------------------
// Bài 3.5: ba dòng điện thẳng song song tại A, B, C. Tỉ lệ 3 đơn vị = d = 5 cm.
// ---------------------------------------------------------------------------
#let _ba-day-3-5(giai) = hinh({
  import draw: *
  line((-0.7, 0), (6.7, 0), stroke: 0.7pt)
  for (x, t, i, vao) in ((0, $A$, $I_1$, true), (3, $B$, $I_2$, true), (6, $C$, $I_3$, false)) {
    if vao { vt-vao((x, 0), r: 0.2, c: black) } else { vt-ra((x, 0), r: 0.2, c: black) }
    content((x, -0.48), t)
    content((x + if giai and x == 3 { 0.35 } else { 0 }, 0.5), i)
  }
  if giai {
    let M = (2, 0)
    mt((2, 0.07), (2, 1.27), ten: $arrow(B)_2$, c: mau.do, vt: "north")
    mt((1.86, -0.07), (1.86, -0.67), ten: $arrow(B)_1$, c: mau.xanh, vt: "south-west")
    mt((2.14, -0.07), (2.14, -0.67), ten: $arrow(B)_3$, c: mau.luc, vt: "south-east")
    diem(M, ten: $M$, vt: "north-east", r: 0.05)
    kc((0, -1.55), (2, -1.55), $x$, d: 0)
    kc((2, -1.55), (3, -1.55), $d - x$, d: 0)
    for x in (0, 2, 3) { line((x, -1.35), (x, -1.65), stroke: 0.4pt + luma(60%)) }
    // Một điểm bất kì trên đoạn BC: ba vector cùng chiều nên không thể triệt tiêu.
    let N = (4.6, 0)
    for (dx, c) in ((-0.16, mau.xanh), (0, mau.do), (0.16, mau.luc)) {
      mt((4.6 + dx, -0.07), (4.6 + dx, -0.6), c: c, w: 0.9pt)
    }
    diem(N, ten: $N$, vt: "north", r: 0.05)
    _he-truc((7.4, -0.9))
  } else {
    kc((0, -0.95), (3, -0.95), text(size: 7pt)[5 cm], d: 0)
    kc((3, -0.95), (6, -0.95), text(size: 7pt)[5 cm], d: 0)
  }
})
#let ve-de-ba-day-3-5 = _ba-day-3-5(false)
#let ve-giai-ba-day-3-5 = _ba-day-3-5(true)

// ---------------------------------------------------------------------------
// Bài 3.6: dây uốn góc 56°, điểm A trên phân giác cách đỉnh O một đoạn a.
// ---------------------------------------------------------------------------
#let _day-gap-3-6(giai) = hinh({
  import draw: *
  let (g, b, a) = (56deg, 28deg, 3.2)
  let O = (0, 0)
  let A = cuc(a, b)
  line(cuc(4.9, g), O, (5.2, 0), stroke: 1.3pt)
  // Chiều dòng điện: đi về đỉnh O theo nhánh trên, ra xa O theo nhánh dưới.
  chieu(cuc(3.9, g), g + 180deg, ten: $I$, vt: "north-west", c: black, l: 0.3)
  line(O, cuc(5.3, b), stroke: _day-dut)
  goc(O, 0.55, 0deg, g)
  if not giai { content(cuc(1.15, 12deg), text(size: 7pt, $56 degree$)) }
  nhan(O, $O$, vt: "south-west")
  if giai {
    chieu((4.3, 0), 0deg, ten: $I$, vt: "south", c: black, l: 0.3)
    let H1 = cuc(a * calc.cos(b), g)
    let H2 = (a * calc.cos(b), 0)
    line(A, H1, stroke: 0.7pt + mau.luc)
    line(A, H2, stroke: 0.7pt + mau.luc)
    // Ký hiệu góc vuông tại chân đường vuông góc.
    let s = 0.16
    line((H2.at(0) - s, 0), (H2.at(0) - s, s), (H2.at(0), s), stroke: 0.5pt)
    let (u, v) = ((calc.cos(g), calc.sin(g)), (calc.sin(g), -calc.cos(g)))
    line((H1.at(0) - s * u.at(0), H1.at(1) - s * u.at(1)), (H1.at(0) - s * u.at(0) + s * v.at(0), H1.at(1) - s * u.at(1) + s * v.at(1)), (H1.at(0) + s * v.at(0), H1.at(1) + s * v.at(1)), stroke: 0.5pt)
    nhan(H1, $H_1$, vt: "north-west"); nhan(H2, $H_2$, vt: "south")
    content((H2.at(0) + 0.2, A.at(1) / 2), text(fill: mau.luc, $h$))
    content(((A.at(0) + H1.at(0)) / 2 + 0.17, (A.at(1) + H1.at(1)) / 2 + 0.13), text(fill: mau.luc, $h$))
    content(cuc(1.05, 14deg), text(size: 7pt, $beta$)); content(cuc(1.05, 42deg), text(size: 7pt, $beta$))
    content(cuc(1.9, b + 7deg), $a$)
    vt-ra(A, r: 0.16, c: mau.xanh, ten: $arrow(B)$, vt: "east")
    nhan(A, $A$, vt: "south-east", r: 0.2)
  } else {
    diem(A, ten: $A$, vt: "south-east")
    content(cuc(1.9, b + 7deg), $a$)
  }
})
#let ve-de-day-gap-3-6 = _day-gap-3-6(false)
#let ve-giai-day-gap-3-6 = _day-gap-3-6(true)
// Công thức đoạn dây thẳng: góc θ1, θ2 giữa chiều dòng điện và các đường nối hai đầu dây với điểm xét.
#let ve-giai-doan-day-3-6 = hinh({
  import draw: *
  let (P, Q, M) = ((0, 0), (4.2, 0), (2.9, 1.5))
  line((-0.5, 0), (4.9, 0), stroke: (paint: luma(60%), thickness: 0.5pt, dash: "dashed"))
  line(P, Q, stroke: 1.4pt)
  chieu((1.3, 0), 0deg, ten: $I$, vt: "south", c: black, l: 0.25)
  line(P, M, Q, stroke: 0.6pt + luma(35%))
  line(M, (2.9, 0), stroke: 0.7pt + mau.luc)
  content((3.07, 0.72), text(fill: mau.luc, $h$))
  goc(P, 0.6, 0deg, calc.atan2(2.9, 1.5), ten: $theta_1$, rt: 0.27)
  goc(Q, 0.45, 0deg, calc.atan2(-1.3, 1.5), ten: $theta_2$, rt: 0.3)
  vt-ra(M, c: mau.xanh, ten: $arrow(B)$, vt: "north")
  nhan(P, text(size: 7pt)[đầu], vt: "south"); nhan(Q, text(size: 7pt)[cuối], vt: "south")
})

// ---------------------------------------------------------------------------
// Bài 3.12: electron được gia tốc bởi hiệu điện thế U.
// ---------------------------------------------------------------------------
#let ve-giai-gia-toc-3-12 = hinh({
  import draw: *
  ban((-0.15, -1), (0.05, 1), "-", n: 4)
  ban((3.0, -1), (3.2, -0.2), "+", n: 2)
  ban((3.0, 0.2), (3.2, 1), "+", n: 2)
  for y in (-0.65, 0.65) { mt((3.0, y), (0.05, y), c: luma(65%), w: 0.6pt) }
  content((1.5, 0.9), text(fill: luma(45%), $arrow(E)$))
  line((0.45, 0), (4.3, 0), stroke: (dash: "dotted", thickness: 0.6pt))
  dt((0.45, 0), dau: "-", r: 0.13)
  content((0.5, -0.38), text(size: 7pt, $v_0 = 0$), anchor: "west")
  mt((0.6, 0), (1.5, 0), ten: $arrow(F) = -e arrow(E)$, vt: "north")
  mt((3.45, 0), (4.3, 0), ten: $arrow(v)$, c: mau.luc, vt: "north")
  kc((-0.05, -1), (3.1, -1), $U$, d: -0.3)
})

// ---------------------------------------------------------------------------
// Bài 3.17: electron chuyển động theo đường đinh ốc quanh đường sức từ.
// ---------------------------------------------------------------------------
// Phân tích vận tốc thành thành phần song song và vuông góc với B.
#let ve-giai-van-toc-3-17 = hinh({
  import draw: *
  let (v, a) = (2.4, 60deg)
  for y in (-0.45, 2.45) { mt((-0.6, y), (2.2, y), c: luma(65%), w: 0.6pt) }
  content((2.45, 2.45), text(fill: luma(45%), $arrow(B)$))
  let P = cuc(v, a)
  line((P.at(0), 0), P, (0, P.at(1)), stroke: dut)
  mt((0, 0), (P.at(0), 0), ten: $arrow(v)_parallel$, c: mau.xanh, vt: "south")
  mt((0, 0), (0, P.at(1)), ten: $arrow(v)_perp$, c: mau.tim, vt: "west")
  mt((0, 0), P, ten: $arrow(v)$, c: mau.luc, w: 1.5pt, vt: "north-east")
  goc((0, 0), 0.5, 0deg, a, ten: $alpha$)
  dt((0, 0), dau: "-", r: 0.12)
})
// Đường đinh ốc vẽ đúng tỉ lệ h/R = 3.63; nửa vòng phía sau vẽ nhạt.
#let ve-giai-dinh-oc-3-17 = hinh({
  import draw: *
  let (R, h, n) = (0.75, 2.72, 2)
  let m = 40
  let P(t) = (h * t / (2 * calc.pi) - 0.22 * R * calc.sin(t), R * calc.cos(t))
  for y in (-1.25, 1.25) { mt((-0.6, y), (6.4, y), c: luma(65%), w: 0.6pt) }
  content((6.65, 1.25), text(fill: luma(45%), $arrow(B)$))
  line((-0.6, 0), (6.4, 0), stroke: (dash: "dash-dotted", thickness: 0.4pt, paint: luma(50%)))
  for k in range(2 * n) {
    let pts = range(m + 1).map(i => P((k + i / m) * calc.pi))
    // Electron quay theo chiều thuận quanh B: nửa trước (z > 0) ứng với t trong (0, π).
    if calc.rem(k, 2) == 1 { line(..pts, stroke: 0.8pt + rgb("#93c5fd")) }
  }
  for k in range(2 * n) {
    let pts = range(m + 1).map(i => P((k + i / m) * calc.pi))
    if calc.rem(k, 2) == 0 { line(..pts, stroke: 1.4pt + mau.xanh) }
  }
  dt(P(0), dau: "-", r: 0.11)
  chieu(P(2.5 * calc.pi), -72deg, c: mau.xanh, l: 0.12)
  kc((0, 1.55), (h, 1.55), $h = v_parallel T$, d: 0)
  line((0, 0.85), (0, 1.62), stroke: 0.4pt + luma(60%)); line((h, 0.85), (h, 1.62), stroke: 0.4pt + luma(60%))
  let xr = 2 * h
  line((xr, 0), (xr, R), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.4))
  content((xr + 0.2, R / 2), $R$)
})

// ---------------------------------------------------------------------------
// Bài 3.22: electron bay vào dải từ trường bề rộng d (hình dựng theo hình Bài 3.21 của bản gốc).
// ---------------------------------------------------------------------------
#let ve-de-dai-tu-3-22 = hinh({
  import draw: *
  let cham-cham = (dash: "dotted", thickness: 1pt)
  line((0, -0.6), (0, 3.1), stroke: cham-cham)
  line((2.9, -0.6), (2.9, 3.1), stroke: cham-cham)
  mt((0, 2.3), (1.1, 2.3), ten: $arrow(v)_0$, c: black, vt: "north")
  diem((0, 2.3), r: 0.06)
  content((1.15, 1.0), $arrow(B)$)
  _cong-tron((1.6, 1.0), r: 0.2)
  kc((0, -0.15), (2.9, -0.15), $d$, d: 0)
})
// Quỹ đạo vẽ đúng tỉ lệ: R = 6.825 cm, d = 5.91 cm (0.42 đơn vị/cm), B hướng vào trang.
#let ve-giai-quy-dao-3-22 = hinh({
  import draw: *
  let k = 0.42
  let (R, d) = (6.825 * k, 5.91 * k)
  let th = calc.asin(5.91 / 6.825)
  let C = (0, 0)
  let P = (0, R)
  let Q(g) = (R * calc.sin(g), R * calc.cos(g))
  let E = Q(th)
  rect((0, -0.7), (d, R + 0.75), fill: rgb("#f8fafc"), stroke: none)
  for (x, y) in ((0.7, 0.2), (1.9, 0.5), (0.9, 1.9), (1.75, 3.2), (0.55, 3.25)) { vt-vao((x, y), r: 0.09, c: luma(60%)) }
  content((2.15, 0.5), text(fill: luma(45%), size: 7pt, $arrow(B)$))
  line((0, -0.7), (0, R + 0.75), stroke: (dash: "dotted", thickness: 1pt))
  line((d, -0.7), (d, R + 0.75), stroke: (dash: "dotted", thickness: 1pt))
  // Quỹ đạo trước, trong và sau vùng từ trường.
  line((-1.1, R), P, stroke: 1.3pt + mau.xanh)
  line(..range(41).map(i => Q(th * i / 40)), stroke: 1.3pt + mau.xanh)
  let u = (calc.cos(th), -calc.sin(th))
  line(E, (E.at(0) + 1.0 * u.at(0), E.at(1) + 1.0 * u.at(1)), stroke: 1.3pt + mau.xanh)
  line(C, E, stroke: 0.6pt + luma(35%))
  line(C, P, stroke: 0.6pt + luma(35%))
  let H = (0, E.at(1))
  line(H, E, stroke: dut)
  goc(C, 0.55, 90deg - th, 90deg, ten: $theta$, rt: 0.2)
  content((E.at(0) / 2 + 0.2, E.at(1) / 2 - 0.12), $R$)
  content((-0.2, 0.75), $R$)
  mt((-1.1, R + 0.0), (-0.3, R + 0.0), ten: $arrow(v)_0$, c: mau.luc, vt: "north")
  mt(P, (0, R - 0.8), ten: $arrow(F)$, vt: "east")
  mt((E.at(0) + 1.0 * u.at(0), E.at(1) + 1.0 * u.at(1)), (E.at(0) + 1.7 * u.at(0), E.at(1) + 1.7 * u.at(1)), ten: $arrow(v)$, c: mau.luc, vt: "east")
  dt(P, dau: "-", r: 0.1)
  diem(C, ten: $C$, vt: "west"); diem(E, ten: $N$, vt: "east")
  nhan(P, $M$, vt: "south-west", r: 0.16)
  nhan(H, $H$, vt: "west")
  kc((0, -0.45), (d, -0.45), $d = R sin theta$, d: 0)
})
