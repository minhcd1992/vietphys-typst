// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ phan-4-cam-ung/bai-tap.typ.
// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.
#import "../../vietphys.typ": *
#import "../hinh/so-do-vat-li.typ": ve
Trong các bài định tính, dùng định luật Faraday–Lenz: $cal(E)=-(dif Phi)/(dif t)$ (một vòng), $cal(E)=-N (dif Phi)/(dif t)$ (cuộn $N$ vòng). Từ trường cảm ứng chống lại *sự biến thiên* từ thông. Nhìn vào một mặt vòng dây: dòng ngược chiều kim đồng hồ làm mặt đó thành cực Bắc, dòng cùng chiều kim đồng hồ làm mặt đó thành cực Nam.

#vp-q-counter.update(0)
#vp-set-question-style(prefix: "Bài", lines: 0)


// source-id: P4/4.1; pdf: 26
#vp-question(
  [
Hai ống dây cùng chiều quấn như hình; ống trái nối pin và khóa $S$, ống phải nối điện trở. Tìm chiều dòng qua điện trở
  ],
  type: "essay",
  num-style: _ => "4.1",
  source: [PDF gốc, trang 26],
  listEs: (
    [lúc đóng $S$;],
    [sau vài phút;],
    [lúc mở $S$.],
  ),
  image: figure(ve("hai-ong-day"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
#align(center, figure(ve("hai-ong-day-dong"), caption: [Chiều dòng sơ cấp $I_1$ và dòng cảm ứng qua $R$ ngay sau khi đóng $S$.], kind: image, numbering: none, supplement: none))

(a) Khi đóng khóa, dòng sơ cấp tăng từ 0; từ thông qua ống thứ cấp tăng. Dòng thứ cấp phải tạo trường ngược với trường sơ cấp. Hai cuộn quấn cùng chiều, nên chiều dòng vòng thứ cấp ngược chiều dòng vòng sơ cấp. Theo các đầu dây và cực pin trên hình, dòng qua điện trở $R$ đi *từ phải sang trái*.

(b) Sau khi xác lập với nguồn một chiều, dòng và từ thông không đổi: $(dif Phi)/(dif t)=0$, nên không có dòng cảm ứng qua $R$.

(c) Khi mở khóa, từ thông sơ cấp giảm. Dòng thứ cấp tạo trường cùng chiều trường sơ cấp trước đó để chống sự giảm, nên dòng qua $R$ đi *từ trái sang phải*. Chiều dòng chỉ áp dụng trong quá trình biến thiên, không phải sau khi quá trình kết thúc.
  ],
)

// source-id: P4/4.6; pdf: 27
#vp-question(
  [
Khung vuông một vòng bằng dây đồng tiết diện $S_0=1 thin "mm"^2$, diện tích khung $S=25 thin "cm"^2$, mặt khung vuông góc trường $B=B_0 sin(omega t)$; $B_0=0.01 thin "T"$, $omega=2 pi/T$, $T=0.02 thin "s"$. Tìm biểu thức và cực đại của từ thông, suất điện động, dòng điện.
  ],
  type: "essay",
  num-style: _ => "4.6",
  source: [PDF gốc, trang 27],
  sol: [
Đổi $S=2.5 times 10^(-3) thin "m"^2$, $omega=100 pi thin "rad/s"$. Chọn pháp tuyến theo chiều dương của $B$:
$ Phi(t)=B_0 S sin(omega t)=2.5 times 10^(-5)sin(100 pi t) thin "Wb", $
nên $Phi_("max")=2.5 times 10^(-5) thin "Wb"$.

Suất điện động theo chiều dương gắn với pháp tuyến:
$ cal(E)(t)=-(dif Phi)/(dif t)=-7.854 times 10^(-3)cos(100 pi t) thin "V", $
biên độ $7.854 thin "mV"$.

Chu vi khung $l=4sqrt(S)=0.20 thin "m"$. Đề chưa cho điện trở suất; nếu lấy đồng ở nhiệt độ phòng $rho_("Cu")=1.70 times 10^(-8) thin "Ω m"$, thì $R=rho_("Cu")l/S_0=3.40 times 10^(-3) thin "Ω"$. Bỏ qua tự cảm khung,
$ I(t)=cal(E)(t)/R=-2.31 cos(100 pi t) thin "A", quad I_("max")=2.31 thin "A". $
Nếu dùng giá trị điện trở suất khác, phải thay $R$ tương ứng. Khi không bỏ qua tự cảm $L$, dòng xác lập có biên độ $B_0 S omega/sqrt(R^2+(omega L)^2)$ và trễ pha so với suất điện động góc $arctan(omega L/R)$; nguồn không cung cấp $L$.
  ],
)

// source-id: P4/4.8; pdf: 28
#vp-question(
  [
Cuộn $N=100$ vòng, diện tích mỗi vòng $S=100 thin "cm"^2$, quay đều $5$ vòng/giây trong trường $B=0.1 thin "T"$. Trục quay vuông góc trục cuộn và đường sức. Tìm suất điện động theo thời gian và cực đại.
  ],
  type: "essay",
  num-style: _ => "4.8",
  source: [PDF gốc, trang 28],
  sol: [
Đại lượng $5$ vòng/giây là tần số quay $f$, tương ứng $omega=2 pi f=10 pi thin "rad/s"$, không phải $5$ rad/s. Gọi góc giữa pháp tuyến cuộn và trường là $omega t+phi_0$:
$ N Phi=N B S cos(omega t+phi_0), $
$ cal(E)(t)=N B S omega sin(omega t+phi_0)=pi sin(10 pi t+phi_0) thin "V". $
Biên độ $cal(E)_("max")=pi thin "V" approx 3.14 thin "V"$. Nếu chọn $t=0$ lúc pháp tuyến cùng chiều trường thì $phi_0=0$. Đề không ấn định tư thế ban đầu nên pha phải được quy ước hoặc để tổng quát.
  ],
)

// source-id: P4/4.9; pdf: 28
#vp-question(
  [
Mạch nối tiếp pin lý tưởng, khóa, cuộn cảm thuần $L$ và điện trở $R=0.30 thin "Ω"$. Đóng khóa tại $t=0$, dòng ban đầu bằng 0; hằng số thời gian $tau=0.25 thin "s"$, dòng xác lập $8.0 thin "A"$. Tìm (a) suất điện động pin; (b) $L$; (c) dòng, điện áp trên $R,L$ ở $t=tau$.
  ],
  type: "essay",
  num-style: _ => "4.9",
  source: [PDF gốc, trang 28],
  image: figure(ve("rl"), kind: image, numbering: none, supplement: none),
  image-side: "bottom",
  sol: [
Phương trình $L (dif I)/(dif t)+R I=cal(E)$ có nghiệm $I(t)=I_(infinity)(1-exp(-t/tau))$, với $I_(infinity)=cal(E)/R$, $tau=L/R$.

(a) $cal(E)=8.0 times 0.30=2.40 thin "V"$. (b) $L=tau R=0.075 thin "H"$.

(c) Tại $t=tau$,
$ I=8.0(1-exp(-1))=5.06 thin "A", $
$ U_R=R I=1.52 thin "V", quad U_L=L (dif I)/(dif t)=cal(E)exp(-1)=0.883 thin "V". $
Điện áp $U_L$ ở đây là độ sụt áp theo chiều dòng; suất điện động tự cảm có dấu ngược. Kiểm tra $U_R+U_L=2.40 thin "V"$.
  ],
)
