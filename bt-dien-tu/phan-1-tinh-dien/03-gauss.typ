#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
#import "../hinh/hinh-03-gauss.typ": *




#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)

// source-id: P1/3.1; pdf: 12
#vp-question(
  [
Ba điện tích $-2Q,+Q,-Q$ nằm trong các mặt kín như hình. Tìm thông lượng điện qua $S_1,S_2,S_3,S_4$.
  ],
  type: "essay",
  num-style: _ => "3.1",
  source: [PDF gốc, trang 12],
  image: vp-image(path("../hinh/p1-3-1.png"), width: 58mm, caption: [Hình nguồn để đối chiếu.]),
  image-side: "bottom",
  sol: [
Định luật Gauss: $Phi_E=Q_("trong")/epsilon_0$, với pháp tuyến hướng ra ngoài. Chỉ cần tính tổng đại số điện tích được mặt kín bao quanh.

$S_1$ chứa $-2Q,+Q$ nên $Phi_1=-Q/epsilon_0$. $S_2$ chứa $+Q,-Q$ nên $Phi_2=0$. $S_3$ chứa cả ba nên $Phi_3=-2Q/epsilon_0$. $S_4$ không chứa điện tích nên $Phi_4=0$. Thông lượng bằng không không có nghĩa điện trường bằng không trên mặt.
  ],
)

// source-id: P1/3.2; pdf: 12
#vp-question(
  [
Điện tích $+Q$ ở tâm lập phương cạnh $2l$. Dùng định nghĩa điện thông để tính thông lượng qua lập phương.
  ],
  type: "essay",
  num-style: _ => "3.2",
  source: [PDF gốc, trang 12],
  sol: [
Xét mặt $x=l$, pháp tuyến theo $+x$. Tại $(l,y,z)$, $E_x=k Q l/(l^2+y^2+z^2)^(3/2)$. Vì sáu mặt tương đương:
$ Phi=6k Q integral_(-l)^l integral_(-l)^l l/(l^2+y^2+z^2)^(3/2) dif y dif z. $
Tích phân theo $y$ cho $2l^2/[(l^2+z^2)sqrt(2l^2+z^2)]$. Do đối xứng, đặt $t=z/l$, phần một mặt trở thành
$ Phi_("mat")=4k Q integral_0^1 1/((1+t^2)sqrt(2+t^2)) dif t. $
Nguyên hàm là $arctan(t/sqrt(2+t^2))$, vì vậy $Phi_("mat")=4k Q arctan(1/sqrt(3))=2 pi k Q/3=Q/(6epsilon_0)$. Tổng qua sáu mặt là $Phi=Q/epsilon_0$.
  ],
)

// source-id: P1/3.3; pdf: 12
#vp-question(
  [
Điện tích $q=5.80 thin "μC"$ tại tâm tứ diện đều. Tìm thông lượng qua toàn bộ và qua một mặt.
  ],
  type: "essay",
  num-style: _ => "3.3",
  source: [PDF gốc, trang 12],
  sol: [
Gauss cho $Phi=q/epsilon_0=6.55 times 10^5 thin "N m"^2/"C"$. Do đối xứng, bốn mặt có thông lượng bằng nhau:
$ Phi_("mat")=q/(4epsilon_0)=1.64 times 10^5 thin "N m"^2/"C". $
Thông lượng dương theo quy ước pháp tuyến ra ngoài.
  ],
)

// source-id: P1/3.4; pdf: 12
#vp-question(
  [
Tế bào thần kinh có tổng điện tích $-8.65 thin "pC"$. Tìm độ lớn và chiều điện thông qua bề mặt tế bào.
  ],
  type: "essay",
  num-style: _ => "3.4",
  source: [PDF gốc, trang 12],
  sol: [
$ Phi=q/epsilon_0=-0.977 thin "N m"^2/"C". $
Độ lớn bằng $0.977 thin "N m"^2/"C"$; thông lượng có dấu âm nghĩa là phần dòng điện trường đi vào trội hơn đi ra. Không cần biết hình dạng tế bào hay chi tiết phân bố điện tích.
  ],
)

// source-id: P1/3.5; pdf: 12
#vp-question(
  [
Tấm chữ nhật $0.400 times 0.600 thin "m"^2$ trong điện trường đều $75 thin "V/m"$ hợp với mặt tấm góc $20 degree$. Tính điện thông qua tấm.
  ],
  type: "essay",
  num-style: _ => "3.5",
  source: [PDF gốc, trang 12],
  sol: [
Góc với pháp tuyến là $70 degree$. Chọn pháp tuyến có thành phần cùng chiều điện trường:
$ Phi=E A cos 70 degree=75 times 0.400 times 0.600 times sin 20 degree=6.16 thin "N m"^2/"C". $
Đảo chiều pháp tuyến thì thông lượng đổi dấu; độ lớn không đổi.
  ],
)

// source-id: P1/3.6; pdf: 12
#vp-question(
  [
Dây thẳng vô hạn mang đều $lambda=3.00 thin "μC/m"$. Mặt trụ đồng trục có $r=0.025 thin "m"$, $l=0.400 thin "m"$.
  ],
  type: "essay",
  num-style: _ => "3.6",
  source: [PDF gốc, trang 12],
  listEs: (
    [Tính thông lượng.],
    [Đổi $r=0.500 thin "m"$.],
    [Đổi $l=0.800 thin "m"$.],
  ),
  sol: [
Trường $E=lambda/(2 pi epsilon_0 r)$ vuông góc mặt bên và song song hai đáy. Thông lượng qua hai đáy bằng không; qua mặt bên:
$ Phi=E(2 pi r l)=lambda l/epsilon_0. $
(a) $Phi=1.36 times 10^5 thin "N m"^2/"C"$. (b) Đổi bán kính không đổi điện tích bao trong nên vẫn bằng giá trị đó. (c) Chiều dài tăng gấp đôi nên $Phi=2.71 times 10^5 thin "N m"^2/"C"$.
  ],
)

// source-id: P1/3.7; pdf: 12–13
#vp-question(
  [
Trụ đặc vô hạn bán kính $R$, mật độ khối đều $rho>0$. Tìm điện trường
  ],
  type: "essay",
  num-style: _ => "3.7",
  source: [PDF gốc, trang 12–13],
  listEs: (
    [trong trụ theo $rho,r$;],
    [ngoài trụ theo mật độ dài $lambda$;],
    [so sánh ở $r=R$.],
  ),
  sol: [
Chọn mặt Gauss trụ dài $l$, đồng trục. Do đối xứng, trường xuyên tâm, $Phi=2 pi r l E$.

(a) Với $r<R$, $Q_("trong")=rho pi r^2l$, nên $E=rho r/(2epsilon_0)$.

(b) Với $r>R$, $Q_("trong")=lambda l$, $lambda=rho pi R^2$, nên $E=lambda/(2 pi epsilon_0 r)=rho R^2/(2epsilon_0 r)$.

(c) Cả hai giới hạn tại $R$ bằng $rho R/(2epsilon_0)$: trường liên tục vì không có lớp điện tích mặt bổ sung. Hướng ra ngoài với $rho>0$.
  ],
)

// source-id: P1/3.8; pdf: 13
#vp-question(
  [
Đĩa bán kính $a=8 thin "cm"$, mật độ mặt $sigma=10^(-3) thin "C/m"^2$.
  ],
  type: "essay",
  num-style: _ => "3.8",
  source: [PDF gốc, trang 13],
  listEs: (
    [Tìm trường trên trục cách tâm $b=6 thin "cm"$.],
    [Xét $b arrow.r 0$.],
    [Xét $b >>a$.],
  ),
  sol: [
Vành bán kính $s$ mang $dif q=2 pi sigma s dif s$; thành phần trường trên trục $dif E=k b dif q/(s^2+b^2)^(3/2)$. Tích phân:
$ E(b)=sigma/(2epsilon_0)(1-b/sqrt(a^2+b^2)), quad b>0. $
(a) $sqrt(a^2+b^2)=0.10 thin "m"$, nên $E=2.26 times 10^7 thin "V/m"$, hướng ra xa đĩa.

(b) $b arrow.r 0^+$ cho $E arrow.r sigma/(2epsilon_0)$, bằng trường một phía của mặt phẳng vô hạn. Ngay trên lớp điện tích lý tưởng, phải phân biệt giới hạn hai phía.

(c) $b/sqrt(a^2+b^2) approx 1-a^2/(2b^2)$, do đó $E approx sigma a^2/(4epsilon_0 b^2)=k Q/b^2$ với $Q=pi a^2sigma$.
  ],
)

// source-id: P1/3.9; pdf: 13
#vp-question(
  [
Lớp cầu không dẫn có bán kính trong $a=10 thin "cm"$, ngoài $b=20 thin "cm"$, mật độ khối $rho=10^(-6) thin "C/m"^3$. Tính và vẽ $E(r)$ từ $0$ đến $30 thin "cm"$.
  ],
  type: "essay",
  num-style: _ => "3.9",
  source: [PDF gốc, trang 13],
  sol: [
Áp dụng Gauss với mặt cầu bán kính $r$. Điện tích bên trong lần lượt là $0$, $4 pi rho(r^3-a^3)/3$, $4 pi rho(b^3-a^3)/3$. Vì thế
$ E(r)=cases(0 & 0<=r<a, rho/(3epsilon_0)(r-a^3/r^2) & a<=r<=b, rho(b^3-a^3)/(3epsilon_0 r^2) & r>b). $
Trường hướng ra ngoài, liên tục tại hai mặt. Trong lớp cầu, $E'=rho(1+2a^3/r^3)/(3epsilon_0)>0$; ngoài lớp $E$ giảm theo $r^(-2)$. Cực đại tại $b$:
$ E(b)=6.59 times 10^3 thin "V/m", quad E(0.30)=2.93 times 10^3 thin "V/m". $
#import "../hinh/ve-hinh.typ": do-thi-vo-cau
#figure(do-thi-vo-cau(), caption: [Đồ thị tính trực tiếp từ biểu thức từng miền, vẽ bằng CeTZ.], kind: image, numbering: none, supplement: none)
  ],
)

// source-id: P1/3.10; pdf: 13
#vp-question(
  [
Quả cầu bán kính $R$, mật độ $rho(r)=rho_s r/R$. Tìm tổng điện tích và trường trong, ngoài.
  ],
  type: "essay",
  num-style: _ => "3.10",
  source: [PDF gốc, trang 13],
  sol: [
Đây là bài trùng nội dung Bài 1.22, vẫn giữ theo số gốc. Tích phân lớp cầu:
$ Q(r)=integral_0^r 4 pi s^2 rho_s s/R dif s=pi rho_s r^4/R, quad Q=pi rho_s R^3. $
Gauss $E 4 pi r^2=Q_("trong")/epsilon_0$ cho $E=rho_s r^2/(4epsilon_0 R)$ trong cầu, $E=rho_s R^3/(4epsilon_0 r^2)$ ngoài cầu. Hướng xuyên tâm; dấu $rho_s$ xác định hướng ra hay vào.
  ],
)

// source-id: P1/3.11; pdf: 13
#vp-question(
  [
Một quả cầu bán kính $R$ tích điện đều với mật độ điện khối $rho$.
  ],
  type: "essay",
  num-style: _ => "3.11",
  source: [PDF gốc, trang 13],
  listEs: (
    [Tính cường độ điện trường tại một điểm nằm bên trong quả cầu.],
    [Một hốc cầu được khoét bên trong quả cầu. Chứng minh rằng điện trường ở tất cả các điểm trong hốc là đều.],
  ),
  image: fig(ve-de-cau-hoc-3-11),
  image-side: "right",
  sol: [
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

// source-id: P1/3.12; pdf: 13
#vp-question(
  [
Hai vỏ trụ mỏng, dài đồng trục $R_1<R_2$, mang mật độ dài lần lượt $-lambda,+lambda$. Tìm trường trong ba miền $r<R_1$, $R_1<r<R_2$, $r>R_2$.
  ],
  type: "essay",
  num-style: _ => "3.12",
  source: [PDF gốc, trang 13],
  sol: [
Mặt trụ Gauss dài $l$ bao các điện tích lần lượt $0,-lambda l,0$. Vì vậy
$ arrow(E)=cases(0 & r<R_1, -lambda/(2 pi epsilon_0 r) arrow(e)_r & R_1<r<R_2, 0 & r>R_2). $
Trường trong khe hướng về trụ trong nếu $lambda>0$. Tại chính mỗi lớp điện tích mỏng, trường gián đoạn; biểu thức là giới hạn ở hai phía.
  ],
)

// source-id: P1/3.13; pdf: 13–14
#vp-question(
  [
Mặt phẳng vô hạn mang đều $sigma$, điểm $P$ cách mặt $b$. Vẽ vòng tròn bán kính $a$ tâm tại chân đường vuông góc từ $P$. Chọn $a$ sao cho điện trường do phần đĩa bên trong vòng gây ra bằng nửa trường toàn mặt phẳng. Tìm khoảng cách $r$ từ $P$ đến mép vòng và góc $theta.alt$ giữa $r$ với pháp tuyến.
  ],
  type: "essay",
  num-style: _ => "3.13",
  source: [PDF gốc, trang 13–14],
  sol: [
Trường toàn phần $E_("inf")=sigma/(2epsilon_0)$; phần đĩa cho $E_("dia")=E_("inf")(1-b/sqrt(a^2+b^2))$. Điều kiện $E_("dia")=E_("inf")/2$ dẫn tới
$ b/sqrt(a^2+b^2)=1/2 => a=sqrt(3)b. $
Do đó $r=sqrt(a^2+b^2)=2b$, $cos theta.alt=b/r=1/2$, nên $theta.alt=60 degree$.
  ],
)

// source-id: P1/3.14; pdf: 14
#vp-question(
  [
Một vùng phân bố đối xứng cầu tích điện không đồng nhất với mật độ điện tích khối có dạng
$ rho(r) = cases(rho_0 (1 - r\/R) & "khi" r <= R, 0 & "khi" r >= R) $
trong đó $rho_0 = (3 Q) / (pi R^3)$ là một hằng số dương.
  ],
  type: "essay",
  num-style: _ => "3.14",
  source: [PDF gốc, trang 14],
  listEs: (
    [Chứng minh rằng tổng điện tích trong phân bố nói trên là $Q$.],
    [Chứng minh rằng cường độ điện trường trong miền $r >= R$ tương tự với cường độ điện trường gây ra bởi điện tích $Q$ đặt tại $r = 0$.],
    [Xác định biểu thức cường độ điện trường trong miền $r <= R$.],
    [Xác định giá trị của $r$ mà tại đó cường độ điện trường cực đại, và tìm giá trị cực đại đó.],
  ),
  image: fig(ve-de-mat-do-3-14),
  image-side: "right",
  sol: [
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

// source-id: P1/3.15; pdf: 14
#vp-question(
  [
Cầu cách điện bán kính $R=0.160 thin "m"$, mật độ điện khối đều $rho=7.20 times 10^(-9) thin "C/m"^3$. Điện tích điểm $q=3.40 times 10^(-6) thin "C"$ thả từ bề mặt. Tìm công lực điện khi nó đi ra rất xa.
  ],
  type: "essay",
  num-style: _ => "3.15",
  source: [PDF gốc, trang 14],
  sol: [
Tổng điện tích cầu $Q=4 pi rho R^3/3$. Bên ngoài, thế là $k Q/r$, nên
$ A=q[V(R)-V(infinity)]=k q Q/R=(q rho R^2)/(3epsilon_0) approx 2.36 times 10^(-5) thin "J". $
Công dương vì hai điện tích cùng dấu; nếu thả từ nghỉ và chỉ có lực điện, đó cũng là động năng ở vô cực.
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
