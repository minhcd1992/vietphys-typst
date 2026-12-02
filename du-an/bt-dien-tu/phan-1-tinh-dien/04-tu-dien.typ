#import "../../../vietphys.typ": *
#import "../hinh/hinh-03-gauss.typ": *
#import "../hinh/hinh-04-tu-dien.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)

// source-id: P1/4.1; pdf: 15
#vp-question(
  [
    Xem bề mặt Trái Đất và một đám mây trên cao $800 thin "m"$ so với mặt đất là hai bản của tụ điện phẳng song song.
    #set enum(numbering: "a)")
    + Nếu tiết diện đám mây là $1.0 thin "km"^2 = 1.0 times 10^6 thin "m"^2$, hãy tính điện dung của tụ điện trên.
    + Biết rằng, không khí bị đánh thủng khi điện trường giữa mặt đất và đám mây có cường độ lớn hơn $3.0 times 10^6 thin "V/m"$. Hãy xác định điện tích tối đa mà đám mây có thể chứa?
  ],
  type: "essay",
  num-style: _ => "4.1",
  source: [PDF gốc, trang 15],
  image: fig(ve-de-may-dat-4-1),
  image-side: "right",
  sol: [
Coi hệ là tụ điện phẳng không khí có diện tích bản $A = 1.0 times 10^6 thin "m"^2$, khoảng cách hai bản $d = 800 thin "m"$, bỏ qua hiệu ứng mép.

*a) Điện dung.*
$ C = (epsilon_0 A)/d = (8.854 times 10^(-12) times 1.0 times 10^6)/800 approx 1.11 times 10^(-8) thin "F" = 11.1 thin "nF". $

#block(sticky: true)[*b) Điện tích tối đa.*]
*Bước 1 – Liên hệ giữa điện tích và điện trường.* Với tụ phẳng, $Q = C U$ và $U = E d$ nên
$ Q = (epsilon_0 A)/d dot E d = epsilon_0 A E. $
Điện tích tỉ lệ với $E$, không phụ thuộc khoảng cách $d$.

*Bước 2 – Điều kiện không đánh thủng.* $E <= E_max = 3.0 times 10^6 thin "V/m"$, do đó
$ Q_max = epsilon_0 A E_max = 8.854 times 10^(-12) times 1.0 times 10^6 times 3.0 times 10^6 approx 26.6 thin "C". $

*Nhận xét.* Hiệu điện thế khi đó là $U_max = E_max d = 2.4 times 10^9 thin "V"$. Kiểm tra: $C U_max = 1.11 times 10^(-8) times 2.4 times 10^9 approx 26.6 thin "C"$.

*Đáp số:* a) $C approx 11.1 thin "nF"$; b) $Q_max approx 26.6 thin "C"$.
  ],
)

// source-id: P1/4.2; pdf: 15
#vp-question(
  [
    Một con chip lưu trữ thông tin trong máy tính được cấu tạo từ các tụ điện có điện dung tổng cộng của mỗi tụ là $60.0 times 10^(-15) thin "F"$. Mỗi bản của các tụ điện trên có tiết diện là $21.0 times 10^(-12) thin "m"^2$ (Giả sử các bản có dạng phẳng và đặt song song với nhau). Xác định khoảng cách giữa các bản, biểu diễn theo đơn vị angstrom, $1 thin "Å" = 10^(-10) thin "m"$.
  ],
  type: "essay",
  num-style: _ => "4.2",
  source: [PDF gốc, trang 15],
  image: fig(ve-de-tu-chip-4-2),
  image-side: "right",
  sol: [
Đề không cho chất điện môi nên coi giữa hai bản là chân không (hoặc không khí); bỏ qua hiệu ứng mép.

*Bước 1 – Công thức điện dung của tụ phẳng.*
$ C = (epsilon_0 A)/d quad => quad d = (epsilon_0 A)/C. $

*Bước 2 – Thay số.*
$ d = (8.854 times 10^(-12) times 21.0 times 10^(-12))/(60.0 times 10^(-15)) approx 3.10 times 10^(-9) thin "m". $

*Bước 3 – Đổi sang angstrom.*
$ d = (3.10 times 10^(-9))/(10^(-10)) = 31.0 thin "Å". $

*Đáp số:* $d approx 3.10 times 10^(-9) thin "m" = 31.0 thin "Å"$.

*Nhận xét.* Khoảng cách này chỉ cỡ khoảng mười đường kính nguyên tử, trong khi bề rộng bản cỡ $sqrt(A) approx 4.6 thin "μm"$, lớn hơn $d$ rất nhiều, nên mô hình tụ phẳng là phù hợp. Nếu giữa hai bản có điện môi hằng số $kappa$ thì $d = kappa epsilon_0 A\/C$, lớn hơn $kappa$ lần.
  ],
)

// source-id: P1/4.3; pdf: 15
#vp-question(
  [
    Điện dung của dao động ký điện tử: Hệ thống lái tia của dao động ký điện tử gồm các tấm kim loại song song (còn gọi là tấm lệch) để làm lệch chùm tia electron. Thông thường, các tấm lệch có dạng hình vuông cạnh $3.0 thin "cm"$ được đặt cách nhau $5.0 thin "mm"$ và ở giữa chúng là chân không. Xác định điện dung của các tấm lệch trong dao động ký điện tử. (Lưu ý: điện dung này đôi khi ảnh hưởng đến mạch và phải được xem xét khi tính toán.)
  ],
  type: "essay",
  num-style: _ => "4.3",
  source: [PDF gốc, trang 15],
  image: fig(ve-de-tam-lech-4-3),
  image-side: "right",
  sol: [
Hai tấm lệch tạo thành tụ điện phẳng chân không; khoảng cách nhỏ so với cạnh nên bỏ qua hiệu ứng mép.

*Bước 1 – Đổi đơn vị và tính diện tích.* Cạnh $l = 3.0 thin "cm" = 0.030 thin "m"$, $d = 5.0 thin "mm" = 5.0 times 10^(-3) thin "m"$:
$ A = l^2 = 0.030^2 = 9.0 times 10^(-4) thin "m"^2. $

*Bước 2 – Điện dung.*
$ C = (epsilon_0 A)/d = (8.854 times 10^(-12) times 9.0 times 10^(-4))/(5.0 times 10^(-3)) approx 1.59 times 10^(-12) thin "F". $

*Đáp số:* $C approx 1.59 thin "pF"$. (Hai tấm này có cùng kích thước với hai bản ở Bài 2.12; kiểm tra: $C U = 1.59 times 10^(-12) times 25.0 approx 3.98 times 10^(-11) thin "C"$, đúng điện tích tìm được ở bài đó.)
  ],
)

// source-id: P1/4.4; pdf: 15
#vp-question(
  [
    Màng tế bào (bao xung quanh một tế bào) thường dày khoảng $7.5 thin "nm"$, có tính bán thấm nghĩa là cho các vật liệu nhiễm điện đi vào hoặc đi ra khỏi tế bào nếu cần thiết. Mặt trong và mặt ngoài của màng tế bào có mật độ điện tích bằng nhau nhưng trái dấu, và những điện tích này sẽ ngăn chặn các điện tích thêm vào muốn đi qua thành tế bào. Chúng ta có thể mô hình hóa màng tế bào như là một tụ điện hai bản song song, biết rằng màng có chứa các protein được nhúng trong vật liệu hữu cơ, do đó màng có hằng số điện môi khoảng bằng $10$.
    #set enum(numbering: "a)")
    + Hãy tính điện dung trên một centimet vuông thành tế bào.
    + Ở trạng thái nghỉ bình thường, tế bào có một hiệu điện thế là $85 thin "mV"$ trên màng của nó. Hỏi điện trường bên trong màng tế bào là bao nhiêu.
  ],
  type: "essay",
  num-style: _ => "4.4",
  source: [PDF gốc, trang 15],
  image: fig(ve-de-mang-4-4),
  image-side: "right",
  sol: [
Coi một mảnh màng là tụ phẳng có điện môi $kappa = 10$, bề dày $d = 7.5 thin "nm" = 7.5 times 10^(-9) thin "m"$.

*a) Điện dung của $1 thin "cm"^2$ màng.* Diện tích $A = 1 thin "cm"^2 = 10^(-4) thin "m"^2$:
$ C = (kappa epsilon_0 A)/d = (10 times 8.854 times 10^(-12) times 10^(-4))/(7.5 times 10^(-9)) approx 1.18 times 10^(-6) thin "F". $
Vậy điện dung trên một centimet vuông là $1.18 thin "μF/cm"^2$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*b) Điện trường trong màng.* Điện trường trong tụ phẳng là đều, $U = E d$:
$ E = U/d = (85 times 10^(-3))/(7.5 times 10^(-9)) approx 1.13 times 10^7 thin "V/m". $
Điện trường hướng từ mặt ngoài (dương) vào mặt trong (âm).
  ],
  fig(ve-giai-mang-4-4, caption: [Điện trường trong màng]),
)

*Nhận xét.* Hệ thức $U = E d$ đúng cả khi có điện môi; hằng số điện môi chỉ làm thay đổi liên hệ giữa điện tích và điện trường: $sigma = kappa epsilon_0 E approx 1.0 times 10^(-3) thin "C/m"^2$.

*Đáp số:* a) $1.18 thin "μF/cm"^2$; b) $E approx 1.13 times 10^7 thin "V/m"$, hướng vào trong tế bào.
  ],
)

// source-id: P1/4.5; pdf: 15–16
#vp-question(
  [
    Mô hình của một tế bào hồng cầu được mô tả như một tụ điện cầu, một quả cầu chất lỏng tích điện dương trên bề mặt có diện tích $A$ được ngăn cách với chất lỏng tích điện âm bởi một màng tế bào có độ dày $t$. Những điện cực nhỏ được đưa vào bên trong của tế bào cho thấy điện thế chênh lệch hai bên màng tế bào là $100 thin "mV"$. Màng tế bào có bề dày được ước tính khoảng $100 thin "nm"$ và có hằng số điện môi $5.00$.
    #set enum(numbering: "a)")
    + Cho biết một tế bào hồng cầu trung bình có khối lượng là $1.00 times 10^(-12) thin "kg"$, hãy ước tính thể tích của tế bào hồng cầu và từ đó suy ra diện tích bề mặt của nó. Cho mật độ khối lượng máu là $1100 thin "kg/m"^3$.
    + Hãy tính điện dung của tế bào bằng cách xem xét bề mặt màng tế bào như một tấm phẳng.
    + Tính điện tích có trên bề mặt của màng tế bào. Hỏi lượng điện tích của màng tương đương với bao nhiêu điện tích nguyên tố?
  ],
  type: "essay",
  num-style: _ => "4.5",
  source: [PDF gốc, trang 15–16],
  image: fig(ve-de-hong-cau-4-5),
  image-side: "right",
  sol: [
Coi hồng cầu là quả cầu bán kính $r$ có khối lượng riêng bằng của máu; màng dày $t = 100 thin "nm" = 1.00 times 10^(-7) thin "m"$.

#block(sticky: true)[*a) Thể tích và diện tích bề mặt.*]
$ V = m/rho = (1.00 times 10^(-12))/1100 approx 9.09 times 10^(-16) thin "m"^3. $
Từ $V = 4 pi r^3 \/ 3$ suy ra bán kính rồi diện tích mặt cầu:
$ r = ((3 V)/(4 pi))^(1\/3) = ((3 times 9.09 times 10^(-16))/(4 pi))^(1\/3) approx 6.01 times 10^(-6) thin "m", $
$ A = 4 pi r^2 = 4 pi (6.01 times 10^(-6))^2 approx 4.54 times 10^(-10) thin "m"^2. $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*b) Điện dung.* Vì $t\/r approx 0.017 << 1$ nên độ cong của màng không đáng kể, xem màng là tụ phẳng diện tích $A$:
$ C = (kappa epsilon_0 A)/t = (5.00 times 8.854 times 10^(-12) times 4.54 times 10^(-10))/(1.00 times 10^(-7)) $
$ => C approx 2.01 times 10^(-13) thin "F". $
  ],
  fig(ve-giai-mang-4-5, caption: [Một mảnh màng xem như tụ phẳng]),
)

#block(sticky: true)[*c) Điện tích trên mỗi mặt màng.*]
$ abs(Q) = C U = 2.01 times 10^(-13) times 100 times 10^(-3) approx 2.01 times 10^(-14) thin "C". $
Số điện tích nguyên tố tương đương:
$ N = abs(Q)/e = (2.01 times 10^(-14))/(1.602 times 10^(-19)) approx 1.25 times 10^5. $

*Kiểm tra phép gần đúng tụ phẳng.* Công thức tụ cầu chính xác $C = 4 pi kappa epsilon_0 r(r + t)\/t approx 2.04 times 10^(-13) thin "F"$, chỉ lệch khoảng $1.7%$.

*Đáp số:* a) $V approx 9.09 times 10^(-16) thin "m"^3$, $A approx 4.54 times 10^(-10) thin "m"^2$; b) $C approx 2.01 times 10^(-13) thin "F"$; c) $abs(Q) approx 2.01 times 10^(-14) thin "C"$, $N approx 1.25 times 10^5$ (hai mặt màng mang điện trái dấu).
  ],
)

// source-id: P1/4.6; pdf: 16
#vp-question(
  [
Một quả cầu kim loại bán kính $R = 1 thin "m"$ mang điện tích $q = 10^(-6) thin "C"$. Hãy tính:
    #set enum(numbering: "a)")
    + Điện dung của quả cầu.
    + Điện thế của quả cầu.
    + Năng lượng trường tĩnh điện của quả cầu.
  ],
  type: "essay",
  num-style: _ => "4.6",
  source: [PDF gốc, trang 16],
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
    #set enum(numbering: "a)")
    + Năng lượng điện trường bên trong.
    + Năng lượng bên ngoài quả cầu và năng lượng toàn phần.
  ],
  type: "essay",
  num-style: _ => "4.7",
  source: [PDF gốc, trang 16],
  image: fig(ve-de-cau-deu-4-7),
  image-side: "right",
  sol: [
*Phương pháp.* Năng lượng điện trường phân bố trong không gian với mật độ $w = epsilon_0 E^2 \/ 2$. Vì vậy cần: (1) tìm $E(r)$ ở trong và ngoài quả cầu bằng định luật Gauss; (2) lấy tích phân $w$ theo thể tích từng miền. Kí hiệu $k = 1 \/ (4 pi epsilon_0)$.

*Bước 1 – Điện trường.* Mật độ điện khối $rho = q \/ (4 pi R^3 \/ 3)$. Chọn mặt Gauss là mặt cầu đồng tâm bán kính $r$:

- Với $r <= R$: điện tích bên trong $q_"trong" = rho dot 4 pi r^3 \/ 3 = q r^3 \/ R^3$, nên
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
- Có thể kiểm tra bằng công thức $W = (1\/2) integral rho V dif tau$ ($dif tau$ là phần tử thể tích) với điện thế bên trong quả cầu $V(r) = k q (3 R^2 - r^2) \/ (2 R^3)$:
$ W = 1/2 dot (3 q) / (4 pi R^3) integral_0^R (k q (3 R^2 - r^2)) / (2 R^3) 4 pi r^2 dif r = (3 k q^2) / (4 R^6) (R^5 - R^5 / 5) = (3 k q^2) / (5 R). $
Hai cách cho cùng kết quả.
  ],
)

// source-id: P1/4.8; pdf: 16
#vp-question(
  [
Một tụ điện phẳng chứa đầy không khí gồm hai tấm kim loại đặt song song và cách nhau một khoảng $d$ có điện dung $C_0$. Một tấm điện môi có hằng số điện môi $kappa$ và dày $d\/3$ được thêm vào giữa các tấm phẳng như hình bên. Hãy chứng minh rằng điện dung tương đương của hệ tụ trên có biểu thức là $ C = ((3 kappa) / (2 kappa + 1)) C_0. $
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
- trong lớp không khí: $E_0 = sigma \/ epsilon_0$;
- trong lớp điện môi, điện trường giảm $kappa$ lần: $E = sigma \/ (kappa epsilon_0)$.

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
    Một quả cầu dẫn điện có bán kính trong $a$, bán kính ngoài $c$. Lấp đầy các chất điện môi có hằng số điện môi $kappa_1$ và $kappa_2$ lần lượt vào khoảng không gian $a < r < b$ và $b < r < c$ bên trong quả cầu (như hình vẽ). Hãy tính điện dung của hệ trên.
  ],
  type: "essay",
  num-style: _ => "4.9",
  source: [PDF gốc, trang 16],
  image: fig(ve-de-tu-cau-4-9),
  image-side: "right",
  sol: [
Hiểu hệ là tụ điện cầu: điện cực trong là mặt cầu bán kính $a$ mang điện tích $+Q$, điện cực ngoài là mặt cầu bán kính $c$ mang $-Q$, giữa chúng là hai lớp điện môi đồng tâm.

#block(sticky: true)[*Cách 1 – Tính trực tiếp từ định nghĩa $C = Q\/U$*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường trong hai lớp.* Do đối xứng cầu, chọn mặt Gauss là mặt cầu bán kính $r$ ($a < r < c$). Định luật Gauss cho vector điện cảm (chỉ tính điện tích tự do $Q$):
$ D dot 4 pi r^2 = Q quad => quad D = Q/(4 pi r^2). $
Vì $D = kappa epsilon_0 E$ nên
$ E_1 = Q/(4 pi epsilon_0 kappa_1 r^2) quad (a < r < b), $
$ E_2 = Q/(4 pi epsilon_0 kappa_2 r^2) quad (b < r < c). $
  ],
  fig(ve-giai-tu-cau-4-9, caption: [Điện trường trong hai lớp điện môi]),
)

*Bước 2 – Hiệu điện thế giữa hai điện cực.*
$ U = integral_a^b E_1 dif r + integral_b^c E_2 dif r = Q/(4 pi epsilon_0) [1/kappa_1 (1/a - 1/b) + 1/kappa_2 (1/b - 1/c)]. $

#block(sticky: true)[*Bước 3 – Điện dung.*]
$ C = Q/U = (4 pi epsilon_0)/(display(1/kappa_1 (1/a - 1/b) + 1/kappa_2 (1/b - 1/c))). $
Quy đồng mẫu số:
$ C = (4 pi epsilon_0 kappa_1 kappa_2 a b c)/(kappa_2 c (b - a) + kappa_1 a (c - b)). $

#block(sticky: true)[*Cách 2 – Coi hệ là hai tụ cầu mắc nối tiếp*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Mặt cầu $r = b$ là mặt đẳng thế nên có thể thay bằng một lá kim loại mỏng mà không làm thay đổi điện trường. Hệ gồm hai tụ cầu nối tiếp:
$ C_1 = 4 pi epsilon_0 kappa_1 (a b)/(b - a), quad quad C_2 = 4 pi epsilon_0 kappa_2 (b c)/(c - b). $
$ 1/C = 1/C_1 + 1/C_2 = 1/(4 pi epsilon_0) [(b - a)/(kappa_1 a b) + (c - b)/(kappa_2 b c)], $
trùng với kết quả của cách 1.
  ],
  fig(ve-giai-noi-tiep-4-9, caption: [Sơ đồ tương đương]),
)

*Kiểm tra.* Nếu $kappa_1 = kappa_2 = kappa$ thì $C = 4 pi epsilon_0 kappa thin a c\/(c - a)$, đúng công thức tụ cầu có một điện môi.
  ],
)

// source-id: P1/4.10; pdf: 16
#vp-question(
  [
    Hai chất điện môi có hằng số điện môi là $kappa_1$ và $kappa_2$ lần lượt lấp đầy một nửa không gian giữa hai bản tụ phẳng đặt song song như hình vẽ. Mỗi bản tụ đều có tiết diện $A$ và đặt cách nhau một khoảng $d$. Hãy tính điện dung của hệ.
  ],
  type: "essay",
  num-style: _ => "4.10",
  source: [PDF gốc, trang 16],
  image: fig(ve-de-tu-canh-nhau-4-10),
  image-side: "right",
  sol: [
Mỗi điện môi phủ một nửa diện tích bản, $A\/2$, và lấp đầy toàn bộ bề dày $d$. Bỏ qua hiệu ứng mép, kể cả ở ranh giới giữa hai điện môi.

#block(sticky: true)[*Cách 1 – Tính trực tiếp từ định nghĩa*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường.* Mỗi bản kim loại là một vật đẳng thế nên hai nửa có cùng hiệu điện thế $U$ và cùng khoảng cách $d$. Do đó điện trường ở hai nửa bằng nhau:
$ E = U/d. $

*Bước 2 – Điện tích trên mỗi nửa bản.* Mật độ điện mặt $sigma = kappa epsilon_0 E$ nên
$ Q_1 = kappa_1 epsilon_0 U/d dot A/2, quad quad Q_2 = kappa_2 epsilon_0 U/d dot A/2. $
  ],
  fig(ve-giai-tu-canh-nhau-4-10, caption: [Hai nửa có cùng $U$, cùng $arrow(E)$]),
)

*Bước 3 – Điện dung.* Điện tích toàn phần $Q = Q_1 + Q_2$:
$ C = Q/U = (epsilon_0 A)/(2 d) (kappa_1 + kappa_2). $

#block(sticky: true)[*Cách 2 – Coi hệ là hai tụ mắc song song*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Hai nửa có chung hai bản kim loại (cùng hiệu điện thế), điện tích cộng lại, nên tương đương hai tụ mắc song song có diện tích bản $A\/2$:
$ C_1 = (kappa_1 epsilon_0 A)/(2 d), quad quad C_2 = (kappa_2 epsilon_0 A)/(2 d), $
$ C = C_1 + C_2 = (epsilon_0 A)/(2 d) (kappa_1 + kappa_2). $
  ],
  fig(ve-giai-song-song-4-10, caption: [Sơ đồ tương đương]),
)

*Kiểm tra.* Nếu $kappa_1 = kappa_2 = kappa$ thì $C = kappa epsilon_0 A\/d$, đúng công thức tụ phẳng có một điện môi. Nếu $kappa_1 = kappa_2 = 1$ thì $C = epsilon_0 A\/d$.
  ],
)
