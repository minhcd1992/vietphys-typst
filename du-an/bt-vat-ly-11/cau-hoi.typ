// Ngân hàng gốc: đề và đáp án dùng cùng dữ liệu, tránh lệch thứ tự khi sửa.
#let co-tn = (
  (stem:[Điều kiện để hai nguồn tạo hệ giao thoa ổn định là gì?], options:([Cùng biên độ, khác tần số.],[Cùng tần số, độ lệch pha không đổi theo thời gian.],[Cùng tần số, độ lệch pha thay đổi ngẫu nhiên.],[Chỉ cần dao động đồng thời.]), ans:"B", sol:[Nguồn kết hợp phải cùng tần số và có độ lệch pha không đổi. Bằng nhau về biên độ không phải điều kiện bắt buộc.]),
  (stem:[Hai nguồn cùng pha, $lambda=4 "cm"$. Điểm M cách hai nguồn lần lượt $10 "cm"$ và $16 "cm"$. M là điểm], options:([cực đại bậc 1.],[cực đại bậc 2.],[cực tiểu.],[chưa đủ dữ kiện để phân loại.]), ans:"C", sol:[$abs(delta)=6 "cm"=1,5lambda$: nửa nguyên nên M là cực tiểu.]),
  (stem:[Hai sóng cùng pha ở nguồn, mỗi sóng tới M có biên độ $A_0=2 "mm"$. Biết $abs(d_2-d_1)=lambda/3$. Biên độ tại M bằng], options:([$0 "mm"$],[$4 "mm"$],[$2sqrt(3) "mm"$],[$2 "mm"$]), ans:"D", sol:[$A_M=2A_0 abs(cos(pi/3))=A_0=2 "mm"$. Điểm này không phải cực đại hay cực tiểu.]),
  (stem:[Hai nguồn cùng pha cách nhau $12 "cm"$, bước sóng $3 "cm"$. Số điểm cực đại trên đoạn nối hai nguồn, không tính hai nguồn, là], options:([7],[8],[9],[6]), ans:"A", sol:[$-12<3k<12 => -4<k<4$. Có 7 số nguyên từ $-3$ đến $3$. Hai đầu bị loại.]),
  (stem:[Trên đoạn nối hai nguồn cùng pha, khoảng cách từ một cực đại đến cực tiểu gần nhất là $0,6 "cm"$. Bước sóng bằng], options:([$1,2 "cm"$],[$2,4 "cm"$],[$0,6 "cm"$],[$4,8 "cm"$]), ans:"B", sol:[Trên đoạn nối nguồn, cực đại–cực tiểu gần nhau cách $lambda/4$. Vậy $lambda=4 times 0,6=2,4 "cm"$.]),
  (stem:[Ở hình C6, hai nguồn cùng pha có tần số $20 "Hz"$. M nằm trên cực đại bậc 2, tức $abs(d_2-d_1)=2lambda$. Tốc độ truyền sóng bằng], options:([$20 "cm/s"$],[$80 "cm/s"$],[$40 "cm/s"$],[$160 "cm/s"$]), ans:"C", sol:[$2lambda=17-13=4 "cm" => lambda=2 "cm"$. Suy ra $v=lambda f=40 "cm/s"$.]),
)
#let co-ds = (
  (stem:[Hai nguồn cùng pha cách nhau $10 "cm"$, $f=20 "Hz"$, $v=60 "cm/s"$. M có $d_1=11,5 "cm"$, $d_2=16 "cm"$. Không tính hai nguồn khi đếm trên đoạn nối nguồn.], statements:([Bước sóng bằng $3 "cm"$.],[M là điểm cực đại.],[Có 7 điểm cực đại trên đoạn nối hai nguồn.],[Hai cực đại liên tiếp trên đoạn nối nguồn cách nhau $0,75 "cm"$.]), ans-tf:("Đ","S","Đ","S"), sol:[a) $lambda=60/20=3 "cm"$. b) $abs(delta)=4,5 "cm"=1,5lambda$: cực tiểu. c) $-10/3<k<10/3$ cho 7 giá trị. d) Khoảng cách đúng là $lambda/2=1,5 "cm"$.]),
  (stem:[Hai nguồn cùng pha; mỗi sóng tới các điểm xét có biên độ $1,5 "mm"$; $lambda=4 "cm"$. O cách đều hai nguồn; P có $abs(delta)=2 "cm"$; Q có $abs(delta)=4 "cm"$.], statements:([Biên độ tại O bằng $3 "mm"$.],[Biên độ tại P bằng $1,5 "mm"$.],[Q là điểm cực đại.],[Nếu đổi hai nguồn thành ngược pha, giữ các điều kiện khác, O là cực tiểu.]), ans-tf:("Đ","S","Đ","Đ"), sol:[a) O có $delta=0$, $A_O=2A_0=3 "mm"$. b) P có $abs(delta)=lambda/2$, biên độ bằng 0. c) Q có $abs(delta)=lambda$: cực đại. d) Khi nguồn ngược pha, đường trung trực thành cực tiểu.]),
)
#let co-ngan = (
  (stem:[Hai nguồn cùng pha có $f=12 "Hz"$, $v=48 "cm/s"$. M cách hai nguồn $15 "cm"$ và $21 "cm"$. Tính tỉ số $abs(d_2-d_1)/lambda$.],ans:"1,5",sol:[$lambda=48/12=4 "cm"$; tỉ số $6/4=1,5$. M là cực tiểu.]),
  (stem:[Hai nguồn cùng pha cách nhau $9 "cm"$, $lambda=4 "cm"$. Có bao nhiêu điểm cực đại nằm giữa hai nguồn (không tính nguồn)?],ans:"5",sol:[$-9<4k<9 => -2,25<k<2,25$. Lấy $k=-2,-1,0,1,2$: 5 điểm.]),
  (stem:[Hai cực đại liên tiếp trên đoạn nối hai nguồn cùng pha cách nhau $1,2 "cm"$. Tần số nguồn $25 "Hz"$. Tính tốc độ truyền sóng, theo $"cm/s"$.],ans:"60",sol:[$lambda=2 times 1,2=2,4 "cm"$; $v=2,4 times 25=60 "cm/s"$.]),
)

#let sang-tn = (
  (stem:[Thí nghiệm Young có $a=0,5 "mm"$, $D=1,5 "m"$, $lambda=0,6 "μm"$. Khoảng vân bằng],options:([$0,18 "mm"$],[$0,5 "mm"$],[$1,8 "mm"$],[$4,5 "mm"$]),ans:"C",sol:[$i=lambda D/a=0,6 times (1,5)/(0,5)=1,8 "mm"$ theo bộ đơn vị μm–m–mm.]),
  (stem:[Khoảng vân $i=1,2 "mm"$. Vân sáng bậc 3 cách vân sáng trung tâm một khoảng],options:([$2,4 "mm"$],[$3,6 "mm"$],[$4,8 "mm"$],[$3,0 "mm"$]),ans:"B",sol:[$abs(x)=3i=3,6 "mm"$. Vân trung tâm có bậc 0.]),
  (stem:[Khoảng vân $i=0,8 "mm"$. Vân tối thứ 4 kể từ trung tâm, ở phía dương, có tọa độ],options:([$3,2 "mm"$],[$2,4 "mm"$],[$3,6 "mm"$],[$2,8 "mm"$]),ans:"D",sol:[$x=(4-1/2)i=3,5 times 0,8=2,8 "mm"$.]),
  (stem:[Khoảng vân $i=1 "mm"$. Khoảng cách giữa vân sáng bậc 2 bên trái và vân tối thứ 3 bên phải trung tâm là],options:([$4,5 "mm"$],[$0,5 "mm"$],[$5 "mm"$],[$3,5 "mm"$]),ans:"A",sol:[$x_1=-2i$, $x_2=2,5i$; $abs(x_2-x_1)=4,5i=4,5 "mm"$.]),
  (stem:[Giữ nguyên bước sóng, tăng $D$ lên 1,2 lần và giảm $a$ còn 0,8 lần. Khoảng vân mới bằng],options:([$0,96i$],[$0,67i$],[$1,5i$],[$2i$]),ans:"C",sol:[$i'/i=(D'/D)(a/a')=(1,2)/(0,8)=1,5$.]),
  (stem:[Đo từ tâm vân sáng thứ 1 đến tâm vân sáng thứ 7 trong một dãy liên tiếp được $9 "mm"$. Biết $a=0,6 "mm"$, $D=1,5 "m"$. Bước sóng bằng],options:([$500 "nm"$],[$600 "nm"$],[$700 "nm"$],[$360 "nm"$]),ans:"B",sol:[7 vân liên tiếp tạo 6 khoảng: $i=9/6=1,5 "mm"$. $lambda=a i/D=0,6 "μm"=600 "nm"$.]),
)
#let sang-ds = (
  (stem:[Young: $lambda=0,6 "μm"$, $a=0,5 "mm"$, $D=1 "m"$. Xét miền màn từ $-4,2 "mm"$ đến $+4,2 "mm"$, tính cả hai mép.],statements:([Khoảng vân bằng $1,2 "mm"$.],[Tại $x=3 "mm"$ là vân sáng.],[Miền màn có 7 vân sáng.],[Miền màn có 8 vân tối.]),ans-tf:("Đ","S","Đ","Đ"),sol:[a) $i=1,2 "mm"$. b) $x/i=2,5$: vân tối. c) $-3,5<=k<=3,5$ cho 7 số nguyên. d) Các vị trí tối là $±0,6$; $±1,8$; $±3,0$; $±4,2 "mm"$: 8 vân.]),
  (stem:[Một nhóm đo từ tâm sáng thứ 1 đến tâm sáng thứ 6 liên tiếp, được $L=6 "mm"$. Giữ nguồn sáng và hai khe không đổi.],statements:([Khoảng đo chứa 6 khoảng vân.],[Khoảng vân bằng $1,2 "mm"$.],[Đưa màn xa gấp đôi làm khoảng vân tăng gấp đôi.],[Nếu sai số tuyệt đối đọc hai đầu giữ nguyên, đo nhiều khoảng giúp giảm sai số tương đối của $i$.]),ans-tf:("S","Đ","Đ","Đ"),sol:[a) 6 vân chỉ có 5 khoảng. b) $i=6/5=1,2 "mm"$. c) $i$ tỉ lệ với $D$. d) $i=L/5$; cùng sai số tuyệt đối của $L$, tăng chiều dài đo làm giảm sai số tương đối.]),
)
#let sang-ngan = (
  (stem:[Young: $lambda=500 "nm"$, $D=2 "m"$, $a=0,5 "mm"$. Tính khoảng vân theo mm.],ans:"2",sol:[$lambda=0,5 "μm"$; $i=0,5 times 2/(0,5)=2 "mm"$.]),
  (stem:[Khoảng vân $i=1 "mm"$. Có bao nhiêu vân sáng trong đoạn màn từ $x=-2,2 "mm"$ đến $x=3,4 "mm"$, kể cả hai đầu?],ans:"6",sol:[$-2,2<=k<=3,4$ cho $k=-2,-1,0,1,2,3$: 6 vân sáng.]),
  (stem:[Young: $a=0,8 "mm"$, $D=1,6 "m"$. Tại $x=3 "mm"$ là vân tối thứ 3 kể từ trung tâm. Tính bước sóng theo nm.],ans:"600",sol:[$3=2,5i => i=1,2 "mm"$. $lambda=a i/D=0,6 "μm"=600 "nm"$.]),
)

#let dung-tn = (
  (stem:[Chọn phát biểu đúng về sóng dừng trên dây.],options:([Nút có li độ bằng 0 ở mọi thời điểm.],[Bụng có li độ luôn lớn nhất.],[Nút truyền dọc dây với tốc độ $v$.],[Mọi điểm có cùng biên độ.]),ans:"A",sol:[Nút luôn đứng yên. Bụng có biên độ lớn nhất nhưng li độ vẫn biến đổi, có lúc bằng 0.]),
  (stem:[Hai nút liên tiếp cách nhau $15 "cm"$. Bước sóng bằng],options:([$15 "cm"$],[$7,5 "cm"$],[$60 "cm"$],[$30 "cm"$]),ans:"D",sol:[Khoảng nút–nút liên tiếp là $lambda/2$ nên $lambda=30 "cm"$.]),
  (stem:[Dây dài $90 "cm"$, hai đầu là nút, có 3 bụng. Bước sóng bằng],options:([$30 "cm"$],[$45 "cm"$],[$60 "cm"$],[$90 "cm"$]),ans:"C",sol:[$ell=3lambda/2 => lambda=2 times 90/3=60 "cm"$.]),
  (stem:[Dây hai đầu là nút có 5 nút tính cả hai đầu. Số bụng là],options:([5],[4],[6],[3]),ans:"B",sol:[Số bụng ít hơn số nút một đơn vị: $n=5-1=4$.]),
  (stem:[Dây một đầu nút, một đầu bụng dài $75 "cm"$, có 3 bụng tính cả đầu tự do. Bước sóng bằng],options:([$60 "cm"$],[$50 "cm"$],[$100 "cm"$],[$75 "cm"$]),ans:"A",sol:[$ell=(2n-1)lambda/4=5lambda/4 => lambda=4 times 75/5=60 "cm"$.]),
  (stem:[Dây có hai đầu là nút, chiều dài và tốc độ truyền sóng không đổi. Hai tần số cộng hưởng liên tiếp là $40 "Hz"$ và $60 "Hz"$. Tần số cơ bản bằng],options:([$10 "Hz"$],[$40 "Hz"$],[$100 "Hz"$],[$20 "Hz"$]),ans:"D",sol:[Hai đầu nút: các tần số là $n f_1$, cách nhau $f_1$. Suy ra $f_1=60-40=20 "Hz"$.]),
)
#let dung-ds = (
  (stem:[Dây dài $1,2 "m"$, hai đầu là nút, có 4 bụng khi $f=50 "Hz"$. Xét mô hình sóng dừng lí tưởng.],statements:([Có 5 nút tính cả hai đầu.],[Bước sóng bằng $0,3 "m"$.],[Tốc độ truyền sóng bằng $30 "m/s"$.],[Nút và bụng gần nhau nhất cách $0,15 "m"$.]),ans-tf:("Đ","S","Đ","Đ"),sol:[a) $N=n+1=5$. b) $lambda=2ell/n=0,6 "m"$. c) $v=0,6 times 50=30 "m/s"$. d) $lambda/4=0,15 "m"$.]),
  (stem:[Dây một đầu cố định (nút), một đầu tự do (bụng), $ell=0,6 "m"$, $v=24 "m/s"$. Chiều dài và tốc độ không đổi.],statements:([Tần số cơ bản bằng $10 "Hz"$.],[$20 "Hz"$ là một tần số tạo sóng dừng.],[Ở $30 "Hz"$, dây có 2 bụng tính cả đầu tự do.],[Hai tần số cộng hưởng liên tiếp cách nhau $10 "Hz"$.]),ans-tf:("Đ","S","Đ","S"),sol:[a) $f_1=v/(4ell)=10 "Hz"$. b) Chỉ có $10,30,50,... "Hz"$. c) $30=3f_1$ ứng với $n=2$. d) Khoảng cách là $2f_1=20 "Hz"$.]),
)
#let dung-ngan = (
  (stem:[Dây dài $80 "cm"$, hai đầu là nút, có 4 bụng ở $f=100 "Hz"$. Tính tốc độ truyền sóng theo $"m/s"$.],ans:"40",sol:[$lambda=2 times (0,8)/4=0,4 "m"$; $v=0,4 times 100=40 "m/s"$.]),
  (stem:[Trên dây có sóng dừng, gốc tại một nút, $A(x)=4abs(sin(2pi x/40))$ mm với $x$ tính bằng cm. Tính biên độ tại $x=10 "cm"$, theo mm.],ans:"4",sol:[$A(10)=4abs(sin(pi/2))=4 "mm"$. Đây là bụng gần gốc nhất.]),
  (stem:[Ống khí một đầu kín, một đầu hở có hai chiều dài cộng hưởng liên tiếp $17 "cm"$ và $51 "cm"$ ở $500 "Hz"$. Tính tốc độ âm theo $"m/s"$.],ans:"340",sol:[$lambda=2(0,51-0,17)=0,68 "m"$; $v=0,68 times 500=340 "m/s"$.]),
)

#let tron-tn = (
  (stem:[Giao thoa hai nguồn sóng nước cùng pha: $lambda=2,4 "cm"$, $abs(d_2-d_1)=6 "cm"$. Điểm xét là],options:([cực đại bậc 2.],[cực tiểu.],[cực đại bậc 3.],[không thuộc cực đại hay cực tiểu.]),ans:"B",sol:[$abs(delta)/lambda=6/(2,4)=2,5$: cực tiểu.]),
  (stem:[Trong Young, bước sóng và khoảng cách hai khe giữ nguyên. Đưa màn từ $D$ đến $1,5D$ thì khoảng vân],options:([tăng 1,5 lần.],[giảm 1,5 lần.],[tăng 2,25 lần.],[không đổi.]),ans:"A",sol:[$i=lambda D/a$ nên $i$ tăng 1,5 lần.]),
  (stem:[Dây hai đầu là nút có 4 bụng. Chiều dài dây bằng],options:([$lambda$],[$3lambda/2$],[$2lambda$],[$4lambda$]),ans:"C",sol:[$ell=n lambda/2=4lambda/2=2lambda$.]),
  (stem:[Đo từ vân sáng bậc $-3$ đến vân sáng bậc $+3$ được $7,2 "mm"$. Khoảng vân bằng],options:([$2,4 "mm"$],[$1,03 "mm"$],[$3,6 "mm"$],[$1,2 "mm"$]),ans:"D",sol:[Có $3-(-3)=6$ khoảng; $i=(7,2)/6=1,2 "mm"$. Có 7 vân nhưng chỉ 6 khoảng.]),
  (stem:[Đồ thị ở hình T5 biểu diễn biên độ sóng dừng theo vị trí. Trong một bó sóng, hai điểm không phải nút dao động],options:([luôn ngược pha.],[cùng pha.],[lệch pha $pi/2$.],[với cùng biên độ trong mọi trường hợp.]),ans:"B",sol:[Trong cùng một bó, hệ số không gian cùng dấu nên các điểm cùng pha; biên độ có thể khác nhau.]),
  (stem:[Dây một đầu nút, một đầu bụng có tần số cơ bản $15 "Hz"$. Tần số nhỏ nhất tiếp theo tạo được sóng dừng là],options:([$30 "Hz"$],[$60 "Hz"$],[$45 "Hz"$],[$75 "Hz"$]),ans:"C",sol:[Các tần số là bội lẻ của $f_1$: $15,45,75,... "Hz"$.]),
)
#let tron-ds = (
  (stem:[Young: $a=0,6 "mm"$, $D=1,2 "m"$. Hình T7 cho biết vân sáng bậc 2 ở $x=2,4 "mm"$.],statements:([Khoảng vân bằng $1,2 "mm"$.],[Bước sóng bằng $600 "nm"$.],[Vân tối thứ 2 bên phải có tọa độ $2,4 "mm"$.],[Từ $-2,4 "mm"$ đến $+2,4 "mm"$, tính cả hai đầu, có 5 vân sáng.]),ans-tf:("Đ","Đ","S","Đ"),sol:[a) $i=(2,4)/2=1,2 "mm"$. b) $lambda=a i/D=0,6 "μm"=600 "nm"$. c) $x=(2-1/2)i=1,8 "mm"$. d) Có các bậc $-2,-1,0,1,2$: 5 vân sáng.]),
)
#let tron-ngan = (
  (stem:[Hai nguồn cùng pha cách nhau $8 "cm"$, $lambda=2 "cm"$. Đếm số điểm cực tiểu giữa hai nguồn, không tính nguồn.],ans:"8",sol:[$-8<(k+1/2)2<8 => -4,5<k<3,5$. Các số nguyên từ $-4$ đến $3$: 8 điểm.]),
  (stem:[Dây dài $1 "m"$, hai đầu là nút, có 5 nút kể cả hai đầu khi $f=80 "Hz"$. Tính tốc độ truyền sóng theo $"m/s"$.],ans:"40",sol:[5 nút nên có 4 bụng. $lambda=2ell/4=0,5 "m"$; $v=0,5 times 80=40 "m/s"$.]),
  (stem:[Young dùng $lambda=0,5 "μm"$, $a=0,5 "mm"$. Cần đưa màn ra xa thêm bao nhiêu mét để khoảng vân tăng từ $1 "mm"$ lên $1,5 "mm"$?],ans:"0,5",sol:[$Delta D=a Delta i/lambda=0,5 times (0,5)/(0,5)=0,5 "m"$ theo bộ đơn vị mm–mm–μm. Cũng có thể tính $D_1=1 "m"$, $D_2=1,5 "m"$.]),
)
