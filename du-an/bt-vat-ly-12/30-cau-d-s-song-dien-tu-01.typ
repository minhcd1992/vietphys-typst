#import "../../vietphys.typ": *
#import "hinh-ve-song-dien-tu.typ": *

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
  chapter-label: "CHƯƠNG III",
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

#sbt-bai(
  num: "3",
  title: "Chuyên đề Sóng điện từ",
  subtitle: "Trắc nghiệm Đúng / Sai (30 câu — 120 lệnh hỏi)",
)

= Chủ đề 1. Bản chất điện từ trường Maxwell và cơ chế tạo sóng
#sbt-instructions[Xác định mỗi phát biểu a), b), c), d) là đúng hay sai.]

// Câu 1
#vp-question(
  [
    Thuyết điện từ trường của Maxwell mô tả mối quan hệ mật thiết và sự chuyển hóa lẫn nhau giữa điện trường và từ trường biến thiên.
  ],
  type: "tf",
  statements: (
    [Điện trường tĩnh do các điện tích đứng yên sinh ra là một trường xoáy có các đường sức điện là những đường cong khép kín.],
    [Khi một từ trường biến thiên theo thời gian tại một vùng không gian, nó sẽ làm xuất hiện một điện trường xoáy bao quanh các đường sức từ đó.],
    [Khi một điện trường biến thiên theo thời gian tại một vùng không gian, nó sẽ làm xuất hiện một từ trường xoáy có các đường sức từ khép kín bao quanh các đường sức điện.],
    [Điện trường và từ trường là hai mặt thể hiện độc lập, không thể chuyển hóa qua lại trong cùng một thể thống nhất là điện từ trường.],
  ),
  ans-tf: ("S", "Đ", "Đ", "S"),
  sol: [
    - a) *Sai:* Đường sức của điện trường tĩnh xuất phát từ điện tích dương và kết thúc ở điện tích âm (hoặc ở vô cực), không phải đường cong khép kín nên điện trường tĩnh không phải trường xoáy.
    - b) *Đúng:* Luận điểm thứ nhất của Maxwell: từ trường biến thiên sinh ra điện trường xoáy.
    - c) *Đúng:* Luận điểm thứ hai của Maxwell: điện trường biến thiên sinh ra từ trường xoáy.
    - d) *Sai:* Điện trường và từ trường là hai thành phần gắn bó mật thiết, chuyển hóa lẫn nhau của một trường thống nhất gọi là điện từ trường.
  ],
)

// Câu 2
#vp-question(
  [
    Xét sự hình thành và lan truyền của sóng điện từ từ một điện tích dao động điều hòa.
  ],
  type: "tf",
  statements: (
    [Một điện tích chuyển động thẳng đều với vận tốc không đổi luôn bức xạ sóng điện từ truyền ra không gian xung quanh.],
    [Một điện tích dao động điều hòa với tần số $f$ sẽ sinh ra trong không gian xung quanh một điện từ trường lan truyền dưới dạng sóng điện từ có cùng tần số $f$.],
    [Quá trình lan truyền của sóng điện từ là quá trình lan truyền của pha dao động và năng lượng điện từ trường trong không gian.],
    [Sóng điện từ có thể lan truyền được trong các môi trường rắn, lỏng, khí và lan truyền được trong cả môi trường chân không tuyệt đối.],
  ),
  ans-tf: ("S", "Đ", "Đ", "Đ"),
  sol: [
    - a) *Sai:* Điện tích chuyển động thẳng đều chỉ sinh ra điện trường và từ trường không đổi (trong hệ quy chiếu gắn với điện tích chỉ có điện trường tĩnh), không bức xạ sóng điện từ. Điện tích phải chuyển động có gia tốc (ví dụ dao động điều hòa) mới bức xạ sóng điện từ.
    - b) *Đúng:* Tần số của sóng điện từ bằng tần số dao động của điện tích nguồn.
    - c) *Đúng:* Bản chất của quá trình truyền sóng là sự lan truyền pha dao động và năng lượng.
    - d) *Đúng:* Khác với sóng cơ, sóng điện từ truyền được cả trong chân không.
  ],
)

// Câu 3
#vp-question(
  [
    Xét điểm khác biệt căn bản giữa sóng điện từ và sóng cơ (sóng âm, sóng trên mặt nước).
  ],
  type: "tf",
  statements: (
    [Sóng cơ cần môi trường vật chất đàn hồi để lan truyền, còn sóng điện từ không cần môi trường vật chất.],
    [Tốc độ lan truyền của sóng cơ thường tăng dần từ chất khí sang chất lỏng và chất rắn; ngược lại, tốc độ sóng điện từ lớn nhất trong chân không và giảm đi khi truyền vào các môi trường điện môi.],
    [Sóng cơ có thể là sóng ngang hoặc sóng dọc; sóng điện từ trong mọi môi trường đồng tính và đẳng hướng luôn là sóng ngang.],
    [Sóng cơ mang năng lượng tỉ lệ với bình phương biên độ, còn sóng điện từ không mang theo năng lượng trong quá trình lan truyền.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Sóng cơ là dao động cơ lan truyền nhờ liên kết đàn hồi giữa các phần tử môi trường; sóng điện từ là sự lan truyền của điện từ trường nên không cần môi trường vật chất.
    - b) *Đúng:* Với sóng cơ: $v_"rắn" > v_"lỏng" > v_"khí"$. Với sóng điện từ: $v = frac(c, n)$, mà chiết suất của môi trường điện môi $n > 1$ nên tốc độ lớn nhất trong chân không ($v = c$) và giảm khi đi vào điện môi.
    - c) *Đúng:* Trong sóng điện từ, $arrow(E)$ và $arrow(B)$ luôn vuông góc với phương truyền sóng nên sóng điện từ là sóng ngang.
    - d) *Sai:* Sóng điện từ mang năng lượng (cường độ sóng tỉ lệ với $E_0^2$; theo quan điểm lượng tử, mỗi photon mang năng lượng $epsilon = h f$).
  ],
)

// Câu 4
#vp-question(
  [
    Một anten thẳng của đài phát thanh được cấp một dòng điện xoay chiều có cường độ biến thiên điều hòa theo thời gian.
  ],
  type: "tf",
  statements: (
    [Điện trường xoáy và từ trường xoáy được hình thành cục bộ tại anten rồi cùng lan truyền ra xa tạo thành sóng vô tuyến.],
    [Nếu tăng tần số dao động của dòng điện cấp vào anten thì bước sóng của sóng điện từ phát ra trong không khí sẽ tăng lên tỉ lệ thuận.],
    [Càng xa anten, biên độ cường độ điện trường và cảm ứng từ của sóng điện từ càng giảm do năng lượng sóng bị phân tán trên diện tích mặt cầu ngày càng lớn.],
    [Sóng vô tuyến do anten phát ra có thể truyền đi vô hạn trong môi trường điện môi mà hoàn toàn không bị hấp thụ.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S"),
  sol: [
    - a) *Đúng:* Dòng điện biến thiên trong anten tạo ra điện từ trường biến thiên; điện trường và từ trường xoáy kích thích lẫn nhau và lan truyền ra xa.
    - b) *Sai:* $lambda = frac(c, f)$ nên khi $f$ tăng thì bước sóng $lambda$ giảm (tỉ lệ nghịch).
    - c) *Đúng:* Năng lượng sóng phân bố trên mặt cầu có diện tích $S = 4 pi R^2$; khoảng cách $R$ tăng thì cường độ sóng và biên độ $E_0$, $B_0$ giảm.
    - d) *Sai:* Mọi môi trường điện môi thực tế đều hấp thụ một phần năng lượng sóng điện từ, làm sóng suy giảm theo khoảng cách.
  ],
)

// Câu 5
#vp-question(
  [
    Xét khái niệm dòng điện dịch do Maxwell đề xuất khi phân tích mạch điện xoay chiều chứa tụ điện (hình bên).
  ],
  type: "tf",
  image: hinh-sdt-05(),
  image-side: "right",
  image-ratio: 0.38,
  statements: (
    [Giữa hai bản của tụ điện phẳng trong quá trình nạp, xả điện không có dòng chuyển dời có hướng của các hạt mang điện tự do.],
    [Sự biến thiên của điện trường giữa hai bản tụ điện sinh ra một từ trường xoáy giống như một dòng điện chạy qua, gọi là dòng điện dịch.],
    [Dòng điện dịch chỉ sinh ra tác dụng từ và không bao giờ xuất hiện ở ngoài vùng không gian giữa hai bản tụ.],
    [Nhờ có dòng điện dịch mà mạch điện xoay chiều chứa tụ điện được coi là khép kín về mặt từ trường.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [
    - a) *Đúng:* Giữa hai bản tụ là chất điện môi (hoặc chân không), không có hạt mang điện tự do chuyển động qua.
    - b) *Đúng:* Theo Maxwell, điện trường biến thiên giữa hai bản tụ sinh ra từ trường giống như một dòng điện, gọi là dòng điện dịch: $i_d = epsilon_0 frac(d Phi_E, d t)$.
    - c) *Sai:* Ở bất kỳ nơi nào có điện trường biến thiên đều có dòng điện dịch, không chỉ riêng vùng giữa hai bản tụ.
    - d) *Đúng:* Dòng điện dẫn trong dây nối và dòng điện dịch giữa hai bản tụ nối tiếp nhau tạo thành dòng điện khép kín.
  ],
)

// Câu 6
#vp-question(
  [
    Xét các phát biểu so sánh về bản chất của các loại bức xạ trong thang sóng điện từ.
  ],
  type: "tf",
  statements: (
    [Tia hồng ngoại, ánh sáng nhìn thấy, tia X và tia gamma đều có cùng bản chất là sóng điện từ.],
    [Tia phóng xạ alpha ($alpha$) và tia phóng xạ beta ($beta$) cũng là sóng điện từ nhưng có bước sóng cực ngắn.],
    [Điểm khác nhau căn bản giữa sóng vô tuyến và tia X chỉ là tần số và bước sóng của chúng.],
    [Tất cả các sóng điện từ khi truyền trong chân không đều có cùng tốc độ $c approx 3 dot 10^8 thin "m/s"$.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Chúng cùng bản chất sóng điện từ, chỉ khác nhau về tần số (bước sóng).
    - b) *Sai:* Tia $alpha$ là dòng hạt nhân $attach("He", tl: 4, bl: 2)$, tia $beta$ là dòng electron hoặc positron, tức là các dòng hạt mang điện, không phải sóng điện từ.
    - c) *Đúng:* Sóng vô tuyến và tia X đều là sóng điện từ, chỉ khác nhau về tần số và bước sóng.
    - d) *Đúng:* Mọi sóng điện từ trong chân không đều truyền với tốc độ $c approx 3 dot 10^8 thin "m/s"$.
  ],
)

= Chủ đề 2. Đặc tính hình học, quan hệ phương và pha của $arrow(E)$, $arrow(B)$, $arrow(v)$
#sbt-instructions[Xác định mỗi phát biểu a), b), c), d) là đúng hay sai.]

// Câu 7
#vp-question(
  [
    Xét quan hệ về phương dao động và pha dao động giữa vectơ cường độ điện trường $arrow(E)$ và vectơ cảm ứng từ $arrow(B)$ tại một điểm có sóng điện từ truyền qua.
  ],
  type: "tf",
  statements: (
    [Tại mỗi điểm trên phương truyền sóng, vectơ $arrow(E)$ và vectơ $arrow(B)$ luôn có phương vuông góc với nhau và vuông góc với phương truyền sóng $arrow(v)$.],
    [Tại mỗi điểm trên phương truyền sóng, cường độ điện trường $arrow(E)$ và cảm ứng từ $arrow(B)$ luôn biến thiên điều hòa lệch pha nhau một góc $frac(pi, 2)$ (vuông pha nhau).],
    [Khi độ lớn cường độ điện trường đạt giá trị cực đại $E_0$ tại một điểm thì tại điểm đó độ lớn cảm ứng từ cũng đạt giá trị cực đại $B_0$.],
    [Khi cường độ điện trường tại một điểm triệt tiêu ($E = 0$) thì cảm ứng từ tại điểm đó cũng triệt tiêu ($B = 0$).],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* $arrow(E) perp arrow(B)$, $arrow(E) perp arrow(v)$ và $arrow(B) perp arrow(v)$.
    - b) *Sai (bẫy kinh điển):* Tại một điểm, $arrow(E)$ và $arrow(B)$ dao động *cùng pha* (đạt cực đại cùng lúc, bằng $0$ cùng lúc). Học sinh hay nhầm "vuông phương" thành "vuông pha".
    - c) *Đúng:* Cùng pha nên $E = E_0 arrow.l.r.double B = B_0$.
    - d) *Đúng:* Cùng pha nên $E = 0 arrow.l.r.double B = 0$.
  ],
)

// Câu 8
#vp-question(
  [
    Xét quy tắc xác định chiều tương hỗ của bộ ba vectơ $(arrow(E), arrow(B), arrow(v))$ trong sóng điện từ.
  ],
  type: "tf",
  statements: (
    [Ba vectơ $(arrow(E), arrow(B), arrow(v))$ lập thành một tam diện thuận theo chiều: quay đinh ốc từ $arrow(E)$ sang $arrow(B)$ thì chiều tiến của đinh ốc chỉ chiều của $arrow(v)$.],
    [Đặt bàn tay phải sao cho chiều từ cổ tay đến các ngón tay chỉ chiều của $arrow(E)$, ngón cái choãi ra $90^degree$ chỉ chiều của $arrow(B)$ thì mặt phẳng lòng bàn tay chỉ chiều của $arrow(v)$.],
    [Vectơ tích có hướng $arrow(E) times arrow(B)$ luôn cùng hướng với vectơ vận tốc truyền sóng $arrow(v)$.],
    [Nếu tại một thời điểm, vectơ $arrow(E)$ đổi chiều ngược lại thì vectơ $arrow(B)$ cũng phải đổi chiều ngược lại để chiều truyền sóng $arrow(v)$ không bị đảo hướng.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Đây là định nghĩa tam diện thuận $(arrow(E), arrow(B), arrow(v))$.
    - b) *Sai:* Ngón cái phải chỉ chiều $arrow(v)$: khum các ngón tay phải theo chiều quay từ $arrow(E)$ sang $arrow(B)$ thì ngón cái choãi ra chỉ chiều $arrow(v)$.
    - c) *Đúng:* Vectơ Poynting $arrow(S) = frac(1, mu_0) (arrow(E) times arrow(B))$ chỉ chiều truyền năng lượng, cùng hướng với $arrow(v)$.
    - d) *Đúng:* Nếu chỉ một vectơ đổi chiều thì $arrow(E) times arrow(B)$ đổi chiều, tức $arrow(v)$ bị đảo; muốn giữ nguyên chiều $arrow(v)$ thì cả $arrow(E)$ và $arrow(B)$ phải cùng đổi chiều.
  ],
)

// Câu 9
#vp-question(
  [
    Một sóng điện từ truyền theo phương thẳng đứng hướng từ dưới lên trên qua một điểm $M$ trên mặt đất (hình bên).
  ],
  type: "tf",
  image: hinh-sdt-09(),
  image-side: "right",
  image-ratio: 0.45,
  statements: (
    [Phương dao động của vectơ cường độ điện trường $arrow(E)$ và vectơ cảm ứng từ $arrow(B)$ tại điểm $M$ đều nằm trong mặt phẳng nằm ngang.],
    [Tại thời điểm $t$, nếu vectơ cảm ứng từ $arrow(B)$ có hướng về phía Bắc thì vectơ cường độ điện trường $arrow(E)$ có hướng về phía Tây.],
    [Tại thời điểm $t$, nếu vectơ cường độ điện trường $arrow(E)$ có hướng về phía Đông thì vectơ cảm ứng từ $arrow(B)$ có hướng về phía Bắc.],
    [Nếu sóng điện từ truyền ngược lại từ trên xuống dưới, khi $arrow(B)$ hướng về phía Bắc thì $arrow(E)$ sẽ hướng về phía Đông.],
  ),
  ans-tf: ("Đ", "S", "Đ", "S"),
  sol: [
    Chọn hệ trục thuận: $O x$ hướng Đông, $O y$ hướng Bắc, $O z$ hướng lên trên (Đông $times$ Bắc $=$ Lên). Điều kiện: $arrow(E) times arrow(B)$ cùng hướng $arrow(v)$.
    - a) *Đúng:* $arrow(v)$ thẳng đứng nên $arrow(E)$ và $arrow(B)$ (vuông góc với $arrow(v)$) phải nằm trong mặt phẳng ngang.
    - b) *Sai (bẫy xác định hướng):* $arrow(B)$ hướng Bắc, $arrow(v)$ hướng lên $arrow.r.double arrow(E)$ hướng Đông (Đông $times$ Bắc $=$ Lên), không phải Tây.
    - c) *Đúng:* $arrow(E)$ hướng Đông, $arrow(B)$ hướng Bắc cho $arrow(E) times arrow(B)$ hướng lên, đúng chiều $arrow(v)$.
    - d) *Sai:* Khi $arrow(v)$ hướng xuống, $arrow(E) times arrow(B)$ phải hướng xuống. Với $arrow(B)$ hướng Bắc thì $arrow(E)$ phải hướng Tây (Tây $times$ Bắc $=$ Xuống). Nếu $arrow(E)$ hướng Đông thì sóng lại truyền lên trên.
  ],
)

// Câu 10
#vp-question(
  [
    Súng bắn tốc độ của Cảnh sát giao thông phát ra một chùm sóng điện từ truyền theo phương ngang từ hướng Tây sang hướng Đông (hình bên).
  ],
  type: "tf",
  image: hinh-sdt-10(),
  image-side: "right",
  image-ratio: 0.6,
  statements: (
    [Sóng phát ra từ súng bắn tốc độ thuộc dải sóng vi ba (microwave).],
    [Tại một điểm $P$ trên đường truyền sóng, nếu vectơ cường độ điện trường $arrow(E)$ hướng thẳng đứng từ trên xuống dưới thì vectơ cảm ứng từ $arrow(B)$ có hướng từ Bắc sang Nam.],
    [Nếu tại điểm $P$, vectơ $arrow(B)$ có hướng từ Nam sang Bắc thì vectơ $arrow(E)$ có hướng thẳng đứng từ dưới lên trên.],
    [Tỉ số độ lớn tức thời giữa cường độ điện trường và cảm ứng từ tại một điểm luôn thỏa mãn $frac(E(t), B(t)) = c$ (với $c$ là tốc độ truyền sóng).],
  ),
  ans-tf: ("Đ", "S", "S", "Đ"),
  sol: [
    Chọn hệ trục thuận: $O x$ hướng Đông, $O y$ hướng Bắc, $O z$ hướng lên trên. Sóng truyền theo $+O x$ nên $arrow(E) times arrow(B)$ phải hướng Đông.
    - a) *Đúng:* Súng radar đo tốc độ dùng sóng vi ba (tần số cỡ GHz).
    - b) *Sai:* $arrow(E)$ hướng xuống ($-O z$), $arrow(B)$ hướng Nam ($-O y$): $(-hat(z)) times (-hat(y)) = hat(z) times hat(y) = -hat(x)$, tức sóng truyền về phía Tây. Để sóng truyền về phía Đông thì $arrow(B)$ phải hướng từ Nam sang Bắc.
    - c) *Sai:* $arrow(B)$ hướng Bắc ($+O y$) thì $arrow(E)$ phải hướng xuống ($-O z$) vì $(-hat(z)) times hat(y) = hat(x)$ (hướng Đông). Nếu $arrow(E)$ hướng lên thì sóng truyền về phía Tây.
    - d) *Đúng:* Trong sóng điện từ phẳng, $arrow(E)$ và $arrow(B)$ cùng pha và $E = c B$ tại mọi thời điểm.
  ],
)

// Câu 11
#vp-question(
  [
    Một sóng điện từ có bước sóng $lambda$ truyền qua hai điểm $M$ và $N$ cách nhau một khoảng $d$ trên cùng một phương truyền sóng, sóng truyền từ $M$ đến $N$ (hình bên).
  ],
  type: "tf",
  image: hinh-sdt-11(),
  image-side: "right",
  image-ratio: 0.4,
  statements: (
    [Dao động của điện từ trường tại điểm $N$ trễ pha hơn dao động tại điểm $M$ một lượng $Delta phi = frac(2 pi d, lambda)$.],
    [Nếu khoảng cách $d = lambda$ thì tại cùng một thời điểm, vectơ cường độ điện trường tại $M$ và tại $N$ luôn cùng phương, cùng chiều và cùng độ lớn.],
    [Nếu khoảng cách $d = frac(lambda, 2)$ thì tại cùng một thời điểm, cường độ điện trường tại $M$ và tại $N$ luôn có giá trị đối nhau.],
    [Dù $M$ và $N$ cách nhau bất kỳ khoảng cách nào, tại mỗi điểm $M$ hoặc $N$, dao động của $arrow(E)$ và $arrow(B)$ tại chính điểm đó vẫn luôn đồng pha.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Độ lệch pha giữa hai điểm trên phương truyền sóng: $Delta phi = frac(2 pi d, lambda)$; điểm ở xa nguồn hơn trễ pha hơn.
    - b) *Đúng:* $d = lambda arrow.r.double Delta phi = 2 pi$: hai điểm dao động cùng pha nên tại cùng thời điểm, vectơ $arrow(E)$ tại hai điểm giống hệt nhau.
    - c) *Đúng:* $d = frac(lambda, 2) arrow.r.double Delta phi = pi$: hai điểm dao động ngược pha nên $E_N = -E_M$.
    - d) *Đúng:* Quan hệ pha giữa $arrow(E)$ và $arrow(B)$ tại cùng một điểm luôn là cùng pha, không phụ thuộc vị trí.
  ],
)

// Câu 12
#vp-question(
  [
    Hình bên là đồ thị biểu diễn cường độ điện trường $E(x)$ và cảm ứng từ $B(x)$ theo tọa độ $x$ dọc theo phương truyền sóng tại một thời điểm $t$ xác định.
  ],
  type: "tf",
  image: hinh-sdt-12(),
  image-side: "right",
  image-ratio: 0.58,
  statements: (
    [Khoảng cách giữa hai điểm gần nhau nhất trên phương truyền sóng có điện trường dao động cùng pha là một bước sóng $lambda$.],
    [Tại thời điểm $t$, ở những điểm có điện trường cực đại thì từ trường tại đó cũng có độ lớn cực đại.],
    [Ở những điểm có điện trường bằng $0$ thì từ trường tại đó đạt giá trị cực đại do sự bảo toàn năng lượng điện từ.],
    [Năng lượng điện trường và năng lượng từ trường trong một đơn vị thể tích của sóng điện từ biến thiên tuần hoàn theo không gian và thời gian.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [
    - a) *Đúng:* Đây là định nghĩa bước sóng $lambda$.
    - b) *Đúng:* Do $arrow(E)$ và $arrow(B)$ cùng pha nên $E$ cực đại ở đâu thì $B$ cũng cực đại ở đó (đồ thị: đỉnh của hai đường sin trùng vị trí $x$).
    - c) *Sai:* Vì cùng pha nên khi $E = 0$ thì $B = 0$. Không có chuyện đại lượng này cực đại khi đại lượng kia bằng $0$ (đó là đặc điểm của mạch dao động $L C$, không phải sóng điện từ lan truyền).
    - d) *Đúng:* $u_E prop E^2$ và $u_B prop B^2$ đều biến thiên tuần hoàn theo $x$ và $t$.
  ],
)

= Chủ đề 3. Các hiện tượng sóng: truyền trong môi trường, phản xạ, giao thoa
#sbt-instructions[Xác định mỗi phát biểu a), b), c), d) là đúng hay sai.]

// Câu 13
#vp-question(
  [
    Một sóng điện từ có tần số $f = 600 thin "MHz"$ truyền từ không khí (coi $n_1 approx 1$) vào một khối thủy tinh có chiết suất $n_2 = "1,5"$. Cho $c = 3 dot 10^8 thin "m/s"$.
  ],
  type: "tf",
  statements: (
    [Tần số của sóng điện từ khi truyền vào trong thủy tinh giảm đi $"1,5"$ lần.],
    [Tốc độ truyền sóng điện từ trong thủy tinh bằng $v = "2,0" dot 10^8 thin "m/s"$.],
    [Bước sóng của sóng điện từ trong không khí là $lambda_1 = "0,5" thin "m"$.],
    [Bước sóng của sóng điện từ trong khối thủy tinh là $lambda_2 approx "0,333" thin "m"$ (giảm đi $"1,5"$ lần so với trong không khí).],
  ),
  ans-tf: ("S", "Đ", "Đ", "Đ"),
  sol: [
    - a) *Sai:* Tần số sóng do nguồn quyết định, không thay đổi khi sóng truyền qua các môi trường khác nhau.
    - b) *Đúng:* $v = frac(c, n_2) = frac(3 dot 10^8, "1,5") = "2,0" dot 10^8 thin "m/s"$.
    - c) *Đúng:* $lambda_1 = frac(c, f) = frac(3 dot 10^8, 600 dot 10^6) = "0,5" thin "m"$.
    - d) *Đúng:* $lambda_2 = frac(v, f) = frac(lambda_1, n_2) = frac("0,5", "1,5") approx "0,333" thin "m"$.
  ],
)

// Câu 14
#vp-question(
  [
    Xét hiện tượng phản xạ của sóng điện từ khi truyền tới vuông góc với một tấm kim loại phẳng lớn, coi là vật dẫn điện lí tưởng (hình bên).
  ],
  type: "tf",
  image: hinh-sdt-14(),
  image-side: "right",
  image-ratio: 0.38,
  statements: (
    [Tần số và bước sóng của sóng điện từ phản xạ luôn bằng tần số và bước sóng của sóng tới.],
    [Tại điểm phản xạ trên bề mặt kim loại, vectơ cường độ điện trường của sóng phản xạ ngược pha với sóng tới ($Delta phi_E = pi$).],
    [Tại bề mặt kim loại, vectơ cảm ứng từ của sóng phản xạ cùng pha với sóng tới ($Delta phi_B = 0$).],
    [Sự giao thoa giữa sóng tới và sóng phản xạ tạo nên hệ sóng dừng điện từ; tại bề mặt kim loại hình thành một nút của điện trường và một bụng của từ trường.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Sóng phản xạ truyền trong cùng môi trường với sóng tới nên giữ nguyên tần số, tốc độ và bước sóng.
    - b) *Đúng:* Tại bề mặt vật dẫn lí tưởng, điện trường tổng hợp (thành phần song song với bề mặt) bằng $0$ $arrow.r.double arrow(E)_"px" = -arrow(E)_"tới"$ tại mặt phản xạ, tức ngược pha.
    - c) *Đúng:* Sóng phản xạ có $arrow(v)$ đổi chiều và $arrow(E)$ đổi chiều; để $(arrow(E), arrow(B), arrow(v))$ vẫn là tam diện thuận thì $arrow(B)_"px"$ phải giữ nguyên chiều, tức cùng pha với $arrow(B)_"tới"$.
    - d) *Đúng:* $E$ tổng hợp tại mặt kim loại luôn bằng $0$ (nút), còn $B$ tổng hợp tại đó bằng $2 B_0$ (bụng).
  ],
)

// Câu 15
#vp-question(
  [
    Lò vi sóng sử dụng sóng điện từ có tần số $f = "2,45" thin "GHz"$ tạo ra hệ sóng dừng trong khoang lò. Cho $c = 3 dot 10^8 thin "m/s"$.
  ],
  type: "tf",
  statements: (
    [Tốc độ truyền của sóng vi ba trong khoang lò (chứa không khí) là $c approx 3 dot 10^8 thin "m/s"$.],
    [Bước sóng của sóng điện từ sử dụng trong lò vi sóng xấp xỉ bằng $"12,24" thin "cm"$.],
    [Khoảng cách giữa hai điểm nóng nhất liên tiếp (hai bụng sóng điện trường) trong khoang lò bằng một bước sóng $lambda approx "12,24" thin "cm"$.],
    [Đĩa thức ăn trong lò vi sóng phải quay tròn liên tục nhằm giúp thức ăn đi qua các vùng bụng và nút sóng, giúp thức ăn nóng đều.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [
    - a) *Đúng:* Sóng vi ba là sóng điện từ, truyền trong không khí với tốc độ xấp xỉ $c$.
    - b) *Đúng:* $lambda = frac(c, f) = frac(3 dot 10^8, "2,45" dot 10^9) approx "0,1224" thin "m" = "12,24" thin "cm"$.
    - c) *Sai (bẫy khoảng cách bụng sóng):* Khoảng cách giữa hai bụng sóng liên tiếp bằng $frac(lambda, 2) approx "6,12" thin "cm"$, không phải một bước sóng.
    - d) *Đúng:* Đĩa quay giúp mỗi phần thức ăn lần lượt đi qua các vị trí bụng và nút, tránh chỗ quá nóng (bụng) và chỗ còn nguội (nút).
  ],
)

// Câu 16
#vp-question(
  [
    Xét hiện tượng giao thoa của hai nguồn sóng điện từ kết hợp.
  ],
  type: "tf",
  statements: (
    [Hai anten phát sóng điện từ có cùng tần số và hiệu số pha không đổi theo thời gian là hai nguồn sóng kết hợp.],
    [Tại những điểm cực đại giao thoa, cường độ điện trường tổng hợp có biên độ bằng tổng biên độ của hai sóng thành phần (khi hai sóng có cùng phương dao động của $arrow(E)$).],
    [Hiện tượng giao thoa là bằng chứng thực nghiệm khẳng định sóng điện từ có tính chất sóng.],
    [Tại các điểm cực tiểu giao thoa, năng lượng điện từ trường bị triệt tiêu hoàn toàn và chuyển hóa vĩnh viễn thành nhiệt năng.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Đây là điều kiện của hai nguồn kết hợp.
    - b) *Đúng:* Tại cực đại giao thoa, hai dao động cùng pha nên $E_(0, max) = E_(01) + E_(02)$.
    - c) *Đúng:* Giao thoa (và nhiễu xạ) là bằng chứng thực nghiệm về tính chất sóng.
    - d) *Sai:* Năng lượng không bị mất đi mà được phân bố lại trong không gian: giảm ở các cực tiểu và tập trung ở các cực đại.
  ],
)

// Câu 17
#vp-question(
  [
    Xét hiện tượng phân cực của sóng điện từ.
  ],
  type: "tf",
  statements: (
    [Ánh sáng tự nhiên phát ra từ ngọn nến hoặc Mặt Trời là sóng điện từ không phân cực (vectơ $arrow(E)$ dao động đều đặn theo mọi phương vuông góc với phương truyền).],
    [Anten phát thanh đặt thẳng đứng sẽ phát ra sóng điện từ có vectơ cường độ điện trường $arrow(E)$ phân cực theo phương thẳng đứng.],
    [Để thu được tín hiệu sóng phân cực thẳng đứng tốt nhất, anten thu sóng (dây thu) phải được đặt nằm ngang.],
    [Kính râm phân cực giúp giảm chói mắt nhờ khả năng ngăn chặn ánh sáng phân cực ngang phản xạ từ mặt đường hoặc mặt nước.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [
    - a) *Đúng:* Đây là khái niệm ánh sáng tự nhiên (không phân cực).
    - b) *Đúng:* Electron dao động dọc theo anten thẳng đứng nên $arrow(E)$ của sóng phát ra dao động theo phương thẳng đứng.
    - c) *Sai:* Điện trường làm electron trong dây thu dao động dọc theo dây; muốn thu tốt nhất thì dây thu phải song song với $arrow(E)$, tức là đặt thẳng đứng. Đặt nằm ngang thì gần như không thu được tín hiệu.
    - d) *Đúng:* Ánh sáng phản xạ từ mặt nằm ngang bị phân cực ngang phần lớn; kính phân cực có trục truyền thẳng đứng sẽ chặn thành phần này.
  ],
)

// Câu 18
#vp-question(
  [
    Xét sự suy giảm và sự truyền của sóng điện từ khi đi qua các môi trường vật chất và khí quyển.
  ],
  type: "tf",
  statements: (
    [Khi truyền qua nước biển, sóng điện từ bị hấp thụ rất mạnh do nước biển dẫn điện tốt (chứa nhiều ion muối).],
    [Sóng cực ngắn có tần số rất cao có khả năng xuyên qua tầng điện li của Trái Đất để truyền thẳng lên vệ tinh.],
    [Sóng trung bị tầng điện li hấp thụ mạnh vào ban ngày và phản xạ tốt vào ban đêm.],
    [Sóng âm tần (tần số âm thanh từ $16 thin "Hz"$ đến $20 thin 000 thin "Hz"$) có thể tự bức xạ và truyền đi rất xa trong không gian dưới dạng sóng điện từ mà không cần sóng mang.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Nước biển dẫn điện, điện trường của sóng tạo ra dòng điện trong nước làm tiêu hao mạnh năng lượng sóng (chỉ sóng dài và cực dài mới xuyên sâu được phần nào).
    - b) *Đúng:* Sóng cực ngắn có năng lượng lớn, không bị tầng điện li phản xạ nên dùng cho thông tin vệ tinh, vũ trụ.
    - c) *Đúng:* Ban ngày tầng điện li hấp thụ mạnh sóng trung; ban đêm tầng điện li phản xạ tốt sóng trung nên nghe đài sóng trung vào ban đêm rõ hơn.
    - d) *Sai:* Dao động âm tần có tần số thấp, khả năng bức xạ rất kém, không thể truyền xa; phải trộn vào sóng mang cao tần (biến điệu sóng) rồi mới phát đi.
  ],
)

= Chủ đề 4. Thang sóng điện từ và ứng dụng thực tiễn
#sbt-instructions[Xác định mỗi phát biểu a), b), c), d) là đúng hay sai.]

// Câu 19
#vp-question(
  [
    Thang sóng điện từ được sắp xếp theo chiều tần số tăng dần (hoặc bước sóng giảm dần).
  ],
  type: "tf",
  statements: (
    [Thứ tự đúng của các bức xạ theo chiều bước sóng giảm dần là: sóng vô tuyến $arrow.r$ tia hồng ngoại $arrow.r$ ánh sáng nhìn thấy $arrow.r$ tia tử ngoại $arrow.r$ tia X $arrow.r$ tia gamma.],
    [Bức xạ có bước sóng càng ngắn thì tần số càng cao và năng lượng photon càng lớn.],
    [Ánh sáng nhìn thấy chiếm phần lớn dải tần số trong thang sóng điện từ.],
    [Ranh giới giữa các vùng bức xạ trong thang sóng điện từ là hoàn toàn tách biệt rõ ràng, không có sự chồng lấn về bước sóng.],
  ),
  ans-tf: ("Đ", "Đ", "S", "S"),
  sol: [
    - a) *Đúng:* Đây là thứ tự giảm dần bước sóng từ sóng vô tuyến đến tia gamma.
    - b) *Đúng:* $epsilon = h f = frac(h c, lambda)$: $lambda$ nhỏ thì $f$ lớn và năng lượng photon lớn.
    - c) *Sai:* Ánh sáng nhìn thấy chỉ chiếm một dải rất hẹp (khoảng $380 thin "nm"$ đến $760 thin "nm"$).
    - d) *Sai:* Không có ranh giới rõ rệt giữa các vùng; ví dụ tia X cứng và tia gamma chồng lấn về bước sóng, chúng được phân biệt dựa vào nguồn gốc phát sinh.
  ],
)

// Câu 20
#vp-question(
  [
    Xét đặc điểm và ứng dụng của tia hồng ngoại.
  ],
  type: "tf",
  statements: (
    [Mọi vật có nhiệt độ cao hơn độ không tuyệt đối ($0 thin "K"$) đều phát ra tia hồng ngoại.],
    [Cơ thể người ở nhiệt độ bình thường ($37 thin degree"C"$) phát ra bức xạ hồng ngoại có bước sóng tập trung mạnh ở vùng khoảng $9 thin mu"m"$.],
    [Tác dụng nổi bật nhất của tia hồng ngoại là tác dụng nhiệt, được dùng trong các thiết bị sấy khô và sưởi ấm.],
    [Tia hồng ngoại có khả năng ion hóa mạnh chất khí và kích thích phát quang nhiều chất.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Mọi vật có nhiệt độ $T > 0 thin "K"$ đều phát bức xạ nhiệt, trong đó có tia hồng ngoại.
    - b) *Đúng:* Theo định luật dịch chuyển Wien: $lambda_max = frac(b, T) = frac(2898 thin mu"m" dot "K", 310 thin "K") approx "9,35" thin mu"m" approx 9 thin mu"m"$.
    - c) *Đúng:* Tác dụng nhiệt là tác dụng nổi bật của tia hồng ngoại.
    - d) *Sai:* Photon hồng ngoại có năng lượng nhỏ, không có khả năng ion hóa chất khí và hầu như không gây phát quang.
  ],
)

// Câu 21
#vp-question(
  [
    Xét đặc điểm và ứng dụng của tia tử ngoại.
  ],
  type: "tf",
  statements: (
    [Nguồn phát tia tử ngoại phổ biến là các vật bị nung nóng đến nhiệt độ rất cao (trên $2000 thin degree"C"$) như hồ quang điện, Mặt Trời, hoặc đèn hơi thủy ngân.],
    [Thủy tinh thông thường và nước trong suốt hoàn toàn không hấp thụ tia tử ngoại.],
    [Tia tử ngoại có tác dụng sinh học: diệt vi khuẩn, nấm mốc, kích thích tổng hợp vitamin D ở người với liều lượng thích hợp.],
    [Tầng ozone trong khí quyển đóng vai trò bảo vệ sự sống bằng cách hấp thụ phần lớn các tia tử ngoại có hại từ Mặt Trời.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Vật nung nóng trên $2000 thin degree"C"$ phát tia tử ngoại; hồ quang điện, Mặt Trời, đèn hơi thủy ngân là các nguồn phổ biến.
    - b) *Sai:* Thủy tinh thông thường và nước hấp thụ mạnh tia tử ngoại (thạch anh cho tia tử ngoại truyền qua tốt hơn).
    - c) *Đúng:* Đây là các tác dụng sinh học, ứng dụng y học của tia tử ngoại.
    - d) *Đúng:* Tầng ozone hấp thụ phần lớn tia tử ngoại có bước sóng ngắn từ Mặt Trời.
  ],
)

// Câu 22
#vp-question(
  [
    Xét đặc điểm và ứng dụng của tia X (tia Röntgen).
  ],
  type: "tf",
  statements: (
    [Tia X được tạo ra khi chùm electron có động năng lớn đập vào một bia kim loại có nguyên tử khối lớn trong ống tia X (ống Coolidge).],
    [Khả năng đâm xuyên của tia X càng lớn khi bước sóng của nó càng dài (tia X mềm đâm xuyên tốt hơn tia X cứng).],
    [Trong y tế, tia X được ứng dụng để chụp X-quang và chụp cắt lớp vi tính (CT) để chẩn đoán tổn thương xương và các cơ quan.],
    [Trong an ninh hàng không, máy soi chiếu hành lí sử dụng tia X để phát hiện vũ khí và vật cấm giấu trong vali.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Đây là cơ chế tạo tia X trong ống Coolidge (bức xạ hãm).
    - b) *Sai:* Bước sóng càng ngắn (tia X cứng) thì năng lượng photon càng lớn, khả năng đâm xuyên càng mạnh.
    - c) *Đúng:* Đây là ứng dụng chẩn đoán hình ảnh trong y khoa.
    - d) *Đúng:* Đây là ứng dụng của tia X trong máy soi chiếu an ninh.
  ],
)

// Câu 23
#vp-question(
  [
    Xét đặc điểm và nguồn gốc của tia gamma ($gamma$).
  ],
  type: "tf",
  statements: (
    [Tia gamma có bản chất là sóng điện từ có bước sóng ngắn nhất và năng lượng photon lớn nhất trong thang sóng điện từ.],
    [Tia gamma phát ra từ các chuyển mức năng lượng của electron ở các lớp vỏ ngoài cùng của nguyên tử.],
    [Tia gamma có khả năng đâm xuyên rất mạnh (có thể đi qua lớp chì dày vài centimet) và làm ion hóa mạnh tế bào sống.],
    [Trong y học, dao mổ gamma (Gamma Knife) sử dụng các chùm tia gamma hội tụ chính xác để phá hủy khối u não mà không cần phẫu thuật mở hộp sọ.],
  ),
  ans-tf: ("Đ", "S", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Tia gamma nằm ở đầu bước sóng ngắn nhất của thang sóng điện từ.
    - b) *Sai:* Tia gamma có nguồn gốc từ hạt nhân (phân rã phóng xạ, phản ứng hạt nhân), không phải từ chuyển mức năng lượng của electron lớp vỏ ngoài.
    - c) *Đúng:* Tia gamma đâm xuyên rất mạnh, có thể đi qua vài centimet chì, vài mét bê tông và gây ion hóa mạnh.
    - d) *Đúng:* Đây là nguyên lí của dao mổ gamma trong xạ phẫu.
  ],
)

// Câu 24
#vp-question(
  [
    Xét ứng dụng của các dải sóng vô tuyến trong đời sống và kĩ thuật.
  ],
  type: "tf",
  statements: (
    [Sóng cực ngắn không bị tầng điện li phản xạ, được dùng trong thông tin liên lạc vệ tinh, truyền hình và định vị GPS.],
    [Sóng ngắn vô tuyến bị phản xạ nhiều lần giữa tầng điện li và mặt đất nên có thể truyền thông tin đi rất xa trên mặt đất.],
    [Sóng dài có bước sóng hàng nghìn mét ít bị nước hấp thụ nên được ứng dụng trong thông tin liên lạc dưới nước với tàu ngầm.],
    [Mạng không dây Wi-Fi và kết nối Bluetooth sử dụng sóng điện từ thuộc dải sóng dài để truyền dữ liệu tốc độ cao.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Sóng cực ngắn xuyên qua tầng điện li nên dùng cho thông tin vệ tinh, truyền hình, GPS.
    - b) *Đúng:* Sóng ngắn phản xạ nhiều lần giữa tầng điện li và mặt đất nên truyền được rất xa.
    - c) *Đúng:* Sóng dài ít bị nước hấp thụ nên dùng để liên lạc dưới nước.
    - d) *Sai:* Wi-Fi và Bluetooth dùng sóng vi ba (cực ngắn) có tần số $"2,4" thin "GHz"$ và $5 thin "GHz"$, không phải sóng dài.
  ],
)

= Chủ đề 5. Bài tập định lượng: thông tin vệ tinh, radar và năng lượng sóng
#sbt-instructions[Xác định mỗi phát biểu a), b), c), d) là đúng hay sai.]

// Câu 25
#vp-question(
  [
    Một đài phát thanh FM phát sóng điện từ với tần số ổn định $f = 100 thin "MHz"$. Cho tốc độ truyền sóng trong chân không và không khí là $c = "3,0" dot 10^8 thin "m/s"$.
  ],
  type: "tf",
  statements: (
    [Chu kì dao động của sóng điện từ này bằng $T = "1,0" dot 10^(-8) thin "s"$.],
    [Bước sóng của sóng điện từ phát ra trong không khí là $lambda = "3,0" thin "m"$.],
    [Sóng điện từ này thuộc dải sóng ngắn vô tuyến.],
    [Trong khoảng thời gian $"0,5" thin mu"s"$, sóng điện từ này lan truyền được quãng đường $150 thin "m"$.],
  ),
  ans-tf: ("Đ", "Đ", "S", "Đ"),
  sol: [
    - a) *Đúng:* $T = frac(1, f) = frac(1, 100 dot 10^6) = "1,0" dot 10^(-8) thin "s" = 10 thin "ns"$.
    - b) *Đúng:* $lambda = frac(c, f) = frac(3 dot 10^8, 100 dot 10^6) = "3,0" thin "m"$.
    - c) *Sai:* $lambda = 3 thin "m"$ thuộc dải sóng cực ngắn ($1 thin "m"$ đến $10 thin "m"$), không phải sóng ngắn ($10 thin "m"$ đến $100 thin "m"$).
    - d) *Đúng:* $s = c Delta t = 3 dot 10^8 times "0,5" dot 10^(-6) = 150 thin "m"$.
  ],
)

// Câu 26
#vp-question(
  [
    Hệ thống radar kiểm soát không lưu tại sân bay phát các xung sóng điện từ ngắn về phía một máy bay đang bay lại gần (hình bên). Thời gian từ lúc phát xung đến lúc thu được xung phản xạ từ máy bay là $Delta t = 80 thin mu"s"$. Cho $c = "3,0" dot 10^8 thin "m/s"$.
  ],
  type: "tf",
  image: hinh-sdt-26(),
  image-side: "right",
  image-ratio: 0.6,
  statements: (
    [Quãng đường sóng điện từ đã đi từ lúc phát đến lúc thu trở lại anten bằng $24 thin "km"$.],
    [Khoảng cách từ trạm radar đến máy bay tại thời điểm phản xạ bằng $12 thin "km"$.],
    [Sau thời gian $"2,0" thin "s"$, trạm phát xung thứ hai và nhận lại tín hiệu phản xạ sau $Delta t' = 76 thin mu"s"$. Tốc độ bay trung bình của máy bay là $300 thin "m/s"$.],
    [Tín hiệu phản xạ nhận được từ máy bay có tần số luôn bằng đúng tần số phát đi, không bị ảnh hưởng bởi chuyển động của máy bay.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* $s = c Delta t = 3 dot 10^8 times 80 dot 10^(-6) = 24 thin 000 thin "m" = 24 thin "km"$.
    - b) *Đúng:* Sóng đi và về nên $d = frac(s, 2) = 12 thin "km"$.
    - c) *Đúng:* $d' = frac(c Delta t', 2) = frac(3 dot 10^8 times 76 dot 10^(-6), 2) = "11,4" thin "km"$. Tốc độ trung bình: $v = frac(d - d', "2,0") = frac(12 thin 000 - 11 thin 400, "2,0") = 300 thin "m/s"$.
    - d) *Sai:* Máy bay chuyển động nên sóng phản xạ bị thay đổi tần số theo hiệu ứng Doppler ($f' eq.not f$); đây cũng là nguyên lí của radar đo tốc độ.
  ],
)

// Câu 27
#vp-question(
  [
    Vệ tinh địa tĩnh Vinasat-1 của Việt Nam quay quanh Trái Đất trên quỹ đạo xích đạo ở độ cao $h = 35 thin 786 thin "km"$ so với mặt đất. Một tín hiệu truyền hình được truyền từ một đài phát ở Hà Nội lên vệ tinh, sau đó vệ tinh phát chuyển tiếp trở lại một trạm thu tại TP. Hồ Chí Minh (hình bên). Coi gần đúng mỗi chặng truyền sóng (lên hoặc xuống) có độ dài $d approx 36 thin 000 thin "km"$ và $c = 3 dot 10^8 thin "m/s"$.
  ],
  type: "tf",
  image: hinh-sdt-27(),
  image-side: "right",
  image-ratio: 0.4,
  statements: (
    [Vệ tinh địa tĩnh luôn đứng yên đối với một quan sát viên trên mặt đất vì có chu kì quay đúng bằng chu kì tự quay của Trái Đất (khoảng 24 giờ).],
    [Thời gian sóng truyền một chiều từ đài phát mặt đất lên vệ tinh xấp xỉ bằng $"0,12" thin "s"$.],
    [Tổng thời gian trễ tín hiệu từ lúc đài phát phát đi đến khi trạm thu mặt đất nhận được tín hiệu qua vệ tinh xấp xỉ bằng $"0,24" thin "s"$.],
    [Sóng điện từ truyền từ mặt đất lên vệ tinh Vinasat-1 là sóng cực ngắn (băng tần C và Ku).],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Vệ tinh địa tĩnh chuyển động trên quỹ đạo xích đạo, cùng chiều tự quay và có chu kì bằng chu kì tự quay của Trái Đất.
    - b) *Đúng:* $t_1 = frac(d, c) = frac(36 thin 000 dot 10^3, 3 dot 10^8) = "0,12" thin "s"$.
    - c) *Đúng:* Hai chặng (lên và xuống): $t = 2 times "0,12" = "0,24" thin "s"$.
    - d) *Đúng:* Thông tin vệ tinh phải dùng sóng cực ngắn (vi ba) để xuyên qua tầng điện li; Vinasat-1 dùng băng C và Ku.
  ],
)

// Câu 28
#vp-question(
  [
    Mạch chọn sóng của một máy thu vô tuyến gồm một cuộn cảm thuần có độ tự cảm $L = "2,0" thin mu"H"$ và một tụ xoay có điện dung biến thiên từ $C_1 = 20 thin "pF"$ đến $C_2 = 500 thin "pF"$ (hình bên). Lấy $pi = "3,1416"$ và $c = "3,0" dot 10^8 thin "m/s"$.
  ],
  type: "tf",
  image: hinh-sdt-28(),
  image-side: "right",
  image-ratio: 0.3,
  statements: (
    [Bước sóng của sóng điện từ mà mạch có thể thu được tính theo công thức $lambda = 2 pi c sqrt(L C)$.],
    [Bước sóng nhỏ nhất máy thu có thể bắt được ứng với điện dung $C_1 = 20 thin "pF"$ xấp xỉ bằng $"11,9" thin "m"$.],
    [Bước sóng lớn nhất máy thu có thể bắt được ứng với điện dung $C_2 = 500 thin "pF"$ xấp xỉ bằng $"59,6" thin "m"$.],
    [Dải bước sóng máy thu này thu được thuộc cả dải sóng cực ngắn và dải sóng ngắn vô tuyến.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Mạch thu được sóng có tần số bằng tần số riêng $f = frac(1, 2 pi sqrt(L C))$ nên $lambda = frac(c, f) = 2 pi c sqrt(L C)$.
    - b) *Đúng:* $lambda_min = 2 pi times 3 dot 10^8 times sqrt("2,0" dot 10^(-6) times 20 dot 10^(-12)) approx "1,885" dot 10^9 times "6,325" dot 10^(-9) approx "11,9" thin "m"$.
    - c) *Đúng:* $lambda_max = 2 pi times 3 dot 10^8 times sqrt("2,0" dot 10^(-6) times 500 dot 10^(-12)) approx "1,885" dot 10^9 times "3,162" dot 10^(-8) approx "59,6" thin "m"$.
    - d) *Sai:* Dải từ $"11,9" thin "m"$ đến $"59,6" thin "m"$ nằm hoàn toàn trong dải sóng ngắn ($10 thin "m"$ đến $100 thin "m"$); sóng cực ngắn có bước sóng dưới $10 thin "m"$ nên máy không thu được.
  ],
)

// Câu 29
#vp-question(
  [
    Một trạm phát sóng viễn thông $P$ phát sóng vô tuyến đẳng hướng ra không gian với công suất bức xạ toàn phần không đổi $P = 50 thin "W"$ (hình bên). Giả sử sóng truyền đi trong môi trường đồng tính, không hấp thụ năng lượng.
  ],
  type: "tf",
  image: hinh-sdt-29(),
  image-side: "right",
  image-ratio: 0.32,
  statements: (
    [Năng lượng sóng điện từ phát ra được phân bố đều trên mặt cầu tâm tại nguồn phát có bán kính $R$.],
    [Cường độ sóng (công suất truyền qua một đơn vị diện tích đặt vuông góc với phương truyền) tại điểm cách nguồn khoảng $R$ được tính theo công thức $I = frac(P, 4 pi R^2)$.],
    [Cường độ sóng tại điểm cách anten phát $R = 1000 thin "m"$ xấp xỉ bằng $"3,98" dot 10^(-6) thin "W/m"^2$.],
    [Nếu khoảng cách từ máy thu đến nguồn phát tăng lên 2 lần thì cường độ sóng thu được giảm đi 2 lần.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "S"),
  sol: [
    - a) *Đúng:* Nguồn phát đẳng hướng nên mặt sóng là mặt cầu có diện tích $S = 4 pi R^2$.
    - b) *Đúng:* $I = frac(P, S) = frac(P, 4 pi R^2)$.
    - c) *Đúng:* $I = frac(50, 4 pi times 1000^2) approx "3,98" dot 10^(-6) thin "W/m"^2$.
    - d) *Sai:* $I prop frac(1, R^2)$ nên khoảng cách tăng 2 lần thì cường độ sóng giảm 4 lần.
  ],
)

// Câu 30
#vp-question(
  [
    Xét năng lượng điện trường và năng lượng từ trường của một sóng điện từ phẳng hình sin truyền trong chân không. Cường độ điện trường cực đại là $E_0$, cảm ứng từ cực đại là $B_0 = frac(E_0, c)$; hằng số điện $epsilon_0$ và hằng số từ $mu_0$ thỏa mãn $c = frac(1, sqrt(epsilon_0 mu_0))$.
  ],
  type: "tf",
  statements: (
    [Mật độ năng lượng điện trường tức thời tại một điểm được xác định bởi $u_E = frac(1, 2) epsilon_0 E^2$.],
    [Mật độ năng lượng từ trường tức thời tại một điểm được xác định bởi $u_B = frac(B^2, 2 mu_0)$.],
    [Tại mọi thời điểm và mọi vị trí trong sóng điện từ, mật độ năng lượng điện trường luôn bằng mật độ năng lượng từ trường ($u_E = u_B$).],
    [Mật độ năng lượng điện từ tổng cộng $u = u_E + u_B = epsilon_0 E^2 = frac(B^2, mu_0)$ biến thiên điều hòa theo thời gian với tần số gấp đôi tần số của sóng điện từ.],
  ),
  ans-tf: ("Đ", "Đ", "Đ", "Đ"),
  sol: [
    - a) *Đúng:* Mật độ năng lượng điện trường: $u_E = frac(1, 2) epsilon_0 E^2$.
    - b) *Đúng:* Mật độ năng lượng từ trường: $u_B = frac(B^2, 2 mu_0)$.
    - c) *Đúng:* Do $E = c B$ và $c^2 = frac(1, epsilon_0 mu_0)$: $u_E = frac(1, 2) epsilon_0 c^2 B^2 = frac(1, 2) epsilon_0 frac(B^2, epsilon_0 mu_0) = frac(B^2, 2 mu_0) = u_B$.
    - d) *Đúng:* $E = E_0 cos(omega t - k x) arrow.r.double u = epsilon_0 E_0^2 cos^2(omega t - k x) = frac(epsilon_0 E_0^2, 2) [1 + cos(2 omega t - 2 k x)]$, biến thiên điều hòa (quanh giá trị trung bình) với tần số góc $2 omega$.
  ],
)

#if co-loi-giai [
  #v(14pt)
  = Bảng đáp án tổng hợp (30 câu lớn — 120 lệnh hỏi)

  #align(center)[
    #text(size: 10.5pt)[
      #table(
        columns: (32pt, 18pt, 18pt, 18pt, 18pt, 8pt, 32pt, 18pt, 18pt, 18pt, 18pt, 8pt, 32pt, 18pt, 18pt, 18pt, 18pt),
        align: center + horizon,
        stroke: 0.5pt + rgb("#cbd5e1"),
        fill: (col, row) => if row == 0 { rgb("#e0f2fe") } else if col in (5, 11) { rgb("#f1f5f9") } else { none },
        [*Câu*], [*a*], [*b*], [*c*], [*d*], [],
        [*Câu*], [*a*], [*b*], [*c*], [*d*], [],
        [*Câu*], [*a*], [*b*], [*c*], [*d*],

        [*1*], [S], [Đ], [Đ], [S], [], [*11*], [Đ], [Đ], [Đ], [Đ], [], [*21*], [Đ], [S], [Đ], [Đ],

        [*2*], [S], [Đ], [Đ], [Đ], [], [*12*], [Đ], [Đ], [S], [Đ], [], [*22*], [Đ], [S], [Đ], [Đ],

        [*3*], [Đ], [Đ], [Đ], [S], [], [*13*], [S], [Đ], [Đ], [Đ], [], [*23*], [Đ], [S], [Đ], [Đ],

        [*4*], [Đ], [S], [Đ], [S], [], [*14*], [Đ], [Đ], [Đ], [Đ], [], [*24*], [Đ], [Đ], [Đ], [S],

        [*5*], [Đ], [Đ], [S], [Đ], [], [*15*], [Đ], [Đ], [S], [Đ], [], [*25*], [Đ], [Đ], [S], [Đ],

        [*6*], [Đ], [S], [Đ], [Đ], [], [*16*], [Đ], [Đ], [Đ], [S], [], [*26*], [Đ], [Đ], [Đ], [S],

        [*7*], [Đ], [S], [Đ], [Đ], [], [*17*], [Đ], [Đ], [S], [Đ], [], [*27*], [Đ], [Đ], [Đ], [Đ],

        [*8*], [Đ], [S], [Đ], [Đ], [], [*18*], [Đ], [Đ], [Đ], [S], [], [*28*], [Đ], [Đ], [Đ], [S],

        [*9*], [Đ], [S], [Đ], [S], [], [*19*], [Đ], [Đ], [S], [S], [], [*29*], [Đ], [Đ], [Đ], [S],

        [*10*], [Đ], [S], [S], [Đ], [], [*20*], [Đ], [Đ], [Đ], [S], [], [*30*], [Đ], [Đ], [Đ], [Đ],
      )
    ]
  ]
]
