// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/03-gauss.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../../vietphys.typ": *
#import "../hinh/hinh-03-gauss.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P1/3.11; pdf: 13
#vp-question(
  [
Một quả cầu bán kính $R$ tích điện đều với mật độ điện khối $rho$.
    #set enum(numbering: "a)")
    + Tính cường độ điện trường tại một điểm nằm bên trong quả cầu.
    + Một hốc cầu được khoét bên trong quả cầu. Chứng minh rằng điện trường ở tất cả các điểm trong hốc là đều.
  ],
  type: "essay",
  num-style: _ => "3.11",
  source: [PDF gốc, trang 13],
  image: fig(ve-de-cau-hoc-3-11),
  image-side: "right",
  sol: [
Phân bố có đối xứng cầu nên câu a) dùng định luật Gauss; câu b) dùng kết quả câu a) kết hợp nguyên lí chồng chất.

#block(sticky: true)[*a) Điện trường tại một điểm bên trong quả cầu*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Nhận xét về đối xứng.* Điện tích phân bố đối xứng cầu nên tại mọi điểm, $arrow(E)$ có phương đi qua tâm $O$ và độ lớn chỉ phụ thuộc khoảng cách $r$ từ điểm xét đến tâm.

*Bước 2 – Chọn mặt Gauss.* Chọn mặt cầu $S$ tâm $O$, bán kính $r < R$, đi qua điểm đang xét. Trên $S$, $arrow(E)$ vuông góc với mặt và có độ lớn như nhau, nên thông lượng điện trường qua $S$ là
$ Phi_E = integral.cont_S arrow(E) dot dif arrow(S) = E dot 4 pi r^2. $

*Bước 3 – Tính điện tích nằm trong mặt Gauss.* Phần điện tích nằm trong $S$ là điện tích của khối cầu bán kính $r$:
$ q_"trong" = rho V = rho dot 4/3 pi r^3. $
  ],
  fig(ve-giai-gauss-3-11, caption: [Mặt Gauss bán kính $r < R$]),
)

*Bước 4 – Áp dụng định luật Gauss* $Phi_E = q_"trong" \/ epsilon_0$:
$ E dot 4 pi r^2 = (rho dot 4 pi r^3) / (3 epsilon_0) quad => quad E = (rho r) / (3 epsilon_0). $
Viết dưới dạng vector, với $arrow(r)$ là vector vẽ từ tâm $O$ đến điểm xét:
$ arrow(E) = rho / (3 epsilon_0) arrow(r). quad quad (1) $

*Nhận xét.* Bên trong quả cầu, $E$ tăng tỉ lệ thuận với $r$: bằng không tại tâm và đạt $rho R \/ (3 epsilon_0)$ tại bề mặt. Nếu $rho > 0$ thì $arrow(E)$ hướng ra xa tâm, nếu $rho < 0$ thì hướng về tâm.

#block(sticky: true)[*b) Điện trường trong hốc cầu*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Dùng nguyên lí chồng chất.* Quả cầu bị khoét hốc tương đương với hệ gồm hai quả cầu tích điện đều đặt chồng lên nhau:
- quả cầu đặc ban đầu, tâm $O$, mật độ $+rho$;
- quả cầu nhỏ tâm $O'$, chiếm đúng thể tích của hốc, mật độ $-rho$.
Trong vùng hốc, mật độ tổng cộng là $rho + (-rho) = 0$, đúng với thực tế là hốc không có điện tích.

*Bước 2 – Viết điện trường do từng quả cầu gây ra.* Xét điểm $M$ bất kì trong hốc. Đặt $arrow(r) = arrow(O M)$, $arrow(r)' = arrow(O' M)$ và $arrow(a) = arrow(O O')$, khi đó $arrow(r) = arrow(a) + arrow(r)'$.

Điểm $M$ nằm bên trong cả hai quả cầu nên được phép dùng công thức (1) cho từng quả cầu:
$ arrow(E)_1 = rho / (3 epsilon_0) arrow(r), quad arrow(E)_2 = (-rho) / (3 epsilon_0) arrow(r)'. $
  ],
  fig(ve-giai-cau-hoc-3-11, caption: [Chồng chất hai quả cầu $+rho$ và $-rho$]),
)

#block(sticky: true)[*Bước 3 – Cộng hai điện trường.*]
$ arrow(E) = arrow(E)_1 + arrow(E)_2 = rho / (3 epsilon_0) (arrow(r) - arrow(r)') = rho / (3 epsilon_0) arrow(a). $

*Kết luận.* Vector $arrow(E)$ không phụ thuộc vào vị trí điểm $M$ trong hốc: nó luôn song song với đường nối tâm $O O'$ và có độ lớn không đổi
$ E = (rho a) / (3 epsilon_0), quad a = O O'. $
Vậy điện trường tại mọi điểm trong hốc là điện trường đều (điều phải chứng minh). Trường hợp riêng: hốc đồng tâm với quả cầu ($a = 0$) thì điện trường trong hốc bằng không.
  ],
)

// source-id: P1/3.14; pdf: 14
#vp-question(
  [
Một vùng phân bố đối xứng cầu tích điện không đồng nhất với mật độ điện tích khối có dạng
$ rho(r) = cases(rho_0 (1 - r\/R) & "khi" r <= R, 0 & "khi" r >= R) $
trong đó $rho_0 = 3 Q \/ (pi R^3)$ là một hằng số dương.
    #set enum(numbering: "a)")
    + Chứng minh rằng tổng điện tích trong phân bố nói trên là $Q$.
    + Chứng minh rằng cường độ điện trường trong miền $r >= R$ tương tự với cường độ điện trường gây ra bởi điện tích $Q$ đặt tại $r = 0$.
    + Xác định biểu thức cường độ điện trường trong miền $r <= R$.
    + Xác định giá trị của $r$ mà tại đó cường độ điện trường cực đại, và tìm giá trị cực đại đó.
  ],
  type: "essay",
  num-style: _ => "3.14",
  source: [PDF gốc, trang 14],
  image: fig(ve-de-mat-do-3-14),
  image-side: "right",
  sol: [
Phân bố có đối xứng cầu nên dùng định luật Gauss với mặt Gauss là mặt cầu tâm $O$. Trước hết cần tính điện tích nằm trong một mặt cầu bán kính $r <= R$ bất kì.

#block(sticky: true)[*Bước chuẩn bị – Điện tích chứa trong mặt cầu bán kính $r <= R$.*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Mật độ điện tích thay đổi theo bán kính nên phải lấy tích phân. Chia quả cầu thành các lớp cầu mỏng đồng tâm, bán kính $s$, bề dày $dif s$. Lớp này có thể tích $dif V = 4 pi s^2 dif s$ và mang điện tích
$ dif q = rho(s) dif V = rho_0 (1 - s / R) 4 pi s^2 dif s. $
Điện tích nằm trong mặt cầu bán kính $r$ là
$ q(r) = integral_0^r dif q = 4 pi rho_0 integral_0^r (s^2 - s^3 / R) dif s $
$ => q(r) = 4 pi rho_0 (r^3 / 3 - r^4 / (4 R)). quad quad (1) $
  ],
  fig(ve-giai-lop-cau-3-14, caption: [Lớp cầu mỏng và mặt Gauss]),
)

*a) Tổng điện tích.* Thay $r = R$ vào (1):
$ Q_"tổng" = q(R) = 4 pi rho_0 (R^3 / 3 - R^3 / 4) = 4 pi rho_0 dot R^3 / 12 = (pi rho_0 R^3) / 3. $
Thay $rho_0 = 3 Q \/ (pi R^3)$:
$ Q_"tổng" = (pi R^3) / 3 dot (3 Q) / (pi R^3) = Q. $
Vậy tổng điện tích của phân bố đúng bằng $Q$ (điều phải chứng minh).

#block(sticky: true)[*b) Điện trường trong miền $r >= R$.*]

- _Đối xứng:_ phân bố đối xứng cầu nên $arrow(E)$ có phương xuyên tâm, độ lớn chỉ phụ thuộc $r$.
- _Mặt Gauss:_ mặt cầu tâm $O$, bán kính $r >= R$. Thông lượng qua mặt này là $Phi_E = E dot 4 pi r^2$.
- _Điện tích bên trong:_ mặt Gauss bao trọn phân bố nên $q_"trong" = Q$.
- _Định luật Gauss:_
$ E dot 4 pi r^2 = Q / epsilon_0 quad => quad E = Q / (4 pi epsilon_0 r^2) = (k Q) / r^2 quad (r >= R). $
Đây đúng là biểu thức điện trường của một điện tích điểm $Q$ đặt tại tâm $r = 0$ (điều phải chứng minh). Vì $Q > 0$ nên $arrow(E)$ hướng ra xa tâm.

*c) Điện trường trong miền $r <= R$.* Mặt Gauss là mặt cầu bán kính $r <= R$; điện tích bên trong cho bởi (1):
$ E dot 4 pi r^2 = q(r) / epsilon_0 = (4 pi rho_0) / epsilon_0 (r^3 / 3 - r^4 / (4 R)) $
$ => E(r) = rho_0 / epsilon_0 (r / 3 - r^2 / (4 R)) quad (r <= R). quad quad (2) $
Thay $rho_0 = 3 Q \/ (pi R^3)$ và $k = 1 \/ (4 pi epsilon_0)$, có thể viết
$ E(r) = (k Q) / R^4 r (4 R - 3 r). $
_Kiểm tra:_ tại $r = R$, (2) cho $E = k Q \/ R^2$, trùng với kết quả câu b nên điện trường liên tục tại mặt $r = R$; tại tâm $E(0) = 0$.

#block(sticky: true)[*d) Vị trí và giá trị cực đại của điện trường.*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
_Bước 1 – Tìm điểm dừng trong miền $r <= R$._ Lấy đạo hàm (2):
$ (dif E) / (dif r) = rho_0 / epsilon_0 (1 / 3 - r / (2 R)) = 0 quad => quad r = (2 R) / 3. $

_Bước 2 – Xét dấu._ Với $r < 2R\/3$ đạo hàm dương ($E$ tăng), với $r > 2R\/3$ đạo hàm âm ($E$ giảm), nên $r = 2R\/3$ là điểm cực đại trong quả cầu.

_Bước 3 – So với miền ngoài._ Khi $r >= R$, $E = k Q\/r^2$ giảm đơn điệu từ giá trị $k Q\/R^2$. Do đó cực đại tìm được là giá trị lớn nhất trên toàn không gian.
  ],
  fig(ve-giai-do-thi-3-14, caption: [Đồ thị $E(r)$]),
)

_Bước 4 – Tính giá trị cực đại._ Thay $r = 2R\/3$ vào (2):
$ E_max = rho_0 / epsilon_0 ((2 R) / 9 - R / 9) = (rho_0 R) / (9 epsilon_0) = Q / (3 pi epsilon_0 R^2) = (4 k Q) / (3 R^2). $

*Đáp số:* $E$ đạt cực đại tại $r = 2R\/3$, $E_max = 4 k Q \/ (3 R^2)$, lớn gấp $4\/3$ lần cường độ điện trường tại bề mặt $r = R$.
  ],
)

// source-id: P1/3.16; pdf: 14
#vp-question(
  [
Một quả cầu kim loại bán kính $R_1$ tích điện đều với điện tích $q = -2 thin "nC"$, được đặt đồng tâm với một vỏ cầu kim loại có bán kính trong $R_2$, bán kính ngoài $R_3$, điện tích vỏ cầu là $Q = 3 thin "nC"$ như hình vẽ.
    #set enum(numbering: "a)")
    + Xác định cường độ điện trường tại một điểm cách tâm $O$ một khoảng $r$, với: $r < R_1$; $R_1 < r < R_2$; $R_2 < r < R_3$; $r > R_3$.
    + Xác định sự phân bố điện tích của quả cầu kim loại bán kính $R_1$, vỏ cầu bán kính $R_2$ và vỏ cầu bán kính $R_3$.
  ],
  type: "essay",
  num-style: _ => "3.16",
  source: [PDF gốc, trang 14],
  image: fig(ve-de-vo-cau-3-16),
  image-side: "right",
  sol: [
*Cơ sở lí thuyết.* Hệ có đối xứng cầu nên $arrow(E)$ có phương xuyên tâm và độ lớn chỉ phụ thuộc $r$. Chọn mặt Gauss là mặt cầu tâm $O$, bán kính $r$; gọi $E_r$ là hình chiếu của $arrow(E)$ lên phương bán kính (chiều dương hướng ra xa tâm). Định luật Gauss cho
$ E_r dot 4 pi r^2 = q_"trong" / epsilon_0 quad => quad E_r = (k q_"trong") / r^2. quad quad (1) $
Ngoài ra, ở trạng thái cân bằng tĩnh điện, điện trường bên trong vật dẫn bằng không và điện tích chỉ phân bố trên bề mặt vật dẫn.

#block(sticky: true)[*a) Cường độ điện trường trong bốn miền*]

- *Miền $r < R_1$* (bên trong quả cầu kim loại): điểm xét nằm trong vật dẫn nên $E = 0$.

- *Miền $R_1 < r < R_2$* (khe giữa quả cầu và vỏ): mặt Gauss chỉ bao quả cầu nên $q_"trong" = q = -2 thin "nC"$. Theo (1):
$ E_r = (k q) / r^2 < 0, quad E = (k abs(q)) / r^2 = (8.99 times 10^9 times 2 times 10^(-9)) / r^2 approx 18.0 / r^2 thin ("V/m", r "tính bằng m"). $
Vì $q < 0$ nên $arrow(E)$ hướng về tâm $O$.

- *Miền $R_2 < r < R_3$* (bên trong lớp kim loại của vỏ): điểm xét nằm trong vật dẫn nên $E = 0$.

- *Miền $r > R_3$* (bên ngoài vỏ): mặt Gauss bao cả quả cầu và vỏ nên $q_"trong" = q + Q = +1 thin "nC"$. Theo (1):
$ E = (k (q + Q)) / r^2 = (8.99 times 10^9 times 1 times 10^(-9)) / r^2 approx 8.99 / r^2 thin ("V/m", r "tính bằng m"). $
Vì $q + Q > 0$ nên $arrow(E)$ hướng ra xa tâm.

Tóm tắt:
$ E_r = cases(0 & "khi" r < R_1, k q \/ r^2 & "khi" R_1 < r < R_2 quad "(hướng về tâm)", 0 & "khi" R_2 < r < R_3, k (q + Q) \/ r^2 & "khi" r > R_3 quad "(hướng ra xa tâm)") $

#block(sticky: true)[*b) Sự phân bố điện tích*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Quả cầu $R_1$.* Quả cầu là vật dẫn nên toàn bộ điện tích nằm trên mặt ngoài của nó: $q_1 = q = -2 thin "nC"$.

*Bước 2 – Mặt trong $R_2$ của vỏ.* Chọn mặt Gauss là mặt cầu bán kính $r$ nằm trong lớp kim loại của vỏ ($R_2 < r < R_3$). Tại đó $E = 0$ nên thông lượng bằng không, suy ra tổng điện tích bên trong bằng không:
$ q_1 + q_2 = 0 quad => quad q_2 = -q = +2 thin "nC". $
Đây là hiện tượng hưởng ứng toàn phần.

*Bước 3 – Mặt ngoài $R_3$ của vỏ.* Điện tích của vỏ được bảo toàn, $q_2 + q_3 = Q$:
$ q_3 = Q - q_2 = Q + q = +1 thin "nC". $
  ],
  fig(ve-giai-dien-tich-3-16, caption: [Phân bố điện tích và chiều $arrow(E)$]),
)

*Bước 4 – Mật độ điện mặt.* Do đối xứng cầu, điện tích phân bố đều trên từng mặt:
$ sigma_1 = q / (4 pi R_1^2) < 0, quad sigma_2 = (-q) / (4 pi R_2^2) > 0, quad sigma_3 = (q + Q) / (4 pi R_3^2) > 0. $

#align(center, fig(ve-giai-do-thi-3-16, caption: [Dạng đồ thị $E_r (r)$ (minh họa; đề không cho giá trị các bán kính)]))

*Kiểm tra.* Tổng điện tích của vỏ: $q_2 + q_3 = 2 + 1 = 3 thin "nC" = Q$. Điện tích nhìn từ bên ngoài: $q_1 + q_2 + q_3 = 1 thin "nC" = q + Q$, phù hợp với điện trường ở miền $r > R_3$.
  ],
)
