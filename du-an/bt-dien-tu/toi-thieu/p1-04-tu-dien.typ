// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/04-tu-dien.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../../vietphys.typ": *
#import "../hinh/hinh-03-gauss.typ": *
#import "../hinh/hinh-04-tu-dien.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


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
