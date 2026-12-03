#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh-song.typ": *
#import "cau-hoi.typ": *

= 20 · Một trang để nhớ cả ba chủ đề
*Cách dùng:* che cột công thức, đọc tình huống rồi tự chọn hệ thức. Mở ra kiểm tra ngay sau khi đã thử nhớ.

#bang(columns:(1.1fr,1.8fr,1.7fr),header:([Gặp trong đề],[Chọn công thức],[Kiểm tra điều kiện]),
 [Mọi bài sóng],[$v=lambda f$, $f=1/T$],[Đơn vị phải tương thích.],
 [Giao thoa cơ: phân loại],[$delta=k lambda$ hoặc $(k+1/2)lambda$],[Hai nguồn cùng pha; nguyên → đại, nửa nguyên → tiểu.],
 [Giao thoa cơ: biên độ],[$A_M=2A_0 abs(cos(pi delta/lambda))$],[Cùng pha ở nguồn; hai biên độ tại M bằng $A_0$.],
 [Giao thoa cơ: đếm giữa hai nguồn],[$-ell<delta<ell$],[Thay điều kiện cực trị rồi đếm $k$ nguyên; không tính nguồn.],
 [Young: khoảng vân],[$i=lambda D/a$],[$D>>a$, góc nhỏ, đơn sắc.],
 [Young: vị trí],[$x_s=k i$; $x_t=(k+1/2)i$],[Gốc O ở vân sáng trung tâm.],
 [Young: tối thứ $n$],[$abs(x_t)=(n-1/2)i$],[$n=1,2,3,...$ tính từ O.],
 [Young: đo nhiều vân],[$i=L/(N-1)$],[N tâm sáng liên tiếp, tính cả hai tâm đầu.],
 [Sóng dừng: nút–nút],[$ell=n lambda/2$],[n bụng, n + 1 nút kể cả hai đầu.],
 [Sóng dừng: nút–bụng],[$ell=(2n-1)lambda/4$],[n bụng kể cả đầu tự do; n nút kể cả đầu cố định.],
 [Nút/bụng liên tiếp],[$N_1 N_2=lambda/2$; $N B=lambda/4$],[NB phải là nút–bụng gần nhau nhất.],
 [Ống khí cộng hưởng],[$v=2f(ell_2-ell_1)$],[Hai chiều dài cộng hưởng liên tiếp; cùng f.],
)

#nho[*Ba câu tự nhắc:* Sóng cơ → xét hiệu đường đi. Young → tìm khoảng vân. Sóng dừng → nhìn hai đầu và đếm bụng.]

== Tự viết lại bằng trí nhớ
1. Nguồn cùng pha, $abs(delta)=2,5lambda$ → #vp-blank(width:4cm)
2. Có 8 vân sáng liên tiếp → #vp-blank(width:1.8cm) khoảng vân.
3. Dây nút–nút có 5 nút → #vp-blank(width:1.8cm) bụng.
4. Dây nút–bụng có $f_1=12 "Hz"$ → tần số tiếp theo #vp-blank(width:1.8cm) Hz.

#bay[Ba số “2” khác nhau: $2A_0$ là biên độ cực đại; $lambda/2$ là khoảng cách hình học trong các trường hợp đã nêu; $T/2$ là thời gian giữa hai dạng dây đối nhau.]

= 21 · Ôn xen kẽ — Chọn một đáp án
#vp-instructions(reset:true)[Mã T1–T6. Làm cùng trang 24 trong khoảng 20–25 phút, không mở trang công thức. Đáp án trang 28.]
#for q in tron-tn.slice(0,4) {let args=q;let stem=args.remove("stem");vp-question(stem,..args,prefix:"T")}
#hinh(hinh-bien-do(),caption:[Hình T5. Mỗi khoảng giữa hai nút liên tiếp là một bó sóng.])
#for q in tron-tn.slice(4) {let args=q;let stem=args.remove("stem");vp-question(stem,..args,prefix:"T")}

== Dấu vết suy nghĩ
Chọn một câu vừa làm và viết ngắn:

Từ khóa trong đề: #vp-blank(width:10cm)

Công thức đã chọn: #vp-blank(width:9cm)

Điều kiện để dùng công thức đó: #vp-blank(width:7cm)

= 22 · Ôn xen kẽ — Đúng/sai & trả lời ngắn
#hinh(hinh-van-sang(),caption:[Hình T7. Mốc +2i trên hình ứng với +2,4 mm của đề; O là sáng trung tâm.])
#for q in tron-ds {let args=q;let stem=args.remove("stem");vp-question(stem,..args,type:"tf",prefix:"T")}

== Trả lời ngắn · T8–T10
Chỉ ghi giá trị theo đơn vị đề yêu cầu. T8 ghi số điểm nguyên.
#for q in tron-ngan {let args=q;let stem=args.remove("stem");vp-question(stem,..args,type:"short",prefix:"T")}

== Khoảng để thử lại một câu
#vp-blank(width:100%,style:"line")
#v(6pt)
#vp-blank(width:100%,style:"line")

#vp-callout(kind:"tip",style:"inline",full-title:[CHỮA SAU KHI ĐÃ THỬ],above:5pt,below:5pt)[Đánh dấu lỗi: *K* = kiến thức; *ĐK* = điều kiện; *ĐV* = đơn vị; *T* = tính toán. Lượt sau tập trung sửa lỗi đã đánh dấu.]
