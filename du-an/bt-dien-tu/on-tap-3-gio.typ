// Ôn 3 giờ — Phần 1. Tĩnh điện học: cách nhớ lâu công thức toán, lý và phiếu tự kiểm tra.
// Biên dịch từ gốc kho: typst compile du-an/bt-dien-tu/on-tap-3-gio.typ --root .
#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh/cong-cu.typ": *
#import "hinh/hinh-05-trac-nghiem.typ": tn-2-2-giai, tn-5-1-giai

#show: vp-workbook.with(
  title: "Ôn 3 giờ — Tĩnh điện học",
  page: dien-tu-page + (font-size: 10.5pt),
  header: vp-header(
    left-text: "Ôn 3 giờ",
    center-text: "TĨNH ĐIỆN HỌC",
    right-text: "Chương 1 – 4",
    color: rgb("52636b"),
    line-width: 0.4pt,
  ),
  footer: dien-tu-footer,
)

#let xanh = rgb("#124874")
#let do = rgb("#CF373D")
#let xam = luma(40%)
#set par(first-line-indent: 0pt, justify: false)
#show math.equation.where(block: true): set block(above: 6pt, below: 6pt)

#let bang(cot: (1fr, 1fr), dau: (), can: left, lien: false, ..o) = {
  set text(size: 10pt)
  set table.cell(breakable: false)
  show table: it => block(breakable: not lien, above: 9pt, below: 9pt, it)
  table(
    columns: cot,
    align: (x, y) => if y == 0 { center + horizon } else { can + horizon },
    inset: (x: 6pt, y: 5.5pt),
    stroke: 0.4pt + luma(75%),
    fill: (x, y) => if y == 0 { xanh } else if calc.even(y) { rgb("#f3f7fb") },
    table.header(..dau.map(d => text(fill: white, weight: "bold", d))),
    ..o.pos(),
  )
}
#let khung(tieu-de, noi-dung, c: xanh) = block(
  width: 100%, breakable: false, fill: c.lighten(93%), stroke: (left: 3pt + c), inset: (x: 10pt, y: 8pt), above: 9pt, below: 9pt,
)[#text(fill: c, weight: "bold", tieu-de) #h(3pt) #noi-dung]

// Số trang của nhãn.
#let trang(nhan) = context counter(page).at(nhan).first()

// Tam giác nhớ: hai cạnh góc vuông x, c, cạnh huyền s.
#let ve-tam-giac = hinh(size: 10pt, {
  import draw: *
  let (A, B, C) = ((0, 0), (3.2, 0), (3.2, 2.1))
  line(A, B, C, close: true, stroke: 1.1pt + xanh, fill: rgb("#f3f7fb"))
  line((2.98, 0), (2.98, 0.22), (3.2, 0.22), stroke: 0.6pt)
  goc(A, 0.7, 0deg, calc.atan2(3.2, 2.1), ten: $u$, rt: 0.22)
  content((1.6, -0.28), $c$)
  content((3.45, 1.05), text(fill: do, $x$))
  content((1.35, 1.35), $s = sqrt(x^2 + c^2)$, anchor: "south-east")
})

// Ba vị trí của thanh: E = kQ / (tích hai khoảng cách).
#let _thanh(a, b) = draw.rect(a, b, fill: nen.cam, stroke: 0.7pt + mau.cam)
#let ve-thanh-keo-dai = hinh({
  import draw: *
  _thanh((0, -0.08), (1.9, 0.08))
  diem((2.9, 0), ten: $P$, vt: "east")
  kc((1.9, -0.1), (2.9, -0.1), text(fill: do, $r_1$), d: -0.25)
  kc((0, -0.1), (2.9, -0.1), text(fill: do, $r_2$), d: -0.75)
})
#let ve-thanh-trung-truc = hinh({
  import draw: *
  _thanh((0, -0.08), (2.4, 0.08))
  line((1.2, 0.08), (1.2, 1.5), stroke: 1pt + do)
  line((2.4, 0.08), (1.2, 1.5), stroke: 1pt + do)
  content((1.08, 0.7), text(fill: do, $y$), anchor: "east")
  content((1.95, 0.9), text(fill: do, $d$), anchor: "west")
  diem((1.2, 1.5), ten: $P$, vt: "north")
})
#let ve-thanh-mot-dau = hinh({
  import draw: *
  _thanh((0, -0.08), (2.0, 0.08))
  line((0, 0.08), (0, 1.5), stroke: 1pt + do)
  line((2.0, 0.08), (0, 1.5), stroke: 1pt + do)
  content((-0.12, 0.7), text(fill: do, $y$), anchor: "east")
  content((1.2, 0.9), text(fill: do, $d$), anchor: "west")
  diem((0, 1.5), ten: $P$, vt: "west")
  mt((0, 1.5), (0, 2.15), w: 0.9pt)
  content((0.12, 2.0), text(fill: mau.do, $E_perp$), anchor: "west")
})
// Cây suy ra từ vành tròn.
#let ve-cay-vanh = hinh(size: 9pt, {
  import draw: *
  let o(p, w, h, t, c) = {
    rect((p.at(0) - w / 2, p.at(1) - h / 2), (p.at(0) + w / 2, p.at(1) + h / 2), fill: c.lighten(92%), stroke: 0.8pt + c, radius: 0.08)
    content(p, align(center, t))
  }
  let di(a, b) = line(a, b, stroke: 0.8pt + xam, mark: (end: "stealth", fill: xam, scale: 0.5))
  o((0, 0), 4.2, 1.5, [*Vành* \ #v(-2pt) $V = k Q\/sqrt(R^2 + z^2)$], do)
  o((8.2, 0), 4.6, 1.5, [*Đĩa* \ #v(-2pt) $V = sigma(sqrt(R^2 + z^2) - abs(z))\/(2 epsilon_0)$], xanh)
  o((0, -3), 4.2, 1.5, [*Vành* \ #v(-2pt) $E = k Q z\/(R^2 + z^2)^(3\/2)$], xanh)
  o((8.2, -3), 4.6, 1.5, [*Đĩa* \ #v(-2pt) $E = sigma(1 - z\/sqrt(R^2 + z^2))\/(2 epsilon_0)$], xanh)
  o((13.9, 0), 2.6, 1.5, [*Phần tư đĩa* \ #v(-2pt) $V\/4$], xanh)
  o((13.9, -3), 2.6, 1.5, [*Mặt phẳng* \ #v(-2pt) $E = sigma\/(2 epsilon_0)$], xanh)
  di((2.15, 0), (5.85, 0)); content((4.0, 0.3), text(size: 8pt, fill: xam)[cộng các vành])
  di((0, -0.8), (0, -2.2)); content((0.12, -1.5), text(size: 8pt, fill: xam, $-dif V\/dif z$), anchor: "west")
  di((8.2, -0.8), (8.2, -2.2)); content((8.32, -1.5), text(size: 8pt, fill: xam, $-dif V\/dif z$), anchor: "west")
  di((10.55, 0), (12.55, 0)); content((11.55, 0.3), text(size: 8pt, fill: xam)[chia 4])
  di((10.55, -3), (12.55, -3)); content((11.55, -2.7), text(size: 8pt, fill: xam, $z -> 0$))
})

#align(center)[
  #text(size: 17pt, weight: "bold", fill: xanh)[ÔN 3 GIỜ — TĨNH ĐIỆN HỌC]
  #v(-4pt)
  #text(size: 10pt, fill: xam)[Nhớ ít gốc, tự suy ra phần còn lại, rồi kiểm tra bằng giấy trắng. Tra đầy đủ: _cong-thuc-tinh-dien.pdf_.]
]

= Kế hoạch 180 phút

#bang(
  cot: (20mm, 13mm, 1fr, 36mm),
  dau: ([Mốc], [Phút], [Việc làm], [Bài tự làm]),
  [0:00], [10], [*Thử trước.* Làm phiếu A (trang #trang(<phieu-a>)) trên giấy trắng, không mở tài liệu. Khoanh câu sai.], [phiếu A, lần 1],
  [0:10], [30], [*Tích phân* (mục 1, bài mẫu ở mục 6). Vẽ lại tam giác, tự chứng minh 4 nguyên hàm, mỗi cái 2 lần.], [3.8, 2.8 (chỉ phần tích phân)],
  [0:40], [30], [*Chương 1* (mục 2). Thanh, vành, cung; lực và chuyển động.], [1.12, 1.13, 1.19],
  [1:10], [10], [Nghỉ, rời bàn.], [],
  [1:20], [30], [*Chương 2* (mục 3). Cây suy ra từ vành; năng lượng.], [2.9, 2.6, 2.20],
  [1:50], [25], [*Chương 3* (mục 4). Ba mặt Gauss, quy tắc chia $n$.], [3.14, 3.11, 3.16],
  [2:15], [5], [Nghỉ.], [],
  [2:20], [25], [*Chương 4* (mục 5).], [4.8, 4.7, 4.9],
  [2:45], [15], [*Thử lại.* Làm phiếu B (trang #trang(<phieu-b>)), rồi làm lại các câu sai ở phiếu A.], [phiếu B, lần 1],
)

#khung([Cách làm mỗi bài trong 6 – 8 phút:])[
  che lời giải, chỉ viết bốn dòng: *hình – $dif q$ – tích phân đã rút gọn – đáp số*. Không thay số. Bí quá 3 phút thì mở xem _đúng một dòng_ rồi che lại làm tiếp.
]
#khung([Để nhớ lâu:], c: do)[
  làm lại hai phiếu (20 phút) sau *1 ngày, 3 ngày, 7 ngày*, kèm một đề 60 phút trong _de-trac-nghiem-de-bai.pdf_. Câu nào sai thì tra mục 7 (bản đồ 50 câu) để biết phải ôn lại dòng nào.
]

= Mục 1. Tích phân: một tam giác, một đẳng thức

Hầu hết bài thanh, vành, đĩa đều có $sqrt(x^2 + c^2)$, với $c$ là khoảng cách cố định. Đặt $s = sqrt(x^2 + c^2)$.

#grid(
  columns: (auto, 1fr), gutter: 16pt, align: horizon,
  ve-tam-giac,
  [
    *Đẳng thức vàng.* Đạo hàm hai vế $s^2 = x^2 + c^2$:
    $ #rect(stroke: 1pt + do, inset: 6pt, $s dif s = x dif x$) $
    *Đọc từ tam giác:* $x = c tan u$, $quad s = c\/cos u$, $quad sin u = x\/s$, $quad dif x = c dif u\/cos^2 u$.
  ],
)

#bang(
  cot: (1fr, 1.5fr, 1.1fr),
  dau: ([Nguyên hàm], [Tự suy ra trong 10 giây], [Gặp ở]),
  [$ integral (x dif x)/s = s $], [Thay $x dif x = s dif s$: $ integral (s dif s)/s = integral dif s = s $], [$V$ của đĩa (2.8, 2.17)],
  [$ integral (x dif x)/s^3 = -1/s $], [Thay $x dif x = s dif s$: $ integral (s dif s)/s^3 = integral (dif s)/s^2 = -1/s $], [$E$ của đĩa (3.8); $E$ dọc thanh (1.12, 1.17)],
  [$ integral (dif x)/s^3 = x/(c^2 s) $], [Thay bằng $u$: $ integral (cos^3 u)/c^3 dot (c dif u)/(cos^2 u) = 1/c^2 integral cos u dif u = (sin u)/c^2 $], [$E$ vuông góc thanh (1.11, 1.12, 1.17, 3.2)],
)

#khung([Câu nhớ:])[
  *có $x$ trên tử thì dùng $s dif s = x dif x$; không có $x$ trên tử thì vẽ tam giác; riêng $dif x\/s$ thì ra $ln (x + s)$.*
]
#khung([Thử bằng đơn vị], c: do)[
  (nếu $x, c, s$ là chiều dài $L$). Vế trái $integral dif x\/s^3$ có đơn vị $L dot L^(-3) = L^(-2)$. Vế phải $x\/(c^2 s)$ cũng là $L^(-2)$: đúng. Nếu lỡ viết $x\/(c s)$ thì thấy sai ngay.
]

== Riêng $integral dif x\/sqrt(x^2 + c^2)$: cộng tử với tử, mẫu với mẫu

#grid(
  columns: (1fr, 1fr), gutter: 12pt,
  khung([Cách 1 (nhanh).])[
    Từ đẳng thức vàng $s dif s = x dif x$, viết thành tỉ lệ thức rồi cộng:
    $ (dif x)/s = (dif s)/x = (dif x + dif s)/(x + s) = (dif (x + s))/(x + s) $
    Tử là vi phân của mẫu nên
    $ #rect(stroke: 1pt + do, inset: 6pt, $integral (dif x)/sqrt(x^2 + c^2) = ln (x + sqrt(x^2 + c^2)) + C$) $
  ],
  khung([Cách 2 (tam giác).])[
    $dif x = c dif u\/cos^2 u$, $s = c\/cos u$, đặt $t = sin u$:
    $ integral (dif x)/s = integral (dif u)/(cos u) = integral (cos u dif u)/(1 - sin^2 u) = integral (dif t)/(1 - t^2) $
    $ = 1/2 ln (1 + t)/(1 - t) = 1/2 ln (s + x)/(s - x) = ln (x + s)/c $
    (vì $(s - x)(s + x) = c^2$). Khác cách 1 đúng hằng số $-ln c$.
  ],
)
#bang(
  cot: (1.15fr, 1fr, 1.1fr), dau: ([Lấy cận], [Kết quả], [Dùng cho điện thế của thanh]), lien: true,
  [$ integral_0^a (dif x)/sqrt(x^2 + c^2) $], [$ ln (a + sqrt(a^2 + c^2))/c $], [Đối diện một đầu, cách $c = y$: $ V = k lambda ln (a + sqrt(a^2 + y^2))/y $],
  [$ integral_(-l\/2)^(l\/2) (dif x)/sqrt(x^2 + c^2) $], [$ 2 ln (l\/2 + sqrt(l^2\/4 + c^2))/c $], [Trên trung trực, $d = sqrt(y^2 + l^2\/4)$: $ V = 2 k lambda ln (l\/2 + d)/y $],
)

== Các nhóm còn lại

#bang(
  cot: (1fr, 1.25fr, 1fr),
  dau: ([Nhóm], [Công thức], [Mẹo]),
  [*Lũy thừa*], [$ integral x^n dif x = x^(n + 1)/(n + 1); quad integral_R^infinity (dif r)/r^2 = 1/R $], [Tăng mũ 1 rồi chia. Chỉ $n = -1$ là ngoại lệ, ra $ln$.],
  [*Một trên khoảng cách* (điện thế thanh, trụ)], [$ integral_a^b (dif r)/r = ln b/a; quad integral_(-l\/2)^(l\/2) (dif x)/(r - x) = ln (r + l\/2)/(r - l\/2) $], [Luôn là *$ln$(xa / gần)*.],
  [*Một trên bình phương* (điện trường thanh)], [$ integral_(-l\/2)^(l\/2) (dif x)/(r - x)^2 = 1/(r - l\/2) - 1/(r + l\/2) $], [Luôn là *1/gần − 1/xa* (= dài / (gần · xa)).],
  [*Có $x$ ở cả tử lẫn mẫu* ($lambda = alpha x$)], [$ integral_0^L (x dif x)/(d + x) = L - d ln (d + L)/d $], [Tách $x\/(d + x) = 1 - d\/(d + x)$.],
  [*Hiệu hai phân số* (lực giữa hai thanh)], [$ integral_a^(a + l) (1/x - 1/(x + l)) dif x = ln (a + l)^2/(a (a + 2 l)) $], [Mỗi số hạng cho một $ln$, rồi gộp lại.],
  [*Góc* (cung, dây)], [$ integral_(-alpha)^alpha cos theta dif theta = 2 sin alpha $ $ integral_0^(pi\/2) cos theta dif theta = integral_0^(pi\/2) sin theta dif theta = 1 $], [Đối xứng thì chỉ cần $cos$.],
)

*Quên dấu hoặc hệ số?* Đạo hàm ngược kết quả, mất 10 giây.

#pagebreak(weak: true)
== Taylor: nhớ một công thức

#grid(
  columns: (1fr, 1.25fr), gutter: 14pt, align: horizon,
  [$ #rect(stroke: 1pt + do, inset: 6pt, $(1 + x)^n approx 1 + n x$) $ Luôn *đặt đại lượng lớn ra ngoài* trước.],
  bang(
    cot: (auto, 1fr, 1fr), dau: ([Dạng], [$n$], [Kết quả]), can: center,
    [$sqrt(1 + x)$], [$1\/2$], [$1 + x\/2$],
    [$1\/sqrt(1 + x)$], [$-1\/2$], [$1 - x\/2$],
    [$1\/(1 + x)$], [$-1$], [$1 - x$],
  ),
)
Thêm ba cái: $e^(-x) approx 1 - x$; $quad sin x approx x$; $quad ln (1 + x) approx x$, nên $ln (z + d)/(z - d) approx (2 d)/z$ (vì $+d\/z - (-d\/z)$).

== Cực trị: cho đạo hàm bằng 0

#bang(
  cot: (1.1fr, 1fr, 1.1fr), dau: ([Hàm], [Đạo hàm bằng 0], [Kết quả]), lien: true,
  [$E$ trên trục vành: $z\/(R^2 + z^2)^(3\/2)$], [$R^2 + z^2 - 3 z^2 = 0$], [$ z = R/sqrt(2), quad E_max = (2 k Q)/(3 sqrt(3) R^2) $],
  [$U$ tụ trụ: $a ln (b\/a)$], [$ln (b\/a) - 1 = 0$], [$ a = b/e, quad U_max = (E_d b)/e quad (e = 2.718) $],
  [$rho_0 (1 - r\/R)$: $4 x - 3 x^2$], [$4 - 6 x = 0$], [$ x = r/R = 2/3 $],
)

= Mục 2. Chương 1. Điện trường của thanh: "kQ chia tích hai khoảng cách"

#align(center, grid(
  columns: 3, column-gutter: 22pt, align: center + bottom, row-gutter: 6pt,
  ve-thanh-keo-dai, ve-thanh-trung-truc, ve-thanh-mot-dau,
  [$ E = (k Q)/(r_1 r_2) $], [$ E = (k Q)/(y d) $], [$ E_perp = (k Q)/(y d) $],
  text(size: 9pt, fill: xam)[trên đường kéo dài \ (1.14, 1.15, 2.15)], text(size: 9pt, fill: xam)[trên đường trung trực \ (1.11)], text(size: 9pt, fill: xam)[đối diện một đầu \ (1.12)],
))

Cả ba cùng một mẫu: $k Q$ chia cho *tích hai khoảng cách* từ $P$ đến thanh (đến hai đầu; hoặc đến thanh và đến đầu xa). Bài 1.12 gọi $y$ là $x$. Ở rất xa, hai khoảng cách bằng nhau nên $E -> k Q\/r^2$.

#bang(
  cot: (1fr, 1.5fr),
  dau: ([Dây, cung, vành], [Cách nhớ]),
  [Thanh bất kì (1.17)], [Góc $u$ đo từ đường vuông góc hạ từ $P$: $ E_y = (k lambda)/y (sin u_2 - sin u_1), quad E_x = (k lambda)/y (cos u_2 - cos u_1) $ Dây vô hạn: $u = plus.minus 90 degree$, được $2 k lambda\/y$.],
  [Đối diện một đầu (1.12)], [Hai thành phần: $ E_perp = (k Q)/(y d), quad E_parallel = k lambda (1/y - 1/d) $ Cho $d -> infinity$ được *nửa dây dài*: $E_perp = E_parallel = k lambda\/y$.],
  [Cung góc mở $2 alpha$, tâm cung], [$ E = (2 k lambda)/R sin alpha $ Nửa vòng: $2 k lambda\/R$. Một phần tư: $sqrt(2) k lambda\/R$.],
  [Nửa vành $plus.minus Q$ (1.13)], [$dif E = k dif q\/a^2$, chiếu $cos theta$, $integral_0^(pi\/2) cos theta dif theta = 1$: $ E = 2 dot k/a^2 dot (2 Q)/pi = (4 k Q)/(pi a^2) $],
  [Bán cầu tại tâm (1.16)], [Một nửa của mặt phẳng vô hạn: $sigma\/(4 epsilon_0)$.],
  [Lực giữa hai thanh thẳng hàng], [$dif F = E_"thanh" dif q$, tích phân tiếp: $ F = k lambda^2 ln (a + l)^2/(a (a + 2 l)) $],
)

== Lực và chuyển động

#align(center, grid(
  columns: 2, column-gutter: 28pt, align: center + bottom, row-gutter: 5pt,
  scale(88%, reflow: true, tn-2-2-giai), scale(80%, reflow: true, tn-5-1-giai),
  text(size: 9pt, fill: xam)[$y = tan theta (L_1\/2 + L_2)$], text(size: 9pt, fill: xam)[đối diện một đầu: $E_perp = E_x$, $E_parallel = abs(E_y)$],
))

#bang(
  cot: (1fr, 1.5fr),
  dau: ([Dạng], [Cách nhớ]),
  [Coulomb, nhiều điện tích (1.4)], [$F = k abs(q_1 q_2)\/r^2$; cùng dấu đẩy, trái dấu hút. Vẽ mũi tên, chiếu $F_x$, $F_y$ rồi $F = sqrt(F_x^2 + F_y^2)$.],
  [Lực bằng 0 trên trục (1.10)], [Trái dấu: ở *ngoài* đoạn, *gần điện tích nhỏ*. Cùng dấu: ở giữa. Lấy căn: $r_1\/r_2 = sqrt(abs(q_1)\/abs(q_2))$.],
  [Giọt dầu (1.6)], [$q E = m g$, $quad m = rho dot 4/3 pi r^3$, $quad n = q\/e$.],
  [Ném xiên trong $arrow(E)$ (1.8)], [Thay $g$ bằng $a = q E\/m$: $D = v_0^2 sin 2 theta\/a$. Hai góc phụ nhau.],
  [Lệch trong tụ rồi tới màn (1.9)], [Ngang đều, dọc nhanh dần: $ tan theta = (e E L_1)/(m v_0^2), quad y = tan theta (L_1/2 + L_2) $ Lúc ra khỏi tụ: $y_1 = tan theta dot L_1\/2$.],
  [Hai quả cầu treo (1.18)], [$tan theta = F\/P$ và $r = 2 L sin theta$, với $theta$ là *nửa* góc giữa hai dây.],
  [Nhúng vào điện môi (1.19)], [$F$ chia $epsilon$, $P$ trừ lực đẩy Archimedes. Chia hai trạng thái: $ epsilon = rho_1/(rho_1 - rho_2) dot (sin^2 theta_1 tan theta_1)/(sin^2 theta_2 tan theta_2) $],
  [Dao động nhỏ (1.16)], [Đưa về $F = -K x$ thì $ omega = sqrt(K/m), quad T = (2 pi)/omega, quad f = omega/(2 pi) $ Vành (gần tâm) và trong cầu đặc đều có $K = k Q abs(q)\/R^3$.],
)

= Mục 3. Chương 2. Mọi thứ mọc ra từ cái vành

#align(center, scale(94%, reflow: true, ve-cay-vanh))

#bang(
  cot: (1fr, 1.5fr),
  dau: ([Nội dung], [Cách nhớ]),
  [Thanh, điểm trên đường kéo dài (2.9, 2.15)], [$ V = k lambda ln "xa"/"gần" $ với xa, gần là khoảng cách đến hai đầu. Bài 2.9: $z = 4d$ cho $ln (5\/3)$; $z = 3d$ cho $ln (4\/2)$.],
  [Cách đều $P$ (2.14, 2.16)], [Cung, vòng, điểm: cùng cách $R$ thì $V = k Q\/R$, khỏi tích phân.],
  [Năng lượng (2.3, 2.5, 2.6, 2.9, 2.12)], [$ 1/2 m v^2 + q V = "const" $ Một dòng này giải cả năm bài. Từ nghỉ: $v = sqrt(2 abs(q) U\/m)$.],
  [Gradient (2.11)], [$E_x = -partial V\/partial x$: đạo hàm theo $x$, coi $y, z$ là hằng số.],
  [Vỏ cầu (2.20)], [Trong vỏ: $V$ *đứng yên* bằng giá trị ở mặt, $k q\/R$. Ngoài vỏ: như điện tích điểm.],
  [Hai trụ (2.18, 2.19)], [$E r$ không đổi, nên $U = E_0 r_0 ln (b\/a)$, khỏi cần $lambda$. Giữa hai bán kính bất kì: $ Delta V = U dot (ln (r_M\/r_N))/(ln (b\/a)) $],
  [Thế năng của hệ], [Mỗi cặp *một lần*: $W = k (q_1 q_2\/r_12 + q_2 q_3\/r_23 + q_1 q_3\/r_13)$, giữ dấu. Thả ba hạt như nhau: $ 3 dot 1/2 m v^2 = 3 k q^2 (1/a - 1/a') $],
  [Khoảng cách gần nhất (2.6)], [Bia cố định: $m v_0^2\/2 = k q_1 q_2\/d$. Bia *tự do*: lúc gần nhất hai hạt cùng vận tốc, thay $m$ bằng $ mu = (m_1 m_2)/(m_1 + m_2) $],
  [Vành khuyên], [Đĩa lớn trừ đĩa nhỏ: $V = sigma\/(2 epsilon_0) dot (sqrt(b^2 + z^2) - sqrt(a^2 + z^2))$.],
  [Điện thế *tại tâm*], [$V_O = integral k dif q\/s$, không chiếu. Đĩa $sigma$ đều: $2 k Q\/R$; đĩa $sigma = alpha s$: $3 k Q\/(2 R)$; lớp cầu $rho$ đều: $rho (b^2 - a^2)\/(2 epsilon_0)$.],
  [Thanh $lambda = alpha x$], [$ V = integral (k alpha x dif x)/(d + x) = k alpha (L - d ln (d + L)/d) $],
  [Đồ thị $V(x)$], [$E_x = -$ độ dốc. Tốc độ chỉ cần $V$ ở hai đầu; nhớ kiểm tra dọc đường hạt có bị dừng không.],
  [Hai cầu nối dây (2.21)], [Cùng $V$: $Q prop R$, $E prop 1\/R$ (cầu nhỏ có $E$ lớn hơn); tổng $Q$ giữ nguyên.],
  [Nối đất], [*$V = 0$*, không phải $q = 0$. Vỏ trong nối đất: $k q_1\/R_1 + k q_2\/R_2 = 0$, nên $q_1 = -q_2 R_1\/R_2$.],
)

#khung([Dấu công:])[
  điện tích dương "rơi" từ $V$ cao xuống $V$ thấp như vật rơi từ cao xuống thấp; electron thì ngược lại.
]

= Mục 4. Chương 3. Gauss: ba mặt, một quy tắc

#bang(
  cot: (1fr, 1fr, 1fr, 1fr), can: center, lien: true,
  dau: ([], [Cầu], [Trụ], [Phẳng]),
  [Vế trái], [$E dot 4 pi r^2$], [$E dot 2 pi r l$], [$E dot 2 S$],
  [Ở ngoài], [$ (k Q)/r^2 $], [$ lambda/(2 pi epsilon_0 r) $], [$ sigma/(2 epsilon_0) $],
  [Giảm theo], [$1\/r^2$], [$1\/r$], [không đổi],
  [Trong khối $rho$ đều], [$ (rho r)/(3 epsilon_0) $], [$ (rho r)/(2 epsilon_0) $], [$ (rho x)/epsilon_0 $],
)
#khung([Quy tắc chia $n$:])[
  trong khối đặc $E = rho r\/(n epsilon_0)$ với *$n$ = 3 cho cầu, 2 cho trụ, 1 cho tấm* (đúng bằng số chiều mà điện trường tỏa ra).
]

#bang(
  cot: (1fr, 1.6fr),
  dau: ([Bài], [Cách nhớ]),
  [$rho prop r^m$ (1.22, 3.10)], [$q(r) prop r^(m + 3)$ nên *$E prop r^(m + 1)$*, và tại mặt phải bằng $k Q\/R^2$: $ E = (k Q)/R^2 (r/R)^(m + 1) $ $m = 0$: cầu đều. $m = 1$: Bài 3.10.],
  [$rho = rho_0 (1 - r\/R)$ (2.22, 3.14)], [Đặt $x = r\/R$: $ E = (k Q)/R^2 (4 x - 3 x^2), quad V = (k Q)/R (2 - 2 x^2 + x^3) $ Kiểm tra tại mặt $x = 1$: $4 - 3 = 1$ và $2 - 2 + 1 = 1$. Cực đại: $4 - 6x = 0 => x = 2\/3$, $E_max = 4\/3$ lần giá trị tại mặt.],
  [Hốc cầu (1.21, 3.11)], [$+rho$ và $-rho$: $arrow(r) - arrow(r)' = arrow(a)$, nên $arrow(E) = rho arrow(a)\/(3 epsilon_0)$, vẫn chia 3.],
  [Lớp cầu (3.9)], [Cầu lớn trừ cầu nhỏ: $q = 4 pi rho (r^3 - a^3)\/3$ rồi $E = k q\/r^2$.],
  [Vỏ dẫn (3.16)], [Trong kim loại $E = 0$, nên mặt trong là $-q$; phần còn lại $Q + q$ dồn ra mặt ngoài.],
  [Điện thông (3.2, 3.3)], [$Phi = q_"trong"\/epsilon_0$; đối xứng thì chia cho số mặt: lập phương 6, tứ diện 4. Điện tích cách hình vuông $a\/2$: dựng đủ lập phương, $Phi = Q\/(6 epsilon_0)$.],
  [Trụ đặc, ở ngoài (3.7)], [$lambda = rho pi R^2$ nên $E = rho R^2\/(2 epsilon_0 r)$.],
  [Ống trụ $rho = alpha\/r$], [$q = integral rho dot 2 pi s h dif s = 2 pi alpha h (r - a)$. Thêm dây trục $lambda = 2 pi alpha a$ thì $E = alpha\/epsilon_0$, đều.],
  [Tấm dày, biết $V(z)$], [$E = -V'$, $quad rho = epsilon_0 E' = -epsilon_0 V''$; ra ngoài tấm $E$ giữ giá trị ở mặt.],
  [Tấm dày cộng mặt phẳng], [Mỗi lớp phẳng cho $sigma'\/(2 epsilon_0)$, với $sigma' = rho times$ bề dày; cộng đại số theo chiều.],
  [Đĩa bằng nửa mặt phẳng (3.13)], [$1 - cos theta = 1\/2$ nên $theta = 60 degree$, $r = 2 b$, $a = sqrt(3) b$.],
)

= Mục 5. Chương 4. Tụ: "diện tích chia khe"

#bang(
  cot: (1fr, 1.6fr),
  dau: ([Nội dung], [Cách nhớ]),
  [Mọi tụ], [$ C = kappa epsilon_0 "diện tích"/"khe" $ Phẳng: $A\/d$. Cầu: $4 pi a b\/(b - a)$, coi diện tích là $4 pi (sqrt(a b))^2$. Riêng *trụ*: $ C = (2 pi kappa epsilon_0 L)/(ln (b\/a)) $],
  [Ghép tụ, mạch có khóa], [Song song: cùng $U$, $C = C_1 + C_2$. Nối tiếp: cùng $Q$, $1\/C = 1\/C_1 + 1\/C_2$. Khóa đóng: *chập hai điểm* rồi vẽ lại mạch.],
  [Quả cầu cô lập (4.6)], [Tụ cầu với $b -> infinity$: $4 pi epsilon_0 R$.],
  [Xếp chồng (4.8, 4.9)], [Đi từ bản này sang bản kia phải qua *lần lượt* hai lớp: *nối tiếp*, cộng $1\/C$.],
  [Đặt cạnh nhau (4.10)], [Có hai *lối đi* riêng: *song song*, cộng $C$.],
  [Bài 4.8 trong 20 giây], [Khe "tương đương không khí": $2d\/3 + d\/(3 kappa) = d (2 kappa + 1)\/(3 kappa)$. Lấy $d$ chia cho khe này: $C = 3 kappa C_0\/(2 kappa + 1)$.],
  [Năng lượng cầu (4.6, 4.7)], [Đơn vị $k q^2\/R$: *ngoài $1\/2$, trong $1\/10$, tổng $3\/5$*. Cầu kim loại chỉ có phần ngoài, $1\/2$.],
  [Mật độ năng lượng], [$w = kappa epsilon_0 E^2\/2$, giống $m v^2\/2$. Nhân $4 pi r^2 dif r$ rồi tích phân. Lớp điện môi $R -> b$ bọc quả cầu: $ W = (k q^2)/(2 kappa) (1/R - 1/b) quad "cộng phần ngoài" quad (k q^2)/(2 b) $],
  [Ngắt nguồn hay nối nguồn?], [Ngắt: *$Q$ giữ nguyên*, dùng $W = Q^2\/2C$. Vẫn nối: *$U$ giữ nguyên*, dùng $W = C U^2\/2$.],
  [Công rút điện môi (đã ngắt nguồn)], [$ A = W' - W = Q^2/2 (1/C' - 1/C) > 0 $],
  [Nối hai tụ đã tích điện], [Cùng dấu: $Q = Q_1 + Q_2$. Trái dấu: $Q = abs(Q_1 - Q_2)$. Rồi $U = Q\/(C_1 + C_2)$, nhiệt $= W_"trước" - W_"sau"$.],
  [Lực hút giữa hai bản], [Mỗi bản chịu trường của *một* bản kia, $sigma\/(2 epsilon_0)$: $F = Q^2\/(2 epsilon_0 A)$. Treo lò xo: $x = F\/k_0$.],
  [Đánh thủng (4.1, tụ trụ)], [$E$ lớn nhất ở lõi: $U = E_d a ln (b\/a)$, cực đại khi $a = b\/e$.],
)

= Mục 6. Năm bước cho mọi bài tích phân

#bang(
  cot: (24mm, 1fr, 1fr), lien: true,
  dau: ([Bước], [Việc], [Lỗi hay gặp]),
  [*1. Chọn*], [$dif q = lambda dif x$, $sigma dot 2 pi s dif s$, $rho dot 4 pi r^2 dif r$], [quên $2 pi s$ hoặc $4 pi r^2$],
  [*2. Chiếu*], [$arrow(E)$: bỏ thành phần triệt tiêu, nhân $cos$. $V$: *không chiếu*], [chiếu cả $V$; quên $cos$ nên mũ là $1$ thay vì $3\/2$],
  [*3. Gom*], [đưa hằng số ra ngoài, xác định biến chạy], [lẫn biến chạy $s$ với $r$ cố định],
  [*4. Tính*], [có $x$ trên tử: $s dif s = x dif x$; không có: tam giác], [quên cận; $sqrt(z^2) = abs(z)$],
  [*5. Thử*], [đơn vị; cho $z -> infinity$ phải ra $k Q\/r^2$ hoặc $k Q\/r$], [bỏ qua bước này],
)

== Mẫu: hai bài viết gọn năm bước

#let mau-bai(tieu-de, ..b) = block(width: 100%, stroke: 0.6pt + xanh, radius: 3pt, inset: 10pt)[
  #text(fill: xanh, weight: "bold", tieu-de)
  #for (i, x) in b.pos().enumerate() [#block(above: 8pt, below: 8pt)[*#(i + 1).* #x]]
]
#grid(
  columns: (1fr, 1fr), gutter: 12pt,
  mau-bai([Bài 3.8 – $E$ trên trục đĩa bán kính $a$],
    [$dif q = sigma dot 2 pi s dif s$ (vành bán kính $s$).],
    [Chỉ còn dọc trục, $cos alpha = b\/r$, với $r = sqrt(s^2 + b^2)$: $ dif E = (k dif q)/r^2 dot b/r $],
    [Gom hằng số: $ E = 2 pi k sigma b integral_0^a (s dif s)/r^3 $],
    [Có $s$ trên tử, $s dif s = r dif r$: $ integral (dif r)/r^2 = 1/b - 1/sqrt(a^2 + b^2) $ $ E = sigma/(2 epsilon_0) (1 - b/sqrt(a^2 + b^2)) $],
    [$b -> 0$: $sigma\/(2 epsilon_0)$. $b >> a$: $k Q\/b^2$. Đúng.],
  ),
  mau-bai([Bài 1.11a – $E$ trên trung trực thanh dài $L$],
    [$dif q = lambda dif x$, từ $-L\/2$ đến $L\/2$.],
    [Chỉ còn vuông góc, $cos u = y\/s$, với $s = sqrt(x^2 + y^2)$: $ dif E = (k dif q)/s^2 dot y/s $],
    [Gom hằng số: $ E = k lambda y integral_(-L\/2)^(L\/2) (dif x)/s^3 $],
    [Không có $x$ trên tử, dùng tam giác ($c = y$): $ integral (dif x)/s^3 = [x/(y^2 s)]_(-L\/2)^(L\/2) = L/(y^2 d) $ $ E = (k lambda L)/(y d) = (k Q)/(y d), quad d = sqrt(y^2 + L^2\/4) $],
    [$y >> L$: $d approx y$, $E approx k Q\/y^2$. Đúng.],
  ),
)

#pagebreak(weak: true)
= Mục 7. Bản đồ 50 câu của năm đề

Ôn lại dòng cùng tên: câu 1–3 ở mục 2, câu 4–6 ở mục 3, câu 7–8 ở mục 4, câu 9–10 ở mục 5.

#{
  set text(size: 9pt)
  set par(leading: 0.4em)
  show table.cell: set text(size: 9pt)
  table(
    columns: (9mm,) + (1fr,) * 5,
    align: (x, y) => if x == 0 or y == 0 { center + horizon } else { left + horizon },
    inset: (x: 4pt, y: 3.6pt), stroke: 0.4pt + luma(75%),
    fill: (x, y) => if y == 0 { xanh } else if calc.even(y) { rgb("#f3f7fb") },
    table.header(..([Câu], [Đề 1], [Đề 2], [Đề 3], [Đề 4], [Đề 5]).map(d => text(fill: white, weight: "bold", d))),
    [*1*], [Lực bằng 0 trên trục], [Hai quả cầu treo], [Giọt dầu], [Nhúng vào điện môi], [Đối diện một đầu],
    [*2*], [Coulomb, cộng vector], [Lệch trong tụ, tới màn], [Ném xiên trong $arrow(E)$], [Dao động nhỏ (vành)], [Cực trị $E$ vành (mục 1)],
    [*3*], [Thanh, đường kéo dài], [Nửa vành $plus.minus Q$], [Thanh, trung trực], [Lực giữa hai thanh], [Nửa dây và cung],
    [*4*], [Thế năng của hệ], [Gradient], [Đồ thị $V(x)$], [Gần nhất, bia tự do], [Hai trụ, tỉ số $ln$],
    [*5*], [Vành khuyên], [Thanh và năng lượng], [Phần tư đĩa], [Đĩa $sigma = alpha s$, tại tâm], [Thế năng của hệ],
    [*6*], [Thanh $lambda = alpha x$], [Vỏ cầu], [Hai cầu nối dây], [$rho_0 (1 - r\/R)$ (mục 4)], [Lớp cầu, tại tâm],
    [*7*], [Điện thông $Q\/6 epsilon_0$], [Trụ đặc, ở ngoài], [Hốc cầu], [Ống trụ $rho = alpha\/r$], [Cầu đặc; dao động (mục 2)],
    [*8*], [Vỏ dẫn], [$rho prop r^m$], [Tấm dày, biết $V(z)$], [Nối đất (mục 3)], [Tấm dày cộng mặt phẳng],
    [*9*], [Ghép tụ có khóa], [Tụ trụ], [Xếp chồng (tụ cầu)], [Nối hai tụ], [Mật độ năng lượng],
    [*10*], [Ngắt nguồn], [Lớp điện môi $d\/3$], [Lực hút giữa hai bản], [Đặt cạnh nhau, xếp chồng; công rút], [Đánh thủng; cực trị (mục 1)],
  )
}

#pagebreak()
= Phiếu A <phieu-a>

#text(size: 9.5pt, fill: xam)[Viết đáp án ra giấy trắng, rồi chấm bằng trang sau. Đúng thì đánh dấu vào ô của lần đó. Đạt khi đúng từ 24/28 câu. Phiếu B ở sau phần đáp án phiếu A.]

#let o-trong = box(width: 8pt, height: 8pt, stroke: 0.6pt + xam)
#let cau-hoi = (
  ($integral (dif x)/(x^2 + c^2)^(3\/2)$, $x/(c^2 sqrt(x^2 + c^2))$),
  ($integral (x dif x)/(x^2 + c^2)^(3\/2)$, $-1/sqrt(x^2 + c^2)$),
  ($integral (x dif x)/sqrt(x^2 + c^2)$, $sqrt(x^2 + c^2)$),
  ($integral_(-l\/2)^(l\/2) (dif x)/(r - x)$, $ln (r + l\/2)/(r - l\/2)$),
  ($integral_(-l\/2)^(l\/2) (dif x)/(r - x)^2$, $l/(r^2 - l^2\/4)$),
  ($integral_R^infinity (dif r)/r^2$, $1/R$),
  ($integral_a^b (dif r)/r$, $ln b/a$),
  ($integral_0^r s^2 (1 - s/R) dif s$, $r^3/3 - r^4/(4 R)$),
  ($integral_0^r s^3 dif s$, $r^4/4$),
  ($integral_a^b (dif r)/r^2$, $1/a - 1/b$),
  ([$sqrt(1 + x) approx$ #h(8pt) ($abs(x) << 1$)], $1 + x/2$),
  ($1/sqrt(1 + x) approx$, $1 - x/2$),
  ([$ln (z + d)/(z - d) approx$ #h(8pt) ($z >> d$)], $(2 d)/z$),
  ($1 - e^(-x) approx$, $x$),
  ([$E$ trên trục vành], $(k Q z)/(R^2 + z^2)^(3\/2)$),
  ([$E$ trên trục đĩa], $sigma/(2 epsilon_0) (1 - z/sqrt(R^2 + z^2))$),
  ([$V$ trên trục đĩa], $sigma/(2 epsilon_0) (sqrt(R^2 + z^2) - abs(z))$),
  ([$E$ của thanh trên đường kéo dài (cách hai đầu $r_1, r_2$)], $(k Q)/(r_1 r_2)$),
  ([$V$ của thanh trên đường kéo dài], $k lambda ln (r_2/r_1), thick r_2 > r_1$),
  ([$E$ tại tâm nửa vành $plus.minus Q$], $(4 k Q)/(pi a^2)$),
  ([$E$ trong cầu đặc; trong trụ đặc], $(rho r)/(3 epsilon_0); quad (rho r)/(2 epsilon_0)$),
  ([$arrow(E)$ trong hốc cầu], $(rho arrow(a))/(3 epsilon_0)$),
  ([Cực đại của $E$ khi $rho = rho_0 (1 - r\/R)$], $(4 k Q)/(3 R^2) "tại" r = (2 R)/3$),
  ([Khoảng cách gần nhất (trực diện)], $d = (2 k q_1 q_2)/(m v_0^2)$),
  ([$C$ của quả cầu cô lập; tụ cầu], $4 pi epsilon_0 R; quad 4 pi epsilon_0 (a b)/(b - a)$),
  ([Tụ phẳng có lớp điện môi $d\/3$], $(3 kappa)/(2 kappa + 1) C_0$),
  ([Mật độ năng lượng; $W$ ngoài quả cầu], $(epsilon_0 E^2)/2; quad (k q^2)/(2 R)$),
  ([$W$ toàn phần của cầu đặc tích điện đều], $(3 k q^2)/(5 R)$),
)
#let cau-hoi-b = (
  ($integral (dif x)/sqrt(x^2 + c^2)$, $ln (x + sqrt(x^2 + c^2))$),
  ($integral_a^(a + l) (1/x - 1/(x + l)) dif x$, $ln (a + l)^2/(a (a + 2 l))$),
  ($integral_0^L (x dif x)/(d + x)$, $L - d ln (d + L)/d$),
  ([$E$ trên trục vành lớn nhất tại $z =$ ?, $E_max =$ ?], $R/sqrt(2); quad E_max = (2 k Q)/(3 sqrt(3) R^2)$),
  ([$E$ tại tâm cung góc mở $2 alpha$], $(2 k lambda)/R sin alpha$),
  ([Nửa dây dài, đối diện đầu dây: $E_perp$, $E_parallel$], $E_perp = E_parallel = (k lambda)/y$),
  ([Thanh, đối diện một đầu: $E_parallel$], $k lambda (1/y - 1/d)$),
  ([Độ lệch trên màn của electron qua tụ], $y = (e E L_1)/(m v_0^2) (L_1/2 + L_2)$),
  ([Hai quả cầu treo nhúng điện môi: $epsilon$], $rho_1/(rho_1 - rho_2) dot (sin^2 theta_1 tan theta_1)/(sin^2 theta_2 tan theta_2)$),
  ([$omega$ của điện tích trái dấu gần tâm vành], $sqrt((k Q abs(q))/(m R^3))$),
  ([Giọt dầu cân bằng], $q E = rho dot 4/3 pi r^3 g$),
  ([Thế năng của ba điện tích], $k ((q_1 q_2)/r_12 + (q_2 q_3)/r_23 + (q_1 q_3)/r_13)$),
  ([Gần nhất khi bia tự do], $d = (2 k q_1 q_2)/(mu v_0^2), thick mu = (m_1 m_2)/(m_1 + m_2)$),
  ([$V$ tại tâm đĩa: $sigma$ đều; $sigma = alpha s$ (theo $Q$, $R$)], $(2 k Q)/R; quad (3 k Q)/(2 R)$),
  ([$V$ tại tâm lớp cầu ($a -> b$, $rho$ đều)], $(rho (b^2 - a^2))/(2 epsilon_0)$),
  ([Giữa hai trụ: $V_N - V_M$], $U dot (ln (r_M\/r_N))/(ln (b\/a))$),
  ([Hai cầu dẫn nối dây: $Q$, $E$ theo $R$], $Q prop R; quad E prop 1\/R$),
  ([Vỏ trong nối đất, vỏ ngoài $q_2$: $q_1 =$], $-q_2 R_1/R_2$),
  ([Điện thông qua hình vuông cạnh $a$ ($Q$ cách tâm $a\/2$)], $Q/(6 epsilon_0)$),
  ([Tấm dày biết $V(z)$: $rho =$], $epsilon_0 (dif E)/(dif z) = -epsilon_0 (dif^2 V)/(dif z^2)$),
  ([$V$ của thanh trên trung trực (dài $l$, cách $y$)], $2 k lambda ln (l\/2 + sqrt(y^2 + l^2\/4))/y$),
  ([$E$ ngoài trụ đặc $rho$ đều], $(rho R^2)/(2 epsilon_0 r)$),
  ([$C$ của tụ trụ], $(2 pi kappa epsilon_0 L)/(ln (b\/a))$),
  ([Lực hút giữa hai bản tụ phẳng], $Q^2/(2 epsilon_0 A)$),
  ([Nối hai tụ, các bản trái dấu: $U =$], $abs(Q_1 - Q_2)/(C_1 + C_2)$),
  ([Công rút điện môi khi đã ngắt nguồn], $Q^2/2 (1/C' - 1/C)$),
  ([$W$ trong lớp điện môi $R -> b$ bọc quả cầu $q$], $(k q^2)/(2 kappa) (1/R - 1/b)$),
  ([Tụ trụ sắp đánh thủng: $U$; cực đại khi $a =$], $E_d a ln b/a; quad a = b/e$),
)
#let phieu(cau-hoi, dap) = {
  let n = int(cau-hoi.len() / 2)
  let hai-cot = range(n)
  set text(size: 10pt)
  let dong(i) = (
    text(fill: xam)[#(i + 1)],
    if dap { cau-hoi.at(i).at(1) } else { cau-hoi.at(i).at(0) },
  ) + if dap { () } else { (stack(dir: ltr, spacing: 4pt, o-trong, o-trong, o-trong),) }
  table(
    columns: if dap { (8mm, 1fr, 8mm, 1fr) } else { (8mm, 1fr, 16mm, 8mm, 1fr, 16mm) },
    align: (x, y) => if dap { if calc.even(x) { center + horizon } else { left + horizon } } else { if calc.rem(x, 3) == 1 { left + horizon } else { center + horizon } },
    inset: (x: 6pt, y: 0pt),
    rows: 15.2mm,
    stroke: 0.4pt + luma(75%),
    ..hai-cot.map(i => dong(i) + dong(i + n)).flatten(),
  )
}
#phieu(cau-hoi, false)

#pagebreak()
= Đáp án phiếu A

#phieu(cau-hoi, true)

#pagebreak()
= Phiếu B <phieu-b>

#text(size: 9.5pt, fill: xam)[Thêm các công thức dùng trong năm đề. Đạt khi đúng từ 24/28 câu.]

#phieu(cau-hoi-b, false)

#pagebreak()
= Đáp án phiếu B

#phieu(cau-hoi-b, true)
