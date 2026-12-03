#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh-song.typ": *
#import "cau-hoi.typ": *

= 07 · Giao thoa ánh sáng: đọc sơ đồ Young
*Đích của trang:* chỉ được trên hình $a$, $D$, $x$ và giải thích vì sao có vân sáng, vân tối.

Một chùm sáng chiếu lên hai khe hẹp $S_1$, $S_2$. Hai khe được chiếu bởi cùng một sóng tới, tạo hai nguồn sáng kết hợp. Trên miền hai chùm sáng chồng lên nhau, thu được các vân sáng và vân tối xen kẽ.

#hinh(hinh-young(),caption:[Thí nghiệm Young (Y-âng). O là giao điểm của đường trung trực hai khe với màn; x đo từ O theo phương vuông góc với các vân.])

#bang(columns:(1fr,3fr),header:([Đại lượng],[Đọc đúng trên hình]),
 [$a=S_1S_2$],[Khoảng cách giữa hai khe; không phải bề rộng mỗi khe.],
 [$D$],[Khoảng cách từ mặt phẳng hai khe tới màn.],
 [$x$ (có dấu)],[Tọa độ của điểm quan sát so với vân trung tâm.],
 [$i$],[Khoảng cách giữa hai vân sáng liên tiếp hoặc hai vân tối liên tiếp.],
)

#nho[*Sáng:* hai sóng đến tăng cường nhau. *Tối:* hai sóng đến triệt tiêu hoặc làm yếu nhau. Ở O, hai đường đi bằng nhau nên có vân sáng trung tâm trong bố trí đối xứng này.]

== Để nhìn rõ hệ vân
- Hai khe hẹp, gần nhau; hai chùm sáng phải chồng lên nhau trên màn.
- Dùng ánh sáng đơn sắc để khoảng vân xác định rõ; nguồn và dụng cụ ổn định.
- Màn đủ xa so với khoảng cách hai khe; giảm ánh sáng nền để tăng độ tương phản.

Giao thoa là một bằng chứng về *tính chất sóng của ánh sáng*. Với ánh sáng trắng, vân trung tâm trắng, hai bên có các dải màu; tài liệu tập trung các bài toán định lượng với ánh sáng đơn sắc.

#dung[Chỉ trên hình: đại lượng nào thường đo bằng mm, đại lượng nào thường đo bằng m? Nếu che một khe, còn hệ vân giao thoa của hai khe không?]

= 08 · Dạng A1 — Khoảng vân và vị trí vân
Trong bố trí Young đối xứng, $D >> a$ và góc quan sát nhỏ, hiệu đường đi xấp xỉ $delta=a x/D$.

#nho[$ i=lambda D/a $ Với $lambda$ là bước sóng trong môi trường thí nghiệm. Các bài ở đây thực hiện trong không khí.]

#hinh(hinh-van-sang(),caption:[Mỗi vân tối nằm giữa hai vân sáng liên tiếp. Dấu âm, dương chỉ hai phía của O.])

#bang(columns:(1.5fr,1.8fr,1.8fr),header:([Cần tìm],[Công thức],[Chỉ số]),
 [Vân sáng],[$x_s=k i$],[$k=0,±1,±2,...$],
 [Vân tối],[$x_t=(k+1/2)i$],[$k in ZZ$],
 [Vân tối thứ $n$ từ O],[$abs(x_t)=(n-1/2)i$],[$n=1,2,3,...$],
 [Khoảng cách hai vân],[$Delta x=abs(x_2-x_1)$],[Đặt dấu tọa độ trước.],
)

*Bộ đơn vị tính nhanh:* trị số $i$ (mm) = trị số $lambda$ (μm) × trị số $D$ (m) ÷ trị số $a$ (mm). Nếu dùng đơn vị khác, đổi tất cả về SI trước.

#vd(num:"A1", [$lambda=0,6 "μm"$, $D=1,5 "m"$, $a=0,75 "mm"$. Tìm $i$, vị trí sáng bậc 3 và tối thứ 2 ở phía dương.], [$i=0,6 times (1,5)/(0,75)=1,2 "mm"$. Sáng bậc 3: $x_s=3i=3,6 "mm"$. Tối thứ 2: $x_t=1,5i=1,8 "mm"$.])

#vd(num:"A2", [Với $i=1,2 "mm"$, tìm khoảng cách từ sáng bậc 2 bên trái đến tối thứ 3 bên phải.], [$x_1=-2i=-2,4 "mm"$; $x_2=2,5i=3 "mm"$. Khoảng cách $abs(3-(-2,4))=5,4 "mm"$. Hai vân khác phía nên cộng hai khoảng cách tới O.])

#bay[Vân sáng trung tâm có bậc 0. Vân tối thứ 1 ở $i/2$, không ở $i$. Đếm từ O ra mỗi phía, không đánh “bậc 0” cho vân tối.]

= 09 · Dạng A2 — Nhận vân và đếm vân
== 1. Nhận loại vân ở một vị trí
Tính $r=x/i$. Nếu $r$ nguyên: vân sáng; nếu $r$ nửa nguyên: vân tối. Trường hợp khác là vị trí trung gian, không tự gán thành “vân tối”.

== 2. Đếm trên đoạn màn bất kì
#bang(columns:(1fr,2.5fr),header:([Loại vân],[Miền quan sát đóng $x in [x_a,x_b]$]),
 [Sáng],[$x_a<=k i<=x_b$ → đếm số nguyên $k$.],
 [Tối],[$x_a<=(k+1/2)i<=x_b$ → đếm số nguyên $k$.],
)
Nếu bề rộng màn là $L$, tâm màn trùng O, thì $x_a=-L/2$, $x_b=L/2$. Nếu đề không tính vân ở mép, thay dấu $<=$ bằng $<$ tại mép đó.

#hinh(hinh-van-sang(do-rong:true),caption:[Miền dài 7i, tâm O: 7 vân sáng và 8 vân tối nếu tính cả hai mép.])

#vd(num:"A3", [$i=1,2 "mm"$. Đếm sáng, tối trong miền $[-4,2;4,2]$ mm, tính cả hai mép.], [*Sáng:* $-3,5<=k<=3,5$ → $k=-3,...,3$: *7 vân*.

*Tối:* $-3,5<=k+1/2<=3,5$ → $-4<=k<=3$: *8 vân*. Hai vân tối ngoài cùng nằm đúng ở mép.])

#vd(num:"A4", [$i=1 "mm"$. Có bao nhiêu vân sáng trên đoạn $[-2,2;3,4]$ mm?], [$-2,2<=k<=3,4$ → $k=-2,-1,0,1,2,3$: *6 vân*. Miền không đối xứng quanh O nên không lấy “số vân một bên nhân đôi rồi cộng 1”.])

#bay[“Bề rộng miền giao thoa” là cả $L$, không phải $L/2$. Vân ở mép có được tính hay không phải theo đúng lời đề.]

#dung[Ở hình, vì sao 8 vân tối vẫn có thể đi cùng 7 vân sáng? Hãy dùng bút đánh dấu hai vân nằm ở mép.]

= 10 · Dạng A3 — Thay đổi và đo bước sóng
== 1. So sánh nhanh mà không tính lại từ đầu
$ i'/i=(lambda'/lambda)(D'/D)(a/a') $
#bang(columns:(1.4fr,2fr),header:([Chỉ thay một đại lượng],[Khoảng vân thay đổi thế nào?]),
 [$D$ tăng 2 lần],[$i$ tăng 2 lần.],
 [$a$ tăng 2 lần],[$i$ giảm 2 lần.],
 [$lambda$ tăng],[$i$ tăng; ánh sáng đỏ có khoảng vân lớn hơn tím trong cùng bố trí.],
)
#vd(num:"A5", [Giữ nguồn sáng, tăng $D$ từ $1,2$ m lên $1,8$ m, giảm $a$ còn $0,75$ giá trị cũ.], [$i'/i=((1,8)/(1,2))/(0,75)=2$. Khoảng vân tăng gấp đôi.])

== 2. Đo nhiều khoảng vân để suy ra bước sóng
#hinh(hinh-do-van(),caption:[Bảy tâm vân sáng liên tiếp chỉ tạo thành sáu khoảng vân.])
1. Giữ cố định hai khe và màn; đo $a$, $D$ hoặc dùng $a$ đã được xác định trên bản hai khe.
2. Đánh dấu tâm của nhiều vân sáng liên tiếp, đo khoảng $L$ giữa hai tâm ngoài cùng. Có $N$ vân thì có $N-1$ khoảng.
3. Lặp lại phép đo; tính $i=overline(L)/(N-1)$, sau đó $lambda=a i/D$.

#bang(columns:(1fr,1fr,1fr),header:([Lần 1],[Lần 2],[Lần 3]),[$7,15 "mm"$],[$7,20 "mm"$],[$7,25 "mm"$])
*Ví dụ A6:* Các số liệu trên đo từ sáng thứ 1 đến sáng thứ 7; $a=0,5 "mm"$, $D=1 "m"$. Khi đó $overline(L)=7,20 "mm"$, $i=(7,20)/6=1,20 "mm"$, $lambda=0,60 "μm"=600 "nm"$.

#nho[*Đo nhiều khoảng, chia đúng số khoảng.* Giữ mắt đọc thước vuông góc, lấy tâm vân thay vì mép vân, lặp lại phép đo. Với sai số đọc hai đầu như nhau, đo dài hơn thường giảm sai số tương đối.]

#vp-callout(kind:"experiment",above:7pt,below:7pt)[Khi dùng laser trong thí nghiệm, hướng chùm vào màn, không chiếu vào mắt hoặc mặt phản xạ bóng.]

= 11 · Luyện A — Chọn một đáp án
#vp-instructions(reset:true)[Mỗi câu chọn một phương án đúng. Mã A1–A6. Dự kiến 8–10 phút; đáp án trang 26.]
#for q in sang-tn.slice(0,5) {let args=q;let stem=args.remove("stem");vp-question(stem,..args,prefix:"A")}
#hinh(hinh-do-van(),caption:[Hình hỗ trợ A6. S1…S7 là thứ tự các vân trong dãy đo, không phải chỉ số bậc tính từ O.])
#for q in sang-tn.slice(5) {let args=q;let stem=args.remove("stem");vp-question(stem,..args,prefix:"A")}
#dung[Viết từ trí nhớ: sáng bậc 3 có $abs(x)=$ #vp-blank(width:2cm); tối thứ 3 có $abs(x)=$ #vp-blank(width:2cm).]

= 12 · Luyện A — Đúng/sai & trả lời ngắn
#vp-instructions[Mỗi ý a–d chọn Đ hoặc S độc lập. Mã A7–A8.]
#for q in sang-ds {let args=q;let stem=args.remove("stem");vp-question(stem,..args,type:"tf",prefix:"A")}
== Trả lời ngắn · A9–A11
Chỉ ghi giá trị theo đơn vị đề yêu cầu; không ghi đơn vị vào ô đáp số.
#for q in sang-ngan {let args=q;let stem=args.remove("stem");vp-question(stem,..args,type:"short",prefix:"A")}
#vp-callout(kind:"hint",above:6pt,below:6pt)[Nếu quên vị trí vân tối, vẽ O, sáng đầu tiên ở $i$, rồi đặt tối thứ nhất ở chính giữa.]
