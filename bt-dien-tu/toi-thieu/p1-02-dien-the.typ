// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/02-dien-the.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
#import "../hinh/hinh-02-dien-the.typ": *

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P1/2.4; pdf: 7
#vp-question(
  [
Tam giác $A B C$ vuông ở $A$, góc $B=60 degree$, $B C=6 thin "cm"$, $U_(B C)=120 thin "V"$. Điện trường đều song song $B A$, chiều từ $B$ tới $A$.
  ],
  type: "essay",
  num-style: _ => "2.4",
  source: [PDF gốc, trang 7],
  listEs: (
    [Tìm $U_(A C)$, $U_(B A)$, $E$.],
    [Đặt thêm tại $C$ điện tích $q=9 times 10^(-10) thin "C"$; tìm trường tổng hợp tại $A$.],
  ),
  image: fig(ve-de-tam-giac-abc-2-4),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        (a) $B A=B C cos 60 degree=0.030 thin "m"$, $A C=B C sin 60 degree=0.05196 thin "m"$. Vì $A C$ vuông góc điện trường, $V_A=V_C$, nên $U_(A C)=0$, $U_(B A)=120 thin "V"$.
        $ E=U_(B A)/(B A)=120/0.030=4000 thin "V/m". $
        (b) Chọn $+x$ theo $B A$, $+y$ theo $A C$. Trường do $q$ tại $A$ hướng từ $C$ về $A$ (chiều $-y$), có độ lớn $E_q=(k q)/(A C)^2 approx 2997 thin "V/m"$. Vì vậy:
        $ arrow(E)_"tổng"=(4000 arrow(i)-2997 arrow(j)) thin "V/m", quad E_"tổng" approx 5.00 times 10^3 thin "V/m". $
        Hướng lệch xuống so với $B A$ một góc $arctan(2997/4000) approx 36.8 degree$.
      ],
      fig(ve-giai-tam-giac-abc-2-4, caption: [Tổng hợp điện trường tại $A$]),
    )
  ],
)

// source-id: P1/2.6; pdf: 7
#vp-question(
  [
Hạt alpha có điện tích $+2e$, khối lượng $6.64 times 10^(-27) thin "kg"$, từ rất xa bay thẳng tới hạt nhân vàng $+79e$ đứng yên với $v_0=2.00 times 10^7 thin "m/s"$. Tìm khoảng cách gần nhất trước khi bật ngược.
  ],
  type: "essay",
  num-style: _ => "2.6",
  source: [PDF gốc, trang 7],
  image: fig(ve-de-rutherford-2-6),
  image-side: "right",
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        Với va chạm trực diện, tại điểm gần nhất động năng bằng không. Lấy thế năng ở vô cực bằng không:
        $ (m_alpha v_0^2)/2=(k(2e)(79e))/r_("min") => r_("min")=(316k e^2)/(m_alpha v_0^2) approx 2.75 times 10^(-14) thin "m". $
        Đây là khoảng cách giữa hai tâm hạt nhân; đã bỏ qua độ giật lùi của hạt nhân vàng theo đề.
      ],
      fig(ve-giai-rutherford-2-6, caption: [Khoảng cách gần nhất $r_("min")$]),
    )
  ],
)

// source-id: P1/2.9; pdf: 7–8
#vp-question(
  [
Thanh trên trục $z$ từ $-d$ đến $d$, mang đều $Q>0$, $lambda=Q/(2d)$. Chọn điện thế ở vô cực bằng không.
  ],
  type: "essay",
  num-style: _ => "2.9",
  source: [PDF gốc, trang 7–8],
  image: fig(ve-de-thanh-truc-z-2-9),
  image-side: "right",
  listEs: (
    [Tìm $V(z)$ với $z>d$.],
    [Tìm độ đổi thế năng khi electron đi từ $4d$ đến $3d$.],
    [Electron bắt đầu từ nghỉ tại $4d$, tìm vận tốc ở $3d$.],
  ),
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        (a) Khoảng cách tới phần tử ở $s$ là $z-s$, do đó
        $ V(z)=(k Q)/(2d) integral_(-d)^d (dif s)/(z-s)=(k Q)/(2d) ln (z+d)/(z-d). $
        (b) $V(4d)=(k Q)/(2d) ln 5/3$, $V(3d)=(k Q)/(2d) ln 2$, nên
        $ Delta W=-e[V(3d)-V(4d)]=-(k e Q)/(2d)ln(6/5)<0. $
        (c) Bảo toàn năng lượng: $(m_e v^2)/2=-Delta W$, vậy $v=sqrt((k e Q)/(m_e d)ln(6/5))$, hướng về phía thanh. Nếu có tốc độ đầu khác không, cộng $v_0^2$ dưới căn.
      ],
      fig(ve-giai-thanh-truc-z-2-9, caption: [Phần tử $dif s$ và dịch chuyển]),
    )
  ],
)

// source-id: P1/2.11; pdf: 8
#vp-question(
  [
Điện thế $V=a(x^2+y^2)+b z^2$, $a,b>0$.
  ],
  type: "essay",
  num-style: _ => "2.11",
  source: [PDF gốc, trang 8],
  image: fig(ve-de-ellipsoid-2-11),
  image-side: "right",
  listEs: (
    [Tìm vector điện trường và độ lớn.],
    [Mô tả mặt đẳng thế.],
    [Mô tả mặt có $E$ không đổi.],
  ),
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        (a) Lấy gradient:
        $ arrow(E)=-2a x arrow(i)-2a y arrow(j)-2b z arrow(k), quad E=2sqrt(a^2(x^2+y^2)+b^2z^2). $
        (b) Mặt đẳng thế $V=V_0>0$: $a(x^2+y^2)+b z^2=V_0$, là ellipsoid tròn xoay quanh $O z$, bán trục ngang $sqrt(V_0\/a)$, bán trục dọc $sqrt(V_0\/b)$. Nếu $a=b$, đó là mặt cầu.

        (c) Mặt $E=E_0>0$: $4a^2(x^2+y^2)+4b^2 z^2=E_0^2$, cũng là ellipsoid tròn xoay quanh $O z$, bán trục ngang $E_0\/(2a)$, bán trục dọc $E_0\/(2b)$. Với giá trị bằng không, cả hai họ suy biến thành gốc tọa độ.
      ],
      fig(ve-giai-ellipsoid-2-11, caption: [Mặt đẳng thế và $arrow(E)$]),
    )
  ],
)

// source-id: P1/2.12; pdf: 8
#vp-question(
  [
Hai bản vuông cạnh $3.0 thin "cm"$, cách $5.0 thin "mm"$, mang điện trái dấu, $U=25.0 thin "V"$; bỏ qua mép. Tìm
  ],
  type: "essay",
  num-style: _ => "2.12",
  source: [PDF gốc, trang 8],
  image: fig(ve-de-hai-ban-vuong-2-12),
  image-side: "right",
  listEs: (
    [điện tích mỗi bản;],
    [điện trường;],
    [tốc độ electron đi từ nghỉ ở bản âm tới bản dương.],
  ),
  sol: [
    #grid(
      columns: (1fr, auto),
      gutter: 14pt,
      [
        (a) Điện trường giữa hai bản $E=U/d=5.00 times 10^3 thin "V/m"$; mật độ điện mặt $sigma=epsilon_0 E$, diện tích $A=(0.030)^2 thin "m"^2$:
        $ abs(Q)=epsilon_0 E A=3.98 times 10^(-11) thin "C". $

        (b) $E=5.00 times 10^3 thin "V/m"$, hướng từ bản dương tới bản âm.

        (c) Electron tăng động năng $e U$, nên $v=sqrt((2e U)/m_e)=2.97 times 10^6 thin "m/s"$.
      ],
      fig(ve-giai-hai-ban-vuong-2-12, caption: [Gia tốc của electron]),
    )
  ],
)
