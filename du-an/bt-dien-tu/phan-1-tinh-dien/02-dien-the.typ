#import "../../../vietphys.typ": *
#import "../hinh/hinh-02-dien-the.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)

// source-id: P1/2.1; pdf: 6
#vp-question(
  [
    Độ chênh lệch điện thế giữa mặt trong và mặt ngoài của màng tế bào là $90 thin "mV"$. Biết mặt trong mang điện âm, mặt ngoài mang điện dương. Tính công thực hiện để đưa một ion $"Na"^+$ từ bên trong ra ngoài màng tế bào.
  ],
  type: "essay",
  num-style: _ => "2.1",
  source: [PDF gốc, trang 6],
  image: fig(ve-de-mang-te-bao-2-1),
  image-side: "right",
  sol: [
Gọi $V_1$, $V_2$ là điện thế của mặt trong và mặt ngoài màng. Mặt ngoài mang điện dương nên có điện thế cao hơn: $V_2 - V_1 = 90 thin "mV" = 0.090 thin "V"$. Ion $"Na"^+$ có điện tích $q = +e = 1.602 times 10^(-19) thin "C"$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Phân tích lực.* Trong màng, $arrow(E)$ hướng từ mặt ngoài (điện thế cao) vào mặt trong (điện thế thấp). Lực điện $arrow(F)_"đ" = e arrow(E)$ cũng hướng vào trong, cản trở ion đi ra. Vì vậy cần có ngoại lực $arrow(F)_"ng"$ hướng ra ngoài.

*Bước 2 – Công của lực điện.*
$ A_"đ" = q(V_1 - V_2) = e(V_1 - V_2) = -1.44 times 10^(-20) thin "J". $

*Bước 3 – Công của ngoại lực.* Giả sử ion được đưa ra chậm (động năng không đổi). Định lí động năng cho $A_"ng" + A_"đ" = 0$, nên
$ A_"ng" = -A_"đ" = e(V_2 - V_1). $
  ],
  fig(ve-giai-mang-te-bao-2-1, caption: [Các lực tác dụng lên ion]),
)

Thay số:
$ A_"ng" = 1.602 times 10^(-19) times 0.090 = 1.44 times 10^(-20) thin "J" = 0.090 thin "eV". $

*Đáp số:* công cần thực hiện là $1.44 times 10^(-20) thin "J"$; công này dương và làm thế năng của ion tăng đúng bấy nhiêu.
  ],
)

// source-id: P1/2.2; pdf: 6
#vp-question(
  [
    Một điện tích điểm $q = +40.0 thin "μC"$ di chuyển từ $A$ đến $B$ cách nhau một khoảng $d = 0.180 thin "m"$ trong một điện trường $arrow(E)$ có cường độ $275 thin "V/m"$ hướng về bên phải như hình.
    #set enum(numbering: "a)")
    + Tính lực điện tác dụng lên điện tích.
    + Tính công thực hiện bởi lực điện tác dụng lên điện tích trong quá trình nó dịch chuyển từ $A$ đến $B$.
    + Tính độ biến thiên thế năng tĩnh điện của điện tích trong quá trình trên.
  ],
  type: "essay",
  num-style: _ => "2.2",
  source: [PDF gốc, trang 6],
  image: fig(ve-de-dien-tich-d-2-2),
  image-side: "right",
  sol: [
Điện trường đều nên lực điện không đổi trên suốt đoạn $A B$, và độ dời $arrow(A B)$ cùng hướng với $arrow(E)$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*a) Lực điện.* $arrow(F) = q arrow(E)$. Vì $q > 0$ nên $arrow(F)$ cùng hướng $arrow(E)$, tức hướng sang phải, có độ lớn
$ F = q E = 40.0 times 10^(-6) times 275 = 1.10 times 10^(-2) thin "N". $

*b) Công của lực điện.* Góc giữa $arrow(F)$ và $arrow(A B)$ bằng $0$:
$ A = F d cos 0 degree = q E d = 1.10 times 10^(-2) times 0.180 = 1.98 times 10^(-3) thin "J". $
  ],
  fig(ve-giai-dien-tich-d-2-2, caption: [Lực điện và hai mặt đẳng thế]),
)

*c) Biến thiên thế năng.* Lực điện là lực thế nên công của nó bằng độ giảm thế năng:
$ Delta W = W_B - W_A = -A = -1.98 times 10^(-3) thin "J". $

*Nhận xét.* $Delta W < 0$: điện tích dương đi theo chiều $arrow(E)$, từ nơi điện thế cao đến nơi điện thế thấp, nên thế năng giảm. Có thể kiểm tra qua hiệu điện thế: $U_(A B) = E d = 49.5 thin "V"$ và $A = q U_(A B) = 1.98 times 10^(-3) thin "J"$.
  ],
)

// source-id: P1/2.3; pdf: 6
#vp-question(
  [
    Một electron chuyển động dọc theo đường sức của một điện trường đều. Cường độ điện trường $E = 100 thin "V/m"$. Vận tốc ban đầu của electron bằng $300 thin "km/s"$. Hỏi electron chuyển động được quãng đường dài bao nhiêu thì vận tốc của nó bằng không? Cho biết khối lượng electron $m = 9.1 times 10^(-31) thin "kg"$.
  ],
  type: "essay",
  num-style: _ => "2.3",
  source: [PDF gốc, trang 6],
  image: fig(ve-de-electron-ham-2-3),
  image-side: "right",
  sol: [
Electron dừng lại được khi lực điện ngược chiều vận tốc. Vì electron mang điện âm, $arrow(F) = -e arrow(E)$ ngược chiều $arrow(E)$, nên electron phải bay _cùng chiều_ đường sức. Trọng lực ($m g approx 8.9 times 10^(-30) thin "N"$) rất nhỏ so với lực điện ($e E approx 1.6 times 10^(-17) thin "N"$) nên bỏ qua.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Cách 1 – Định lí động năng.* Gọi $s$ là quãng đường đi được đến khi dừng:
$ 0 - 1/2 m v_0^2 = A_"đ" = -e E s quad => quad s = (m v_0^2)/(2 e E). $
Với $v_0 = 300 thin "km/s" = 3.00 times 10^5 thin "m/s"$:
$ s = (9.1 times 10^(-31) times (3.00 times 10^5)^2)/(2 times 1.602 times 10^(-19) times 100) approx 2.56 times 10^(-3) thin "m". $
  ],
  fig(ve-giai-electron-ham-2-3, caption: [Electron bị hãm]),
)

*Cách 2 – Động học (kiểm tra).* Gia tốc hãm có độ lớn
$ a = (e E)/m = (1.602 times 10^(-19) times 100)/(9.1 times 10^(-31)) approx 1.76 times 10^13 thin "m/s"^2, $
nên $s = v_0^2 \/ (2 a) approx 2.56 times 10^(-3) thin "m"$, trùng kết quả trên.

*Đáp số:* $s approx 2.56 thin "mm"$. Sau khi dừng, electron bị kéo ngược trở lại. Nếu electron bay ngược chiều đường sức thì nó chuyển động nhanh dần và không dừng.
  ],
)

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

// source-id: P1/2.5; pdf: 7
#vp-question(
  [
    Hai bản kim loại phẳng song song mang điện tích trái dấu đặt cách nhau $2 thin "cm"$. Cường độ điện trường giữa hai bản là $E = 3000 thin "V/m"$. Sát bản mang điện dương, ta đặt một hạt mang điện dương không vận tốc đầu, có khối lượng $m = 4.5 times 10^(-6) thin "g"$ và có điện tích $q = 1.5 times 10^(-2) thin "C"$. Tính
    #set enum(numbering: "a)")
    + Công của lực điện trường khi hạt mang điện chuyển động từ bản dương sang bản âm.
    + Vận tốc của hạt mang điện khi nó đập vào bản âm.
  ],
  type: "essay",
  num-style: _ => "2.5",
  source: [PDF gốc, trang 7],
  image: fig(ve-de-hai-ban-tang-toc-2-5),
  image-side: "right",
  sol: [
Đổi đơn vị: $d = 2 thin "cm" = 0.02 thin "m"$, $m = 4.5 times 10^(-6) thin "g" = 4.5 times 10^(-9) thin "kg"$. Điện trường giữa hai bản là đều, hướng từ bản dương sang bản âm.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*a) Công của lực điện.* Hạt dương chịu lực $arrow(F) = q arrow(E)$ cùng hướng $arrow(E)$, đi từ bản dương sang bản âm nên độ dời cùng hướng với lực:
$ A = q E d = 1.5 times 10^(-2) times 3000 times 0.02 = 0.900 thin "J". $
Cách khác: $U = E d = 60 thin "V"$, $A = q U = 0.900 thin "J"$.

*b) Vận tốc khi tới bản âm.* Định lí động năng, với $v_0 = 0$ và bỏ qua trọng lực ($m g approx 4.4 times 10^(-8) thin "N"$, rất nhỏ so với $q E = 45 thin "N"$):
$ 1/2 m v^2 - 0 = A quad => quad v = sqrt((2 A)/m). $
  ],
  fig(ve-giai-hai-ban-tang-toc-2-5, caption: [Hạt tăng tốc giữa hai bản]),
)

$ v = sqrt((2 times 0.900)/(4.5 times 10^(-9))) = sqrt(4.0 times 10^8) = 2.00 times 10^4 thin "m/s". $

*Đáp số:* $A = 0.900 thin "J"$; $v = 2.00 times 10^4 thin "m/s"$, hướng vuông góc vào bản âm. (Điện tích đề cho rất lớn; ở đây coi hạt là điện tích thử, không làm thay đổi điện trường giữa hai bản.)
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

// source-id: P1/2.7; pdf: 7
#vp-question(
  [
    Xét một vành tròn có bán kính $R$ tích điện đều với mật độ điện dài $lambda$. Xác định điện thế tại một điểm nằm trên trục đi qua tâm và vuông góc với vành tròn, cách tâm vành tròn một khoảng $z$. Xét trường hợp $z >> R$.
  ],
  type: "essay",
  num-style: _ => "2.7",
  source: [PDF gốc, trang 7],
  image: fig(ve-de-vanh-tron-2-7),
  image-side: "right",
  sol: [
*Phương pháp.* Chia vành thành các phần tử nhỏ xem như điện tích điểm, tính điện thế do mỗi phần tử gây ra tại $P$ rồi cộng (tích phân). Điện thế là đại lượng vô hướng nên không cần chiếu. Chọn $V(infinity) = 0$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Phần tử điện tích.* Phần tử cung dài $dif l$ mang điện tích $dif q = lambda dif l$, gây ra tại $P$ điện thế
$ dif V = (k dif q)/r, quad r = sqrt(R^2 + z^2). $

*Bước 2 – Lấy tích phân.* Mọi phần tử của vành đều cách $P$ cùng một khoảng $r$ nên đưa $1\/r$ ra ngoài dấu tích phân:
$ V = k/sqrt(R^2 + z^2) integral.cont dif q = (k lambda dot 2 pi R)/sqrt(R^2 + z^2). $
  ],
  fig(ve-giai-vanh-tron-2-7, caption: [Phần tử $dif q$ cách $P$ khoảng $r$]),
)

Đặt $Q = 2 pi R lambda$ là điện tích toàn phần của vành và $k = 1\/(4 pi epsilon_0)$:
$ V(z) = (2 pi k R lambda)/sqrt(R^2 + z^2) = (lambda R)/(2 epsilon_0 sqrt(R^2 + z^2)) = (k Q)/sqrt(R^2 + z^2). $

*Trường hợp $z >> R$.* Khi đó $sqrt(R^2 + z^2) approx z$ nên
$ V approx (2 pi k R lambda)/z = (k Q)/z. $
Ở rất xa, vành tròn gây ra điện thế như một điện tích điểm $Q$ đặt tại tâm. (Với $z < 0$ thay $z$ bằng $abs(z)$.)
  ],
)

// source-id: P1/2.8; pdf: 7
#vp-question(
  [
    Xét một đĩa tròn nằm trong mặt phẳng $O x y$, đĩa tròn có bán kính $R$ tích điện đều với mật độ điện mặt $sigma$. Xác định điện thế tại một điểm nằm trên trục đi qua tâm vuông góc với đĩa tròn và cách đĩa một khoảng $z$. Xét trường hợp $abs(z) >> R$.
  ],
  type: "essay",
  num-style: _ => "2.8",
  source: [PDF gốc, trang 7],
  image: fig(ve-de-dia-tron-2-8),
  image-side: "right",
  sol: [
*Phương pháp.* Chia đĩa thành các vành tròn mỏng đồng tâm, dùng kết quả của vành tròn (Bài 2.7) rồi lấy tích phân theo bán kính vành. Chọn $V(infinity) = 0$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Vành vi phân.* Vành bán kính $s$, bề rộng $dif s$ có diện tích $dif S = 2 pi s dif s$ và mang điện tích
$ dif q = sigma dif S = 2 pi sigma s dif s. $

*Bước 2 – Điện thế do một vành.* Mọi điểm của vành cách $P$ khoảng $r = sqrt(s^2 + z^2)$:
$ dif V = (k dif q)/sqrt(s^2 + z^2) = 2 pi k sigma (s dif s)/sqrt(s^2 + z^2). $
  ],
  fig(ve-giai-dia-tron-2-8, caption: [Chia đĩa thành các vành mỏng]),
)

*Bước 3 – Lấy tích phân* với $s$ từ $0$ đến $R$. Vì $(dif)/(dif s) sqrt(s^2 + z^2) = s\/sqrt(s^2 + z^2)$ nên
$ V = 2 pi k sigma integral_0^R (s dif s)/sqrt(s^2 + z^2) = 2 pi k sigma [sqrt(s^2 + z^2)]_0^R = 2 pi k sigma (sqrt(R^2 + z^2) - abs(z)). $
Dùng $k = 1\/(4 pi epsilon_0)$:
$ V(z) = sigma/(2 epsilon_0) (sqrt(R^2 + z^2) - abs(z)). $

*Trường hợp $abs(z) >> R$.* Khai triển $sqrt(1 + x) approx 1 + x\/2$ với $x = R^2\/z^2 << 1$:
$ sqrt(R^2 + z^2) = abs(z) sqrt(1 + R^2/z^2) approx abs(z) + R^2/(2 abs(z)) quad => quad V approx (sigma R^2)/(4 epsilon_0 abs(z)) = (k thin pi R^2 sigma)/abs(z) = (k Q)/abs(z), $
với $Q = pi R^2 sigma$ là điện tích của đĩa. Vậy ở rất xa, đĩa giống như một điện tích điểm $Q$.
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

// source-id: P1/2.10; pdf: 8
#vp-question(
  [
    Đồng vị không bền $""^236_92"U"$ có thể xem là một quả cầu tích điện đều có bán kính $R = 7.4 times 10^(-15) thin "m"$. Trong phản ứng phân hạch, một hạt nhân có thể tách thành hai hạt nhân con có điện tích và thể tích bằng một nửa hạt nhân ban đầu.
    #set enum(numbering: "a)")
    + Tìm bán kính của hai hạt nhân con.
    + Trong một mô hình đơn giản của quá trình phân hạch, ngay sau khi phản ứng xảy ra, hai hạt nhân con đều ở trạng thái nghỉ và tiếp xúc nhau như hình vẽ. Hãy tính động năng của mỗi hạt nhân con khi chúng ở rất xa nhau.
    + Trong mô hình trên, kết quả động năng được tính ở câu b) chính là năng lượng được giải phóng bởi phản ứng phân hạch một hạt nhân $""^236"U"$. Hãy tính năng lượng giải phóng bởi phản ứng phân hạch của $10.0 thin "kg"$ $""^236"U"$ và biểu diễn kết quả theo cả hai đơn vị $"J"$ và $"kt TNT"$. Biết khối lượng $""^236"U"$ là $236 thin "u"$, với $1 thin "u" = 1.66 times 10^(-24) thin "g"$ và $1 thin "kt TNT"$ khi nổ có thể giải phóng $4.18 times 10^12 thin "J"$.
  ],
  type: "essay",
  num-style: _ => "2.10",
  source: [PDF gốc, trang 8],
  image: fig(ve-de-phan-hach-u-2-10),
  image-side: "right",
  sol: [
Mỗi hạt nhân con là quả cầu tích điện đều có thể tích bằng một nửa thể tích ban đầu và mang điện tích $92e\/2 = 46e$.

*a) Bán kính hạt nhân con.* Gọi $r$ là bán kính mỗi hạt con:
$ 4/3 pi r^3 = 1/2 dot 4/3 pi R^3 quad => quad r = R/root(3, 2) = (7.4 times 10^(-15))/1.26 approx 5.87 times 10^(-15) thin "m". $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*b) Động năng mỗi hạt.* Bên ngoài một quả cầu tích điện đều, điện trường giống của điện tích điểm đặt tại tâm, nên thế năng tương tác của hai hạt khi tiếp xúc (hai tâm cách nhau $2r$) là
$ W_0 = (k (46e)^2)/(2r). $
Khi ở rất xa, thế năng tương tác bằng $0$. Bảo toàn năng lượng (ban đầu hai hạt nghỉ):
$ K_1 + K_2 = W_0. $
Động lượng toàn phần bằng không và hai hạt có khối lượng bằng nhau nên $v_1 = v_2$, $K_1 = K_2$.
  ],
  fig(ve-giai-phan-hach-u-2-10, caption: [Hai trạng thái của hệ]),
)
$ K_1 = K_2 = W_0/2 = (k(46e)^2)/(4r) = (8.99 times 10^9 times (46 times 1.602 times 10^(-19))^2)/(4 times 5.87 times 10^(-15)) approx 2.08 times 10^(-11) thin "J" approx 130 thin "MeV". $

#block(sticky: true)[*c) Năng lượng giải phóng từ $10.0 thin "kg"$.*]
Khối lượng một hạt nhân là $236 times 1.66 times 10^(-27) = 3.918 times 10^(-25) thin "kg"$ nên số hạt nhân trong $10.0 thin "kg"$ là
$ N = 10.0/(3.918 times 10^(-25)) approx 2.55 times 10^25. $
Mỗi phân hạch giải phóng động năng của _cả hai_ hạt: $W_0 = K_1 + K_2 approx 4.16 times 10^(-11) thin "J"$. Vậy
$ W = N W_0 approx 2.55 times 10^25 times 4.16 times 10^(-11) approx 1.06 times 10^15 thin "J", $
$ W = (1.06 times 10^15)/(4.18 times 10^12) approx 254 thin "kt TNT". $

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Đề câu c) gọi kết quả câu b) là năng lượng của một phân hạch, trong khi câu b) hỏi động năng của _mỗi_ hạt. Năng lượng giải phóng phải là tổng động năng hai hạt, gấp đôi động năng một hạt. Nếu dùng nguyên văn (một hạt) thì được $5.30 times 10^14 thin "J" approx 127 thin "kt TNT"$.])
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

// source-id: P1/2.13; pdf: 9
#vp-question(
  [
    Cho 3 điểm $M$, $N$, $P$ không thẳng hàng ở cách điện tích điểm $q = 1.5 times 10^(-8) thin "C"$ các khoảng cách tương ứng bằng $10 thin "cm"$, $5 thin "cm"$, $15 thin "cm"$.
    #set enum(numbering: "a)")
    + Tính công của lực điện trường thực hiện khi dịch chuyển điện tích $q_0 = 2 times 10^(-10) thin "C"$ trên các đoạn $M N$, $N P$, $P M$ và theo đường kín $M N P M$.
    + Nếu ba điểm đó nằm trên một đường thẳng thì các kết quả câu a) có thay đổi không?
  ],
  type: "essay",
  num-style: _ => "2.13",
  source: [PDF gốc, trang 9],
  image: fig(ve-de-tam-giac-mnp-2-13),
  image-side: "right",
  sol: [
*Phương pháp.* Công của lực điện khi dịch chuyển $q_0$ từ $A$ đến $B$ chỉ phụ thuộc điện thế hai điểm: $A_(A B) = q_0 (V_A - V_B)$. Vì vậy chỉ cần tính điện thế do $q$ gây ra tại ba điểm, với $V = k q\/r$ (mốc ở vô cực).

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện thế tại ba điểm.* Với $k q = 8.99 times 10^9 times 1.5 times 10^(-8) = 134.85 thin "V m"$:
$ V_M = 134.85/0.10 approx 1.35 times 10^3 thin "V", $
$ V_N = 134.85/0.05 approx 2.70 times 10^3 thin "V", $
$ V_P = 134.85/0.15 approx 899 thin "V". $

*Bước 2 – Công trên từng đoạn,* tính theo $A_(A B) = q_0 (V_A - V_B)$:
  ],
  fig(ve-giai-tam-giac-mnp-2-13, caption: [Đường đi và các mặt đẳng thế]),
)
$ A_(M N) = q_0 (V_M - V_N) = 2 times 10^(-10) times (1348.5 - 2697) approx -2.70 times 10^(-7) thin "J", $
$ A_(N P) = q_0 (V_N - V_P) = 2 times 10^(-10) times (2697 - 899) approx 3.60 times 10^(-7) thin "J", $
$ A_(P M) = q_0 (V_P - V_M) = 2 times 10^(-10) times (899 - 1348.5) approx -8.99 times 10^(-8) thin "J". $

*Bước 3 – Công theo đường kín.*
$ A_(M N P M) = A_(M N) + A_(N P) + A_(P M) = q_0 (V_M - V_M) = 0. $
Đây là tính chất của lực thế: công trên đường cong kín bằng không.

*b)* Công chỉ phụ thuộc khoảng cách từ điểm đầu và điểm cuối đến $q$, không phụ thuộc hình dạng đường đi hay vị trí tương đối của ba điểm. Nếu ba điểm thẳng hàng mà các khoảng cách đến $q$ vẫn là $10$, $5$, $15 thin "cm"$ thì các kết quả câu a) _không thay đổi_.
  ],
)

// source-id: P1/2.14; pdf: 9
#vp-question(
  [
    Chọn gốc điện thế tại vô cực.
    #set enum(numbering: "a)")
    + Hãy tính điện thế ở điểm $P$ do điện tích $Q$ gây ra ở cách nó một khoảng $R$.
    + Điện tích $Q$ được trải đều ra trên một cung tròn bán kính $R$ với góc ở tâm là $alpha$. Hãy tính điện thế ở điểm $P$ là tâm của cung tròn đó.
    + Điện tích $Q$ được trải đều ra trên một đường tròn bán kính $R$. Hãy tính điện thế ở $P$ là tâm của đường tròn.
  ],
  type: "essay",
  num-style: _ => "2.14",
  source: [PDF gốc, trang 9],
  image: fig(ve-de-ba-cau-hinh-2-14),
  image-side: "right",
  sol: [
Điện thế tuân theo nguyên lí chồng chất và là đại lượng vô hướng, nên điện thế do một phân bố điện tích gây ra là tổng đại số $V = integral k dif q\/r$.

*a) Điện tích điểm.* Chọn $V(infinity) = 0$, điện thế tại $P$ là
$ V_a = integral_R^infinity E dif r = integral_R^infinity (k Q)/r^2 dif r = (k Q)/R. $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*b) Cung tròn góc ở tâm $alpha$.* Cung dài $R alpha$ ($alpha$ tính bằng radian) nên mật độ điện dài $lambda = Q\/(R alpha)$. Phần tử cung ứng với góc $dif phi$ mang $dif q = lambda R dif phi = (Q\/alpha) dif phi$ và cách $P$ đúng khoảng $R$:
$ V_b = integral_0^alpha k/R dot Q/alpha dif phi = (k Q)/(R alpha) dot alpha = (k Q)/R. $
  ],
  fig(ve-giai-ba-cau-hinh-2-14, caption: [Mọi phần tử $dif q$ đều cách $P$ khoảng $R$]),
)

*c) Cả đường tròn.* Đây là trường hợp b) với $alpha = 2 pi$:
$ V_c = k/R integral.cont dif q = (k Q)/R. $

*Kết luận.* $V_a = V_b = V_c = k Q\/R = Q\/(4 pi epsilon_0 R)$: điện thế tại $P$ chỉ phụ thuộc tổng điện tích và khoảng cách chung $R$, không phụ thuộc góc $alpha$.

*Chú ý.* Cường độ điện trường tại $P$ thì khác nhau vì $arrow(E)$ là vector: trường hợp a) $E = k Q\/R^2$, còn trường hợp c) $E = 0$ do các $dif arrow(E)$ đối xứng triệt tiêu nhau.
  ],
)

// source-id: P1/2.15; pdf: 9
#vp-question(
  [
    Một dây mảnh, dài $l = 10 thin "cm"$ mang điện đều, mật độ điện dài $lambda = 10^(-8) thin "C/m"$.
    #set enum(numbering: "a)")
    + Tìm biểu thức tính điện thế $V(r)$ tại một điểm $M$ nằm trên đường kéo dài của dây, cách trung điểm của dây một đoạn $r$.
    + Dựa vào kết quả câu a), hãy tìm cường độ điện trường $arrow(E)(r)$ tại $M$. Cho $M$ cách tâm sợi dây một khoảng $r = 1.5 l$, hãy tính độ lớn của $E_M$.
    + Tính công $A$ của lực điện trường thực hiện khi dịch chuyển điện tích $q = 3 times 10^(-12) thin "C"$ dọc theo đường thẳng kéo dài của dây từ điểm $M$ đến điểm $N$, cách trung điểm của dây những khoảng $r_M = 1.5 l$ và $r_N = 2.5 l$.
  ],
  type: "essay",
  num-style: _ => "2.15",
  source: [PDF gốc, trang 9],
  image: fig(ve-de-thanh-keo-dai-2-15),
  image-side: "right",
  sol: [
Chọn trục trùng với dây, gốc $O$ tại trung điểm của dây, chiều dương hướng về phía $M$; mốc điện thế ở vô cực. Dây chiếm đoạn $-l\/2 <= x <= l\/2$, điểm $M$ có tọa độ $r > l\/2$.

#block(sticky: true)[*a) Điện thế tại $M$*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1.* Phần tử $dif x$ tại tọa độ $x$ mang điện tích $dif q = lambda dif x$, cách $M$ khoảng $r - x$:
$ dif V = (k lambda dif x)/(r - x). $

*Bước 2.* Lấy tích phân trên toàn dây:
$ V(r) = k lambda integral_(-l\/2)^(l\/2) (dif x)/(r - x) = k lambda [-ln(r - x)]_(-l\/2)^(l\/2) $
$ => V(r) = k lambda ln (r + l\/2)/(r - l\/2) = k lambda ln (2r + l)/(2r - l). $
  ],
  fig(ve-giai-thanh-keo-dai-2-15, caption: [Phần tử $dif q$ và điện trường tại $M$]),
)

#block(sticky: true)[*b) Cường độ điện trường*]
Do đối xứng, $arrow(E)$ nằm dọc theo dây. Từ $E_r = -(dif V)\/(dif r)$:
$ E(r) = -k lambda (1/(r + l\/2) - 1/(r - l\/2)) = k lambda dot l/(r^2 - l^2\/4). $
$E > 0$ nên $arrow(E)$ hướng ra xa dây. Tại $r = 1.5 l$: $r^2 - l^2\/4 = 2.25 l^2 - 0.25 l^2 = 2 l^2$, do đó
$ E_M = (k lambda)/(2 l) = (8.99 times 10^9 times 10^(-8))/(2 times 0.10) approx 450 thin "V/m". $

#block(sticky: true)[*c) Công của lực điện khi đi từ $M$ đến $N$*]
$ V_M = k lambda ln (3l + l)/(3l - l) = k lambda ln 2, quad quad V_N = k lambda ln (5l + l)/(5l - l) = k lambda ln 3/2. $
$ A = q (V_M - V_N) = q k lambda (ln 2 - ln 3/2) = q k lambda ln 4/3 $
$ => A = 3 times 10^(-12) times 8.99 times 10^9 times 10^(-8) times 0.2877 approx 7.76 times 10^(-11) thin "J". $
Công dương vì điện tích dương bị dây (cũng mang điện dương) đẩy ra xa.

*Đáp số:* a) $V = k lambda ln (2r + l)/(2r - l)$; b) $E = (k lambda l)/(r^2 - l^2\/4)$, $E_M approx 450 thin "V/m"$; c) $A approx 7.76 times 10^(-11) thin "J"$.
  ],
)

// source-id: P1/2.16; pdf: 9
#vp-question(
  [
    Một vòng dây có bán kính $a = 4 thin "cm"$, tích điện đều với điện tích $q = 5 times 10^(-8) thin "C"$. Tính điện thế $V$ tại:
    #set enum(numbering: "a)")
    + điểm $M$ trên trục vòng dây, cách tâm một khoảng $h = 3 thin "cm"$.
    + tâm vòng dây.
  ],
  type: "essay",
  num-style: _ => "2.16",
  source: [PDF gốc, trang 9],
  image: fig(ve-de-vong-day-2-16),
  image-side: "right",
  sol: [
Chọn mốc điện thế ở vô cực. Mọi phần tử điện tích $dif q$ của vòng dây đều cách điểm trên trục một khoảng như nhau.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*a) Tại $M$.* Khoảng cách từ mỗi phần tử $dif q$ đến $M$ là
$ r = sqrt(a^2 + h^2) = sqrt(4^2 + 3^2) = 5 thin "cm" = 0.05 thin "m". $
Điện thế tại $M$:
$ V_M = integral.cont (k dif q)/r = (k q)/sqrt(a^2 + h^2) = (8.99 times 10^9 times 5 times 10^(-8))/0.05 = 8.99 times 10^3 thin "V". $
  ],
  fig(ve-giai-vong-day-2-16, caption: [Mọi $dif q$ cách $M$ khoảng $r$]),
)

*b) Tại tâm $O$.* Thay $h = 0$, mọi phần tử cách tâm khoảng $a$:
$ V_O = (k q)/a = (8.99 times 10^9 times 5 times 10^(-8))/0.04 approx 1.12 times 10^4 thin "V". $

*Nhận xét.* Tại tâm, điện trường bằng không do đối xứng nhưng điện thế khác không và lớn nhất trên trục.
  ],
)

// source-id: P1/2.17; pdf: 9
#vp-question(
  [
    Một đĩa nhựa được tích điện với mật độ điện tích mặt đều $sigma$ sau đó ba phần tư của đĩa được cắt bỏ. Với $V = 0$ ở vô cực, hãy tính điện thế do phần tư còn lại gây ra ở điểm $P$ nằm trên trục qua tâm của đĩa ban đầu và cách tâm ban đầu một khoảng $z$.
  ],
  type: "essay",
  num-style: _ => "2.17",
  source: [PDF gốc, trang 9],
  image: fig(ve-de-phan-tu-dia-2-17),
  image-side: "right",
  sol: [
Gọi $R$ là bán kính đĩa ban đầu (đề không cho kí hiệu). Chất điện môi (nhựa) giữ nguyên phân bố điện tích $sigma$ khi cắt bỏ ba phần tư đĩa.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Chọn phần tử.* Chia phần tư đĩa thành các cung tròn mỏng, bán kính $s$, bề rộng $dif s$. Mỗi cung ứng với góc ở tâm $pi\/2$ nên có diện tích
$ dif S = pi/2 s dif s, quad dif q = sigma dif S = (pi sigma)/2 s dif s. $

*Bước 2 – Điện thế do một cung.* Mọi điểm của cung cách $P$ khoảng $r = sqrt(s^2 + z^2)$:
$ dif V = (k dif q)/r = (pi k sigma)/2 dot (s dif s)/sqrt(s^2 + z^2). $
  ],
  fig(ve-giai-phan-tu-dia-2-17, caption: [Cung vi phân bán kính $s$]),
)

*Bước 3 – Lấy tích phân* từ $s = 0$ đến $s = R$:
$ V(z) = (pi k sigma)/2 [sqrt(s^2 + z^2)]_0^R = (pi k sigma)/2 (sqrt(R^2 + z^2) - abs(z)) = sigma/(8 epsilon_0) (sqrt(R^2 + z^2) - abs(z)). $

*Kiểm tra.* Cả đĩa gây ra tại $P$ điện thế $sigma (sqrt(R^2 + z^2) - abs(z)) \/ (2 epsilon_0)$ (Bài 2.8). Bốn phần tư đĩa giống nhau và cách $P$ như nhau nên mỗi phần đóng góp $1\/4$, đúng kết quả trên. Lập luận này dùng được cho điện thế (vô hướng), còn điện trường của riêng phần tư đĩa có cả thành phần vuông góc với trục.
  ],
)

// source-id: P1/2.18; pdf: 10
#vp-question(
  [
    Người ta đặt một hiệu điện thế $U = 450 thin "V"$ giữa hai hình trụ dài đồng trục bằng kim loại mỏng bán kính $r_1 = 3 thin "cm"$ và $r_2 = 10 thin "cm"$. Hãy tính:
    #set enum(numbering: "a)")
    + Điện tích trên một đơn vị dài của hình trụ.
    + Mật độ điện mặt trên mỗi hình trụ.
    + Cường độ điện trường tại một điểm ở gần sát mặt trụ trong, ở trung điểm của khoảng cách giữa hai hình trụ và ở gần sát mặt hình trụ ngoài.
  ],
  type: "essay",
  num-style: _ => "2.18",
  source: [PDF gốc, trang 10],
  image: fig(ve-de-hai-tru-2-18),
  image-side: "right",
  sol: [
Giả sử trụ trong có điện thế cao hơn, mang mật độ điện dài $+lambda$; trụ ngoài mang $-lambda$. Hai trụ dài nên bỏ qua hiệu ứng ở hai đầu; điện trường có phương bán kính và độ lớn chỉ phụ thuộc $r$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường giữa hai trụ.* Chọn mặt Gauss là trụ đồng trục bán kính $r$ ($r_1 < r < r_2$), chiều dài $l$. Thông lượng chỉ qua mặt bên:
$ E dot 2 pi r l = (lambda l)/epsilon_0 quad => quad E = lambda/(2 pi epsilon_0 r). $

*Bước 2 – Hiệu điện thế giữa hai trụ.*
$ U = integral_(r_1)^(r_2) E dif r = lambda/(2 pi epsilon_0) integral_(r_1)^(r_2) (dif r)/r = lambda/(2 pi epsilon_0) ln r_2/r_1. $
  ],
  fig(ve-giai-hai-tru-2-18, caption: [Điện trường giữa hai trụ]),
)

*a) Điện tích trên một đơn vị dài.* Với $ln(r_2\/r_1) = ln(10\/3) approx 1.204$:
$ lambda = (2 pi epsilon_0 U)/ln(r_2\/r_1) = (2 pi times 8.854 times 10^(-12) times 450)/1.204 approx 2.08 times 10^(-8) thin "C/m". $
Trụ trong mang $+2.08 times 10^(-8) thin "C/m"$, trụ ngoài mang $-2.08 times 10^(-8) thin "C/m"$.

*b) Mật độ điện mặt.* Điện tích $lambda l$ trải đều trên diện tích $2 pi r l$ nên $sigma = lambda\/(2 pi r)$:
$ sigma_1 = lambda/(2 pi r_1) = (2.08 times 10^(-8))/(2 pi times 0.03) approx 1.10 times 10^(-7) thin "C/m"^2, $
$ sigma_2 = -lambda/(2 pi r_2) = -(2.08 times 10^(-8))/(2 pi times 0.10) approx -3.31 times 10^(-8) thin "C/m"^2. $

*c) Cường độ điện trường.* Thay $lambda$ vào biểu thức ở bước 1:
$ E(r) = U/(r ln(r_2\/r_1)) = 450/(1.204 thin r) approx 373.8/r quad ("V/m", r "tính bằng m"). $
- Sát trụ trong, $r = 3 thin "cm"$: $E = 373.8\/0.03 approx 1.25 times 10^4 thin "V/m"$.
- Trung điểm, $r = (3 + 10)\/2 = 6.5 thin "cm"$: $E = 373.8\/0.065 approx 5.75 times 10^3 thin "V/m"$.
- Sát trụ ngoài, $r = 10 thin "cm"$: $E = 373.8\/0.10 approx 3.74 times 10^3 thin "V/m"$.

*Kiểm tra:* sát mặt vật dẫn phải có $E = abs(sigma)\/epsilon_0$: $sigma_1\/epsilon_0 = 1.25 times 10^4 thin "V/m"$ và $abs(sigma_2)\/epsilon_0 = 3.74 times 10^3 thin "V/m"$, đúng với kết quả trên.
  ],
)

// source-id: P1/2.19; pdf: 10
#vp-question(
  [
    Máy đếm Geiger có thể phát hiện bức xạ như là các hạt alpha bằng cách vận dụng hiệu ứng ion hóa không khí trong quá trình dịch chuyển của chúng. Một sợi dây điện mỏng nằm trên trục của một ống kim loại hình trụ rỗng và được cách điện với ống trụ (hình). Đặt một hiệu điện thế lớn vào giữa sợi dây và vỏ ngoài hình trụ, sợi dây có điện thế lớn hơn, gây ra một điện trường mạnh hướng theo phương bán kính và đi ra ngoài. Khi bức xạ ion hóa đi vào thiết bị, nó sẽ ion hóa một vài phân tử khí. Các electron tự do sinh ra sẽ được gia tốc bởi điện trường và di chuyển về hướng sợi dây, trên đường di chuyển, chúng sẽ ion hóa nhiều phân tử khí khác, tạo thành các xung điện được đo và chuyển thành tiếng “click” bởi một mạch điện thích hợp. Giả sử bán kính của sợi dây điện là $145 thin "μm"$ và bán kính của trụ rỗng là $1.80 thin "cm"$. Hiệu điện thế đặt vào là bao nhiêu nếu điện trường tại một điểm cách trục sợi dây $1.20 thin "cm"$ có độ lớn là $2.00 times 10^4 thin "V/m"$? (Giả sử ống trụ và sợi dây rất dài so với bán kính của chúng).
  ],
  type: "essay",
  num-style: _ => "2.19",
  source: [PDF gốc, trang 10],
  image: fig(ve-de-geiger-2-19),
  image-side: "right",
  sol: [
Gọi $a = 145 thin "μm" = 1.45 times 10^(-4) thin "m"$ là bán kính dây, $b = 1.80 times 10^(-2) thin "m"$ là bán kính trụ, $r_0 = 1.20 times 10^(-2) thin "m"$ là vị trí đã biết $E_0 = 2.00 times 10^4 thin "V/m"$. Gọi $lambda$ là mật độ điện dài của dây.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường.* Dây rất dài nên $arrow(E)$ có phương bán kính. Chọn mặt Gauss là trụ đồng trục bán kính $r$ ($a < r < b$), dài $l$:
$ E dot 2 pi r l = (lambda l)/epsilon_0 quad => quad E(r) = lambda/(2 pi epsilon_0 r). $
Vậy tích $E r = lambda\/(2 pi epsilon_0)$ không đổi và bằng $E_0 r_0$. Không cần tính $lambda$:
$ E(r) = (E_0 r_0)/r. $
  ],
  fig(ve-giai-mat-cat-2-19, caption: [Mặt cắt ngang ống đếm]),
)

*Bước 2 – Hiệu điện thế giữa dây và vỏ.*
$ U = V_"dây" - V_"vỏ" = integral_a^b E dif r = E_0 r_0 integral_a^b (dif r)/r = E_0 r_0 ln b/a. $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 3 – Thay số.* $E_0 r_0 = 2.00 times 10^4 times 0.0120 = 240 thin "V"$ và
$ ln b/a = ln (1.80 times 10^(-2))/(1.45 times 10^(-4)) = ln 124.1 approx 4.82. $
$ U = 240 times 4.82 approx 1.16 times 10^3 thin "V". $

*Đáp số:* $U approx 1.16 thin "kV"$, dây có điện thế cao hơn.

*Nhận xét.* Sát dây, $E(a) = 240\/(1.45 times 10^(-4)) approx 1.66 times 10^6 thin "V/m"$, rất mạnh, nên electron được gia tốc đủ để ion hóa các phân tử khí khác.
  ],
  fig(ve-giai-geiger-2-19, caption: [Đồ thị $E(r)$]),
)
  ],
)

// source-id: P1/2.20; pdf: 10
#vp-question(
  [
    Hai vỏ cầu kim loại đồng tâm có bán kính trong $R_1 = 3.00 thin "cm"$ và bán kính ngoài $R_2 = 5.00 thin "cm"$. Biết ở mặt cầu bên trong mang điện tích $q_1 = +6.00 thin "nC"$ phân bố đều trên mặt cầu và ở mặt cầu bên ngoài là $q_2 = -9.00 thin "nC"$. Chọn gốc thế năng ở vô cùng.
    #set enum(numbering: "a)")
    + Tính điện thế tại điểm cách tâm của 2 vỏ cầu một đoạn $r = 0$, $r = 4.00 thin "cm"$, $r = 6.00 thin "cm"$.
    + Tính độ lớn độ chênh lệch điện thế trên bề mặt của hai vỏ cầu. Cho biết tại vỏ cầu nào có điện thế lớn hơn?
  ],
  type: "essay",
  num-style: _ => "2.20",
  source: [PDF gốc, trang 10],
  image: fig(ve-de-hai-vo-cau-2-20),
  image-side: "right",
  sol: [
*Cơ sở.* Một vỏ cầu mỏng bán kính $R$, tích điện đều $q$, gây ra điện thế (mốc ở vô cực): $V = k q\/r$ ở bên ngoài ($r >= R$) và $V = k q\/R$ không đổi ở bên trong ($r <= R$), vì bên trong vỏ $E = 0$. Điện thế của hệ là tổng điện thế do hai vỏ gây ra.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
#block(sticky: true)[*Biểu thức điện thế trong ba miền*]
- Miền (1), $r <= R_1$, nằm trong cả hai vỏ:
$ V = (k q_1)/R_1 + (k q_2)/R_2. $
- Miền (2), $R_1 <= r <= R_2$, ngoài vỏ trong, trong vỏ ngoài:
$ V = (k q_1)/r + (k q_2)/R_2. $
- Miền (3), $r >= R_2$, nằm ngoài cả hai vỏ:
$ V = (k(q_1 + q_2))/r. $
  ],
  fig(ve-giai-vung-2-20, caption: [Ba miền; $O M = 4 thin "cm"$, $O N = 6 thin "cm"$]),
)

Tính trước các số hạng không đổi:
$ (k q_1)/R_1 = (8.99 times 10^9 times 6.00 times 10^(-9))/0.03 = 1798 thin "V", quad (k q_2)/R_2 = -(8.99 times 10^9 times 9.00 times 10^(-9))/0.05 = -1618.2 thin "V". $

#block(sticky: true)[*a) Điện thế tại ba điểm*]
Điểm $r = 0$ thuộc miền (1), $r = 4.00 thin "cm"$ thuộc miền (2), $r = 6.00 thin "cm"$ thuộc miền (3):
$ V_O = 1798 - 1618.2 approx 180 thin "V", $
$ V_M = (8.99 times 10^9 times 6.00 times 10^(-9))/0.04 - 1618.2 = 1348.5 - 1618.2 approx -270 thin "V", $
$ V_N = -(8.99 times 10^9 times 3.00 times 10^(-9))/0.06 approx -450 thin "V". $

#block(sticky: true)[*b) Độ chênh lệch điện thế giữa hai vỏ*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
$ V(R_1) = 1798 - 1618.2 = 179.8 thin "V", $
$ V(R_2) = (k(q_1 + q_2))/R_2 = -539.4 thin "V", $
$ V(R_1) - V(R_2) = k q_1 (1/R_1 - 1/R_2) = 719.2 thin "V". $
Vậy độ chênh lệch điện thế là $719 thin "V"$ và _vỏ trong_ có điện thế lớn hơn. Hiệu này chỉ phụ thuộc $q_1$, vì trong khe điện trường chỉ do $q_1$ gây ra.

_Kiểm tra:_ đồ thị $V(r)$ liên tục tại $R_1$ và $R_2$, tiến về $0$ khi $r -> infinity$.
  ],
  fig(ve-giai-hai-vo-cau-2-20, caption: [Đồ thị $V(r)$]),
)
  ],
)

// source-id: P1/2.21; pdf: 10
#vp-question(
  [
    Hai quả cầu bằng kim loại có kích thước khác nhau được tích điện sao cho điện thế có giá trị như nhau tại bề mặt mỗi quả cầu. Cho $Q_A, E_A$ và $Q_B, E_B$ lần lượt là điện tích và cường độ điện trường tại bề mặt của hai quả cầu. Biết rằng bán kính của quả cầu $A$ gấp ba lần bán kính của quả cầu $B$. Hãy tính:
    #set enum(numbering: "a)")
    + Tỉ số $Q_B\/Q_A$.
    + Tỉ số $E_B\/E_A$.
  ],
  type: "essay",
  num-style: _ => "2.21",
  source: [PDF gốc, trang 10],
  image: fig(ve-de-hai-qua-cau-2-21),
  image-side: "right",
  sol: [
Coi hai quả cầu đặt đủ xa nhau để mỗi quả là một vật dẫn cô lập, điện tích phân bố đều trên mặt. Khi đó tại bề mặt quả cầu bán kính $R$, điện tích $Q$:
$ V = (k Q)/R, quad quad E = (k Q)/R^2 = V/R. $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*a) Tỉ số điện tích.* Từ $V_A = V_B$:
$ (k Q_A)/R_A = (k Q_B)/R_B quad => quad Q_B/Q_A = R_B/R_A = 1/3. $

*b) Tỉ số cường độ điện trường.* Vì $E = V\/R$ và $V_A = V_B$:
$ E_B/E_A = (V_B\/R_B)/(V_A\/R_A) = R_A/R_B = 3. $
  ],
  fig(ve-giai-hai-qua-cau-2-21, caption: [Điện trường ở mặt hai quả cầu]),
)

*Đáp số:* $Q_B\/Q_A = 1\/3$; $E_B\/E_A = 3$.

*Nhận xét.* Quả cầu nhỏ mang ít điện tích hơn nhưng điện trường ở bề mặt lại mạnh hơn. Đó là lí do điện trường tập trung mạnh ở chỗ nhọn (bán kính cong nhỏ) của vật dẫn. Nếu hai quả cầu đặt gần nhau thì điện tích phân bố không đều do hưởng ứng và các tỉ số trên không còn đúng.
  ],
)

// source-id: P1/2.22; pdf: 11
#vp-question(
  [
    Trong hệ tọa độ cầu, cho phân bố điện tích
    $ rho(r) = cases(rho_0 (1 - r/R) & "khi" r <= R, 0 & "khi" r >= R) $
    với $rho_0 = 3 Q\/(pi R^3)$ là hằng số dương.
    #set enum(numbering: "a)")
    + Tìm biểu thức $arrow(E)$ do phân bố điện tích trên gây ra trong các vùng $r <= R$ và $r >= R$.
    + Chứng minh rằng khi $r >= R$, điện thế của phân bố điện tích đó giống như điện thế của một điện tích điểm $Q$ gây ra. Lấy $V(infinity) = 0$.
    + Xác định biểu thức điện thế trong vùng $r <= R$.
  ],
  type: "essay",
  num-style: _ => "2.22",
  source: [PDF gốc, trang 11],
  image: fig(ve-de-qua-cau-bien-thien-2-22),
  image-side: "right",
  sol: [
Phân bố có đối xứng cầu nên $arrow(E) = E(r) arrow(e)_r$ ($arrow(e)_r$ là vector đơn vị hướng ra theo bán kính). Chọn mặt Gauss là mặt cầu tâm $O$ bán kính $r$: $E dot 4 pi r^2 = q_"trong"\/epsilon_0$.

#block(sticky: true)[*a) Cường độ điện trường*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện tích trong mặt cầu bán kính $r <= R$.* Chia thành các lớp cầu mỏng bán kính $s$, dày $dif s$, thể tích $4 pi s^2 dif s$:
$ q(r) = integral_0^r rho_0 (1 - s/R) 4 pi s^2 dif s = 4 pi rho_0 (r^3/3 - r^4/(4R)). $
Khi $r = R$: $q(R) = 4 pi rho_0 dot R^3\/12 = pi rho_0 R^3\/3 = Q$. Vậy $Q$ chính là tổng điện tích.

*Bước 2 – Miền $r <= R$.*
$ E = q(r)/(4 pi epsilon_0 r^2) = rho_0/epsilon_0 (r/3 - r^2/(4R)). $
  ],
  fig(ve-giai-gauss-2-22, caption: [Mặt Gauss trong và ngoài]),
)
Thay $rho_0 = 3Q\/(pi R^3)$ và $1\/epsilon_0 = 4 pi k$:
$ arrow(E) = (k Q)/R^4 (4 R r - 3 r^2) thin arrow(e)_r quad (r <= R). quad quad (1) $

*Bước 3 – Miền $r >= R$.* Mặt Gauss bao trọn điện tích $Q$:
$ arrow(E) = (k Q)/r^2 thin arrow(e)_r quad (r >= R). quad quad (2) $
Tại $r = R$ cả (1) và (2) đều cho $E = k Q\/R^2$ nên $arrow(E)$ liên tục.

#block(sticky: true)[*b) Điện thế khi $r >= R$*]
Lấy $V(infinity) = 0$, tích phân điện trường (2) từ điểm xét ra vô cực:
$ V(r) = integral_r^infinity E dif s = integral_r^infinity (k Q)/s^2 dif s = (k Q)/r. $
Đây đúng là điện thế của điện tích điểm $Q$ đặt tại tâm (điều phải chứng minh).

#block(sticky: true)[*c) Điện thế khi $r <= R$*]
Đường đi từ điểm xét ra vô cực gồm hai đoạn: từ $r$ đến $R$ dùng (1), từ $R$ ra vô cực dùng kết quả câu b, $V(R) = k Q\/R$:
$ V(r) &= V(R) + integral_r^R (k Q)/R^4 (4 R s - 3 s^2) dif s = (k Q)/R + (k Q)/R^4 [2 R s^2 - s^3]_r^R \
  &= (k Q)/R + (k Q)/R^4 (2 R^3 - R^3 - 2 R r^2 + r^3) $
$ => V(r) = (k Q)/R [2 - 2 (r/R)^2 + (r/R)^3] quad (r <= R). $

#align(center, grid(
  columns: (auto, auto),
  column-gutter: 18pt,
  align: center + bottom,
  fig(ve-giai-do-thi-E-2-22, caption: [Đồ thị $E(r)$]),
  fig(ve-giai-do-thi-V-2-22, caption: [Đồ thị $V(r)$]),
))

*Kiểm tra.* Tại $r = R$: $V = k Q\/R$, liên tục. Tại tâm: $V(0) = 2 k Q\/R$. Đạo hàm $-dif V\/dif r = k Q (4 R r - 3 r^2)\/R^4$, trùng với (1).
  ],
)
