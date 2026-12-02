// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-3-tu-truong/bai-tap.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
#import "../hinh/hinh-p3-tu-truong.typ": *
Quy ước hình phẳng: $+x$ sang phải, $+y$ lên trên, $+z$ hướng ra khỏi trang. Dấu chấm trong vòng tròn biểu diễn vector hướng ra, dấu nhân trong vòng tròn biểu diễn vector hướng vào. Dòng điện là dòng điện quy ước.

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P3/3.3; pdf: 21
#vp-question(
  [
Hai dây dẫn thẳng dài vô hạn vuông góc với nhau và nằm trong hai mặt phẳng vuông góc. Trên các dây dẫn có các dòng điện $I_1 = 2 thin "A"$ và $I_2 = 3 thin "A"$ chạy qua. Xác định vector cảm ứng từ tại các điểm $M_1$ và $M_2$. Cho biết khoảng cách giữa hai dây dẫn $A B = 2 thin "cm"$, $A M_1 = A M_2 = 1 thin "cm"$.
  ],
  type: "essay",
  num-style: _ => "3.3",
  source: [PDF gốc, trang 21],
  image: fig(ve-de-hai-day-3-3),
  image-side: "bottom",
  sol: [
*Phân tích hình vẽ.* Dây 1 nằm trong mặt phẳng hình vẽ, đi qua $A$, dòng $I_1$ hướng lên (chiều $+y$). Dây 2 vuông góc với mặt phẳng hình vẽ tại $B$. Kí hiệu dấu cộng trong vòng tròn ở dây 2 được hiểu theo quy ước quen dùng (dấu cộng là đuôi mũi tên): dòng $I_2$ đi _vào_ mặt phẳng hình vẽ (chiều $-z$). Các điểm $M_1$, $A$, $M_2$, $B$ thẳng hàng; $M_2$ là trung điểm của $A B$, $M_1$ nằm ngoài đoạn $A B$ về phía $A$.

*Bước 1 – Công thức.* Cảm ứng từ của dòng điện thẳng dài vô hạn tại điểm cách dây một khoảng $r$:
$ B = (mu_0 I) / (2 pi r), quad mu_0 = 4 pi times 10^(-7) thin "T m/A", $
đường sức là các đường tròn đồng tâm bao quanh dây, chiều xác định theo quy tắc nắm tay phải (ngón cái chỉ chiều dòng điện, các ngón còn lại khum theo chiều đường sức).

*Bước 2 – Cảm ứng từ $arrow(B)_1$ do dây 1 gây ra.* Hai điểm đều cách dây 1 một khoảng $r_1 = 1 thin "cm" = 0.01 thin "m"$ nên
$ B_1 = (mu_0 I_1) / (2 pi r_1) = (4 pi times 10^(-7) times 2) / (2 pi times 0.01) = 4.0 times 10^(-5) thin "T". $
Chiều: với dòng $I_1$ hướng lên, ở bên trái dây (điểm $M_1$) $arrow(B)_1$ hướng ra khỏi trang ($+z$); ở bên phải dây (điểm $M_2$) $arrow(B)_1$ hướng vào trang ($-z$).

*Bước 3 – Cảm ứng từ $arrow(B)_2$ do dây 2 gây ra.* Khoảng cách từ dây 2 đến hai điểm: $B M_1 = A B + A M_1 = 3 thin "cm"$, $B M_2 = A B - A M_2 = 1 thin "cm"$.
$ B_2 (M_1) = (4 pi times 10^(-7) times 3) / (2 pi times 0.03) = 2.0 times 10^(-5) thin "T", quad B_2 (M_2) = (4 pi times 10^(-7) times 3) / (2 pi times 0.01) = 6.0 times 10^(-5) thin "T". $
Chiều: dòng $I_2$ đi vào trang nên đường sức là các đường tròn tâm $B$ nằm trong mặt phẳng hình vẽ, có chiều cùng chiều kim đồng hồ. $M_1$ và $M_2$ đều ở bên trái $B$ nên tại hai điểm này $arrow(B)_2$ vuông góc với $A B$ và hướng lên ($+y$).

#align(center, grid(
  columns: (auto, auto),
  column-gutter: 16pt,
  align: center + bottom,
  fig(ve-giai-hai-day-3-3, caption: [Chiều của $arrow(B)_1$ và $arrow(B)_2$ tại $M_1$, $M_2$]),
  fig(ve-giai-tong-hop-3-3, caption: [Tổng hợp trong mặt phẳng $(y, z)$ vuông góc với $A B$]),
))

*Bước 4 – Tổng hợp.* Tại mỗi điểm, $arrow(B)_1$ (dọc trục $z$) vuông góc với $arrow(B)_2$ (dọc trục $y$), nên $arrow(B) = arrow(B)_1 + arrow(B)_2$ có độ lớn $B = sqrt(B_1^2 + B_2^2)$.

- Tại $M_1$:
$ arrow(B)_(M_1) = (2.0 arrow(j) + 4.0 arrow(k)) times 10^(-5) thin "T", quad B_(M_1) = sqrt(4.0^2 + 2.0^2) times 10^(-5) approx 4.47 times 10^(-5) thin "T". $
Vector này nằm trong mặt phẳng vuông góc với $A B$, hợp với mặt phẳng hình vẽ góc $alpha_1$ có $tan alpha_1 = B_1 \/ B_2 = 2$, $alpha_1 approx 63.4 degree$, chếch về phía trước mặt phẳng hình vẽ.

- Tại $M_2$:
$ arrow(B)_(M_2) = (6.0 arrow(j) - 4.0 arrow(k)) times 10^(-5) thin "T", quad B_(M_2) = sqrt(4.0^2 + 6.0^2) times 10^(-5) approx 7.21 times 10^(-5) thin "T". $
Vector này hợp với mặt phẳng hình vẽ góc $alpha_2$ có $tan alpha_2 = B_1 \/ B_2 = 2\/3$, $alpha_2 approx 33.7 degree$, chếch về phía sau mặt phẳng hình vẽ.

*Đáp số:* $B_(M_1) approx 4.47 times 10^(-5) thin "T"$; $B_(M_2) approx 7.21 times 10^(-5) thin "T"$, phương chiều như trên.

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Bản gốc dùng dấu cộng trong vòng tròn cho dây 2, không phải kí hiệu dấu chấm/dấu nhân chuẩn. Nếu hiểu dòng $I_2$ đi _ra_ khỏi trang thì $arrow(B)_2$ đổi chiều (hướng $-y$): $arrow(B)_(M_1) = (-2.0 arrow(j) + 4.0 arrow(k)) times 10^(-5) thin "T"$, $arrow(B)_(M_2) = (-6.0 arrow(j) - 4.0 arrow(k)) times 10^(-5) thin "T"$; độ lớn không đổi.])
  ],
)

// source-id: P3/3.5; pdf: 21
#vp-question(
  [
Hình vẽ biểu diễn tiết diện của ba dòng điện thẳng song song dài vô hạn. Cường độ các dòng điện lần lượt bằng $I_1 = I_2 = I$; $I_3 = 2 I$. Biết $A B = B C = 5 thin "cm"$. Tìm trên đoạn $A C$ điểm có cảm ứng từ tổng hợp bằng không. (Theo hình: $I_1$, $I_2$ đi vào mặt phẳng hình vẽ, $I_3$ đi ra.)
  ],
  type: "essay",
  num-style: _ => "3.5",
  source: [PDF gốc, trang 21],
  image: fig(ve-de-ba-day-3-5),
  image-side: "bottom",
  sol: [
Đặt $d = A B = B C = 5 thin "cm"$. Chọn trục $x$ dọc theo $A C$, trục $y$ hướng lên trong mặt phẳng hình vẽ.

*Bước 1 – Xác định phương chiều của từng vector cảm ứng từ.* Cảm ứng từ của mỗi dòng điện thẳng dài có độ lớn $B = mu_0 I \/ (2 pi r)$, vuông góc với đoạn nối dây với điểm xét. Với điểm $M$ trên đường thẳng $A C$, cả ba vector đều vuông góc với $A C$ (dọc trục $y$). Theo quy tắc nắm tay phải:
- dòng đi _vào_ trang có đường sức cùng chiều kim đồng hồ: tại điểm bên phải dây, $arrow(B)$ hướng xuống; tại điểm bên trái dây, $arrow(B)$ hướng lên;
- dòng đi _ra_ khỏi trang có đường sức ngược chiều kim đồng hồ: tại điểm bên trái dây, $arrow(B)$ hướng xuống.

#align(center, fig(ve-giai-ba-day-3-5, caption: [Các vector cảm ứng từ tại điểm $M$ trên đoạn $A B$ và tại điểm $N$ trên đoạn $B C$]))

*Bước 2 – Xét điểm $N$ trên đoạn $B C$.* $N$ ở bên phải $A$ và $B$ (dòng đi vào) nên $arrow(B)_1$, $arrow(B)_2$ hướng xuống; $N$ ở bên trái $C$ (dòng đi ra) nên $arrow(B)_3$ cũng hướng xuống. Ba vector cùng chiều nên tổng không thể bằng không: không có điểm cần tìm trên đoạn $B C$.

*Bước 3 – Xét điểm $M$ trên đoạn $A B$,* đặt $A M = x$ với $0 < x < d$. Khi đó $B M = d - x$, $C M = 2 d - x$ và
- $arrow(B)_1$ hướng xuống, $B_1 = (mu_0 I) / (2 pi x)$;
- $arrow(B)_2$ hướng lên ($M$ ở bên trái $B$), $B_2 = (mu_0 I) / (2 pi (d - x))$;
- $arrow(B)_3$ hướng xuống, $B_3 = (mu_0 dot 2 I) / (2 pi (2 d - x))$.

*Bước 4 – Điều kiện cảm ứng từ tổng hợp bằng không:* $B_2 = B_1 + B_3$.
$ (mu_0 I) / (2 pi (d - x)) = (mu_0 I) / (2 pi x) + (mu_0 dot 2 I) / (2 pi (2 d - x)) quad <=> quad 1 / (d - x) = 1 / x + 2 / (2 d - x). $

*Bước 5 – Giải phương trình.* Quy đồng mẫu số (các mẫu đều khác không khi $0 < x < d$):
$ x (2 d - x) = (d - x)(2 d - x) + 2 x (d - x) $
$ <=> quad 2 d x - x^2 = 2 d^2 - d x - x^2 quad <=> quad 3 d x = 2 d^2 quad <=> quad x = (2 d) / 3. $
Giá trị này thỏa mãn $0 < x < d$. Thay số: $x = 2 times 5 \/ 3 approx 3.33 thin "cm"$.

*Kiểm tra.* Với $x = 2d\/3$, tính theo đơn vị $mu_0 I \/ (2 pi d)$: $B_1 = 3\/2$, $B_2 = 3$, $B_3 = 2 \/ (4\/3) = 3\/2$, thỏa mãn $B_2 = B_1 + B_3$.

*Đáp số:* điểm $M$ nằm trên đoạn $A B$, cách $A$ một đoạn $A M = 2 d\/3 approx 3.33 thin "cm"$ (cách $B$ khoảng $1.67 thin "cm"$). Đây là điểm duy nhất trên đoạn $A C$.
  ],
)

// source-id: P3/3.6; pdf: 21
#vp-question(
  [
Một dây dẫn dài vô hạn được uốn thành một góc $56 degree$. Cường độ dòng điện chạy qua dây dẫn $I = 30 thin "A"$. Tìm vector cảm ứng từ tại điểm $A$ nằm trên phân giác của góc và cách đỉnh góc một đoạn $a = 5 thin "cm"$.
  ],
  type: "essay",
  num-style: _ => "3.6",
  source: [PDF gốc, trang 21],
  image: fig(ve-de-day-gap-3-6),
  image-side: "bottom",
  sol: [
Dây gồm hai nửa đường thẳng chung gốc $O$. Theo hình, dòng điện đi về đỉnh $O$ theo nhánh trên rồi đi ra xa $O$ theo nhánh dưới. Áp dụng nguyên lí chồng chất: $arrow(B) = arrow(B)_"trên" + arrow(B)_"dưới"$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Công thức cho một đoạn dây thẳng.* Từ định luật Biot–Savart, cảm ứng từ của đoạn dây thẳng mang dòng $I$ tại điểm cách đường thẳng chứa dây một khoảng $h$ là
$ B = (mu_0 I) / (4 pi h) (cos theta_1 - cos theta_2), quad quad (1) $
trong đó $theta_1$, $theta_2$ là góc giữa chiều dòng điện và các đoạn thẳng nối điểm đầu, điểm cuối của đoạn dây (tính theo chiều dòng điện) với điểm xét.
  ],
  fig(ve-giai-doan-day-3-6, caption: [Các góc $theta_1$, $theta_2$ trong công thức (1)]),
)

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 2 – Hình học.* $A$ nằm trên phân giác nên $O A$ hợp với mỗi nhánh góc $beta = 56 degree \/ 2 = 28 degree$. Khoảng cách từ $A$ đến hai nhánh bằng nhau:
$ h = A H_1 = A H_2 = a sin beta = 5 times sin 28 degree approx 2.347 thin "cm". $

*Bước 3 – Nhánh trên* (dòng điện đi từ rất xa về $O$). Điểm đầu ở vô cực nên $theta_1 = 0$; điểm cuối là $O$, tại đó chiều dòng điện ngược với hướng từ $O$ ra theo nhánh nên $theta_2 = 180 degree - beta$:
$ B_"trên" = (mu_0 I) / (4 pi h) [cos 0 - cos(180 degree - beta)] = (mu_0 I) / (4 pi h) (1 + cos beta). $

*Bước 4 – Nhánh dưới* (dòng điện đi từ $O$ ra rất xa). Điểm đầu là $O$ nên $theta_1 = beta$; điểm cuối ở vô cực nên $theta_2 = 180 degree$:
$ B_"dưới" = (mu_0 I) / (4 pi h) (cos beta + 1). $
  ],
  fig(ve-giai-day-gap-3-6, caption: [Khoảng cách $h$ và chiều của $arrow(B)$ tại $A$]),
)

*Bước 5 – Chiều.* Theo quy tắc nắm tay phải, nhìn dọc theo chiều dòng điện thì điểm $A$ nằm bên trái của cả hai nhánh, nên cả $arrow(B)_"trên"$ và $arrow(B)_"dưới"$ đều vuông góc với mặt phẳng chứa dây và hướng _ra khỏi_ trang. Hai vector cùng chiều nên độ lớn cộng lại.

#block(sticky: true)[*Bước 6 – Tổng hợp và thay số.*]
$ B = B_"trên" + B_"dưới" = (mu_0 I (1 + cos beta)) / (2 pi a sin beta) = (mu_0 I) / (2 pi a) cot (beta / 2). $
$ (mu_0 I) / (2 pi a) = (4 pi times 10^(-7) times 30) / (2 pi times 0.05) = 1.2 times 10^(-4) thin "T", quad (1 + cos 28 degree) / (sin 28 degree) = 1.8829 / 0.4695 approx 4.011 $
$ => B approx 1.2 times 10^(-4) times 4.011 approx 4.81 times 10^(-4) thin "T". $

*Đáp số:* $arrow(B)$ tại $A$ vuông góc với mặt phẳng chứa dây, hướng ra khỏi trang (ứng với chiều dòng điện trên hình), độ lớn $B approx 4.81 times 10^(-4) thin "T"$; mỗi nhánh đóng góp một nửa, khoảng $2.41 times 10^(-4) thin "T"$. Nếu đảo chiều dòng điện thì $arrow(B)$ đổi chiều, độ lớn không đổi.

*Kiểm tra giới hạn.* Khi góc uốn bằng $180 degree$ (dây thẳng, $beta = 90 degree$), công thức cho $B = mu_0 I \/ (2 pi a)$, đúng với dây thẳng dài vô hạn.
  ],
)

// source-id: P3/3.12; pdf: 22
#vp-question(
  [
Tính tốc độ của electron sau khi được gia tốc bởi hiệu điện thế $U$ bằng $100 thin "V"$ và $100 thin "kV"$ từ trạng thái nghỉ.
  ],
  type: "essay",
  num-style: _ => "3.12",
  source: [PDF gốc, trang 22],
  sol: [
Dữ kiện dùng trong bài: $e = 1.602 times 10^(-19) thin "C"$, $m_e = 9.109 times 10^(-31) thin "kg"$, $c = 2.998 times 10^8 thin "m/s"$, năng lượng nghỉ của electron $m_e c^2 approx 511 thin "keV"$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Định lí động năng.* Electron xuất phát từ trạng thái nghỉ, công của lực điện trường chuyển hoàn toàn thành động năng:
$ W_đ = e U. $

*Bước 2 – Chọn công thức động năng.* So sánh $e U$ với năng lượng nghỉ $m_e c^2 approx 511 thin "keV"$:
- nếu $e U << m_e c^2$: dùng công thức cổ điển $W_đ = m_e v^2 \/ 2$;
- nếu $e U$ không nhỏ so với $m_e c^2$: phải dùng công thức tương đối tính $W_đ = (gamma - 1) m_e c^2$ với $gamma = 1 \/ sqrt(1 - v^2 \/ c^2)$.
  ],
  fig(ve-giai-gia-toc-3-12, caption: [Electron được gia tốc bởi hiệu điện thế $U$]),
)

*Trường hợp 1: $U = 100 thin "V"$.* $e U = 100 thin "eV"$, chỉ bằng khoảng $2 times 10^(-4)$ năng lượng nghỉ nên dùng công thức cổ điển:
$ (m_e v^2) / 2 = e U quad => quad v = sqrt((2 e U) / m_e) = sqrt((2 times 1.602 times 10^(-19) times 100) / (9.109 times 10^(-31))) approx 5.93 times 10^6 thin "m/s". $
Tốc độ này chỉ bằng khoảng $0.02 c$ nên việc dùng công thức cổ điển là hợp lí.

*Trường hợp 2: $U = 100 thin "kV"$.* $e U = 100 thin "keV" approx 0.2 m_e c^2$, không thể bỏ qua hiệu ứng tương đối tính.

- Tính hệ số Lorentz:
$ (gamma - 1) m_e c^2 = e U quad => quad gamma = 1 + (e U) / (m_e c^2) = 1 + 100 / 511 approx 1.1957. $
- Tính tốc độ:
$ v = c sqrt(1 - 1 / gamma^2) = c sqrt(1 - 1 / 1.1957^2) approx 0.548 c approx 1.64 times 10^8 thin "m/s". $

*So sánh.* Nếu vẫn dùng công thức cổ điển cho $U = 100 thin "kV"$ thì được $v = sqrt(2 e U \/ m_e) approx 1.88 times 10^8 thin "m/s" approx 0.63 c$, lớn hơn kết quả đúng khoảng $14%$.

*Đáp số:* $U = 100 thin "V"$: $v approx 5.93 times 10^6 thin "m/s"$; $U = 100 thin "kV"$: $v approx 1.64 times 10^8 thin "m/s"$ (tính theo cơ học tương đối tính).
  ],
)

// source-id: P3/3.17; pdf: 24
#vp-question(
  [
Một electron chuyển động trong một từ trường đều cảm ứng từ $B = 5 times 10^(-3) thin "T"$ theo hướng hợp với đường sức từ trường một góc $alpha = 60 degree$. Năng lượng của electron bằng $W = 1.64 times 10^(-16) thin "J"$. Trong trường hợp này quỹ đạo của electron là một đường đinh ốc. Biết khối lượng của electron $m = 9.1 times 10^(-31) thin "kg"$, điện tích của electron $e = -1.6 times 10^(-19) thin "C"$. Tìm:
  ],
  type: "essay",
  num-style: _ => "3.17",
  source: [PDF gốc, trang 24],
  listEs: (
    [Vận tốc của electron.],
    [Bán kính của vòng đinh ốc và chu kì quay của electron trên quỹ đạo.],
    [Bước của đường đinh ốc đó.],
  ),
  sol: [
*a) Vận tốc của electron.* $W$ là động năng của electron. Vì $W approx 1.0 thin "keV"$ rất nhỏ so với năng lượng nghỉ $511 thin "keV"$ nên dùng công thức cổ điển:
$ W = (m v^2) / 2 quad => quad v = sqrt((2 W) / m) = sqrt((2 times 1.64 times 10^(-16)) / (9.1 times 10^(-31))) approx 1.90 times 10^7 thin "m/s". $
Lực Lorentz luôn vuông góc với vận tốc nên không sinh công: độ lớn vận tốc này không đổi trong suốt quá trình chuyển động.

#block(sticky: true)[*Phân tích chuyển động.*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Phân tích $arrow(v)$ thành hai thành phần:
$ v_parallel = v cos alpha = 1.90 times 10^7 times cos 60 degree approx 9.49 times 10^6 thin "m/s", $
$ v_perp = v sin alpha = 1.90 times 10^7 times sin 60 degree approx 1.64 times 10^7 thin "m/s". $
- Lực Lorentz $F = abs(e) v_perp B$ chỉ do thành phần $v_perp$ gây ra và luôn vuông góc với $arrow(B)$: trong mặt phẳng vuông góc với $arrow(B)$, electron chuyển động tròn đều với tốc độ $v_perp$.
- Dọc theo $arrow(B)$ không có lực tác dụng: electron chuyển động thẳng đều với tốc độ $v_parallel$.
Tổng hợp hai chuyển động là chuyển động theo đường đinh ốc có trục song song với đường sức.
  ],
  fig(ve-giai-van-toc-3-17, caption: [Phân tích vận tốc]),
)

#align(center, fig(ve-giai-dinh-oc-3-17, caption: [Quỹ đạo đinh ốc (vẽ đúng tỉ lệ $h \/ R approx 3.63$)]))

*b) Bán kính và chu kì.* Lực Lorentz đóng vai trò lực hướng tâm của chuyển động tròn:
$ abs(e) v_perp B = (m v_perp^2) / R quad => quad R = (m v_perp) / (abs(e) B) = (9.1 times 10^(-31) times 1.64 times 10^7) / (1.6 times 10^(-19) times 5 times 10^(-3)) approx 1.87 times 10^(-2) thin "m" = 1.87 thin "cm". $
Chu kì quay (không phụ thuộc vận tốc):
$ T = (2 pi R) / v_perp = (2 pi m) / (abs(e) B) = (2 pi times 9.1 times 10^(-31)) / (1.6 times 10^(-19) times 5 times 10^(-3)) approx 7.15 times 10^(-9) thin "s". $

*c) Bước của đường đinh ốc* là quãng đường electron đi được dọc theo đường sức trong một chu kì:
$ h = v_parallel T = 9.49 times 10^6 times 7.15 times 10^(-9) approx 6.78 times 10^(-2) thin "m" = 6.78 thin "cm". $

*Kiểm tra.* $h = 2 pi R cot alpha = 2 pi times 1.87 times cot 60 degree approx 6.78 thin "cm"$.

*Đáp số:* a) $v approx 1.90 times 10^7 thin "m/s"$; b) $R approx 1.87 thin "cm"$, $T approx 7.15 times 10^(-9) thin "s"$; c) $h approx 6.78 thin "cm"$.
  ],
)

// source-id: P3/3.22; pdf: 25
#vp-question(
  [
Một electron đang chuyển động với vận tốc $v_0 = 6 times 10^7 thin "m/s"$ thì bay vào một miền có từ trường đều, phương vuông góc với các đường sức từ. Vector vận tốc $arrow(v)_0$ nằm trong mặt phẳng hình vẽ và có chiều hướng từ trái sang phải (Hình bài 3.22). Cho biết $B = 0.005 thin "T"$, $m_e = 9.1 times 10^(-31) thin "kg"$, điện tích của electron bằng $e = -1.6 times 10^(-19) thin "C"$. Bỏ qua trọng lượng của electron. Biết miền từ trường được giới hạn giữa hai đường thẳng song song, cách nhau một khoảng $d = 5.91 thin "cm"$. Thời gian chuyển động của electron trong từ trường là bao nhiêu?
  ],
  type: "essay",
  num-style: _ => "3.22",
  source: [PDF gốc, trang 25],
  image: fig(ve-de-dai-tu-3-22),
  image-side: "right",
  sol: [
#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Bản gốc nhắc “Hình bài 3.22” nhưng không in hình riêng. Hình ở đề được dựng lại theo hình Bài 3.21 ngay phía trên: electron bay vào vuông góc với biên, $arrow(B)$ vuông góc và đi vào mặt phẳng hình vẽ. Nếu góc tới khác thì cần bổ sung dữ kiện.])

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Dạng quỹ đạo.* Vì $arrow(v)_0 perp arrow(B)$, lực Lorentz $F = abs(e) v_0 B$ luôn vuông góc với vận tốc và đóng vai trò lực hướng tâm: trong từ trường electron chuyển động tròn đều với tốc độ $v_0$.

Electron mang điện âm nên $arrow(F) = -abs(e) arrow(v)_0 times arrow(B)$; với $arrow(B)$ đi vào trang, tại điểm vào $M$ lực hướng xuống, quỹ đạo cong xuống phía dưới. (Chiều lệch không ảnh hưởng đến thời gian cần tìm.)

#block(sticky: true)[*Bước 2 – Bán kính quỹ đạo.*]
$ abs(e) v_0 B = (m_e v_0^2) / R quad => quad R = (m_e v_0) / (abs(e) B) $
$ R = (9.1 times 10^(-31) times 6 times 10^7) / (1.6 times 10^(-19) times 0.005) = 6.825 times 10^(-2) thin "m" = 6.825 thin "cm". $

*Bước 3 – Electron ra khỏi từ trường ở đâu?* Tâm quỹ đạo $C$ nằm trên biên vào (vì $C M perp arrow(v)_0$ mà $arrow(v)_0$ vuông góc với biên). Điểm xa biên vào nhất của đường tròn cách biên một đoạn $R$. Vì $d = 5.91 thin "cm" < R$ nên electron gặp biên đối diện tại $N$ trước khi đi hết một phần tư đường tròn và ra khỏi từ trường tại đó.
  ],
  fig(ve-giai-quy-dao-3-22, caption: [Quỹ đạo (vẽ đúng tỉ lệ)]),
)

*Bước 4 – Góc quay $theta$ của bán kính.* Kẻ $N H perp C M$. Trong tam giác vuông $C H N$: $N H = d$, $C N = R$, nên
$ sin theta = d / R = 5.91 / 6.825 approx 0.866 quad => quad theta approx 60 degree = pi / 3 thin "rad". $

*Bước 5 – Thời gian chuyển động trong từ trường.* Electron đi cung tròn $M N$ có độ dài $R theta$ với tốc độ $v_0$:
$ t = (R theta) / v_0 = (m_e theta) / (abs(e) B) = (9.1 times 10^(-31) times pi \/ 3) / (1.6 times 10^(-19) times 0.005) approx 1.19 times 10^(-9) thin "s". $
Cách khác: chu kì quay $T = 2 pi m_e \/ (abs(e) B) approx 7.15 times 10^(-9) thin "s"$; electron quay được $60 degree$, tức $1\/6$ vòng, nên $t = T \/ 6 approx 1.19 times 10^(-9) thin "s"$.

*Đáp số:* $t approx 1.19 times 10^(-9) thin "s"$; electron ra khỏi từ trường ở biên đối diện, vận tốc lệch $60 degree$ so với hướng ban đầu.

*Ghi chú.* Bài được giải theo cơ học cổ điển với dữ kiện $m_e$ đã cho. Với $v_0 approx 0.2 c$, nếu tính đến hiệu ứng tương đối tính ($gamma approx 1.021$, $R = gamma m_e v_0 \/ (abs(e) B) approx 6.97 thin "cm"$) thì $t approx 1.18 times 10^(-9) thin "s"$, chỉ sai khác khoảng $1%$.
  ],
)
