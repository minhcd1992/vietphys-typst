// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-4-cam-ung/bai-tap.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
#import "../hinh/hinh-p4-cam-ung.typ": *
Trong các bài định tính, dùng định luật Faraday–Lenz: $cal(E)=-(dif Phi)/(dif t)$ (một vòng), $cal(E)=-N (dif Phi)/(dif t)$ (cuộn $N$ vòng). Từ trường cảm ứng chống lại *sự biến thiên* từ thông. Nhìn vào một mặt vòng dây: dòng ngược chiều kim đồng hồ làm mặt đó thành cực Bắc, dòng cùng chiều kim đồng hồ làm mặt đó thành cực Nam.

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P4/4.1; pdf: 26
#vp-question(
  [
Xác định hướng của dòng điện qua điện trở trong hình vẽ:
  ],
  type: "essay",
  num-style: _ => "4.1",
  source: [PDF gốc, trang 26],
  listEs: (
    [Ngay tại thời điểm đóng khóa $S$.],
    [Sau khi đóng khóa một vài phút.],
    [Ngay tại thời điểm mở khóa $S$.],
  ),
  image: figure(ve("hai-ong-day"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
*Phân tích hình vẽ.* Ống dây bên trái (cuộn sơ cấp) nối với pin qua khóa $S$; ống dây bên phải (cuộn thứ cấp) nối kín với điện trở $R$. Hai ống đặt đồng trục và quấn cùng chiều: đi dọc theo dây từ đầu trái sang đầu phải của mỗi ống thì dây vòng _lên_ ở mặt trước (phía người nhìn) và vòng _xuống_ ở mặt sau.

#block(sticky: true)[*Bước 1 – Chiều dòng điện và từ trường của cuộn sơ cấp khi $S$ đóng.*]
- Cực dương của pin ở bên phải, nên dòng $I_1$ đi lên theo dây nối bên phải, vào ống ở đầu phải, chạy qua các vòng dây về đầu trái rồi qua khóa $S$ trở về cực âm.
- Dòng điện chạy dọc ống từ phải sang trái nên ở mặt trước của các vòng dây, dòng điện đi _xuống_.
- Áp dụng quy tắc nắm tay phải (bốn ngón tay khum theo chiều dòng điện trong các vòng dây, ngón cái choãi ra chỉ chiều đường sức trong lòng ống): từ trường $arrow(B)_1$ trong lòng ống sơ cấp hướng từ _trái sang phải_. Các đường sức đi ra ở đầu phải của ống sơ cấp và xuyên qua ống thứ cấp cũng theo chiều từ trái sang phải.

*Bước 2 – Định luật Lenz.* Dòng điện cảm ứng trong cuộn thứ cấp có chiều sao cho từ trường $arrow(B)_c$ do nó sinh ra chống lại sự _biến thiên_ của từ thông qua cuộn thứ cấp.

#block(sticky: true)[*a) Ngay tại thời điểm đóng khóa $S$*]

#align(center, figure(ve("hai-ong-day-dong"), caption: [Ngay sau khi đóng $S$: $arrow(B)_1$ tăng, $arrow(B)_c$ ngược chiều $arrow(B)_1$], kind: image, numbering: none, supplement: none))

- Dòng $I_1$ tăng từ $0$ nên $B_1$ tăng: từ thông qua cuộn thứ cấp (theo chiều từ trái sang phải) _tăng_.
- Theo định luật Lenz, $arrow(B)_c$ phải ngược chiều $arrow(B)_1$, tức hướng từ _phải sang trái_.
- Theo quy tắc nắm tay phải, để $arrow(B)_c$ hướng sang trái thì dòng điện ở mặt trước các vòng dây thứ cấp phải đi _lên_ (ngược với cuộn sơ cấp).
- Với chiều quấn đã nêu, dòng đi lên ở mặt trước nghĩa là dòng chạy dọc ống thứ cấp từ đầu trái sang đầu phải; nó ra khỏi ống ở đầu phải, đi xuống theo dây nối bên phải, qua điện trở rồi trở về ống theo dây nối bên trái.

*Kết luận:* dòng điện qua điện trở $R$ có chiều từ *phải sang trái*.

#block(sticky: true)[*b) Sau khi đóng khóa một vài phút*]

Dòng $I_1$ đã đạt giá trị ổn định nên $B_1$ không đổi, từ thông qua cuộn thứ cấp không đổi:
$ (dif Phi) / (dif t) = 0 quad => quad cal(E)_c = 0. $
*Kết luận:* không có dòng điện qua điện trở $R$.

#block(sticky: true)[*c) Ngay tại thời điểm mở khóa $S$*]

#align(center, figure(ve("hai-ong-day-mo"), caption: [Ngay sau khi mở $S$: $arrow(B)_1$ giảm, $arrow(B)_c$ cùng chiều $arrow(B)_1$], kind: image, numbering: none, supplement: none))

- Dòng $I_1$ giảm về $0$ nên $B_1$ giảm: từ thông qua cuộn thứ cấp (theo chiều từ trái sang phải) _giảm_.
- Theo định luật Lenz, $arrow(B)_c$ phải cùng chiều $arrow(B)_1$, tức hướng từ _trái sang phải_, để bù lại phần từ thông bị giảm.
- Khi đó dòng điện ở mặt trước các vòng dây thứ cấp đi _xuống_ (giống cuộn sơ cấp), tức dòng chạy dọc ống thứ cấp từ đầu phải sang đầu trái; nó ra khỏi ống ở đầu trái, đi xuống theo dây nối bên trái, qua điện trở rồi trở về ống theo dây nối bên phải.

*Kết luận:* dòng điện qua điện trở $R$ có chiều từ *trái sang phải*.

*Đáp số:* a) từ phải sang trái; b) không có dòng điện; c) từ trái sang phải.

*Ghi chú.* Dòng điện cảm ứng chỉ tồn tại trong khoảng thời gian ngắn khi từ thông đang biến thiên. Chiều tìm được ở câu a và câu c ứng với chiều quấn dây và cực của pin trên hình; nếu đảo một trong hai yếu tố đó thì hai chiều này đổi cho nhau.
  ],
)

// source-id: P4/4.6; pdf: 27
#vp-question(
  [
Một khung hình vuông làm bằng dây đồng tiết diện $S_0 = 1 thin "mm"^2$ được đặt trong một từ trường có cảm ứng từ biến đổi theo định luật $B = B_0 sin omega t$, trong đó $B_0 = 0.01 thin "T"$, $omega = 2 pi \/ T$, $T = 0.02 thin "s"$. Diện tích của khung $S = 25 thin "cm"^2$. Mặt phẳng của khung vuông góc với đường sức từ trường. Tìm sự phụ thuộc vào thời gian và độ lớn cực đại của các đại lượng sau:
  ],
  type: "essay",
  num-style: _ => "4.6",
  source: [PDF gốc, trang 27],
  listEs: (
    [Từ thông gửi qua khung.],
    [Suất điện động cảm ứng xuất hiện trong khung.],
    [Cường độ dòng điện chạy trong khung.],
  ),
  image: fig(ve-de-khung-4-6),
  image-side: "right",
  sol: [
*Đổi đơn vị.* $S = 25 thin "cm"^2 = 2.5 times 10^(-3) thin "m"^2$; $S_0 = 1 thin "mm"^2 = 10^(-6) thin "m"^2$; $omega = 2 pi \/ T = 2 pi \/ 0.02 = 100 pi thin "rad/s" approx 314 thin "rad/s"$.

*a) Từ thông gửi qua khung.* Chọn vector pháp tuyến $arrow(n)$ của khung cùng chiều với $arrow(B)$ khi $B > 0$. Mặt phẳng khung vuông góc với đường sức nên góc giữa $arrow(n)$ và $arrow(B)$ bằng $0$:
$ Phi(t) = B S cos 0 = B_0 S sin omega t. $
Thay số: $B_0 S = 0.01 times 2.5 times 10^(-3) = 2.5 times 10^(-5) thin "Wb"$, nên
$ Phi(t) = 2.5 times 10^(-5) sin(100 pi t) thin ("Wb"), quad Phi_max = B_0 S = 2.5 times 10^(-5) thin "Wb". $

*b) Suất điện động cảm ứng.* Theo định luật Faraday:
$ cal(E)(t) = -(dif Phi) / (dif t) = -B_0 S omega cos omega t. $
Biên độ: $cal(E)_max = B_0 S omega = 2.5 times 10^(-5) times 100 pi approx 7.85 times 10^(-3) thin "V"$, nên
$ cal(E)(t) = -7.85 times 10^(-3) cos(100 pi t) thin ("V"), quad cal(E)_max approx 7.85 thin "mV". $
Có thể viết $cal(E)(t) = cal(E)_max sin(omega t - pi \/ 2)$: suất điện động biến thiên điều hòa cùng tần số nhưng trễ pha $pi \/ 2$ so với từ thông. Khi từ thông cực đại thì suất điện động bằng không và ngược lại.

#align(center, fig(ve-giai-do-thi-4-6, caption: [Đồ thị $Phi(t)$ và $cal(E)(t)$ trong một chu kì (mỗi đường vẽ theo biên độ riêng)]))

#block(sticky: true)[*c) Cường độ dòng điện trong khung.*]

_Bước 1 – Điện trở của khung._ Khung vuông có cạnh $a = sqrt(S) = sqrt(25 thin "cm"^2) = 5 thin "cm"$, chiều dài dây $l = 4 a = 20 thin "cm" = 0.20 thin "m"$. Đề không cho điện trở suất của đồng; lấy giá trị ở nhiệt độ phòng $rho_"Cu" = 1.7 times 10^(-8) thin "Ω m"$:
$ R = rho_"Cu" l / S_0 = 1.7 times 10^(-8) times 0.20 / 10^(-6) = 3.4 times 10^(-3) thin "Ω". $

_Bước 2 – Định luật Ohm cho mạch kín_ (bỏ qua độ tự cảm của khung):
$ I(t) = (cal(E)(t)) / R = -(B_0 S omega) / R cos omega t = -2.31 cos(100 pi t) thin ("A"), $
$ I_max = cal(E)_max / R = (7.85 times 10^(-3)) / (3.4 times 10^(-3)) approx 2.31 thin "A". $
Dòng điện cùng pha với suất điện động. Dấu của $cal(E)$ và $I$ được tính theo chiều dương liên hệ với $arrow(n)$ bằng quy tắc nắm tay phải.

*Đáp số:* $Phi_max = 2.5 times 10^(-5) thin "Wb"$; $cal(E)_max approx 7.85 times 10^(-3) thin "V"$; $I_max approx 2.31 thin "A"$ (với $rho_"Cu" = 1.7 times 10^(-8) thin "Ω m"$).

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Giá trị dòng điện phụ thuộc điện trở suất được chọn; nếu dùng giá trị khác thì tính lại $R$ và $I_max = B_0 S omega \/ R$. Nếu kể đến độ tự cảm $L$ của khung thì biên độ dòng điện là $B_0 S omega \/ sqrt(R^2 + (omega L)^2)$ và dòng trễ pha so với suất điện động một góc $arctan(omega L \/ R)$; đề không cho $L$.])
  ],
)

// source-id: P4/4.8; pdf: 28
#vp-question(
  [
Một cuộn dây dẫn gồm $N = 100$ vòng được quay trong từ trường đều với tốc độ góc không đổi là $5$ vòng/giây. Biết độ lớn cảm ứng từ $B = 0.1 thin "T"$ và tiết diện ngang của ống dây $S = 100 thin "cm"^2$. Trục quay vuông góc với trục của ống dây và vuông góc với đường sức từ trường. Tìm biểu thức suất điện động xuất hiện trong cuộn dây và độ lớn cực đại của nó.
  ],
  type: "essay",
  num-style: _ => "4.8",
  source: [PDF gốc, trang 28],
  sol: [
*Bước 1 – Đổi đơn vị.* Tốc độ quay $n = 5$ vòng/giây là tần số quay, ứng với tốc độ góc
$ omega = 2 pi n = 2 pi times 5 = 10 pi thin "rad/s" approx 31.4 thin "rad/s"; quad S = 100 thin "cm"^2 = 10^(-2) thin "m"^2. $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 2 – Từ thông qua cuộn dây.* Gọi $alpha$ là góc giữa vector pháp tuyến $arrow(n)$ của mặt cuộn dây (dọc theo trục cuộn dây) và $arrow(B)$. Vì trục quay vuông góc với cả trục cuộn dây và đường sức nên khi cuộn dây quay đều, $alpha$ thay đổi đều theo thời gian:
$ alpha = omega t + phi_0, $
với $phi_0$ là góc giữa $arrow(n)$ và $arrow(B)$ lúc $t = 0$. Từ thông qua $N$ vòng dây:
$ Phi(t) = N B S cos alpha = N B S cos(omega t + phi_0). $

#block(sticky: true)[*Bước 3 – Định luật Faraday.*]
$ cal(E)(t) = -(dif Phi) / (dif t) = N B S omega sin(omega t + phi_0). $
  ],
  fig(ve-giai-cuon-quay-4-8, caption: [Cuộn dây nhìn dọc theo trục quay]),
)

#block(sticky: true)[*Bước 4 – Giá trị cực đại.*]
$ cal(E)_max = N B S omega = 100 times 0.1 times 10^(-2) times 10 pi = pi approx 3.14 thin "V". $

#block(sticky: true)[*Bước 5 – Biểu thức suất điện động.*]
$ cal(E)(t) = 3.14 sin(10 pi t + phi_0) thin ("V"). $
Nếu chọn gốc thời gian lúc $arrow(n)$ cùng chiều $arrow(B)$ (mặt phẳng các vòng dây vuông góc với đường sức) thì $phi_0 = 0$ và $cal(E)(t) = 3.14 sin(10 pi t) thin ("V")$.

#align(center, fig(ve-giai-do-thi-4-8, caption: [Đồ thị $cal(E)(t)$ với $phi_0 = 0$; chu kì $0.2 thin "s"$]))

*Nhận xét.* Suất điện động biến thiên điều hòa với tần số $5 thin "Hz"$ (chu kì $0.2 thin "s"$). Nó đạt cực đại khi mặt phẳng các vòng dây song song với đường sức ($alpha = 90 degree$, từ thông bằng không nhưng biến thiên nhanh nhất) và bằng không khi mặt phẳng các vòng dây vuông góc với đường sức.

*Đáp số:* $cal(E)(t) = 3.14 sin(10 pi t + phi_0) thin ("V")$; $cal(E)_max = pi approx 3.14 thin "V"$.

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Đề ghi “tốc độ góc $omega = 5$ vòng/giây”; đây là tần số quay nên phải đổi thành $omega = 10 pi thin "rad/s"$, không dùng $omega = 5 thin "rad/s"$. Đề không cho vị trí ban đầu của cuộn dây nên pha ban đầu $phi_0$ được để ở dạng tổng quát.])
  ],
)

// source-id: P4/4.9; pdf: 28
#vp-question(
  [
Cho mạch như hình vẽ, $R = 0.30 thin "Ω"$. Khóa $S$ được đóng tại thời điểm $t = 0$. Hằng số thời gian của mạch là $0.25 thin "s"$, và cường độ dòng điện cực đại qua mạch là $8.0 thin "A"$.
  ],
  type: "essay",
  num-style: _ => "4.9",
  source: [PDF gốc, trang 28],
  listEs: (
    [Tìm suất điện động của pin.],
    [Tính độ tự cảm của cuộn dây.],
    [Tính cường độ dòng điện chạy trong mạch, điện áp trên điện trở và cuộn cảm sau một khoảng thời gian bằng một hằng số thời gian.],
  ),
  image: fig(ve-de-mach-rl-4-9),
  image-side: "right",
  sol: [
Coi pin là nguồn lí tưởng (điện trở trong không đáng kể) và cuộn dây là cuộn cảm thuần.

#block(sticky: true)[*Bước chuẩn bị – Quy luật tăng của dòng điện trong mạch $R L$.*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Sau khi đóng khóa, dòng điện tăng nên trong cuộn dây xuất hiện suất điện động tự cảm $cal(E)_"tc" = -L (dif I) / (dif t)$ chống lại sự tăng đó. Định luật Kirchhoff cho mạch kín:
$ cal(E) - L (dif I) / (dif t) = R I. quad quad (1) $
Tách biến và lấy tích phân với điều kiện đầu $I(0) = 0$:
$ (dif I) / (cal(E) \/ R - I) = R / L dif t quad => quad ln (cal(E) \/ R - I) / (cal(E) \/ R) = -R / L t $
$ => I(t) = cal(E) / R (1 - e^(-t \/ tau)), quad tau = L / R. quad quad (2) $
Khi $t -> infinity$, dòng điện đạt giá trị cực đại (ổn định) $I_max = cal(E) \/ R$.
  ],
  fig(ve-giai-mach-rl-4-9, caption: [Mạch sau khi đóng $S$]),
)

*a) Suất điện động của pin.* Khi dòng điện đã ổn định, $(dif I) \/ (dif t) = 0$, cuộn cảm không còn cản trở dòng điện. Từ (1):
$ cal(E) = I_max R = 8.0 times 0.30 = 2.4 thin "V". $

*b) Độ tự cảm của cuộn dây.* Từ $tau = L \/ R$:
$ L = tau R = 0.25 times 0.30 = 0.075 thin "H" = 75 thin "mH". $

#block(sticky: true)[*c) Các đại lượng tại thời điểm $t = tau$.*]

- Cường độ dòng điện, theo (2):
$ I(tau) = I_max (1 - e^(-1)) = 8.0 times (1 - 0.368) approx 5.06 thin "A". $
- Điện áp trên điện trở:
$ U_R = R I(tau) = 0.30 times 5.06 approx 1.52 thin "V". $
- Điện áp trên cuộn cảm. Từ (2), $(dif I) / (dif t) = cal(E) / L e^(-t \/ tau)$, nên
$ U_L = L (dif I) / (dif t) = cal(E) e^(-t \/ tau) = 2.4 times e^(-1) approx 0.88 thin "V". $

*Kiểm tra:* $U_R + U_L = 1.52 + 0.88 = 2.40 thin "V" = cal(E)$, đúng với (1).

#align(center, grid(
  columns: (auto, auto),
  column-gutter: 18pt,
  align: center + bottom,
  fig(ve-giai-do-thi-i-4-9, caption: [Dòng điện $I(t)$; tiếp tuyến tại gốc cắt mức $I_max$ ở $t = tau$]),
  fig(ve-giai-do-thi-u-4-9, caption: [Điện áp $U_R (t)$ và $U_L (t)$]),
))

*Nhận xét.* Sau một hằng số thời gian, dòng điện đạt $1 - e^(-1) approx 63.2%$ giá trị cực đại; điện áp trên cuộn cảm giảm còn $e^(-1) approx 36.8%$ suất điện động của pin. $U_L$ ở đây là độ giảm điện thế trên cuộn cảm theo chiều dòng điện; suất điện động tự cảm có dấu ngược lại.

*Đáp số:* a) $cal(E) = 2.4 thin "V"$; b) $L = 0.075 thin "H"$; c) $I approx 5.06 thin "A"$, $U_R approx 1.52 thin "V"$, $U_L approx 0.88 thin "V"$.
  ],
)
