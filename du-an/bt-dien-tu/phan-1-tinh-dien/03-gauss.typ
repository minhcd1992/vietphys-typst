#import "../../../vietphys.typ": *
#import "../hinh/hinh-03-gauss.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)

// source-id: P1/3.1; pdf: 12
#vp-question(
  [
    Cho bốn mặt kín và các điện tích $-2Q$, $Q$, $-Q$ như hình (các đường màu là các đường giao của các mặt kín với mặt phẳng chứa các điện tích). Tìm điện thông qua mỗi mặt kín trên.
  ],
  type: "essay",
  num-style: _ => "3.1",
  source: [PDF gốc, trang 12],
  image: fig(ve-de-mat-kin-3-1),
  image-side: "right",
  sol: [
*Cơ sở lí thuyết.* Theo định luật Gauss, điện thông qua một mặt kín (pháp tuyến hướng ra ngoài) chỉ phụ thuộc tổng đại số các điện tích nằm _bên trong_ mặt đó:
$ Phi_E = integral.cont_S arrow(E) dot dif arrow(S) = q_"trong"/epsilon_0. $
Các điện tích bên ngoài không đóng góp vào điện thông, vì đường sức của chúng đi vào bao nhiêu thì đi ra bấy nhiêu.

Đọc hình để xác định các điện tích nằm trong từng mặt:

#align(center, table(
  columns: 4,
  align: center + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(60%),
  [*Mặt kín*], [*Điện tích bên trong*], [$q_"trong"$], [$Phi_E = q_"trong"\/epsilon_0$],
  [$S_1$], [$-2Q$ và $+Q$], [$-Q$], [$-Q\/epsilon_0$],
  [$S_2$], [$+Q$ và $-Q$], [$0$], [$0$],
  [$S_3$], [$-2Q$, $+Q$ và $-Q$], [$-2Q$], [$-2Q\/epsilon_0$],
  [$S_4$], [không có], [$0$], [$0$],
))

*Nhận xét.*
- Với $Q > 0$, điện thông qua $S_1$ và $S_3$ âm: số đường sức đi vào mặt nhiều hơn số đường sức đi ra.
- Điện thông qua $S_2$ và $S_4$ bằng không _không có nghĩa_ là điện trường trên các mặt đó bằng không; chỉ là phần đi vào và đi ra cân bằng nhau.
  ],
)

// source-id: P1/3.2; pdf: 12
#vp-question(
  [
    Xét một điện tích dương $+Q$ đặt tại tâm của một hình lập phương cạnh $2l$. Hãy dùng định nghĩa điện thông để tính giá trị điện thông của điện trường do điện tích dương này gây ra xuyên qua hình lập phương.
  ],
  type: "essay",
  num-style: _ => "3.2",
  source: [PDF gốc, trang 12],
  image: fig(ve-de-lap-phuong-3-2),
  image-side: "right",
  sol: [
*Phương pháp.* Đề yêu cầu dùng định nghĩa $Phi = integral arrow(E) dot dif arrow(S)$, không dùng định luật Gauss.

Chọn gốc tọa độ tại $Q$, các trục song song với các cạnh. Do đối xứng, sáu mặt có điện thông bằng nhau, nên chỉ cần tính cho mặt trên $z = l$ ($-l <= x, y <= l$) rồi nhân $6$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện thông qua phần tử $dif S$.* Phần tử $dif S = dif x dif y$ tại $(x, y, l)$ cách $Q$ khoảng $r = sqrt(x^2 + y^2 + l^2)$. Điện trường tại đó $E = k Q\/r^2$, hợp với pháp tuyến $arrow(n)$ góc $theta$ với $cos theta = l\/r$. Do đó
$ dif Phi = E cos theta dif S = (k Q)/r^2 dot l/r dif x dif y $
$ => dif Phi = (k Q l dif x dif y)/(x^2 + y^2 + l^2)^(3\/2). $
  ],
  fig(ve-giai-lap-phuong-3-2, caption: [Phần tử $dif S$ trên mặt $z = l$]),
)

*Bước 2 – Tích phân theo $x$.* Dùng $integral (dif x)/(x^2 + c^2)^(3\/2) = x/(c^2 sqrt(x^2 + c^2))$ với $c^2 = y^2 + l^2$:
$ integral_(-l)^l (dif x)/(x^2 + y^2 + l^2)^(3\/2) = (2 l)/((y^2 + l^2) sqrt(y^2 + 2 l^2)). $

*Bước 3 – Tích phân theo $y$.* Hàm dưới dấu tích phân chẵn theo $y$; đặt $y = l t$:
$ Phi_"mặt" = k Q l integral_(-l)^l (2 l dif y)/((y^2 + l^2) sqrt(y^2 + 2 l^2)) = 4 k Q integral_0^1 (dif t)/((1 + t^2) sqrt(2 + t^2)). $
Nguyên hàm là $arctan (t\/sqrt(2 + t^2))$. Thật vậy, với $u = t\/sqrt(2 + t^2)$:
$ (dif u)/(dif t) = 2/(2 + t^2)^(3\/2), quad 1 + u^2 = (2 + 2 t^2)/(2 + t^2) quad => quad (dif)/(dif t) arctan u = 1/(1 + u^2) (dif u)/(dif t) = 1/((1 + t^2) sqrt(2 + t^2)). $
Vì vậy
$ Phi_"mặt" = 4 k Q [arctan t/sqrt(2 + t^2)]_0^1 = 4 k Q arctan 1/sqrt(3) = 4 k Q dot pi/6 = (2 pi k Q)/3. $
Với $k = 1\/(4 pi epsilon_0)$: $Phi_"mặt" = Q\/(6 epsilon_0)$.

*Bước 4 – Điện thông toàn phần.*
$ Phi = 6 Phi_"mặt" = 4 pi k Q = Q/epsilon_0. $

*Kiểm tra.* Kết quả trùng với định luật Gauss $Phi = q_"trong"\/epsilon_0$ và không phụ thuộc cạnh hình lập phương.
  ],
)

// source-id: P1/3.3; pdf: 12
#vp-question(
  [
    Một điện tích $q = +5.80 thin "μC"$ nằm ở tâm của một tứ diện đều (có 4 mặt) như hình.
    #set enum(numbering: "a)")
    + Tính tổng điện thông qua tất cả các mặt của tứ diện.
    + Điện thông qua một mặt của tứ diện.
  ],
  type: "essay",
  num-style: _ => "3.3",
  source: [PDF gốc, trang 12],
  image: fig(ve-de-tu-dien-3-3),
  image-side: "right",
  image-ratio: 0.5,
  sol: [
*a) Điện thông toàn phần.* Bốn mặt của tứ diện tạo thành một mặt kín bao quanh $q$. Theo định luật Gauss:
$ Phi = q_"trong"/epsilon_0 = q/epsilon_0 = (5.80 times 10^(-6))/(8.854 times 10^(-12)) approx 6.55 times 10^5 thin "N" dot "m"^2\/"C". $
$Phi > 0$: đường sức đi ra khỏi tứ diện.

*b) Điện thông qua một mặt.* Điện tích đặt tại tâm tứ diện đều nên bốn mặt ở vị trí như nhau đối với $q$ (phép quay biến tứ diện thành chính nó đưa mặt này thành mặt kia). Do đó điện thông qua bốn mặt bằng nhau:
$ Phi_"mặt" = Phi/4 = q/(4 epsilon_0) = (6.55 times 10^5)/4 approx 1.64 times 10^5 thin "N" dot "m"^2\/"C". $

*Đáp số:* a) $6.55 times 10^5 thin "N" dot "m"^2\/"C"$; b) $1.64 times 10^5 thin "N" dot "m"^2\/"C"$. Nếu điện tích không nằm ở tâm thì câu a) không đổi, nhưng điện thông qua từng mặt sẽ khác nhau.
  ],
)

// source-id: P1/3.4; pdf: 12
#vp-question(
  [
    Các tế bào thần kinh con người mang điện tích âm và được làm từ các chất dẫn điện tốt. Giả sử tế bào mang điện tích $-8.65 thin "pC"$, tìm độ lớn và hướng (hướng ra hay hướng vào) của điện thông qua tế bào.
  ],
  type: "essay",
  num-style: _ => "3.4",
  source: [PDF gốc, trang 12],
  image: fig(ve-de-te-bao-3-4),
  image-side: "right",
  image-ratio: 0.45,
  sol: [
Chọn mặt Gauss là một mặt kín bao sát tế bào, pháp tuyến hướng ra ngoài.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Định luật Gauss.* Điện thông chỉ phụ thuộc tổng điện tích bên trong, không phụ thuộc hình dạng tế bào:
$ Phi = q/epsilon_0 = (-8.65 times 10^(-12))/(8.854 times 10^(-12)) approx -0.977 thin "N" dot "m"^2\/"C". $

*Bước 2 – Hướng của điện thông.* $Phi < 0$ nghĩa là đường sức đi _vào_ tế bào, phù hợp với việc điện tích âm là nơi đường sức kết thúc.

*Đáp số:* điện thông có độ lớn $0.977 thin "N" dot "m"^2\/"C"$ và hướng vào trong tế bào.
  ],
  fig(ve-giai-te-bao-3-4, caption: [Đường sức đi vào tế bào]),
)
  ],
)

// source-id: P1/3.5; pdf: 12
#vp-question(
  [
    Một tấm phẳng hình chữ nhật có chiều rộng là $0.400 thin "m"$ và chiều dài là $0.600 thin "m"$. Tấm phẳng được đặt trong điện trường đều có độ lớn là $75 thin "V/m"$ và hợp với tấm phẳng một góc $20 degree$ (như trong hình). Tính điện thông qua tấm phẳng.
  ],
  type: "essay",
  num-style: _ => "3.5",
  source: [PDF gốc, trang 12],
  image: fig(ve-de-tam-phang-3-5),
  image-side: "right",
  sol: [
Điện trường đều và tấm phẳng nên $Phi = arrow(E) dot arrow(S) = E S cos theta$, trong đó $theta$ là góc giữa $arrow(E)$ và _pháp tuyến_ $arrow(n)$ của tấm (không phải góc với mặt tấm).

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Diện tích tấm.*
$ S = 0.400 times 0.600 = 0.240 thin "m"^2. $

*Bước 2 – Góc $theta$.* $arrow(E)$ hợp với mặt tấm góc $20 degree$ nên hợp với pháp tuyến góc
$ theta = 90 degree - 20 degree = 70 degree. $

*Bước 3 – Điện thông.* Chọn $arrow(n)$ hướng lên, về phía $arrow(E)$ đi ra:
$ Phi = E S cos 70 degree = 75 times 0.240 times 0.342 approx 6.16 thin "V" dot "m". $
  ],
  fig(ve-giai-tam-phang-3-5, caption: [Góc giữa $arrow(E)$ và pháp tuyến]),
)

*Đáp số:* $Phi approx 6.16 thin "V" dot "m" = 6.16 thin "N" dot "m"^2\/"C"$. Nếu chọn pháp tuyến ngược lại thì điện thông đổi dấu, độ lớn không đổi.
  ],
)

// source-id: P1/3.6; pdf: 12
#vp-question(
  [
    Điện trường của một điểm nằm ngoài một dây dẫn thẳng dài vô hạn có độ lớn là $E = lambda\/(2 pi epsilon_0 r)$. Giả sử có một hình trụ bán kính $r = 0.025 thin "m"$ và chiều dài $l = 0.400 thin "m"$ được đặt đồng trục với dây dẫn trên. Biết dây dẫn tích điện đều với mật độ điện dài $lambda = 3.00 thin "μC/m"$.
    #set enum(numbering: "a)")
    + Tính điện thông qua hình trụ.
    + Tính điện thông qua hình trụ khi bán kính hình trụ là $r = 0.500 thin "m"$.
    + Tính điện thông qua hình trụ khi chiều dài hình trụ là $l = 0.800 thin "m"$.
  ],
  type: "essay",
  num-style: _ => "3.6",
  source: [PDF gốc, trang 12],
  image: fig(ve-de-tru-3-6),
  image-side: "right",
  sol: [
Hình trụ là mặt kín gồm mặt bên và hai đáy. Tính điện thông qua từng phần rồi cộng lại.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Hai đáy.* $arrow(E)$ có phương bán kính nên song song với hai đáy, vuông góc với pháp tuyến của đáy: $Phi_"đáy" = 0$.

*Bước 2 – Mặt bên.* $arrow(E)$ song song với pháp tuyến của mặt bên và có độ lớn không đổi trên mặt bên:
$ Phi_"bên" = E dot 2 pi r l = lambda/(2 pi epsilon_0 r) dot 2 pi r l = (lambda l)/epsilon_0. $

*Bước 3 – Điện thông toàn phần.*
$ Phi = Phi_"bên" + Phi_"đáy" = (lambda l)/epsilon_0. quad quad (1) $
  ],
  fig(ve-giai-tru-3-6, caption: [$arrow(E)$ vuông góc với mặt bên]),
)
Kết quả không chứa $r$: điện thông chỉ phụ thuộc điện tích $lambda l$ nằm trong hình trụ, đúng theo định luật Gauss.

*a)* Với $r = 0.025 thin "m"$, $l = 0.400 thin "m"$:
$ Phi = (3.00 times 10^(-6) times 0.400)/(8.854 times 10^(-12)) approx 1.36 times 10^5 thin "N" dot "m"^2\/"C". $

*b)* Khi $r = 0.500 thin "m"$, $l = 0.400 thin "m"$: điện tích trong hình trụ không đổi nên $Phi approx 1.36 times 10^5 thin "N" dot "m"^2\/"C"$, không thay đổi. (Diện tích mặt bên tăng $20$ lần nhưng $E$ giảm $20$ lần.)

*c)* Khi $l = 0.800 thin "m"$: điện tích trong hình trụ tăng gấp đôi nên
$ Phi = (3.00 times 10^(-6) times 0.800)/(8.854 times 10^(-12)) approx 2.71 times 10^5 thin "N" dot "m"^2\/"C". $
  ],
)

// source-id: P1/3.7; pdf: 12–13
#vp-question(
  [
    Một hình trụ đặc dài vô hạn có bán kính $R$ tích điện đều với mật độ điện khối $rho > 0$.
    #set enum(numbering: "a)")
    + Tìm biểu thức tính điện trường bên trong hình trụ theo mật độ điện khối $rho$ và khoảng cách $r$ tính từ trục của hình trụ.
    + Tính điện trường tại một điểm bên ngoài của hình trụ theo mật độ điện dài $lambda$ của hình trụ.
    + So sánh kết quả của câu a) và câu b) với $r = R$.
  ],
  type: "essay",
  num-style: _ => "3.7",
  source: [PDF gốc, trang 12–13],
  image: fig(ve-de-tru-dac-3-7),
  image-side: "right",
  sol: [
*Đối xứng và mặt Gauss.* Hình trụ dài vô hạn, tích điện đều nên $arrow(E)$ có phương bán kính (vuông góc trục) và độ lớn chỉ phụ thuộc $r$. Chọn mặt Gauss là mặt trụ kín đồng trục, bán kính $r$, chiều dài $l$. Điện thông qua hai đáy bằng không, nên
$ Phi = E dot 2 pi r l = q_"trong"/epsilon_0. quad quad (1) $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*a) Bên trong ($r < R$).* Mặt Gauss chứa phần trụ bán kính $r$, thể tích $pi r^2 l$:
$ q_"trong" = rho pi r^2 l. $
Thay vào (1):
$ E dot 2 pi r l = (rho pi r^2 l)/epsilon_0 quad => quad E = (rho r)/(2 epsilon_0). quad (2) $

*b) Bên ngoài ($r > R$).* Mặt Gauss chứa toàn bộ điện tích của đoạn trụ dài $l$, $q_"trong" = lambda l$:
$ E = lambda/(2 pi epsilon_0 r), quad lambda = rho pi R^2. quad (3) $
  ],
  fig(ve-giai-gauss-3-7, caption: [Hai mặt Gauss (mặt cắt ngang)]),
)

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*c) So sánh tại $r = R$.* Từ (2): $E = rho R\/(2 epsilon_0)$. Từ (3), thay $lambda = rho pi R^2$:
$ E = (rho pi R^2)/(2 pi epsilon_0 R) = (rho R)/(2 epsilon_0). $
Hai kết quả _bằng nhau_: điện trường liên tục tại mặt trụ, vì ở đó không có lớp điện tích mặt.

*Nhận xét.* Vì $rho > 0$, $arrow(E)$ hướng ra xa trục; $E$ tăng tỉ lệ với $r$ ở bên trong, đạt cực đại tại mặt trụ rồi giảm theo $1\/r$.
  ],
  fig(ve-giai-do-thi-3-7, caption: [Đồ thị $E(r)$]),
)
  ],
)

// source-id: P1/3.8; pdf: 13
#vp-question(
  [
    Một đĩa tròn bán kính $a = 8 thin "cm"$ tích điện đều với mật độ điện mặt $sigma = 10^(-3) thin "C/m"^2$.
    #set enum(numbering: "a)")
    + Xác định cường độ điện trường tại một điểm trên trục của đĩa và cách tâm đĩa một đoạn $b = 6 thin "cm"$.
    + Chứng minh rằng nếu $b -> 0$ thì biểu thức thu được sẽ chuyển thành biểu thức tính cường độ điện trường gây bởi một mặt phẳng vô hạn mang điện đều.
    + Chứng minh rằng nếu $b >> a$ thì biểu thức thu được chuyển thành biểu thức tính cường độ điện trường gây ra bởi một điện tích điểm.
  ],
  type: "essay",
  num-style: _ => "3.8",
  source: [PDF gốc, trang 13],
  image: fig(ve-de-dia-3-8),
  image-side: "right",
  sol: [
*Phương pháp.* Phân bố không đủ đối xứng để dùng định luật Gauss, nên chia đĩa thành các vành mỏng và chồng chất điện trường.

#block(sticky: true)[*a) Cường độ điện trường trên trục*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Một vành mỏng.* Vành bán kính $s$, bề rộng $dif s$ mang điện tích $dif Q = sigma dot 2 pi s dif s$. Mỗi phần tử $dif q$ của vành gây ra tại $P$ điện trường $k dif q\/(s^2 + b^2)$.

*Bước 2 – Đối xứng.* Hai phần tử đối diện qua tâm gây ra $dif arrow(E)$, $dif arrow(E)'$ có thành phần vuông góc trục triệt tiêu, chỉ còn thành phần dọc trục, với $cos alpha = b\/sqrt(s^2 + b^2)$ ($alpha$ là góc giữa $dif arrow(E)$ và trục):
$ dif E_z = (k dif Q)/(s^2 + b^2) cos alpha = (k b sigma 2 pi s dif s)/(s^2 + b^2)^(3\/2). $
  ],
  fig(ve-giai-dia-3-8, caption: [Hai phần tử đối xứng của vành]),
)

*Bước 3 – Tích phân từ $s = 0$ đến $s = a$*, dùng $integral (s dif s)/(s^2 + b^2)^(3\/2) = -1/sqrt(s^2 + b^2)$:
$ E = 2 pi k sigma b [-1/sqrt(s^2 + b^2)]_0^a = 2 pi k sigma (1 - b/sqrt(a^2 + b^2)) = sigma/(2 epsilon_0) (1 - b/sqrt(a^2 + b^2)). quad quad (1) $

*Bước 4 – Thay số.* $sqrt(a^2 + b^2) = sqrt(8^2 + 6^2) = 10 thin "cm"$ nên
$ E = (10^(-3))/(2 times 8.854 times 10^(-12)) (1 - 6/10) approx 2.26 times 10^7 thin "V/m". $
Vì $sigma > 0$ nên $arrow(E)$ hướng dọc theo trục, ra xa đĩa.

*b) Trường hợp $b -> 0$.* Khi đó $b\/sqrt(a^2 + b^2) -> 0$ nên từ (1):
$ E -> sigma/(2 epsilon_0), $
đúng biểu thức điện trường của mặt phẳng vô hạn tích điện đều. Ý nghĩa: ở rất gần đĩa, đĩa trông như rộng vô hạn.

*c) Trường hợp $b >> a$.* Đặt $x = a^2\/b^2 << 1$ và dùng $(1 + x)^(-1\/2) approx 1 - x\/2$:
$ b/sqrt(a^2 + b^2) = (1 + a^2/b^2)^(-1\/2) approx 1 - a^2/(2 b^2). $
Thay vào (1), với $Q = sigma pi a^2$ là điện tích của đĩa:
$ E approx sigma/(2 epsilon_0) dot a^2/(2 b^2) = (sigma pi a^2)/(4 pi epsilon_0 b^2) = (k Q)/b^2, $
đúng biểu thức điện trường của điện tích điểm $Q$ (điều phải chứng minh).
  ],
)

// source-id: P1/3.9; pdf: 13
#vp-question(
  [
    Một vỏ cầu gồm phần rỗng không tích điện bán kính $a$ và phần đặc được tích điện đều với mật độ điện khối $rho$ bán kính $b$. Hãy tính và biểu diễn bằng đồ thị cường độ điện trường $E$ do vỏ cầu này tạo ra ở các khoảng cách $r$ cách tâm của quả cầu từ $0$ đến $30 thin "cm"$. Biết rằng $rho = 10^(-6) thin "C/m"^3$, $a = 10 thin "cm"$ và $b = 20 thin "cm"$.
  ],
  type: "essay",
  num-style: _ => "3.9",
  source: [PDF gốc, trang 13],
  image: fig(ve-de-lop-cau-3-9),
  image-side: "right",
  sol: [
*Đối xứng và mặt Gauss.* Phân bố đối xứng cầu nên $arrow(E)$ có phương bán kính, độ lớn chỉ phụ thuộc $r$. Chọn mặt Gauss là mặt cầu tâm $O$ bán kính $r$:
$ E dot 4 pi r^2 = q_"trong"/epsilon_0 quad => quad E = q_"trong"/(4 pi epsilon_0 r^2). $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Miền (1): $r < a$.* Bên trong phần rỗng không có điện tích, $q_"trong" = 0$:
$ E = 0. $

*Miền (2): $a <= r <= b$.* Mặt Gauss chứa phần điện tích nằm giữa hai mặt cầu bán kính $a$ và $r$:
$ q_"trong" = rho dot 4/3 pi (r^3 - a^3) quad => quad E = rho/(3 epsilon_0) (r - a^3/r^2). $

*Miền (3): $r >= b$.* Mặt Gauss chứa toàn bộ điện tích:
$ q_"trong" = rho dot 4/3 pi (b^3 - a^3) quad => quad E = (rho (b^3 - a^3))/(3 epsilon_0 r^2). $
  ],
  fig(ve-giai-gauss-3-9, caption: [Ba mặt Gauss]),
)

#block(sticky: true)[*Thay số* ($r$ tính bằng m, $E$ tính bằng V/m):]
$ E(r) = cases(
  0 & "khi" r < 0.10,
  3.765 times 10^4 (r - 10^(-3)/r^2) & "khi" 0.10 <= r <= 0.20,
  263.5\/r^2 & "khi" r >= 0.20
) $

#align(center, table(
  columns: 8,
  align: center + horizon,
  inset: 5pt,
  stroke: 0.4pt + luma(60%),
  [$r$ (cm)], [$0$ – $10$], [$12.5$], [$15$], [$17.5$], [$20$], [$25$], [$30$],
  [$E$ (kV/m)], [$0$], [$2.30$], [$3.97$], [$5.36$], [$6.59$], [$4.22$], [$2.93$],
))

#align(center, fig(ve-giai-do-thi-3-9, caption: [Đồ thị $E(r)$ vẽ từ biểu thức của ba miền]))

*Nhận xét.*
- Điện trường liên tục tại $r = a$ ($E = 0$) và tại $r = b$ ($E approx 6.59 thin "kV/m"$).
- Trong miền (2), $dif E\/dif r > 0$ nên $E$ tăng; trong miền (3), $E$ giảm theo $1\/r^2$. Vậy $E$ cực đại tại $r = b$: $E_max approx 6.59 times 10^3 thin "V/m"$.
- $rho > 0$ nên $arrow(E)$ hướng ra xa tâm.
  ],
)

// source-id: P1/3.10; pdf: 13
#vp-question(
  [
    Một quả cầu rắn bán kính $R$ tích điện không đều với mật độ điện khối $rho = rho_s r\/R$, trong đó $rho_s$ là một hằng số và $r$ là khoảng cách tính đến tâm của quả cầu. Tính:
    #set enum(numbering: "a)")
    + điện tích toàn phần trên quả cầu?
    + cường độ điện trường bên trong và bên ngoài quả cầu?
  ],
  type: "essay",
  num-style: _ => "3.10",
  source: [PDF gốc, trang 13],
  image: fig(ve-de-cau-3-10),
  image-side: "right",
  sol: [
Mật độ điện tích chỉ phụ thuộc $r$ nên phân bố có đối xứng cầu. (Bài này trùng nội dung Bài 1.22; ở đây giải bằng định luật Gauss.)

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước chuẩn bị – Điện tích trong mặt cầu bán kính $r <= R$.* Chia thành các lớp cầu mỏng bán kính $s$, bề dày $dif s$, thể tích $4 pi s^2 dif s$:
$ dif q = rho(s) 4 pi s^2 dif s = (4 pi rho_s)/R s^3 dif s, $
$ q(r) = (4 pi rho_s)/R integral_0^r s^3 dif s = (pi rho_s r^4)/R. quad (1) $

*a) Điện tích toàn phần.* Thay $r = R$:
$ Q = q(R) = pi rho_s R^3. $
  ],
  fig(ve-giai-lop-cau-3-10, caption: [Lớp cầu mỏng và mặt Gauss]),
)

#block(sticky: true)[*b) Cường độ điện trường*]

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
Mặt Gauss là mặt cầu tâm $O$, bán kính $r$: $E dot 4 pi r^2 = q_"trong"\/epsilon_0$.

- Bên trong, $r <= R$: $q_"trong" = q(r)$ cho bởi (1):
$ E = (pi rho_s r^4)/R dot 1/(4 pi epsilon_0 r^2) = (rho_s r^2)/(4 epsilon_0 R). $
- Bên ngoài, $r >= R$: $q_"trong" = Q = pi rho_s R^3$:
$ E = Q/(4 pi epsilon_0 r^2) = (rho_s R^3)/(4 epsilon_0 r^2). $
  ],
  fig(ve-giai-do-thi-3-10, caption: [Đồ thị $E(r)$ ($rho_s > 0$)]),
)

*Kiểm tra.* Tại $r = R$ cả hai biểu thức cho $E = rho_s R\/(4 epsilon_0)$, điện trường liên tục. Nếu $rho_s > 0$ thì $arrow(E)$ hướng ra xa tâm; nếu $rho_s < 0$ thì hướng vào tâm và độ lớn tính với $abs(rho_s)$.
  ],
)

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

// source-id: P1/3.12; pdf: 13
#vp-question(
  [
    Hai ống trụ dài, mỏng đồng trục với bán kính $R_1$ và $R_2$ ($R_1 < R_2$) được tích điện bằng nhau với mật độ điện dài lần lượt là $-lambda$ và $lambda$. Hãy tìm cường độ điện trường tại $r < R_1$; $R_1 < r < R_2$ và $r > R_2$ với $r$ là khoảng cách theo đường bán kính tính từ trục của các hình trụ.
  ],
  type: "essay",
  num-style: _ => "3.12",
  source: [PDF gốc, trang 13],
  image: fig(ve-de-hai-ong-3-12),
  image-side: "right",
  sol: [
*Đối xứng và mặt Gauss.* Các ống dài nên $arrow(E)$ có phương bán kính, độ lớn chỉ phụ thuộc $r$. Gọi $E_r$ là hình chiếu của $arrow(E)$ lên phương bán kính (chiều dương hướng ra xa trục). Chọn mặt Gauss là trụ kín đồng trục bán kính $r$, dài $l$; điện thông qua hai đáy bằng không:
$ E_r dot 2 pi r l = q_"trong"/epsilon_0. $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Miền $r < R_1$.* Mặt Gauss không chứa điện tích, $q_"trong" = 0$:
$ E = 0. $

*Miền $R_1 < r < R_2$.* Mặt Gauss chỉ chứa ống trong, $q_"trong" = -lambda l$:
$ E_r = -lambda/(2 pi epsilon_0 r), quad E = lambda/(2 pi epsilon_0 r) quad (lambda > 0). $
$E_r < 0$ nên $arrow(E)$ hướng vào trục, tức từ ống ngoài (dương) đến ống trong (âm).

*Miền $r > R_2$.* Mặt Gauss chứa cả hai ống, $q_"trong" = -lambda l + lambda l = 0$:
$ E = 0. $
  ],
  fig(ve-giai-hai-ong-3-12, caption: [Ba mặt Gauss (mặt cắt ngang)]),
)

*Kết luận.*
$ E_r = cases(0 & "khi" r < R_1, -lambda\/(2 pi epsilon_0 r) & "khi" R_1 < r < R_2, 0 & "khi" r > R_2) $
Điện trường chỉ tồn tại trong khe giữa hai ống, giống như trong một tụ điện trụ. Tại $R_1$ và $R_2$, $E$ gián đoạn vì có các lớp điện tích mặt.
  ],
)

// source-id: P1/3.13; pdf: 13–14
#vp-question(
  [
    Biết rằng từ định lý Gauss dễ dàng thu được biểu thức $E = sigma\/2 epsilon_0$ của cường độ điện trường trong chân không gây bởi một mặt phẳng vô hạn mang điện đều. Lấy một điểm $P$, ở cách xa mặt phẳng một khoảng $b$ (hình vẽ). Lấy chân của đường thẳng vuông góc hạ từ điểm $P$ xuống mặt phẳng làm tâm, vẽ một vòng tròn bán kính $a$. Tìm giá trị của $a$ khi giá trị của cường độ điện trường tại $P$ do các điện tích chứa trong vòng tròn trên gây ra bằng một nửa cường độ điện trường toàn phần. Xác định $r$ ứng với giá trị $a$ đó và góc $theta.alt$ tạo bởi $r$ và $b$.
  ],
  type: "essay",
  num-style: _ => "3.13",
  source: [PDF gốc, trang 13–14],
  image: fig(ve-de-mat-phang-3-13),
  image-side: "right",
  sol: [
Phần điện tích nằm trong vòng tròn bán kính $a$ chính là một đĩa tròn tích điện đều $sigma$, và $P$ nằm trên trục của đĩa, cách tâm khoảng $b$.

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 1 – Điện trường do đĩa gây ra tại $P$.* Theo Bài 3.8:
$ E_"đĩa" = sigma/(2 epsilon_0) (1 - b/sqrt(a^2 + b^2)). $
Cho $a -> infinity$ được điện trường của cả mặt phẳng $E = sigma\/(2 epsilon_0)$, đúng như đề cho.

*Bước 2 – Điều kiện của đề.* $E_"đĩa" = E\/2$:
$ sigma/(2 epsilon_0) (1 - b/sqrt(a^2 + b^2)) = 1/2 dot sigma/(2 epsilon_0) quad => quad b/sqrt(a^2 + b^2) = 1/2. $
$ => a^2 + b^2 = 4 b^2 quad => quad a = sqrt(3) thin b approx 1.73 thin b. $
  ],
  fig(ve-giai-mat-phang-3-13, caption: [Phần đĩa gây ra nửa điện trường]),
)

*Bước 3 – Tìm $r$ và $theta.alt$.* $r$ là khoảng cách từ $P$ đến mép vòng tròn:
$ r = sqrt(a^2 + b^2) = sqrt(3 b^2 + b^2) = 2 b, quad quad cos theta.alt = b/r = 1/2 quad => quad theta.alt = 60 degree. $

*Đáp số:* $a = sqrt(3) thin b$; $r = 2b$; $theta.alt = 60 degree$.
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

// source-id: P1/3.15; pdf: 14
#vp-question(
  [
    Một quả cầu bán kính $R = 0.160 thin "m"$ có vỏ cách điện và điện tích phân bố đều với mật độ điện khối $rho = +7.20 times 10^(-9) thin "C/m"^3$. Một vật nhỏ được xem là điện tích điểm (điện tích $q = 3.40 times 10^(-6) thin "C"$) được thả cho chuyển động tự do ngay tại bề mặt quả cầu. Công mà lực điện trường của quả cầu thực hiện để di chuyển vật ra xa quả cầu là bao nhiêu?
  ],
  type: "essay",
  num-style: _ => "3.15",
  source: [PDF gốc, trang 14],
  image: fig(ve-de-cau-3-15),
  image-side: "right",
  image-ratio: 0.45,
  sol: [
Hiểu “ra xa quả cầu” là ra rất xa ($r -> infinity$). Quả cầu và vật cùng mang điện dương nên đẩy nhau.

*Bước 1 – Điện tích của quả cầu.*
$ Q = rho dot 4/3 pi R^3 = 7.20 times 10^(-9) times 4/3 pi times 0.160^3 approx 1.24 times 10^(-10) thin "C". $

#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  [
*Bước 2 – Điện trường bên ngoài.* Mặt Gauss là mặt cầu bán kính $r >= R$ chứa toàn bộ $Q$:
$ E dot 4 pi r^2 = Q/epsilon_0 quad => quad E = (k Q)/r^2. $

*Bước 3 – Công của lực điện* khi vật đi từ $r = R$ ra vô cực, dọc theo bán kính:
$ A = integral_R^infinity q E dif r = k q Q integral_R^infinity (dif r)/r^2 = (k q Q)/R. $
  ],
  fig(ve-giai-cau-3-15, caption: [Vật bị đẩy ra xa]),
)
$ A = (8.99 times 10^9 times 3.40 times 10^(-6) times 1.235 times 10^(-10))/0.160 approx 2.36 times 10^(-5) thin "J". $

*Kiểm tra bằng điện thế:* $V(R) = k Q\/R approx 6.94 thin "V"$, nên $A = q [V(R) - V(infinity)] = 3.40 times 10^(-6) times 6.94 approx 2.36 times 10^(-5) thin "J"$.

*Đáp số:* $A approx 2.36 times 10^(-5) thin "J"$. Công dương; nếu vật được thả không vận tốc đầu và chỉ chịu lực điện thì đây cũng là động năng của vật ở rất xa.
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
