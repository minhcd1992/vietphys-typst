// Thư viện hình vật lí dựng sẵn bằng vp-draw. Chọn hình rồi sửa trực tiếp các con số trong mã.
export interface FigureTemplate { id: string; group: string; name: string; code: string }

export const FIGURES: FigureTemplate[] = [
  { id: 'mat-phang-nghieng', group: 'Cơ học', name: 'Mặt phẳng nghiêng', code: `let goc = 30deg
let G = incline-point((0, 0), goc, 2.6, h: 0.35)
incline(base: 4.5, angle: goc)
mass(G, w: 0.9, h: 0.7, angle: goc)
content(add(G, (-0.8, 0.1)), $m$)
force(G, add(G, (0, -1.5)), label: $arrow(P)$)
force(G, add(G, (-calc.sin(goc), calc.cos(goc)), s: 1.3), label: $arrow(N)$)
force(G, add(G, (calc.cos(goc), calc.sin(goc)), s: 1.3), label: $arrow(F)_"ms"$)` },
  { id: 'lo-xo-ngang', group: 'Cơ học', name: 'Con lắc lò xo nằm ngang', code: `floor-wall((0, 0), width: 5, height: 1.3)
spring((0, 0.45), (2.6, 0.45), turns: 9, width: 0.34)
mass((3.1, 0.45), w: 1, h: 0.9, label: $m$)
line((3.1, -0.35), (3.1, -0.55), stroke: 0.7pt)
axis((0.2, -0.45), (4.9, -0.45), label: $x$)
content((3.1, -0.78), $O$)` },
  { id: 'lo-xo-dung', group: 'Cơ học', name: 'Con lắc lò xo treo', code: `ground((-0.8, 0), (0.8, 0), side: "up")
spring((0, 0), (0, -2), turns: 9, width: 0.36)
mass((0, -2.35), w: 0.9, h: 0.7, label: $m$)
force((0, -2.7), (0, -3.7), label: $arrow(P)$)
force((0.3, -2), (0.3, -1), label: $arrow(F)_"đh"$, pos: "east")
measure((-0.9, 0), (-0.9, -2), $l$, offset: 0)` },
  { id: 'con-lac-don', group: 'Cơ học', name: 'Con lắc đơn', code: `pendulum((0, 0), length: 2.6, angle: 28deg, label: $alpha$)
let B = pendulum-bob((0, 0), 2.6, 28deg)
content(add(mid((0, 0), B), (0.25, 0.15)), $l$)
content(add(B, (0.38, 0)), $m$)
force(B, add(B, (0, -1)), label: $arrow(P)$)` },
  { id: 'rong-roc', group: 'Cơ học', name: 'Hai vật vắt qua ròng rọc', code: `ground((-0.9, 1), (0.9, 1), side: "up")
pulley((0, 0), radius: 0.4, mount: "up")
rope((-0.4, 0), (-0.4, -1.5))
rope((0.4, 0), (0.4, -2.2))
arc((0.4, 0), start: 0deg, stop: 180deg, radius: 0.4, stroke: 1.8pt + pal.rope)
mass((-0.4, -1.8), w: 0.65, h: 0.6, label: $m_1$)
mass((0.4, -2.5), w: 0.65, h: 0.6, label: $m_2$)` },
  { id: 'nem-ngang', group: 'Cơ học', name: 'Ném ngang', code: `let h = 2.4
axis((0, 0), (4.6, 0), label: $x$)
axis((0, 0), (0, 3.1), label: $y$)
parametric(t => 3.6 * t, t => h * (1 - t * t), domain: (0, 1), stroke: 1.2pt + pal.disp)
circle((0, h), radius: 0.1, fill: materials.mass, stroke: 0.7pt + pal.mass)
velocity((0.1, h), (1.2, h), label: $arrow(v)_0$)
measure((0, 0), (0, h), $h$, offset: 0.4)
measure((0, 0), (3.6, 0), $L$, offset: -0.4)
tag((0, 0), $O$, pos: "south-west", gap: 0.05)` },
  { id: 'chuyen-dong-tron', group: 'Cơ học', name: 'Chuyển động tròn đều', code: `let M = polar(1.5, 40deg)
circle((0, 0), radius: 1.5, stroke: thin-dashed(color: pal.disp))
line((0, 0), M, stroke: 0.6pt)
dot((0, 0), label: $O$, pos: "south-west")
circle(M, radius: 0.12, fill: materials.mass, stroke: 0.7pt + pal.mass)
velocity(M, add(M, polar(1.2, 130deg)), label: $arrow(v)$)
accel(M, add(M, polar(0.95, 220deg)), label: $arrow(a)_"ht"$, at: 0.75, side: -1.6)
content(add(mid((0, 0), M), (0.18, -0.28)), $r$)` },
  { id: 'do-thi-v-t', group: 'Đồ thị', name: 'Đồ thị vận tốc – thời gian', code: `axes(x: (0, 5.2), y: (0, 3.2), x-label: $t thin ("s")$, y-label: $v thin ("m/s")$)
line((0, 0.6), (2, 2.2), (4.4, 2.2), stroke: 1.4pt + colors.red)
projection((2, 2.2), x-label: $2$, y-label: $10$)
tag((0, 0.6), $4$, pos: "west")
line((4.4, 0), (4.4, 2.2), stroke: dashed)
tag((4.4, 0), $5$)` },
  { id: 'do-thi-dieu-hoa', group: 'Đồ thị', name: 'Đồ thị dao động điều hòa', code: `axes(x: (0, 5.4), y: (-1.7, 1.8), x-label: $t$, y-label: $x$)
plot(t => 1.2 * calc.cos(t * 90deg), domain: (0, 4.9), stroke: 1.3pt + colors.blue)
line((0, 1.2), (4, 1.2), stroke: dashed)
line((0, -1.2), (2, -1.2), stroke: dashed)
line((4, 0), (4, 1.2), stroke: dashed)
tag((0, 1.2), $A$, pos: "west")
tag((0, -1.2), $-A$, pos: "west")
tag((4, 0), $T$)` },
  { id: 'do-thi-p-v', group: 'Đồ thị', name: 'Chu trình trên giản đồ p – V', code: `axes(x: (0, 4.4), y: (0, 3.6), x-label: $V$, y-label: $p$)
marked-line((1, 2.8), (3, 2.8), color: colors.red, width: 1.2pt)
marked-line((3, 2.8), (3, 0.9333), color: colors.blue, width: 1.2pt)
marked-line(..sample(v => 2.8 / v, 1, 3).rev(), color: colors.green, width: 1.2pt)
dot((1, 2.8), label: $1$, pos: "north")
dot((3, 2.8), label: $2$, pos: "north")
dot((3, 0.9333), label: $3$, pos: "south-east")` },
  { id: 'song-dung', group: 'Sóng', name: 'Sóng dừng trên dây', code: `standing-wave((0, 0), (5, 0), n: 4, amplitude: 0.5)
measure((0, 0), (2.5, 0), $lambda$, offset: -0.85)
tag((0, 0), $A$, pos: "west")
tag((5, 0), $B$, pos: "east")` },
  { id: 'song-ngang', group: 'Sóng', name: 'Sóng ngang lan truyền', code: `axis((0, 0), (5.6, 0), label: $x$)
axis((0, -1.1), (0, 1.3), label: $u$)
wave((0, 0), (5, 0), wavelength: 2, amplitude: 0.8, phase: 0deg, width: 1.2pt)
measure((0.5, 0.8), (2.5, 0.8), $lambda$, offset: 0.35)
velocity((3.6, 1.15), (4.7, 1.15), label: $arrow(v)$)
tag((0, 0), $O$, pos: "west")` },
  { id: 'luc-coulomb', group: 'Điện – từ', name: 'Lực tương tác giữa hai điện tích', code: `charge((0, 0), sign: "+", radius: 0.2, label: $q_1$)
charge((3.4, 0), sign: "-", radius: 0.2, label: $q_2$)
force((0.2, 0), (1.15, 0), label: $arrow(F)_21$, pos: "north")
force((3.2, 0), (2.25, 0), label: $arrow(F)_12$, pos: "north")
measure((0, 0), (3.4, 0), $r$, offset: -0.8)` },
  { id: 'luong-cuc', group: 'Điện – từ', name: 'Đường sức hai điện tích trái dấu', code: `field-lines((((-1, 0), 1), ((1, 0), -1)), per-unit: 12, bound: 2.6)` },
  { id: 'tu-dien', group: 'Điện – từ', name: 'Điện trường trong tụ phẳng', code: `plate((-0.25, 0), (0, 2.4), "+", n: 6)
plate((2.6, 0), (2.85, 2.4), "-", n: 6)
uniform-field((0, 0), (2.6, 2.4), n: 4, label: $arrow(E)$)
measure((0, 0), (2.6, 0), $d$, offset: -0.4)` },
  { id: 'luc-tu', group: 'Điện – từ', name: 'Lực từ lên dây dẫn (B đi vào)', code: `field-symbols((0, 0), (4, 2.6), dir: "in", nx: 4, ny: 2, label: $arrow(B)$)
current-wire((0.2, 1.3), (3.8, 1.3), label: $I$)
force((3, 1.36), (3, 2.5), label: $arrow(F)$, pos: "east")` },
  { id: 'lorentz', group: 'Điện – từ', name: 'Điện tích dương trong từ trường', code: `field-symbols((0, 0), (4, 3), dir: "in", nx: 4, ny: 2, label: $arrow(B)$)
let O = (2, 1.5)
circle(O, radius: 1.1, stroke: thin-dashed(color: pal.disp))
let M = add(O, (0, -1.1))
charge(M, sign: "+", radius: 0.14)
velocity(M, add(M, (1.1, 0)), label: $arrow(v)$, pos: "south")
force(M, add(M, (0, 0.8)), label: $arrow(F)$, pos: "west")` },
  { id: 'mach-noi-tiep', group: 'Mạch điện', name: 'Mạch có nguồn, điện trở, ampe kế', code: `element((0, 0), (4, 0), kind: "battery", label: $E, r$, side: -1)
wire((0, 0), (0, 2))
element((0, 2), (2, 2), kind: "resistor", label: $R_1$)
element((2, 2), (4, 2), kind: "resistor", label: $R_2$)
element((4, 2), (4, 0), kind: "meter", symbol: [A])` },
  { id: 'mach-song-song', group: 'Mạch điện', name: 'Hai điện trở mắc song song', code: `wire((0, 1), (0, 1.7))
wire((0, 1), (0, 0.3))
element((0, 1.7), (3, 1.7), kind: "resistor", label: $R_1$)
element((0, 0.3), (3, 0.3), kind: "resistor", label: $R_2$, side: -1)
wire((3, 1.7), (3, 0.3))
wire((-0.8, 1), (0, 1))
wire((3, 1), (3.8, 1))
node((0, 1))
node((3, 1))
tag((-0.8, 1), $A$, pos: "west")
tag((3.8, 1), $B$, pos: "east")` },
  { id: 'khao-sat-ui', group: 'Mạch điện', name: 'Khảo sát U – I (vôn kế, ampe kế)', code: `element((0, 0), (2, 0), kind: "battery", label: $E$, side: -1)
element((2, 0), (4, 0), kind: "switch", label: $K$, side: -1)
wire((0, 0), (0, 2))
element((0, 2), (1.6, 2), kind: "meter", symbol: [A])
element((1.6, 2), (3.4, 2), kind: "resistor", label: $R$, side: -1)
wire((3.4, 2), (4, 2), (4, 0))
wire((1.6, 2), (1.6, 3))
element((1.6, 3), (3.4, 3), kind: "meter", symbol: [V])
wire((3.4, 3), (3.4, 2))
node((1.6, 2))
node((3.4, 2))` },
  { id: 'khuc-xa', group: 'Quang học', name: 'Khúc xạ ánh sáng', code: `glass((-2.2, 0), (2.2, 0), (2.2, -1.7), (-2.2, -1.7))
normal-line((0, 0), length: 1.6)
let S = polar(1.9, 130deg)
let R = polar(1.6, -62deg)
ray(S, (0, 0), R)
arc-mark((0, 0), 0.55, 90deg, 130deg, label: $i$)
arc-mark((0, 0), 0.55, 270deg, 298deg, label: $r$)
content((1.8, 0.25), $n_1$)
content((1.8, -0.35), $n_2$)` },
  { id: 'thau-kinh', group: 'Quang học', name: 'Ảnh thật qua thấu kính hội tụ', code: `axis((-4, 0), (4.4, 0))
lens((0, 0), height: 3)
object-arrow((-3, 0), 1.1, label: $A B$)
ray((-3, 1.1), (0, 1.1), (3, -1.1))
ray((-3, 1.1), (0, 0), (3, -1.1))
object-arrow((3, 0), -1.1, label: $A' B'$, color: pal.disp)
dot((1.5, 0), label: $F'$, pos: "south-west")
dot((-1.5, 0), label: $F$, pos: "south-west")
tag((0, 0), $O$, pos: "south-west", gap: 0.1)` },
  { id: 'guong', group: 'Quang học', name: 'Phản xạ trên gương phẳng', code: `mirror((-2, 0), (2, 0), n: 14)
normal-line((0, 0), length: 1.5)
ray(polar(2, 140deg), (0, 0), polar(2, 40deg))
arc-mark((0, 0), 0.6, 90deg, 140deg, label: $i$)
arc-mark((0, 0), 0.6, 40deg, 90deg, label: $i'$)` },
  { id: 'tam-giac', group: 'Hình học', name: 'Tam giác vuông', code: `poly(((0, 0), (3, 0), (3, 2.2)), labels: ($A$, $B$, $C$))
right-angle((3, 0), (0, 0), (3, 2.2))
angle-mark((0, 0), (3, 0), (3, 2.2), radius: 0.55, label: $alpha$)` },
];
