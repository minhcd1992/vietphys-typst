// Công thức cần nhớ — Phần 1. Tĩnh điện học (tổng hợp từ lời giải chương 1, 2, 3, 4).
// Biên dịch từ gốc kho: typst compile du-an/bt-dien-tu/cong-thuc-tinh-dien.typ --root .
#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh/cong-cu.typ": mau
#import "hinh/hinh-01-dien-truong.typ": ve-giai-day-thang-1-11, ve-de-thanh-1-12, ve-de-thanh-1-14, ve-de-ban-nguyet-1-13, ve-de-ban-cau-1-16
#import "hinh/hinh-03-gauss.typ": ve-de-dia-3-8
#import "hinh/hinh-02-dien-the.typ": ve-de-vanh-tron-2-7, ve-de-dia-tron-2-8, ve-de-phan-tu-dia-2-17, ve-giai-thanh-keo-dai-2-15

#show: vp-workbook.with(
  title: "Công thức cần nhớ — Tĩnh điện học",
  page: dien-tu-page + (font-size: 10.5pt),
  header: vp-header(
    left-text: "Công thức cần nhớ",
    center-text: "TĨNH ĐIỆN HỌC",
    right-text: "Chương 1 – 4",
    color: rgb("52636b"),
    line-width: 0.4pt,
  ),
  footer: dien-tu-footer,
)

#let xanh = rgb("#124874")
#let do = rgb("#CF373D")
#set par(first-line-indent: 0pt, justify: false)
#show math.equation.where(block: true): set block(above: 5pt, below: 5pt)

// Bảng công thức: cột cuối ghi các bài đã dùng. dong: các bộ (nội dung, công thức, bài).
#let bang(cot: (1fr, 1.5fr, 19mm), dau: ([Nội dung], [Công thức], [Bài]), ..dong) = {
  set text(size: 10pt)
  set table.cell(breakable: false)
  let co-bai = dau.last() == [Bài]
  table(
    columns: cot,
    align: (x, y) => if (co-bai and x == cot.len() - 1) or y == 0 { center + horizon } else { left + horizon },
    inset: (x: 6pt, y: 5pt),
    stroke: 0.4pt + luma(75%),
    fill: (x, y) => if y == 0 { xanh } else if calc.even(y) { rgb("#f3f7fb") },
    table.header(..dau.map(d => text(fill: white, weight: "bold", d))),
    ..dong.pos().map(d => {
      let c = d
      let cuoi = c.pop()
      c + (if co-bai { text(size: 8.5pt, fill: luma(35%), cuoi) } else { cuoi },)
    }).flatten(),
  )
}
// Khung nhấn mạnh.
#let nho(tieu-de, noi-dung) = block(
  width: 100%, breakable: false, fill: rgb("#fdf3f3"), stroke: (left: 3pt + do), inset: (x: 10pt, y: 8pt),
)[#text(fill: do, weight: "bold", tieu-de) #h(4pt) #noi-dung]
#let nhỏ(h, s: 78%) = align(center, scale(s, reflow: true, h))

#align(center)[
  #text(size: 17pt, weight: "bold", fill: xanh)[CÔNG THỨC CẦN NHỚ — TĨNH ĐIỆN HỌC]
  #v(-4pt)
  #text(size: 10pt, fill: luma(35%))[Tổng hợp từ 70 bài của bốn chương: Điện trường, Điện thế, Định luật Gauss, Tụ điện. Cột bên phải ghi số bài đã dùng.]
]

= Hằng số và quy ước

#bang(
  cot: (1fr, 1.6fr), dau: ([Đại lượng], [Giá trị]),
  ([Hằng số Coulomb], [$k = 1\/(4 pi epsilon_0) = 8.99 times 10^9 thin "N m"^2\/"C"^2$]),
  ([Hằng số điện], [$epsilon_0 = 8.854 times 10^(-12) thin "F/m"$]),
  ([Điện tích nguyên tố], [$e = 1.602 times 10^(-19) thin "C"$; #h(6pt) $1 thin "eV" = 1.602 times 10^(-19) thin "J"$]),
  ([Khối lượng electron, proton], [$m_e = 9.109 times 10^(-31) thin "kg"$; #h(6pt) $m_p = 1.673 times 10^(-27) thin "kg"$]),
  ([Hằng số hấp dẫn, gia tốc rơi tự do], [$G = 6.674 times 10^(-11) thin "N m"^2\/"kg"^2$; #h(6pt) $g = 9.81 thin "m/s"^2$]),
  ([Đổi đơn vị], [$1 thin "μC" = 10^(-6) thin "C"$; $1 thin "nC" = 10^(-9) thin "C"$; $1 thin "pC" = 10^(-12) thin "C"$; $1 thin "Å" = 10^(-10) thin "m"$; $1 thin "u" = 1.66 times 10^(-27) thin "kg"$]),
)
#nho[Ba cách viết tương đương hay dùng khi rút gọn:][
  $4 pi epsilon_0 k = 1$, #h(6pt) $2 pi k = 1\/(2 epsilon_0)$, #h(6pt) $4 pi k = 1\/epsilon_0$.
]

= Chương 1. Định luật Coulomb — Điện trường

== Định luật cơ bản

#bang(
  ([Lực Coulomb giữa hai điện tích điểm (chân không)], [$ F = k abs(q_1 q_2)/r^2 $], [1.1 – 1.4, 1.10, 1.18]),
  ([Trong điện môi hằng số $epsilon$: lực giảm $epsilon$ lần], [$ F = k abs(q_1 q_2)/(epsilon r^2) $], [1.19]),
  ([Lực điện lên điện tích $q$], [$ arrow(F) = q arrow(E) $ $q > 0$: cùng chiều $arrow(E)$; $q < 0$: ngược chiều $arrow(E)$], [1.4, 1.6 – 1.9]),
  ([Điện trường của điện tích điểm], [$ E = k abs(q)/r^2 $ hướng ra xa $q$ nếu $q > 0$, hướng về $q$ nếu $q < 0$], [1.4, 1.10]),
  ([Chồng chất điện trường], [$ arrow(E) = arrow(E)_1 + arrow(E)_2 + dots $ $ arrow(E) perp: E = sqrt(E_1^2 + E_2^2), quad tan beta = E_2\/E_1 $], [1.4, 1.10, 2.4]),
  ([Phân bố liên tục], [$ arrow(E) = integral (k dif q)/r^2 thin arrow(e)_r $], [1.11 – 1.17]),
  ([Mật độ điện tích], [$ dif q = lambda dif l = sigma dif S = rho dif tau $], [mọi bài tích phân]),
  ([Đường sức: số đường tỉ lệ với độ lớn điện tích], [$ abs(q_1/q_2) = N_1/N_2 $ ra khỏi điện tích dương, đi vào điện tích âm], [1.5]),
)

== Điện trường của các phân bố thường gặp

#bang(
  cot: (48mm, 1fr, 18mm), dau: ([Hình], [Kết quả], [Bài]),
  (nhỏ(ve-giai-day-thang-1-11), [*Thanh dài $L$, điểm trên đường trung trực*, cách thanh $y$: $ E = (k lambda L)/(y sqrt(y^2 + L^2\/4)) $], [1.11, 1.17]),
  (nhỏ(ve-de-thanh-1-12), [*Thanh dài $a$, điểm đối diện một đầu*, cách đầu đó $x$ (vuông góc thanh): $ E_x = (k Q)/(x sqrt(x^2 + a^2)), quad E_y = (k Q)/a (1/sqrt(x^2 + a^2) - 1/x) $], [1.12]),
  (nhỏ(ve-de-thanh-1-14), [*Thanh dài $L$, điểm trên đường kéo dài.* Cách đầu gần $a$, hoặc cách trung điểm $r$: $ E = (k Q)/(a(a + L)) = (k Q)/(r^2 - L^2\/4) $], [1.14, 1.15, 2.15]),
  (table.cell(colspan: 2)[*Thanh bất kì* từ $x_1$ đến $x_2$ trên trục $x$, điểm $P(0, y)$: $ E_x = k lambda (1/sqrt(x_2^2 + y^2) - 1/sqrt(x_1^2 + y^2)), quad E_y = (k lambda)/y (x_2/sqrt(x_2^2 + y^2) - x_1/sqrt(x_1^2 + y^2)) $], [1.17]),
  (nhỏ(ve-de-vanh-tron-2-7), [*Vành tròn bán kính $R$*, điểm trên trục cách tâm $z$: $ E = (k Q z)/(R^2 + z^2)^(3\/2), quad E("tâm") = 0 $], [1.11]),
  (nhỏ(ve-de-dia-3-8), [*Đĩa tròn bán kính $a$*, điểm trên trục cách tâm $b$: $ E = sigma/(2 epsilon_0) (1 - b/sqrt(a^2 + b^2)) $], [3.8, 3.13]),
  (nhỏ(ve-de-ban-nguyet-1-13), [*Nửa vành tròn bán kính $a$*, một nửa $+Q$, một nửa $-Q$, tại tâm: $ E = (4 k Q)/(pi a^2) $ hướng từ phía $+Q$ sang phía $-Q$], [1.13]),
  (nhỏ(ve-de-ban-cau-1-16, s: 75%), [*Mặt bán cầu tích điện đều $sigma$*, tại tâm: $ E = sigma/(4 epsilon_0) $], [1.16]),
)

== Cơ học dùng kèm

#bang(
  ([Cân bằng của điện tích], [$ sum arrow(F) = arrow(0) $ rồi chiếu lên hai trục], [1.1, 1.2, 1.6, 1.16, 1.18]),
  ([Lực đàn hồi; lực hấp dẫn], [$ F_"đh" = k_s Delta l, quad F_"hd" = G (m_1 m_2)/r^2 $], [1.1, 1.2, 1.4]),
  ([Hai quả cầu treo dây dài $L$, mỗi dây lệch $theta$], [$ F_"điện" = m g tan theta, quad r = 2 L sin theta $], [1.18, 1.19]),
  ([Nhúng trong chất lỏng ($rho_2$): trọng lượng biểu kiến], [$ P' = (rho_1 - rho_2) V g $ $ epsilon = rho_1/(rho_1 - rho_2) dot (sin^2 theta_1 tan theta_1)/(sin^2 theta_2 tan theta_2) $], [1.19]),
  ([Giọt dầu cân bằng trong điện trường], [$ abs(q) E = rho dot 4/3 pi a^3 dot g $], [1.6]),
  ([Electron quay quanh hạt nhân: lực Coulomb là lực hướng tâm], [$ (k e^2)/r^2 = (m v^2)/r quad => quad v = sqrt((k e^2)/(m r)) $], [1.3]),
  ([Gia tốc trong điện trường đều], [$ a = (abs(q) E)/m $], [1.7 – 1.9, 2.3]),
  ([Bay vuông góc với $arrow(E)$ (vào giữa hai bản)], [$ t = x/v_0, quad y = 1/2 a t^2 = (abs(q) E x^2)/(2 m v_0^2) $], [1.9]),
  ([Bay xiên góc $theta$, rơi trở lại cùng độ cao], [$ t = (2 v_0 sin theta)/a, quad D = (v_0^2 sin 2 theta)/a $ Hai góc phụ nhau cho cùng tầm xa: $theta_1 + theta_2 = 90 degree$], [1.8]),
  ([Dao động nhỏ dưới lực không đổi $F = Q E$, dây dài $R$], [$ T = 2 pi sqrt((m R)/(Q E)) $], [1.16]),
)

= Chương 2. Điện thế

== Định luật cơ bản

#bang(
  ([Công của lực điện], [$ A_(A B) = q U_(A B) = q(V_A - V_B) $ chỉ phụ thuộc điểm đầu và điểm cuối; trên đường kín $A = 0$], [2.2, 2.5, 2.13, 2.15]),
  ([Thế năng và công], [$ W = q V, quad Delta W = -A_"điện" $ Đưa chậm: $A_"ngoài" = +Delta W$], [2.1, 2.2, 2.9]),
  ([Định lí động năng], [$ 1/2 m v^2 - 1/2 m v_0^2 = q(V_"đầu" - V_"cuối") $], [2.3, 2.5, 2.9, 2.12]),
  ([Tăng tốc từ nghỉ qua hiệu điện thế $U$], [$ v = sqrt((2 abs(q) U)/m) $], [2.5, 2.12]),
  ([Quãng đường bị hãm trong điện trường đều], [$ s = (m v_0^2)/(2 abs(q) E) $], [2.3]),
  ([Điện trường đều], [$ U = E d $ ($d$ đo dọc theo đường sức); di chuyển vuông góc đường sức: $U = 0$], [2.2, 2.4, 2.5, 2.12]),
  ([Từ $arrow(E)$ suy ra $V$], [$ V_A - V_B = integral_A^B arrow(E) dot dif arrow(l), quad V(r) = integral_r^infinity E dif r $], [2.18 – 2.22, 4.6]),
  ([Từ $V$ suy ra $arrow(E)$], [$ arrow(E) = -nabla V = -((partial V)/(partial x) arrow(i) + (partial V)/(partial y) arrow(j) + (partial V)/(partial z) arrow(k)), quad E_r = -(dif V)/(dif r) $], [2.11, 2.15, 2.22]),
  ([Thế năng tương tác của hai điện tích], [$ W = (k q_1 q_2)/r $], [2.6, 2.10]),
  ([Khoảng cách gần nhất (va chạm trực diện)], [$ 1/2 m v_0^2 = (k q_1 q_2)/d $], [2.6]),
  ([Hai quả cầu cùng điện thế], [$ Q_B/Q_A = R_B/R_A, quad E_B/E_A = R_A/R_B $], [2.21]),
)
#nho[Ghi nhớ:][$arrow(E)$ hướng về phía điện thế giảm và vuông góc với mặt đẳng thế. Điện thế là số (cộng đại số), điện trường là vector (phải chiếu).]

== Điện thế của các phân bố (mốc ở vô cực)

#bang(
  cot: (48mm, 1fr, 18mm), dau: ([Hình], [Kết quả], [Bài]),
  (table.cell(colspan: 2)[*Điện tích điểm*, và mọi phân bố mà các $dif q$ cách đều $P$ khoảng $R$ (cung tròn, đường tròn, tại tâm): $ V = (k Q)/R $], [2.13, 2.14, 2.16]),
  (nhỏ(ve-de-vanh-tron-2-7), [*Vành tròn*, trên trục: $ V = (k Q)/sqrt(R^2 + z^2) $], [2.7, 2.16]),
  (nhỏ(ve-de-dia-tron-2-8), [*Đĩa tròn*, trên trục: $ V = sigma/(2 epsilon_0) (sqrt(R^2 + z^2) - abs(z)) $], [2.8]),
  (nhỏ(ve-de-phan-tu-dia-2-17), [*Một phần tư đĩa*, trên trục: $ V = sigma/(8 epsilon_0) (sqrt(R^2 + z^2) - abs(z)) $], [2.17]),
  (nhỏ(ve-giai-thanh-keo-dai-2-15, s: 72%), [*Thanh dài $l$*, trên đường kéo dài, cách trung điểm $r > l\/2$: $ V = k lambda ln (2 r + l)/(2 r - l) $ Thanh từ $-d$ đến $d$, mang $Q$: $ V = (k Q)/(2 d) ln (z + d)/(z - d) $], [2.9, 2.15]),
  (table.cell(colspan: 2)[*Vỏ cầu bán kính $R$* tích điện $q$: $ V = cases(k q\/R & "khi" r <= R, k q\/r & "khi" r >= R) $ Nhiều vỏ đồng tâm: cộng điện thế của từng vỏ.], [2.20]),
  (table.cell(colspan: 2)[*Cầu đặc tích điện đều*: $ V = cases(k q (3 R^2 - r^2)\/(2 R^3) & "khi" r <= R, k q\/r & "khi" r >= R) $], [4.7]),
  (table.cell(colspan: 2)[*Hai trụ đồng trục* (bán kính $r_1 < r_2$): $ U = lambda/(2 pi epsilon_0) ln r_2/r_1, quad E(r) = U/(r ln(r_2\/r_1)) $], [2.18, 2.19]),
)

= Chương 3. Định luật Gauss

== Định luật cơ bản

#bang(
  ([Điện thông qua mặt phẳng, điện trường đều], [$ Phi = E S cos theta, quad theta = (arrow(E), arrow(n)) $ Cho góc với _mặt_ là $alpha$ thì $theta = 90 degree - alpha$], [3.5]),
  ([Điện thông tổng quát], [$ Phi = integral_S arrow(E) dot dif arrow(S) $], [3.2]),
  ([*Định luật Gauss*], [$ integral.cont_S arrow(E) dot dif arrow(S) = q_"trong"/epsilon_0 $], [toàn chương 3]),
  ([Trong điện môi], [$ integral.cont_S arrow(D) dot dif arrow(S) = q_"tự do", quad D = kappa epsilon_0 E $], [4.9]),
  ([Điện thông qua một mặt của khối đều $n$ mặt, $q$ ở tâm], [$ Phi_"mặt" = q/(n epsilon_0) $], [3.2, 3.3]),
  ([Vật dẫn cân bằng], [$E = 0$ bên trong; điện tích chỉ ở bề mặt; sát mặt ngoài $E = sigma\/epsilon_0$], [2.18, 3.16]),
  ([Hưởng ứng toàn phần (vỏ dẫn bao quanh $q$)], [$ q_"mặt trong" = -q, quad q_"mặt ngoài" = Q_"vỏ" + q $], [3.16]),
)

== Ba mặt Gauss mẫu

#bang(
  cot: (1fr, 1.2fr, 1.2fr), dau: ([Đối xứng], [Mặt Gauss], [Vế trái của định luật Gauss]),
  ([Cầu], [mặt cầu đồng tâm bán kính $r$], [$E dot 4 pi r^2$]),
  ([Trụ (dây, ống dài)], [trụ đồng trục bán kính $r$, dài $l$ (hai đáy: $Phi = 0$)], [$E dot 2 pi r l$]),
  ([Mặt phẳng vô hạn], [trụ vuông góc với mặt, đáy $S$], [$E dot 2 S$]),
)

== Điện trường từ định luật Gauss

#bang(
  ([Mặt phẳng vô hạn; hai bản trái dấu], [$ E = sigma/(2 epsilon_0); quad E = sigma/epsilon_0 $], [2.12, 3.8, 3.13]),
  ([Dây thẳng dài vô hạn], [$ E = lambda/(2 pi epsilon_0 r) $], [2.19, 3.6]),
  ([Trụ đặc, $rho$ đều], [$ E = cases(rho r\/(2 epsilon_0) & "khi" r <= R, lambda\/(2 pi epsilon_0 r) & "khi" r >= R), quad lambda = rho pi R^2 $], [3.7]),
  ([Hai ống trụ $-lambda$, $+lambda$], [$ E = cases(0 & "khi" r < R_1, lambda\/(2 pi epsilon_0 r) & "khi" R_1 < r < R_2, 0 & "khi" r > R_2) $], [3.12]),
  ([Vỏ cầu, $q$], [$ E = cases(0 & "khi" r < R, k q\/r^2 & "khi" r > R) $], [2.20, 3.16]),
  ([Cầu đặc, $rho$ đều], [$ arrow(E) = cases(rho arrow(r)\/(3 epsilon_0) & "khi" r <= R, k q\/r^2 thin arrow(e)_r & "khi" r >= R) $], [3.11, 4.7]),
  ([Lớp cầu $a <= r <= b$, $rho$ đều], [$ E = cases(0 & "khi" r < a, rho/(3 epsilon_0)(r - a^3\/r^2) & "khi" a <= r <= b, rho(b^3 - a^3)\/(3 epsilon_0 r^2) & "khi" r >= b) $], [3.9]),
  ([Hốc cầu trong quả cầu đặc], [$ arrow(E) = rho/(3 epsilon_0) arrow(a), quad arrow(a) = arrow(O O') quad "(điện trường đều)" $], [1.21, 3.11]),
  ([$rho = rho_s r\/R$], [$ Q = pi rho_s R^3; quad E = cases(rho_s r^2\/(4 epsilon_0 R) & "khi" r <= R, rho_s R^3\/(4 epsilon_0 r^2) & "khi" r >= R) $], [1.22, 3.10]),
  ([$rho = rho_0 (1 - r\/R)$, $rho_0 = 3Q\/(pi R^3)$], [$ E = cases(k Q (4 R r - 3 r^2)\/R^4 & "khi" r <= R, k Q\/r^2 & "khi" r >= R) $ $ E_max = (4 k Q)/(3 R^2) "tại" r = (2 R)/3 $], [2.22, 3.14]),
  ([$rho = rho_0 e^(-alpha r^3)$], [$ E = rho_0/(3 epsilon_0 alpha r^2) (1 - e^(-alpha r^3)) $], [1.20]),
)
#nho[Mẹo:][mật độ không đều thì luôn tính $q(r) = integral_0^r rho(s) thin 4 pi s^2 dif s$ trước, rồi $E = k q(r)\/r^2$. Kiểm tra kết quả bằng tính liên tục tại mặt phân cách (khi không có điện tích mặt).]

= Chương 4. Tụ điện — Điện môi

#bang(
  ([Định nghĩa điện dung], [$ C = Q/U $], [4.1 – 4.10]),
  ([Tụ phẳng (có điện môi $kappa$)], [$ C = (kappa epsilon_0 A)/d $], [4.1 – 4.5]),
  ([Quả cầu cô lập bán kính $R$], [$ C = 4 pi epsilon_0 R = R\/k $], [4.6]),
  ([Tụ cầu ($a < r < b$)], [$ C = 4 pi epsilon_0 kappa (a b)/(b - a) $], [4.5, 4.9]),
  ([Tụ cầu hai lớp điện môi], [$ C = (4 pi epsilon_0)/(display(1/kappa_1 (1/a - 1/b) + 1/kappa_2 (1/b - 1/c))) $], [4.9]),
  ([Điện trường, điện tích trong tụ phẳng], [$ E = U/d = sigma/(kappa epsilon_0), quad Q = kappa epsilon_0 A E $], [4.1, 4.4, 4.8]),
  ([Giới hạn đánh thủng], [$ Q_max = epsilon_0 A E_max, quad U_max = E_max d $], [4.1]),
  ([Ghép nối tiếp (điện môi _xếp chồng_, chung $Q$)], [$ 1/C = 1/C_1 + 1/C_2 $], [4.8, 4.9]),
  ([Ghép song song (điện môi _đặt cạnh nhau_, chung $U$)], [$ C = C_1 + C_2 $], [4.10]),
  ([Tụ phẳng có lớp điện môi dày $d\/3$], [$ C = (3 kappa)/(2 kappa + 1) C_0 $], [4.8]),
  ([Hai điện môi, mỗi chất nửa diện tích], [$ C = (epsilon_0 A)/(2 d) (kappa_1 + kappa_2) $], [4.10]),
  ([Năng lượng vật dẫn, tụ điện], [$ W = 1/2 Q U = 1/2 C U^2 = Q^2/(2 C) $], [4.6]),
  ([Mật độ năng lượng điện trường], [$ w = 1/2 epsilon_0 E^2, quad W = integral w dif tau, quad dif tau = 4 pi r^2 dif r $], [4.6, 4.7]),
  ([Năng lượng qua điện thế], [$ W = 1/2 integral rho V dif tau $], [4.7]),
  ([Quả cầu dẫn (chỉ có năng lượng ngoài)], [$ W = (k q^2)/(2 R) $], [4.6]),
  ([Quả cầu đặc tích điện đều], [$ W_"trong" = (k q^2)/(10 R), quad W_"ngoài" = (k q^2)/(2 R), quad W = (3 k q^2)/(5 R) $], [4.7]),
)

= Công cụ toán học

== Phần tử vi phân

#bang(
  ([Đoạn thẳng; cung tròn bán kính $R$], [$ dif q = lambda dif x; quad dif q = lambda R dif phi $], [1.11 – 1.17, 2.14]),
  ([Vành mỏng trên đĩa; trên phần tư đĩa], [$ dif S = 2 pi s dif s; quad dif S = pi/2 s dif s $], [2.8, 2.17, 3.8]),
  ([Vành mỏng trên mặt cầu bán kính $R$], [$ dif S = 2 pi R^2 sin theta dif theta $], [1.16]),
  ([Lớp cầu mỏng], [$ dif tau = 4 pi r^2 dif r $], [1.20, 1.22, 2.22, 3.10, 3.14, 4.7]),
  ([Tổng điện tích], [$ Q = integral lambda dif l = integral sigma dif S = integral_0^R rho(r) thin 4 pi r^2 dif r $], [1.22, 3.14]),
)

== Nguyên hàm hay dùng

#bang(
  cot: (1fr, 1fr, 22mm), dau: ([Nguyên hàm], [Ghi chú], [Bài]),
  ([$ integral x^n dif x = x^(n + 1)/(n + 1) quad (n != -1) $], [cầu có $rho(r)$ đa thức; năng lượng], [1.22, 2.22, 3.10, 3.14, 4.7]),
  ([$ integral (dif x)/x^2 = -1/x $], [điện trường $prop 1\/r^2$], [2.14, 2.22, 4.6, 4.9]),
  ([$ integral (dif x)/x = ln abs(x) $], [đối xứng trụ], [2.18, 2.19]),
  ([$ integral (dif x)/(c - x) = -ln abs(c - x) $], [điện thế của thanh], [2.9, 2.15]),
  ([$ integral (dif x)/(c - x)^2 = 1/(c - x), quad integral (dif x)/(c + x)^2 = -1/(c + x) $], [điện trường của thanh, điểm trên đường kéo dài], [1.14, 1.15]),
  ([$ integral (x dif x)/sqrt(x^2 + c^2) = sqrt(x^2 + c^2) $], [điện thế của đĩa], [2.8, 2.17]),
  ([$ integral (x dif x)/(x^2 + c^2)^(3\/2) = -1/sqrt(x^2 + c^2) $], [điện trường của đĩa, thành phần dọc thanh], [1.12, 1.17, 3.8]),
  ([$ integral (dif x)/(x^2 + c^2)^(3\/2) = x/(c^2 sqrt(x^2 + c^2)) $], [thành phần vuông góc thanh; đặt $x = c tan u$], [1.11, 1.12, 1.17, 3.2]),
)

== Tích phân xác định hay gặp

#bang(
  cot: (1fr, 1fr, 22mm), dau: ([Tích phân], [Tích phân], [Bài]),
  ([$ integral_R^infinity (dif r)/r^2 = 1/R $], [$ integral_a^b (dif r)/r^2 = 1/a - 1/b $], [2.14, 4.6, 4.9]),
  ([$ integral_a^b (dif r)/r = ln b/a $], [$ integral_(-l\/2)^(l\/2) (dif x)/(r - x) = ln (2 r + l)/(2 r - l) $], [2.15, 2.18, 2.19]),
  ([$ integral_(-l\/2)^(l\/2) (dif x)/(r - x)^2 = l/(r^2 - l^2\/4) $], [$ integral_0^L (dif s)/(a + s)^2 = L/(a (a + L)) $], [1.14, 1.15]),
  ([$ integral_(-L\/2)^(L\/2) (dif x)/(x^2 + y^2)^(3\/2) = L/(y^2 sqrt(y^2 + L^2\/4)) $], [$ integral_0^a (s dif s)/(s^2 + b^2)^(3\/2) = 1/b - 1/sqrt(a^2 + b^2) $], [1.11, 3.2, 3.8]),
  ([$ integral_0^R (s dif s)/sqrt(s^2 + z^2) = sqrt(R^2 + z^2) - abs(z) $], [$ integral_0^r s^3 dif s = r^4/4 $], [2.8, 2.17, 3.10]),
  ([$ integral_0^r s^2 (1 - s/R) dif s = r^3/3 - r^4/(4 R) $], [$ integral_0^R r^4 dif r = R^5/5 $], [2.22, 3.14, 4.7]),
)

== Khai triển Taylor và gần đúng ($abs(x) << 1$)

#bang(
  cot: (1fr, 1.15fr, 18mm), dau: ([Khai triển], [Áp dụng trong bài tập], [Bài]),
  ([*Tổng quát* $ (1 + x)^n approx 1 + n x + (n(n - 1))/2 x^2 $], [đưa về dạng $1 + x$ bằng cách đặt đại lượng _lớn_ ra ngoài căn], []),
  ([$ sqrt(1 + x) approx 1 + x/2 - x^2/8 $], [$ sqrt(R^2 + z^2) approx abs(z) + R^2/(2 abs(z)) quad (abs(z) >> R) $ đĩa $->$ điện tích điểm], [2.8]),
  ([$ 1/sqrt(1 + x) approx 1 - x/2 + (3 x^2)/8 $], [$ b/sqrt(a^2 + b^2) approx 1 - a^2/(2 b^2) quad (b >> a) $ $ 1/sqrt(x^2 + a^2) approx 1/x (1 - a^2/(2 x^2)) quad (x >> a) $], [1.12, 3.8]),
  ([$ 1/(1 plus.minus x) approx 1 minus.plus x + x^2 $], [$ 1/(r^2 - l^2\/4) approx 1/r^2 (1 + l^2/(4 r^2)) $ sai số khi coi thanh là điện tích điểm: $l^2\/(4 r^2)$], [1.14, 1.15]),
  ([$ ln(1 + x) approx x - x^2/2 $ $ ln (1 + x)/(1 - x) approx 2 x + (2 x^3)/3 $], [$ ln (z + d)/(z - d) approx (2 d)/z quad (z >> d) $ thanh $->$ điện tích điểm], [2.9]),
  ([$ e^(-x) approx 1 - x + x^2/2 $], [$ 1 - e^(-alpha r^3) approx alpha r^3 $ gần tâm, $E approx rho_0 r\/(3 epsilon_0)$; còn $x >> 1$ thì $e^(-x) approx 0$], [1.20]),
  ([$ sin x approx x, quad cos x approx 1 - x^2/2, quad tan x approx x $], [dao động nhỏ: $sin phi approx phi$], [1.16]),
  ([Lớp mỏng, $t << r$], [$ r(r + t) approx r^2 $ tụ cầu mỏng $->$ tụ phẳng], [4.5]),
)
#nho[Kiểm tra nhanh mọi đáp số:][ở rất xa, mọi hệ có điện tích toàn phần $Q$ phải cho $E -> k Q\/r^2$ và $V -> k Q\/r$.]

== Hình học, lượng giác, giải tích

#bang(
  ([Hình cầu \ Hình trụ; đĩa], [$ V = 4/3 pi R^3, quad S = 4 pi R^2 $ $ V = pi R^2 l, quad S_"bên" = 2 pi R l; quad S_"đĩa" = pi R^2 $], [chương 3, 4]),
  ([Bán kính từ thể tích], [$ r = ((3 V)/(4 pi))^(1\/3) ; quad V' = V/2 => r' = r/root(3, 2) $], [1.2, 1.6, 2.10, 4.5]),
  ([Công thức nhân đôi], [$ sin 2 theta = 2 sin theta cos theta $], [1.8]),
  ([Tam giác vuông tại $A$, góc $B = alpha$], [$ B A = B C cos alpha, quad A C = B C sin alpha $], [2.4]),
  ([Logarit], [$ ln a - ln b = ln a/b $], [2.9, 2.15]),
  ([Tìm cực đại], [$ (dif E)/(dif r) = 0 $ rồi xét dấu, so với miền ngoài], [3.14]),
  ([Ellipsoid tròn xoay quanh $O z$], [$ (x^2 + y^2)/A^2 + z^2/C^2 = 1 $ bán trục ngang $A$, bán trục dọc $C$], [2.11]),
  ([Vector trong hốc cầu], [$ arrow(r) - arrow(r)' = arrow(O M) - arrow(O' M) = arrow(O O') $], [1.21, 3.11]),
)

= Chọn cách giải

#bang(
  cot: (1fr, 1.6fr), dau: ([Dấu hiệu của đề], [Cách làm]),
  ([Đối xứng cầu, trụ dài, phẳng vô hạn], [*Định luật Gauss:* chọn mặt Gauss $->$ tính $q_"trong"$ $->$ suy ra $E$ từng miền.]),
  ([Thanh hữu hạn, vành, đĩa, cung, bán cầu], [*Tích phân:* chọn $dif q$ $->$ dùng đối xứng bỏ thành phần triệt tiêu $->$ chiếu $->$ tích phân.]),
  ([Hỏi điện thế của thanh, vành, đĩa], [$V = integral k dif q\/r$ (không phải chiếu). Cần $arrow(E)$ thì lấy $-dif V\/dif r$.]),
  ([Hỏi $V$ khi đã biết $E$ từng miền], [$V(r) = integral_r^infinity E dif r$, chia đường đi theo từng miền.]),
  ([Hỏi vận tốc, khoảng cách gần nhất], [Bảo toàn năng lượng: $1/2 m v^2 + q V = "const"$.]),
  ([Có hốc rỗng hoặc phần bị khoét], [Chồng chất: khối đặc $+rho$ cộng khối bù $-rho$.]),
  ([Vật dẫn, vỏ dẫn], [$E = 0$ trong kim loại $->$ suy ra điện tích từng mặt bằng Gauss và bảo toàn điện tích.]),
  ([Tụ nhiều điện môi], [Xếp chồng (cùng $Q$): nối tiếp. Đặt cạnh nhau (cùng $U$): song song.]),
  ([“Xét trường hợp $z >> R$”], [Đặt đại lượng lớn ra ngoài rồi khai triển Taylor.]),
)
