// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-3-tu-truong/bai-tap.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
Quy ước hình phẳng: $+x$ sang phải, $+y$ lên trên, $+z$ hướng ra khỏi trang. Dấu chấm trong vòng tròn biểu diễn vector hướng ra, dấu nhân trong vòng tròn biểu diễn vector hướng vào. Dòng điện là dòng điện quy ước.

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P3/3.3; pdf: 21
#vp-question(
  [
Hai dây vô hạn vuông góc, dòng $I_1=2 thin "A"$, $I_2=3 thin "A"$, khoảng cách ngắn nhất $A B=2 thin "cm"$, $A M_1=A M_2=1 thin "cm"$. Tìm vector cảm ứng từ tại hai điểm trong hình.
  ],
  type: "essay",
  num-style: _ => "3.3",
  source: [PDF gốc, trang 21],
  image: figure(ve("hai-day-vuong"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Đặt $A=(0,0,0)$, dây 1 dọc $+y$, dây 2 qua $B=(0.02,0,0)$ vuông góc trang; $M_1=(-0.01,0,0)$, $M_2=(0.01,0,0)$. Trường dây 1 có độ lớn $mu_0 I_1/(2 pi times 0.01)=4.00 times 10^(-5) thin "T"$, hướng $+z$ tại $M_1$, $-z$ tại $M_2$.

Khoảng cách đến dây 2 là $0.03$ m và $0.01$ m nên các độ lớn trường là $2.00 times 10^(-5)$ T và $6.00 times 10^(-5)$ T. Nếu $I_2$ hướng ra trang ($+z$), cả hai trường này hướng xuống:
$ arrow(B)_(M_1)=(-2.00 arrow(j)+4.00 arrow(k)) times 10^(-5) thin "T", $
$ arrow(B)_(M_2)=(-6.00 arrow(j)-4.00 arrow(k)) times 10^(-5) thin "T". $
Độ lớn lần lượt $4.47 times 10^(-5)$ T và $7.21 times 10^(-5)$ T. Nếu $I_2$ hướng vào trang thì đổi dấu thành phần $arrow(j)$, còn thành phần $arrow(k)$ và độ lớn giữ nguyên.

#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Ký hiệu ở dây 2 trong bản gốc là dấu cộng trong vòng tròn, không phải dấu chấm/nhân chuẩn. Hai chiều khả dĩ đã được nêu rõ; không tự thay ký hiệu nguồn bằng một chiều chắc chắn.])
  ],
)

// source-id: P3/3.5; pdf: 21
#vp-question(
  [
Ba dây vô hạn tại $A,B,C$ thẳng hàng, $A B=B C=d=5 thin "cm"$. $I_1=I_2=I$ hướng vào trang, $I_3=2I$ hướng ra. Tìm điểm trên đoạn $A C$ có trường tổng bằng không.
  ],
  type: "essay",
  num-style: _ => "3.5",
  source: [PDF gốc, trang 21],
  image: figure(ve("ba-day"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Đặt $x$ từ $A$, nên các dây ở $0,d,2d$. Dùng dấu của khoảng cách có hướng để viết đồng thời các miền:
$ B_y=mu_0 I/(2 pi)(-1/x-1/(x-d)+2/(x-2d)). $
Với $x$ khác vị trí các dây, quy đồng và cho tử số bằng không được $3 d x-2d^2=0$, tức $x=2d/3=3.33 thin "cm"$. Điểm nằm giữa $A,B$, cách $B$ $1.67 thin "cm"$. Không có nghiệm khác trong $A C$.
  ],
)

// source-id: P3/3.6; pdf: 21
#vp-question(
  [
Dây vô hạn uốn góc $56 degree$, dòng $I=30 thin "A"$ đi về đỉnh theo nhánh trên rồi ra xa theo nhánh dưới. Điểm $A$ trên phân giác phía trong góc, cách đỉnh $a=5 thin "cm"$. Tìm vector cảm ứng từ.
  ],
  type: "essay",
  num-style: _ => "3.6",
  source: [PDF gốc, trang 21],
  image: figure(ve("day-gap"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Đặt $beta=28 degree$. Khoảng cách từ $A$ đến mỗi nhánh là $h=a sin beta$. Với mỗi dây bán vô hạn, công thức dây thẳng hữu hạn cho
$ B_1=mu_0 I/(4 pi h)(1+cos beta). $
Hai trường cùng hướng ra khỏi trang, do đó
$ B=2B_1=(mu_0 I)/(2 pi a sin beta)(1+cos beta)=(mu_0 I)/(2 pi a)cot(beta/2) approx 4.81 times 10^(-4) thin "T". $
Chiều đảo nếu đảo chiều dòng điện.
  ],
)

// source-id: P3/3.12; pdf: 22
#vp-question(
  [
Electron từ nghỉ được gia tốc bởi hiệu điện thế $U=100 thin "V"$ và $U=100 thin "kV"$. Tính tốc độ.
  ],
  type: "essay",
  num-style: _ => "3.12",
  source: [PDF gốc, trang 22],
  sol: [
Nếu động năng nhỏ so với năng lượng nghỉ, $e U=m_e v^2/2$ cho $v=sqrt(2e U/m_e)$. Với $100$ V, $v approx 5.93 times 10^6 thin "m/s"$, gần đúng phi tương đối tính rất tốt.

Với $100$ kV, cần dùng $e U=(gamma-1)m_e c^2$, $gamma=1/sqrt(1-v^2/c^2)$:
$ v=c sqrt(1-(1+(e U)/(m_e c^2))^(-2)) approx 1.64 times 10^8 thin "m/s" approx 0.548c. $
Ở đây $m_e c^2 approx 511 thin "keV"$. Công thức cổ điển cho $1.88 times 10^8$ m/s, lớn hơn kết quả tương đối tính khoảng $14%$ nên không thích hợp cho đáp số chính ở $100$ kV.
  ],
)

// source-id: P3/3.17; pdf: 24
#vp-question(
  [
Electron có động năng $W=1.64 times 10^(-16) thin "J"$, bay hợp đường sức $alpha=60 degree$ trong trường $B=5 times 10^(-3) thin "T"$. Cho $m=9.1 times 10^(-31) thin "kg"$, $abs(e)=1.6 times 10^(-19) thin "C"$. Tìm tốc độ, bán kính, chu kỳ và bước xoắn.
  ],
  type: "essay",
  num-style: _ => "3.17",
  source: [PDF gốc, trang 24],
  sol: [
Lực từ không sinh công nên tốc độ không đổi. Tách $v_(parallel)=v cos alpha$, $v_(perp)=v sin alpha$. Thành phần dọc trường chuyển động đều, thành phần ngang quay tròn:
$ v=sqrt(2W/m)=1.90 times 10^7 thin "m/s", $
$ r=(m v sin alpha)/(abs(e)B)=1.87 times 10^(-2) thin "m", quad T=(2 pi m)/(abs(e)B)=7.15 times 10^(-9) thin "s", $
$ h=v cos alpha T=6.78 times 10^(-2) thin "m". $
Năng lượng $W$ được hiểu là động năng trong mô hình phi tương đối tính.
  ],
)

// source-id: P3/3.22; pdf: 25
#vp-question(
  [
Electron bay từ trái sang phải với $v_0=6 times 10^7 thin "m/s"$ vào dải từ trường $B=0.005 thin "T"$, $m=9.1 times 10^(-31) thin "kg"$, $abs(e)=1.6 times 10^(-19) thin "C"$, bề rộng $d=5.91 thin "cm"$. Vận tốc vuông góc $B$. Tìm thời gian trong trường.
  ],
  type: "essay",
  num-style: _ => "3.22",
  source: [PDF gốc, trang 25],
  image: figure(ve("dai-tu-322"), kind: image, numbering: none, supplement: none),
  image-side: "right",
  sol: [
#vp-knowledge-box(type: "note", title: "Lưu ý về đề", content: [Nguồn nhắc “Hình bài 3.22” nhưng không có hình riêng trên trang. Hình trên dựng lại theo hình Bài 3.21 (vào vuông góc biên); nếu góc tới khác, cần bổ sung hình hoặc góc tới.])
#grid(columns: (1fr, auto), gutter: 14pt, [
Theo mô hình phi tương đối tính, $R=m v_0/(abs(e)B)=0.06825 thin "m"$, $omega=abs(e)B/m=8.79 times 10^8 thin "rad/s"$. Vì $d<R$, hạt đi ra biên đối diện trước khi quay được một phần tư vòng. Từ $d=R sin theta$,
$ theta=arcsin(d/R) approx 1.046 thin "rad", quad t=theta/omega approx 1.19 times 10^(-9) thin "s". $
Lấy nghiệm góc nhỏ vì đây là lần đầu hạt gặp biên đối diện. Với $v_0 approx 0.20c$, nếu cần hiệu chỉnh tương đối tính thì dùng $R=gamma m v_0/(abs(e)B)$, $omega=abs(e)B/(gamma m)$, thu $t approx 1.18 times 10^(-9) thin "s"$.
], figure(ve("quy-dao-322"), caption: [Quỹ đạo, vẽ theo tỉ lệ với $arrow(B)$ vào trang.], kind: image, numbering: none, supplement: none))
  ],
)
