// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/04-tu-dien.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P1/4.6; pdf: 16
#vp-question(
  [
Cầu kim loại cô lập $R=1 thin "m"$, $q=10^(-6) thin "C"$. Tìm điện dung, điện thế và năng lượng tĩnh điện.
  ],
  type: "essay",
  num-style: _ => "4.6",
  source: [PDF gốc, trang 16],
  sol: [
Lấy mốc thế ở vô cực. $V=k q/R$, do đó $C=q/V=4 pi epsilon_0 R=1.11 times 10^(-10) thin "F"$.
$ V=8.99 times 10^3 thin "V", quad W=q V/2=k q^2/(2R)=4.50 times 10^(-3) thin "J". $
Hệ số $1/2$ xuất hiện vì điện thế tăng dần từ 0 đến $V$ trong quá trình nạp điện.
  ],
)

// source-id: P1/4.7; pdf: 16
#vp-question(
  [
Điện tích $q$ phân bố đều trong thể tích cầu bán kính $R$, độ điện thẩm cả trong và ngoài bằng $epsilon_0$. Tìm năng lượng trường bên trong, bên ngoài và toàn phần.
  ],
  type: "essay",
  num-style: _ => "4.7",
  source: [PDF gốc, trang 16],
  sol: [
Trường trong $E_("in")=k q r/R^3$, ngoài $E_("out")=k q/r^2$. Mật độ năng lượng $u=epsilon_0 E^2/2$; tích phân theo các lớp cầu:
$ W_("in")=epsilon_0/2 integral_0^R (k q r/R^3)^2 4 pi r^2 dif r=k q^2/(10R), $
$ W_("out")=epsilon_0/2 integral_R^infinity (k q/r^2)^2 4 pi r^2 dif r=k q^2/(2R). $
Do đó $W=3k q^2/(5R)=3q^2/(20 pi epsilon_0 R)$. Năng lượng trong bằng $1/5$ năng lượng ngoài.
  ],
)

// source-id: P1/4.8; pdf: 16
#vp-question(
  [
Tụ phẳng không khí khoảng cách $d$, điện dung $C_0$. Chèn lớp điện môi tương đối $kappa$ dày $d/3$, phủ hết diện tích bản; phần còn lại là không khí. Chứng minh $C=3kappa C_0/(2kappa+1)$.
  ],
  type: "essay",
  num-style: _ => "4.8",
  source: [PDF gốc, trang 16],
  image: figure(ve("tu-lop"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Các lớp xếp theo phương điện trường nên tương đương tụ nối tiếp. Với diện tích $A$:
$ C_1=(kappa epsilon_0 A)/(d/3)=3kappa C_0, quad C_2=(epsilon_0 A)/(2d/3)=3C_0/2. $
$ 1/C=1/C_1+1/C_2=(1+2kappa)/(3kappa C_0) => C=(3kappa)/(2kappa+1)C_0. $
Kiểm tra $kappa=1$ cho $C=C_0$; khi $kappa$ rất lớn, lớp không khí còn lại giới hạn điện dung ở $3C_0/2$.
  ],
)
