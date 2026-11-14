#import "../cau-hinh.typ": *
#import "images/bai-18-hinh.typ": bai-18-hinh

#sbt-bai(num: "18", title: "Công suất", label: <bai-18>)

= Phần I. Trắc nghiệm khách quan
#sbt-instructions(reset: true)[Chọn một phương án đúng trong mỗi câu.]

// MCQ-01
#vp-question(
  [Một ô tô điện khối lượng $m$ chuyển động thẳng nhanh dần đều từ nghỉ với gia tốc không đổi $a$ trên đường ngang. Giả sử lực cản tổng cộng tỉ lệ với tốc độ: $F_c = b v$, với $b>0$ không đổi. Công suất tức thời của lực kéo động cơ phụ thuộc thời gian $t$ theo quy luật nào?],
  type: "mcq",
  options: (
    [Tỉ lệ thuận với $t$.],
    [Tỉ lệ thuận với $t^2$.],
    [Là tổng của một số hạng tỉ lệ với $t$ và một số hạng tỉ lệ với $t^2$.],
    [Không đổi theo thời gian vì gia tốc không đổi.],
  ),
  ans: "C",
  sol: [$v = a t$ và $F_k - b v = m a => F_k = m a + b a t$. Do đó
    $ P = F_k v = m a^2 t + b a^2 t^2. $
    #align(center, bai-18-hinh("p-t-mcq1"))
    Phần $m a^2 t$ dùng để tăng động năng, phần $b a^2 t^2$ dùng để thắng lực cản.],
)

// MCQ-02
#vp-question(
  [Một xe tải leo dốc dài, động cơ đã hoạt động ở công suất tối đa $P_(max)$. Khi gặp đoạn dốc lớn hơn, người lái chuyển từ số 4 về số 1. Xét về công suất và lực kéo, mục đích chính của thao tác này là],
  type: "mcq",
  options: (
    [tăng công suất của động cơ vượt quá $P_(max)$.],
    [giảm tốc độ xe ứng với cùng tốc độ quay của động cơ, nhờ đó tăng lực kéo ở bánh xe.],
    [giảm lực ma sát nghỉ giữa bánh xe và mặt đường.],
    [đưa công có ích của động cơ về bằng không để tiết kiệm năng lượng.],
  ),
  ans: "B",
  sol: [Với công suất ở bánh xe gần bằng $P_(max)$, lực kéo $F_k = P_(max) / v$. Số thấp làm bánh xe quay chậm hơn ứng với cùng tốc độ quay động cơ, tức xe chạy chậm hơn, nên lực kéo lớn hơn để thắng thành phần $m g sin(alpha)$ của trọng lực.],
)

// MCQ-03
#vp-question(
  [Một đoàn tàu điện chạy đều trên đường thẳng nằm ngang. Giả sử lực cản tổng cộng tỉ lệ với bình phương tốc độ: $F_c = k v^2$. Để tốc độ chạy đều tăng từ $40 thin "km/h"$ lên $80 thin "km/h"$, công suất kéo phải tăng bao nhiêu lần?],
  type: "mcq",
  options: ([$2$ lần.], [$4$ lần.], [$8$ lần.], [$16$ lần.]),
  ans: "C",
  sol: [Chạy đều nên $F_k = F_c = k v^2$, suy ra $P = F_k v = k v^3$.
    $ frac(P_2, P_1) = (frac(v_2, v_1))^3 = 2^3 = 8. $],
)

// MCQ-04
#vp-question(
  [Xét mô hình xe máy điện có động cơ phát công suất không đổi $P_0$ ngay từ lúc xe bắt đầu chuyển động từ nghỉ ($v = 0$). Bỏ qua lực cản. Phát biểu nào đúng?],
  type: "mcq",
  options: (
    [Xe chuyển động thẳng nhanh dần đều.],
    [Lực kéo của động cơ không đổi trong suốt quá trình.],
    [Tốc độ của xe tăng tỉ lệ thuận với thời gian.],
    [Theo mô hình, lực kéo $F = P_0 / v$ và gia tốc tiến tới vô cùng khi $v -> 0$; trong thực tế lực kéo bị giới hạn bởi ma sát nghỉ cực đại giữa lốp và mặt đường.],
  ),
  ans: "D",
  sol: [$F = P_0 / v$ giảm khi $v$ tăng nên gia tốc giảm, không phải chuyển động nhanh dần đều. Tại $v -> 0$, $F -> infinity$: điều này không thể xảy ra vì lốp sẽ trượt khi lực kéo vượt ma sát nghỉ cực đại. Theo định lí động năng, $P_0 t = frac(1, 2) m v^2$, nên $v ∝ sqrt(t)$, không tỉ lệ với $t$.],
)

// MCQ-05
#vp-question(
  [Động cơ ô tô hoạt động với công suất không đổi $P = 60 thin "kW"$. Đồ thị bên biểu diễn lực kéo $F$ theo tốc độ $v$ của xe, đi qua $A(10 thin "m/s"; 6000 thin "N")$ và $B(30 thin "m/s"; 2000 thin "N")$.
    #align(center, bai-18-hinh("f-v"))
    Diện tích hình chữ nhật tạo bởi hai đường gióng từ một điểm trên đồ thị xuống hai trục biểu diễn đại lượng nào?],
  type: "mcq",
  options: (
    [Công của lực kéo trên quãng đường $1 thin "m"$.],
    [Công suất tức thời của lực kéo.],
    [Động lượng của xe tại thời điểm tương ứng.],
    [Gia tốc tức thời của xe.],
  ),
  ans: "B",
  sol: [Diện tích bằng $F v$, đúng bằng công suất tức thời $P = F v$. Hai hình chữ nhật có cùng diện tích $6000 times 10 = 2000 times 30 = 60000 thin "W"$. Công trên $1 thin "m"$ có độ lớn $F times 1 thin "m"$, không phải $F v$.],
)

// MCQ-06
#vp-question(
  [Vận động viên nâng quả tạ $m = 80 thin "kg"$ theo phương thẳng đứng từ nghỉ lên độ cao $2 thin "m"$ trong $"1,6" thin "s"$: nhanh dần đều trên $1 thin "m"$ đầu, rồi chậm dần đều trên $1 thin "m"$ sau và dừng lại. Lấy $g = 10 thin "m/s"^2$. Nhận định nào về công suất của lực nâng là đúng?],
  type: "mcq",
  options: (
    [Công suất tức thời khi tạ ở độ cao $1 thin "m"$ bằng công suất trung bình của cả quá trình.],
    [Công suất tức thời luôn lớn hơn công suất trung bình.],
    [Công suất tức thời lớn nhất khi tạ vừa tới độ cao $1 thin "m"$ (cuối giai đoạn nhanh dần) và bằng không ở lúc đầu và lúc cuối.],
    [Công suất tức thời không đổi trong suốt quá trình nâng.],
  ),
  ans: "C",
  sol: [Hai giai đoạn có cùng quãng đường và cùng tốc độ trung bình $v_(max) / 2$, nên mỗi giai đoạn kéo dài $"0,8" thin "s"$.
    $ a = frac(2 times 1, "0,8"^2) = "3,125" thin "m/s"^2, quad v_(max) = "2,5" thin "m/s". $
    Giai đoạn 1: $F_1 = m(g+a) = 1050 thin "N"$, $P$ tăng tuyến tính đến $2625 thin "W"$. Giai đoạn 2: $F_2 = m(g-a) = 550 thin "N"$, $P$ giảm từ $1375 thin "W"$ về 0. Công suất trung bình bằng công $m g h = 1600 thin "J"$ chia cho $"1,6" thin "s"$, tức $1000 thin "W"$.
    #align(center, bai-18-hinh("p-t-nang-ta"))],
)

// MCQ-07
#vp-question(
  [Một tời nâng gồm động cơ điện, hộp giảm tốc (hiệu suất $90%$), tang cuốn cáp (hiệu suất $85%$) và cụm ròng rọc (hiệu suất $95%$) nối tiếp nhau. Hiệu suất của cả hệ truyền động sau động cơ là],
  type: "mcq",
  options: ([$90%$.], [$270%$.], [$"72,675"%$.], [$"76,5"%$.]),
  ans: "C",
  sol: [Công suất ra của khâu trước là công suất vào của khâu sau, nên
    $ H = H_1 H_2 H_3 = "0,90" times "0,85" times "0,95" = "0,72675" = "72,675"%. $],
)

// MCQ-08
#vp-question(
  [Hiệu suất chuyển năng lượng dự trữ thành công ở bánh xe của ô tô điện (từ pin) thường gần gấp ba lần ô tô động cơ đốt trong (từ nhiên liệu). Nguyên nhân vật lí chủ yếu là],
  type: "mcq",
  options: (
    [ô tô điện không chịu ma sát lăn.],
    [động cơ đốt trong là động cơ nhiệt; phần lớn năng lượng của nhiên liệu buộc phải tỏa ra môi trường dưới dạng nhiệt qua khí thải và hệ làm mát.],
    [pin của ô tô điện không tỏa nhiệt khi cấp điện cho động cơ.],
    [ô tô động cơ đốt trong không thực hiện công khi chạy trên đường ngang.],
  ),
  ans: "B",
  sol: [Động cơ nhiệt chỉ biến một phần nhiệt lượng thành công; phần còn lại phải nhả ra môi trường. Động cơ điện biến đổi điện năng thành cơ năng với hao phí nhỏ hơn nhiều. Cả hai loại xe đều chịu ma sát lăn, và pin vẫn tỏa nhiệt.],
)

// MCQ-09
#vp-question(
  [Đồ thị bên mô tả công suất điện $P(t)$ mà một trụ sạc cung cấp khi sạc pin cho xe điện trong $45$ phút: giữ $250 thin "kW"$ trong $20$ phút đầu, rồi giảm đều về $20 thin "kW"$ tại phút thứ $45$.
    #align(center, bai-18-hinh("sac-pin"))
    Điện năng trụ sạc cung cấp trong $45$ phút được xác định bằng],
  type: "mcq",
  options: (
    [tích của $250 thin "kW"$ với $45$ phút.],
    [tích của trung bình cộng $250 thin "kW"$ và $20 thin "kW"$ với $45$ phút.],
    [hệ số góc của đoạn đồ thị từ phút $20$ đến phút $45$.],
    [diện tích hình phẳng giới hạn bởi đồ thị $P(t)$, trục hoành và hai đường $t = 0$, $t = 45$ phút.],
  ),
  ans: "D",
  sol: [Điện năng là diện tích dưới đồ thị công suất theo thời gian. Hình gồm một hình chữ nhật và một hình thang:
    $ W = 250 times frac(20, 60) + frac(250 + 20, 2) times frac(25, 60) approx "139,6" thin "kWh". $
    Phương án A, B lần lượt cho $"187,5" thin "kWh"$ và $"101,25" thin "kWh"$; hệ số góc có đơn vị kW/phút, không phải năng lượng.],
)

// MCQ-10
#vp-question(
  [Máy bơm đưa nước từ mặt kênh lên độ cao $h$ rồi phun ra khỏi miệng ống với tốc độ $v$. Trong thời gian $t$, khối lượng nước được bơm là $m$. Coi nước ở mặt kênh đứng yên; bỏ qua ma sát trong ống. Công suất có ích máy bơm cung cấp cho nước là],
  type: "mcq",
  options: (
    [$P = frac(m g h, t)$.],
    [$P = frac(m v^2, 2 t)$.],
    [$P = frac(m g h, t) + frac(m v^2, 2 t)$.],
    [công suất toàn phần của động cơ chia cho $g$.],
  ),
  ans: "C",
  sol: [Nước vừa tăng thế năng $m g h$ vừa tăng động năng $frac(1, 2) m v^2$:
    $ P_("ích") = frac(m g h + frac(1, 2) m v^2, t). $
    Phương án D không có thứ nguyên của công suất.],
)

// MCQ-11
#vp-question(
  [Một tàu ngầm chạy đều theo phương ngang. Giả sử lực cản của nước tỉ lệ với lũy thừa bậc ba của tốc độ: $F_c = c v^3$. Nếu công suất đẩy có ích tăng $16$ lần thì tốc độ chạy đều tăng],
  type: "mcq",
  options: ([$2$ lần.], [$4$ lần.], [$2 sqrt(2)$ lần.], [$8$ lần.]),
  ans: "A",
  sol: [Chạy đều nên $F = c v^3$, do đó $P = F v = c v^4$. Khi $P$ tăng $16$ lần, $v$ tăng $root(4, 16) = 2$ lần.],
)

// MCQ-12
#vp-question(
  [Cần cẩu nâng khối đá $m = 2 thin "tấn"$ thẳng đứng từ nghỉ với gia tốc không đổi $a = "0,5" thin "m/s"^2$. Lấy $g = "9,8" thin "m/s"^2$, bỏ qua lực cản. Công suất tức thời của lực căng cáp tại $t = 4 thin "s"$ là],
  type: "mcq",
  options: ([$"41,2" thin "kW"$.], [$"39,2" thin "kW"$.], [$"20,6" thin "kW"$.], [$"82,4" thin "kW"$.]),
  ans: "A",
  sol: [$T = m(g + a) = 20600 thin "N"$, $v = a t = 2 thin "m/s"$.
    $ P = T v = 41200 thin "W" = "41,2" thin "kW". $
    Phương án B ứng với việc dùng $m g$ thay cho lực căng.],
)

// MCQ-13
#vp-question(
  [Ô tô điện có công suất tối đa $P_(max)$ chạy trên đường thử ngang. Lực cản $F_c = A + B v^2$, với $A, B > 0$. Khi xe đạt tốc độ tối đa $v_(max)$, nhận định nào *sai*?],
  type: "mcq",
  options: (
    [Gia tốc của xe bằng không.],
    [Lực kéo bằng lực cản: $F_k = A + B v_(max)^2$.],
    [Công suất kéo bằng $P_(max)$.],
    [Nếu ngắt động cơ, xe tiếp tục chuyển động thẳng đều với tốc độ $v_(max)$.],
  ),
  ans: "D",
  sol: [Tốc độ tối đa đạt được khi động cơ phát $P_(max)$ và lực kéo cân bằng lực cản, nên A, B, C đúng. Khi ngắt động cơ, lực cản $A + B v^2 > 0$ vẫn còn và làm xe chậm dần.],
)

// MCQ-14
#vp-question(
  [Kéo con lắc đơn lệch góc $alpha_0$ rồi thả nhẹ. Bỏ qua mọi lực cản. Khi quả nặng đi từ vị trí biên về vị trí cân bằng, công suất tức thời của trọng lực],
  type: "mcq",
  options: (
    [bằng không ở vị trí biên, tăng đến cực đại tại một vị trí trung gian, rồi giảm về không ở vị trí cân bằng.],
    [luôn bằng không vì lực căng dây luôn vuông góc với quỹ đạo.],
    [tăng dần đều từ không đến cực đại tại vị trí cân bằng.],
    [không đổi trong suốt quá trình.],
  ),
  ans: "A",
  sol: [$P = m g v cos(beta)$, với $beta$ là góc giữa trọng lực và vận tốc. Ở biên $v = 0$; ở vị trí cân bằng vận tốc nằm ngang nên $cos(beta) = 0$. Giữa hai vị trí, $P > 0$, nên $P$ phải đạt cực đại ở một vị trí trung gian. Lực căng vuông góc quỹ đạo, nhưng câu hỏi xét trọng lực.],
)

// MCQ-15
#vp-question(
  [Trên hóa đơn tiền điện, điện năng tiêu thụ được tính theo “số điện”, mỗi số bằng $1 thin "kWh"$. Phát biểu nào đúng?],
  type: "mcq",
  options: (
    [kWh là đơn vị công suất của dòng điện trong $1$ giờ.],
    [$1 thin "kWh"$ là năng lượng mà thiết bị công suất $1 thin "kW"$ tiêu thụ trong $1$ giờ, bằng $"3,6" times 10^6 thin "J"$.],
    [kWh là đơn vị cường độ dòng điện trong mạng điện gia đình.],
    [Công tơ điện gia đình đo trực tiếp công suất tức thời của các thiết bị.],
  ),
  ans: "B",
  sol: [$1 thin "kWh" = 1000 thin "W" times 3600 thin "s" = "3,6" times 10^6 thin "J"$. Đây là đơn vị năng lượng; công tơ cộng dồn điện năng tiêu thụ theo thời gian.],
)

// MCQ-16
#vp-question(
  [Một máy bơm nhiệt sưởi ấm trong nhà có hệ số hiệu quả $"COP" = 4$: tiêu thụ $1 thin "kWh"$ điện thì cung cấp cho phòng $4 thin "kWh"$ nhiệt. Một học sinh cho rằng máy có “hiệu suất 400%” nên vi phạm định luật bảo toàn năng lượng. Ý kiến này sai vì],
  type: "mcq",
  options: (
    [máy tự sinh ra năng lượng từ chân không.],
    [hiệu suất của mọi máy nhiệt đều có thể vượt 100% nếu dùng môi chất mới.],
    [công suất điện chỉ đo được bằng VA, không đo được bằng W.],
    [điện năng chủ yếu dùng để chạy máy nén, chuyển nhiệt lượng lấy từ không khí bên ngoài vào trong nhà; nhiệt phòng nhận gồm cả phần nhiệt đó nên năng lượng vẫn bảo toàn.],
  ),
  ans: "D",
  sol: [Nhiệt phòng nhận $Q_("nóng") = Q_("lạnh") + W_("điện")$. Do có thêm $Q_("lạnh")$ lấy từ môi trường bên ngoài nên $Q_("nóng") > W_("điện")$. COP không phải hiệu suất biến đổi một dạng năng lượng thành dạng khác.],
)

// MCQ-17
#vp-question(
  [Ô tô điện chạy đều $120 thin "km/h"$ trên đường cao tốc nằm ngang, công suất điện lấy từ pin là $45 thin "kW"$. Hiệu suất biến điện năng thành công ở bánh xe là $90%$. Lực cản tổng cộng tác dụng lên xe là],
  type: "mcq",
  options: ([$1350 thin "N"$.], [$1215 thin "N"$.], [$375 thin "N"$.], [$4050 thin "N"$.]),
  ans: "B",
  sol: [$v = frac(120, "3,6") = frac(100, 3) thin "m/s"$, $P_("ích") = "0,90" times 45000 = 40500 thin "W"$. Xe chạy đều nên
    $ F_c = F_k = frac(P_("ích"), v) = 1215 thin "N". $
    Phương án A ứng với việc quên hiệu suất.],
)

// MCQ-18
#vp-question(
  [Học sinh khối lượng $50 thin "kg"$ đi bộ lên độ cao $16 thin "m"$ trong $40 thin "s"$; lần thứ hai chạy lên cùng cầu thang trong $20 thin "s"$. Coi tốc độ đầu và cuối mỗi lần không đáng kể; chỉ xét công nâng trọng tâm. So sánh công và công suất có ích hai lần.],
  type: "mcq",
  options: (
    [Công lần 2 gấp đôi lần 1; công suất hai lần bằng nhau.],
    [Công và công suất lần 2 đều gấp đôi lần 1.],
    [Công và công suất hai lần bằng nhau vì cùng độ cao.],
    [Công hai lần bằng nhau; công suất lần 2 gấp đôi lần 1.],
  ),
  ans: "D",
  sol: [Công có ích $A = m g h = 50 times "9,8" times 16 = 7840 thin "J"$ cho cả hai lần. Công suất $P = A / t$, thời gian giảm một nửa nên công suất tăng gấp đôi: $196 thin "W"$ và $392 thin "W"$.],
)

// MCQ-19
#vp-question(
  [Tấm pin mặt trời diện tích $2 thin "m"^2$ nhận bức xạ chiếu vuông góc với cường độ $1000 thin "W/m"^2$. Khi nối với tải, pin cho hiệu điện thế $40 thin "V"$ và dòng điện $10 thin "A"$. Hiệu suất của tấm pin là],
  type: "mcq",
  options: ([$20%$.], [$40%$.], [$25%$.], [$80%$.]),
  ans: "A",
  sol: [$P_("tp") = 1000 times 2 = 2000 thin "W"$, $P_("ích") = U I = 400 thin "W"$, nên $H = frac(400, 2000) = 20%$.],
)

// MCQ-20
#vp-question(
  [Lực kéo tác dụng lên toa tàu $10 thin "tấn"$ biến thiên theo quãng đường $s$ như hình. Toa bắt đầu chuyển động từ nghỉ tại $s = 0$; bỏ qua ma sát.
    #align(center, bai-18-hinh("f-s"))
    Công suất tức thời của lực kéo tại $s = 20 thin "m"$ là],
  type: "mcq",
  options: ([$"22,36" thin "kW"$.], [$"50,00" thin "kW"$.], [$"44,72" thin "kW"$.], [$"100,00" thin "kW"$.]),
  ans: "A",
  sol: [Công trên $20 thin "m"$ đầu: $A = 5000 times 20 = 10^5 thin "J"$. Theo định lí động năng:
    $ v = sqrt(frac(2 A, m)) = sqrt(20) approx "4,472" thin "m/s". $
    $ P = F v = 5000 sqrt(20) approx 22360 thin "W" = "22,36" thin "kW". $],
)

= Phần II. Trắc nghiệm Đúng/Sai
#sbt-instructions(reset: true)[Xác định mỗi phát biểu là đúng hay sai.]

// TF-01
#vp-question(
  [Ô tô điện cùng hành khách có khối lượng $m = 2600 thin "kg"$ bắt đầu chuyển động thẳng từ nghỉ trên đường ngang. Từ $t = 0$ đến $t_1 = 5 thin "s"$, xe nhanh dần đều với $a = "2,5" thin "m/s"^2$. Lực cản tổng cộng không đổi $F_c = 500 thin "N"$. Sau $t_1$, động cơ giữ công suất không đổi bằng công suất tối đa $P_(max)$, bằng công suất tại thời điểm $t_1$.],
  type: "tf",
  statements: (
    [Trong $5 thin "s"$ đầu, lực kéo của động cơ không đổi và bằng $7000 thin "N"$.],
    [Trong $5 thin "s"$ đầu, công suất tức thời của lực kéo tỉ lệ thuận với $t$.],
    [$P_(max) = "87,5" thin "kW"$.],
    [Sau $t_1$, công suất không đổi nên xe tiếp tục nhanh dần đều với gia tốc $"2,5" thin "m/s"^2$ đến khi đạt tốc độ tối đa.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [a) $F_k = m a + F_c = 6500 + 500 = 7000 thin "N"$.
    #parbreak() b) $v = "2,5" t$, nên $P = F_k v = 17500 t$ (W).
    #parbreak() c) $v_1 = "12,5" thin "m/s"$, $P_(max) = 7000 times "12,5" = 87500 thin "W"$.
    #parbreak() d) Khi $P$ không đổi, $F_k = P_(max) / v$ giảm khi $v$ tăng, nên gia tốc $a = (F_k - F_c) / m$ giảm dần về không.],
)

// TF-02
#vp-question(
  [Cần cẩu dùng động cơ có công suất điện định mức $120 thin "kW"$ nâng container $M = 24 thin "tấn"$ lên cao $h = 25 thin "m"$. Hiệu suất của cả hệ cẩu là $H = 80%$. Lấy $g = "9,8" thin "m/s"^2$; bỏ qua lực cản.],
  type: "tf",
  statements: (
    [Công có ích để nâng container lên cao $25 thin "m"$ là $"5,88" times 10^6 thin "J"$.],
    [Công suất cơ học có ích lớn nhất mà cần cẩu truyền cho container là $150 thin "kW"$.],
    [Nếu động cơ chạy ở công suất định mức và container đi lên đều suốt quãng đường (bỏ qua giai đoạn tăng tốc và giảm tốc), thời gian nâng là $"61,25" thin "s"$.],
    [Nếu container được nâng nhanh dần đều từ nghỉ với $a = "0,2" thin "m/s"^2$, thì khi tốc độ đạt $"0,3" thin "m/s"$, công suất của lực nâng nhỏ hơn khi nâng đều với cùng tốc độ đó.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S"),
  sol: [a) $A_("ích") = M g h = 24000 times "9,8" times 25 = "5,88" times 10^6 thin "J"$.
    #parbreak() b) $P_("ích") = H P_("điện") = "0,80" times 120 = 96 thin "kW"$. Giá trị $150 thin "kW"$ là do chia cho hiệu suất thay vì nhân.
    #parbreak() c) $t = frac("5,88" times 10^6, 96000) = "61,25" thin "s"$.
    #parbreak() d) Nâng nhanh dần: $P = M(g + a) v = 72000 thin "W"$; nâng đều: $P = M g v = 70560 thin "W"$. Công suất khi tăng tốc lớn hơn. Cả hai giá trị đều nhỏ hơn $96 thin "kW"$ nên cần cẩu đáp ứng được.],
)

// TF-03
#vp-question(
  [Một nhà máy thủy điện có các tổ máy, mỗi tổ phát công suất điện định mức $240 thin "MW"$. Độ chênh giữa mực nước thượng lưu và hạ lưu là $h = 70 thin "m"$. Hiệu suất biến thế năng của nước thành điện năng của mỗi tổ máy là $H = 88%$. Lấy $rho = 1000 thin "kg/m"^3$, $g = "9,8" thin "m/s"^2$; bỏ qua động năng của nước ở mực thượng lưu và hạ lưu.],
  type: "tf",
  statements: (
    [Khi $1 thin "m"^3$ nước chảy từ mực thượng lưu xuống mực hạ lưu, thế năng trọng trường giảm $"6,86" times 10^5 thin "J"$.],
    [Khi một tổ máy phát công suất định mức, công suất toàn phần của dòng nước qua tổ máy xấp xỉ $"272,73" thin "MW"$.],
    [Lưu lượng nước qua một tổ máy khi phát công suất định mức xấp xỉ $"397,6" thin "m"^3"/s"$.],
    [Nếu độ chênh mực nước tăng từ $70 thin "m"$ lên $80 thin "m"$, với cùng lưu lượng và hiệu suất, công suất phát điện của tổ máy giảm.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [a) $Delta W_t = rho V g h = 1000 times 1 times "9,8" times 70 = 686000 thin "J"$.
    #parbreak() b) $P_("tp") = frac(240, "0,88") approx "272,73" thin "MW"$.
    #parbreak() c) $P_("tp") = rho Q g h$, nên
    $ Q = frac(240 times 10^6, "0,88" times 1000 times "9,8" times 70) approx "397,6" thin "m"^3"/s". $
    d) $P_("phát") = H rho Q g h$ tỉ lệ với $h$; công suất tăng lên $frac(80, 70)$ lần, không giảm.],
)

// TF-04
#vp-question(
  [Đồ thị bên biểu diễn công suất tức thời $P$ của một máy kéo theo thời gian $t$ trong $60 thin "s"$, gồm các đoạn thẳng $O A$, $A B$, $B C$ với $A(10 thin "s"; 40 thin "kW")$, $B(40 thin "s"; 40 thin "kW")$, $C(60 thin "s"; 10 thin "kW")$.
    #align(center, bai-18-hinh("p-t-may-keo"))],
  type: "tf",
  statements: (
    [Trong $10 thin "s"$ đầu, máy kéo thực hiện công $400 thin "kJ"$.],
    [Tổng công máy kéo thực hiện trong $60 thin "s"$ là $"1,9" times 10^6 thin "J"$.],
    [Công suất trung bình trong $60 thin "s"$ xấp xỉ $"31,67" thin "kW"$.],
    [Tại $t = 50 thin "s"$, công suất tức thời của máy kéo là $25 thin "kW"$.],
  ),
  ans-tf: ("S", "Đ", "Đ", "Đ"),
  sol: [Công bằng diện tích dưới đồ thị $P(t)$.
    #parbreak() a) $A_1 = frac(1, 2) times 10 times 40 = 200 thin "kJ"$.
    #parbreak() b) $A_2 = 30 times 40 = 1200 thin "kJ"$, $A_3 = frac(40 + 10, 2) times 20 = 500 thin "kJ"$; tổng $1900 thin "kJ" = "1,9" times 10^6 thin "J"$.
    #parbreak() c) $P_("tb") = frac(1900, 60) approx "31,67" thin "kW"$.
    #parbreak() d) $t = 50 thin "s"$ là trung điểm đoạn $B C$: $P = frac(40 + 10, 2) = 25 thin "kW"$.],
)

// TF-05
#vp-question(
  [Thang máy gồm cabin $M_c = 1500 thin "kg"$ chở khách $m = 600 thin "kg"$ và đối trọng $M_("đt") = 1900 thin "kg"$, nối bằng cáp vắt qua puli dẫn động của động cơ như hình. Cabin đi lên đều với tốc độ $v = 4 thin "m/s"$. Bỏ qua khối lượng cáp, ma sát và lực cản không khí. Hiệu suất của động cơ là $H = 85%$; lấy $g = "9,8" thin "m/s"^2$.
    #align(center, bai-18-hinh("thang-may"))],
  type: "tf",
  statements: (
    [Lực căng cáp tác dụng lên cabin có độ lớn $20580 thin "N"$.],
    [Hiệu lực căng của hai nhánh cáp ở puli dẫn động là $1960 thin "N"$; đây là lực mà động cơ phải tạo ra qua puli để hệ chuyển động đều.],
    [Công suất cơ học có ích động cơ cần cung cấp là $"82,32" thin "kW"$.],
    [Công suất điện động cơ tiêu thụ xấp xỉ $"9,22" thin "kW"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [a) Cabin đi đều: $T_c = (M_c + m) g = 2100 times "9,8" = 20580 thin "N"$.
    #parbreak() b) Đối trọng đi xuống đều: $T_("đt") = 1900 times "9,8" = 18620 thin "N"$. Hiệu lực căng $20580 - 18620 = 1960 thin "N"$.
    #parbreak() c) $P_("ích") = 1960 times 4 = 7840 thin "W"$. Giá trị $"82,32" thin "kW" = 20580 times 4$ bỏ qua tác dụng của đối trọng.
    #parbreak() d) $P_("điện") = frac(7840, "0,85") approx 9224 thin "W" approx "9,22" thin "kW"$.],
)

= Phần III. Trắc nghiệm trả lời ngắn
#sbt-instructions(reset: true)[Ghi kết quả theo đơn vị và yêu cầu làm tròn trong đề.]

// SHORT-01
#vp-question(
  [Xe máy điện chạy đều $54 thin "km/h"$ trên đường ngang; lực cản tổng cộng là $160 thin "N"$. Pin cấp cho động cơ hiệu điện thế $72 thin "V"$, dòng điện $40 thin "A"$. Hiệu suất biến điện năng thành công của lực kéo bằng bao nhiêu phần trăm? Làm tròn đến một chữ số thập phân.],
  type: "short", ans: "83,3", short-boxes: 4,
  sol: [$v = 15 thin "m/s"$, $P_("ích") = 160 times 15 = 2400 thin "W"$, $P_("tp") = 72 times 40 = 2880 thin "W"$.
    $ H = frac(2400, 2880) approx "83,3"%. $],
)

// SHORT-02
#vp-question(
  [Máy bơm có công suất điện tiêu thụ $"6,0" thin "kW"$ hút nước mặn (khối lượng riêng $1025 thin "kg/m"^3$) từ kênh và xả qua miệng ống tiết diện $"0,02" thin "m"^2$ đặt cao $"4,5" thin "m"$ so với mặt nước kênh. Nước ra khỏi miệng ống với tốc độ $4 thin "m/s"$. Coi nước ở mặt kênh đứng yên; lấy $g = "9,8" thin "m/s"^2$. Hiệu suất của hệ thống bơm bằng bao nhiêu phần trăm? Làm tròn đến một chữ số thập phân.],
  type: "short", ans: "71,2", short-boxes: 4,
  sol: [Khối lượng nước bơm mỗi giây: $rho S v = 1025 times "0,02" times 4 = 82 thin "kg/s"$.
    $ P_("ích") = rho S v (g h + frac(v^2, 2)) = 82 times ("44,1" + 8) = "4272,2" thin "W". $
    $ H = frac("4272,2", 6000) approx "71,2"%. $],
)

// SHORT-03
#vp-question(
  [Ô tô $1500 thin "kg"$ bắt đầu chuyển động từ nghỉ trên đường ngang. Trong mô hình lí tưởng, động cơ phát công suất không đổi $45 thin "kW"$ ngay từ đầu; bỏ qua lực cản. Sau bao nhiêu giây xe đạt $72 thin "km/h"$? Làm tròn đến một chữ số thập phân.],
  type: "short", ans: "6,7", short-boxes: 3,
  sol: [$v = 20 thin "m/s"$. Theo định lí động năng:
    $ P t = frac(1, 2) m v^2 => t = frac(1500 times 20^2, 2 times 45000) = frac(20, 3) approx "6,7" thin "s". $],
)

// SHORT-04
#vp-question(
  [Nhà máy thủy điện có lưu lượng nước trung bình qua các tổ máy $450 thin "m"^3"/s"$, cột nước hiệu dụng $32 thin "m"$, hiệu suất chung $85%$. Lấy $rho = 1000 thin "kg/m"^3$, $g = "9,8" thin "m/s"^2$. Điện năng nhà máy phát trong $24$ giờ liên tục bằng bao nhiêu triệu kWh? Làm tròn đến hai chữ số thập phân.],
  type: "short", ans: "2,88", short-boxes: 4,
  sol: [$P = H rho Q g h = "0,85" times 1000 times 450 times "9,8" times 32 = "119,952" thin "MW"$.
    $ W = "119,952" thin "MW" times 24 thin "h" approx "2878,8" thin "MWh" approx "2,88" "triệu kWh". $],
)

// SHORT-05
#vp-question(
  [Vận động viên đẩy tạ nằm: thanh tạ $100 thin "kg"$ được đẩy thẳng đứng lên $"0,6" thin "m"$ trong $"0,8" thin "s"$ rồi hạ về trong $"1,2" thin "s"$. Coi thanh tạ chuyển động đều trong cả hai giai đoạn; thực hiện liên tục $10$ lần. Lấy $g = "9,8" thin "m/s"^2$. Chỉ tính công dương mà lực tay thực hiện lên thanh tạ. Chia tổng công dương này cho toàn bộ thời gian hiệp tập (cả lúc nâng và hạ) thì được bao nhiêu W?],
  type: "short", ans: "294", short-boxes: 3,
  sol: [Chuyển động đều nên lực tay bằng $m g = 980 thin "N"$, hướng lên. Khi nâng: $A_+ = 980 times "0,6" = 588 thin "J"$. Khi hạ, lực tay vẫn hướng lên còn tạ đi xuống: $A_- = -588 thin "J"$.
    $ frac(10 times 588, 10 times ("0,8" + "1,2")) = frac(5880, 20) = 294 thin "W". $
    Nếu tính cả công âm, tổng công của lực tay sau mỗi lần nâng – hạ bằng không, nên công suất trung bình của lực tay bằng không. Năng lượng cơ thể tiêu hao là vấn đề sinh lí, không phải công cơ học lên tạ.],
)

= Phần IV. Tự luận
#sbt-instructions(reset: true)[Trình bày lập luận, phép tính và kết luận.]

// ESSAY-01
#vp-question(
  [Ô tô điện thể thao khối lượng $m = 1800 thin "kg"$ có công suất cực đại $P_(max) = 360 thin "kW"$. Xe dẫn động bốn bánh; coi tổng phản lực của mặt đường lên các bánh chủ động bằng $m g$, hệ số ma sát nghỉ cực đại giữa lốp và mặt đường $mu_n = "0,8"$. Bỏ qua lực cản không khí và ma sát lăn; lấy $g = 10 thin "m/s"^2$.
    #parbreak() a) Giả sử động cơ phát ngay $P_(max)$ khi xe đứng yên. Viết $F_k (v)$, $a(v)$ và chỉ ra điểm vô lí khi $v -> 0$. Giới hạn ma sát nghỉ cực đại khắc phục điều đó như thế nào?
    #parbreak() b) Hệ thống kiểm soát lực kéo giữ cho xe nhanh dần đều với $a_0 = mu_n g$ đến khi công suất đạt $P_(max)$ (thời điểm $t_1$, tốc độ $v_1$); sau đó công suất giữ bằng $P_(max)$. Tính $t_1$ và $v_1$.
    #parbreak() c) Tính thời gian $t_2$ kể từ $t_1$ để xe tăng tốc từ $v_1$ lên $144 thin "km/h"$. Kiểm tra lốp không trượt trong giai đoạn này.],
  type: "essay", lines: 14,
  sol: [a) $F_k = P_(max) / v$, $a = P_(max) / (m v)$. Khi $v -> 0$, cả lực kéo và gia tốc tiến tới vô cùng: điều không thể xảy ra. Lực kéo ở bánh xe thực chất là ma sát nghỉ của mặt đường lên lốp, nên
    $ F_k <= mu_n m g = 14400 thin "N" => a <= mu_n g = 8 thin "m/s"^2. $
    Nếu động cơ cố tạo lực lớn hơn, lốp trượt quay. Vì vậy lúc khởi hành động cơ không thể phát công suất $P_(max)$.
    #align(center, bai-18-hinh("f-v-xe"))
    b) $F_k = m a_0 = 14400 thin "N"$.
    $ v_1 = frac(P_(max), F_k) = frac(360000, 14400) = 25 thin "m/s", quad t_1 = frac(v_1, a_0) = "3,125" thin "s". $
    c) $v_2 = 40 thin "m/s"$. Theo định lí động năng:
    $ P_(max) t_2 = frac(1, 2) m (v_2^2 - v_1^2) = 877500 thin "J" => t_2 = "2,4375" thin "s". $
    Với $v >= 25 thin "m/s"$, $F_k = P_(max) / v <= 14400 thin "N" = mu_n m g$, nên lốp không trượt. Tổng thời gian từ khi xuất phát là $"5,5625" thin "s"$.],
)

// ESSAY-02
#vp-question(
  [Trực thăng khối lượng $M = 12000 thin "kg"$ bay treo đứng yên. Cánh quạt chính bán kính $R = "10,5" thin "m"$ quét đĩa diện tích $A = pi R^2$. Dùng mô hình đơn giản: không khí đứng yên phía trên được đẩy qua đĩa và chuyển động thẳng đứng xuống với tốc độ không đổi $u$ (tốc độ khi qua đĩa cũng bằng $u$). Lấy $rho = "1,225" thin "kg/m"^3$, $g = "9,8" thin "m/s"^2$.
    #align(center, bai-18-hinh("truc-thang"))
    a) Xét khối khí $Delta m$ đi qua đĩa trong thời gian $Delta t$, được tăng tốc từ nghỉ đến $u$. Áp dụng định luật II Newton để lập biểu thức lực nâng theo $rho$, $A$, $u$. Tính $u$ để trực thăng đứng yên.
    #parbreak() b) Tính công suất $P_("đh")$ truyền động năng cho dòng khí.
    #parbreak() c) Hiệu suất khí động của cánh quạt là $70%$. Tính công suất cơ học động cơ phải cung cấp cho cánh quạt theo kW và theo mã lực ($1 thin "HP" approx 746 thin "W"$).],
  type: "essay", lines: 14,
  sol: [a) $Delta m = rho A u Delta t$. Lực của cánh quạt lên khối khí:
    $ F = frac(Delta m dot u, Delta t) = rho A u^2. $
    Theo định luật III Newton, khí đẩy cánh quạt lên với lực cùng độ lớn. Bay treo: $rho A u^2 = M g$.
    $ A approx "346,36" thin "m"^2, quad u = sqrt(frac(M g, rho A)) = sqrt(frac(117600, "424,29")) approx "16,65" thin "m/s". $
    b) Động năng truyền cho khí mỗi giây:
    $ P_("đh") = frac(frac(1, 2) Delta m u^2, Delta t) = frac(1, 2) rho A u^3 = frac(1, 2) M g u approx "978,9" thin "kW". $
    c) $P_("đc") = frac(P_("đh"), "0,70") approx 1398 thin "kW" approx 1875 thin "HP"$.
    Mô hình bỏ qua sự co hẹp của dòng khí dưới đĩa, chỉ dùng để ước lượng bậc độ lớn.],
)

// ESSAY-03
#vp-question(
  [Nhà máy thủy điện tích năng có hồ trên (dung tích hữu ích $V = "1,2" times 10^7 thin "m"^3$) và hồ dưới; độ chênh mực nước trung bình $h = 420 thin "m"$, coi không đổi. Lấy $rho = 1000 thin "kg/m"^3$, $g = "9,8" thin "m/s"^2$.
    #align(center, bai-18-hinh("tich-nang"))
    a) Giờ cao điểm: toàn bộ thể tích $V$ chảy qua tuabin trong $6$ giờ; hiệu suất tuabin – máy phát $H_1 = 90%$. Tính điện năng phát ra (MWh) và công suất phát trung bình.
    #parbreak() b) Giờ thấp điểm: bơm toàn bộ thể tích $V$ trở lại hồ trên trong $8$ giờ; hiệu suất động cơ – máy bơm $H_2 = 85%$. Tính điện năng tiêu thụ và công suất tiêu thụ trung bình.
    #parbreak() c) Tính hiệu suất của cả chu trình bơm – phát. Vì sao nhà máy vẫn có ích cho hệ thống điện dù điện năng tiêu thụ lớn hơn điện năng phát ra?],
  type: "essay", lines: 14,
  sol: [Độ giảm thế năng khi toàn bộ nước chảy xuống:
    $ W_t = rho V g h = "1,2" times 10^(10) times "9,8" times 420 = "4,9392" times 10^(13) thin "J". $
    a) $W_("phát") = H_1 W_t = "4,44528" times 10^(13) thin "J" = 12348 thin "MWh"$ (với $1 thin "MWh" = "3,6" times 10^9 thin "J"$). $P_("phát") = frac(12348, 6) = 2058 thin "MW"$.
    #parbreak() b) $W_("bơm") = frac(W_t, H_2) approx "5,8108" times 10^(13) thin "J" approx 16141 thin "MWh"$. $P_("bơm") approx frac(16141, 8) approx 2018 thin "MW"$.
    #parbreak() c) $H_("chu trình") = frac(W_("phát"), W_("bơm")) = H_1 H_2 = "76,5"%$.
    Nhà máy tích trữ điện năng dư thừa ở giờ thấp điểm (ví dụ từ điện mặt trời, điện gió) và phát lại vào giờ cao điểm, giúp cân bằng cung – cầu và ổn định lưới điện; phần năng lượng mất khoảng $"23,5"%$ đổi lấy khả năng điều tiết này.],
)

// ESSAY-04
#vp-question(
  [Đoàn tàu điện khối lượng $m = 140 thin "tấn"$ chạy giữa hai ga trên đường thẳng nằm ngang qua ba giai đoạn: nhanh dần đều từ nghỉ với $a_1 = "1,0" thin "m/s"^2$ trong $20 thin "s"$; chạy đều trong $40 thin "s"$; chậm dần đều và dừng tại ga sau trong $20 thin "s"$. Lực cản tổng cộng không đổi $F_c = "0,02" m g$; lấy $g = "9,8" thin "m/s"^2$. Hiệu suất của hệ động cơ kéo (điện năng thành công) là $H_k = 88%$.
    #parbreak() a) Tính công suất cơ học lớn nhất của lực kéo trong giai đoạn tăng tốc và công suất điện tương ứng.
    #parbreak() b) Tính điện năng tàu tiêu thụ trong hai giai đoạn đầu.
    #parbreak() c) Trong giai đoạn hãm, động cơ làm việc như máy phát (hãm tái sinh). Phần động năng không bị lực cản tiêu hao được hãm bằng điện; $65%$ phần này được trả về lưới. Tính điện năng thu hồi và tỉ lệ so với điện năng tiêu thụ ở câu b.],
  type: "essay", lines: 16,
  sol: [a) $F_c = "0,02" times 140000 times "9,8" = 27440 thin "N"$, $F_(k 1) = m a_1 + F_c = 167440 thin "N"$, $v_1 = 20 thin "m/s"$.
    $ P_(max) = F_(k 1) v_1 = 3348800 thin "W" approx "3,35" thin "MW", quad P_("điện") = frac(P_(max), "0,88") approx "3,81" thin "MW". $
    b) Giai đoạn 1: $s_1 = 200 thin "m"$, $A_1 = F_(k 1) s_1 = "33,488" thin "MJ"$. Giai đoạn 2: $F_(k 2) = F_c$, $A_2 = 27440 times 20 times 40 = "21,952" thin "MJ"$.
    $ W_("điện") = frac(A_1 + A_2, "0,88") = frac("55,44", "0,88") = 63 thin "MJ" = "17,5" thin "kWh". $
    c) $W_("đ") = frac(1, 2) m v_1^2 = 28 thin "MJ"$, $s_3 = frac(1, 2) v_1 t_3 = 200 thin "m"$. Lực cản tiêu hao $F_c s_3 = "5,488" thin "MJ"$; phần hãm bằng điện là $"22,512" thin "MJ"$.
    $ W_("thu hồi") = "0,65" times "22,512" approx "14,63" thin "MJ" approx "4,06" thin "kWh", quad frac("14,63", 63) approx "23,2"%. $
    Trong giai đoạn hãm, lực hãm của động cơ là $m a_3 - F_c = 112560 thin "N"$; công suất của lực này âm, có độ lớn giảm từ $"2,25" thin "MW"$ về không:
    #align(center, bai-18-hinh("p-t-tau"))],
)

// ESSAY-05
#vp-question(
  [Thang cuốn dài $L = 15 thin "m"$, nghiêng $alpha = 30 degree$ so với phương ngang, chạy đều lên với tốc độ $v = "0,6" thin "m/s"$. Hiệu suất của động cơ là $H = 75%$ và coi không đổi. Lấy $g = "9,8" thin "m/s"^2$.
    #align(center, bai-18-hinh("thang-cuon"))
    a) Khi không tải, động cơ tiêu thụ công suất điện $P_0 = "1,2" thin "kW"$ chỉ để thắng ma sát trong con lăn và xích. Coi lực ma sát này không đổi khi có người. Tính độ lớn lực ma sát quy đổi về phương chuyển động của mặt thang.
    #parbreak() b) Giờ cao điểm, trung bình mỗi phút có $40$ người, mỗi người $60 thin "kg"$, bước lên thang và đứng yên trên bậc. Tính số người trung bình có mặt trên thang ở trạng thái ổn định.
    #parbreak() c) Tính công suất có ích cần thêm để nâng người.
    #parbreak() d) Tính công suất điện động cơ tiêu thụ khi đó.],
  type: "essay", lines: 14,
  sol: [a) $P_("cơ,0") = H P_0 = 900 thin "W"$, nên $F_("ms") = frac(900, "0,6") = 1500 thin "N"$.
    #parbreak() b) Mỗi người ở trên thang $frac(L, v) = 25 thin "s"$; tốc độ người lên là $frac(40, 60) = frac(2, 3)$ người/s. Số người trung bình: $frac(2, 3) times 25 approx "16,7"$ người.
    #parbreak() c) $h = L sin(30 degree) = "7,5" thin "m"$; mỗi giây có $40 thin "kg"$ người được nâng lên:
    $ P_("người") = 40 times "9,8" times "7,5" = 2940 thin "W". $
    Kiểm tra: $frac(50, 3) times 60 times "9,8" times (v sin(30 degree)) = 2940 thin "W"$.
    #parbreak() d) $P_("điện") = frac(900 + 2940, "0,75") = 5120 thin "W" = "5,12" thin "kW"$.],
)
