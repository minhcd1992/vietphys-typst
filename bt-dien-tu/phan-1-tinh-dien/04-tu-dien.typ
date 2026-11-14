#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
#import "../hinh/hinh-03-gauss.typ": *




#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)

// source-id: P1/4.1; pdf: 15
#vp-question(
  [
Xem mây và mặt đất là tụ phẳng, diện tích $A=1.0 thin "km"^2$, cách nhau $d=800 thin "m"$.
  ],
  type: "essay",
  num-style: _ => "4.1",
  source: [PDF gốc, trang 15],
  listEs: (
    [Tính điện dung.],
    [Không khí đánh thủng ở $E_("max")=3.0 times 10^6 thin "V/m"$; tính điện tích tối đa.],
  ),
  sol: [
(a) Đổi $A=10^6 thin "m"^2$. $C=epsilon_0 A/d=1.11 times 10^(-8) thin "F"=11.1 thin "nF"$.

(b) $U_("max")=E_("max")d=2.4 times 10^9 thin "V"$, nên $Q_("max")=C U_("max")=epsilon_0 A E_("max")=26.6 thin "C"$. Đây là ước tính theo mô hình tụ phẳng của đề.
  ],
)

// source-id: P1/4.2; pdf: 15
#vp-question(
  [
Tụ trong chip có $C=60.0 times 10^(-15) thin "F"$, diện tích mỗi bản $A=21.0 times 10^(-12) thin "m"^2$. Tìm khoảng cách bản, biểu diễn bằng ångström ($1 thin "Å"=10^(-10) thin "m"$).
  ],
  type: "essay",
  num-style: _ => "4.2",
  source: [PDF gốc, trang 15],
  sol: [
Đề chưa cho điện môi; giả sử chân không hoặc không khí. Từ $C=epsilon_0 A/d$,
$ d=epsilon_0 A/C=3.10 times 10^(-9) thin "m"=31.0 thin "Å". $
Nếu có điện môi tương đối $kappa$, cùng $C,A$ thì $d=kappa epsilon_0 A/C$; không thể xác định số duy nhất khi chưa biết $kappa$.
  ],
)

// source-id: P1/4.3; pdf: 15
#vp-question(
  [
Các tấm lệch của dao động ký là hai bản vuông cạnh $3.0 thin "cm"$, cách $5.0 thin "mm"$ trong chân không. Tìm điện dung.
  ],
  type: "essay",
  num-style: _ => "4.3",
  source: [PDF gốc, trang 15],
  sol: [
Bỏ qua hiệu ứng mép:
$ C=epsilon_0 A/d=(8.854 times 10^(-12) times 0.030^2)/0.0050=1.59 times 10^(-12) thin "F"=1.59 thin "pF". $
  ],
)

// source-id: P1/4.4; pdf: 15
#vp-question(
  [
Màng tế bào dày $d=7.5 thin "nm"$, hằng số điện môi tương đối $kappa=10$.
  ],
  type: "essay",
  num-style: _ => "4.4",
  source: [PDF gốc, trang 15],
  listEs: (
    [Tính điện dung trên $1 thin "cm"^2$.],
    [Với hiệu điện thế $85 thin "mV"$, tìm điện trường trong màng.],
  ),
  sol: [
(a) $C/A=kappa epsilon_0/d=0.0118 thin "F/m"^2$. Trên diện tích $10^(-4) thin "m"^2$, $C=1.18 times 10^(-6) thin "F"$; điện dung riêng là $1.18 thin "μF/cm"^2$.

(b) $E=U/d=0.085/(7.5 times 10^(-9))=1.13 times 10^7 thin "V/m"$. Điện môi ảnh hưởng quan hệ giữa điện tích và điện trường, còn với $U,d$ đã biết vẫn có $E=U/d$.
  ],
)

// source-id: P1/4.5; pdf: 15–16
#vp-question(
  [
Mô hình hồng cầu hình cầu: $m=1.00 times 10^(-12) thin "kg"$, mật độ $rho=1100 thin "kg/m"^3$, màng dày $t=100 thin "nm"$, $kappa=5.00$, $U=100 thin "mV"$.
  ],
  type: "essay",
  num-style: _ => "4.5",
  source: [PDF gốc, trang 15–16],
  listEs: (
    [Tìm thể tích, diện tích mặt.],
    [Xấp xỉ màng như tụ phẳng, tính $C$.],
    [Tính độ lớn điện tích trên mỗi mặt và số điện tích nguyên tố tương đương.],
  ),
  sol: [
(a) $V=m/rho=9.09 times 10^(-16) thin "m"^3$. Với $V=4 pi r^3/3$,
$ r=(3V/(4 pi))^(1/3)=6.01 thin "μm", quad A=4 pi r^2=4.54 times 10^(-10) thin "m"^2. $
(b) Vì $t/r approx 0.0166$ nhỏ, dùng $C=kappa epsilon_0 A/t=2.01 times 10^(-13) thin "F"$.

(c) $abs(Q)=C U=2.01 times 10^(-14) thin "C"$, $N=abs(Q)/e approx 1.26 times 10^5$. Hai mặt có điện tích đối dấu; đây là số điện tích nguyên tố tương đương trên một mặt, không phải tổng điện tích thuần của cả tụ.
  ],
)

// source-id: P1/4.6; pdf: 16
#vp-question(
  [
Một quả cầu kim loại bán kính $R = 1 thin "m"$ mang điện tích $q = 10^(-6) thin "C"$. Hãy tính:
  ],
  type: "essay",
  num-style: _ => "4.6",
  source: [PDF gốc, trang 16],
  listEs: (
    [Điện dung của quả cầu.],
    [Điện thế của quả cầu.],
    [Năng lượng trường tĩnh điện của quả cầu.],
  ),
  image: fig(ve-de-cau-kim-loai-4-6),
  image-side: "right",
  sol: [
Coi quả cầu là vật dẫn cô lập đặt trong chân không (không khí), chọn mốc điện thế ở vô cực. Lấy $k = 1 \/ (4 pi epsilon_0) = 8.99 times 10^9 thin "N m"^2 \/ "C"^2$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường của quả cầu.* Điện tích phân bố đều trên mặt quả cầu. Áp dụng định luật Gauss cho mặt cầu đồng tâm bán kính $r$:
$ E = 0 quad (r < R), quad quad E = (k q) / r^2 quad (r >= R). $

*Bước 2 – Điện thế của quả cầu.* Điện thế tại bề mặt bằng công của lực điện trường khi dịch chuyển một đơn vị điện tích dương từ bề mặt ra vô cực:
$ V = integral_R^infinity E dif r = integral_R^infinity (k q) / r^2 dif r = (k q) / R. $
Bên trong quả cầu $E = 0$ nên mọi điểm của quả cầu có cùng điện thế $V$.
  ],
  fig(ve-giai-cau-kim-loai-4-6, caption: [Điện trường của quả cầu]),
)

*a) Điện dung.* Theo định nghĩa $C = q \/ V$:
$ C = q / V = R / k = 4 pi epsilon_0 R = 1 / (8.99 times 10^9) approx 1.11 times 10^(-10) thin "F" = 111 thin "pF". $
Điện dung chỉ phụ thuộc bán kính quả cầu, không phụ thuộc điện tích $q$.

#block(sticky: true)[*b) Điện thế.*]
$ V = (k q) / R = (8.99 times 10^9 times 10^(-6)) / 1 = 8.99 times 10^3 thin "V" approx 9.0 thin "kV". $

*c) Năng lượng trường tĩnh điện.* Năng lượng của vật dẫn cô lập tích điện:
$ W = 1/2 q V = q^2 / (2 C) = (k q^2) / (2 R) = 1/2 times 10^(-6) times 8.99 times 10^3 approx 4.50 times 10^(-3) thin "J". $

*Kiểm tra bằng mật độ năng lượng điện trường.* Năng lượng định xứ trong vùng có điện trường ($r >= R$) với mật độ $w = epsilon_0 E^2 \/ 2$. Lấy tích phân theo các lớp cầu thể tích $dif V = 4 pi r^2 dif r$:
$ W = integral_R^infinity (epsilon_0) / 2 ((k q) / r^2)^2 4 pi r^2 dif r = 2 pi epsilon_0 k^2 q^2 integral_R^infinity (dif r) / r^2 = (2 pi epsilon_0 k^2 q^2) / R = (k q^2) / (2 R), $
(đã dùng $4 pi epsilon_0 k = 1$), trùng với kết quả trên.

*Đáp số:* $C approx 1.11 times 10^(-10) thin "F"$; $V approx 8.99 times 10^3 thin "V"$; $W approx 4.50 times 10^(-3) thin "J"$.
  ],
)

// source-id: P1/4.7; pdf: 16
#vp-question(
  [
Một điện tích $q$ phân bố đều trong thể tích hình cầu bán kính $R$. Biết hằng số điện môi bên trong và bên ngoài quả cầu là $epsilon_0$. Hãy xác định:
  ],
  type: "essay",
  num-style: _ => "4.7",
  source: [PDF gốc, trang 16],
  listEs: (
    [Năng lượng điện trường bên trong.],
    [Năng lượng bên ngoài quả cầu và năng lượng toàn phần.],
  ),
  image: fig(ve-de-cau-deu-4-7),
  image-side: "right",
  sol: [
*Phương pháp.* Năng lượng điện trường phân bố trong không gian với mật độ $w = epsilon_0 E^2 \/ 2$. Vì vậy cần: (1) tìm $E(r)$ ở trong và ngoài quả cầu bằng định luật Gauss; (2) lấy tích phân $w$ theo thể tích từng miền. Kí hiệu $k = 1 \/ (4 pi epsilon_0)$.

*Bước 1 – Điện trường.* Mật độ điện khối $rho = q \/ (4 pi R^3 \/ 3)$. Chọn mặt Gauss là mặt cầu đồng tâm bán kính $r$:

- Với $r <= R$: điện tích bên trong $q_"trong" = rho dot 4/3 pi r^3 = q r^3 \/ R^3$, nên
$ E_"trong" dot 4 pi r^2 = (q r^3) / (epsilon_0 R^3) quad => quad E_"trong" = (k q r) / R^3. $
- Với $r >= R$: $q_"trong" = q$, nên
$ E_"ngoài" = (k q) / r^2. $

#align(center, grid(
  columns: (auto, auto),
  column-gutter: 16pt,
  align: center + bottom,
  fig(ve-giai-lop-cau-4-7, caption: [Chia không gian thành các lớp cầu mỏng]),
  fig(ve-giai-do-thi-4-7, caption: [Đồ thị $E(r)$]),
))

*Bước 2 – Phần tử thể tích.* Chia không gian thành các lớp cầu mỏng bán kính $r$, bề dày $dif r$, thể tích $dif V = 4 pi r^2 dif r$. Năng lượng chứa trong một lớp là $dif W = (epsilon_0 E^2 \/ 2) dot 4 pi r^2 dif r$.

*a) Năng lượng điện trường bên trong quả cầu* ($0 <= r <= R$):
$ W_"trong" = integral_0^R epsilon_0 / 2 ((k q r) / R^3)^2 4 pi r^2 dif r = (2 pi epsilon_0 k^2 q^2) / R^6 integral_0^R r^4 dif r = (2 pi epsilon_0 k^2 q^2) / R^6 dot R^5 / 5. $
Dùng $4 pi epsilon_0 k = 1$, tức $2 pi epsilon_0 k^2 = k \/ 2$:
$ W_"trong" = (k q^2) / (10 R) = q^2 / (40 pi epsilon_0 R). $

*b) Năng lượng điện trường bên ngoài quả cầu* ($R <= r < infinity$):
$ W_"ngoài" = integral_R^infinity epsilon_0 / 2 ((k q) / r^2)^2 4 pi r^2 dif r = 2 pi epsilon_0 k^2 q^2 integral_R^infinity (dif r) / r^2 = (2 pi epsilon_0 k^2 q^2) / R $
$ => W_"ngoài" = (k q^2) / (2 R) = q^2 / (8 pi epsilon_0 R). $

#block(sticky: true)[*Năng lượng toàn phần:*]
$ W = W_"trong" + W_"ngoài" = (k q^2) / R (1 / 10 + 1 / 2) = (3 k q^2) / (5 R) = (3 q^2) / (20 pi epsilon_0 R). $

#block(sticky: true)[*Nhận xét và kiểm tra.*]
- $W_"trong" \/ W_"ngoài" = 1\/5$: phần lớn năng lượng ($5\/6$) nằm ở vùng không gian bên ngoài quả cầu.
- Có thể kiểm tra bằng công thức $W = 1/2 integral rho V dif V$ với điện thế bên trong quả cầu $V(r) = k q (3 R^2 - r^2) \/ (2 R^3)$:
$ W = 1/2 dot (3 q) / (4 pi R^3) integral_0^R (k q (3 R^2 - r^2)) / (2 R^3) 4 pi r^2 dif r = (3 k q^2) / (4 R^6) (R^5 - R^5 / 5) = (3 k q^2) / (5 R). $
Hai cách cho cùng kết quả.
  ],
)

// source-id: P1/4.8; pdf: 16
#vp-question(
  [
Một tụ điện phẳng chứa đầy không khí gồm hai tấm kim loại đặt song song và cách nhau một khoảng $d$ có điện dung $C_0$. Một tấm điện môi có hằng số điện môi $kappa$ và dày $d\/3$ được thêm vào giữa các tấm phẳng như hình bên. Hãy chứng minh rằng điện dung tương đương của hệ tụ trên có biểu thức là $C = ((3 kappa) / (2 kappa + 1)) C_0$.
  ],
  type: "essay",
  num-style: _ => "4.8",
  source: [PDF gốc, trang 16],
  image: fig(ve-de-tu-lop-4-8),
  image-side: "right",
  sol: [
Gọi $A$ là diện tích mỗi bản. Tụ không khí ban đầu có $C_0 = epsilon_0 A \/ d$. Bỏ qua hiệu ứng mép; tấm điện môi phủ kín diện tích bản.

#block(sticky: true)[*Cách 1 – Tính trực tiếp từ định nghĩa $C = Q \/ U$*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Tích điện cho tụ.* Giả sử hai bản mang điện tích $+Q$ và $-Q$, mật độ điện mặt $sigma = Q \/ A$.

*Bước 2 – Điện trường trong từng lớp.* Điện trường đều, vuông góc với hai bản:
- trong lớp không khí: $E_0 = sigma / epsilon_0$;
- trong lớp điện môi, điện trường giảm $kappa$ lần: $E = sigma / (kappa epsilon_0)$.

*Bước 3 – Hiệu điện thế giữa hai bản.* Cộng độ giảm thế trên lớp điện môi (dày $d\/3$) và lớp không khí (dày $2d\/3$):
$ U = E dot d / 3 + E_0 dot (2 d) / 3 = (sigma d) / (3 epsilon_0) (1 / kappa + 2) = (Q d) / (3 epsilon_0 A) dot (2 kappa + 1) / kappa. $
  ],
  fig(ve-giai-tu-lop-4-8, caption: [Điện trường trong hai lớp]),
)

#block(sticky: true)[*Bước 4 – Điện dung.*]
$ C = Q / U = (3 kappa) / (2 kappa + 1) dot (epsilon_0 A) / d = (3 kappa) / (2 kappa + 1) C_0. $

#block(sticky: true)[*Cách 2 – Coi hệ là hai tụ mắc nối tiếp*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1.* Mặt phân cách giữa điện môi và không khí là một mặt đẳng thế (vuông góc với đường sức). Đặt vào đó một lá kim loại rất mỏng không làm thay đổi điện trường, nên hệ tương đương với hai tụ phẳng mắc nối tiếp có cùng diện tích $A$:
$ C_1 = (kappa epsilon_0 A) / (d \/ 3) = 3 kappa C_0, quad C_2 = (epsilon_0 A) / (2 d \/ 3) = 3 / 2 C_0. $

*Bước 2.* Điện dung của bộ tụ nối tiếp:
$ 1 / C = 1 / C_1 + 1 / C_2 = 1 / (3 kappa C_0) + 2 / (3 C_0) = (2 kappa + 1) / (3 kappa C_0). $
  ],
  fig(ve-giai-tu-noi-tiep-4-8, caption: [Sơ đồ tương đương]),
)
$ => C = (3 kappa) / (2 kappa + 1) C_0 quad "(điều phải chứng minh)". $

#block(sticky: true)[*Kiểm tra các trường hợp giới hạn.*]
- $kappa = 1$ (không có điện môi): $C = C_0$, đúng.
- $kappa -> infinity$ (lớp điện môi như một tấm kim loại dày $d\/3$): $C -> 3 C_0 \/ 2$, đúng bằng điện dung của tụ không khí có khoảng cách bản $2d\/3$.
- Kết quả không phụ thuộc việc tấm điện môi nằm sát bản nào, chỉ phụ thuộc bề dày của nó.
  ],
)

// source-id: P1/4.9; pdf: 16
#vp-question(
  [
Tụ cầu có điện cực trong bán kính $a$, điện cực ngoài bán kính $c$. Điện môi $kappa_1$ chiếm $a<r<b$, điện môi $kappa_2$ chiếm $b<r<c$. Tính điện dung.
  ],
  type: "essay",
  num-style: _ => "4.9",
  source: [PDF gốc, trang 16],
  image: figure(ve("tu-cau"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Lời văn nguồn gọi chung là “một quả cầu dẫn điện”; hình và yêu cầu được hiểu là hai điện cực cầu đồng tâm, giữa chúng là điện môi.])
Với điện tích tự do $+Q$ ở điện cực trong, Gauss cho $D=Q/(4 pi r^2)$, nên $E_i=Q/(4 pi epsilon_0 kappa_i r^2)$. Tích phân điện trường qua hai lớp:
$ U=Q/(4 pi epsilon_0)[1/kappa_1(1/a-1/b)+1/kappa_2(1/b-1/c)]. $
Vậy
$ C=(4 pi epsilon_0)/(1/kappa_1(1/a-1/b)+1/kappa_2(1/b-1/c)). $
Hai lớp tương đương hai tụ cầu nối tiếp. Nếu $kappa_1=kappa_2=kappa$, kết quả rút thành $4 pi epsilon_0 kappa a c/(c-a)$.
  ],
)

// source-id: P1/4.10; pdf: 16
#vp-question(
  [
Tụ phẳng diện tích $A$, khoảng cách $d$. Hai điện môi $kappa_1,kappa_2$ đặt cạnh nhau, mỗi chất phủ nửa diện tích bản và toàn bộ chiều dày. Tìm điện dung.
  ],
  type: "essay",
  num-style: _ => "4.10",
  source: [PDF gốc, trang 16],
  image: figure(ve("tu-song-song"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Hai miền có cùng hiệu điện thế, điện tích tổng bằng tổng điện tích hai miền nên tương đương hai tụ song song:
$ C_1=kappa_1 epsilon_0 A/(2d), quad C_2=kappa_2 epsilon_0 A/(2d), $
$ C=C_1+C_2=epsilon_0 A/(2d)(kappa_1+kappa_2). $
Bỏ qua trường mép tại ranh giới hai điện môi theo mô hình tụ phẳng.
  ],
)
