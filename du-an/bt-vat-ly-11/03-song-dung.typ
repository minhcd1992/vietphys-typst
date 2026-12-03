#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh-song.typ": *
#import "cau-hoi.typ": *

= 13 · Sóng dừng: nút ở yên, bụng dao động
*Đích của trang:* giải thích sự hình thành và không nhầm một ảnh chụp với biên độ dao động.

Sóng tới và sóng phản xạ cùng tần số, truyền ngược chiều, giao thoa với nhau. Trong mô hình hai sóng có cùng biên độ, chúng có thể tạo *sóng dừng*: các nút và bụng nằm ở những vị trí cố định.

#hinh(hinh-phan-xa(),caption:[Minh họa bằng xung: phản xạ ở đầu cố định đảo dấu li độ; ở đầu tự do lí tưởng giữ dấu li độ.])

#bang(columns:(1fr,2.2fr,1.2fr),header:([Vị trí],[Đặc điểm theo thời gian],[Biên độ]),
 [Nút N],[Luôn ở vị trí cân bằng.],[$0$],
 [Bụng B],[Dao động mạnh nhất; vẫn có lúc đi qua vị trí cân bằng.],[$A_b=2A_0$],
)

#hinh(hinh-song-dung(n:3,dai:[$ell=3lambda/2$]),caption:[Nét liền và nét đứt là hai dạng dây cách nhau T/2, chọn lúc các bụng ở biên. N0…N3 luôn đứng yên.])

#nho[*“Dừng” là vị trí các nút–bụng không truyền đi.* Các điểm không phải nút vẫn dao động; không phải cả sợi dây đứng yên.]

== Đọc hai thời điểm đúng cách
Từ hình nét liền, sau $T/4$ mọi điểm cùng đi qua vị trí cân bằng; sau $T/2$ dây có hình nét đứt. Tại thời điểm dây thẳng, không thể chỉ nhìn li độ bằng 0 rồi kết luận mọi điểm đều là nút.

#bay[*Li độ* là giá trị tại một lúc; *biên độ* là độ lệch lớn nhất qua nhiều thời điểm. Bụng có biên độ lớn nhất, không có li độ luôn lớn nhất.]

= 14 · Dạng D1 — Đọc vị trí và biên độ
== 1. Ba khoảng cách cần nhớ bằng hình
#hinh(hinh-song-dung(n:3,dai:[$ell$]),caption:[Nút–bụng gần nhất: λ/4. Nút–nút hoặc bụng–bụng liên tiếp: λ/2.])

#bang(columns:(2fr,1fr),header:([Hai vị trí],[Khoảng cách]),
 [Hai nút liên tiếp / hai bụng liên tiếp],[$lambda/2$],
 [Một nút và bụng gần nó nhất],[$lambda/4$],
 [Hai nút bất kì cách nhau $m$ khoảng],[$m lambda/2$],
)

Đặt gốc $x=0$ tại một nút. Trong phần dây được xét:
$ x_N=k lambda/2; quad x_B=(2k+1)lambda/4 quad (k=0,1,2,...) $
Biên độ theo vị trí:
$ A(x)=A_b abs(sin(2pi x/lambda)), quad A_b=2A_0. $

#hinh(hinh-bien-do(),caption:[Đồ thị A–x biểu diễn biên độ, không phải hình dạng tức thời của dây.])

#vd(num:"D1", [$lambda=40 "cm"$, $A_b=4 "mm"$, gốc ở một nút. Xác định vị trí nút, bụng đầu tiên và biên độ tại $x=5 "cm"$.], [Các nút: $0;20;40;...$ cm. Các bụng: $10;30;50;...$ cm. $A(5)=4abs(sin(pi/4))=2sqrt(2) "mm" approx 2,83 "mm"$.])

#nho[*Pha dao động:* các điểm không phải nút trong cùng một bó sóng dao động cùng pha; ở hai bó kề nhau thì ngược pha. Một bó là phần dây giữa hai nút liên tiếp.]

#dung[Biên độ tại bụng là $4 "mm"$. Có phải tại mọi thời điểm bụng đều cách vị trí cân bằng $4 "mm"$ không? Nêu một thời điểm phản ví dụ.]

= 15 · Dạng D2 — Hai đầu là nút
Một dây dài $ell$ có hai đầu cố định, hoặc hai đầu được xem là nút. Mỗi bó dài $lambda/2$, nên chiều dài phải chứa nguyên số nửa bước sóng.

#nho[$ ell=n lambda/2; quad lambda=2ell/n; quad f_n=n v/(2ell) $ $n=1,2,3,...$ là *số bụng*. Số nút tính cả hai đầu là $n+1$.]

#hinh(hinh-mode(),caption:[Cùng một sợi dây, cùng tốc độ truyền sóng. Ba dạng đầu có 1, 2, 3 bụng; không nhất thiết có cùng biên độ ngoài thực tế.])

== Trình tự giải 4 bước
1. Đọc điều kiện hai đầu: nút–nút.
2. Đếm bụng $n$; nếu cho số nút $N$ kể cả hai đầu, lấy $n=N-1$.
3. Tính $lambda=2ell/n$.
4. Dùng $v=lambda f$ hoặc $f=v/lambda$; kiểm tra đơn vị.

#vd(num:"D2", [Dây dài $90 "cm"$, hai đầu cố định, có 4 nút tính cả hai đầu khi $f=40 "Hz"$. Tính $v$.], [Có $n=4-1=3$ bụng. $lambda=2 times (0,90)/3=0,60 "m"$. Vậy $v=0,60 times 40=24 "m/s"$.])

== Tần số cơ bản và hai cộng hưởng liên tiếp
$ f_1=v/(2ell), quad f_n=n f_1, quad f_(n+1)-f_n=f_1. $
#vd(num:"D3", [Hai cộng hưởng liên tiếp của dây nút–nút là $60 "Hz"$ và $80 "Hz"$. Với $ell=0,75 "m"$, tìm $v$.], [$f_1=80-60=20 "Hz"$. Suy ra $v=2ell f_1=2 times 0,75 times 20=30 "m/s"$. Hai cộng hưởng quan sát được là bậc 3 và bậc 4.])

#bay[“4 nút” và “4 bụng” dẫn đến hai giá trị $n$ khác nhau. Khi đề cho số nút, luôn kiểm tra có tính các đầu dây hay không.]

= 16 · Dạng D3 — Một đầu nút, một đầu bụng
Đầu cố định là nút; đầu tự do lí tưởng là bụng. Chiều dài dây gồm các nửa bước sóng cộng thêm một phần tư bước sóng.

#nho[$ ell=(2n-1)lambda/4; quad f_n=(2n-1)v/(4ell) $ $n=1,2,3,...$ là số bụng *tính cả đầu tự do*. Số nút bằng số bụng, tính cả đầu cố định.]

#hinh(hinh-mode(tu-do:true),caption:[Các dạng đầu ứng với ℓ = λ/4; 3λ/4; 5λ/4. Tần số là các bội lẻ của f₁.])

#bang(columns:(1.6fr,1fr,1fr),header:([Đặc điểm],[Nút–nút],[Nút–bụng]),
 [Tần số cơ bản],[$v/(2ell)$],[$v/(4ell)$],
 [Các tần số cho phép],[$f_1,2f_1,3f_1,...$],[$f_1,3f_1,5f_1,...$],
 [Chênh hai tần số liên tiếp],[$f_1$],[$2f_1$],
)

#vd(num:"D4", [Dây dài $75 "cm"$, một đầu nút, một đầu bụng, có 3 bụng kể cả đầu tự do. Với $f=50 "Hz"$, tính $v$.], [$n=3$ nên $ell=5lambda/4$. Suy ra $lambda=4 times (0,75)/5=0,60 "m"$; $v=0,60 times 50=30 "m/s"$.])

#vd(num:"D5", [Dây nút–bụng có hai tần số cộng hưởng liên tiếp $30 "Hz"$ và $50 "Hz"$. Tìm tần số cơ bản.], [$2f_1=50-30=20 "Hz" => f_1=10 "Hz"$. Các cộng hưởng đầu là $10,30,50,... "Hz"$.])

#bay[Không lấy $n$ làm số nguyên nửa bước sóng khi đầu cuối là bụng. Hãy vẽ một nút, rồi luân phiên bụng–nút theo các bước $lambda/4$ đến đầu kia.]

#dung[Che bảng: nút–nút có $f_1=20 "Hz"$ thì tần số tiếp theo là gì? Nút–bụng cũng có $f_1=20 "Hz"$ thì tần số tiếp theo là gì?]

= 17 · Dạng D4 — Đọc thí nghiệm, đo tốc độ
== 1. Đo tốc độ truyền sóng trên dây
Giữ chiều dài và lực căng dây ổn định; thay đổi tần số nguồn để thấy rõ các bó. Đọc điều kiện hai đầu trước khi đếm. Nếu hai đầu là nút và có $n$ bụng:
$ v=lambda f=(2ell/n)f. $
*Ví dụ:* $ell=1 "m"$, 4 bụng, $f=60 "Hz"$ → $lambda=0,50 "m"$ → $v=30 "m/s"$. Đầu gắn bộ rung chỉ coi là nút khi biên độ của đầu này đủ nhỏ theo mô hình thí nghiệm.

== 2. Đo tốc độ âm bằng cộng hưởng cột khí
Ống một đầu kín, một đầu hở: tại đầu kín là nút *li độ*; gần đầu hở là bụng li độ. Giữ tần số âm $f$, thay đổi chiều dài cột khí để tìm hai vị trí âm nghe to nhất liên tiếp.

#hinh(hinh-ong-am(),caption:[Hai chiều dài cộng hưởng liên tiếp. Biên độ li độ dọc của không khí được vẽ thành đường cong để dễ quan sát; không khí không uốn ngang như sợi dây.])

#nho[$ ell_2-ell_1=lambda/2 quad => quad v=2f(ell_2-ell_1). $ Dùng *hiệu hai chiều dài liên tiếp* giúp loại gần đúng phần hiệu chỉnh đầu hở nếu phần này không đổi.]

#vd(num:"D6", [Nguồn âm $500 "Hz"$; đo được $ell_1=17 "cm"$, $ell_2=51 "cm"$. Tính $v$.], [$Delta ell=34 "cm"=0,34 "m"$. Suy ra $lambda=0,68 "m"$; $v=500 times 0,68=340 "m/s"$.])

== Kiểm tra một bảng số liệu
Ba lần đo $Delta ell$ cho $33,9;34,0;34,1 "cm"$. Trung bình là $34,0 "cm"$. Giữ tần số ổn định, dịch piston chậm, tìm lại cực đại theo cả hai chiều dịch chuyển để kiểm tra độ lặp lại.

#bay[Nút áp suất và nút li độ của sóng âm không cùng vị trí. Trong trang này chỉ dùng *nút–bụng li độ*. Sóng âm trong không khí là sóng dọc.]

= 18 · Luyện D — Chọn một đáp án
#vp-instructions(reset:true)[Mỗi câu chọn một phương án đúng. Mã D1–D6. Dự kiến 8–10 phút; đáp án trang 27.]
#for q in dung-tn.slice(0,2) {let args=q;let stem=args.remove("stem");vp-question(stem,..args,prefix:"D")}
#hinh(hinh-song-dung(n:3,dai:[$90 "cm"$]),caption:[Hình D3. Ba bó sóng giữa hai đầu cố định; N chỉ nút, B chỉ bụng.])
#for q in dung-tn.slice(2) {let args=q;let stem=args.remove("stem");vp-question(stem,..args,prefix:"D")}
#dung[Khoanh từ khóa của từng đề: *nút*, *bụng*, *hai đầu*, *liên tiếp*. Nếu chọn sai công thức, quay lại điều kiện hai đầu trước khi tính lại.]

= 19 · Luyện D — Đúng/sai & trả lời ngắn
#vp-instructions[Mỗi ý a–d chọn Đ hoặc S độc lập. Mã D7–D8.]
#for q in dung-ds {let args=q;let stem=args.remove("stem");vp-question(stem,..args,type:"tf",prefix:"D")}
== Trả lời ngắn · D9–D11
Viết giá trị theo đơn vị đã yêu cầu. Dùng mô hình lí tưởng nêu trong đề.
#for q in dung-ngan {let args=q;let stem=args.remove("stem");vp-question(stem,..args,type:"short",prefix:"D")}
#vp-callout(kind:"hint",above:6pt,below:6pt)[D11 không cần chọn bậc cộng hưởng: hiệu hai chiều dài cộng hưởng liên tiếp luôn bằng $lambda/2$ trong mô hình này.]
