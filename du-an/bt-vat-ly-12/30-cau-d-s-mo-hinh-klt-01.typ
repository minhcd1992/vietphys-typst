#import "../../vietphys.typ": *
#import "hinh-ve-mo-hinh-klt.typ": *

#let co-loi-giai = (
  sys.inputs.at("teacher", default: "false") == "true"
    or sys.inputs.at("mode", default: "student") == "teacher"
    or sys.inputs.at("loi-giai", default: "khong") == "co"
)

#let sbt-question-gap = 6pt
#let sbt-stem-gap = 7pt
#let sbt-header-gap = 23pt
#let sbt-writing-line-gap = 1.8em
#let sbt-writing-top-gap = 16pt
#let sbt-instruction-gap = 14pt
#let sbt-tf-row-padding = 7pt
#let sbt-title-font = "Rounded Mplus 1c"

#let sbt-instructions = vp-instructions
#let sbt-chuong = vp-workbook-chapter.with(font: sbt-title-font)
#let sbt-bai = vp-workbook-lesson.with(font: sbt-title-font, new-page: false)

#let sbt-header = vp-manual-header-fancy(
  title: "BÀI TẬP VẬT LÍ 12",
  subtitle: "LUYỆN TẬP THEO CHỦ ĐỀ",
  icon: "atom",
  compact: true,
  title-size: 12pt,
  subtitle-size: 8pt,
  chapter-size: 10pt,
  icon-size: 18pt,
  title-gap: 4pt,
  bottom-padding: 4pt,
  chapter-label: "CHƯƠNG II",
)

#let sbt-footer = vp-footer-shuriken(
  title: "Học Kage",
  slogan: "Level up your knowledge",
  compact: true,
  title-size: 12pt,
  slogan-size: 10pt,
  page-size: 9pt,
  badge-size: 27pt,
)

#show: vp-workbook.with(
  title: "BÀI TẬP VẬT LÍ 12",
  header: sbt-header,
  footer: sbt-footer,
  page: (
    font: "Times New Roman",
    font-size: 14pt,
    margin: (x: 2cm, top: 2cm, bottom: 1.6cm),
    header-ascent: sbt-header-gap,
    footer-descent: 6pt,
    leading: 0.55em,
  ),
  questions: (
    show-solutions: co-loi-giai,
    show-answers: co-loi-giai,
    q-spacing: sbt-question-gap,
    stem-spacing: sbt-stem-gap,
    line-spacing: sbt-writing-line-gap,
    lines-above: sbt-writing-top-gap,
    instruction-gap: sbt-instruction-gap,
    tf-inset: (x: 5pt, y: sbt-tf-row-padding),
  ),
)

#set list(spacing: 0.9em)

#sbt-bai(
  num: "3",
  title: "30 câu Đúng / Sai theo 30 mô hình Khí lý tưởng",
  subtitle: "Trắc nghiệm Đúng / Sai (30 câu — 300 lệnh hỏi)",
)

#block(fill: rgb("#f8fafc"), stroke: 0.6pt + rgb("#cbd5e1"), radius: 4pt, inset: 10pt, width: 100%)[
  Mỗi mô hình gồm một câu trắc nghiệm Đúng / Sai với $10$ ý: các ý a) đến e) hỏi về nguyên lí hoạt động, các ý f) đến h) là tính toán cơ bản, hai ý i) và j) là tính toán nâng cao. \
  *Số liệu chung:* $p_0 = "1,0" dot 10^5 thin "Pa"$; $g = 10 thin "m/s"^2$; khối lượng riêng của nước $rho = "1,0" dot 10^3 thin "kg/m"^3$; $R = "8,31" thin "J/(mol" dot "K)"$; $k = "1,38" dot 10^(-23) thin "J/K"$; $N_A = "6,02" dot 10^23 thin "mol"^(-1)$; khối lượng mol của không khí $M = 29 thin "g/mol"$; $T ("K") = t (degree"C") + 273$.
]

= Nhóm 1: Dưới nước
#sbt-instructions[Xác định mỗi phát biểu a) đến j) là đúng hay sai.]

// Câu 1
#vp-question(
  [
    *Chuông lặn.* Một chuông lặn hình trụ cao $"2,0" thin "m"$, tiết diện $"1,5" thin "m"^2$, miệng hở hướng xuống, ban đầu chứa không khí ở áp suất $p_0$. Người ta hạ chuông thẳng đứng xuống biển cho đến khi miệng chuông ở độ sâu $11 thin "m"$. Coi nhiệt độ không khí trong chuông không đổi, trừ ý j.
  ],
  type: "tf",
  image: hinh-mh-01(),
  image-side: "bottom",
  statements: (
    [Không khí trong chuông bị nén lại vì áp suất của nước tăng theo độ sâu.],
    [Áp suất không khí trong chuông bằng áp suất của nước tại miệng chuông.],
    [Không khí trong chuông biến đổi theo định luật Boyle.],
    [Chuông xuống càng sâu thì mực nước trong chuông dâng càng cao.],
    [Khi chuông xuống sâu, mật độ phân tử khí trong chuông giảm.],
    [Nước dâng vào trong chuông $"1,0" thin "m"$.],
    [Áp suất không khí trong chuông là $"2,1" dot 10^5 thin "Pa"$.],
    [Khối lượng riêng của không khí trong chuông gấp đôi lúc ở trên mặt nước.],
    [Để đẩy hết nước ra khỏi chuông, cần bơm thêm lượng không khí có thể tích $"3,3" thin "m"^3$ đo ở áp suất $p_0$.],
    [Nếu nước biển lạnh làm nhiệt độ không khí trong chuông giảm từ $300 thin "K"$ xuống $285 thin "K"$ thì nước dâng vào chuông ít hơn $"1,0" thin "m"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ", "S", "Đ", "S", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* Khi hạ chuông xuống sâu, áp suất nước tăng lên nén không khí trong chuông lại.
    - *b) Sai:* Áp suất khí trong chuông bằng áp suất nước tại *mặt nước bên trong chuông* (ở độ sâu $11 - x$), không phải tại miệng chuông.
    - *c) Đúng:* Lượng khí trong chuông không đổi và nhiệt độ không đổi nên tuân theo định luật Boyle.
    - *d) Đúng:* Càng xuống sâu áp suất nước càng lớn, khí bị nén còn thể tích càng nhỏ nên mực nước dâng càng cao.
    - *e) Sai:* Thể tích khí giảm trong khi số phân tử không đổi nên mật độ phân tử khí tăng lên.
    - *f) Đúng; g) Sai; h) Đúng:* Tính theo mét nước ($p_0$ ứng với $10 thin "m"$):
      $10 times "2,0" = (10 + 11 - x)("2,0" - x) arrow.r.double x^2 - 23 x + 22 = 0 arrow.r.double x = "1,0" thin "m"$ (loại $22 thin "m"$).
      Khi đó áp suất khí trong chuông là $p = p_0 + rho g (11 - 1) = "2,0" dot 10^5 thin "Pa"$ (không phải $"2,1" dot 10^5 thin "Pa"$). Thể tích khí giảm một nửa nên mật độ và khối lượng riêng tăng gấp đôi.
    - *i) Đúng:* Muốn đẩy hết nước, khí phải chiếm toàn bộ chuông ($V = "2,0" times "1,5" = "3,0" thin "m"^3$) ở áp suất tại miệng chuông $p' = "2,1" dot 10^5 thin "Pa"$, tương đương thể tích $"6,3" thin "m"^3$ ở áp suất $p_0$. Do ban đầu đã có $"3,0" thin "m"^3$ ở $p_0$ nên cần bơm thêm $"3,3" thin "m"^3$.
    - *j) Sai:* Khí lạnh đi thì co thêm nên nước sẽ dâng vào nhiều hơn $"1,0" thin "m"$.
  ],
)

// Câu 2
#vp-question(
  [
    *Tàu ngầm.* Một tàu ngầm đang ở độ sâu $150 thin "m"$, khoang dằn thể tích $30 thin "m"^3$ chứa đầy nước. Trên tàu có bình khí nén dung tích $"3,0" thin "m"^3$, áp suất $"2,0" dot 10^7 thin "Pa"$. Để nổi lên, tàu mở van cho khí nén vào khoang dằn đẩy nước ra ngoài rồi đóng van khi nước vừa ra hết. Coi nhiệt độ khí không đổi.
  ],
  type: "tf",
  image: hinh-mh-02(),
  image-side: "bottom",
  statements: (
    [Tàu lặn xuống khi nhận nước vào khoang dằn làm trọng lượng tàu lớn hơn lực đẩy Archimedes.],
    [Tàu lặn càng sâu thì lực đẩy Archimedes lên tàu càng lớn, tỉ lệ với độ sâu.],
    [Đẩy nước ra khỏi khoang dằn làm trọng lượng tàu giảm còn thể tích vỏ tàu không đổi.],
    [Khí nén chỉ đẩy được nước ra khi áp suất khí lớn hơn áp suất nước ở độ sâu đó.],
    [Khi khí giãn đẳng nhiệt từ bình sang khoang dằn, nội năng của khí không đổi.],
    [Áp suất nước ở độ sâu $150 thin "m"$ là $"1,5" dot 10^6 thin "Pa"$.],
    [Lực nâng tác dụng lên tàu tăng thêm $"3,0" dot 10^5 thin "N"$ khi nước ra hết.],
    [Lượng khí trong bình đủ để đẩy hết nước khỏi khoang dằn.],
    [Sau khi đóng van, áp suất trong bình khí nén còn $"4,0" dot 10^6 thin "Pa"$.],
    [Nếu tàu ở độ sâu $400 thin "m"$ thì bình khí trên vẫn đẩy được hết nước khỏi khoang dằn.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ", "Đ", "S", "Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng:* Khi nhận nước vào khoang dằn, trọng lượng toàn tàu tăng lên vượt quá lực đẩy Archimedes nên tàu chìm xuống.
    - *b) Sai:* Lực đẩy Archimedes phụ thuộc vào thể tích vỏ tàu và khối lượng riêng nước biển, gần như không đổi theo độ sâu.
    - *c) Đúng; d) Đúng; e) Đúng:* Đẩy nước ra làm giảm trọng lượng tàu trong khi thể tích chiếm chỗ không đổi. Muốn thắng áp suất thủy tĩnh xung quanh, áp suất khí phải lớn hơn áp suất nước ở độ sâu đó. Vì coi khí lí tưởng giãn đẳng nhiệt ($T = "const"$) nên nội năng không đổi.
    - *f) Sai:* Áp suất tuyệt đối của nước ở độ sâu $150 thin "m"$ phải cộng thêm $p_0$: $p = p_0 + rho g h = "1,0" dot 10^5 + 10^3 times 10 times 150 = "1,6" dot 10^6 thin "Pa"$.
    - *g) Đúng:* Lực nâng thực chất tăng thêm bằng trọng lượng khối nước bị đẩy ra: $Delta F = rho V g = 10^3 times 30 times 10 = "3,0" dot 10^5 thin "N"$.
    - *h) Đúng; i) Đúng:* Tích $p V$ của toàn bộ khí nén là $"2,0" dot 10^7 times "3,0" = "6,0" dot 10^7 thin "Pa" dot "m"^3$. Khoang dằn $30 thin "m"^3$ ở áp suất $"1,6" dot 10^6 thin "Pa"$ cần $"1,6" dot 10^6 times 30 = "4,8" dot 10^7 thin "Pa" dot "m"^3$. Lượng còn lại trong bình $"3,0" thin "m"^3$ là $"1,2" dot 10^7 thin "Pa" dot "m"^3$, ứng với áp suất $p_"còn" = frac("1,2" dot 10^7, "3,0") = "4,0" dot 10^6 thin "Pa" > "1,6" dot 10^6 thin "Pa"$ nên đẩy được hết nước.
    - *j) Sai:* Ở độ sâu $400 thin "m"$, áp suất nước là $"4,1" dot 10^6 thin "Pa"$; khí chỉ giãn đến tổng thể tích tối đa $frac("6,0" dot 10^7, "4,1" dot 10^6) approx "14,6" thin "m"^3$, trừ $"3,0" thin "m"^3$ của bình thì chỉ đẩy được khoảng $"11,6" thin "m"^3$ nước.
  ],
)

// Câu 3
#vp-question(
  [
    *Người nhái và bình khí nén.* Một người nhái mang bình khí nén dung tích $15 thin "L"$, áp suất $"2,0" dot 10^7 thin "Pa"$, làm việc ở độ sâu $30 thin "m"$. Mỗi phút người này hít $25 thin "L"$ khí ở áp suất bằng áp suất nước xung quanh. Phải ngừng làm việc khi áp suất bình còn $"4,0" dot 10^6 thin "Pa"$. Coi nhiệt độ không đổi.
  ],
  type: "tf",
  statements: (
    [Bộ điều áp cấp khí cho người nhái ở áp suất bằng áp suất nước xung quanh để lồng ngực không bị ép.],
    [Thời gian dùng bình không phụ thuộc độ sâu vì thể tích mỗi nhịp thở như nhau.],
    [Ở cùng nhiệt độ, $1 thin "lít"$ khí hít vào ở độ sâu $30 thin "m"$ chứa số phân tử gấp $4$ lần $1 thin "lít"$ khí hít vào ở mặt nước.],
    [Bọt khí thở ra nở dần khi nổi lên vì áp suất nước giảm.],
    [Nếu người nhái nín thở và nổi nhanh lên mặt nước, khí trong phổi có xu hướng nở ra, gây nguy hiểm.],
    [Áp suất ở độ sâu $30 thin "m"$ là $"4,0" dot 10^5 thin "Pa"$.],
    [Lượng khí dùng được tương đương $2400 thin "L"$ đo ở áp suất $p_0$.],
    [Thời gian làm việc ở độ sâu $30 thin "m"$ là $24$ phút.],
    [Một bọt khí có thể tích $"2,0" thin "cm"^3$ ở độ sâu $30 thin "m"$ sẽ có thể tích $"6,0" thin "cm"^3$ khi lên đến mặt nước.],
    [Bán kính của bọt khí đó tăng xấp xỉ $"1,59"$ lần khi lên đến mặt nước.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ", "Đ", "Đ", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Sai:* Cùng thể tích phổi ở mỗi nhịp thở nhưng ở độ sâu lớn áp suất cao hơn nên số mol khí hít vào nhiều hơn, bình hết nhanh hơn.
    - *c) Đúng; d) Đúng; e) Đúng:* Ở độ sâu $30 thin "m"$ áp suất gấp $4$ lần mặt nước nên mật độ phân tử gấp $4$ lần. Khi nổi lên áp suất ngoài giảm làm bọt khí và khí trong phổi giãn ra; nếu nín thở sẽ gây căng rách phế nang.
    - *f) Đúng:* $p = p_0 + rho g h = "1,0" dot 10^5 + 10^3 times 10 times 30 = "4,0" dot 10^5 thin "Pa"$.
    - *g) Đúng; h) Đúng:* Tích $p V$ của lượng khí sử dụng được là $("2,0" dot 10^7 - "4,0" dot 10^6) times 15 = "2,4" dot 10^8 thin "Pa" dot "L"$. Ở $p_0 = "1,0" dot 10^5 thin "Pa"$ tương đương $2400 thin "L"$. Ở $p = "4,0" dot 10^5 thin "Pa"$ tương đương $600 thin "L"$, dùng được $t = frac(600, 25) = 24$ phút.
    - *i) Sai; j) Đúng:* Lên mặt nước áp suất giảm $4$ lần nên thể tích tăng thành $V_2 = "2,0" times 4 = "8,0" thin "cm"^3$ (không phải $"6,0" thin "cm"^3$). Vì $V prop R^3$ nên bán kính tăng $root(3, 4) approx "1,59"$ lần.
  ],
)

// Câu 4
#vp-question(
  [
    *Bong bóng cá.* Một con cá đang lơ lửng ở độ sâu $10 thin "m"$, bong bóng cá có thể tích $60 thin "cm"^3$. Cá lặn xuống độ sâu $30 thin "m"$. Coi nhiệt độ khí trong bong bóng không đổi, áp suất khí trong bong bóng bằng áp suất nước xung quanh.
  ],
  type: "tf",
  statements: (
    [Cá lơ lửng khi lực đẩy Archimedes cân bằng với trọng lượng của cá.],
    [Cá điều chỉnh độ nổi bằng cách thay đổi thể tích bong bóng, tức là thay đổi thể tích của cơ thể.],
    [Khi cá lặn sâu hơn mà lượng khí không đổi, bong bóng nở ra.],
    [Khí trong bong bóng biến đổi theo định luật Boyle khi lượng khí không đổi.],
    [Ở độ sâu $30 thin "m"$, nếu không bơi và không thêm khí, cá có xu hướng chìm tiếp.],
    [Áp suất khí trong bong bóng ở độ sâu $10 thin "m"$ là $"2,0" dot 10^5 thin "Pa"$.],
    [Xuống đến $30 thin "m"$ mà lượng khí không đổi, thể tích bong bóng còn $20 thin "cm"^3$.],
    [Lực đẩy Archimedes lên cá giảm $"0,30" thin "N"$.],
    [Để lơ lửng ở độ sâu $30 thin "m"$, cá phải tăng lượng khí trong bong bóng lên gấp đôi.],
    [Sau khi đã điều chỉnh để lơ lửng ở $30 thin "m"$, nếu cá bị kéo nhanh lên mặt nước mà không kịp xả khí thì bong bóng có xu hướng nở đến $180 thin "cm"^3$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "S", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng:* Khi lặn sâu hơn, áp suất nước tăng nén bong bóng cá nhỏ lại (không phải nở ra) theo định luật Boyle.
    - *e) Đúng:* Do bong bóng bị nén nhỏ lại nên thể tích cá giảm, lực đẩy Archimedes giảm nhỏ hơn trọng lượng nên cá có xu hướng chìm tiếp.
    - *f) Đúng; g) Sai:* Ở $10 thin "m"$, $p_1 = "2,0" dot 10^5 thin "Pa"$. Xuống $30 thin "m"$, $p_2 = "4,0" dot 10^5 thin "Pa"$, nên thể tích giảm một nửa còn $V_2 = 60 times frac("2,0", "4,0") = 30 thin "cm"^3$ (không phải $20 thin "cm"^3$).
    - *h) Đúng:* $Delta F_A = rho g Delta V = 10^3 times 10 times 30 dot 10^(-6) = "0,30" thin "N"$.
    - *i) Đúng:* Để giữ nguyên thể tích $60 thin "cm"^3$ khi áp suất tăng gấp đôi thì số mol khí trong bong bóng phải tăng gấp đôi.
    - *j) Sai:* Khi lên mặt nước áp suất giảm từ $"4,0" dot 10^5 thin "Pa"$ xuống $"1,0" dot 10^5 thin "Pa"$ (giảm $4$ lần), thể tích có xu hướng nở thành $60 times 4 = 240 thin "cm"^3$.
  ],
)

// Câu 5
#vp-question(
  [
    *Ống úp ngược đo độ sâu.* Một ống thủy tinh hình trụ dài $50 thin "cm"$, một đầu kín, được úp ngược rồi nhúng thẳng đứng xuống nước. Người ta đọc chiều dài $l$ của cột khí còn lại trong ống để suy ra độ sâu $h$ của mặt nước trong ống. Coi nhiệt độ không đổi, trừ ý j.
  ],
  type: "tf",
  image: hinh-mh-05(),
  image-side: "bottom",
  statements: (
    [Ống xuống càng sâu thì cột khí trong ống càng ngắn.],
    [Khí trong ống biến đổi đẳng áp.],
    [Áp suất khí trong ống bằng $p_0 + rho g h$.],
    [Số phân tử khí trong ống giảm dần khi ống xuống sâu.],
    [Các vạch chia độ sâu trên ống cách đều nhau.],
    [Ở độ sâu $h = 10 thin "m"$, cột khí dài $25 thin "cm"$.],
    [Ở độ sâu $h = 40 thin "m"$, cột khí dài $10 thin "cm"$.],
    [Cột khí dài $20 thin "cm"$ ứng với độ sâu $h = 15 thin "m"$.],
    [Từ $0$ đến $10 thin "m"$ cột khí ngắn đi $25 thin "cm"$, từ $10 thin "m"$ đến $20 thin "m"$ cột khí ngắn thêm khoảng $"8,3" thin "cm"$.],
    [Ở độ sâu $40 thin "m"$, nếu nhiệt độ khí giảm từ $300 thin "K"$ xuống $285 thin "K"$ thì cột khí dài $"9,5" thin "cm"$ và dụng cụ báo độ sâu lớn hơn thực tế.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S", "S", "Đ", "Đ", "Đ", "Đ", "Đ"),
  sol: [
    - *a) Đúng; b) Sai; c) Đúng; d) Sai; e) Sai:* Lượng khí trong ống không đổi (số phân tử không đổi) và nhiệt độ không đổi nên biến đổi đẳng nhiệt (không phải đẳng áp). Theo định luật Boyle: $p_0 L = (p_0 + rho g h) l arrow.r.double l = 50 times frac(10, 10 + h)$ ($h$ tính bằng m). Vì $l$ tỉ lệ nghịch với $(10 + h)$ nên các vạch chia dày dần về phía đáy kín của ống, không cách đều.
    - *f) Đúng:* Với $h = 10 thin "m"$: $l = 50 times frac(10, 20) = 25 thin "cm"$.
    - *g) Đúng:* Với $h = 40 thin "m"$: $l = 50 times frac(10, 50) = 10 thin "cm"$.
    - *h) Đúng:* Với $l = 20 thin "cm"$: $20 = frac(500, 10 + h) arrow.r.double h = 15 thin "m"$.
    - *i) Đúng:* Từ $0$ đến $10 thin "m"$ cột khí giảm từ $50 thin "cm"$ xuống $25 thin "cm"$ (ngắn đi $25 thin "cm"$). Ở $h = 20 thin "m"$, $l = frac(500, 30) approx "16,7" thin "cm"$, tức ngắn thêm $25 - "16,7" approx "8,3" thin "cm"$.
    - *j) Đúng:* Khi khí lạnh xuống $285 thin "K"$, áp suất gần như vẫn bằng $5 p_0$ (ứng $40 thin "m"$) nên $l = 10 times frac(285, 300) = "9,5" thin "cm"$; đọc trên thang chia chuẩn ứng với $h = frac(500, "9,5") - 10 approx "42,6" thin "m"$, lớn hơn thực tế.
  ],
)

// Câu 6
#vp-question(
  [
    *Vòng tay cứu sinh tự phồng.* Vòng tay cứu sinh chứa một bình $"CO"_2$ nhỏ. Khi kích hoạt ở độ sâu $5 thin "m"$, khí làm phồng một túi nổi đến thể tích $"6,0" thin "L"$. Túi nổi chậm lên mặt nước; nhiệt độ khí luôn bằng nhiệt độ nước là $300 thin "K"$, áp suất khí trong túi bằng áp suất nước xung quanh.
  ],
  type: "tf",
  statements: (
    [Túi khí phồng làm tăng thể tích nước bị chiếm chỗ nên tăng lực đẩy Archimedes.],
    [Khi túi nổi lên, áp suất khí trong túi giảm và thể tích túi tăng.],
    [Nhiệt độ không đổi nên nội năng của khí trong túi không đổi.],
    [Khi nổi lên khí giãn và thực hiện công, nên khí tỏa nhiệt ra nước.],
    [Động năng trung bình của các phân tử khí giảm dần khi túi nổi lên.],
    [Lượng khí trong túi xấp xỉ $"0,36" thin "mol"$.],
    [Thể tích túi khi lên sát mặt nước là $"9,0" thin "L"$.],
    [Lực đẩy Archimedes lên túi ở độ sâu $5 thin "m"$ là $60 thin "N"$.],
    [Công khí thực hiện trong quá trình nổi lên là $"1,5" dot 10^5 times "3,0" dot 10^(-3) = 450 thin "J"$.],
    [Nhiệt lượng khí nhận trong quá trình nổi lên lớn hơn $300 thin "J"$ và nhỏ hơn $450 thin "J"$.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "S", "Đ", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Sai:* Nhiệt độ không đổi ($300 thin "K"$) nên động năng trung bình phân tử và nội năng khí lí tưởng không đổi ($Delta U = 0$). Khi nổi lên áp suất giảm, khí giãn nở sinh công nên phải *nhận nhiệt* từ nước ($Q = A > 0$).
    - *f) Đúng:* Ở độ sâu $5 thin "m"$, $p = "1,0" dot 10^5 + 10^3 times 10 times 5 = "1,5" dot 10^5 thin "Pa"$. Số mol khí: $n = frac(p V, R T) = frac("1,5" dot 10^5 times "6,0" dot 10^(-3), "8,31" times 300) approx "0,36" thin "mol"$.
    - *g) Đúng:* Lên sát mặt nước ($p_0 = "1,0" dot 10^5 thin "Pa"$): $V_2 = "6,0" times frac("1,5", "1,0") = "9,0" thin "L"$.
    - *h) Đúng:* $F_A = rho g V = 10^3 times 10 times "6,0" dot 10^(-3) = 60 thin "N"$.
    - *i) Sai; j) Đúng:* Trong quá trình nổi lên, áp suất giảm dần từ $"1,5" dot 10^5 thin "Pa"$ xuống $"1,0" dot 10^5 thin "Pa"$, độ tăng thể tích là $Delta V = "3,0" dot 10^(-3) thin "m"^3$. Công không bằng $p_1 Delta V = 450 thin "J"$ mà nằm giữa $p_0 Delta V = 300 thin "J"$ và $450 thin "J"$ (tính chính xác $A = n R T ln "1,5" approx 365 thin "J"$). Do $Delta U = 0$ nên $Q = A$, nằm giữa $300 thin "J"$ và $450 thin "J"$.
  ],
)

= Nhóm 2: Bay, khí quyển và vũ trụ
#sbt-instructions[Xác định mỗi phát biểu a) đến j) là đúng hay sai.]

// Câu 7
#vp-question(
  [
    *Khinh khí cầu khí nóng.* Một khinh khí cầu có thể tích $3000 thin "m"^3$, hở ở phía dưới. Tổng khối lượng vỏ, giỏ và người là $720 thin "kg"$. Không khí bên ngoài có nhiệt độ $27 thin degree"C"$ và khối lượng riêng $"1,2" thin "kg/m"^3$. Người ta đốt nóng không khí trong cầu.
  ],
  type: "tf",
  statements: (
    [Khí cầu bay lên nhờ không khí nóng bên trong có khối lượng riêng nhỏ hơn không khí bên ngoài.],
    [Vì cầu hở ở phía dưới nên áp suất không khí trong cầu xấp xỉ áp suất khí quyển bên ngoài.],
    [Khi được đốt nóng, khối lượng không khí trong cầu không đổi.],
    [Ở áp suất không đổi, khối lượng riêng của không khí tỉ lệ nghịch với nhiệt độ tuyệt đối.],
    [Lực đẩy Archimedes tác dụng lên cầu tăng dần khi không khí trong cầu nóng lên.],
    [Lực đẩy Archimedes tác dụng lên cầu là $"3,6" dot 10^4 thin "N"$.],
    [Khi chưa đốt nóng, không khí trong cầu có khối lượng $3600 thin "kg"$.],
    [Cầu bắt đầu bay lên khi không khí trong cầu đạt $102 thin degree"C"$.],
    [Lúc cầu bắt đầu bay, $25\%$ khối lượng không khí ban đầu trong cầu đã thoát ra ngoài.],
    [Nếu không khí trong cầu được đốt nóng đến $127 thin degree"C"$ thì cầu có thể chở thêm tối đa $180 thin "kg"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "S", "Đ", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Sai:* Khí cầu hở đáy nên $p = p_0$, khi đốt nóng không khí nở ra và thoát bớt ra ngoài làm khối lượng khí trong cầu giảm dần; từ phương trình Clapeyron $rho = frac(p M, R T)$, ở áp suất không đổi thì $rho prop frac(1, T)$. Lực đẩy Archimedes $F_A = rho_0 V g$ chỉ phụ thuộc không khí bên ngoài nên không đổi.
    - *f) Đúng:* $F_A = "1,2" times 3000 times 10 = "3,6" dot 10^4 thin "N"$.
    - *g) Đúng:* $m_0 = rho_0 V = "1,2" times 3000 = 3600 thin "kg"$.
    - *h) Đúng:* Điều kiện bay lên: $(m + rho V) g = rho_0 V g arrow.r.double rho = rho_0 - frac(m, V) = "1,2" - frac(720, 3000) = "0,96" thin "kg/m"^3$. Suy ra $T = T_0 frac(rho_0, rho) = 300 times frac("1,2", "0,96") = 375 thin "K" = 102 thin degree"C"$.
    - *i) Sai:* Khi cầu bắt đầu bay, lượng khí thoát ra bằng $m = 720 thin "kg"$, chiếm $frac(720, 3600) = 20\%$ (không phải $25\%$).
    - *j) Đúng:* Ở $127 thin degree"C"$ ($400 thin "K"$), $rho' = "1,2" times frac(300, 400) = "0,90" thin "kg/m"^3$, khối lượng khí trong cầu còn $2700 thin "kg"$, do đó tải thêm được $3600 - 2700 - 720 = 180 thin "kg"$.
  ],
)

// Câu 8
#vp-question(
  [
    *Bóng thám không.* Một bóng thám không chứa khí helium ($M = 4 thin "g/mol"$). Ở mặt đất bóng có thể tích $"5,0" thin "m"^3$, áp suất $"1,0" dot 10^5 thin "Pa"$, nhiệt độ $300 thin "K"$; không khí ở mặt đất có khối lượng riêng $"1,16" thin "kg/m"^3$. Vỏ bóng vỡ khi thể tích đạt $40 thin "m"^3$. Coi áp suất và nhiệt độ của khí trong bóng luôn bằng của khí quyển xung quanh.
  ],
  type: "tf",
  statements: (
    [Bóng bay lên vì khí helium nhẹ hơn không khí có cùng thể tích.],
    [Vỏ bóng làm bằng vật liệu đàn hồi để bóng nở ra được khi áp suất bên ngoài giảm.],
    [Càng lên cao, áp suất khí quyển càng tăng.],
    [Lượng khí trong bóng không đổi nên có thể dùng phương trình trạng thái cho hai độ cao bất kì.],
    [Khi bóng lên cao, nhiệt độ giảm nên thể tích bóng giảm.],
    [Khối lượng helium trong bóng xấp xỉ $"0,80" thin "kg"$.],
    [Số nguyên tử helium trong bóng xấp xỉ $"1,2" dot 10^26$.],
    [Ở độ cao có áp suất $"2,5" dot 10^4 thin "Pa"$ và nhiệt độ $225 thin "K"$, thể tích bóng là $20 thin "m"^3$.],
    [Ở tầng khí quyển có nhiệt độ $240 thin "K"$, bóng vỡ khi áp suất khí quyển giảm còn $"1,0" dot 10^4 thin "Pa"$.],
    [Tại mặt đất, bóng nâng được vỏ và thiết bị có tổng khối lượng tối đa khoảng $"5,0" thin "kg"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Sai:* Càng lên cao áp suất khí quyển càng giảm và giảm nhanh hơn nhiệt độ tuyệt đối nên bóng nở ra (không phải co lại).
    - *f) Đúng; g) Đúng:* $n = frac(p_1 V_1, R T_1) = frac("1,0" dot 10^5 times "5,0", "8,31" times 300) approx "200,6" thin "mol"$. Khối lượng helium $m = "200,6" times 4 dot 10^(-3) approx "0,80" thin "kg"$; số nguyên tử $N = n N_A approx "200,6" times "6,02" dot 10^23 approx "1,2" dot 10^26$.
    - *h) Sai:* $V = V_1 frac(p_1, p) frac(T, T_1) = "5,0" times 4 times frac(225, 300) = 15 thin "m"^3 eq.not 20 thin "m"^3$.
    - *i) Đúng:* $p = p_1 frac(V_1, V_"vỡ") frac(T, T_1) = "1,0" dot 10^5 times frac("5,0", 40) times frac(240, 300) = "1,0" dot 10^4 thin "Pa"$.
    - *j) Đúng:* Ở mặt đất lực đẩy Archimedes là $"1,16" times "5,0" times 10 = 58 thin "N"$; trừ trọng lượng helium $"0,80" times 10 = 8 thin "N"$ còn $50 thin "N"$, ứng với khối lượng tối đa khoảng $"5,0" thin "kg"$.
  ],
)

// Câu 9
#vp-question(
  [
    *Bóng bay helium có giới hạn giãn.* Một quả bóng bay được bơm khí helium đến thể tích $"4,0" thin "L"$ ở $27 thin degree"C"$. Coi áp suất khí trong bóng luôn bằng $p_0$. Vỏ bóng rách khi thể tích vượt quá $"1,1"$ lần thể tích ban đầu. Helium là khí đơn nguyên tử.
  ],
  type: "tf",
  statements: (
    [Khi bóng nóng lên, khí trong bóng biến đổi đẳng áp và tuân theo định luật Charles.],
    [Thể tích của bóng tỉ lệ thuận với nhiệt độ đo bằng độ Celsius.],
    [Khi bóng nóng lên, tốc độ trung bình của các nguyên tử helium tăng.],
    [Khi bóng nở ra ở áp suất không đổi, mật độ phân tử khí trong bóng không đổi.],
    [Nội năng của khí trong bóng tăng khi bóng nóng lên.],
    [Lượng helium trong bóng xấp xỉ $"0,16" thin "mol"$.],
    [Ở $47 thin degree"C"$ thể tích bóng xấp xỉ $"4,27" thin "L"$.],
    [Bóng rách khi nhiệt độ vượt quá $57 thin degree"C"$.],
    [Khi nóng từ $27 thin degree"C"$ lên $47 thin degree"C"$, khí thực hiện công xấp xỉ $"26,7" thin "J"$.],
    [Trong quá trình ở ý i, khí nhận nhiệt lượng xấp xỉ $40 thin "J"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S", "Đ", "Đ", "Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Sai:* Trong định luật Charles, thể tích tỉ lệ thuận với *nhiệt độ tuyệt đối* $T$ (Kelvin), không tỉ lệ thuận với nhiệt độ Celsius.
    - *c) Đúng; d) Sai; e) Đúng:* Khi nóng lên tốc độ phân tử và nội năng khí tăng. Vì $p = mu k T$ không đổi mà $T$ tăng nên mật độ phân tử $mu$ phải giảm.
    - *f) Đúng:* $n = frac("1,0" dot 10^5 times "4,0" dot 10^(-3), "8,31" times 300) approx "0,16" thin "mol"$.
    - *g) Đúng:* $V = "4,0" times frac(320, 300) approx "4,27" thin "L"$.
    - *h) Đúng:* Giới hạn thể tích $"4,4" thin "L"$ ứng với $T_max = 300 times "1,1" = 330 thin "K" = 57 thin degree"C"$.
    - *i) Đúng; j) Sai:* Công khí thực hiện: $A = p_0 Delta V = "1,0" dot 10^5 times ("4,267" - "4,0") dot 10^(-3) approx "26,7" thin "J"$. Độ tăng nội năng: $Delta U = frac(3, 2) n R Delta T = frac(3, 2) p_0 Delta V approx 40 thin "J"$. Nhiệt lượng khí nhận: $Q = Delta U + A approx "66,7" thin "J" eq.not 40 thin "J"$ ($40 thin "J"$ mới chỉ là độ tăng nội năng).
  ],
)

// Câu 10
#vp-question(
  [
    *Thiết bị báo động độ cao.* Một xi lanh thẳng đứng kín đáy có pít-tông nhẹ, tiết diện $20 thin "cm"^2$, trượt không ma sát; mặt trên pít-tông thông với khí quyển. Ở mặt đất (áp suất $p_0$, nhiệt độ $300 thin "K"$) cột khí trong xi lanh cao $20 thin "cm"$. Một chốt tiếp điểm đặt cách đáy $25 thin "cm"$; khi pít-tông chạm chốt thì chuông báo. Coi áp suất khí quyển giảm đều $10 thin "Pa"$ cho mỗi mét độ cao và nhiệt độ luôn là $300 thin "K"$, trừ ý j.
  ],
  type: "tf",
  image: hinh-mh-10(),
  image-side: "bottom",
  statements: (
    [Khi thiết bị lên cao, áp suất bên ngoài giảm nên khí trong xi lanh giãn ra và đẩy pít-tông lên.],
    [Trước khi pít-tông chạm chốt, áp suất khí trong xi lanh luôn bằng áp suất khí quyển tại nơi đó.],
    [Trước khi pít-tông chạm chốt, khí trong xi lanh biến đổi đẳng nhiệt.],
    [Sau khi pít-tông chạm chốt, nếu tiếp tục lên cao thì áp suất khí trong xi lanh tiếp tục giảm.],
    [Thiết bị này hoạt động dựa trên sự thay đổi nhiệt độ của khí quyển theo độ cao.],
    [Chuông báo khi áp suất khí quyển còn $"0,80" dot 10^5 thin "Pa"$.],
    [Độ cao báo động là $2000 thin "m"$.],
    [Lượng khí trong xi lanh xấp xỉ $"0,16" thin "mol"$.],
    [Ở độ cao $3000 thin "m"$, chốt tác dụng lên pít-tông một lực $20 thin "N"$.],
    [Nếu ở trên cao nhiệt độ chỉ còn $270 thin "K"$ thì thiết bị báo động sớm hơn, tức ở độ cao thấp hơn $2000 thin "m"$.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "S", "Đ", "Đ", "S", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Sai:* Thiết bị hoạt động dựa trên sự *giảm áp suất* khí quyển theo độ cao. Sau khi chạm chốt, pít-tông bị giữ cố định nên thể tích và nhiệt độ đều không đổi, do đó áp suất khí trong xi lanh giữ không đổi.
    - *f) Đúng; g) Đúng:* Trước khi chạm chốt, quá trình đẳng nhiệt cho $p_0 times 20 = p times 25 arrow.r.double p = "0,80" dot 10^5 thin "Pa"$, ứng với độ cao $h = frac("1,0" dot 10^5 - "0,80" dot 10^5, 10) = 2000 thin "m"$.
    - *h) Sai:* $n = frac("1,0" dot 10^5 times (20 dot 10^(-4) times "0,20"), "8,31" times 300) approx "0,016" thin "mol"$ (không phải $"0,16" thin "mol"$).
    - *i) Đúng:* Ở độ cao $3000 thin "m"$, áp suất ngoài còn $"0,70" dot 10^5 thin "Pa"$ trong khi áp suất trong vẫn là $"0,80" dot 10^5 thin "Pa"$, nên lực nén lên chốt là $F = ("0,80" - "0,70") dot 10^5 times 20 dot 10^(-4) = 20 thin "N"$.
    - *j) Sai:* Khi khí lạnh còn $270 thin "K"$, pít-tông chạm chốt lúc $p' = "1,0" dot 10^5 times frac(20, 25) times frac(270, 300) = "0,72" dot 10^5 thin "Pa"$, tức ở độ cao $2800 thin "m"$ (báo động muộn hơn).
  ],
)

// Câu 11
#vp-question(
  [
    *Khoang kín trên Mặt Trăng.* Một khoang kín thể tích $"2,0" thin "m"^3$ chứa không khí ở áp suất $"1,0" dot 10^5 thin "Pa"$, nhiệt độ $300 thin "K"$ khi còn ở Trái Đất. Khoang được đưa lên bề mặt Mặt Trăng, nơi bên ngoài là chân không; nhiệt độ không khí trong khoang giảm còn $240 thin "K"$. Khoang có một cửa quan sát diện tích $"0,050" thin "m"^2$.
  ],
  type: "tf",
  statements: (
    [Không khí trong khoang biến đổi đẳng tích.],
    [Áp suất khí giảm vì các phân tử chuyển động chậm lại, va chạm vào thành khoang yếu hơn và thưa hơn.],
    [Trọng lực trên Mặt Trăng chỉ bằng khoảng $1/6$ trên Trái Đất nên áp suất khí trong khoang giảm còn $1/6$.],
    [Mật độ phân tử khí trong khoang không đổi.],
    [Trên Mặt Trăng, lực do khí trong khoang ép lên cửa không được áp suất bên ngoài cân bằng bớt.],
    [Áp suất không khí trong khoang ở $240 thin "K"$ là $"0,80" dot 10^5 thin "Pa"$.],
    [Trên Mặt Trăng, lực tổng hợp do khí tác dụng lên cửa quan sát là $"4,0" dot 10^3 thin "N"$, hướng ra ngoài.],
    [Trên Trái Đất trước khi phóng, lực tổng hợp do không khí ở hai phía tác dụng lên cửa quan sát là $"5,0" dot 10^3 thin "N"$.],
    [Khối lượng không khí trong khoang xấp xỉ $"2,3" thin "kg"$.],
    [Coi không khí là khí lưỡng nguyên tử, có $U = frac(5, 2) n R T$, thì khi nguội từ $300 thin "K"$ xuống $240 thin "K"$ khí trong khoang tỏa ra nhiệt lượng xấp xỉ $"6,0" dot 10^4 thin "J"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "Đ", "S", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Khoang kín có thể tích và số phân tử không đổi (mật độ phân tử không đổi). Áp suất khí do chuyển động nhiệt của phân tử quyết định, không phụ thuộc gia tốc trọng trường.
    - *f) Đúng:* Đẳng tích: $p = "1,0" dot 10^5 times frac(240, 300) = "0,80" dot 10^5 thin "Pa"$.
    - *g) Đúng; h) Sai:* Trên Mặt Trăng bên ngoài là chân không nên lực tác dụng lên cửa bằng $F = p S = "0,80" dot 10^5 times "0,050" = "4,0" dot 10^3 thin "N"$, hướng ra ngoài. Ở Trái Đất, áp suất hai phía cửa bằng nhau nên hợp lực bằng $0$.
    - *i) Đúng:* $n = frac("1,0" dot 10^5 times "2,0", "8,31" times 300) approx "80,2" thin "mol" arrow.r.double m = "80,2" times 29 dot 10^(-3) approx "2,3" thin "kg"$.
    - *j) Sai:* Vì biến đổi đẳng tích ($A = 0$), nhiệt lượng tỏa ra bằng độ giảm nội năng: $Q = |Delta U| = frac(5, 2) n R Delta T = frac(5, 2) p_1 V (frac(60, 300)) = "1,0" dot 10^5 thin "J"$ (giá trị $"6,0" dot 10^4 thin "J"$ là do dùng nhầm hệ số $frac(3, 2)$ của khí đơn nguyên tử).
  ],
)

// Câu 12
#vp-question(
  [
    *Tên lửa nước.* Một chai nhựa $"2,0" thin "L"$ chứa $"0,50" thin "L"$ nước, phần còn lại là $"1,5" thin "L"$ không khí ở áp suất $p_0$, nhiệt độ $300 thin "K"$. Người ta bơm thêm không khí vào chai, mỗi lần bơm đưa vào $"0,25" thin "L"$ không khí ở áp suất $p_0$, cho đến khi áp suất trong chai là $4 p_0$; coi nhiệt độ khi bơm không đổi. Sau đó mở nút, nước phụt ra và chai bay lên.
  ],
  type: "tf",
  image: hinh-mh-12(),
  image-side: "bottom",
  statements: (
    [Tên lửa bay lên nhờ phản lực: nước phụt về phía sau, chai bị đẩy về phía trước.],
    [Khí nén trong chai đóng vai trò dự trữ năng lượng cho tên lửa.],
    [Khi bơm ở nhiệt độ không đổi, áp suất tăng vì mật độ phân tử khí trong chai tăng.],
    [Khi nước phụt ra, khí trong chai giãn và nhận công.],
    [Nếu khí giãn rất nhanh thì nhiệt độ khí trong chai giảm.],
    [Cần $18$ lần bơm để áp suất trong chai đạt $4 p_0$.],
    [Sau khi bơm, khối lượng không khí trong chai gấp $3$ lần ban đầu.],
    [Nếu khí giãn đẳng nhiệt thì lúc nước vừa ra hết, áp suất khí trong chai là $"3,0" p_0$.],
    [Thực tế khí giãn nhanh, gần với đoạn nhiệt, nên lúc nước vừa ra hết áp suất khí lớn hơn $"3,0" p_0$.],
    [Coi khí giãn đoạn nhiệt với $gamma = "1,4"$ thì lúc nước vừa ra hết nhiệt độ khí xấp xỉ $267 thin "K"$ và khí đã thực hiện công xấp xỉ $163 thin "J"$.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Đúng:* Khi nước phụt ra, khí nén giãn nở để đẩy nước nên khí *thực hiện công* (không phải nhận công); nếu giãn nhanh gần như đoạn nhiệt thì nội năng và nhiệt độ giảm.
    - *f) Đúng; g) Sai:* Thể tích không khí ban đầu là $"1,5" thin "L"$ ở $p_0$. Để áp suất đạt $4 p_0$, tích $p V$ cần tăng thêm $(4 - 1) times "1,5" = "4,5" thin "L"$ ở $p_0$, nên số lần bơm là $N = frac("4,5", "0,25") = 18$ lần. Khi đó áp suất tăng $4$ lần ở cùng $V$ và $T$ nên khối lượng khí gấp $4$ lần ban đầu (không phải $3$ lần).
    - *h) Đúng; i) Sai:* Nước ra hết thì thể tích khí tăng từ $"1,5" thin "L"$ lên $"2,0" thin "L"$. Nếu giãn đẳng nhiệt thì $p_2 = 4 p_0 times frac("1,5", "2,0") = "3,0" p_0$. Giãn đoạn nhiệt làm nhiệt độ giảm nên áp suất phải *thấp hơn* $"3,0" p_0$.
    - *j) Đúng:* Giãn đoạn nhiệt ($p V^gamma = "const"$):
      $p_2 = 4 p_0 times ("0,75")^("1,4") approx "2,67" p_0$; $T_2 = 300 times ("0,75")^("0,4") approx 267 thin "K"$.
      Công thực hiện: $A = frac(p_1 V_1 - p_2 V_2, gamma - 1) = frac("4,0" dot 10^5 times "1,5" dot 10^(-3) - "2,674" dot 10^5 times "2,0" dot 10^(-3), "0,4") = frac(600 - 535, "0,4") approx 163 thin "J"$.
  ],
)

= Nhóm 3: Xe cộ và động cơ
#sbt-instructions[Xác định mỗi phát biểu a) đến j) là đúng hay sai.]

// Câu 13
#vp-question(
  [
    *Túi khí ô tô.* Bộ tạo khí của túi khí ô tô chứa $"97,5" thin "g"$ $"NaN"_3$ ($M = 65 thin "g/mol"$). Khi cảm biến phát hiện va chạm mạnh, $"NaN"_3$ phân hủy hoàn toàn thành $"Na"$ và khí $"N"_2$ ($M = 28 thin "g/mol"$), làm túi phồng đến thể tích $50 thin "L"$.
  ],
  type: "tf",
  statements: (
    [Túi khí kéo dài thời gian va chạm của người với tay lái nên làm giảm lực tác dụng lên người.],
    [Phương trình phân hủy là $2"NaN"_3 arrow.r 2"Na" + 3"N"_2$.],
    [Túi phồng lên chủ yếu do không khí bên ngoài bị hút vào trong túi.],
    [Túi có lỗ thoát khí để sau khi phồng túi xẹp dần, hấp thụ động năng của người.],
    [Khi người ép vào túi làm thể tích túi giảm mà khí chưa kịp thoát, áp suất khí trong túi tăng.],
    [Lượng khí $"N"_2$ tạo thành là $"1,5" thin "mol"$.],
    [Khối lượng khí $"N"_2$ tạo thành là $63 thin "g"$.],
    [Khi khí trong túi nguội về $300 thin "K"$, áp suất khí xấp xỉ $"1,12" dot 10^5 thin "Pa"$.],
    [Ngay sau phản ứng, nếu khí có nhiệt độ $400 thin "K"$ và túi đã đạt $50 thin "L"$ thì áp suất khí xấp xỉ $"1,50" dot 10^5 thin "Pa"$.],
    [Muốn một túi $60 thin "L"$ đạt áp suất $"1,5" dot 10^5 thin "Pa"$ ở $400 thin "K"$ thì cần khoảng $78 thin "g"$ $"NaN"_3$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Túi phồng lên do khí $"N"_2$ sinh ra từ phản ứng hóa học $2"NaN"_3 arrow.r 2"Na" + 3"N"_2$, không phải hút khí bên ngoài.
    - *f) Sai; g) Đúng:* Số mol $"NaN"_3$ là $frac("97,5", 65) = "1,5" thin "mol"$. Số mol $"N"_2$ tạo thành là $"1,5" times frac(3, 2) = "2,25" thin "mol"$, nặng $m = "2,25" times 28 = 63 thin "g"$.
    - *h) Đúng:* Ở $300 thin "K"$: $p = frac(n R T, V) = frac("2,25" times "8,31" times 300, "0,050") approx "1,12" dot 10^5 thin "Pa"$.
    - *i) Đúng:* Ở $400 thin "K"$: $p' = "1,122" dot 10^5 times frac(400, 300) approx "1,50" dot 10^5 thin "Pa"$.
    - *j) Sai:* Túi $60 thin "L"$ ở $"1,5" dot 10^5 thin "Pa"$, $400 thin "K"$ cần $n_("N"_2) = frac("1,5" dot 10^5 times "0,060", "8,31" times 400) approx "2,71" thin "mol"$, ứng với $frac(2, 3) times "2,71" approx "1,81" thin "mol"$ $"NaN"_3$, khối lượng khoảng $117 thin "g"$ (không phải $78 thin "g"$).
  ],
)

// Câu 14
#vp-question(
  [
    *Lốp xe nóng lên.* Một lốp ô tô có thể tích $30 thin "L"$, coi như không đổi. Buổi sáng ở $27 thin degree"C"$, áp suất không khí trong lốp là $"2,4" dot 10^5 thin "Pa"$. Nhà sản xuất khuyến cáo áp suất trong lốp không vượt quá $"2,8" dot 10^5 thin "Pa"$.
  ],
  type: "tf",
  statements: (
    [Khi lốp nóng lên, không khí trong lốp biến đổi đẳng tích.],
    [Áp suất trong lốp tăng vì số phân tử khí trong lốp tăng.],
    [Khi nóng lên, các phân tử khí va chạm vào thành lốp mạnh hơn và nhiều hơn trong mỗi giây.],
    [Áp suất trong lốp tỉ lệ thuận với nhiệt độ đo bằng độ Celsius.],
    [Nội năng của không khí trong lốp tăng khi lốp nóng lên.],
    [Sau một chặng đường dài, lốp nóng đến $57 thin degree"C"$ thì áp suất trong lốp là $"2,64" dot 10^5 thin "Pa"$.],
    [Áp suất vượt mức khuyến cáo khi nhiệt độ lốp vượt quá $77 thin degree"C"$.],
    [Khối lượng không khí trong lốp xấp xỉ $84 thin "g"$.],
    [Ở $57 thin degree"C"$, muốn đưa áp suất về $"2,4" dot 10^5 thin "Pa"$ thì phải xả khoảng $"9,1"\%$ lượng khí trong lốp.],
    [Sau khi xả như ở ý i, lốp nguội về $27 thin degree"C"$ thì áp suất trong lốp vẫn là $"2,4" dot 10^5 thin "Pa"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S", "Đ", "Đ", "Đ", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Sai; c) Đúng; d) Sai; e) Đúng:* Lốp kín nên số phân tử khí không đổi; áp suất tỉ lệ thuận với *nhiệt độ tuyệt đối* $T$ (không tỉ lệ thuận với độ Celsius).
    - *f) Đúng:* Ở $57 thin degree"C"$ ($330 thin "K"$): $p_2 = "2,4" dot 10^5 times frac(330, 300) = "2,64" dot 10^5 thin "Pa"$.
    - *g) Đúng:* Giới hạn $"2,8" dot 10^5 thin "Pa"$ ứng với $T_max = 300 times frac("2,8", "2,4") = 350 thin "K" = 77 thin degree"C"$.
    - *h) Đúng:* $n = frac("2,4" dot 10^5 times "0,030", "8,31" times 300) approx "2,89" thin "mol" arrow.r.double m = "2,89" times 29 approx 84 thin "g"$.
    - *i) Đúng:* Giữ $T$ và $V$, áp suất tỉ lệ với số mol nên tỉ lệ khí cần xả là $1 - frac("2,4", "2,64") approx "9,1"\%$.
    - *j) Sai:* Khi nguội về $300 thin "K"$, áp suất chỉ còn $"2,4" dot 10^5 times frac(300, 330) approx "2,18" dot 10^5 thin "Pa"$ (lốp bị non hơi).
  ],
)

// Câu 15
#vp-question(
  [
    *Bơm lốp theo chỉ số PSI.* Đồng hồ đo áp suất lốp chỉ áp suất dư, tức phần chênh lệch so với áp suất khí quyển $p_0 = "1,0" dot 10^5 thin "Pa"$; $1 thin "psi" = "6,9" dot 10^3 thin "Pa"$. Một lốp ô tô thể tích $35 thin "L"$ (coi không đổi) đang ở $20 thin "psi"$ và cần bơm đến $32 thin "psi"$. Nhiệt độ luôn là $300 thin "K"$.
  ],
  type: "tf",
  statements: (
    [Số chỉ của đồng hồ là phần áp suất trong lốp vượt quá áp suất khí quyển.],
    [Khi lốp thủng và xẹp hẳn, đồng hồ chỉ $0 thin "psi"$ nhưng áp suất không khí trong lốp vẫn bằng $p_0$.],
    [Khi áp dụng các định luật chất khí, phải dùng trực tiếp số chỉ áp suất dư của đồng hồ.],
    [Ở nhiệt độ và thể tích không đổi, áp suất tuyệt đối trong lốp tỉ lệ với khối lượng khí trong lốp.],
    [Psi là đơn vị áp suất không thuộc hệ SI.],
    [Số chỉ $32 thin "psi"$ ứng với áp suất tuyệt đối xấp xỉ $"2,21" dot 10^5 thin "Pa"$.],
    [Áp suất tuyệt đối ban đầu trong lốp là $"2,38" dot 10^5 thin "Pa"$.],
    [Cần bơm thêm vào lốp khoảng $29 thin "L"$ không khí đo ở áp suất $p_0$.],
    [Vì $32/20 = "1,6"$ nên khối lượng khí trong lốp tăng $60\%$.],
    [Máy bơm có lưu lượng $15 thin "L/phút"$ (đo ở $p_0$) cần khoảng $"1,9"$ phút và đưa thêm vào lốp khoảng $34 thin "g"$ không khí.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Áp dụng phương trình trạng thái chất khí bắt buộc phải dùng *áp suất tuyệt đối* ($p = p_"dư" + p_0$), không dùng trực tiếp áp suất dư.
    - *f) Sai; g) Đúng:* $20 thin "psi"$ ứng với $p_1 = 20 times "6,9" dot 10^3 + "1,0" dot 10^5 = "2,38" dot 10^5 thin "Pa"$. Còn $32 thin "psi"$ là áp suất dư $"2,21" dot 10^5 thin "Pa"$, nên áp suất tuyệt đối là $p_2 = "2,21" dot 10^5 + "1,0" dot 10^5 = "3,21" dot 10^5 thin "Pa"$.
    - *h) Đúng:* Thể tích khí cần bơm quy về áp suất $p_0$: $V_0 = frac((p_2 - p_1) V, p_0) = ("3,21" - "2,38") times 35 approx 29 thin "L"$.
    - *i) Sai:* Khối lượng khí tỉ lệ với áp suất tuyệt đối, chỉ tăng $frac("3,21", "2,38") approx "1,35"$, tức tăng khoảng $35\%$ (không phải $60\%$).
    - *j) Đúng:* Thời gian bơm: $t = frac(29, 15) approx "1,9"$ phút. Khối lượng khí thêm vào: $m = frac(p_0 V_0, R T) M = frac("1,0" dot 10^5 times 29 dot 10^(-3), "8,31" times 300) times 29 approx 34 thin "g"$.
  ],
)

// Câu 16
#vp-question(
  [
    *Kì nén của động cơ xăng.* Trong kì nén của một động cơ xăng, cả hai xupáp đều đóng. Đầu kì nén, khí trong xi lanh có thể tích $550 thin "cm"^3$, áp suất $"1,0" dot 10^5 thin "Pa"$, nhiệt độ $320 thin "K"$. Cuối kì nén, thể tích còn $55 thin "cm"^3$ và áp suất đo được là $"2,2" dot 10^6 thin "Pa"$. Coi khí trong xi lanh là không khí, khí lưỡng nguyên tử có $U = frac(5, 2) n R T$.
  ],
  type: "tf",
  statements: (
    [Trong kì nén, lượng khí trong xi lanh không đổi.],
    [Pít-tông thực hiện công lên khí làm nội năng của khí tăng.],
    [Kì nén diễn ra rất nhanh nên khí hầu như không kịp trao đổi nhiệt, vì vậy nhiệt độ khí tăng.],
    [Có thể dùng định luật Boyle $p_1 V_1 = p_2 V_2$ cho kì nén này.],
    [Nhiệt độ cao ở cuối kì nén giúp hỗn hợp nhiên liệu cháy nhanh khi bugi đánh lửa.],
    [Tỉ số nén thể tích của động cơ là $10$.],
    [Nhiệt độ khí cuối kì nén là $640 thin "K"$.],
    [Khối lượng không khí trong xi lanh xấp xỉ $"6,0" thin "g"$.],
    [Trong kì nén, nội năng của khí tăng xấp xỉ $165 thin "J"$.],
    [Nếu nén đoạn nhiệt lí tưởng với $gamma = "1,4"$ thì áp suất cuối xấp xỉ $"2,5" dot 10^6 thin "Pa"$; giá trị đo được nhỏ hơn cho thấy khí đã truyền một phần nhiệt cho thành xi lanh.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "Đ", "Đ", "S", "S", "Đ", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Đúng:* Vì nhiệt độ thay đổi mạnh nên không thể dùng định luật Boyle, phải dùng phương trình trạng thái.
    - *f) Đúng; g) Sai:* Tỉ số nén $frac(V_1, V_2) = frac(550, 55) = 10$. Nhiệt độ cuối kì nén: $T_2 = T_1 frac(p_2 V_2, p_1 V_1) = 320 times frac(22, 10) = 704 thin "K" eq.not 640 thin "K"$.
    - *h) Sai:* $n = frac(p_1 V_1, R T_1) = frac("1,0" dot 10^5 times 550 dot 10^(-6), "8,31" times 320) approx "0,0207" thin "mol" arrow.r.double m = "0,0207" times 29 approx "0,60" thin "g"$ (không phải $"6,0" thin "g"$).
    - *i) Đúng:* $Delta U = frac(5, 2) n R (T_2 - T_1) = "2,5" times "0,0207" times "8,31" times (704 - 320) approx 165 thin "J"$.
    - *j) Đúng:* Nén đoạn nhiệt lí tưởng cho $p_2 = 10^("1,4") p_1 approx "2,5" dot 10^6 thin "Pa"$ và $T_2 = 320 times 10^("0,4") approx 804 thin "K"$, cao hơn giá trị đo thực tế do thực tế có mất nhiệt ra thành xi lanh.
  ],
)

// Câu 17
#vp-question(
  [
    *Bộ trợ lực phanh chân không.* Buồng chân không của bộ trợ lực phanh có thể tích $"2,0" thin "L"$, ban đầu chứa không khí ở áp suất $p_0$. Một bơm hút có buồng $"0,50" thin "L"$: mỗi lần hút, khí trong buồng trợ lực giãn sang đầy buồng bơm, rồi phần khí trong buồng bơm bị đẩy ra ngoài. Màng trợ lực có diện tích $250 thin "cm"^2$, một mặt tiếp xúc với khí quyển, mặt kia tiếp xúc với buồng chân không. Nhiệt độ không đổi.
  ],
  type: "tf",
  image: hinh-mh-17(),
  image-side: "bottom",
  statements: (
    [Lực trợ phanh sinh ra do chênh lệch áp suất giữa hai mặt của màng.],
    [Mỗi lần hút, khí trong buồng trợ lực giãn ra nên áp suất giảm.],
    [Mỗi lần hút lấy đi một lượng khí như nhau.],
    [Áp suất trong buồng giảm theo cấp số nhân sau mỗi lần hút.],
    [Dù hút bao nhiêu lần, áp suất trong buồng cũng không thể bằng $0$.],
    [Sau lần hút thứ nhất, áp suất trong buồng là $"0,75" p_0$.],
    [Sau $3$ lần hút, áp suất trong buồng xấp xỉ $"0,51" p_0$.],
    [Sau $3$ lần hút, lực trợ tác dụng lên màng xấp xỉ $"1,2" dot 10^3 thin "N"$.],
    [Cần ít nhất $4$ lần hút để áp suất trong buồng thấp hơn $"0,40" p_0$.],
    [Sau $5$ lần hút, khoảng $67\%$ khối lượng khí ban đầu đã bị lấy ra, và lực trợ không thể vượt quá $2500 thin "N"$ dù hút thêm bao nhiêu lần.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng; f) Sai:* Mỗi lần hút, khí giãn đẳng nhiệt từ $2,0 thin "L"$ thành $2,5 thin "L"$ nên $p' = p times frac("2,0", "2,5") = "0,8" p$. Sau $n$ lần hút, $p_n = "0,8"^n p_0$ (giảm theo cấp số nhân và không bao giờ về $0$). Lượng khí lấy ra mỗi lần tỉ lệ với áp suất đang có nên giảm dần.
    - *g) Đúng; h) Đúng:* Sau $3$ lần hút, $p_3 = "0,8"^3 p_0 = "0,512" p_0 approx "0,51" p_0$. Lực trợ phanh: $F = (p_0 - p_3) S = (1 - "0,512") dot 10^5 times "0,025" approx "1,2" dot 10^3 thin "N"$.
    - *i) Sai; j) Đúng:* Vì $"0,8"^4 approx "0,41" > "0,40"$ và $"0,8"^5 approx "0,33" < "0,40"$ nên cần ít nhất $5$ lần hút. Sau $5$ lần hút, lượng khí còn $33\%$ nên khoảng $67\%$ đã bị lấy ra. Lực trợ lớn nhất ứng với chân không hoàn toàn là $p_0 S = "1,0" dot 10^5 times "0,025" = 2500 thin "N"$.
  ],
)

// Câu 18
#vp-question(
  [
    *Túi khí đệm chống va.* Một túi khí đệm chứa $"0,50" thin "L"$ không khí ở áp suất $p_0$, nhiệt độ $300 thin "K"$. Khi kiện hàng rơi, túi bị nén rất nhanh đến thể tích $"0,40" thin "L"$. Coi quá trình nén nhanh là đoạn nhiệt với $gamma = "1,4"$.
  ],
  type: "tf",
  statements: (
    [Túi đệm kéo dài thời gian va chạm nên làm giảm lực tác dụng lên hàng.],
    [Vì bị nén rất nhanh nên khí trong túi hầu như không trao đổi nhiệt với bên ngoài.],
    [Trong quá trình nén nhanh, nội năng của khí không đổi.],
    [Nhiệt độ của khí tăng vì khí nhận công.],
    [Với cùng tỉ số nén thể tích, nén nhanh làm áp suất tăng ít hơn nén chậm.],
    [Nếu nén thật chậm (đẳng nhiệt) đến $"0,40" thin "L"$ thì áp suất khí là $"1,25" dot 10^5 thin "Pa"$.],
    [Khi nén nhanh đến $"0,40" thin "L"$, áp suất khí xấp xỉ $"1,37" dot 10^5 thin "Pa"$.],
    [Ngay sau khi nén nhanh, nhiệt độ khí xấp xỉ $375 thin "K"$.],
    [Công mà khí nhận được trong quá trình nén nhanh xấp xỉ $"11,7" thin "J"$.],
    [Sau khi nén nhanh, giữ nguyên thể tích $"0,40" thin "L"$ cho khí nguội về $300 thin "K"$ thì áp suất còn $"1,25" dot 10^5 thin "Pa"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Sai:* Nén đoạn nhiệt có $Q = 0$ nên $Delta U = A > 0$, nội năng và nhiệt độ đều tăng; do nhiệt độ tăng nên áp suất khi nén nhanh tăng *nhiều hơn* so với nén đẳng nhiệt.
    - *f) Đúng:* Nén đẳng nhiệt: $p = p_0 times frac("0,50", "0,40") = "1,25" dot 10^5 thin "Pa"$.
    - *g) Đúng; h) Sai:* Nén đoạn nhiệt với tỉ số nén $"1,25"$: $p_2 = p_0 times ("1,25")^("1,4") approx "1,37" dot 10^5 thin "Pa"$; $T_2 = 300 times ("1,25")^("0,4") approx 328 thin "K"$ (giá trị $375 thin "K"$ là do nhân nhầm $300 times "1,25"$).
    - *i) Đúng:* Công khí nhận: $A = frac(p_2 V_2 - p_1 V_1, gamma - 1) = frac("1,367" dot 10^5 times "0,40" dot 10^(-3) - "1,0" dot 10^5 times "0,50" dot 10^(-3), "0,4") = frac("54,7" - 50, "0,4") approx "11,7" thin "J"$.
    - *j) Đúng:* Khi nguội về $300 thin "K"$ ở cùng thể tích $"0,40" thin "L"$, trạng thái khí trùng với trạng thái cuối của quá trình nén đẳng nhiệt: $"1,25" dot 10^5 thin "Pa"$.
  ],
)

// Câu 19
#vp-question(
  [
    *Máy nén khí một pít-tông.* Một máy nén khí có bình chứa $35 thin "L"$, ban đầu chứa không khí ở áp suất $p_0$. Mỗi vòng quay, pít-tông nạp vào bình $"0,50" thin "L"$ không khí lấy ở áp suất $p_0$. Máy quay $700 thin "vòng/phút"$ và tự ngắt khi áp suất trong bình đạt $"8,0" dot 10^5 thin "Pa"$. Coi nhiệt độ khí luôn là $300 thin "K"$, trừ ý i.
  ],
  type: "tf",
  statements: (
    [Mỗi vòng quay, pít-tông hút không khí vào xi lanh rồi nén và đẩy vào bình qua van một chiều.],
    [Van một chiều ngăn không cho khí từ bình chảy ngược về xi lanh.],
    [Nếu nhiệt độ không đổi, sau mỗi vòng quay áp suất trong bình tăng thêm một lượng như nhau.],
    [Áp suất trong bình tăng vì các phân tử khí chuyển động nhanh hơn.],
    [Thực tế khí bị nén sẽ nóng lên, nên máy nén thường có cánh tản nhiệt.],
    [Sau mỗi vòng quay, áp suất trong bình tăng thêm xấp xỉ $"1,43" dot 10^3 thin "Pa"$.],
    [Máy cần quay $560$ vòng để bình đạt $"8,0" dot 10^5 thin "Pa"$.],
    [Khi bình đạt $"8,0" dot 10^5 thin "Pa"$, khối lượng không khí trong bình xấp xỉ $326 thin "g"$.],
    [Thực tế lúc máy ngắt khí trong bình có nhiệt độ $360 thin "K"$; khi nguội về $300 thin "K"$ áp suất trong bình còn xấp xỉ $"6,67" dot 10^5 thin "Pa"$.],
    [Dùng khí từ bình đầy ($"8,0" dot 10^5 thin "Pa"$, $300 thin "K"$) với lưu lượng $100 thin "L/phút"$ đo ở $p_0$ cho đến khi áp suất còn $"2,0" dot 10^5 thin "Pa"$ thì dùng được $"2,8"$ phút.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Đúng:* Ở nhiệt độ không đổi, vận tốc chuyển động nhiệt không đổi; áp suất tăng do mật độ phân tử khí trong bình tăng lên.
    - *f) Đúng; g) Sai:* Mỗi vòng nạp thêm lượng khí có $p_0 v$, làm áp suất bình tăng $Delta p = p_0 frac("0,50", 35) approx "1,43" dot 10^3 thin "Pa"$. Để tăng từ $p_0$ lên $8 p_0$ cần số vòng quay $N = frac((8 - 1) times 35, "0,50") = 490$ vòng (mất $42 thin "s"$), không phải $560$ vòng.
    - *h) Đúng:* $n = frac("8,0" dot 10^5 times 35 dot 10^(-3), "8,31" times 300) approx "11,23" thin "mol" arrow.r.double m = "11,23" times 29 approx 326 thin "g"$.
    - *i) Đúng:* Nguội đẳng tích: $p' = "8,0" dot 10^5 times frac(300, 360) approx "6,67" dot 10^5 thin "Pa"$.
    - *j) Sai:* Lượng khí dùng được tương đương $(8 - 2) times 35 = 210 thin "L"$ đo ở $p_0$, đủ dùng trong $t = frac(210, 100) = "2,1"$ phút (không phải $"2,8"$ phút).
  ],
)

= Nhóm 4: Cơ thể và y tế
#sbt-instructions[Xác định mỗi phát biểu a) đến j) là đúng hay sai.]

// Câu 20
#vp-question(
  [
    *Hít thở.* Một vận động viên hít vào một hơi $"4,0" thin "L"$ không khí ngoài trời ở $7 thin degree"C"$, áp suất $p_0$. Vào trong phổi, lượng khí này ấm lên đến $37 thin degree"C"$, áp suất vẫn bằng $p_0$. Không khí chứa $21\%$ phân tử oxygen; coi không khí là khí lưỡng nguyên tử.
  ],
  type: "tf",
  statements: (
    [Khi hít vào, lồng ngực nở ra làm áp suất khí trong phổi nhỏ hơn bên ngoài một chút nên không khí tràn vào.],
    [Vào trong phổi không khí ấm lên, ở áp suất không đổi thì thể tích của nó tăng.],
    [Số phân tử của lượng khí hít vào thay đổi khi khí ấm lên trong phổi.],
    [Động năng tịnh tiến trung bình của phân tử khí trong phổi lớn hơn khi ở ngoài trời.],
    [Khi thở ra, thể tích lồng ngực giảm làm áp suất khí trong phổi lớn hơn bên ngoài.],
    [Thể tích của lượng khí đó khi ở trong phổi là $"4,0" times 37/7 approx 21 thin "L"$.],
    [Lượng khí hít vào xấp xỉ $"0,17" thin "mol"$.],
    [Khối lượng không khí hít vào xấp xỉ $"5,0" thin "g"$.],
    [Số phân tử oxygen trong hơi thở đó xấp xỉ $"1,0" dot 10^23$.],
    [Nhiệt lượng cơ thể truyền cho lượng khí này để làm ấm nó xấp xỉ $150 thin "J"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Lượng khí đã hít vào không đổi nên số phân tử giữ nguyên. Vì $T_"phổi" > T_"ngoài"$ nên động năng trung bình của phân tử khí trong phổi lớn hơn.
    - *f) Sai:* Định luật Charles dùng nhiệt độ tuyệt đối: $V = "4,0" times frac(310, 280) approx "4,43" thin "L"$.
    - *g) Đúng; h) Đúng; i) Sai:* $n = frac("1,0" dot 10^5 times "4,0" dot 10^(-3), "8,31" times 280) approx "0,172" thin "mol"$, khối lượng $m = "0,172" times 29 approx "5,0" thin "g"$. Tổng số phân tử là $N = n N_A approx "1,03" dot 10^23$, nên số phân tử oxygen là $21\% times "1,03" dot 10^23 approx "2,2" dot 10^22$ (không phải $"1,0" dot 10^23$).
    - *j) Đúng:* Làm ấm đẳng áp: $Q = Delta U + A = frac(5, 2) n R Delta T + n R Delta T = frac(7, 2) n R Delta T = "3,5" times "0,172" times "8,31" times 30 approx 150 thin "J"$.
  ],
)

// Câu 21
#vp-question(
  [
    *Ống tiêm.* Một ống tiêm có pít-tông tiết diện $"1,2" thin "cm"^2$, đầu ống được bịt kín, bên trong có cột không khí dài $"5,0" thin "cm"$ ở áp suất $p_0$, nhiệt độ $300 thin "K"$. Người ta kéo hoặc đẩy pít-tông thật chậm. Bỏ qua ma sát.
  ],
  type: "tf",
  statements: (
    [Khi kéo pít-tông ra, thể tích khí tăng và áp suất khí giảm.],
    [Khi rút thuốc, thuốc chảy vào ống tiêm vì áp suất trong ống nhỏ hơn áp suất trên mặt thuốc trong lọ.],
    [Kéo pít-tông thật chậm để nhiệt độ khí coi như không đổi.],
    [Khi kéo pít-tông ra, số phân tử khí va chạm vào một đơn vị diện tích thành ống trong mỗi giây tăng lên.],
    [Đầu ống bịt kín nên lượng khí không đổi và áp dụng được định luật Boyle.],
    [Kéo pít-tông đến khi cột khí dài $"8,0" thin "cm"$ thì áp suất khí là $"0,625" dot 10^5 thin "Pa"$.],
    [Lực cần để giữ pít-tông ở vị trí cột khí dài $"8,0" thin "cm"$ là $"7,5" thin "N"$.],
    [Đẩy pít-tông đến khi cột khí còn $"2,0" thin "cm"$ thì áp suất khí là $"2,0" dot 10^5 thin "Pa"$.],
    [Lực cần để giữ pít-tông ở vị trí cột khí dài $"2,0" thin "cm"$ là $18 thin "N"$.],
    [Một lọ thuốc kín có $10 thin "cm"^3$ không khí ở áp suất $p_0$. Rút ra $"4,0" thin "cm"^3$ thuốc mà không cho khí vào thì áp suất khí trong lọ còn khoảng $"0,71" dot 10^5 thin "Pa"$; vì vậy người ta thường bơm một ít khí vào lọ trước khi rút thuốc.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "Đ", "Đ", "S", "S", "Đ", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Đúng:* Khi kéo pít-tông ra, thể tích tăng nên mật độ phân tử giảm, số va chạm lên một đơn vị diện tích trong một giây giảm.
    - *f) Đúng; g) Sai:* Theo định luật Boyle: $p = p_0 times frac("5,0", "8,0") = "0,625" dot 10^5 thin "Pa"$. Lực giữ pít-tông bằng độ chênh lệch áp suất nhân tiết diện: $F = ("1,0" - "0,625") dot 10^5 times "1,2" dot 10^(-4) = "4,5" thin "N"$ (giá trị $"7,5" thin "N"$ là $p S$, quên áp suất khí quyển ép từ mặt ngoài).
    - *h) Sai; i) Đúng:* Nén còn $"2,0" thin "cm"$: $p' = p_0 times frac("5,0", "2,0") = "2,5" dot 10^5 thin "Pa"$ (không phải $"2,0" dot 10^5 thin "Pa"$). Lực giữ: $F' = ("2,5" - "1,0") dot 10^5 times "1,2" dot 10^(-4) = 18 thin "N"$.
    - *j) Đúng:* Khí trong lọ giãn từ $10 thin "cm"^3$ lên $14 thin "cm"^3$: $p = p_0 times frac(10, 14) approx "0,71" dot 10^5 thin "Pa"$, nhỏ hơn áp suất ngoài nên khó rút tiếp.
  ],
)

// Câu 22
#vp-question(
  [
    *Bình xịt.* Một bình xịt dung tích $"1,0" thin "L"$ chứa $"0,60" thin "L"$ dung dịch, phần còn lại là không khí ở áp suất $p_0$. Người ta bơm thêm không khí vào bình, mỗi lần bơm đưa vào $"0,040" thin "L"$ không khí ở áp suất $p_0$, đến khi áp suất khí trong bình là $"3,0" dot 10^5 thin "Pa"$ rồi mở van phun. Nhiệt độ không đổi; bỏ qua áp suất của cột dung dịch.
  ],
  type: "tf",
  image: hinh-mh-22(),
  image-side: "bottom",
  statements: (
    [Khí nén ở phía trên ép lên mặt dung dịch, đẩy dung dịch theo ống dẫn ra vòi phun.],
    [Trong khi phun, thể tích khí trong bình tăng và áp suất khí giảm.],
    [Trong khi phun (không bơm thêm), lượng khí trong bình giảm dần.],
    [Dung dịch ngừng phun khi áp suất khí trong bình giảm đến bằng áp suất bên ngoài.],
    [Trong khi phun, động năng trung bình của các phân tử khí trong bình không đổi.],
    [Cần $20$ lần bơm để áp suất khí trong bình đạt $"3,0" dot 10^5 thin "Pa"$.],
    [Sau khi phun ra $"0,20" thin "L"$ dung dịch, áp suất khí trong bình còn $"2,0" dot 10^5 thin "Pa"$.],
    [Lúc dung dịch vừa được phun hết, áp suất khí trong bình là $"1,0" dot 10^5 thin "Pa"$.],
    [Nếu bình chứa $"0,80" thin "L"$ dung dịch và được bơm đến $"3,0" dot 10^5 thin "Pa"$ thì chỉ phun ra được $"0,40" thin "L"$ dung dịch.],
    [Với bình chứa $"0,80" thin "L"$ dung dịch, muốn phun hết mà không bơm thêm thì áp suất khí ban đầu phải ít nhất là $"4,0" dot 10^5 thin "Pa"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "Đ", "S", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Chỉ có dung dịch đi theo ống ra ngoài nên lượng khí trong bình không đổi, giãn đẳng nhiệt (động năng trung bình không đổi).
    - *f) Đúng:* Không khí ban đầu chiếm $"0,40" thin "L"$ ở $p_0$; để đạt $3 p_0$ cần bơm thêm $(3 - 1) times "0,40" = "0,80" thin "L"$ ở $p_0$, tức $N = frac("0,80", "0,040") = 20$ lần.
    - *g) Đúng; h) Sai:* Khi phun $"0,20" thin "L"$, thể tích khí là $"0,60" thin "L"$: $p = "3,0" dot 10^5 times frac("0,40", "0,60") = "2,0" dot 10^5 thin "Pa"$. Khi phun hết dung dịch ($V = "1,0" thin "L"$): $p = "3,0" dot 10^5 times frac("0,40", "1,0") = "1,2" dot 10^5 thin "Pa" > p_0$ nên phun hết được và lúc vừa hết áp suất vẫn là $"1,2" dot 10^5 thin "Pa"$.
    - *i) Đúng; j) Sai:* Với $"0,80" thin "L"$ dung dịch (khí còn $"0,20" thin "L"$), khi giãn về $p_0$ thể tích khí tối đa là $"0,20" times 3 = "0,60" thin "L"$, chỉ đẩy ra được $"0,60" - "0,20" = "0,40" thin "L"$ dung dịch. Muốn đẩy hết để khí chiếm cả $"1,0" thin "L"$ ở $p_0$, áp suất ban đầu phải ít nhất là $"5,0" dot 10^5 thin "Pa"$.
  ],
)

= Nhóm 5: Đời sống
#sbt-instructions[Xác định mỗi phát biểu a) đến j) là đúng hay sai.]

// Câu 23
#vp-question(
  [
    *Nồi áp suất.* Một nồi áp suất dung tích $"6,0" thin "L"$ có van xả là một quả nặng $80 thin "g"$ đặt trên lỗ thoát có tiết diện $"8,0" thin "mm"^2$. Nắp nồi có diện tích $300 thin "cm"^2$. Để thử van, người ta đậy kín nồi rỗng, chỉ chứa không khí khô ở $27 thin degree"C"$ và áp suất $p_0$, rồi đun nóng.
  ],
  type: "tf",
  image: hinh-mh-23(),
  image-side: "bottom",
  statements: (
    [Khi nấu, áp suất trong nồi kín tăng làm nhiệt độ sôi của nước cao hơn $100 thin degree"C"$ nên thức ăn nhanh chín.],
    [Van xả giữ cho áp suất trong nồi không vượt quá một giá trị giới hạn.],
    [Trước khi van mở, không khí trong nồi biến đổi đẳng áp.],
    [Van mở khi lực do chênh lệch áp suất tác dụng lên lỗ van bằng trọng lượng quả nặng.],
    [Muốn nồi làm việc ở áp suất cao hơn thì dùng quả nặng nhẹ hơn.],
    [Áp suất trong nồi làm van mở là $"2,0" dot 10^5 thin "Pa"$.],
    [Khi đun nồi rỗng đến $127 thin degree"C"$, áp suất trong nồi xấp xỉ $"1,33" dot 10^5 thin "Pa"$ và van chưa mở.],
    [Với nồi rỗng, van mở khi nhiệt độ đạt $327 thin degree"C"$.],
    [Khi áp suất trong nồi là $"2,0" dot 10^5 thin "Pa"$, lực tổng hợp do không khí trong và ngoài nồi tác dụng lên nắp là $"6,0" dot 10^3 thin "N"$.],
    [Sau khi van mở và giữ áp suất ở $"2,0" dot 10^5 thin "Pa"$, đun tiếp nồi rỗng từ $600 thin "K"$ lên $660 thin "K"$ thì khoảng $"9,1"\%$ lượng khí lúc van vừa mở đã thoát ra.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "S", "Đ", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Sai:* Nồi kín có thể tích không đổi nên trước khi van mở quá trình là *đẳng tích*. Muốn nồi hoạt động ở áp suất cao hơn thì phải dùng quả nặng *nặng hơn*.
    - *f) Đúng:* Van mở khi $(p - p_0) S_"lỗ" = m g arrow.r.double p = "1,0" dot 10^5 + frac("0,080" times 10, "8,0" dot 10^(-6)) = "2,0" dot 10^5 thin "Pa"$.
    - *g) Đúng; h) Đúng:* Đẳng tích: ở $127 thin degree"C"$ ($400 thin "K"$), $p = "1,0" dot 10^5 times frac(400, 300) approx "1,33" dot 10^5 thin "Pa"$, chưa mở van; van mở khi $p = 2 p_0$, tức $T = 600 thin "K" = 327 thin degree"C"$. (Khi nấu thật, áp suất tăng thêm còn do hơi nước bão hòa nên van mở ở khoảng $120 thin degree"C"$).
    - *i) Sai:* Lực tổng hợp lên nắp bằng $F = (p - p_0) S_"nắp" = ("2,0" - "1,0") dot 10^5 times "0,030" = "3,0" dot 10^3 thin "N"$.
    - *j) Đúng:* Sau khi van mở, $p$ và $V$ giữ nguyên nên $n T = "const"$; lượng khí còn lại bằng $frac(600, 660)$ nên phần thoát ra là $1 - frac(600, 660) = frac(1, 11) approx "9,1"\%$.
  ],
)

// Câu 24
#vp-question(
  [
    *Nút chai bật ra khi hơ nóng.* Một chai thủy tinh dung tích $"0,75" thin "L"$ được đậy bằng nút bấc tiết diện $"3,0" thin "cm"^2$. Không khí trong chai ở $27 thin degree"C"$, áp suất $p_0$. Lực ma sát nghỉ cực đại giữ nút là $12 thin "N"$; bỏ qua trọng lượng của nút. Người ta hơ nóng chai. Coi không khí là khí lưỡng nguyên tử.
  ],
  type: "tf",
  statements: (
    [Khi hơ nóng, thể tích khí không đổi còn áp suất khí tăng.],
    [Nội năng của khí trong chai tăng do khí nhận nhiệt.],
    [Nội năng của khí tăng là do thế năng tương tác giữa các phân tử khí tăng.],
    [Nút bật ra khi lực do chênh lệch áp suất trong và ngoài chai vượt quá lực ma sát nghỉ cực đại.],
    [Mật độ phân tử khí trong chai không đổi cho đến khi nút bật.],
    [Ở $87 thin degree"C"$, áp suất khí trong chai là $"1,2" dot 10^5 thin "Pa"$.],
    [Ở $87 thin degree"C"$, lực tổng hợp do không khí trong và ngoài chai tác dụng lên nút là $36 thin "N"$.],
    [Nút bật ra khi nhiệt độ khí đạt $147 thin degree"C"$.],
    [Từ $27 thin degree"C"$ đến lúc nút bật, khí trong chai đã nhận nhiệt lượng xấp xỉ $75 thin "J"$.],
    [Nếu đậy nút khi khí trong chai đang ở $87 thin degree"C"$ rồi để nguội về $27 thin degree"C"$ thì nút dễ rút ra hơn.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "S", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Khí lí tưởng bỏ qua thế năng tương tác phân tử; nội năng tăng là do *động năng* phân tử tăng.
    - *f) Đúng; g) Sai:* Đẳng tích ở $87 thin degree"C"$ ($360 thin "K"$): $p = "1,0" dot 10^5 times frac(360, 300) = "1,2" dot 10^5 thin "Pa"$. Lực tổng hợp của không khí hai phía lên nút là $(p - p_0) S = ("1,2" - "1,0") dot 10^5 times "3,0" dot 10^(-4) = 6 thin "N"$ ($36 thin "N"$ chỉ là lực của riêng khí bên trong).
    - *h) Đúng:* Nút bật khi $(p - p_0) S = 12 thin "N" arrow.r.double p = "1,0" dot 10^5 + frac(12, "3,0" dot 10^(-4)) = "1,4" dot 10^5 thin "Pa"$, suy ra $T = 300 times "1,4" = 420 thin "K" = 147 thin degree"C"$.
    - *i) Đúng:* $n = frac("1,0" dot 10^5 times "0,75" dot 10^(-3), "8,31" times 300) approx "0,030" thin "mol"$; nhiệt lượng nhận đẳng tích $Q = Delta U = frac(5, 2) n R Delta T = "2,5" times "0,030" times "8,31" times 120 approx 75 thin "J"$.
    - *j) Sai:* Đậy nút ở $87 thin degree"C"$ rồi để nguội về $27 thin degree"C"$, áp suất trong chai giảm còn $p_0 times frac(300, 360) approx "0,83" dot 10^5 thin "Pa"$, khí quyển ép nút vào chặt thêm khoảng $5 thin "N"$ nên khó rút ra hơn.
  ],
)

// Câu 25
#vp-question(
  [
    *Bóng đèn sợi đốt.* Một bóng đèn sợi đốt có thể tích $120 thin "cm"^3$ chứa khí argon ($M = 40 thin "g/mol"$, khí đơn nguyên tử). Khi đèn tắt, khí ở $27 thin degree"C"$ và áp suất $"0,60" dot 10^5 thin "Pa"$. Khi đèn sáng ổn định, nhiệt độ trung bình của khí trong bóng là $227 thin degree"C"$.
  ],
  type: "tf",
  statements: (
    [Khí trơ trong bóng hạn chế sự bay hơi của dây tóc và không phản ứng với dây tóc nóng.],
    [Khi đèn sáng, điện năng chuyển hóa thành quang năng và nhiệt năng.],
    [Khi đèn sáng, khí trong bóng biến đổi đẳng tích.],
    [Khi đèn sáng, mật độ phân tử khí trong bóng tăng.],
    [Người ta nạp khí ở áp suất thấp hơn áp suất khí quyển để khi đèn nóng lên áp suất trong bóng không vượt quá nhiều so với bên ngoài.],
    [Khi đèn sáng, áp suất khí trong bóng là $"1,0" dot 10^5 thin "Pa"$.],
    [Áp suất khí khi đèn sáng gấp $227/27 approx "8,4"$ lần khi đèn tắt.],
    [Khối lượng argon trong bóng xấp xỉ $"0,12" thin "g"$.],
    [Tốc độ căn quân phương của nguyên tử argon khi đèn sáng gấp $"1,67"$ lần khi đèn tắt.],
    [Nội năng của khí trong bóng khi đèn sáng lớn hơn khi đèn tắt xấp xỉ $"7,2" thin "J"$.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Đúng:* Bóng thủy tinh kín có thể tích và số phân tử không đổi nên mật độ phân tử không đổi.
    - *f) Đúng; g) Sai:* Áp suất tỉ lệ với nhiệt độ tuyệt đối: $p_2 = "0,60" dot 10^5 times frac(500, 300) = "1,0" dot 10^5 thin "Pa"$, tăng $frac(500, 300) approx "1,67"$ lần (không phải $227/27$).
    - *h) Đúng:* $n = frac("0,60" dot 10^5 times 120 dot 10^(-6), "8,31" times 300) approx "2,89" dot 10^(-3) thin "mol" arrow.r.double m = "2,89" dot 10^(-3) times 40 approx "0,12" thin "g"$.
    - *i) Sai:* Tốc độ căn quân phương tỉ lệ với $sqrt(T)$ nên chỉ tăng $sqrt(frac(500, 300)) approx "1,29"$ lần.
    - *j) Đúng:* Khí đơn nguyên tử: $Delta U = frac(3, 2) n R Delta T = "1,5" times "2,89" dot 10^(-3) times "8,31" times 200 approx "7,2" thin "J"$.
  ],
)

// Câu 26
#vp-question(
  [
    *Không khí thoát khỏi phòng.* Một căn phòng có kích thước $5 thin "m" times 4 thin "m" times 3 thin "m"$, không kín. Buổi sáng nhiệt độ trong phòng là $17 thin degree"C"$, buổi trưa là $37 thin degree"C"$; áp suất luôn bằng $"1,0" dot 10^5 thin "Pa"$.
  ],
  type: "tf",
  statements: (
    [Phòng không kín nên áp suất không khí trong phòng luôn bằng áp suất bên ngoài.],
    [Khi nóng lên, không khí trong phòng nở ra và một phần thoát ra ngoài.],
    [Có thể dùng hệ thức $p_1 / T_1 = p_2 / T_2$ cho không khí trong phòng giữa buổi sáng và buổi trưa.],
    [Khối lượng riêng của không khí trong phòng buổi trưa nhỏ hơn buổi sáng.],
    [Động năng tịnh tiến trung bình của mỗi phân tử không khí trong phòng buổi trưa lớn hơn buổi sáng.],
    [Buổi sáng, khối lượng không khí trong phòng xấp xỉ $72 thin "kg"$.],
    [Từ sáng đến trưa có khoảng $"4,7" thin "kg"$ không khí thoát ra khỏi phòng.],
    [Tỉ lệ khối lượng không khí thoát ra là $20/37 approx 54\%$.],
    [Tổng động năng tịnh tiến của tất cả phân tử không khí trong phòng buổi trưa lớn hơn buổi sáng.],
    [Tổng động năng tịnh tiến của các phân tử không khí trong phòng là $"9,0" dot 10^6 thin "J"$, cả buổi sáng lẫn buổi trưa.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "Đ", "S", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Vì phòng không kín nên lượng khí thay đổi ($n T = "const"$), không áp dụng được định luật đẳng tích $p_1/T_1 = p_2/T_2$.
    - *f) Đúng; g) Đúng; h) Sai:* Thể tích phòng $V = 60 thin "m"^3$. Từ $m = frac(p V M, R T)$:
      Buổi sáng ($290 thin "K"$): $m_1 = frac("1,0" dot 10^5 times 60 times "0,029", "8,31" times 290) approx "72,2" thin "kg"$.
      Buổi trưa ($310 thin "K"$): $m_2 = "72,2" times frac(290, 310) approx "67,5" thin "kg"$.
      Lượng khí thoát ra khoảng $"72,2" - "67,5" = "4,7" thin "kg"$, tỉ lệ $1 - frac(290, 310) approx "6,5"\%$ (không phải $54\%$).
    - *i) Sai; j) Đúng:* Tổng động năng tịnh tiến bằng $E_t = frac(3, 2) N k T = frac(3, 2) p V = "1,5" times "1,0" dot 10^5 times 60 = "9,0" dot 10^6 thin "J"$, không phụ thuộc nhiệt độ vì buổi trưa mỗi phân tử nhanh hơn nhưng số phân tử ít đi đúng tỉ lệ.
  ],
)

= Nhóm 6: Kĩ thuật và đo lường
#sbt-instructions[Xác định mỗi phát biểu a) đến j) là đúng hay sai.]

// Câu 27
#vp-question(
  [
    *Đúc áp lực thấp.* Trong phương pháp đúc áp lực thấp, một lò kín chứa nhôm lỏng (khối lượng riêng $"2,4" dot 10^3 thin "kg/m"^3$). Một ống thẳng đứng cắm vào nhôm lỏng và nối lên khuôn đặt phía trên lò; khuôn có lỗ thoát khí thông với khí quyển. Bơm khí nén vào khoảng trống phía trên mặt nhôm trong lò thì nhôm dâng theo ống vào khuôn. Mặt nhôm trong lò rất rộng nên coi mức nhôm trong lò không đổi. Khoảng trống chứa khí có thể tích $"0,20" thin "m"^3$, nhiệt độ $900 thin "K"$, ban đầu ở áp suất $p_0$.
  ],
  type: "tf",
  image: hinh-mh-27(),
  image-side: "bottom",
  statements: (
    [Khí nén ép lên mặt kim loại lỏng trong lò, đẩy kim loại dâng lên theo ống.],
    [Kim loại ngừng dâng khi áp suất khí trong lò bằng áp suất khí quyển cộng với áp suất của cột kim loại trong ống.],
    [Với cùng một áp suất khí, kim loại có khối lượng riêng càng lớn thì dâng lên càng cao.],
    [Tăng áp suất khí từ từ giúp kim loại điền đầy khuôn êm, ít cuốn theo bọt khí.],
    [Nếu khuôn không có lỗ thoát khí thì không khí trong khuôn bị nén lại và cản kim loại điền đầy khuôn.],
    [Để nhôm dâng lên $"0,50" thin "m"$ so với mặt nhôm trong lò, áp suất khí trong lò phải là $"1,12" dot 10^5 thin "Pa"$.],
    [Để nhôm lên đến đỉnh khuôn ở độ cao $"0,80" thin "m"$, áp suất khí trong lò phải là $"1,24" dot 10^5 thin "Pa"$.],
    [Với áp suất khí $"1,12" dot 10^5 thin "Pa"$, nếu chất lỏng trong lò là nước thì nước dâng lên $"1,2" thin "m"$.],
    [Để áp suất khí trong lò tăng từ $p_0$ lên giá trị cần cho nhôm lên đến đỉnh khuôn, phải bơm thêm vào lò khoảng $"0,51" thin "mol"$ khí.],
    [Lượng khí bơm thêm ở ý i, khi còn ở ngoài lò với nhiệt độ $300 thin "K"$ và áp suất $p_0$, có thể tích khoảng $38 thin "L"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "S", "Đ", "Đ", "S"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Cân bằng thủy tĩnh tại mặt nhôm trong lò: $p = p_0 + rho g h arrow.r.double h = frac(p - p_0, rho g)$, do đó cùng áp suất thì kim loại có khối lượng riêng lớn hơn sẽ dâng *thấp hơn*.
    - *f) Đúng:* Với $h = "0,50" thin "m"$: $p = "1,0" dot 10^5 + "2,4" dot 10^3 times 10 times "0,50" = "1,12" dot 10^5 thin "Pa"$.
    - *g) Sai:* Với $h = "0,80" thin "m"$: $p' = "1,0" dot 10^5 + "2,4" dot 10^3 times 10 times "0,80" = "1,192" dot 10^5 thin "Pa" eq.not "1,24" dot 10^5 thin "Pa"$.
    - *h) Đúng:* Nếu là nước ($rho_n = "1,0" dot 10^3 thin "kg/m"^3$): $h_n = frac("0,12" dot 10^5, 10^3 times 10) = "1,2" thin "m"$.
    - *i) Đúng; j) Sai:* Thể tích và nhiệt độ khoảng trống khí không đổi nên $Delta n = frac(Delta p V, R T) = frac("0,192" dot 10^5 times "0,20", "8,31" times 900) approx "0,51" thin "mol"$. Lượng khí này khi ở ngoài lò ($300 thin "K"$, $p_0$) chiếm thể tích $V_0 = frac(Delta n R T_0, p_0) approx "12,8" thin "L"$ (giá trị $38 thin "L"$ là nhầm nếu tính ở $900 thin "K"$).
  ],
)

// Câu 28
#vp-question(
  [
    *Pít-tông lửa.* Pít-tông lửa là một ống trụ kín đáy có pít-tông khít, ở đáy ống đặt một mẩu bùi nhùi. Ban đầu cột không khí trong ống dài $15 thin "cm"$, áp suất $p_0$, nhiệt độ $300 thin "K"$; tiết diện ống là $"1,0" thin "cm"^2$. Đập mạnh cho pít-tông đi xuống đến khi cột khí chỉ còn dài $"1,0" thin "cm"$. Coi quá trình nén là đoạn nhiệt với $gamma = "1,4"$.
  ],
  type: "tf",
  image: hinh-mh-28(),
  image-side: "bottom",
  statements: (
    [Vì nén rất nhanh nên khí không kịp truyền nhiệt ra ngoài.],
    [Nhiệt độ khí tăng là do khí nhận công, không phải do nhận nhiệt.],
    [Nếu nén thật chậm với cùng tỉ số nén thì khí cũng đạt nhiệt độ cao như vậy.],
    [Trong quá trình nén đoạn nhiệt, động năng trung bình của các phân tử khí tăng.],
    [Nguyên lí này giống kì nén của động cơ diesel, nơi nhiên liệu tự bốc cháy mà không cần bugi.],
    [Nếu nén đẳng nhiệt thì áp suất cuối là $15 p_0$.],
    [Khi nén đoạn nhiệt, áp suất cuối xấp xỉ $44 p_0$.],
    [Nhiệt độ khí cuối quá trình nén đoạn nhiệt là $300 times 15 = 4500 thin "K"$.],
    [Bùi nhùi tự bốc cháy ở khoảng $500 thin "K"$; chỉ cần nén cho thể tích giảm $2$ lần là đạt nhiệt độ này.],
    [Công cần thực hiện lên khí trong quá trình nén đoạn nhiệt xấp xỉ $"7,3" thin "J"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ", "Đ", "Đ", "Đ", "S", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Đúng; e) Đúng:* Nếu nén thật chậm (đẳng nhiệt), nhiệt kịp truyền ra ngoài nên nhiệt độ hầu như không đổi ở $300 thin "K"$.
    - *f) Đúng:* Nén đẳng nhiệt $15$ lần thì $p_2 = 15 p_0$.
    - *g) Đúng; h) Sai:* Nén đoạn nhiệt $15$ lần: $p_2 = 15^("1,4") p_0 approx 44 p_0$; nhiệt độ $T_2 = 300 times 15^("0,4") approx 886 thin "K"$ (không phải $4500 thin "K"$).
    - *i) Sai:* Để đạt $500 thin "K"$ cần tỉ số nén $frac(V_1, V_2) = (frac(500, 300))^("2,5") approx "3,6"$ lần; nếu nén $2$ lần chỉ đạt $300 times 2^("0,4") approx 396 thin "K"$.
    - *j) Đúng:* $p_1 V_1 = "1,0" dot 10^5 times 15 dot 10^(-6) = "1,5" thin "J"$, $p_2 V_2 = "44,31" dot 10^5 times "1,0" dot 10^(-6) = "4,43" thin "J"$. Công cần thực hiện: $A = frac(p_2 V_2 - p_1 V_1, gamma - 1) = frac("4,43" - "1,5", "0,4") approx "7,3" thin "J"$.
  ],
)

// Câu 29
#vp-question(
  [
    *Đo thể tích vật rắn bằng khí.* Một bình kín có thể tích $500 thin "cm"^3$ nối với một xi lanh có pít-tông. Ban đầu pít-tông ở vạch $100 thin "cm"^3$, khí trong bình và xi lanh có áp suất $p_0$. Đẩy chậm pít-tông về vạch $0$ rồi đọc áp kế. Với bình rỗng, áp kế chỉ $p_1$. Bỏ một vật rắn khối lượng $270 thin "g"$ vào bình rồi làm lại như trên, áp kế chỉ $"1,25" dot 10^5 thin "Pa"$.
  ],
  type: "tf",
  image: hinh-mh-29(),
  image-side: "bottom",
  statements: (
    [Phương pháp này dựa trên định luật Boyle: vật chiếm chỗ làm giảm thể tích dành cho khí.],
    [Phương pháp này dùng được cho vật xốp, vật thấm nước hoặc tan trong nước, là những vật khó đo bằng bình tràn.],
    [Phải đẩy pít-tông chậm để nhiệt độ khí không đổi.],
    [Với cùng độ dịch chuyển của pít-tông, bình có vật cho áp suất tăng ít hơn bình rỗng.],
    [Khi có vật, thể tích khí ban đầu bằng $600 thin "cm"^3$ trừ đi thể tích của vật.],
    [Với bình rỗng, áp kế chỉ $p_1 = "1,2" dot 10^5 thin "Pa"$.],
    [Thể tích của vật là $125 thin "cm"^3$.],
    [Khối lượng riêng của vật là $"2,7" thin "g/cm"^3$.],
    [Nếu áp kế có sai số $plus.minus "0,01" dot 10^5 thin "Pa"$ thì thể tích vật xác định được với sai số chỉ khoảng $plus.minus 1 thin "cm"^3$.],
    [Nếu đẩy pít-tông quá nhanh, khí nóng lên, áp suất đọc được cao hơn và thể tích vật tính ra lớn hơn giá trị thực.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S", "Đ", "Đ", "S", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Đúng; d) Sai; e) Đúng:* Khi có vật, thể tích khí nhỏ hơn nên cùng một độ giảm thể tích ($100 thin "cm"^3$), áp suất ở bình có vật tăng *nhiều hơn* bình rỗng.
    - *f) Đúng:* Với bình rỗng: $p_0 times 600 = p_1 times 500 arrow.r.double p_1 = "1,2" dot 10^5 thin "Pa"$.
    - *g) Sai; h) Đúng:* Khi có vật thể tích $V$: $p_0 (600 - V) = "1,25" p_0 (500 - V) arrow.r.double "0,25" (500 - V) = 100 arrow.r.double V = 100 thin "cm"^3$ (không phải $125 thin "cm"^3$). Khối lượng riêng của vật: $rho = frac(270, 100) = "2,7" thin "g/cm"^3$.
    - *i) Sai:* Nếu áp kế chỉ $"1,26" dot 10^5 thin "Pa"$ thì $V approx 115 thin "cm"^3$, nếu chỉ $"1,24" dot 10^5 thin "Pa"$ thì $V approx 83 thin "cm"^3$; sai số lên tới khoảng $plus.minus 16 thin "cm"^3$.
    - *j) Đúng:* Đẩy nhanh làm nhiệt độ tăng khiến $p_2$ đo được lớn hơn giá trị đẳng nhiệt, từ công thức đẳng nhiệt $V = 500 - frac(100 p_0, p_2 - p_0)$ suy ra thể tích vật tính được lớn hơn thực tế.
  ],
)

// Câu 30
#vp-question(
  [
    *Hai bình nối qua van chênh áp.* Hai bình A ($"4,0" thin "L"$) và B ($"2,0" thin "L"$) nối với nhau qua một van chênh áp. Van chỉ mở cho khí đi từ A sang B khi hiệu áp suất $p_A - p_B$ lớn hơn $"0,50" dot 10^5 thin "Pa"$, và đóng lại khi hiệu này bằng $"0,50" dot 10^5 thin "Pa"$. Ban đầu hai bình ở $300 thin "K"$, $p_A = "1,2" dot 10^5 thin "Pa"$, $p_B = "1,0" dot 10^5 thin "Pa"$. Nung nóng chậm bình A, còn bình B luôn được giữ ở $300 thin "K"$.
  ],
  type: "tf",
  image: hinh-mh-30(),
  image-side: "bottom",
  statements: (
    [Khi van còn đóng, khí trong bình A được nung nóng biến đổi đẳng tích.],
    [Tổng số mol khí trong hai bình không đổi trong suốt quá trình.],
    [Khi van mở, khí chảy từ bình B sang bình A.],
    [Sau khi van đã mở và bình A tiếp tục được nung, lượng khí trong mỗi bình vẫn không đổi.],
    [Trong khi van đang cho khí đi qua, hiệu áp suất giữa hai bình được giữ ở $"0,50" dot 10^5 thin "Pa"$.],
    [Van bắt đầu mở khi nhiệt độ bình A đạt $375 thin "K"$.],
    [Nếu van không mở thì ở $400 thin "K"$ áp suất trong bình A là $"1,6" dot 10^5 thin "Pa"$.],
    [Khi bình A ở $400 thin "K"$, áp suất trong bình B là $"1,06" dot 10^5 thin "Pa"$.],
    [Khi bình A ở $400 thin "K"$, áp suất trong bình A là $"1,60" dot 10^5 thin "Pa"$.],
    [Khi bình A ở $400 thin "K"$, khoảng $"2,5"\%$ lượng khí ban đầu của bình A đã chuyển sang bình B.],
  ),
  ans-tf: ("Đ", "Đ", "S", "S", "Đ", "Đ", "Đ", "Đ", "S", "Đ"),
  sol: [
    - *a) Đúng; b) Đúng; c) Sai; d) Sai; e) Đúng:* Khi van mở ($p_A - p_B > "0,50" dot 10^5 thin "Pa"$), khí tràn từ bình áp suất cao A sang bình B làm lượng khí mỗi bình thay đổi, duy trì hiệu áp suất $p_A - p_B = "0,50" dot 10^5 thin "Pa"$.
    - *f) Đúng:* Ban đầu $p_B = "1,0" dot 10^5 thin "Pa"$ không đổi; van bắt đầu mở khi $p_A = "1,5" dot 10^5 thin "Pa"$, ứng với $T_A = 300 times frac("1,5", "1,2") = 375 thin "K"$.
    - *g) Đúng:* Nếu van không mở thì ở $400 thin "K"$ áp suất bình A là $"1,2" dot 10^5 times frac(400, 300) = "1,6" dot 10^5 thin "Pa"$.
    - *h) Đúng; i) Sai:* Bảo toàn tổng số mol ở $T_A = 400 thin "K"$, $T_B = 300 thin "K"$:
      $p_A frac("4,0", 400) + p_B frac("2,0", 300) = ("1,2" times "4,0" + "1,0" times "2,0") dot 10^5 / 300 arrow.r.double 3 p_A + 2 p_B = "6,8" dot 10^5 thin "Pa"$.
      Thay $p_A = p_B + "0,50" dot 10^5 thin "Pa"$ được $5 p_B = "5,3" dot 10^5 arrow.r.double p_B = "1,06" dot 10^5 thin "Pa"$ và $p_A = "1,56" dot 10^5 thin "Pa"$ (không phải $"1,60" dot 10^5 thin "Pa"$).
    - *j) Đúng:* Bình B giữ nguyên thể tích và nhiệt độ nên phần mol tăng thêm ở B tương đương phần chuyển từ A sang B, tỉ lệ với lượng khí ban đầu của A là:
      $frac("0,06" times "2,0", "1,2" times "4,0") = "0,025" = "2,5"\%$.
  ],
)

#if co-loi-giai [
  #block(breakable: false)[
    #v(14pt)
    = Bảng đáp án tổng hợp (30 câu lớn — 300 lệnh hỏi)

    #align(center)[
      #text(size: 9.5pt)[
        #table(
          columns: (28pt, ..((15pt,) * 10), 8pt, 28pt, ..((15pt,) * 10)),
          align: center + horizon,
          inset: (x: 2pt, y: 4.5pt),
          stroke: 0.5pt + rgb("#cbd5e1"),
          fill: (col, row) => if row == 0 { rgb("#e0f2fe") } else if col == 11 { rgb("#f1f5f9") } else { none },
          [*Câu*], [*a*], [*b*], [*c*], [*d*], [*e*], [*f*], [*g*], [*h*], [*i*], [*j*], [],
          [*Câu*], [*a*], [*b*], [*c*], [*d*], [*e*], [*f*], [*g*], [*h*], [*i*], [*j*],

          [*1*],  [Đ], [S], [Đ], [Đ], [S], [Đ], [S], [Đ], [Đ], [S], [], [*16*], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [S], [Đ], [Đ],
          [*2*],  [Đ], [S], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [S], [], [*17*], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ],
          [*3*],  [Đ], [S], [Đ], [Đ], [Đ], [Đ], [Đ], [Đ], [S], [Đ], [], [*18*], [Đ], [Đ], [S], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ],
          [*4*],  [Đ], [Đ], [S], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [], [*19*], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ], [S],
          [*5*],  [Đ], [S], [Đ], [S], [S], [Đ], [Đ], [Đ], [Đ], [Đ], [], [*20*], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ],
          [*6*],  [Đ], [Đ], [Đ], [S], [S], [Đ], [Đ], [Đ], [S], [Đ], [], [*21*], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [S], [Đ], [Đ],
          [*7*],  [Đ], [Đ], [S], [Đ], [S], [Đ], [Đ], [Đ], [S], [Đ], [], [*22*], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [Đ], [S], [Đ], [S],
          [*8*],  [Đ], [Đ], [S], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ], [], [*23*], [Đ], [Đ], [S], [Đ], [S], [Đ], [Đ], [Đ], [S], [Đ],
          [*9*],  [Đ], [S], [Đ], [S], [Đ], [Đ], [Đ], [Đ], [Đ], [S], [], [*24*], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S],
          [*10*], [Đ], [Đ], [Đ], [S], [S], [Đ], [Đ], [S], [Đ], [S], [], [*25*], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [S], [Đ],
          [*11*], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [Đ], [S], [Đ], [S], [], [*26*], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [Đ], [S], [S], [Đ],
          [*12*], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [S], [Đ], [], [*27*], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S],
          [*13*], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [S], [], [*28*], [Đ], [Đ], [S], [Đ], [Đ], [Đ], [Đ], [S], [S], [Đ],
          [*14*], [Đ], [S], [Đ], [S], [Đ], [Đ], [Đ], [Đ], [Đ], [S], [], [*29*], [Đ], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [S], [Đ],
          [*15*], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [Đ], [S], [Đ], [], [*30*], [Đ], [Đ], [S], [S], [Đ], [Đ], [Đ], [Đ], [S], [Đ],
        )
      ]
    ]
  ]
]
