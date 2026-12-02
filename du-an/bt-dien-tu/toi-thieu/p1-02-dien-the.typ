// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/02-dien-the.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../../vietphys.typ": *
#import "../hinh/hinh-02-dien-the.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P1/2.4; pdf: 7
#vp-question(
  [
    $A B C$ là một tam giác vuông góc tại $A$ được đặt trong điện trường đều $arrow(E)$. Biết $alpha = hat(A B C) = 60 degree$, $B C = 6 thin "cm"$, $U_(B C) = 120 thin "V"$.
    #set enum(numbering: "a)")
    + Tìm $U_(A C)$, $U_(B A)$ và độ lớn $arrow(E)$.
    + Đặt thêm ở $C$ một điện tích $q = 9 times 10^(-10) thin "C"$. Tính vector cường độ điện trường tổng hợp tại $A$.
  ],
  type: "essay",
  num-style: _ => "2.4",
  source: [PDF gốc, trang 7],
  image: fig(ve-de-tam-giac-abc-2-4),
  image-side: "right",
  sol: [
Theo hình vẽ, $arrow(E)$ song song với $B A$ và hướng từ $B$ đến $A$. Trước hết tính các cạnh của tam giác vuông tại $A$:
$ B A = B C cos 60 degree = 6 times 0.5 = 3 thin "cm" = 0.030 thin "m", $
$ A C = B C sin 60 degree = 6 times sqrt(3)/2 = 3 sqrt(3) thin "cm" approx 0.0520 thin "m". $

#block(sticky: true)[*a) Hiệu điện thế và cường độ điện trường*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Tìm $U_(A C)$.* Đoạn $A C$ vuông góc với các đường sức nên nằm trên một mặt đẳng thế, $V_A = V_C$. Do đó
$ U_(A C) = V_A - V_C = 0. $

*Bước 2 – Tìm $U_(B A)$.* Từ $U_(B C) = U_(B A) + U_(A C)$:
$ U_(B A) = U_(B C) - U_(A C) = 120 - 0 = 120 thin "V". $

*Bước 3 – Tìm $E$.* $B A$ nằm dọc theo đường sức nên
$ E = U_(B A)/(B A) = 120/0.030 = 4.00 times 10^3 thin "V/m". $
$U_(B A) > 0$ nên điện thế giảm từ $B$ đến $A$, phù hợp với chiều của $arrow(E)$.
  ],
  fig(ve-giai-dang-the-2-4, caption: [$A C$ nằm trên mặt đẳng thế]),
)

#block(sticky: true)[*b) Cường độ điện trường tổng hợp tại $A$*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường do $q$ gây ra tại $A$.* Vì $q > 0$ nên $arrow(E)_q$ hướng ra xa $C$, tức từ $C$ đến $A$ rồi kéo dài xuống dưới, có độ lớn
$ E_q = (k q)/(A C)^2 = (8.99 times 10^9 times 9 times 10^(-10))/(0.0520)^2 approx 3.00 times 10^3 thin "V/m". $

*Bước 2 – Chồng chất điện trường.* $arrow(E)_A = arrow(E) + arrow(E)_q$, trong đó $arrow(E) perp arrow(E)_q$:
$ E_A = sqrt(E^2 + E_q^2) = sqrt(4000^2 + 2997^2) approx 5.00 times 10^3 thin "V/m". $

*Bước 3 – Hướng của $arrow(E)_A$.* Gọi $beta$ là góc giữa $arrow(E)_A$ và $arrow(E)$:
$ tan beta = E_q/E = 2997/4000 approx 0.749 quad => quad beta approx 36.8 degree. $
  ],
  fig(ve-giai-tam-giac-abc-2-4, caption: [Tổng hợp điện trường tại $A$]),
)

*Đáp số:* a) $U_(A C) = 0$; $U_(B A) = 120 thin "V"$; $E = 4000 thin "V/m"$. b) $E_A approx 5.00 times 10^3 thin "V/m"$, lệch xuống dưới (về phía xa $C$) so với $arrow(E)$ góc $beta approx 36.8 degree$.
  ],
)

// source-id: P1/2.6; pdf: 7
#vp-question(
  [
    Trong thí nghiệm tán xạ nổi tiếng của Rutherford hình thành mẫu hành tinh nguyên tử hay còn gọi là mô hình nguyên tử Rutherford, các hạt alpha (điện tích $+2e$, khối lượng $6.64 times 10^(-27) thin "kg"$) được bắn vào hạt nhân vàng có điện tích $+79e$. Một hạt alpha ban đầu ở rất xa được gia tốc đến vận tốc $2.00 times 10^7 thin "m/s"$ tới va chạm với hạt nhân vàng (xem hình vẽ). Xác định khoảng cách gần nhất giữa hai hạt nhân trước khi hạt alpha bị dội ngược trở lại. Giả sử hạt nhân vàng đứng yên trong toàn bộ quá trình.
  ],
  type: "essay",
  num-style: _ => "2.6",
  source: [PDF gốc, trang 7],
  image: fig(ve-de-rutherford-2-6),
  image-side: "right",
  sol: [
*Phân tích.* Hạt alpha và hạt nhân vàng đều mang điện dương nên đẩy nhau. Hạt alpha bay thẳng về phía hạt nhân vàng, chậm dần, dừng lại ở khoảng cách gần nhất $d$ rồi bị đẩy ngược trở lại. Hạt nhân vàng đứng yên và chỉ có lực Coulomb (lực thế) thực hiện công nên cơ năng của hạt alpha được bảo toàn.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Cơ năng ở trạng thái đầu.* Ở rất xa, chọn mốc thế năng ở vô cực:
$ W_1 = 1/2 m_alpha v_0^2 + 0. $

*Bước 2 – Cơ năng tại điểm gần nhất.* Tại đó hạt alpha đổi chiều chuyển động nên $v = 0$:
$ W_2 = 0 + (k (2e)(79e))/d = (158 thin k e^2)/d. $

*Bước 3 – Bảo toàn cơ năng* $W_1 = W_2$:
$ 1/2 m_alpha v_0^2 = (158 thin k e^2)/d quad => quad d = (316 thin k e^2)/(m_alpha v_0^2). $
  ],
  fig(ve-giai-rutherford-2-6, caption: [Hai trạng thái của hạt alpha]),
)

*Bước 4 – Thay số.* Động năng ban đầu của hạt alpha:
$ 1/2 m_alpha v_0^2 = 1/2 times 6.64 times 10^(-27) times (2.00 times 10^7)^2 = 1.33 times 10^(-12) thin "J" approx 8.29 thin "MeV". $
Khoảng cách gần nhất:
$ d = (316 times 8.99 times 10^9 times (1.602 times 10^(-19))^2)/(6.64 times 10^(-27) times (2.00 times 10^7)^2) approx 2.75 times 10^(-14) thin "m". $

*Đáp số:* $d approx 2.75 times 10^(-14) thin "m" = 27.5 thin "fm"$ (khoảng cách giữa hai tâm hạt nhân).

*Nhận xét.* Bán kính hạt nhân vàng vào khoảng $7 times 10^(-15) thin "m"$, nhỏ hơn $d$, nên hai hạt nhân chưa chạm nhau và dùng công thức thế năng của hai điện tích điểm là hợp lí.
  ],
)

// source-id: P1/2.9; pdf: 7–8
#vp-question(
  [
    Một thanh mỏng nằm dọc theo trục $z$ từ $z = -d$ đến $z = d$. Thanh mang điện tích dương $Q$ phân bố dọc theo chiều dài $2d$ của thanh với mật độ điện dài $lambda = Q\/2d$. Chọn gốc thế năng ở vô cùng.
    #set enum(numbering: "a)")
    + Tính điện thế tại điểm nằm trên trục $z$ với $z > d$.
    + Thế năng tĩnh điện sẽ thay đổi thế nào nếu có một electron di chuyển từ $z = 4d$ về $z = 3d$.
    + Nếu electron bắt đầu chuyển động tại $z = 4d$, tìm vận tốc của electron tại vị trí $z = 3d$.
  ],
  type: "essay",
  num-style: _ => "2.9",
  source: [PDF gốc, trang 7–8],
  image: fig(ve-de-thanh-truc-z-2-9),
  image-side: "right",
  sol: [
Chia thanh thành các phần tử nhỏ, xem mỗi phần tử là một điện tích điểm, rồi áp dụng nguyên lí chồng chất điện thế.

#block(sticky: true)[*a) Điện thế tại điểm $P$ có tọa độ $z > d$*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Phần tử điện tích.* Phần tử ở tọa độ $s$ ($-d <= s <= d$), dài $dif s$, mang điện tích
$ dif q = lambda dif s = Q/(2d) dif s. $

*Bước 2 – Điện thế do phần tử gây ra.* Khoảng cách từ phần tử đến $P$ là $z - s > 0$ nên
$ dif V = (k dif q)/(z - s) = (k Q)/(2d) (dif s)/(z - s). $
  ],
  fig(ve-giai-thanh-truc-z-2-9, caption: [Phần tử $dif q$ cách $P$ khoảng $z - s$]),
)

*Bước 3 – Lấy tích phân trên toàn thanh:*
$ V(z) = (k Q)/(2d) integral_(-d)^d (dif s)/(z - s) = (k Q)/(2d) [-ln(z - s)]_(-d)^d = (k Q)/(2d) [ln(z + d) - ln(z - d)] $
$ => V(z) = (k Q)/(2d) ln (z + d)/(z - d) = Q/(8 pi epsilon_0 d) ln (z + d)/(z - d) quad (z > d). quad quad (1) $
_Kiểm tra:_ khi $z >> d$, $ln (z + d)/(z - d) approx (2d)/z$ nên $V approx k Q\/z$, đúng dạng điện thế của điện tích điểm $Q$.

#block(sticky: true)[*b) Độ biến thiên thế năng của electron*]

Thay $z = 4d$ và $z = 3d$ vào (1):
$ V(4d) = (k Q)/(2d) ln (5d)/(3d) = (k Q)/(2d) ln 5/3, quad quad V(3d) = (k Q)/(2d) ln (4d)/(2d) = (k Q)/(2d) ln 2. $
Electron có điện tích $-e$ nên thế năng là $W = -e V$. Độ biến thiên thế năng:
$ Delta W = -e [V(3d) - V(4d)] = -(k e Q)/(2d) (ln 2 - ln 5/3) = -(k e Q)/(2d) ln 6/5 = -(e Q)/(8 pi epsilon_0 d) ln 6/5 < 0. $
Vậy thế năng _giảm_ một lượng $(k e Q)/(2d) ln 6/5 approx 0.0912 thin (k e Q)/d$. Điều này hợp lí vì thanh mang điện dương hút electron.

#block(sticky: true)[*c) Vận tốc của electron tại $z = 3d$*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Electron bắt đầu chuyển động từ trạng thái nghỉ tại $z = 4d$ và chỉ chịu lực điện. Bảo toàn cơ năng:
$ 1/2 m_e v^2 + Delta W = 0 quad => quad 1/2 m_e v^2 = (k e Q)/(2d) ln 6/5. $
  ],
  fig(ve-giai-electron-2-9, caption: [Electron bị thanh hút]),
)
$ => v = sqrt((k e Q)/(m_e d) ln 6/5) = sqrt((e Q)/(4 pi epsilon_0 m_e d) ln 6/5). $
Vector vận tốc hướng về phía thanh (ngược chiều trục $z$).

*Đáp số:* a) $V(z) = (k Q)/(2d) ln (z + d)/(z - d)$; b) thế năng giảm $(k e Q)/(2d) ln 6/5$; c) $v = sqrt((k e Q)/(m_e d) ln 6/5)$.
  ],
)

// source-id: P1/2.11; pdf: 8
#vp-question(
  [
    Điện thế của điện trường gây bởi một hệ điện tích có dạng $phi = a (x^2 + y^2) + b z^2$ trong đó $a > 0$, $b > 0$.
    #set enum(numbering: "a)")
    + Tìm vector cường độ điện trường $arrow(E)$ và module $E$ của nó.
    + Những mặt đẳng thế có dạng như thế nào?
    + Những mặt ứng với $E = "const"$ có dạng như thế nào?
  ],
  type: "essay",
  num-style: _ => "2.11",
  source: [PDF gốc, trang 8],
  sol: [
Dùng hệ thức liên hệ giữa cường độ điện trường và điện thế: $arrow(E) = -nabla phi$, tức mỗi thành phần của $arrow(E)$ bằng trừ đạo hàm riêng của $phi$ theo tọa độ tương ứng.

#block(sticky: true)[*a) Vector cường độ điện trường*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Các thành phần.*
$ E_x = -(partial phi)/(partial x) = -2 a x, quad E_y = -(partial phi)/(partial y) = -2 a y, quad E_z = -(partial phi)/(partial z) = -2 b z. $

*Bước 2 – Vector và độ lớn.*
$ arrow(E) = -2 a x thin arrow(i) - 2 a y thin arrow(j) - 2 b z thin arrow(k), $
$ E = sqrt(E_x^2 + E_y^2 + E_z^2) = 2 sqrt(a^2 (x^2 + y^2) + b^2 z^2). $
Các thành phần trái dấu với tọa độ nên $arrow(E)$ hướng về phía gốc $O$, nơi điện thế nhỏ nhất ($phi = 0$).
  ],
  fig(ve-giai-gradient-2-11, caption: [Mặt cắt $x O z$ ($a < b$)]),
)

#block(sticky: true)[*b) Mặt đẳng thế*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Mặt đẳng thế là tập hợp các điểm có $phi = V_0$ không đổi. Vì $a, b > 0$ nên $V_0 >= 0$. Với $V_0 > 0$:
$ a(x^2 + y^2) + b z^2 = V_0 quad <=> quad (x^2 + y^2)/(V_0\/a) + z^2/(V_0\/b) = 1. $
Đây là phương trình _ellipsoid tròn xoay_ quanh trục $O z$, tâm $O$, có
- bán trục theo $x$ và $y$: $sqrt(V_0\/a)$;
- bán trục theo $z$: $sqrt(V_0\/b)$.
Nếu $a < b$ ellipsoid dẹt, nếu $a > b$ ellipsoid thuôn dài theo $O z$, nếu $a = b$ là mặt cầu. Với $V_0 = 0$, mặt suy biến thành điểm $O$.
  ],
  fig(ve-giai-ellipsoid-2-11, caption: [Mặt đẳng thế $V = V_0$ ($a < b$)]),
)

#block(sticky: true)[*c) Mặt có $E$ không đổi*]
Đặt $E = E_0 > 0$ rồi bình phương hai vế biểu thức ở câu a:
$ 4 a^2 (x^2 + y^2) + 4 b^2 z^2 = E_0^2 quad <=> quad (x^2 + y^2)/(E_0\/2a)^2 + z^2/(E_0\/2b)^2 = 1. $
Đây cũng là ellipsoid tròn xoay quanh $O z$, tâm $O$, với bán trục ngang $E_0\/(2a)$ và bán trục dọc $E_0\/(2b)$.

*Nhận xét.* Tỉ số bán trục ngang và dọc là $sqrt(b\/a)$ đối với mặt đẳng thế, nhưng là $b\/a$ đối với mặt $E = "const"$. Do đó hai họ mặt không trùng nhau, trừ khi $a = b$ (cả hai đều là mặt cầu tâm $O$).
  ],
)

// source-id: P1/2.12; pdf: 8
#vp-question(
  [
    Cho hai bản kim loại hình vuông cạnh $3.0 thin "cm"$ đặt song song cách nhau $5.0 thin "mm"$, mang cùng một độ lớn điện tích nhưng trái dấu nhau. Hiệu điện thế giữa hai bản là $25.0 thin "V"$. Hai bản được đặt rất gần nhau nên ta có thể bỏ qua hiệu ứng mép.
    #set enum(numbering: "a)")
    + Mỗi bản có điện tích là bao nhiêu?
    + Cường độ điện trường giữa hai bản là bao nhiêu?
    + Giả sử có một electron bắt đầu di chuyển từ trạng thái nghỉ từ bản âm. Hỏi electron sẽ đạt được tốc độ bao nhiêu khi nó di chuyển đến bản dương.
  ],
  type: "essay",
  num-style: _ => "2.12",
  source: [PDF gốc, trang 8],
  image: fig(ve-de-hai-ban-vuong-2-12),
  image-side: "right",
  sol: [
Đổi đơn vị: cạnh $l = 0.030 thin "m"$, $d = 5.0 times 10^(-3) thin "m"$. Diện tích mỗi bản $S = l^2 = 9.0 times 10^(-4) thin "m"^2$.

Bỏ qua hiệu ứng mép nên điện trường giữa hai bản là đều. Điện trường cần dùng để tính điện tích, nên tìm $E$ trước.

#block(sticky: true)[*Bước chuẩn bị – Liên hệ giữa $E$, $U$ và $Q$.*]
- Điện trường đều, vuông góc với hai bản: $U = E d$.
- Mỗi bản, coi như mặt phẳng rộng tích điện đều $sigma = Q\/S$, gây ra điện trường $sigma\/(2 epsilon_0)$. Giữa hai bản trái dấu, hai điện trường này cùng chiều:
$ E = sigma/(2 epsilon_0) + sigma/(2 epsilon_0) = sigma/epsilon_0 = Q/(epsilon_0 S). $

*a) Điện tích mỗi bản.* Từ $E = U\/d$ và $E = Q\/(epsilon_0 S)$:
$ Q = epsilon_0 S E = (epsilon_0 S U)/d = (8.854 times 10^(-12) times 9.0 times 10^(-4) times 25.0)/(5.0 times 10^(-3)) approx 3.98 times 10^(-11) thin "C". $
Vậy một bản mang $+39.8 thin "pC"$, bản kia mang $-39.8 thin "pC"$.

*b) Cường độ điện trường giữa hai bản.*
$ E = U/d = 25.0/(5.0 times 10^(-3)) = 5.00 times 10^3 thin "V/m", $
hướng từ bản dương sang bản âm.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*c) Tốc độ electron khi tới bản dương.* Lực điện $arrow(F) = -e arrow(E)$ hướng về bản dương nên electron tăng tốc. Electron đi từ bản âm ($V_-$) đến bản dương ($V_+$), công của lực điện là
$ A = (-e)(V_- - V_+) = e U > 0. $
Định lí động năng với $v_0 = 0$ (bỏ qua trọng lực):
$ 1/2 m_e v^2 = e U quad => quad v = sqrt((2 e U)/m_e). $
  ],
  fig(ve-giai-hai-ban-vuong-2-12, caption: [Electron tăng tốc về bản dương]),
)
$ v = sqrt((2 times 1.602 times 10^(-19) times 25.0)/(9.109 times 10^(-31))) approx 2.97 times 10^6 thin "m/s". $
Tốc độ này chỉ khoảng $1%$ tốc độ ánh sáng nên dùng cơ học cổ điển là phù hợp.

*Đáp số:* a) $abs(Q) approx 3.98 times 10^(-11) thin "C"$; b) $E = 5.00 times 10^3 thin "V/m"$; c) $v approx 2.97 times 10^6 thin "m/s"$.
  ],
)
