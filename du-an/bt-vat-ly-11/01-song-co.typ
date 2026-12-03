#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh-song.typ": *
#import "cau-hoi.typ": *

= 01 · Giao thoa sóng cơ: nhìn bản chất
*Đích của trang:* giải thích vì sao có nơi dao động mạnh, nơi dao động yếu dù cả hai sóng đều truyền tới.

Hai sóng gặp nhau thì các li độ cộng lại: $u=u_1+u_2$. Với hai nguồn kết hợp, xuất hiện những vị trí có biên độ tăng cường và những vị trí có biên độ giảm bớt, tạo thành *hệ giao thoa ổn định*.

#hinh(hinh-cong-song(),caption:[Tại một điểm, cộng li độ theo từng thời điểm. Hình giả sử hai sóng thành phần có cùng biên độ A₀.])

#nho[*Nguồn kết hợp = cùng tần số + độ lệch pha không đổi theo thời gian.* Hai nguồn cùng pha là một trường hợp thường gặp của nguồn kết hợp.]

#hinh(hinh-van-nuoc(),caption:[Cực đại và cực tiểu xen kẽ. Với nguồn cùng pha, đường trung trực luôn thuộc cực đại.])

== Mô tả thí nghiệm trong 3 câu
1. Gắn hai mũi nhọn vào cùng một thanh rung, cho chạm nhẹ mặt nước để tạo hai nguồn cùng tần số, cùng pha.
2. Quan sát vùng hai sóng gặp nhau: có dải dao động mạnh xen kẽ dải dao động yếu, vị trí các dải ổn định.
3. Kết luận: hai sóng kết hợp giao thoa; không phải cứ hai nguồn bất kì cùng hoạt động là thu được hệ vân ổn định.

#bay[Hai nguồn không bắt buộc cùng biên độ. Cực tiểu chỉ triệt tiêu hoàn toàn khi *hai biên độ thành phần tại điểm xét bằng nhau*. Với sóng ngang còn cần các dao động cùng phương để dùng mô hình cộng li độ ở đây.]

= 02 · Dạng C1 — Nhận cực đại, cực tiểu
*Quy ước:* $d_1=S_1M$, $d_2=S_2M$, $delta=d_2-d_1$. Trong bài tập mặc định hai nguồn *cùng pha*; nếu cần tính biên độ thì hai sóng tới điểm xét có cùng biên độ $A_0$.

#hinh(hinh-hieu-duong-di(),caption:[Hiệu đường đi quyết định độ lệch pha do truyền sóng: độ lớn là 2π|δ|/λ.])

#bang(columns:(1.2fr,1.6fr,1.6fr),header:([Tại M],[Điều kiện cùng pha ở nguồn],[Biên độ]),
 [Cực đại],[$delta=k lambda$, $k in ZZ$],[$A_M=2A_0$],
 [Cực tiểu],[$delta=(k+1/2)lambda$],[$A_M=0$],
 [Điểm bất kì],[$A_M=2A_0 abs(cos(pi delta/lambda))$],[Từ $0$ đến $2A_0$],
)

#nho[Tính $r=abs(d_2-d_1)/lambda$. *Nguyên → cực đại; nửa nguyên → cực tiểu; còn lại → không thuộc hai loại trên.* “Nửa nguyên” là $0,5;1,5;2,5;...$]

#vd(num:"C1", [Hai nguồn có $f=20 "Hz"$, $v=80 "cm/s"$. M có $d_1=13 "cm"$, $d_2=19 "cm"$. M dao động thế nào?], [*Bước 1:* $lambda=v/f=4 "cm"$. *Bước 2:* $abs(delta)=6 "cm"$. *Bước 3:* $r=6/4=1,5$. Vậy M là cực tiểu; nếu hai biên độ tới M bằng nhau thì M đứng yên.])

#vd(num:"C2", [$A_0=2 "mm"$, $abs(delta)=lambda/3$. Tính biên độ tổng hợp.], [$A_M=4abs(cos(pi/3))=2 "mm"$. Biên độ này nằm giữa 0 và $4 "mm"$, phù hợp vì $1/3$ không nguyên và không nửa nguyên.])

#dung[Che bảng và phân loại $r=0$; $r=2,5$; $r=1,2$. Khi $d_1=d_2$, có cần biết $lambda$ để phân loại không? Tự kiểm trang 29.]

= 03 · Dạng C2 — Đếm điểm giữa hai nguồn
Xét đoạn $S_1S_2=ell$. Chọn $x=S_1M$, với $0<x<ell$ khi không tính nguồn. Khi đó:
$ d_1=x, quad d_2=ell-x quad => quad delta=ell-2x. $
Khi M đi từ gần $S_1$ đến gần $S_2$, hiệu đường đi chạy từ gần $+ell$ đến gần $-ell$.

#nho[*Đếm điểm = đếm số nguyên $k$ thỏa bất đẳng thức.* Không làm tròn số bậc rồi đoán số điểm.]

#bang(columns:(1fr,2fr),header:([Cần đếm],[Hai nguồn cùng pha; bỏ hai nguồn]),
 [Cực đại],[$-ell<k lambda<ell$],
 [Cực tiểu],[$-ell<(k+1/2)lambda<ell$],
)

#hinh(hinh-doan-nguon(),caption:[Ví dụ ℓ = 10 cm, λ = 3 cm. Số k dương và âm đối xứng; k = 0 ở trung điểm.])

#vd(num:"C3", [Hai nguồn cùng pha cách nhau $10 "cm"$, $lambda=3 "cm"$. Đếm cực đại và cực tiểu giữa hai nguồn.], [*Cực đại:* $-10/3<k<10/3$. Lấy $k=-3,-2,-1,0,1,2,3$: *7 điểm*.

*Cực tiểu:* $-10/3<k+1/2<10/3$, tức $-3,83...<k<2,83...$. Lấy $k=-3,-2,-1,0,1,2$: *6 điểm*.])

#bay[Đề nói “giữa hai nguồn” thì dùng dấu $<$, không dùng $<=$. Ví dụ $ell=3lambda$: $-3<k<3$ chỉ có 5 cực đại. Hai vị trí $k=±3$ ứng với nguồn nên bị loại.]

== Nếu chỉ đếm trên một phần đoạn nối nguồn
Trên đoạn đóng $x in [x_a,x_b]$, đổi về $ell-2x_b<=delta<=ell-2x_a$, rồi thay điều kiện cực đại hoặc cực tiểu. Nếu đề loại đầu mút nào thì đổi dấu ở phía tương ứng thành nghiêm ngặt.

#dung[Ở hình trên, khoảng từ cực đại $k=1$ đến $k=0$ bằng bao nhiêu lần $lambda$? Vì sao hiệu đường đi thay đổi nhanh gấp đôi $x$?]

= 04 · Dạng C3 — Khoảng cách và thay đổi nguồn
== 1. Trên đoạn nối hai nguồn cùng pha
Vì $delta=ell-2x$, khi hiệu đường đi thay đổi một bước sóng thì điểm xét dịch chuyển nửa bước sóng:

#bang(columns:(2fr,1fr),header:([Hai vị trí liên tiếp trên đoạn nối nguồn],[Khoảng cách]),
 [Cực đại – cực đại],[$lambda/2$],
 [Cực tiểu – cực tiểu],[$lambda/2$],
 [Cực đại – cực tiểu gần nhất],[$lambda/4$],
)
#bay[Các khoảng cách trên áp dụng *dọc đoạn nối hai nguồn*. Không lấy $lambda/2$ làm khoảng cách giữa mọi cặp đường cực đại ở một vị trí bất kì trên mặt nước.]

#vd(num:"C4", [Hai cực đại liên tiếp trên đoạn nối nguồn cách nhau $1,5 "cm"$; nguồn có $f=16 "Hz"$. Tính $v$.], [$lambda=2 times 1,5=3 "cm"$. Suy ra $v=lambda f=3 times 16=48 "cm/s"=0,48 "m/s"$.])

== 2. Tìm vị trí hoặc suy ngược bước sóng
Vị trí cực đại trên đoạn nối nguồn: $x=(ell-k lambda)/2$. Nếu biết M thuộc cực đại bậc $m=abs(k)>0$, dùng $lambda=abs(delta)/m$.

#vd(num:"C5", [$ell=12 "cm"$, $lambda=4 "cm"$. Tìm cực đại gần trung điểm nhất về phía $S_1$.], [Trung điểm có $x=6 "cm"$, $k=0$. Về phía $S_1$ thì $delta>0$, chọn bậc gần nhất $k=1$. Suy ra $x=(12-4)/2=4 "cm"$, cách trung điểm $2 "cm"=lambda/2$.])

== 3. Hai thay đổi cần nhận ra
- *Tăng tần số, giữ $v$:* $lambda=v/f$ giảm; các vị trí cực trị trên đoạn nối nguồn xích lại gần nhau.
- *Đổi sang hai nguồn ngược pha:* điều kiện cực đại và cực tiểu đổi chỗ. Cực đại khi $delta=(k+1/2)lambda$; cực tiểu khi $delta=k lambda$.

#nho[Ở trung trực, $d_1=d_2$. Vì đường đi bằng nhau, trạng thái tổng hợp phụ thuộc độ lệch pha ban đầu: cùng pha → cực đại; ngược pha → cực tiểu.]

#dung[Tự viết quy trình 3 bước: đọc trạng thái nguồn → tìm #vp-blank(width: 1.7cm) → xét #vp-blank(width: 1.7cm). Sau đó làm C1–C3 trước, C4–C6 ở lượt tiếp.]

= 05 · Luyện C — Chọn một đáp án
#vp-instructions(reset:true)[Mỗi câu chọn một phương án đúng. Mã C1–C6. Dự kiến 8–10 phút; đáp án trang 25.]
#for q in co-tn.slice(0,5) {let args=q; let stem=args.remove("stem"); vp-question(stem, ..args, prefix:"C")}
#hinh(hinh-hieu-duong-di(d1:[$13 "cm"$],d2:[$17 "cm"$]),caption:[Hình C6. Khoảng cách được ghi trên hình; hình không theo tỉ lệ.])
#for q in co-tn.slice(5) {let args=q; let stem=args.remove("stem"); vp-question(stem, ..args, prefix:"C")}
#dung[Đánh dấu một câu em chưa chắc. Ghi lí do: #vp-blank(width:8cm)]

= 06 · Luyện C — Đúng/sai & trả lời ngắn
#vp-instructions[Mỗi ý a–d chọn Đ hoặc S độc lập. Mã C7–C8.]
#for q in co-ds {let args=q; let stem=args.remove("stem"); vp-question(stem, ..args,type:"tf",prefix:"C")}
== Trả lời ngắn · C9–C11
Chỉ ghi giá trị theo đơn vị đã yêu cầu; dùng dấu phẩy thập phân nếu cần.
#for q in co-ngan {let args=q; let stem=args.remove("stem"); vp-question(stem, ..args,type:"short",prefix:"C")}
#vp-callout(kind:"hint",above:6pt,below:6pt)[Nếu bị kẹt: viết $lambda=v/f$, rồi ghi rõ $delta=d_2-d_1$. Đừng nhìn đáp án ngay; thử thêm một bước.]
