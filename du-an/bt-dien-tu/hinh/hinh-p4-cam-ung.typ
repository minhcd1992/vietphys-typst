// Hình CeTZ cho Phần 4: Cảm ứng điện từ (các bài 4.6, 4.8, 4.9). Hình Bài 4.1 nằm trong so-do-vat-li.typ.
#import "cong-cu.typ": *
#import "../../../components/drawing/circuit.typ": element

// Hệ trục đồ thị theo thời gian có vạch chia: xs, ys là mảng (vị trí, nhãn).
#let _truc-t(xmax, ymin, ymax, xs, ys, nx: $t$, ny: none) = {
  let c = luma(40%)
  let m = (end: "stealth", fill: c, scale: 0.5)
  draw.line((0, 0), (xmax, 0), stroke: 0.5pt + c, mark: m)
  draw.line((0, ymin), (0, ymax), stroke: 0.5pt + c, mark: m)
  nhan((xmax, 0), nx, vt: "east", r: 0.05)
  if ny != none { nhan((0, ymax), ny, vt: "north", r: 0.05) }
  for (x, t) in xs { draw.line((x, -0.06), (x, 0.06), stroke: 0.5pt + c) }
  for (y, t) in ys {
    draw.line((-0.06, y), (0.06, y), stroke: 0.5pt + c)
    nhan((-0.06, y), text(size: 7pt, t), vt: "west")
  }
}

// Nhãn vạch chia trục hoành, vẽ sau đồ thị và có nền trắng để không bị đường cong che.
#let _nhan-x(xs, dy: -0.3) = {
  for (x, t) in xs { draw.content((x, dy), text(size: 7pt, t), frame: "rect", fill: white, stroke: none, padding: 0.03) }
}

// ---------------------------------------------------------------------------
// Bài 4.6: khung dây vuông đặt vuông góc với từ trường biến thiên B = B0 sin ωt.
// ---------------------------------------------------------------------------
#let ve-de-khung-4-6 = hinh({
  import draw: *
  for i in range(4) {
    for j in range(4) { vt-ra((-1.5 + i * 1.0, -1.5 + j * 1.0), r: 0.09, c: rgb("#93c5fd")) }
  }
  rect((-1.0, -1.0), (1.0, 1.0), stroke: 2pt + mau.cam)
  content((1.9, 1.75), text(fill: mau.xanh, $arrow(B)$))
  kc((-1.0, -1.0), (1.0, -1.0), $a$, d: -0.3)
  content((0, 0), $S = a^2$)
  line((1.0, 0.35), (1.75, 0.6), stroke: 0.4pt + luma(40%))
  content((1.8, 0.6), text(size: 7pt)[dây đồng, tiết diện $S_0$], anchor: "west")
})
// Đồ thị Φ(t) và suất điện động e(t) trong một chu kì T = 0.02 s (biên độ chuẩn hóa).
#let ve-giai-do-thi-4-6 = hinh({
  import draw: *
  let (sx, A) = (5.2, 1.2) // sx: bề rộng một chu kì
  let xs = ((sx / 4, $T\/4$), (sx / 2, $T\/2$), (3 * sx / 4, $3T\/4$), (sx, $T$))
  _truc-t(6.0, -1.6, 1.75, xs, ((A, [max]), (-A, [min])))
  line(..ham(x => A * calc.sin(2 * calc.pi * x / sx), 0, sx * 1.08, n: 80), stroke: 1.3pt + mau.xanh)
  line(..ham(x => -A * calc.cos(2 * calc.pi * x / sx), 0, sx * 1.08, n: 80), stroke: 1.3pt + mau.do)
  content((1.7, 1.45), text(fill: mau.xanh, $Phi(t)$))
  content((3.55, 1.0), text(fill: mau.do, $cal(E)(t)$, size: 8pt))
  _nhan-x(xs, dy: -1.85)
  for (x, t) in xs { line((x, -0.06), (x, -1.68), stroke: (paint: luma(80%), thickness: 0.4pt, dash: "dotted")) }
  nhan((0, 0), text(size: 7pt)[0], vt: "south-west", r: 0.05)
})

// ---------------------------------------------------------------------------
// Bài 4.8: cuộn dây quay đều trong từ trường đều (nhìn dọc theo trục quay).
// ---------------------------------------------------------------------------
#let ve-giai-cuon-quay-4-8 = hinh({
  import draw: *
  let g = 35deg // góc α = ωt + φ0 giữa pháp tuyến và B
  for y in (-1.5, -0.75, 0.75, 1.5) { mt((-2.3, y), (2.3, y), c: luma(65%), w: 0.6pt) }
  content((2.55, 1.5), text(fill: luma(45%), $arrow(B)$))
  line((-2.3, 0), (2.3, 0), stroke: dut)
  // Cuộn dây nhìn theo cạnh: đoạn thẳng vuông góc với pháp tuyến.
  let (p1, p2) = (cuc(1.45, g + 90deg), cuc(1.45, g - 90deg))
  line(p1, p2, stroke: 3pt + mau.cam)
  mt((0, 0), cuc(1.5, g), ten: $arrow(n)$, c: mau.luc, vt: "north-east")
  goc((0, 0), 0.75, 0deg, g, ten: $alpha$, rt: 0.2)
  circle((0, 0), radius: 0.09, fill: white, stroke: 0.8pt)
  circle((0, 0), radius: 0.03, fill: black)
  arc((0, 0), start: g + 100deg, stop: g + 140deg, radius: 1.75, anchor: "origin", stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.5))
  content(cuc(2.0, g + 120deg), $omega$)
  content((-0.2, -0.32), text(size: 7pt)[trục quay], anchor: "east")
  content((1.3, -1.12), text(fill: mau.cam, size: 7pt)[cuộn dây $N$ vòng], anchor: "west")
})
// Đồ thị e(t) = π sin(10πt) với φ0 = 0: chu kì 0.2 s, biên độ π V.
#let ve-giai-do-thi-4-8 = hinh({
  import draw: *
  let (sx, A) = (3.0, 1.2) // sx: bề rộng một chu kì 0.2 s
  let xs = ((sx / 2, [0.1]), (sx, [0.2]), (1.5 * sx, [0.3]))
  _truc-t(5.4, -1.6, 1.8, xs, ((A, $pi$), (-A, $-pi$)), nx: [$t$ (s)], ny: [$cal(E)$ (V)])
  line(..ham(x => A * calc.sin(2 * calc.pi * x / sx), 0, 1.65 * sx, n: 100), stroke: 1.3pt + mau.do)
  line((0, A), (sx / 4, A), (sx / 4, 0), stroke: dut)
  _nhan-x(xs, dy: -1.85)
  for (x, t) in xs { line((x, -0.06), (x, -1.68), stroke: (paint: luma(80%), thickness: 0.4pt, dash: "dotted")) }
  nhan((0, 0), text(size: 7pt)[0], vt: "south-west", r: 0.05)
})

// ---------------------------------------------------------------------------
// Bài 4.9: mạch RL nối tiếp với pin và khóa S (bố trí như hình gốc).
// ---------------------------------------------------------------------------
#let _mach-rl-4-9(giai) = hinh({
  import draw: *
  let (W, H) = (3.6, 2.4)
  element((0, H), (0, 0), kind: "battery", label: $cal(E)$, side: -1)
  content((-0.3, H / 2 + 0.3), text(size: 7pt, fill: mau.do, $+$))
  content((-0.3, H / 2 - 0.3), text(size: 7pt, fill: mau.xanh, $-$))
  element((0, H), (W, H), kind: if giai { "switch-closed" } else { "switch" })
  content((W / 2, H + if giai { 0.3 } else { 0.55 }), $S$)
  element((W, H), (W, 0), kind: "inductor", size: 0.9)
  content((W + 0.42, H / 2), $L$)
  element((W, 0), (0, 0), label: $R$, side: -1)
  if giai {
    chieu((0.75, H), 0deg, ten: $I$, vt: "south")
    chieu((W, 0.45), -90deg)
    chieu((0.75, 0), 180deg)
    content((W - 0.35, H / 2 + 0.45), text(size: 7pt, fill: mau.do, $+$))
    content((W - 0.35, H / 2 - 0.45), text(size: 7pt, fill: mau.xanh, $-$))
    content((W - 0.75, H / 2), text(size: 7pt, $U_L$))
  }
})
#let ve-de-mach-rl-4-9 = _mach-rl-4-9(false)
#let ve-giai-mach-rl-4-9 = _mach-rl-4-9(true)
// Đồ thị I(t) = 8(1 − e^(−t/τ)) A và tiếp tuyến tại gốc.
#let ve-giai-do-thi-i-4-9 = hinh({
  import draw: *
  let (sx, sy) = (1.15, 0.3) // 1 τ ↔ 1.15 đơn vị; 1 A ↔ 0.3 đơn vị
  _truc-t(5.6, 0, 2.9,
    ((sx, $tau$), (2 * sx, $2 tau$), (3 * sx, $3 tau$), (4 * sx, $4 tau$)),
    ((8 * sy, [8.0]), (5.06 * sy, [5.06])), ny: [$I$ (A)])
  line((0, 8 * sy), (5.3, 8 * sy), stroke: dut)
  line((0, 0), (sx, 8 * sy), stroke: (paint: mau.luc, thickness: 0.6pt, dash: "dashed"))
  line(..ham(x => 8 * sy * (1 - calc.exp(-x / sx)), 0, 5.2, n: 80), stroke: 1.3pt + mau.do)
  let y1 = 8 * sy * (1 - calc.exp(-1))
  line((sx, 0), (sx, y1), (0, y1), stroke: dut)
  line((sx, y1), (sx, 8 * sy), stroke: dut)
  diem((sx, y1))
  content((2.9, 1.85), text(fill: mau.do, size: 7pt, $I = I_max (1 - e^(-t\/tau))$), anchor: "west")
  _nhan-x(((sx, $tau$), (2 * sx, $2 tau$), (3 * sx, $3 tau$), (4 * sx, $4 tau$)), dy: -0.25)
  nhan((0, 0), text(size: 7pt)[0], vt: "south-west", r: 0.05)
})
// Đồ thị điện áp trên R và trên L theo thời gian.
#let ve-giai-do-thi-u-4-9 = hinh({
  import draw: *
  let (sx, sy) = (1.15, 1.0) // 1 V ↔ 1 đơn vị
  _truc-t(5.6, 0, 2.9,
    ((sx, $tau$), (2 * sx, $2 tau$), (3 * sx, $3 tau$), (4 * sx, $4 tau$)),
    ((2.4 * sy, [2.40]), (1.52 * sy, [1.52]), (0.88 * sy, [0.88])), ny: [$U$ (V)])
  line((0, 2.4 * sy), (5.3, 2.4 * sy), stroke: dut)
  line(..ham(x => 2.4 * sy * (1 - calc.exp(-x / sx)), 0, 5.2, n: 80), stroke: 1.3pt + mau.do)
  line(..ham(x => 2.4 * sy * calc.exp(-x / sx), 0, 5.2, n: 80), stroke: 1.3pt + mau.xanh)
  let (yr, yl) = (2.4 * sy * (1 - calc.exp(-1)), 2.4 * sy * calc.exp(-1))
  line((0, yr), (sx, yr), stroke: dut)
  line((0, yl), (sx, yl), stroke: dut)
  line((sx, 0), (sx, yr), stroke: dut)
  diem((sx, yr)); diem((sx, yl))
  content((3.3, 2.05), text(fill: mau.do, $U_R$))
  content((3.3, 0.38), text(fill: mau.xanh, $U_L$))
  _nhan-x(((sx, $tau$), (2 * sx, $2 tau$), (3 * sx, $3 tau$), (4 * sx, $4 tau$)), dy: -0.25)
  nhan((0, 0), text(size: 7pt)[0], vt: "south-west", r: 0.05)
})
