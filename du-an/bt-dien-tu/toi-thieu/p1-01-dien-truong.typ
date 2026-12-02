// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/01-dien-truong.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../../vietphys.typ": *
#import "../hinh/hinh-01-dien-truong.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P1/1.1; pdf: 2
#vp-question(
  [
    Một quả cầu nhỏ có khối lượng $m = 7.5 thin "g"$ và có điện tích $q_1 = 32 thin "nC"$ nối với $1$ lò xo và treo thẳng đứng như hình. Quả cầu thứ hai có cùng khối lượng và có điện tích $q_2 = -58 thin "nC"$ nằm phía dưới cách quả cầu thứ nhất một khoảng $d = 2 thin "cm"$.
    #set enum(numbering: "a)")
    + Tìm lực kéo của lò xo.
    + Nếu lò xo chịu được lực kéo cực đại là $0.18 thin "N"$, xác định giá trị tối thiểu của $d$ để lò xo còn tuân theo định luật Hooke.
  ],
  type: "essay",
  num-style: _ => "1.1",
  source: [PDF gốc, trang 2],
  image: fig(ve-lo-xo-1-1(hien-luc: false)),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        Hai điện tích trái dấu hút nhau nên lực điện tác dụng lên quả cầu trên hướng thẳng đứng xuống dưới.

        Quả cầu trên chịu tác dụng của ba lực: trọng lực $arrow(P)$, lực điện $arrow(F)_đ$ và lực đàn hồi của lò xo $arrow(F)_("đh")$. Khi quả cầu cân bằng:
        $ arrow(F)_("đh") + arrow(P) + arrow(F)_đ = arrow(0). $
        Chiếu lên phương thẳng đứng (chiều dương hướng lên):
        $ F_("đh") - m g - k abs(q_1 q_2)/d^2 = 0 => F_("đh") = m g + k abs(q_1 q_2)/d^2. $

        (a) Với $d = 2 thin "cm" = 0.02 thin "m"$:
        $F_đ = 0.0417 thin "N"$, $P = m g = 0.0736 thin "N"$, do đó lực kéo tác dụng lên lò xo là
        $ F_("đh") = P + F_đ = 0.115 thin "N". $

        (b) Điều kiện lò xo chịu được lực kéo tối đa $F_("đh,max") = 0.18 thin "N"$:
        $ m g + k abs(q_1 q_2)/d^2 <= F_("đh,max") $
        $ => d >= sqrt((k abs(q_1 q_2))/(F_("đh,max") - m g)) = 0.0125 thin "m" = 1.25 thin "cm". $
        Vậy khoảng cách nhỏ nhất giữa hai quả cầu là $d_("min") = 1.25 thin "cm"$.
      ],
      fig(ve-lo-xo-1-1(hien-luc: true), caption: [Sơ đồ lực]),
    )
  ],
)

// source-id: P1/1.4; pdf: 2
#vp-question(
  [
    1) Một phân tử DNA (axit deoxyribonucleic) có chiều dài là $2.17 thin "μm"$. Phần đuôi của phân tử bị ion hóa đơn lẻ thành một đầu mang điện tích âm ($-e$), đầu còn lại mang điện tích dương. Phân tử xoắn ốc hoạt động như một lò xo và nén $1%$ sau khi bị tích điện. Xác định “độ cứng $k$” của phân tử.

    2) Ba điện tích điểm nằm ở ba góc của tam giác đều như hình.
    #set enum(numbering: "a.")
    + Tìm cường độ và hướng của điện trường ở điểm có điện tích $2 thin "μC"$.
    + Điện trường sẽ bị ảnh hưởng như thế nào nếu điện tích ở điểm đó tăng lên gấp đôi?
  ],
  type: "essay",
  num-style: _ => "1.4",
  source: [PDF gốc, trang 2],
  image: fig(ve-tam-giac-1-4),
  image-side: "right",
  sol: [
    (1) Độ co $Delta L=0.01L$, khoảng cách hai điện tích sau co là $0.99L$. Cân bằng lực đàn hồi và lực hút tĩnh điện giữa hai đầu:
    $ k_s Delta L=(k e^2)/(0.99L)^2 => k_s approx 2.30 times 10^(-9) thin "N/m". $
    Nếu lấy khoảng cách gần đúng bằng $L$, được $2.26 times 10^(-9) thin "N/m"$.

    #align(center, fig(ve-dna-1-4, caption: [Sơ đồ cân bằng lực trên phân tử DNA.]))

    #grid(
      columns: (1fr, auto),
      gutter: 12pt,
      [
        (2a) Chọn $+x$ sang phải, $+y$ lên trên.
        Lực do $q_2 = -4 thin mu"C"$ hút $q_1 = 2 thin mu"C"$ hướng theo chiều $+x$:
        $ F_(2 1) = k (abs(q_1 q_2))/a^2 = 0.288 thin "N". $
        Lực do $q_3 = 7 thin mu"C"$ đẩy $q_1 = 2 thin mu"C"$ hướng chếch xuống dưới (góc $240 degree$ so với $+x$):
        $ F_(3 1) = k (abs(q_1 q_3))/a^2 = 0.503 thin "N". $
        Tổng hợp lực tác dụng lên $q_1$: $arrow(F) = arrow(F)_(2 1) + arrow(F)_(3 1) = q_1 arrow(E)$.
        Chiếu lên các trục:
        $ F_x = F_(2 1) - F_(3 1) cos 60 degree = 0.036 thin "N" => E_x = F_x / q_1 = 1.80 times 10^4 thin "N/C", $
        $ F_y = -F_(3 1) sin 60 degree = -0.436 thin "N" => E_y = F_y / q_1 = -2.18 times 10^5 thin "N/C". $
        Độ lớn điện trường $E = sqrt(E_x^2 + E_y^2) approx 2.19 times 10^5 thin "N/C"$, hợp với chiều $+x$ một góc $85.3 degree$ hướng xuống dưới.

        (2b) Điện trường ngoài không phụ thuộc vào điện tích thử $q_1$ nên $arrow(E)$ giữ nguyên; lực tác dụng lên điện tích thử $arrow(F) = q_1 arrow(E)$ tăng gấp đôi.
      ],
      fig(ve-luc-tam-giac-1-4, caption: [Sơ đồ lực tác dụng lên $q_1$]),
    )
  ],
)

// source-id: P1/1.8; pdf: 3
#vp-question(
  [
    Một chùm proton chuyển động với tốc độ ban đầu $v_0 = 9550 thin "m/s"$ được chiếu tới một vùng điện trường đều có độ lớn $E = 720 thin "N/C"$, vecto vận tốc hợp với phương ngang góc $theta$. Chùm proton đập vào mục tiêu cách vị trí ban đầu $1.27 thin "mm"$. Hãy xác định:
  ],
  type: "essay",
  num-style: _ => "1.8",
  source: [PDF gốc, trang 3],
  image: fig(ve-nem-proton-1-8),
  image-side: "right",
  listEs: (
    [Các góc $theta$ sao cho chùm proton đến điểm mục tiêu nói trên.],
    [Thời gian chuyển động đối với từng góc chiếu nói trên.],
  ),
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        Gia tốc hướng xuống $a=(e E)/m_p=6.89 times 10^10 thin "m/s"^2$. Phương trình chuyển động:
        $ x=v_0 cos theta t, quad y=v_0 sin theta t-a t^2/2. $
        Cho $y=0$ ở lần trở lại: $t=(2 v_0 sin theta)/a$, nên $D=(v_0^2 sin 2theta)/a$.
        $ sin(2theta)=a D/v_0^2 approx 0.960, quad theta_1 approx 36.9 degree, quad theta_2 approx 53.1 degree. $
        Từ $t=D/(v_0 cos theta)$, được $t_1 approx 1.66 times 10^(-7) thin "s"$ và $t_2 approx 2.22 times 10^(-7) thin "s"$. Chữ “photon” trong ý (a) của nguồn được hiểu là proton theo toàn bộ dữ kiện.
      ],
      fig(ve-giai-nem-proton-1-8, caption: [Hai quỹ đạo tới mục tiêu]),
    )
  ],
)

// source-id: P1/1.9; pdf: 3
#vp-question(
  [
    Một electron chuyển động với tốc độ ban đầu là $v_0 = 1.6 times 10^6 thin "m/s"$ bay vào hai tấm bảng, ở giữa là điện trường hướng từ trên xuống (như hình) và bên ngoài tấm bảng điện trường bằng $0$. Electron xuất phát tại vị trí chính giữa hai tấm bảng.
  ],
  type: "essay",
  num-style: _ => "1.9",
  source: [PDF gốc, trang 3],
  image: fig(ve-hai-ban-1-9),
  image-side: "right",
  listEs: (
    [Nếu electron di chuyển đến vị trí mép ngoài của tấm bảng phía trên, hãy tính độ lớn cường độ điện trường.],
    [Giả sử thay thế electron bằng proton với cùng tốc độ ban đầu là $v_0$. Proton có va chạm với một trong hai tấm bảng hay không? Nếu proton không va chạm với tấm bảng, hãy xác định quãng đường dịch chuyển và hướng chuyển động trên phương thẳng đứng của proton trước khi ra khỏi tấm bảng.],
    [So sánh quỹ đạo chuyển động của electron và proton sau đó giải thích sự khác biệt đó.],
    [Trong trường hợp này, ta có thể bỏ qua sự ảnh hưởng của trọng lực tác dụng lên từng hạt hay không?],
  ),
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        (a) Thời gian trong bản $t=L/v_0=1.25 times 10^(-8) thin "s"$. Electron gia tốc hướng lên; khi tới mép bản trên:
        $ d/2=(e E t^2)/(2 m_e) quad => quad
        E=(m_e d v_0^2)/(e L^2) approx 364 thin "V/m". $

        (b) Proton gia tốc xuống. Độ lệch khi ra khỏi bản:
        $ abs(y_p)=(e E t^2)/(2 m_p)=m_e/m_p dot d/2 approx 2.72 thin "μm"<d/2. $
        Proton không chạm bản. $v_(y,p)=-(e E t)/m_p approx -436 thin "m/s"$, hướng chuyển động lệch xuống dưới phương ngang góc $arctan(abs(v_(y,p))\/v_0) approx 0.0156 degree$.

        (c) Trong điện trường, cả hai quỹ đạo là parabol: $y = (q E_y)/(2 m v_0^2) x^2$. Electron lệch lên, proton lệch xuống; tại cùng $x$, độ lệch của proton nhỏ hơn $m_p/m_e approx 1837$ lần. Sau khi ra khỏi vùng trường, chúng chuyển động thẳng theo tiếp tuyến nếu bỏ qua trọng lực; electron lý tưởng đi sát mép bản.

        (d) $a_e=6.40 times 10^13 thin "m/s"^2$, $a_p approx 3.49 times 10^10 thin "m/s"^2$, đều lớn hơn $g$ rất nhiều. Bỏ qua trọng lực trong thời gian xét là phù hợp.
      ],
      fig(ve-giai-hai-ban-1-9, caption: [So sánh quỹ đạo]),
    )
  ],
)

// source-id: P1/1.10; pdf: 4
#vp-question(
  [
    Xét hai điện tích có độ lớn lần lượt là $2.50 thin "μC"$ và $-3.50 thin "μC"$, chúng lần lượt được đặt cố định tại gốc tọa độ và $x = 0.600 thin "m"$ như hình vẽ. Xác định vị trí trên trục $x$ sao cho lực tác dụng lên điện tích $+q$ bằng không.
  ],
  type: "essay",
  num-style: _ => "1.10",
  source: [PDF gốc, trang 4],
  image: fig(ve-dien-tich-truc-x-1-10),
  image-side: "right",
  sol: [
    Giữa hai điện tích, hai điện trường cùng chiều nên không triệt tiêu. Phía phải điện tích âm, trường của điện tích âm vừa gần hơn vừa mạnh hơn nên cũng không thể triệt tiêu. Đặt điểm cần tìm ở $x=-s$, $s>0$:
    $ k 2.50/s^2=k 3.50/(s+0.600)^2 => s=0.600/(sqrt(3.50/2.50)-1)=3.27 thin "m". $
    Vậy $x=-3.27 thin "m"$.

    #align(center, fig(ve-giai-dien-tich-truc-x-1-10, caption: [Sơ đồ vị trí cân bằng và các vecto điện trường trên trục $x$.]))
  ],
)

// source-id: P1/1.12; pdf: 4
#vp-question(
  [
    Một thanh tích điện đều dương $Q$ nằm dọc theo chiều dương của trục $O y$ ở giữa hai điểm $y = 0$ và $y = a$. Một điện tích âm $-q$ nằm trên chiều dương của trục $O x$, cách $O$ một đoạn là $x$.
  ],
  type: "essay",
  num-style: _ => "1.12",
  source: [PDF gốc, trang 4],
  listEs: (
    [Tìm vector cường độ điện trường tạo bởi thanh $Q$ tại các điểm nằm trên chiều dương của trục $O x$.],
    [Tìm vecto lực do thanh $Q$ tác dụng lên $q$.],
    [Chứng minh rằng khi $x >> a$, $F_x approx - (Q q)/(4 pi epsilon_0 x^2)$ và $F_y approx + (Q q a)/(8 pi epsilon_0 x^3)$. Giải thích tại sao lại thu được kết quả trên.],
  ),
  image: fig(ve-de-thanh-1-12),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        Phần tử tại $(0, y)$ mang điện tích $dif q = (Q/a) dif y$ gây trường $dif arrow(E) = k (Q/a) dif y (x arrow(i) - y arrow(j))/(x^2 + y^2)^(3\/2)$. Lấy tích phân $0$ đến $a$:
        $ E_x = (k Q)/(x sqrt(x^2 + a^2)), quad E_y = (k Q)/a (1/sqrt(x^2 + a^2) - 1/x). $
        Vậy $F_x = -q E_x < 0$, $F_y = -q E_y > 0$: vector lực $arrow(F) = -q arrow(E)$ hướng về phía thanh.

        Khi $a/x$ nhỏ, $(1 + a^2/x^2)^(-1\/2) approx 1 - a^2/(2 x^2)$, nên
        $ F_x approx - (k Q q)/x^2, quad F_y approx (k Q q a)/(2 x^3). $
        Ở xa, thanh gần tương đương điện tích $Q$ tại trung điểm $(0, a\/2)$; thành phần ngang là bậc $x^(-2)$, thành phần đứng nhỏ hơn một thừa số $a/(2 x)$.
      ],
      fig(ve-giai-thanh-1-12, caption: [Phân tích trường và lực]),
    )
  ],
)

// source-id: P1/1.13; pdf: 4
#vp-question(
  [
    Một hình bán nguyệt có bán kính $a$, nằm trong góc phần tư thứ nhất và thứ hai, với gốc tọa độ đặt tại tâm. Điện tích dương $Q$ được phân bố đều ở nửa bên trái của hình, và điện tích âm $-Q$ được phân bố đều ở nửa còn lại. Xác định vector cường độ điện trường tại tâm của hình do các phân bố điện tích gây ra.
  ],
  type: "essay",
  num-style: _ => "1.13",
  source: [PDF gốc, trang 4],
  image: fig(ve-de-ban-nguyet-1-13),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 12pt,
      [
        Hiểu “hình bán nguyệt” là dây mảnh uốn thành nửa đường tròn; mỗi nửa cung dài $pi a\/2$, nên $abs(lambda) = (2 Q)/(pi a)$.

        Hai phần tử vi phân đối xứng qua trục $O y$ gây các thành phần đứng đối nhau nên triệt tiêu ($E_y = 0$), còn các thành phần ngang cùng hướng sang phải ($+x$).

        Với góc $theta$ tính từ chiều dương trục $O x$:
        $ E_x = 2 integral_0^(pi\/2) k/a^2 (2 Q / pi) cos theta dif theta = (4 k Q)/(pi a^2). $
        Vector điện trường tổng hợp tại tâm $O$: $arrow(E) = (4 k Q)/(pi a^2) arrow(i)$.
      ],
      fig(ve-giai-ban-nguyet-1-13, caption: [Đối xứng triệt tiêu và tổng hợp]),
    )
  ],
)

// source-id: P1/1.15; pdf: 4–5
#vp-question(
  [
    Điện tích $q_1 = 3.5 times 10^(-8) thin "C"$ phân bố đều trên một thanh kim loại mảnh dài $l = 8 thin "cm"$, tác dụng một lực $F = 1.2 times 10^(-4) thin "N"$ lên một điện tích điểm $q_2$. Điện tích $q_2$ đặt trên đường thẳng kéo dài của thanh kim loại, cách trung điểm của thanh một đoạn $r = 6 thin "cm"$.
  ],
  type: "essay",
  num-style: _ => "1.15",
  source: [PDF gốc, trang 4–5],
  listEs: (
    [Xác định độ lớn của điện tích điểm $q_2$.],
    [Hỏi với khoảng cách $r$ bằng bao nhiêu thì bắt đầu xem $q_1$ như điện tích điểm, cách $q_2$ một khoảng $r$ mà sai số không vượt quá $1%$.],
  ),
  image: fig(ve-de-thanh-1-15),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        (a) Dùng giả thiết điện tích phân bố đều mà đề đã cho, bỏ qua sự phân bố lại điện tích trên thanh kim loại. Khoảng cách từ điểm xét đến hai đầu thanh lần lượt là $r - l/2$ và $r + l/2$. Điện trường do thanh $q_1$ gây ra tại vị trí đặt $q_2$:
        $ E = integral_(-l\/2)^(l\/2) (k dif q_1)/(r - x)^2 = (k q_1)/(r^2 - l^2/4). $
        #block(breakable: false)[
          Từ $F = abs(q_2) E$, độ lớn của điện tích điểm $q_2$:
          $ abs(q_2) = (F (r^2 - l^2/4))/(k q_1) approx 7.63 times 10^(-10) thin "C". $
          Chỉ từ độ lớn lực $F$ chưa thể xác định dấu của $q_2$.
        ]

        (b) Khi xem thanh như điện tích điểm đặt tại trung điểm ($E_0 = (k q_1)/r^2$), sai số tương đối so với $E$:
        $ (E - E_0)/E = l^2/(4 r^2) <= 0.01 => r >= 5 l = 40 thin "cm". $
        (Nếu so với $E_0$, điều kiện là $r >= sqrt(101) l / 2 approx 40.2 thin "cm"$).
      ],
      fig(ve-giai-thanh-1-15, caption: [Phân tích khoảng cách đến hai đầu]),
    )
  ],
)

// source-id: P1/1.19; pdf: 5–6
#vp-question(
  [
    Tại một điểm người ta treo hai quả cầu nhỏ giống nhau có khối lượng riêng $rho_1$ bằng những sợi dây mảnh có độ dài bằng nhau. Khi hai quả cầu nhiễm điện bằng nhau về độ lớn và cùng dấu chúng đẩy nhau và dây treo hợp với nhau một góc $alpha_1$. Nhúng hệ thống vào một chất lỏng đồng chất không dẫn điện có khối lượng riêng $rho_2$, hằng số điện môi $epsilon$ thì thấy góc này nhỏ đi và bằng $alpha_2$.
  ],
  type: "essay",
  num-style: _ => "1.19",
  source: [PDF gốc, trang 5–6],
  listEs: (
    [Xác định biểu thức tính hằng số điện môi $epsilon$.],
    [Tính $epsilon$ cho trường hợp chất lỏng là dầu hỏa có $rho_2 = 800 thin "kg/m"^3$, khối lượng riêng của quả cầu là $rho_1 = 2.55 times 10^3 thin "kg/m"^3$, góc $alpha_1 = 60 degree$, $alpha_2 = 54 degree$.],
    [Trong thí nghiệm tương tự, với hai quả cầu làm bằng một chất có khối lượng riêng $rho_x$ người ta thấy $alpha_1 = alpha_2$. Cho rằng đã biết $epsilon$ và $rho$ của chất lỏng, hãy xác định $rho_x$.],
  ),
  image: fig(ve-de-hai-cau-1-19),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        Đặt $theta_i = alpha_i / 2$, thể tích mỗi quả cầu là $V$.
        - Trong không khí: $F_1 = P tan theta_1 = rho_1 V g tan theta_1$.
        - Trong chất lỏng: chịu thêm lực đẩy Archimedes $F_A = rho_2 V g$, trọng lượng biểu kiến $P' = P - F_A = (rho_1 - rho_2) V g$. Lực tĩnh điện:
        $ F_2 = (rho_1 - rho_2) V g tan theta_2. $

        (a) Vì $r_i = 2 L sin theta_i$, tỉ số lực Coulomb $F_2 / F_1 = (sin^2 theta_1)/(epsilon sin^2 theta_2)$. Suy ra:
        $ epsilon = rho_1/(rho_1 - rho_2) (tan theta_1)/(tan theta_2) (sin^2 theta_1)/(sin^2 theta_2). $

        (b) Thay số $rho_1 = 2.55 times 10^3 thin "kg/m"^3$, $rho_2 = 800 thin "kg/m"^3$, $alpha_1 = 60 degree$, $alpha_2 = 54 degree$:
        $ epsilon approx 2.00. $

        (c) Khi $theta_1 = theta_2$, ta có $epsilon = rho_x / (rho_x - rho_2)$, suy ra $rho_x = (epsilon rho_2) / (epsilon - 1)$ (với điều kiện $rho_x > rho_2$ để dây chúc xuống).
      ],
      fig(ve-giai-hai-cau-1-19, caption: [Cân bằng lực trong chất lỏng]),
    )
  ],
)
