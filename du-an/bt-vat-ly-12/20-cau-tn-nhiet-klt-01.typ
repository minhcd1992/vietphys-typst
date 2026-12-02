// Đề luyện tập 20 câu trắc nghiệm nhiều phương án — Vật lí nhiệt & Khí lí tưởng (Vật lí 12).
// Bản giáo viên: typst compile --root . du-an/bt-vat-ly-12/20-cau-tn-nhiet-klt-01.typ du-an/bt-vat-ly-12/20-cau-tn-nhiet-klt-01-giao-vien.pdf
// Bản học sinh:  typst compile --root . --input loi-giai=khong du-an/bt-vat-ly-12/20-cau-tn-nhiet-klt-01.typ du-an/bt-vat-ly-12/20-cau-tn-nhiet-klt-01-hoc-sinh.pdf
#import "../../vietphys.typ": *

#let co-loi-giai = (
  sys.inputs.at("loi-giai", default: "co") != "khong"
    and sys.inputs.at("teacher", default: "true") != "false"
    and sys.inputs.at("mode", default: "teacher") != "student"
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
  chapter-label: "CHƯƠNG I – II",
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
  num: "1",
  title: "Vật lí nhiệt và Khí lí tưởng",
  subtitle: "Trắc nghiệm nhiều phương án lựa chọn (20 câu)",
)

#v(10pt)
#sbt-instructions(reset: true)[Mỗi câu hỏi thí sinh chỉ chọn một phương án đúng.]

// Câu 1
#vp-question(
  [
    Khi nói về khái niệm nhiệt độ và trạng thái cân bằng nhiệt giữa hai vật tiếp xúc nhiệt, phát biểu nào sau đây phản ánh chính xác nhất bản chất vật lí?
  ],
  type: "mcq",
  options: (
    [Hai vật ở trạng thái cân bằng nhiệt khi động năng tịnh tiến trung bình của các phân tử cấu tạo nên mỗi vật bằng nhau.],
    [Nhiệt độ là số đo tổng động năng chuyển động nhiệt của toàn bộ các phân tử có trong vật.],
    [Quá trình truyền nhiệt giữa hai vật tự phát dừng lại khi nội năng của hai vật đạt giá trị bằng nhau.],
    [Nhiệt năng chỉ tự truyền từ vật có khối lượng lớn hơn sang vật có khối lượng nhỏ hơn nếu chúng có cùng nhiệt độ.],
  ),
  ans: "A",
  sol: [
    Theo thuyết động học phân tử, nhiệt độ tuyệt đối $T$ tỉ lệ thuận với động năng tịnh tiến trung bình của các phân tử: $overline(E_("đ")) = frac(3, 2) k T$. Hai vật tiếp xúc nhiệt đạt trạng thái cân bằng nhiệt khi chúng có cùng nhiệt độ tuyệt đối, tức động năng tịnh tiến trung bình của các phân tử cấu tạo nên mỗi vật bằng nhau (không phụ thuộc tổng số phân tử hay tổng nội năng của mỗi vật). *Chọn A.*
  ],
)

// Câu 2
#vp-question(
  [
    Xét một khối khí thực và một khối khí lí tưởng có cùng số mol và cùng ở nhiệt độ $T$. Khi cho cả hai khối khí này giãn nở đẳng nhiệt đến thể tích gấp đôi thì
  ],
  type: "mcq",
  options: (
    [nội năng của cả hai khối khí đều không đổi vì nhiệt độ không thay đổi.],
    [nội năng của khí lí tưởng không đổi, còn nội năng của khí thực tăng lên do thế năng tương tác phân tử tăng.],
    [nội năng của khí lí tưởng tăng lên do sinh công, còn nội năng của khí thực giảm do lực hút phân tử cản trở.],
    [nội năng của cả hai khối khí đều giảm vì khi giãn nở chúng đều phải sinh công đẩy môi trường ngoài.],
  ),
  ans: "B",
  sol: [
    - Với *khí lí tưởng*, bỏ qua tương tác phân tử ngoài lúc va chạm nên nội năng chỉ phụ thuộc nhiệt độ $T$; giãn nở đẳng nhiệt ($T$ không đổi) thì nội năng không đổi.
    - Với *khí thực* ở khoảng cách phân tử thông thường ($r > r_0$), lực tương tác giữa các phân tử chủ yếu là lực hút. Khi giãn nở làm khoảng cách trung bình giữa các phân tử tăng lên, công cần thiết để thắng lực hút phân tử làm thế năng tương tác phân tử tăng (tiến gần về $0$ từ giá trị âm), trong khi động năng nhiệt trung bình không đổi do $T$ không đổi. Do đó nội năng của khí thực tăng lên. *Chọn B.*
  ],
)

// Câu 3
#vp-question(
  [
    Theo mô hình động học phân tử, áp suất mà chất khí tác dụng lên thành bình chứa tăng lên khi nhiệt độ tuyệt đối của khối khí trong bình kín tăng là do
  ],
  type: "mcq",
  options: (
    [số lượng phân tử khí trong bình tăng lên làm mật độ va chạm vào thành bình tăng.],
    [kích thước của từng phân tử khí nở to ra làm diện tích tiếp xúc với thành bình tăng lên.],
    [các phân tử chuyển động nhanh hơn, dẫn đến tần số va chạm vào thành bình tăng và độ biến thiên động lượng trong mỗi va chạm tăng.],
    [lực hút tĩnh điện giữa các phân tử khí và các nguyên tử ở thành bình tăng tỉ lệ thuận với nhiệt độ.],
  ),
  ans: "C",
  sol: [
    Trong bình kín (số phân tử $N$ và thể tích $V$ không đổi), khi nhiệt độ tuyệt đối $T$ tăng thì các phân tử chuyển động hỗn loạn nhanh hơn ($overline(v) prop sqrt(T)$). Hệ quả là vừa tăng tần số va chạm của các phân tử lên thành bình, vừa tăng độ lớn độ biến thiên động lượng trong mỗi lần va chạm, làm áp suất khí tác dụng lên thành bình tăng tỉ lệ thuận với $T$. *Chọn C.*
  ],
)

// Câu 4
#vp-question(
  [
    Một khối khí lí tưởng được nén đoạn nhiệt (cách nhiệt hoàn toàn với môi trường, $Q = 0$) làm thể tích giảm một nửa. Nhận định nào sau đây về trạng thái của khối khí là đúng?
  ],
  type: "mcq",
  options: (
    [Áp suất của khối khí tăng đúng 2 lần so với áp suất ban đầu.],
    [Nội năng của khối khí không đổi vì khối khí không trao đổi nhiệt lượng với bên ngoài.],
    [Tốc độ căn quân phương của các phân tử khí không đổi do số phân tử khí được bảo toàn.],
    [Nhiệt độ tuyệt đối của khối khí tăng lên do ngoại lực thực hiện công dương lên hệ làm tăng nội năng.],
  ),
  ans: "D",
  sol: [
    Theo định luật I nhiệt động lực học: $Delta U = A + Q$. Quá trình nén đoạn nhiệt có $Q = 0$ và ngoại lực thực hiện công dương lên khối khí ($A > 0$) nên $Delta U = A > 0$. Nội năng khí lí tưởng tăng kéo theo nhiệt độ tuyệt đối $T$ tăng (và áp suất tăng hơn $2$ lần do $p_2 / p_1 = (V_1 / V_2) (T_2 / T_1) = 2 T_2 / T_1 > 2$). *Chọn D.*
  ],
)

// Câu 5
#vp-question(
  [
    Một bình cách nhiệt chứa khí lí tưởng được ngăn đôi bởi một vách ngăn mỏng: một nửa chứa khí ở áp suất $p_0$, nhiệt độ $T_0$; nửa còn lại là chân không tuyệt đối. Đột ngột rút vách ngăn để khí tự do tràn ra chiếm toàn bộ bình (quá trình giãn nở tự do Joule). Sau khi khí đã phân bố đều và ổn định, nhiệt độ của khối khí là
  ],
  type: "mcq",
  options: (
    [$T = T_0$ vì khí không sinh công ra bên ngoài và không nhận nhiệt lượng từ môi trường.],
    [$T < T_0$ vì khi giãn nở thể tích tăng thì nhiệt độ của chất khí luôn giảm.],
    [$T > T_0$ vì các phân tử khí chuyển động hỗn loạn va đập vào nhau nhiều hơn làm nóng khối khí.],
    [$T = frac(T_0, 2)$ vì thể tích khối khí tăng gấp đôi nên nhiệt độ tuyệt đối giảm một nửa.],
  ),
  ans: "A",
  sol: [
    Xét khối khí trong bình cứng cách nhiệt: hệ không trao đổi nhiệt với bên ngoài ($Q = 0$) và giãn nở vào chân không nên không thực hiện công lên môi trường ngoài ($A = 0$). Suy ra $Delta U = A + Q = 0$. Vì nội năng của khí lí tưởng chỉ phụ thuộc vào nhiệt độ nên khi đạt trạng thái cân bằng mới, nhiệt độ khối khí vẫn là $T = T_0$. *Chọn A.*
  ],
)

// Câu 6
#vp-question(
  [
    Hai bình kín $A$ và $B$ có thể tích bằng nhau ($V_A = V_B$) chứa cùng một loại khí lí tưởng, được nối với nhau bằng một ống nhỏ có thể tích không đáng kể. Bình $A$ luôn được giữ ở nhiệt độ $T_A = 300 thin "K"$, bình $B$ luôn được giữ ở nhiệt độ $T_B = 600 thin "K"$. Khi hệ đạt trạng thái cân bằng nhiệt - động, tỉ số số phân tử khí trong bình $A$ so với bình $B$ $(frac(N_A, N_B))$ bằng
  ],
  type: "mcq",
  options: (
    [$"0,5"$.],
    [$"1,0"$.],
    [$"2,0"$.],
    [$"4,0"$.],
  ),
  ans: "C",
  sol: [
    Khi hệ đạt cân bằng cơ học qua ống thông nhau, áp suất trong hai bình bằng nhau ($p_A = p_B = p$). Từ phương trình $p V = N k T$, với $V_A = V_B$ ta có:
    $ frac(N_A, N_B) = frac(p V_A \/ (k T_A), p V_B \/ (k T_B)) = frac(T_B, T_A) = frac(600, 300) = "2,0". $
    *Chọn C.*
  ],
)

// Câu 7
#vp-question(
  [
    Trong suốt quá trình một khối nước đá nguyên chất đang nóng chảy ở nhiệt độ $0 thin "°C"$ dưới áp suất tiêu chuẩn $1 thin "atm"$, năng lượng nhiệt cung cấp cho khối nước đá được sử dụng để
  ],
  type: "mcq",
  options: (
    [làm tăng động năng chuyển động nhiệt trung bình của các phân tử nước.],
    [phá vỡ một phần các liên kết hydro trong mạng tinh thể, làm tăng thế năng tương tác giữa các phân tử.],
    [làm tăng cả động năng tịnh tiến và thế năng phân tử theo tỉ lệ như nhau.],
    [giảm mật độ phân tử nước để nước đá chuyển thành thể lỏng có thể tích lớn hơn.],
  ),
  ans: "B",
  sol: [
    Trong suốt quá trình nóng chảy của chất kết tinh ở nhiệt độ nóng chảy xác định ($0 thin "°C"$), nhiệt độ không thay đổi nên động năng chuyển động nhiệt trung bình của các phân tử không đổi. Nhiệt lượng cung cấp dùng để phá vỡ một phần các liên kết hydro trong mạng tinh thể nước đá, làm tăng thế năng tương tác giữa các phân tử (lưu ý nước đá tan thành nước lỏng ở $0 thin "°C"$ có thể tích giảm nhẹ chứ không tăng). *Chọn B.*
  ],
)

// Câu 8
#vp-question(
  [
    Hai bình cách nhiệt có cùng thể tích chứa hai chất khí lí tưởng đơn nguyên tử khác nhau: Bình 1 chứa khí Helium ($M_1 = 4 thin "g/mol"$) ở nhiệt độ $T_1 = 300 thin "K"$; Bình 2 chứa khí Argon ($M_2 = 40 thin "g/mol"$) ở nhiệt độ $T_2 = 300 thin "K"$. Biết áp suất khí trong hai bình là như nhau. So sánh nào sau đây giữa hai khối khí là chính xác?
  ],
  type: "mcq",
  options: (
    [Tốc độ căn quân phương của các phân tử Argon lớn hơn tốc độ căn quân phương của các phân tử Helium.],
    [Động năng tịnh tiến trung bình của phân tử Helium lớn hơn động năng tịnh tiến trung bình của phân tử Argon.],
    [Khối lượng riêng của khí trong Bình 2 gấp 10 lần khối lượng riêng của khí trong Bình 1.],
    [Tổng động năng của toàn bộ các phân tử khí trong Bình 1 lớn hơn trong Bình 2 do Helium là khí nhẹ hơn.],
  ),
  ans: "C",
  sol: [
    Từ phương trình trạng thái $p V = frac(m, M) R T arrow.r.double rho = frac(m, V) = frac(p M, R T)$. Do hai bình có cùng áp suất $p$ và cùng nhiệt độ $T = 300 thin "K"$ nên khối lượng riêng tỉ lệ thuận với khối lượng mol:
    $ frac(rho_2, rho_1) = frac(M_2, M_1) = frac(40, 4) = 10. $
    (Các phương án khác sai vì: $v_("cqp") = sqrt(3 R T \/ M)$ nên Argon nặng hơn có $v_("cqp")$ nhỏ hơn; cùng $T$ nên động năng tịnh tiến trung bình bằng nhau; cùng $p, V$ nên tổng động năng $frac(3, 2) p V$ bằng nhau). *Chọn C.*
  ],
)

// Câu 9
#vp-question(
  [
    Một lượng khí lí tưởng xác định thực hiện quá trình giãn nở đẳng áp từ thể tích $V_1$ đến thể tích $V_2 = 2 V_1$. Gọi $Delta U$ là độ biến thiên nội năng của khối khí và $A'$ là công do khối khí sinh ra trong quá trình này. Đối với khí lí tưởng đơn nguyên tử, tỉ số $frac(Delta U, A')$ bằng
  ],
  type: "mcq",
  options: (
    [$"1,0"$.],
    [$"1,5"$.],
    [$"2,5"$.],
    [$"0,67"$.],
  ),
  ans: "B",
  sol: [
    Trong quá trình giãn nở đẳng áp:
    - Công do khối khí sinh ra: $A' = p (V_2 - V_1) = n R Delta T$.
    - Độ biến thiên nội năng của khí lí tưởng đơn nguyên tử: $Delta U = frac(3, 2) n R Delta T$.
    Do đó tỉ số cần tìm là $frac(Delta U, A') = frac(3, 2) = "1,5"$. *Chọn B.*
  ],
)

// Câu 10
#vp-question(
  [
    Cùng một nhiệt lượng $Q$ truyền cho hai khối khí lí tưởng giống hệt nhau về số mol và trạng thái ban đầu: Khối khí 1 nhận nhiệt trong điều kiện đẳng tích; Khối khí 2 nhận nhiệt trong điều kiện đẳng áp. Kết luận nào sau đây là đúng?
  ],
  type: "mcq",
  options: (
    [Khối khí 1 tăng nhiệt độ nhiều hơn khối khí 2 vì toàn bộ nhiệt lượng cung cấp chuyển hết thành độ tăng nội năng.],
    [Khối khí 2 tăng nhiệt độ nhiều hơn khối khí 1 vì áp suất không đổi tạo điều kiện thuận lợi cho phân tử chuyển động.],
    [Cả hai khối khí tăng nhiệt độ như nhau vì nhận cùng một lượng nhiệt $Q$.],
    [Độ biến thiên nội năng của khối khí 2 lớn hơn của khối khí 1 vì khối khí 2 vừa tăng thể tích vừa tăng nhiệt độ.],
  ),
  ans: "A",
  sol: [
    - Khối khí 1 (đẳng tích, $A_1 = 0$): toàn bộ nhiệt lượng nhận vào làm tăng nội năng, $Delta U_1 = Q$.
    - Khối khí 2 (đẳng áp, giãn nở sinh công dương $A'_2 = p Delta V_2 > 0$): một phần nhiệt lượng phải dùng để sinh công đẩy môi trường ngoài nên $Delta U_2 = Q - A'_2 < Q = Delta U_1$.
    Vì hai khối khí cùng bản chất và cùng số mol nên $Delta U_1 > Delta U_2 arrow.r.double Delta T_1 > Delta T_2$. *Chọn A.*
  ],
)

// Câu 11
#vp-question(
  [
    Biểu thức nào sau đây mô tả mối quan hệ giữa áp suất $p$, khối lượng riêng $rho$ và tốc độ căn quân phương $v_("cqp") = sqrt(overline(v^2))$ của một khối khí lí tưởng?
  ],
  type: "mcq",
  options: (
    [$p = frac(1, 3) rho v_("cqp")^2$.],
    [$p = frac(2, 3) rho v_("cqp")^2$.],
    [$p = 3 rho v_("cqp")^2$.],
    [$p = frac(1, 2) rho v_("cqp")^2$.],
  ),
  ans: "A",
  sol: [
    Từ phương trình cơ bản của thuyết động học phân tử chất khí:
    $ p = frac(1, 3) mu m_0 overline(v^2) = frac(1, 3) rho v_("cqp")^2 $
    với $rho = mu m_0$ là khối lượng riêng của chất khí và $v_("cqp") = sqrt(overline(v^2))$. *Chọn A.*
  ],
)

// Câu 12
#vp-question(
  [
    Đồ thị biểu diễn mối liên hệ giữa thể tích $V$ và nhiệt độ tuyệt đối $T$ của một lượng khí lí tưởng xác định là một đoạn thẳng có phương kéo dài cắt trục thể tích $O V$ tại một điểm có giá trị dương. Trong quá trình biến đổi trạng thái theo chiều nhiệt độ $T$ tăng dần, áp suất của khối khí sẽ
  ],
  type: "mcq",
  options: (
    [không thay đổi (quá trình đẳng áp).],
    [tăng dần.],
    [giảm dần.],
    [ban đầu tăng, sau đó giảm.],
  ),
  ans: "B",
  sol: [
    Đoạn thẳng kéo dài cắt trục $O V$ tại $V_0 > 0$ có phương trình dạng $V = a T + V_0$ ($V_0 > 0$). Suy ra tỉ số:
    $ frac(V, T) = a + frac(V_0, T). $
    Khi nhiệt độ tuyệt đối $T$ tăng dần thì số hạng $frac(V_0, T)$ giảm, làm tỉ số $frac(V, T)$ giảm dần. Theo phương trình trạng thái $p = frac(n R, V \/ T)$, tỉ số $frac(V, T)$ giảm nên áp suất $p$ của khối khí *tăng dần*. *Chọn B.*
  ],
)

// Câu 13
#vp-question(
  [
    Theo phân bố tốc độ phân tử của Maxwell – Boltzmann, khi nhiệt độ của một khối khí tăng lên thì
  ],
  type: "mcq",
  options: (
    [tốc độ của tất cả các phân tử khí trong bình đều tăng lên cùng một lượng như nhau.],
    [đỉnh của đường cong phân bố dịch chuyển về phía tốc độ lớn hơn và chiều cao của đỉnh tăng lên.],
    [đỉnh của đường cong phân bố dịch chuyển về phía tốc độ lớn hơn nhưng chiều cao của đỉnh giảm xuống.],
    [số lượng phân tử có tốc độ rất nhỏ tăng lên đáng kể do sự va chạm hỗn loạn gia tăng.],
  ),
  ans: "C",
  sol: [
    Theo hàm phân bố tốc độ Maxwell – Boltzmann, tốc độ có xác suất lớn nhất (hoành độ của đỉnh) là:
    $ v_("xs") = sqrt(frac(2 k T, m_0)) $
    tăng theo $T$, nên đỉnh dịch chuyển sang phải (về phía tốc độ lớn hơn). Đồng thời, do diện tích dưới đường cong phân bố xác suất luôn bảo toàn bằng $1$ trong khi đường cong trải rộng hơn trên trục tốc độ, chiều cao cực đại của đỉnh giảm xuống (tỉ lệ với $1 \/ sqrt(T)$). *Chọn C.*
  ],
)

// Câu 14
#vp-question(
  [
    Xét quá trình làm lạnh đẳng tích một lượng khí lí tưởng chứa trong bình thép kín cứng. Đại lượng nào sau đây của khối khí không thay đổi trong suốt quá trình?
  ],
  type: "mcq",
  options: (
    [Tần số va chạm của các phân tử khí vào một đơn vị diện tích thành bình trong một đơn vị thời gian.],
    [Quãng đường tự do trung bình giữa hai lần va chạm liên tiếp của một phân tử khí.],
    [Xung lượng trung bình mà một phân tử khí truyền cho thành bình trong mỗi va chạm.],
    [Tốc độ căn quân phương của các phân tử khí.],
  ),
  ans: "B",
  sol: [
    Bình thép kín cứng giữ số phân tử $N$ và thể tích $V$ không đổi, nên mật độ phân tử $mu = N \/ V$ không đổi. Quãng đường tự do trung bình $lambda = frac(1, sqrt(2) pi d^2 mu)$ chỉ phụ thuộc vào đường kính hiệu dụng $d$ của phân tử và mật độ phân tử $mu$, do đó *không thay đổi* khi làm lạnh đẳng tích (trong khi tốc độ căn quân phương, xung lượng trung bình mỗi va chạm và tần số va chạm đều giảm theo $sqrt(T)$). *Chọn B.*
  ],
)

// Câu 15
#vp-question(
  [
    Một lượng khí lí tưởng đơn nguyên tử thực hiện một chu trình kín gồm: giãn đẳng nhiệt $(1 -> 2)$, làm lạnh đẳng tích $(2 -> 3)$ và nén đẳng áp $(3 -> 1)$ về trạng thái ban đầu. Gọi $Q_n$ là tổng nhiệt lượng hệ nhận vào và $Q_x$ là tổng nhiệt lượng hệ nhả ra môi trường trong một chu trình. Nhận định nào sau đây là đúng?
  ],
  type: "mcq",
  options: (
    [$Q_n = Q_x$ vì chu trình khép kín có độ biến thiên nội năng $Delta U = 0$.],
    [$Q_n > Q_x$ và phần chênh lệch $(Q_n - Q_x)$ đúng bằng công do chất khí sinh ra trong cả chu trình.],
    [Hệ chỉ nhận nhiệt mà không hề nhả nhiệt trong suốt chu trình.],
    [$Q_n < Q_x$ vì chất khí luôn mất mát năng lượng do ma sát giữa các phân tử.],
  ),
  ans: "B",
  sol: [
    Sau một chu trình kín, hệ trở về trạng thái ban đầu nên độ biến thiên nội năng của cả chu trình bằng không ($Delta U = 0$). Theo định luật I nhiệt động lực học cho chu trình sinh công dương ($A' > 0$):
    $ Q_n - Q_x = A' > 0 arrow.r.double Q_n > Q_x. $
    _Lưu ý về dữ kiện đề gốc:_ với $(1 -> 2)$ giãn đẳng nhiệt có $p_2 < p_1$ và $(2 -> 3)$ làm lạnh đẳng tích có $p_3 < p_2$, áp suất $p_3 < p_1$ nên nhánh $(3 -> 1)$ muốn khép kín bằng các quá trình cơ bản cần là nén đoạn nhiệt, hoặc chu trình viết là giãn đẳng áp $(1 -> 2)$, làm lạnh đẳng tích $(2 -> 3)$, nén đẳng nhiệt $(3 -> 1)$. *Chọn B.*
  ],
)

// Câu 16
#vp-question(
  [
    Một phòng học có kích thước cố định, thông với khí quyển bên ngoài qua các khe cửa hở để áp suất trong phòng luôn cân bằng với áp suất khí quyển $p_0$ không đổi. Vào buổi trưa, khi nhiệt độ không khí trong phòng tăng từ $20 thin "°C"$ lên $35 thin "°C"$ thì nội năng của toàn bộ khối không khí nằm trong phòng học sẽ
  ],
  type: "mcq",
  options: (
    [tăng lên vì nhiệt độ không khí trong phòng tăng.],
    [giảm đi vì một lượng lớn không khí đã thoát ra ngoài phòng.],
    [không đổi vì tích áp suất và thể tích của khối khí trong phòng không thay đổi.],
    [biến đổi phụ thuộc vào độ ẩm của không khí trong phòng.],
  ),
  ans: "C",
  sol: [
    Coi không khí là khí lí tưởng có bậc tự do $i$ xác định. Nội năng của lượng không khí hiện có bên trong phòng (thể tích $V$ cố định, áp suất luôn bằng $p_0$) là:
    $ U = frac(i, 2) n R T = frac(i, 2) p_0 V. $
    Khi nhiệt độ $T$ tăng, không khí giãn nở và thoát bớt qua khe cửa làm số mol $n$ trong phòng giảm tỉ lệ nghịch với $T$, sao cho tích $n R T = p_0 V$ không đổi. Vì vậy nội năng của toàn bộ khối không khí nằm trong phòng *không đổi*. *Chọn C.*
  ],
)

// Câu 17
#vp-question(
  [
    Một xilanh đặt thẳng đứng có vỏ cách nhiệt hoàn toàn, đậy bằng một pit-tông nặng có thể trượt không ma sát. Bên trong xilanh chứa một lượng khí lí tưởng đang cân bằng. Đặt nhẹ một quả cân lên mặt trên của pit-tông làm pit-tông dịch chuyển xuống dưới một đoạn rồi dừng lại ở vị trí cân bằng mới. So với trạng thái ban đầu, ở trạng thái cân bằng mới:
  ],
  type: "mcq",
  options: (
    [áp suất khí tăng, nhiệt độ khí không đổi, nội năng không đổi.],
    [áp suất khí tăng, thể tích khí giảm, nhiệt độ khí tăng, nội năng khí tăng.],
    [áp suất khí không đổi, thể tích giảm, nhiệt độ tăng.],
    [áp suất tăng, thể tích giảm, nhưng nhiệt độ giảm do thế năng pit-tông giảm.],
  ),
  ans: "B",
  sol: [
    Khi đặt thêm quả cân lên pit-tông và hệ dừng lại ở vị trí cân bằng mới:
    - Áp suất cân bằng mới $p_2 = p_0 + frac((M + m) g, S) > p_1$ nên áp suất khí tăng.
    - Pit-tông dịch chuyển xuống dưới nén khí nên thể tích khí giảm ($V_2 < V_1$).
    - Xilanh cách nhiệt ($Q = 0$), trọng lực và áp lực khí quyển thực hiện công dương nén khối khí ($A > 0$) nên độ biến thiên nội năng $Delta U = A > 0$: nội năng khí tăng và nhiệt độ tuyệt đối của khí tăng. *Chọn B.*
  ],
)

// Câu 18
#vp-question(
  [
    Khi nói về độ không tuyệt đối ($0 thin "K"$ hay $-"273,15" thin "°C"$), phát biểu nào sau đây thể hiện đúng nhất quan điểm của vật lí hiện đại?
  ],
  type: "mcq",
  options: (
    [Đó là nhiệt độ mà tại đó thể tích của mọi chất khí thực tế đều co về bằng 0.],
    [Đó là trạng thái nhiệt độ mà áp suất khí quyển đo được trên bề mặt Trái Đất bị triệt tiêu hoàn toàn.],
    [Đó là giới hạn dưới lý thuyết của nhiệt độ, nơi động năng chuyển động nhiệt hỗn loạn của các phân tử đạt mức cực tiểu (năng lượng điểm không).],
    [Đó là nhiệt độ thấp nhất con người đã đạt được trong phòng thí nghiệm bằng cách nén đẳng nhiệt chất khí.],
  ),
  ans: "C",
  sol: [
    Theo nhiệt động lực học và cơ học lượng tử (nguyên lí bất định Heisenberg), $0 thin "K"$ ($-"273,15" thin "°C"$) là giới hạn dưới lí thuyết của thang nhiệt độ (không thể đạt tới chính xác bằng hữu hạn bước làm lạnh); tại tiệm cận $0 thin "K"$, các vi hạt không đứng yên hoàn toàn mà vẫn giữ dao động lượng tử ứng với mức năng lượng cực tiểu gọi là *năng lượng điểm không*. *Chọn C.*
  ],
)

// Câu 19
#vp-question(
  [
    Trong hệ tọa độ $(p, T)$, đường biểu diễn quá trình nung nóng một khối khí lí tưởng xác định là một đoạn thẳng đi qua hai trạng thái: Trạng thái 1 ($p_1, T_1$) và Trạng thái 2 ($p_2, T_2$). Biết đường thẳng này kéo dài cắt trục áp suất $O p$ tại một điểm có giá trị dương. So sánh thể tích của khối khí tại trạng thái 1 và trạng thái 2:
  ],
  type: "mcq",
  options: (
    [$V_1 = V_2$ (quá trình đẳng tích).],
    [$V_1 > V_2$.],
    [$V_1 < V_2$.],
    [Chưa đủ dữ kiện để so sánh nếu chưa biết giá trị cụ thể của $T_1$ và $T_2$.],
  ),
  ans: "C",
  sol: [
    Đường thẳng cắt trục áp suất $O p$ tại $p_0 > 0$ có phương trình $p = a T + p_0$ ($p_0 > 0$). Do đây là quá trình *nung nóng* từ trạng thái 1 sang trạng thái 2 nên $T_2 > T_1 > 0$, suy ra:
    $ frac(p_2, T_2) = a + frac(p_0, T_2) < a + frac(p_0, T_1) = frac(p_1, T_1). $
    Từ phương trình trạng thái $V = frac(n R, p \/ T)$, vì $frac(p_2, T_2) < frac(p_1, T_1)$ nên $V_2 > V_1$, hay $V_1 < V_2$. *Chọn C.*
  ],
)

// Câu 20
#vp-question(
  [
    Gọi $c$ là nhiệt dung riêng của một chất rắn đồng chất. Xét hai mẫu vật liệu $X$ và $Y$ làm từ cùng chất đó, mẫu $X$ có khối lượng $m_X = 2 m_Y$. Cung cấp cho mẫu $X$ nhiệt lượng $Q_X$ thì nhiệt độ của nó tăng thêm $Delta T_X$; cung cấp cho mẫu $Y$ nhiệt lượng $Q_Y$ thì nhiệt độ của nó tăng thêm $Delta T_Y$. Nếu $Q_X = Q_Y$ thì
  ],
  type: "mcq",
  options: (
    [$Delta T_X = 2 Delta T_Y$ vì mẫu $X$ có nhiệt dung riêng lớn hơn mẫu $Y$.],
    [$Delta T_X = frac(1, 2) Delta T_Y$ do nhiệt dung của mẫu $X$ gấp đôi nhiệt dung của mẫu $Y$, còn nhiệt dung riêng của hai mẫu là như nhau.],
    [$Delta T_X = Delta T_Y$ vì nhiệt dung riêng là hằng số đặc trưng cho chất.],
    [$Delta T_X = frac(1, 4) Delta T_Y$ vì thể tích của mẫu $X$ lớn hơn nên tổn thất nhiệt ra môi trường nhiều hơn gấp đôi.],
  ),
  ans: "B",
  sol: [
    Nhiệt dung riêng $c$ chỉ phụ thuộc bản chất của chất làm vật nên hai mẫu $X, Y$ có cùng nhiệt dung riêng $c$. Nhiệt dung của mẫu $X$ là $C_X = m_X c = 2 m_Y c = 2 C_Y$. Khi cung cấp cùng nhiệt lượng $Q_X = Q_Y$:
    $ m_X c Delta T_X = m_Y c Delta T_Y arrow.r.double 2 Delta T_X = Delta T_Y arrow.r.double Delta T_X = frac(1, 2) Delta T_Y. $
    *Chọn B.*
  ],
)

#if co-loi-giai [
  #v(14pt)
  = Bảng đáp án tổng hợp (20 câu)

  #context {
    let qs = vp-sol-store.final()
    let row-pair(start, end) = (
      table.cell(fill: rgb("#e0f2fe"))[*Câu*],
      ..range(start, end + 1).map(i => table.cell(fill: rgb("#e0f2fe"))[*#i*]),
      table.cell(fill: rgb("#f8fafc"))[*Đáp án*],
      ..qs.slice(start - 1, end).map(q => text(fill: rgb("#dc2626"), weight: "bold")[#q.ans]),
    )
    align(center)[
      #text(size: 12pt)[
        #table(
          columns: (60pt,) + (1fr,) * 10,
          align: center + horizon,
          inset: (x: 4pt, y: 7pt),
          stroke: 0.5pt + rgb("#cbd5e1"),
          ..row-pair(1, 10),
          ..row-pair(11, 20),
        )
      ]
    ]
  }
]
