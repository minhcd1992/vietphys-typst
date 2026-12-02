#import "../../../vietphys.typ": *
#import "../hinh/ve-hinh.typ": mach
#import "../hinh/hinh-p2-dong-dien.typ": *
Quy ước: vạch dài của nguồn là cực dương. Vôn kế lý tưởng có điện trở vô cùng lớn; ampe kế lý tưởng có điện trở bằng không. Các giá trị tụ điện xét sau khi đã đạt trạng thái xác lập.





#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)

// source-id: P2/2.1; pdf: 17
#vp-question(
  [
Mạch có $R_1=12 thin "Ω"$, $R_2=15 thin "Ω"$, $R_3=5 thin "Ω"$, dòng tổng $I=2 thin "A"$. Tìm dòng từng điện trở.
  ],
  type: "essay",
  num-style: _ => "2.1",
  source: [PDF gốc, trang 17],
  image: figure(mach(1), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
$R_2,R_3$ nối tiếp, $R_(23)=20 thin "Ω"$, song song với $R_1$. $R_(A B)=12 times 20/(12+20)=7.5 thin "Ω"$, nên $U_(A B)=I R_(A B)=15 thin "V"$.
$ I_1=U_(A B)/R_1=1.25 thin "A", quad I_2=I_3=U_(A B)/(R_2+R_3)=0.75 thin "A". $
Kiểm tra $I_1+I_2=2 thin "A"$.
  ],
)

// source-id: P2/2.2; pdf: 17
#vp-question(
  [
$R_1=10$, $R_2=6$, $R_3=2$, $R_4=3$, $R_5=4 thin "Ω"$. Dòng qua $R_3$ là $0.5 thin "A"$. Tìm dòng từng điện trở và $U_(A B)$.
  ],
  type: "essay",
  num-style: _ => "2.2",
  source: [PDF gốc, trang 17],
  image: figure(mach(2), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
$R_3,R_5$ nối tiếp nên $I_5=I_3=0.5 thin "A"$. Điện áp trên cụm song song là $U_(35)=0.5(2+4)=3 thin "V"$, do đó $I_4=3/3=1 thin "A"$.

Theo nút, $I_1=I_3+I_4=1.5 thin "A"$. Suy ra $U_(A B)=I_1R_1+U_(35)=15+3=18 thin "V"$, $I_2=18/6=3 thin "A"$. Dòng tổng $I=4.5 thin "A"$, theo chiều từ $A$ tới $B$ khi $U_(A B)>0$.
  ],
)

// source-id: P2/2.3; pdf: 17
#vp-question(
  [
Cho mạch điện có sơ đồ như hình vẽ, trong đó nguồn có suất điện động $xi = 8.2 thin "V"$, điện trở trong $r = 0.5 thin "Ω"$; $R_1 = R_2 = R_3 = 3 thin "Ω"$, $R_4 = 6 thin "Ω"$; điện trở của ampe kế và dây nối không đáng kể.
  ],
  type: "essay",
  num-style: _ => "2.3",
  source: [PDF gốc, trang 17],
  listEs: (
    [Tính số chỉ ampe kế. Nói rõ chiều dòng điện qua ampe kế.],
    [Thay ampe kế bằng vôn kế có điện trở rất lớn thì vôn kế chỉ bao nhiêu? Cực (+) của vôn kế nối vào điểm $M$ hay $N$?],
  ),
  image: fig(ve-de-mach-2-3),
  image-side: "bottom",
  sol: [
Cực dương của nguồn nối với $A$ nên ở mạch ngoài dòng điện đi từ $A$ đến $B$.

#block(sticky: true)[*a) Số chỉ và chiều dòng điện qua ampe kế*]

*Bước 1 – Phân tích mạch.* Ampe kế có điện trở không đáng kể nên $V_M = V_N$: có thể chập hai điểm $M$ và $N$ làm một. Mạch ngoài gồm $(R_1 parallel R_2)$ nối tiếp $(R_3 parallel R_4)$.

#align(center, fig(ve-giai-tuong-duong-2-3, caption: [Mạch tương đương khi chập $M$ với $N$]))

#block(sticky: true)[*Bước 2 – Điện trở tương đương của mạch ngoài.*]
$ R_(12) = (R_1 R_2) / (R_1 + R_2) = (3 times 3) / (3 + 3) = 1.5 thin "Ω", quad R_(34) = (R_3 R_4) / (R_3 + R_4) = (3 times 6) / (3 + 6) = 2 thin "Ω", $
$ R_N = R_(12) + R_(34) = 3.5 thin "Ω". $

*Bước 3 – Cường độ dòng điện mạch chính* (định luật Ohm cho toàn mạch):
$ I = xi / (R_N + r) = 8.2 / (3.5 + 0.5) = 2.05 thin "A". $

#block(sticky: true)[*Bước 4 – Hiệu điện thế trên từng cụm điện trở.*]
$ U_(A M) = I R_(12) = 2.05 times 1.5 = 3.075 thin "V", quad U_(M B) = I R_(34) = 2.05 times 2 = 4.10 thin "V". $

#block(sticky: true)[*Bước 5 – Cường độ dòng điện qua từng điện trở.*]
$ I_1 = U_(A M) / R_1 = 1.025 thin "A", quad I_2 = U_(A M) / R_2 = 1.025 thin "A", $
$ I_3 = U_(M B) / R_3 = 4.10 / 3 approx 1.367 thin "A", quad I_4 = U_(M B) / R_4 = 4.10 / 6 approx 0.683 thin "A". $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 6 – Xét nút $M$ trên mạch thật.* Dòng $I_1$ đi tới $M$, dòng $I_3$ rời $M$. Vì $I_3 > I_1$ nên phải có thêm dòng điện đi từ $N$ qua ampe kế tới $M$:
$ I_A = I_3 - I_1 = 1.367 - 1.025 approx 0.342 thin "A". $

*Kiểm tra tại nút $N$:* $I_2 = I_4 + I_A$, tức $1.025 = 0.683 + 0.342$ (đúng).

*Đáp số:* ampe kế chỉ $I_A approx 0.34 thin "A"$; dòng điện qua ampe kế có chiều từ $N$ đến $M$.
  ],
  fig(ve-giai-ampe-2-3, caption: [Chiều các dòng điện (câu a)]),
)

#block(sticky: true)[*b) Thay ampe kế bằng vôn kế có điện trở rất lớn*]

*Bước 1 – Phân tích mạch.* Không có dòng điện qua vôn kế nên có thể bỏ nhánh $M N$ khi tính dòng. Mạch ngoài gồm $(R_1 "nt" R_3) parallel (R_2 "nt" R_4)$.

#block(sticky: true)[*Bước 2 – Điện trở tương đương.*]
$ R_(13) = R_1 + R_3 = 6 thin "Ω", quad R_(24) = R_2 + R_4 = 9 thin "Ω", quad R_N = (6 times 9) / (6 + 9) = 3.6 thin "Ω". $

#block(sticky: true)[*Bước 3 – Dòng mạch chính và hiệu điện thế mạch ngoài.*]
$ I = xi / (R_N + r) = 8.2 / (3.6 + 0.5) = 2 thin "A", quad U_(A B) = I R_N = 2 times 3.6 = 7.2 thin "V". $

#align(center, fig(ve-giai-von-2-3, caption: [Mạch khi mắc vôn kế (câu b)]))

#block(sticky: true)[*Bước 4 – Dòng điện trong hai nhánh.*]
$ I_(13) = U_(A B) / R_(13) = 7.2 / 6 = 1.2 thin "A", quad I_(24) = U_(A B) / R_(24) = 7.2 / 9 = 0.8 thin "A". $

*Bước 5 – Hiệu điện thế giữa $N$ và $M$.* Tính hiệu điện thế từ $A$ đến từng điểm:
$ U_(A M) = I_(13) R_1 = 1.2 times 3 = 3.6 thin "V", quad U_(A N) = I_(24) R_2 = 0.8 times 3 = 2.4 thin "V". $
Vì $U_(A M) = V_A - V_M$ và $U_(A N) = V_A - V_N$ nên
$ U_(N M) = V_N - V_M = U_(A M) - U_(A N) = 3.6 - 2.4 = 1.2 thin "V" > 0. $

*Đáp số:* vôn kế chỉ $1.2 thin "V"$. Vì $V_N > V_M$ nên cực dương của vôn kế phải nối vào điểm $N$.
  ],
)

// source-id: P2/2.4; pdf: 17–18
#vp-question(
  [
Cho hai mạch điện (a) và (b) như hình. Trong mỗi sơ đồ, hiệu điện thế $U$ luôn không đổi, điện trở của ampe kế và dây nối không đáng kể, $r = 5 sqrt(3) thin "Ω"$. Tính $R$ để khi $K_1$ đóng, $K_2$ mở; hoặc khi $K_1$ mở, $K_2$ đóng thì số chỉ của ampe kế trong mỗi sơ đồ không thay đổi.
  ],
  type: "essay",
  num-style: _ => "2.4",
  source: [PDF gốc, trang 17–18],
  image: fig(ve-de-mach-2-4),
  image-side: "bottom",
  sol: [
*Nhận xét chung.* Trong cả hai sơ đồ, ampe kế mắc nối tiếp với nguồn nên đo dòng điện mạch chính $I = U \/ R_"tđ"$. Vì $U$ không đổi, số chỉ ampe kế không thay đổi khi và chỉ khi điện trở tương đương của mạch ở hai trạng thái bằng nhau:
$ R_"tđ" (K_1 "đóng", K_2 "mở") = R_"tđ" (K_1 "mở", K_2 "đóng"). $
Trong các hình dưới đây, phần mạch không có dòng điện chạy qua được vẽ nhạt.

#block(sticky: true)[*Sơ đồ (a)*]

#align(center, fig(ve-giai-mach-2-4("a"), caption: [Sơ đồ (a) ở hai trạng thái của khóa]))

*Bước 1 – $K_1$ đóng, $K_2$ mở.* Khóa $K_1$ nối tắt đoạn mạch gồm hai điện trở $r$ mắc nối tiếp (hai đầu đoạn mạch này được nối với nhau bằng dây không điện trở), nhánh chứa $r$ và $K_2$ bị hở. Dòng điện chỉ đi qua $R$:
$ R_"tđ1" = R. $

*Bước 2 – $K_1$ mở, $K_2$ đóng.* Mạch gồm $r$ nối tiếp với cụm $[r parallel (r "nt" R)]$:
$ R_"tđ2" = r + (r (r + R)) / (r + (r + R)) = r + (r (r + R)) / (2 r + R). $

#block(sticky: true)[*Bước 3 – Điều kiện $R_"tđ1" = R_"tđ2"$.*]
$ R = r + (r (r + R)) / (2 r + R) quad <=> quad R (2 r + R) = r (2 r + R) + r (r + R) $
$ <=> quad 2 r R + R^2 = 3 r^2 + 2 r R quad <=> quad R^2 = 3 r^2. $
Lấy nghiệm dương:
$ R = r sqrt(3) = 5 sqrt(3) times sqrt(3) = 15 thin "Ω". $

*Kiểm tra:* với $r approx 8.66 thin "Ω"$, $R = 15 thin "Ω"$: $R_"tđ2" = 8.66 + (8.66 times 23.66) / 32.32 approx 8.66 + 6.34 = 15.0 thin "Ω" = R_"tđ1"$.

#block(sticky: true)[*Sơ đồ (b)*]

#align(center, fig(ve-giai-mach-2-4("b"), caption: [Sơ đồ (b) ở hai trạng thái của khóa; $P$, $Q$ là hai đầu của điện trở $r$ nằm ngang]))

*Bước 1 – $K_1$ đóng, $K_2$ mở.* Khóa $K_1$ nối tắt hai điểm $P$ và $Q$. Điện trở $r$ nằm ngang và đoạn mạch gồm hai điện trở $r$ thẳng đứng nối tiếp nhau đều mắc giữa $P$ và $Q$ nên đều bị nối tắt. Dòng điện chỉ đi qua $R$:
$ R_"tđ1" = R. $

*Bước 2 – $K_1$ mở, $K_2$ đóng.* Đầu dưới của hai điện trở $r$ thẳng đứng được nối với dây dưới (cực còn lại của nguồn). Khi đó:
- điện trở $r$ bên trái mắc trực tiếp giữa $P$ và dây dưới, tức giữa hai cực của nguồn;
- điện trở $r$ bên phải mắc giữa $Q$ và dây dưới, tức song song với $R$;
- điện trở $r$ nằm ngang nối $P$ với $Q$.
Vậy mạch gồm $r parallel [r "nt" (r parallel R)]$. Gọi $R_Q$ là điện trở của cụm $(r parallel R)$ nằm giữa $Q$ và dây dưới, $R_(P Q)$ là điện trở của nhánh đi từ $P$ qua $Q$ xuống dây dưới:
$ R_Q = (r R) / (r + R), quad R_(P Q) = r + (r R) / (r + R) = (r (r + 2 R)) / (r + R), $
$ R_"tđ2" = (r dot R_(P Q)) / (r + R_(P Q)) = (r (r + 2 R)) / ((r + R) + (r + 2 R)) = (r (r + 2 R)) / (2 r + 3 R). $

#block(sticky: true)[*Bước 3 – Điều kiện $R_"tđ1" = R_"tđ2"$.*]
$ R = (r (r + 2 R)) / (2 r + 3 R) quad <=> quad 2 r R + 3 R^2 = r^2 + 2 r R quad <=> quad 3 R^2 = r^2. $
Lấy nghiệm dương:
$ R = r / sqrt(3) = (5 sqrt(3)) / sqrt(3) = 5 thin "Ω". $

*Kiểm tra:* với $R = 5 thin "Ω"$: $r parallel R approx 3.17 thin "Ω"$; $R_(P Q) approx 11.83 thin "Ω"$; $R_"tđ2" = (8.66 times 11.83) / 20.49 approx 5.0 thin "Ω" = R_"tđ1"$.

*Đáp số:* sơ đồ (a): $R = 15 thin "Ω"$; sơ đồ (b): $R = 5 thin "Ω"$.
  ],
)

// source-id: P2/2.5; pdf: 18
#vp-question(
  [
Cho mạch điện có sơ đồ như hình vẽ: $xi_1 = 12 thin "V"$, $xi_2 = 6 thin "V"$, $r_1 = r_2 = 1 thin "Ω"$, $R_1 = 2 thin "Ω"$, $R_2 = 6 thin "Ω"$, $R_3 = 4 thin "Ω"$, đèn Đ loại $6 thin "V" - 6 thin "W"$, $R_4$ là biến trở, điện trở vôn kế vô cùng lớn, điện trở ampe kế và dây nối không đáng kể. Xác định trị số biến trở để đèn sáng bình thường. Khi đó vôn kế và ampe kế chỉ bao nhiêu?
  ],
  type: "essay",
  num-style: _ => "2.5",
  source: [PDF gốc, trang 18],
  image: fig(ve-de-mach-2-5),
  image-side: "bottom",
  sol: [
#block(sticky: true)[*Bước 1 – Phân tích mạch.*]
- Hai nguồn mắc nối tiếp cùng chiều (cực âm của nguồn 1 nối với cực dương của nguồn 2) nên bộ nguồn có
$ xi_b = xi_1 + xi_2 = 18 thin "V", quad r_b = r_1 + r_2 = 2 thin "Ω". $
- Mạch ngoài: $R_1$ nối tiếp với đoạn mạch $A B$, trong đó đoạn $A B$ gồm hai nhánh song song: nhánh trên (Đ nt $R_2$) và nhánh dưới ($R_3$ nt $R_4$).
- Ampe kế mắc nối tiếp với bộ nguồn nên chỉ dòng mạch chính $I$. Vôn kế mắc giữa $A$ và $B$ nên chỉ $U_(A B)$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
#block(sticky: true)[*Bước 2 – Các giá trị định mức của đèn.*]
$ I_"đm" = P_"đm" / U_"đm" = 6 / 6 = 1 thin "A", quad R_Đ = U_"đm"^2 / P_"đm" = 6^2 / 6 = 6 thin "Ω". $
Đèn sáng bình thường khi dòng điện qua đèn là $I_Đ = I_"đm" = 1 thin "A"$.

*Bước 3 – Hiệu điện thế $U_(A B)$ (số chỉ vôn kế).* Đèn nối tiếp $R_2$ nên dòng qua $R_2$ cũng bằng $I_Đ$:
$ U_(A B) = I_Đ (R_Đ + R_2) = 1 times (6 + 6) = 12 thin "V". $
  ],
  fig(ve-giai-mach-2-5, caption: [Chiều các dòng điện]),
)

*Bước 4 – Dòng mạch chính (số chỉ ampe kế).* Áp dụng định luật Ohm cho đoạn mạch chứa bộ nguồn và $R_1$: $U_(A B) = xi_b - I (r_b + R_1)$, suy ra
$ I = (xi_b - U_(A B)) / (r_b + R_1) = (18 - 12) / (2 + 2) = 1.5 thin "A". $

*Bước 5 – Dòng điện qua nhánh dưới.* Tại nút $A$: $I = I_Đ + I_(34)$, nên
$ I_(34) = I - I_Đ = 1.5 - 1 = 0.5 thin "A". $

*Bước 6 – Giá trị biến trở.* Nhánh dưới chịu hiệu điện thế $U_(A B)$:
$ R_3 + R_4 = U_(A B) / I_(34) = 12 / 0.5 = 24 thin "Ω" quad => quad R_4 = 24 - 4 = 20 thin "Ω". $

*Kiểm tra.* Với $R_4 = 20 thin "Ω"$: $R_(A B) = (12 times 24) / (12 + 24) = 8 thin "Ω"$; $R_N = R_1 + R_(A B) = 10 thin "Ω"$; $I = xi_b \/ (R_N + r_b) = 18 \/ 12 = 1.5 thin "A"$; $U_(A B) = I R_(A B) = 12 thin "V"$; $U_Đ = I_Đ R_Đ = 6 thin "V"$ đúng bằng hiệu điện thế định mức.

*Đáp số:* $R_4 = 20 thin "Ω"$; vôn kế chỉ $12 thin "V"$; ampe kế chỉ $1.5 thin "A"$.
  ],
)

// source-id: P2/2.6; pdf: 18
#vp-question(
  [
$E=24 thin "V"$, $r=1 thin "Ω"$, $R_1=3 thin "Ω"$, $R_2=R_3=R_4=6 thin "Ω"$. Ampe kế nối $A D$, $R_A=0$. Tìm số chỉ.
  ],
  type: "essay",
  num-style: _ => "2.6",
  source: [PDF gốc, trang 18],
  image: figure(mach(6), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Vì $A,D$ cùng điện thế, $R_1 parallel R_2=2 thin "Ω"$. Nhánh qua $C$ có điện trở $2+R_4=8 thin "Ω"$, song song $R_3=6 thin "Ω"$. Mạch ngoài $R_("eq")=24/7 thin "Ω"$.

$I=24/(1+24/7)=168/31 thin "A"$, $U_(A B)=576/31 thin "V"$. Dòng nhánh qua $C$ bằng $U/8=72/31 thin "A"$, trong đó qua $R_2$ từ $D$ tới $C$ là $24/31 thin "A"$. Dòng qua $R_3$ từ $D$ tới $B$ là $96/31 thin "A"$.

Tại nút $D$, ampe kế cấp cho cả hai dòng đó: $I_A=(24+96)/31=120/31 approx 3.87 thin "A"$, chiều từ $A$ tới $D$.
  ],
)

// source-id: P2/2.7; pdf: 18–19
#vp-question(
  [
$E_1=12 thin "V"$, $r_1=r_2=3 thin "Ω"$. $R_1=6 thin "Ω"$ là bình điện phân $"CuSO"_4$ với điện cực đồng; $R_2$ là đèn $6 thin "V"-6 thin "W"$; $R_3=6 thin "Ω"$. Sau $16$ phút $5$ giây thu $0.192 thin "g"$ đồng ($A=64$, $n=2$).
  ],
  type: "essay",
  num-style: _ => "2.7",
  source: [PDF gốc, trang 18–19],
  listEs: (
    [Đồng bám cực nào?],
    [Dòng điện phân?],
    [Độ sáng đèn?],
    [Tìm $E_2$.],
    [Nối ampe kế lý tưởng giữa $M,N$, tìm số chỉ.],
  ),
  image: figure(mach(7), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
(a) Đồng bám cathode (cực âm của bình), nơi xảy ra $"Cu"^(2+)+2e^- arrow.r "Cu"$. (b) Dùng Faraday $m=A I t/(n F)$, với $F=96500 thin "C/mol"$, $t=965 thin "s"$:
$ I_1=(0.192 times 2 times 96500)/(64 times 965)=0.600 thin "A". $
(c) Theo mô hình điện trở đèn không đổi $R_2=6^2/6=6 thin "Ω"$, dòng qua đèn cũng bằng $0.600 thin "A"$, nhỏ hơn định mức $1 thin "A"$; đèn sáng yếu, $P=I^2R_2=2.16 thin "W"$.

(d) $U_(A B)=0.6(6+6)=7.2 thin "V"$, $I_3=7.2/6=1.2 thin "A"$, dòng nguồn $I=1.8 thin "A"$. Hai nguồn cùng chiều nên $E_1+E_2=U+I(r_1+r_2)=18 thin "V"$, từ đó $E_2=6 thin "V"$.

(e) Nối tắt $M,N$ và chọn thế chung bằng 0. Gọi $V_A=x$, $V_B=y$. Định luật nút:
$ x/6+(x-y)/6+(x-12)/3=0, quad y/6+(y-x)/6+(y+6)/3=0. $
Suy ra $4x-y=24$, $4y-x=-12$, nên $x=5.6 thin "V"$, $y=-1.6 thin "V"$. Dòng từ $A$ qua bình tới $N$ là $5.6/6=14/15 thin "A"$, từ $N$ qua đèn tới $B$ là $1.6/6=4/15 thin "A"$. Phần chênh qua ampe kế từ $N$ tới $M$:
$ I_A=14/15-4/15=2/3 thin "A". $
#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Đèn thật có điện trở phụ thuộc nhiệt độ. Các giá trị số (c)–(e) dùng mô hình điện trở bằng giá trị định mức, thường được ngầm dùng trong bài tập loại này.])
  ],
)

// source-id: P2/2.8; pdf: 19
#vp-question(
  [
Cho mạch điện như hình vẽ: $E_1 = 12 thin "V"$; $E_2 = 9 thin "V"$; $E_3 = 3 thin "V"$; $r_1 = r_2 = r_3 = 1 thin "Ω"$, các điện trở $R_1 = R_2 = R_3 = 2 thin "Ω"$. Tính $U_(A B)$ và cường độ dòng điện qua các nhánh. (Theo hình: nguồn $E_1$ và $E_3$ có cực dương nối về phía $A$, nguồn $E_2$ có cực dương nối về phía $B$.)
  ],
  type: "essay",
  num-style: _ => "2.8",
  source: [PDF gốc, trang 19],
  image: fig(ve-de-mach-2-8),
  image-side: "bottom",
  sol: [
*Phương pháp.* Mạch chỉ có hai nút $A$, $B$ nên chọn ẩn là $U = U_(A B) = V_A - V_B$, viết định luật Ohm cho từng nhánh chứa nguồn rồi dùng định luật nút.

*Bước 1 – Chọn chiều dương.* Giả sử dòng điện trong cả ba nhánh đều có chiều từ $A$ đến $B$. Nếu kết quả âm thì chiều thực của dòng điện ngược với chiều đã chọn.

*Bước 2 – Định luật Ohm cho từng nhánh.* Đi dọc mỗi nhánh từ $A$ đến $B$ và cộng các độ giảm điện thế: qua điện trở theo chiều dòng điện, điện thế giảm $I (R + r)$; qua nguồn từ cực dương sang cực âm điện thế giảm $E$, từ cực âm sang cực dương điện thế tăng $E$.

- Nhánh 1 (gặp cực dương của $E_1$ trước): $U = E_1 + I_1 (R_1 + r_1)$, suy ra
$ I_1 = (U - E_1) / (R_1 + r_1) = (U - 12) / 3. $
- Nhánh 2 (gặp cực âm của $E_2$ trước): $U = -E_2 + I_2 (R_2 + r_2)$, suy ra
$ I_2 = (U + E_2) / (R_2 + r_2) = (U + 9) / 3. $
- Nhánh 3 (gặp cực dương của $E_3$ trước): $U = E_3 + I_3 (R_3 + r_3)$, suy ra
$ I_3 = (U - E_3) / (R_3 + r_3) = (U - 3) / 3. $

*Bước 3 – Định luật nút tại $A$.* Không có dòng điện nào từ ngoài đi vào nút $A$, cả ba dòng đều được chọn là rời $A$, nên
$ I_1 + I_2 + I_3 = 0 quad <=> quad (U - 12) / 3 + (U + 9) / 3 + (U - 3) / 3 = 0 quad <=> quad 3 U - 6 = 0. $
$ => U_(A B) = 2 thin "V". $

#block(sticky: true)[*Bước 4 – Cường độ dòng điện trong các nhánh.*]
$ I_1 = (2 - 12) / 3 = -10 / 3 approx -3.33 thin "A", quad I_2 = (2 + 9) / 3 = 11 / 3 approx 3.67 thin "A", quad I_3 = (2 - 3) / 3 = -1 / 3 approx -0.33 thin "A". $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
#block(sticky: true)[*Bước 5 – Chiều thực của các dòng điện.*]
- Nhánh 1: $I_1 < 0$, dòng điện có cường độ $10\/3 thin "A"$, chiều từ $B$ về $A$.
- Nhánh 2: $I_2 > 0$, dòng điện có cường độ $11\/3 thin "A"$, chiều từ $A$ đến $B$.
- Nhánh 3: $I_3 < 0$, dòng điện có cường độ $1\/3 thin "A"$, chiều từ $B$ về $A$.
Trong cả ba nhánh, dòng điện đi ra từ cực dương của nguồn nên cả ba nguồn đều đang phát điện.
  ],
  fig(ve-giai-mach-2-8, caption: [Chiều thực của dòng điện]),
)

#block(sticky: true)[*Kiểm tra.*]
- Định luật nút: $10\/3 + 1\/3 = 11\/3$ (tổng dòng tới $A$ bằng dòng rời $A$).
- Bảo toàn năng lượng: công suất các nguồn cung cấp $12 times 10/3 + 9 times 11/3 + 3 times 1/3 = 74 thin "W"$; công suất tỏa nhiệt $3 times [(10\/3)^2 + (11\/3)^2 + (1\/3)^2] = 74 thin "W"$.

*Đáp số:* $U_(A B) = 2 thin "V"$; $I_1 = 10\/3 thin "A"$ (từ $B$ về $A$), $I_2 = 11\/3 thin "A"$ (từ $A$ đến $B$), $I_3 = 1\/3 thin "A"$ (từ $B$ về $A$).
  ],
)

// source-id: P2/2.9; pdf: 19
#vp-question(
  [
Cho mạch như hình vẽ: $E_1 = 24 thin "V"$; $E_2 = 6 thin "V"$; $r_1 = r_2 = 1 thin "Ω"$; $R_1 = 5 thin "Ω"$; $R_2 = 2 thin "Ω"$; $R$ là biến trở. Với giá trị nào của biến trở thì công suất trên $R$ đạt cực đại, tìm giá trị cực đại đó. (Theo hình: nguồn $E_1$ có cực dương nối về phía $A$, nguồn $E_2$ có cực dương nối về phía $B$.)
  ],
  type: "essay",
  num-style: _ => "2.9",
  source: [PDF gốc, trang 19],
  image: fig(ve-de-mach-2-9),
  image-side: "bottom",
  sol: [
*Phương pháp.* Tìm hiệu điện thế $U = U_(A B)$ theo $R$, từ đó viết công suất $P = U^2 \/ R$ rồi khảo sát cực đại.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Chọn chiều dòng điện* như hình bên: $I_1$ trong nhánh 1 đi từ $B$ về $A$ (ra khỏi cực dương của $E_1$); $I_2$ trong nhánh 2 và $I_R$ qua biến trở đi từ $A$ đến $B$.

#block(sticky: true)[*Bước 2 – Định luật Ohm cho từng nhánh.*]
- Nhánh 1: $U = E_1 - I_1 (R_1 + r_1)$, suy ra $I_1 = (24 - U) / 6$.
- Nhánh 2 (đi từ $A$ đến $B$ gặp cực âm của $E_2$ trước): $U = I_2 (R_2 + r_2) - E_2$, suy ra $I_2 = (U + 6) / 3$.
- Biến trở: $I_R = U / R$.
  ],
  fig(ve-giai-mach-2-9, caption: [Chiều dòng điện đã chọn]),
)

*Bước 3 – Định luật nút tại $A$:* $I_1 = I_2 + I_R$.
$ (24 - U) / 6 = (U + 6) / 3 + U / R quad <=> quad 24 - U = 2 U + 12 + (6 U) / R quad <=> quad U (3 + 6 / R) = 12 $
$ => U = (12 R) / (3 R + 6) = (4 R) / (R + 2) quad ("V"). $

#block(sticky: true)[*Bước 4 – Công suất tiêu thụ trên biến trở.*]
$ P = U^2 / R = (16 R) / (R + 2)^2 = 16 / (sqrt(R) + 2 / sqrt(R))^2 quad ("W"). $

*Bước 5 – Tìm cực đại.* $P$ lớn nhất khi mẫu số nhỏ nhất. Theo bất đẳng thức Cauchy cho hai số dương:
$ sqrt(R) + 2 / sqrt(R) >= 2 sqrt(sqrt(R) dot 2 / sqrt(R)) = 2 sqrt(2), $
dấu bằng xảy ra khi $sqrt(R) = 2 \/ sqrt(R)$, tức $R = 2 thin "Ω"$. Khi đó
$ P_max = 16 / (2 sqrt(2))^2 = 2 thin "W". $

#align(center, grid(
  columns: (auto, auto),
  column-gutter: 18pt,
  align: center + bottom,
  fig(ve-giai-nguon-td-2-9, caption: [Nguồn tương đương nhìn từ $A$, $B$]),
  fig(ve-giai-do-thi-2-9, caption: [Đồ thị $P(R)$]),
))

*Nhận xét (nguồn tương đương).* Biểu thức $U = 4 R \/ (R + 2)$ có dạng $U = E_"tđ" R \/ (R + r_"tđ")$: hai nhánh chứa nguồn tương đương với một nguồn có $E_"tđ" = 4 thin "V"$, $r_"tđ" = ((R_1 + r_1)(R_2 + r_2)) / (R_1 + r_1 + R_2 + r_2) = (6 times 3) / 9 = 2 thin "Ω"$. Công suất mạch ngoài cực đại khi $R = r_"tđ"$ và $P_max = E_"tđ"^2 \/ (4 r_"tđ") = 2 thin "W"$, phù hợp với kết quả trên.

*Kiểm tra với $R = 2 thin "Ω"$:* $U = 2 thin "V"$; $I_R = 1 thin "A"$; $I_1 = (24 - 2) \/ 6 = 11\/3 thin "A"$; $I_2 = (2 + 6) \/ 3 = 8\/3 thin "A"$; thỏa mãn $I_1 = I_2 + I_R$ và $P = I_R^2 R = 2 thin "W"$.

*Đáp số:* $R = 2 thin "Ω"$; $P_max = 2 thin "W"$.
  ],
)

// source-id: P2/2.10; pdf: 19–20
#vp-question(
  [
$xi_1=xi_2=1.5 thin "V"$, $r_1=0.2 thin "Ω"$, $r_2=0.3 thin "Ω"$, $C_1=0.3 thin "μF"$, $C_2=0.6 thin "μF"$, $R=0.5 thin "Ω"$. Tìm dòng qua $R$, điện áp và điện tích từng tụ khi khóa $K$ đóng và mở.
  ],
  type: "essay",
  num-style: _ => "2.10",
  source: [PDF gốc, trang 19–20],
  image: figure(mach(10), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Ở xác lập, tụ không dẫn dòng một chiều. Hai nguồn nối tiếp nên ở cả hai trạng thái $I_R=(xi_1+xi_2)/(R+r_1+r_2)=3 thin "A"$, $U_(A B)=I_R R=1.5 thin "V"$.

*Khóa đóng:* điểm giữa tụ nối với điểm giữa nguồn. Điện áp hai tụ bằng điện áp cực từng nguồn đang phát:
$ U_1=xi_1-I_R r_1=0.9 thin "V", quad U_2=xi_2-I_R r_2=0.6 thin "V". $
Độ lớn điện tích: $Q_1=C_1U_1=0.27 thin "μC"$, $Q_2=C_2U_2=0.36 thin "μC"$.

*Khóa mở, nút giữa tụ ban đầu trung hòa:* hai tụ nối tiếp, $C_("eq")=C_1C_2/(C_1+C_2)=0.2 thin "μF"$. $Q_1=Q_2=C_("eq")U_(A B)=0.30 thin "μC"$, $U_1=1.00 thin "V"$, $U_2=0.50 thin "V"$.

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Đề không nêu lịch sử đóng mở hoặc điện tích ban đầu. Nếu mở khóa sau khi đã xác lập ở trạng thái đóng, nút giữa giữ điện tích thuần $-0.27+0.36=0.09$ μC. Khi đó các giá trị vẫn là $U_1=0.9$ V, $U_2=0.6$ V; không thể mặc nhiên áp dụng $Q_1=Q_2$.])
Tổng quát, chọn $V_B=0$, $V_A=1.5$ V và gọi điện tích nút giữa là $q_f$. Khi mở khóa, $V_f=(C_1V_A+C_2V_B+q_f)/(C_1+C_2)$, rồi tính $U_1=V_A-V_f$, $U_2=V_f-V_B$.
  ],
)

// source-id: P2/2.11; pdf: 20
#vp-question(
  [
Cho mạch điện có sơ đồ như hình vẽ: $C_1 = 2 thin "μF"$; $C_2 = 3 thin "μF"$; $C_3 = 1 thin "μF"$; $R_1 = 30 thin "Ω"$; $R_2 = 10 thin "Ω"$; $xi = 2 thin "V"$; $r = 0 thin "Ω"$. Xác định điện tích trên mỗi tụ.
  ],
  type: "essay",
  num-style: _ => "2.11",
  source: [PDF gốc, trang 20],
  image: fig(ve-de-mach-2-11),
  image-side: "bottom",
  sol: [
Kí hiệu các nút như hình lời giải: $A$ (đầu trái, nối cực dương của nguồn), $B$ (đầu phải, nối cực âm), $M$ (điểm nối $R_1$ với $R_2$), $N$ (điểm nối chung của ba tụ). Xét mạch ở trạng thái ổn định; ban đầu các tụ chưa tích điện.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Dòng điện trong mạch.* Dòng điện không đổi không đi qua tụ điện, nên dòng điện chỉ chạy theo mạch nguồn – $R_1$ – $R_2$:
$ I = xi / (R_1 + R_2 + r) = 2 / (30 + 10 + 0) = 0.05 thin "A". $

*Bước 2 – Điện thế tại các nút.* Chọn $V_B = 0$. Vì $r = 0$ nên $V_A = xi = 2 thin "V"$.
$ V_M = V_B + I R_2 = 0.05 times 10 = 0.5 thin "V". $
(Kiểm tra: $U_(A M) = I R_1 = 1.5 thin "V"$ và $V_A - V_M = 1.5 thin "V"$.)
  ],
  fig(ve-giai-mach-2-11, caption: [Điện thế các nút và dấu điện tích trên các bản tụ]),
)

*Bước 3 – Điện thế tại nút $N$.* Ba bản tụ nối với $N$ (một bản của mỗi tụ) cùng với dây nối chúng tạo thành một vật dẫn cô lập, không nối với phần còn lại của mạch bằng dây dẫn nào. Ban đầu các tụ chưa tích điện, nên theo định luật bảo toàn điện tích, tổng điện tích của ba bản này luôn bằng không.

Điện tích của bản nối với $N$ ở mỗi tụ bằng điện dung nhân với hiệu điện thế giữa $N$ và bản kia:
$ C_1 (V_N - V_A) + C_2 (V_N - V_B) + C_3 (V_N - V_M) = 0 $
$ => V_N = (C_1 V_A + C_2 V_B + C_3 V_M) / (C_1 + C_2 + C_3) = (2 times 2 + 3 times 0 + 1 times 0.5) / (2 + 3 + 1) = 0.75 thin "V". $

#block(sticky: true)[*Bước 4 – Hiệu điện thế và điện tích của từng tụ.*]
$ U_1 = V_A - V_N = 1.25 thin "V" quad => quad Q_1 = C_1 U_1 = 2 times 1.25 = 2.5 thin "μC", $
$ U_2 = V_N - V_B = 0.75 thin "V" quad => quad Q_2 = C_2 U_2 = 3 times 0.75 = 2.25 thin "μC", $
$ U_3 = V_N - V_M = 0.25 thin "V" quad => quad Q_3 = C_3 U_3 = 1 times 0.25 = 0.25 thin "μC". $

*Bước 5 – Dấu điện tích trên các bản.* Bản nối với điểm có điện thế cao hơn tích điện dương: tụ $C_1$ có bản nối $A$ dương; tụ $C_2$ và $C_3$ có bản nối $N$ dương.

#block(sticky: true)[*Kiểm tra.*]
- Tổng điện tích các bản nối với $N$: $-2.5 + 2.25 + 0.25 = 0$.
- $U_1 + U_2 = 1.25 + 0.75 = 2 thin "V" = U_(A B)$; $U_3 + U_(M B) = 0.25 + 0.5 = 0.75 thin "V" = U_2$.

*Đáp số:* $Q_1 = 2.5 thin "μC"$; $Q_2 = 2.25 thin "μC"$; $Q_3 = 0.25 thin "μC"$.

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Kết quả trên ứng với giả thiết các tụ ban đầu chưa tích điện. Nếu nút $N$ ban đầu đã có điện tích $q_0 != 0$ thì vế phải của phương trình ở Bước 3 phải thay bằng $q_0$.])
  ],
)
