// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-1-tinh-dien/03-gauss.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
#import "../hinh/ve-hinh.typ": do-thi-vo-cau

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P1/3.11; pdf: 13
#vp-question(
  [
Quả cầu tích đều mật độ khối $rho$.
  ],
  type: "essay",
  num-style: _ => "3.11",
  source: [PDF gốc, trang 13],
  listEs: (
    [Tìm trường bên trong.],
    [Khoét một hốc cầu; chứng minh trường trong hốc là đều.],
  ),
  sol: [
(a) $Q_("trong")=4 pi rho r^3/3$, nên $arrow(E)=rho arrow(r)/(3epsilon_0)$.

(b) Gọi $arrow(a)$ từ tâm cầu lớn đến tâm hốc. Chồng chất cầu lớn mật độ $rho$ với cầu bù mật độ $-rho$ chiếm hốc:
$ arrow(E)_("hoc")=rho/(3epsilon_0)arrow(r)-rho/(3epsilon_0)(arrow(r)-arrow(a))=rho arrow(a)/(3epsilon_0). $
Không phụ thuộc điểm xét nên trường đều; hốc đồng tâm có trường bằng không. Kết quả trùng Bài 1.21.
  ],
)

// source-id: P1/3.14; pdf: 14
#vp-question(
  [
Phân bố cầu $rho(r)=rho_0(1-r/R)$ trong $R$, bằng không ngoài; $rho_0=3Q/(pi R^3)$.
  ],
  type: "essay",
  num-style: _ => "3.14",
  source: [PDF gốc, trang 14],
  listEs: (
    [Chứng minh tổng điện tích là $Q$.],
    [Tìm trường ngoài.],
    [Tìm trường trong.],
    [Tìm vị trí và giá trị cực đại của trường.],
  ),
  sol: [
(a) $Q_("tot")=4 pi rho_0(R^3/3-R^3/4)=pi rho_0R^3/3=Q$.

(b) Ngoài cầu, đối xứng cầu và Gauss cho $E=k Q/r^2$. (c) Trong cầu, $Q(r)=4 pi rho_0(r^3/3-r^4/(4R))$, nên
$ E(r)=rho_0/epsilon_0(r/3-r^2/(4R)). $
(d) $E'(r)=rho_0/epsilon_0(1/3-r/(2R))=0$ tại $r=2R/3$. Đạo hàm đổi từ dương sang âm; ngoài cầu trường cũng giảm, nên đây là cực đại toàn cục:
$ E_("max")=rho_0 R/(9epsilon_0)=(4k Q)/(3R^2). $
  ],
)

// source-id: P1/3.16; pdf: 14
#vp-question(
  [
Quả cầu kim loại bán kính $R_1$, điện tích $q=-2 thin "nC"$, đồng tâm với vỏ kim loại có bán kính trong $R_2$, ngoài $R_3$, tổng điện tích $Q=3 thin "nC"$ như hình.
    #set enum(numbering: "a)")
    + Tìm cường độ điện trường tại điểm cách tâm $O$ một khoảng $r$ ở bốn miền $r<R_1$; $R_1<r<R_2$; $R_2<r<R_3$; $r>R_3$.
    + Tìm sự phân bố điện tích trên quả cầu $R_1$ và trên các mặt $R_2$, $R_3$ của vỏ.
  ],
  type: "essay",
  num-style: _ => "3.16",
  source: [PDF gốc, trang 14],
  image: figure(scale(80%, reflow: true, ve("vo-cau")), kind: image, numbering: none, supplement: none),
  image-side: "right",
  sol: [
Trong kim loại cân bằng tĩnh điện $E=0$. Một mặt Gauss nằm trong vỏ kim loại phải bao tổng điện tích bằng không, nên mặt trong vỏ mang $q_2=-q=+2 thin "nC"$. Bảo toàn điện tích vỏ cho $q_3=Q-q_2=+1 thin "nC"$. Cầu trong mang $q_1=-2 thin "nC"$ trên mặt $R_1$.
$ arrow(E)=cases(0 & r<R_1, k q/r^2 arrow(e)_r & R_1<r<R_2, 0 & R_2<r<R_3, k(q+Q)/r^2 arrow(e)_r & r>R_3). $
Trong khe trường hướng vào; bên ngoài trường hướng ra. Do đồng tâm, điện tích đều trên từng mặt, $sigma_i=q_i/(4 pi R_i^2)$.
  ],
)
