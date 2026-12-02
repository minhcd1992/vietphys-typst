// Sáu đề trắc nghiệm tính toán — Phần 1. Tĩnh điện học, chương 1–4 (10 câu, 60 phút mỗi đề).
// Đề bài:   typst compile du-an/bt-dien-tu/de-trac-nghiem.typ du-an/bt-dien-tu/de-trac-nghiem-de-bai.pdf --root . --input loi-giai=khong
// Lời giải: typst compile du-an/bt-dien-tu/de-trac-nghiem.typ du-an/bt-dien-tu/de-trac-nghiem-loi-giai.pdf --root .
#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh/cong-cu.typ": fig
#import "hinh/hinh-01-dien-truong.typ": ve-de-hai-cau-1-19, ve-giai-hai-cau-1-19, ve-nem-proton-1-8, ve-de-hai-cau-1-18, ve-giai-hai-cau-1-18, ve-de-ban-nguyet-1-13, ve-giai-ban-nguyet-1-13
#import "hinh/hinh-02-dien-the.typ": ve-de-phan-tu-dia-2-17, ve-de-qua-cau-bien-thien-2-22, ve-de-thanh-truc-z-2-9
#import "hinh/hinh-03-gauss.typ": ve-de-lop-cau-3-9, ve-de-tu-lop-4-8
#import "hinh/hinh-04-tu-dien.typ": ve-de-tu-cau-4-9
#import "hinh/hinh-05-trac-nghiem.typ": *

#show: vp-workbook.with(
  title: "Sáu đề trắc nghiệm — Tĩnh điện học",
  page: dien-tu-page + (font-size: 10.5pt),
  questions: dien-tu-questions + (show-answers: co-loi-giai, q-spacing: 9pt),
  header: vp-header(
    left-text: "Trắc nghiệm tĩnh điện học",
    center-text: "CHƯƠNG 1 – 4",
    right-text: if co-loi-giai { "Đề và lời giải" } else { "Đề bài" },
    color: rgb("52636b"),
    line-width: 0.4pt,
  ),
  footer: dien-tu-footer,
)

#let xanh = rgb("#124874")
#let do = rgb("#CF373D")
#set par(first-line-indent: 0pt, justify: false)
#show math.equation.where(block: false): box // không ngắt dòng giữa "Q =" và giá trị

// Đầu mỗi đề: băng tiêu đề, dòng họ tên, hằng số và bảng đáp án (để trống ở bản đề bài).
#let dau-de(so, muc: none) = {
  vp-q-counter.update(0)
  block(width: 100%, below: 9pt, radius: 4pt, fill: xanh, inset: (x: 14pt, y: 10pt), {
    set text(fill: white)
    grid(
      columns: (1fr, auto), align: (left + horizon, right + horizon),
      [#text(size: 17pt, weight: "bold")[ĐỀ SỐ #so] #h(8pt) #text(size: 11pt)[Tĩnh điện học: điện trường, điện thế, Gauss, tụ điện#if muc != none [ — *#muc*]]],
      box(fill: do, radius: 3pt, inset: (x: 8pt, y: 5pt), text(weight: "bold")[10 câu – 60 phút]),
    )
  })
  if not co-loi-giai {
    block(below: 9pt, grid(
      columns: (1fr, auto), column-gutter: 14pt,
      [Họ và tên: #box(width: 1fr, repeat[.])], [Điểm: #box(width: 2.6cm, repeat[.])],
    ))
  }
  block(width: 100%, below: 9pt, fill: rgb("#f3f7fb"), stroke: (left: 2.5pt + xanh), inset: (x: 9pt, y: 7pt), text(size: 9.5pt)[
    *Cho biết:* $k = 1\/(4 pi epsilon_0) = 9 times 10^9 thin "N" dot "m"^2\/"C"^2$; $epsilon_0 = 8.85 times 10^(-12) thin "F/m"$; $e = 1.6 times 10^(-19) thin "C"$; $m_e = 9.1 times 10^(-31) thin "kg"$; $m_p = 1.67 times 10^(-27) thin "kg"$. Gốc điện thế ở vô cùng nếu không nói khác.
  ])
  block(below: 12pt, context {
    let khoa = vp-sol-store.final().slice((so - 1) * 10, so * 10).map(it => it.ans)
    table(
      columns: (auto,) + (1fr,) * 10, align: center + horizon, stroke: 0.5pt + luma(65%), inset: 5pt,
      [*Câu*], ..range(1, 11).map(i => [*#i*]),
      if co-loi-giai { [*Đáp án*] } else { [*Chọn*] },
      ..khoa.map(a => if co-loi-giai { text(fill: do, weight: "bold", a) } else { v(8pt) }),
    )
  })
}
#let het = if not co-loi-giai { align(center, text(fill: luma(45%), size: 9.5pt)[— Hết —]) }

#dau-de(1)

#vp-question(
  [Điện tích $q_1 = +4.0 thin "μC"$ đặt cố định tại gốc tọa độ và $q_2 = -9.0 thin "μC"$ đặt cố định tại $x = 0.50 thin "m"$ trên trục $x$. Điện tích $+q$ đặt trên trục $x$ tại đâu thì lực điện tổng hợp tác dụng lên nó bằng không?],
  options: ($x = 1.0 thin "m"$, $x = 0.20 thin "m"$, $x = -1.0 thin "m"$, $x = -0.40 thin "m"$),
  ans: "C",
  sol: [
    Hai lực phải ngược chiều nhau. Ở giữa hai điện tích, cả hai lực lên $+q$ đều hướng về $q_2$ nên không thể triệt tiêu. Ở ngoài đoạn nối, điểm cần tìm phải gần điện tích có độ lớn nhỏ hơn, tức là bên trái $q_1$: $x = -d$ với $d > 0$.
    $ (k q_1 q) / d^2 = (k abs(q_2) q) / (d + 0.50)^2 quad => quad (d + 0.50) / d = sqrt(9.0 / 4.0) = 1.5 quad => quad d = 1.0 thin "m". $
    Vậy $x = -1.0 thin "m"$. *Chọn C.*

    _Bẫy:_ $x = 0.20 thin "m"$ cho hai lực bằng độ lớn nhưng cùng chiều; $x = -0.40 thin "m"$ là do quên bình phương khoảng cách.
  ],
)

#vp-question(
  [Ba điện tích điểm $q_1 = 6.0 thin "nC"$, $q_2 = -6.0 thin "nC"$, $q_3 = 3.0 thin "nC"$ đặt tại ba đỉnh của tam giác vuông cân có cạnh góc vuông $a = 2.0 thin "cm"$ như hình. Lực điện tổng hợp tác dụng lên $q_3$ có độ lớn bằng],
  options: ($2.0 times 10^(-4) thin "N"$, $3.0 times 10^(-4) thin "N"$, $5.7 times 10^(-4) thin "N"$, $6.1 times 10^(-4) thin "N"$),
  ans: "B", image: fig(tn-1-2-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    Chọn $O x$ hướng sang phải, $O y$ hướng lên, $q_1$ ở gốc. $q_1$ đẩy $q_3$ theo phương $45 degree$, khoảng cách $a sqrt(2)$; $q_2$ hút $q_3$ theo chiều $-x$, khoảng cách $a$.
    #fig(tn-1-2-giai)
    Đặt $ F_0 = (k q_1 q_3) / a^2 = (9 times 10^9 times 6 times 10^(-9) times 3 times 10^(-9)) / (0.02)^2 = 4.05 times 10^(-4) thin "N". $
    Khi đó $F_2 = F_0$ và $F_1 = F_0\/2$, nên
    $ F_x = F_0 / 2 cos 45 degree - F_0 = -0.646 F_0, quad F_y = F_0 / 2 sin 45 degree = 0.354 F_0, $
    $ F = F_0 sqrt(0.646^2 + 0.354^2) = 0.737 F_0 approx 3.0 times 10^(-4) thin "N". $
    *Chọn B.*

    _Bẫy:_ $5.7 times 10^(-4) thin "N"$ là do coi $q_2$ đẩy $q_3$; $6.1 times 10^(-4)$ và $2.0 times 10^(-4) thin "N"$ là do cộng hoặc trừ độ lớn mà không cộng vector.
  ],
)

#vp-question(
  [Một thanh thẳng dài $l = 10 thin "cm"$ tích điện đều với điện tích tổng cộng $Q = 12 thin "nC"$. Cường độ điện trường tại điểm $P$ trên đường kéo dài của thanh, cách đầu gần của thanh $a = 5.0 thin "cm"$, có độ lớn bằng],
  options: ($4.8 thin "kV/m"$, $7.2 thin "kV/m"$, $10.8 thin "kV/m"$, $14.4 thin "kV/m"$),
  ans: "D", image: fig(tn-1-3-de), image-ratio: 0.5, image-scope: "full",
  sol: [
    Chia thanh thành các đoạn $dif x$ mang $dif q = lambda dif x$ với $lambda = Q\/l$, $x$ là khoảng cách từ đoạn đó đến $P$ ($a <= x <= a + l$). Mọi $dif arrow(E)$ cùng chiều nên cộng trực tiếp độ lớn.
    #fig(tn-1-3-giai)
    $ E = integral_a^(a + l) (k lambda dif x) / x^2 = k lambda (1 / a - 1 / (a + l)) = (k lambda l) / (a (a + l)) = (k Q) / (a (a + l)). $
    $ E = (9 times 10^9 times 12 times 10^(-9)) / (0.05 times 0.15) = 1.44 times 10^4 thin "V/m" = 14.4 thin "kV/m". $
    *Chọn D.*

    _Bẫy:_ $10.8 thin "kV/m"$ là do gom cả $Q$ về trung điểm thanh ($r = 10 thin "cm"$); $4.8 thin "kV/m"$ là do gom về đầu xa.
  ],
)

#vp-question(
  [Ba điện tích $q_1 = 2.0 thin "μC"$, $q_2 = -4.0 thin "μC"$, $q_3 = 3.0 thin "μC"$ được giữ ở ba đỉnh của tam giác đều cạnh $0.30 thin "m"$. Thế năng tương tác điện của hệ bằng],
  options: ($-0.42 thin "J"$, $-0.84 thin "J"$, $+0.42 thin "J"$, $+0.78 thin "J"$),
  ans: "A",
  sol: [
    Thế năng của hệ là tổng thế năng của từng cặp, mỗi cặp chỉ tính một lần:
    $ W = k / a (q_1 q_2 + q_2 q_3 + q_1 q_3). $
    Tổng các tích: $q_1 q_2 + q_2 q_3 + q_1 q_3 = (-8 - 12 + 6) times 10^(-12) = -14 times 10^(-12) thin "C"^2$.
    $ W = (9 times 10^9) / 0.30 times (-14 times 10^(-12)) = -0.42 thin "J". $
    *Chọn A.*

    _Bẫy:_ $-0.84 thin "J"$ là do tính mỗi cặp hai lần; $+0.78 thin "J"$ là do bỏ dấu các điện tích.
  ],
)

#vp-question(
  [Một vành khuyên phẳng, bán kính trong $a = 5.0 thin "cm"$, bán kính ngoài $b = 16 thin "cm"$, tích điện đều với mật độ điện mặt $sigma = 17.7 thin "nC/m"^2$. Điện thế tại điểm $P$ trên trục của vành khuyên, cách tâm $O$ một đoạn $z = 12 thin "cm"$, bằng],
  options: ($35 thin "V"$, $70 thin "V"$, $80 thin "V"$, $140 thin "V"$),
  ans: "B", image: fig(tn-1-5-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    Chia vành khuyên thành các vành tròn mảnh bán kính $s$, bề rộng $dif s$, mang điện tích $dif q = sigma dot 2 pi s dif s$. Mọi điểm của một vành cách $P$ đúng $sqrt(s^2 + z^2)$, nên
    $ dif V = (k dif q) / sqrt(s^2 + z^2) = sigma / (2 epsilon_0) (s dif s) / sqrt(s^2 + z^2). $
    $ V = sigma / (2 epsilon_0) integral_a^b (s dif s) / sqrt(s^2 + z^2) = sigma / (2 epsilon_0) [sqrt(s^2 + z^2)]_a^b = sigma / (2 epsilon_0) (sqrt(b^2 + z^2) - sqrt(a^2 + z^2)). $
    Thay số: $sigma\/(2 epsilon_0) = 17.7 times 10^(-9) \/ (2 times 8.85 times 10^(-12)) = 1000 thin "V/m"$; $sqrt(b^2 + z^2) = 20 thin "cm"$; $sqrt(a^2 + z^2) = 13 thin "cm"$.
    $ V = 1000 (0.20 - 0.13) = 70 thin "V". $
    *Chọn B.*

    _Bẫy:_ $80 thin "V"$ là điện thế của cả đĩa bán kính $b$, chưa trừ phần khoét; $140 thin "V"$ là do quên chia $2$.
  ],
)

#vp-question(
  [Một thanh dài $L = 20 thin "cm"$ nằm trên trục $x$ từ $x = 0$ đến $x = L$, tích điện không đều với mật độ điện dài $lambda = alpha x$, $alpha = 100 thin "nC/m"^2$. Điện thế tại điểm $A$ trên trục $x$, ở bên trái gốc $O$ và cách $O$ một đoạn $d = 10 thin "cm"$, bằng],
  options: ($60 thin "V"$, $77 thin "V"$, $81 thin "V"$, $90 thin "V"$),
  ans: "C", image: fig(tn-1-6-de), image-ratio: 0.5, image-scope: "full",
  sol: [
    Đoạn $dif x$ tại $x$ mang $dif q = alpha x dif x$ và cách $A$ một khoảng $d + x$:
    $ V = integral_0^L (k alpha x dif x) / (d + x) = k alpha integral_0^L (1 - d / (d + x)) dif x = k alpha [L - d ln ((d + L) / d)]. $
    Thay số: $k alpha = 9 times 10^9 times 100 times 10^(-9) = 900 thin "V/m"$; $ln (0.30\/0.10) = ln 3 = 1.0986$.
    $ V = 900 (0.20 - 0.10 times 1.0986) = 900 times 0.0901 approx 81 thin "V". $
    *Chọn C.*

    _Bẫy:_ $Q = alpha L^2\/2 = 2 thin "nC"$; gom $Q$ về trung điểm thanh được $90 thin "V"$, về trọng tâm điện tích ($x = 2L\/3$) được $77 thin "V"$, về đầu xa được $60 thin "V"$. Cả ba đều chỉ là gần đúng.
  ],
)

#vp-question(
  [Điện tích điểm $Q = 5.31 thin "nC"$ đặt trên đường thẳng vuông góc với một hình vuông cạnh $a$ và đi qua tâm hình vuông, cách tâm một đoạn $a\/2$. Độ lớn điện thông qua hình vuông bằng],
  options: ($100 thin "V" dot "m"$, $150 thin "V" dot "m"$, $300 thin "V" dot "m"$, $600 thin "V" dot "m"$),
  ans: "A", image: fig(tn-1-7-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    Dựng thêm năm hình vuông bằng hình vuông đã cho để được một hình lập phương cạnh $a$. $Q$ cách mặt đáy $a\/2$ nên nằm đúng tâm hình lập phương.
    #fig(tn-1-7-giai)
    Theo định luật Gauss, điện thông qua cả sáu mặt là $Q\/epsilon_0$. Do đối xứng, sáu mặt nhận điện thông bằng nhau:
    $ Phi = Q / (6 epsilon_0) = (5.31 times 10^(-9)) / (6 times 8.85 times 10^(-12)) = 600 / 6 = 100 thin "V" dot "m". $
    *Chọn A.*

    _Bẫy:_ $300 thin "V" dot "m"$ ($Q\/2 epsilon_0$) chỉ đúng với mặt phẳng rộng vô hạn.
  ],
)

#vp-question(
  [Một quả cầu kim loại đặc bán kính $R_1 = 2.0 thin "cm"$ mang điện tích $q_1 = +4.0 thin "nC"$, đặt đồng tâm trong một vỏ cầu kim loại bán kính trong $R_2 = 5.0 thin "cm"$, bán kính ngoài $R_3 = 6.0 thin "cm"$. Điện tích tổng cộng của vỏ là $q_2 = -10 thin "nC"$. Điện tích trên mặt ngoài của vỏ và cường độ điện trường tại điểm cách tâm $10 thin "cm"$ là],
  options: (
    [$-10 thin "nC"$; $9.0 thin "kV/m"$, hướng vào tâm],
    [$-14 thin "nC"$; $12.6 thin "kV/m"$, hướng vào tâm],
    [$-6.0 thin "nC"$; $5.4 thin "kV/m"$, hướng ra xa tâm],
    [$-6.0 thin "nC"$; $5.4 thin "kV/m"$, hướng vào tâm],
  ),
  ans: "D", image: fig(tn-1-8-de), image-ratio: 0.45,
  sol: [
    Xét mặt Gauss cầu nằm trong lớp kim loại của vỏ ($R_2 < r < R_3$), tại đó $E = 0$ nên điện tích bên trong mặt Gauss bằng không:
    $ q_1 + q_"trong" = 0 quad => quad q_"trong" = -q_1 = -4.0 thin "nC". $
    #fig(tn-1-8-giai)
    Điện tích của vỏ được bảo toàn: $q_"ngoài" = q_2 - q_"trong" = -10 - (-4.0) = -6.0 thin "nC"$.

    Với $r = 10 thin "cm" > R_3$, mặt Gauss chứa toàn bộ điện tích $q_1 + q_2 = -6.0 thin "nC"$:
    $ E = (k abs(q_1 + q_2)) / r^2 = (9 times 10^9 times 6.0 times 10^(-9)) / (0.10)^2 = 5.4 times 10^3 thin "V/m". $
    Điện tích bên trong âm nên $arrow(E)$ hướng vào tâm. *Chọn D.*
  ],
)

#vp-question(
  [Cho mạch điện như hình: $C_1 = 1.0 thin "μF"$, $C_2 = 2.0 thin "μF"$, $C_3 = 3.0 thin "μF"$, $C_4 = 4.0 thin "μF"$, $U = 24 thin "V"$. Các tụ ban đầu chưa tích điện, sau đó khóa $K$ đóng và mạch được nối vào nguồn. Điện tích của tụ $C_1$ bằng],
  options: ($9.6 thin "μC"$, $14.4 thin "μC"$, $16.0 thin "μC"$, $24.0 thin "μC"$),
  ans: "B", image: fig(tn-1-9-de), image-ratio: 0.5, image-scope: "full",
  sol: [
    Khi $K$ đóng, $M$ và $N$ cùng điện thế: $C_1$ song song với $C_3$, $C_2$ song song với $C_4$, hai nhóm mắc nối tiếp.
    $ C_13 = 1 + 3 = 4 thin "μF", quad C_24 = 2 + 4 = 6 thin "μF", quad C = (4 times 6) / (4 + 6) = 2.4 thin "μF". $
    Điện tích của mỗi nhóm: $Q = C U = 2.4 times 24 = 57.6 thin "μC"$. Hiệu điện thế trên $C_1$:
    $ U_13 = Q / C_13 = 57.6 / 4 = 14.4 thin "V" quad => quad Q_1 = C_1 U_13 = 1.0 times 14.4 = 14.4 thin "μC". $
    *Chọn B.*

    _Bẫy:_ $16 thin "μC"$ là kết quả khi $K$ mở ($C_1$ nối tiếp $C_2$); $9.6 thin "μC"$ là do lấy nhầm hiệu điện thế của nhóm $C_2$, $C_4$.
  ],
)

#vp-question(
  [Tụ phẳng không khí có điện dung $C_0 = 100 thin "pF"$ được tích điện đến hiệu điện thế $60 thin "V"$ rồi *ngắt khỏi nguồn*. Sau đó lấp đầy khoảng giữa hai bản bằng điện môi có $kappa = 3.0$. Năng lượng của tụ lúc này bằng],
  options: ($540 thin "nJ"$, $180 thin "nJ"$, $60 thin "nJ"$, $20 thin "nJ"$),
  ans: "C",
  sol: [
    Tụ đã ngắt khỏi nguồn nên điện tích không đổi:
    $ Q = C_0 U_0 = 100 times 10^(-12) times 60 = 6.0 times 10^(-9) thin "C". $
    Điện dung tăng $kappa$ lần: $C = kappa C_0 = 300 thin "pF"$. Năng lượng:
    $ W = Q^2 / (2 C) = (6.0 times 10^(-9))^2 / (2 times 300 times 10^(-12)) = 6.0 times 10^(-8) thin "J" = 60 thin "nJ". $
    Năng lượng giảm $kappa$ lần so với $W_0 = 180 thin "nJ"$. *Chọn C.*

    _Bẫy:_ $540 thin "nJ"$ là trường hợp vẫn nối với nguồn ($U$ không đổi); $20 thin "nJ"$ là do giảm $kappa^2$ lần.
  ],
)

#het
#pagebreak()

#dau-de(2)

#vp-question(
  [Hai quả cầu nhỏ giống nhau, mỗi quả có khối lượng $10 thin "g"$, được treo vào cùng một điểm bằng hai sợi dây mảnh dài $L = 60 thin "cm"$. Khi được tích cùng điện tích $q$, mỗi dây lệch góc $theta = 30 degree$ so với phương thẳng đứng. Lấy $g = 10 thin "m/s"^2$. Độ lớn của $q$ bằng],
  options: ($2.63 thin "μC"$, $1.52 thin "μC"$, $1.41 thin "μC"$, $0.76 thin "μC"$),
  ans: "B", image: fig(ve-de-hai-cau-1-18), image-ratio: 0.42, image-scope: "full",
  sol: [
    Mỗi quả cầu cân bằng dưới ba lực: trọng lực $m arrow(g)$, lực căng $arrow(T)$ và lực đẩy điện $arrow(F)_e$ nằm ngang.
    #fig(ve-giai-hai-cau-1-18)
    $ T cos theta = m g, quad T sin theta = F_e quad => quad F_e = m g tan theta. $
    Khoảng cách hai quả cầu: $r = 2 L sin theta = 2 times 0.60 times 0.5 = 0.60 thin "m"$. Do đó
    $ (k q^2) / r^2 = m g tan theta quad => quad q = r sqrt((m g tan theta) / k) = 0.60 sqrt((0.010 times 10 times 0.577) / (9 times 10^9)) approx 1.52 times 10^(-6) thin "C". $
    *Chọn B.*

    _Bẫy:_ $0.76 thin "μC"$ là do lấy $r = L sin theta$; $1.41 thin "μC"$ là do dùng $sin theta$ thay cho $tan theta$.
  ],
)

#vp-question(
  [Một electron bay với vận tốc $v_0 = 1.6 times 10^7 thin "m/s"$ vào chính giữa hai bản phẳng dài $L_1 = 4.0 thin "cm"$, song song với hai bản. Điện trường giữa hai bản đều, $E = 2.0 times 10^3 thin "V/m"$, ngoài hai bản bằng không. Màn đặt cách mép ra của hai bản $L_2 = 12 thin "cm"$. Electron không chạm bản; bỏ qua trọng lực. Độ lệch $y$ của electron trên màn bằng],
  options: ($1.1 thin "mm"$, $6.6 thin "mm"$, $7.7 thin "mm"$, $8.8 thin "mm"$),
  ans: "C", image: fig(tn-2-2-de), image-ratio: 0.55, image-scope: "full",
  sol: [
    *Trong tụ.* Electron bị đẩy về bản dương với gia tốc
    $ a = (e E) / m_e = (1.6 times 10^(-19) times 2.0 times 10^3) / (9.1 times 10^(-31)) = 3.52 times 10^14 thin "m/s"^2. $
    Thời gian bay qua tụ $t = L_1\/v_0 = 2.5 times 10^(-9) thin "s"$. Khi ra khỏi tụ:
    $ y_1 = 1 / 2 a t^2 = 1.1 thin "mm", quad tan theta = (a t) / v_0 = (8.79 times 10^5) / (1.6 times 10^7) = 0.0549. $
    *Ngoài tụ.* Electron chuyển động thẳng đều, lệch thêm $y_2 = L_2 tan theta = 6.6 thin "mm"$. Tổng cộng:
    $ y = y_1 + y_2 = tan theta (L_1 / 2 + L_2) = 0.0549 times 0.14 = 7.7 times 10^(-3) thin "m". $
    #fig(tn-2-2-giai)
    Tiếp tuyến lúc ra kéo ngược lại đi qua trung điểm của hai bản, nên có thể dùng ngay $L_1\/2 + L_2$. *Chọn C.*

    _Bẫy:_ $1.1 thin "mm"$ là độ lệch lúc ra khỏi tụ; $6.6 thin "mm"$ là riêng phần ngoài tụ; $8.8 thin "mm"$ là do dùng $L_1 + L_2$.
  ],
)

#vp-question(
  [Một nửa vòng tròn tâm $O$ bán kính $a = 3.0 thin "cm"$. Điện tích $+Q$ phân bố đều trên nửa bên trái, $-Q$ phân bố đều trên nửa bên phải, $Q = 2.0 thin "nC"$. Cường độ điện trường tại $O$ có độ lớn bằng],
  options: ($0$, $12.7 thin "kV/m"$, $18.0 thin "kV/m"$, $25.5 thin "kV/m"$),
  ans: "D", image: fig(ve-de-ban-nguyet-1-13), image-ratio: 0.5, image-scope: "full",
  sol: [
    Mỗi phần tư vòng tròn dài $pi a\/2$ nên $lambda = 2 Q\/(pi a)$. Xét cặp phần tử mang điện tích $dif q$ dương và âm đối xứng qua $O y$, bán kính nối với $O$ hợp với $O x$ góc $theta$.
    #fig(ve-giai-ban-nguyet-1-13)
    Thành phần theo $y$ triệt tiêu từng cặp, thành phần theo $x$ cùng chiều $+x$. Với $dif q = lambda a dif theta$:
    $ E = 2 integral_0^(pi\/2) (k lambda a dif theta) / a^2 cos theta = (2 k lambda) / a [sin theta]_0^(pi\/2) = (2 k lambda) / a = (4 k Q) / (pi a^2). $
    $ E = (4 times 9 times 10^9 times 2.0 times 10^(-9)) / (pi (0.030)^2) approx 2.55 times 10^4 thin "V/m" = 25.5 thin "kV/m". $
    *Chọn D.*

    _Bẫy:_ $18.0 thin "kV/m"$ là trường của một phần tư vòng tròn; $12.7 thin "kV/m"$ là thành phần $x$ của một phần tư.
  ],
)

#vp-question(
  [Điện thế trong một vùng không gian là $V = 2 x^2 y^2 + 3 x y z$ ($V$ tính bằng vôn; $x$, $y$, $z$ tính bằng mét). Vector cường độ điện trường tại điểm $(1; 2; -1)$, tính bằng $"V/m"$, là],
  options: (
    $(-10; -5; -6)$,
    $(10; 5; 6)$,
    $(-22; -11; -6)$,
    $(-10; -5; 6)$,
  ),
  ans: "A",
  sol: [
    Dùng $arrow(E) = -"grad" V$, tức là lấy đạo hàm riêng theo từng tọa độ rồi đổi dấu:
    $ E_x = -(partial V) / (partial x) = -(4 x y^2 + 3 y z), quad E_y = -(partial V) / (partial y) = -(4 x^2 y + 3 x z), quad E_z = -(partial V) / (partial z) = -3 x y. $
    Tại $x = 1$, $y = 2$, $z = -1$:
    $ E_x = -(16 - 6) = -10, quad E_y = -(8 - 3) = -5, quad E_z = -6 quad ("V/m"). $
    *Chọn A.*

    _Bẫy:_ $(10; 5; 6)$ là do quên dấu trừ; $(-22; -11; -6)$ là do thay $z = +1$.
  ],
)

#vp-question(
  [Một thanh mảnh nằm trên trục $z$ từ $z = -d$ đến $z = d$ với $d = 9.0 thin "cm"$, tích điện đều, điện tích $Q = 2.0 thin "nC"$. Một electron được thả không vận tốc đầu tại $z = 4d$. Tốc độ của nó khi tới $z = 3d$ bằng],
  options: ($1.79 times 10^6 thin "m/s"$, $2.42 times 10^6 thin "m/s"$, $2.53 times 10^6 thin "m/s"$, $4.94 times 10^6 thin "m/s"$),
  ans: "C", image: fig(ve-de-thanh-truc-z-2-9), image-ratio: 0.52,
  sol: [
    *Điện thế trên trục* ($z > d$), với $lambda = Q\/2d$, phần tử tại $s$ cách điểm xét $z - s$:
    $ V(z) = integral_(-d)^d (k lambda dif s) / (z - s) = (k Q) / (2 d) ln ((z + d) / (z - d)). $
    Hệ số $k Q\/2d = 9 times 10^9 times 2.0 times 10^(-9) \/ 0.18 = 100 thin "V"$. Do đó
    $ V(3d) - V(4d) = 100 (ln (4 / 2) - ln (5 / 3)) = 100 ln 1.2 = 18.2 thin "V". $
    *Bảo toàn năng lượng* với điện tích $-e$:
    $ 1 / 2 m_e v^2 = e [V(3d) - V(4d)] quad => quad v = sqrt((2 times 1.6 times 10^(-19) times 18.2) / (9.1 times 10^(-31))) approx 2.53 times 10^6 thin "m/s". $
    *Chọn C.*

    _Bẫy:_ $2.42 times 10^6$ là do coi thanh như điện tích điểm ở $O$; $1.79 times 10^6$ là do quên hệ số $2$; $4.94 times 10^6$ là do chỉ dùng $V(3d)$.
  ],
)

#vp-question(
  [Hai vỏ cầu kim loại mỏng đồng tâm có bán kính $R_1 = 2.0 thin "cm"$ và $R_2 = 6.0 thin "cm"$, mang điện tích lần lượt $q_1 = +4.0 thin "nC"$ và $q_2 = -9.0 thin "nC"$. Điện thế tại điểm cách tâm $4.0 thin "cm"$ bằng],
  options: ($-1125 thin "V"$, $-450 thin "V"$, $-750 thin "V"$, $+900 thin "V"$),
  ans: "B", image: fig(tn-2-6-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Cộng điện thế của từng vỏ. Vỏ cầu tích điện đều bán kính $R$ cho $V = k q\/r$ ở ngoài vỏ và $V = k q\/R$ ở mọi điểm trong vỏ.

    Điểm xét có $R_1 < r < R_2$: nằm ngoài vỏ $1$ và trong vỏ $2$, nên
    $ V = (k q_1) / r + (k q_2) / R_2 = 9 times 10^9 ((4.0 times 10^(-9)) / 0.040 - (9.0 times 10^(-9)) / 0.060) = 900 - 1350 = -450 thin "V". $
    *Chọn B.*

    _Bẫy:_ $+900 thin "V"$ là do bỏ qua vỏ ngoài (trường của vỏ ngoài bằng không ở đây nhưng điện thế thì không); $-1125 thin "V"$ là do lấy $k (q_1 + q_2)\/r$.
  ],
)

#vp-question(
  [Một hình trụ đặc rất dài, bán kính $R = 4.0 thin "cm"$, tích điện đều với mật độ điện khối $rho = 8.85 times 10^(-7) thin "C/m"^3$. Cường độ điện trường tại điểm cách trục hình trụ $10 thin "cm"$ bằng],
  options: ($800 thin "V/m"$, $1600 thin "V/m"$, $2000 thin "V/m"$, $5000 thin "V/m"$),
  ans: "A",
  sol: [
    Do đối xứng trụ, $arrow(E)$ hướng theo bán kính. Chọn mặt Gauss là hình trụ đồng trục, bán kính $r > R$, dài $h$. Điện thông qua hai đáy bằng không.
    #fig(tn-2-7-giai)
    Điện tích bên trong chỉ nằm trong phần trụ bán kính $R$: $q_"trong" = rho pi R^2 h$. Định luật Gauss:
    $ E dot 2 pi r h = (rho pi R^2 h) / epsilon_0 quad => quad E = (rho R^2) / (2 epsilon_0 r). $
    $ E = (8.85 times 10^(-7) times (0.040)^2) / (2 times 8.85 times 10^(-12) times 0.10) = 800 thin "V/m". $
    *Chọn A.*

    _Bẫy:_ $5000 thin "V/m"$ là do dùng công thức bên trong $E = rho r\/2 epsilon_0$; $2000 thin "V/m"$ là giá trị tại mặt trụ; $1600 thin "V/m"$ là do quên chia $2$.
  ],
)

#vp-question(
  [Một quả cầu bán kính $R = 10 thin "cm"$ tích điện không đều với mật độ điện khối $rho = rho_s r\/R$, $rho_s = 3.54 times 10^(-6) thin "C/m"^3$. Cường độ điện trường tại điểm cách tâm $r = 5.0 thin "cm"$ bằng],
  options: ($6.67 thin "kV/m"$, $5.00 thin "kV/m"$, $3.33 thin "kV/m"$, $2.50 thin "kV/m"$),
  ans: "D",
  sol: [
    Mật độ điện thay đổi theo $r$ nên phải tích phân để có điện tích bên trong mặt Gauss bán kính $r < R$. Lớp cầu bán kính $s$, bề dày $dif s$ có thể tích $4 pi s^2 dif s$:
    $ q_"trong" = integral_0^r (rho_s s) / R dot 4 pi s^2 dif s = (4 pi rho_s) / R dot r^4 / 4 = (pi rho_s r^4) / R. $
    $ E dot 4 pi r^2 = q_"trong" / epsilon_0 quad => quad E = (rho_s r^2) / (4 epsilon_0 R) = (3.54 times 10^(-6) times (0.050)^2) / (4 times 8.85 times 10^(-12) times 0.10) = 2.50 times 10^3 thin "V/m". $
    *Chọn D.*

    _Bẫy:_ $3.33 thin "kV/m"$ là do lấy $rho(r)$ tại điểm đó thay vào công thức $rho r\/3 epsilon_0$ của quả cầu đều; $6.67 thin "kV/m"$ là do thay thẳng $rho_s$.
  ],
)

#vp-question(
  [Một cáp đồng trục dài $2.0 thin "m"$ gồm lõi bán kính $1.0 thin "mm"$ và vỏ dẫn mỏng bán kính $5.0 thin "mm"$, giữa chúng lấp đầy điện môi có $kappa = 2.3$. Bỏ qua hiệu ứng ở hai đầu cáp. Điện dung của cáp bằng],
  options: ($366 thin "pF"$, $318 thin "pF"$, $159 thin "pF"$, $69 thin "pF"$),
  ans: "C",
  sol: [
    Lõi mang điện tích $+Q$ trên chiều dài $L$. Định luật Gauss cho mặt trụ bán kính $r$ ($a < r < b$):
    $ E = Q / (2 pi kappa epsilon_0 L r) quad => quad U = integral_a^b E dif r = Q / (2 pi kappa epsilon_0 L) ln (b / a). $
    $ C = Q / U = (2 pi kappa epsilon_0 L) / (ln (b\/a)) = (2 pi times 2.3 times 8.85 times 10^(-12) times 2.0) / (ln 5) = (2.558 times 10^(-10)) / 1.609 approx 1.59 times 10^(-10) thin "F". $
    *Chọn C.*

    _Bẫy:_ $69 thin "pF"$ là do quên $kappa$; $366 thin "pF"$ là do dùng $log_10$ thay cho $ln$; $318 thin "pF"$ là do lấy $4 pi$ thay cho $2 pi$.
  ],
)

#vp-question(
  [Tụ phẳng không khí có khoảng cách hai bản $d$ và điện dung $C_0 = 18 thin "pF"$. Đưa vào sát một bản một tấm điện môi dày $d\/3$, $kappa = 4.0$, diện tích bằng diện tích bản. Điện dung của tụ lúc này bằng],
  options: ($24 thin "pF"$, $36 thin "pF"$, $54 thin "pF"$, $72 thin "pF"$),
  ans: "A", image: fig(ve-de-tu-lop-4-8), image-ratio: 0.5, image-scope: "full",
  sol: [
    Mặt phân cách là mặt đẳng thế nên có thể coi tụ gồm hai tụ nối tiếp: lớp điện môi dày $d\/3$ và lớp không khí dày $2d\/3$.
    $ C_1 = (kappa epsilon_0 A) / (d\/3) = 3 kappa C_0 = 216 thin "pF", quad C_2 = (epsilon_0 A) / (2 d\/3) = 3 / 2 C_0 = 27 thin "pF". $
    $ C = (C_1 C_2) / (C_1 + C_2) = (216 times 27) / 243 = 24 thin "pF". $
    Dạng tổng quát: $C = 3 kappa C_0\/(2 kappa + 1) = 12 C_0\/9$, cũng cho $24 thin "pF"$. *Chọn A.*

    _Bẫy:_ $36 thin "pF"$ là do coi hai phần mắc song song; $72 thin "pF"$ là trường hợp lấp đầy điện môi.
  ],
)

#het
#pagebreak()

#dau-de(3)

#vp-question(
  [Trong thí nghiệm Millikan, một giọt dầu hình cầu bán kính $1.64 thin "μm"$, khối lượng riêng $851 thin "kg/m"^3$, nằm cân bằng trong điện trường đều thẳng đứng $E = 2.4 times 10^5 thin "V/m"$. Lấy $g = 9.8 thin "m/s"^2$, bỏ qua lực đẩy Archimedes. Số electron thừa trên giọt dầu bằng],
  options: ($3$, $4$, $5$, $8$),
  ans: "B",
  sol: [
    Giọt dầu cân bằng khi lực điện bằng trọng lực: $q E = m g$. Khối lượng giọt dầu:
    $ m = rho dot 4 / 3 pi r^3 = 851 times 4 / 3 pi (1.64 times 10^(-6))^3 = 1.57 times 10^(-14) thin "kg". $
    $ q = (m g) / E = (1.57 times 10^(-14) times 9.8) / (2.4 times 10^5) = 6.42 times 10^(-19) thin "C" quad => quad n = q / e = (6.42 times 10^(-19)) / (1.6 times 10^(-19)) approx 4. $
    *Chọn B.*

    _Bẫy:_ $n = 3$ là do quên hệ số $4\/3$ trong thể tích hình cầu.
  ],
)

#vp-question(
  [Proton được bắn với tốc độ $v_0 = 1.2 times 10^4 thin "m/s"$ lên phía trên mặt phẳng ngang, vào vùng điện trường đều $E = 900 thin "N/C"$ hướng thẳng đứng xuống dưới. Mục tiêu nằm trên mặt phẳng ngang, cách điểm bắn $R = 1.2 thin "mm"$. Bỏ qua trọng lực. Các góc bắn $theta$ để proton trúng mục tiêu là],
  options: ([$46 degree$ và $44 degree$], [$36 degree$ và $54 degree$], [$11.5 degree$ và $78.5 degree$], [$23 degree$ và $67 degree$]),
  ans: "D", image: fig(ve-nem-proton-1-8), image-ratio: 0.58, image-scope: "full",
  sol: [
    Proton có gia tốc không đổi hướng xuống, chuyển động như vật bị ném xiên:
    $ a = (e E) / m_p = (1.6 times 10^(-19) times 900) / (1.67 times 10^(-27)) = 8.62 times 10^10 thin "m/s"^2. $
    Thời gian bay: $y = v_0 sin theta thin t - a t^2\/2 = 0$ cho $t = 2 v_0 sin theta\/a$. Tầm xa:
    $ R = v_0 cos theta dot t = (v_0^2 sin 2 theta) / a quad => quad sin 2 theta = (a R) / v_0^2 = (8.62 times 10^10 times 1.2 times 10^(-3)) / (1.2 times 10^4)^2 = 0.719. $
    Suy ra $2 theta = 46 degree$ hoặc $2 theta = 180 degree - 46 degree = 134 degree$, tức là $theta = 23 degree$ hoặc $theta = 67 degree$. *Chọn D.*

    _Bẫy:_ $46 degree$ là $2 theta$, chưa chia đôi. Hai góc bắn luôn phụ nhau.
  ],
)

#vp-question(
  [Một sợi dây thẳng dài $l = 16 thin "cm"$ tích điện đều với mật độ điện dài $lambda = 50 thin "nC/m"$. Cường độ điện trường tại điểm $M$ trên đường trung trực của dây, cách dây $y = 6.0 thin "cm"$, bằng],
  options: ($20 thin "kV/m"$, $15 thin "kV/m"$, $12 thin "kV/m"$, $7.2 thin "kV/m"$),
  ans: "C", image: fig(tn-3-3-de), image-ratio: 0.48, image-scope: "full",
  sol: [
    Hai phần tử đối xứng qua trung trực cho thành phần song song với dây triệt tiêu, chỉ còn thành phần vuông góc.
    #fig(tn-3-3-giai)
    Đặt $x = y tan theta$ thì $dif x = y dif theta\/cos^2 theta$ và $r = y\/cos theta$, nên
    $ dif E_y = (k lambda dif x) / r^2 cos theta = (k lambda) / y cos theta dif theta quad => quad E = (k lambda) / y integral_(-theta_0)^(theta_0) cos theta dif theta = (2 k lambda) / y sin theta_0. $
    Với $l\/2 = 8 thin "cm"$, $y = 6 thin "cm"$: khoảng cách từ $M$ đến đầu dây là $10 thin "cm"$ nên $sin theta_0 = 0.8$.
    $ E = (2 times 9 times 10^9 times 50 times 10^(-9)) / 0.060 times 0.8 = 1.2 times 10^4 thin "V/m" = 12 thin "kV/m". $
    *Chọn C.*

    _Bẫy:_ $15 thin "kV/m"$ là trường của dây dài vô hạn; $20 thin "kV/m"$ là do gom điện tích về trung điểm dây.
  ],
)

#vp-question(
  [Điện thế phụ thuộc $x$ như đồ thị. Một electron được thả không vận tốc đầu tại $x = 9 thin "cm"$ và chỉ chuyển động dọc trục $x$ dưới tác dụng của lực điện. Tốc độ của electron khi tới $x = 0$ bằng],
  options: ($3.2 times 10^6 thin "m/s"$, $4.6 times 10^6 thin "m/s"$, $5.9 times 10^6 thin "m/s"$, $7.0 times 10^6 thin "m/s"$),
  ans: "B", image: fig(tn-3-4-de), image-ratio: 0.58,
  sol: [
    Trên đoạn $5 thin "cm" < x < 9 thin "cm"$: $E_x = -Delta V\/Delta x = -(-60 - 40)\/0.04 = +2500 thin "V/m"$, nên electron chịu lực theo chiều $-x$ và đi về phía điện thế cao.
    - Từ $9 thin "cm"$ đến $5 thin "cm"$: $V$ tăng từ $-60$ lên $40 thin "V"$, electron tăng tốc, động năng đạt $100 thin "eV"$.
    - Từ $5 thin "cm"$ đến $2 thin "cm"$: $V$ không đổi, electron chuyển động đều.
    - Từ $2 thin "cm"$ đến $0$: $V$ giảm từ $40$ về $0$, electron chậm lại, mất $40 thin "eV"$ nhưng vẫn tới được $x = 0$.
    Lực điện là lực thế nên chỉ cần điện thế hai đầu:
    $ 1 / 2 m_e v^2 = e [V(0) - V(9 thin "cm")] = e times 60 thin "V" quad => quad v = sqrt((2 times 1.6 times 10^(-19) times 60) / (9.1 times 10^(-31))) approx 4.6 times 10^6 thin "m/s". $
    *Chọn B.*

    _Bẫy:_ $5.9 times 10^6 thin "m/s"$ là tốc độ lớn nhất (trên đoạn nằm ngang); $7.0 times 10^6 thin "m/s"$ là do cộng thêm $40 thin "eV"$ thay vì trừ.
  ],
)

#vp-question(
  [Một đĩa nhựa bán kính $R = 12 thin "cm"$ tích điện đều với mật độ điện mặt $sigma = 70.8 thin "nC/m"^2$. Người ta cắt bỏ ba phần tư đĩa. Điện thế do phần tư còn lại gây ra tại điểm $P$ trên trục của đĩa ban đầu, cách tâm $z = 5.0 thin "cm"$, bằng],
  options: ($80 thin "V"$, $130 thin "V"$, $160 thin "V"$, $320 thin "V"$),
  ans: "A", image: fig(ve-de-phan-tu-dia-2-17), image-ratio: 0.48, image-scope: "full",
  sol: [
    Điện thế của cả đĩa, chia thành các vành bán kính $s$, bề rộng $dif s$:
    $ V_"đĩa" = integral_0^R (k sigma 2 pi s dif s) / sqrt(s^2 + z^2) = sigma / (2 epsilon_0) (sqrt(R^2 + z^2) - z). $
    Bốn phần tư đĩa ở vị trí như nhau so với $P$ và điện thế cộng đại số (không cần xét hướng), nên mỗi phần tư đóng góp đúng $1\/4$:
    $ V = sigma / (8 epsilon_0) (sqrt(R^2 + z^2) - z) = (70.8 times 10^(-9)) / (8 times 8.85 times 10^(-12)) (0.13 - 0.05) = 1000 times 0.08 = 80 thin "V". $
    *Chọn A.*

    _Bẫy:_ $320 thin "V"$ là của cả đĩa; $130 thin "V"$ là do quên trừ $z$.
  ],
)

#vp-question(
  [Hai quả cầu kim loại bán kính $R_1 = 2.0 thin "cm"$ và $R_2 = 6.0 thin "cm"$ đặt rất xa nhau. Ban đầu quả cầu nhỏ mang điện tích $8.0 thin "nC"$, quả cầu lớn không mang điện. Nối hai quả cầu bằng dây dẫn mảnh. Khi cân bằng, cường độ điện trường sát mặt quả cầu nhỏ bằng],
  options: ($15 thin "kV/m"$, $18 thin "kV/m"$, $45 thin "kV/m"$, $90 thin "kV/m"$),
  ans: "C", image: fig(tn-3-6-de), image-ratio: 0.52, image-scope: "full",
  sol: [
    Sau khi nối, hai quả cầu cùng điện thế và tổng điện tích không đổi (bỏ qua điện tích trên dây):
    $ (k Q_1) / R_1 = (k Q_2) / R_2 quad => quad Q_2 = 3 Q_1, quad Q_1 + Q_2 = 8.0 thin "nC" quad => quad Q_1 = 2.0 thin "nC", space Q_2 = 6.0 thin "nC". $
    $ E_1 = (k Q_1) / R_1^2 = (9 times 10^9 times 2.0 times 10^(-9)) / (0.020)^2 = 4.5 times 10^4 thin "V/m" = 45 thin "kV/m". $
    *Chọn C.*

    _Bẫy:_ $90 thin "kV/m"$ là do chia đôi điện tích; $18 thin "kV/m"$ là do chia theo $R^2$; $15 thin "kV/m"$ là trường ở mặt quả cầu lớn ($E_1\/E_2 = R_2\/R_1 = 3$).
  ],
)

#vp-question(
  [Một quả cầu tâm $O$ bán kính $10 thin "cm"$ tích điện đều với mật độ điện khối $rho = 2.655 times 10^(-6) thin "C/m"^3$, bên trong có một hốc rỗng hình cầu tâm $O'$ bán kính $3.0 thin "cm"$, $O O' = 4.0 thin "cm"$. Cường độ điện trường tại điểm $P$ trong hốc, cách $O'$ một đoạn $1.6 thin "cm"$, bằng],
  options: ($0$, $1.6 thin "kV/m"$, $3.0 thin "kV/m"$, $4.0 thin "kV/m"$),
  ans: "D", image: fig(tn-3-7-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    Coi quả cầu có hốc là quả cầu đặc mật độ $rho$ tâm $O$ chồng với quả cầu nhỏ mật độ $-rho$ tâm $O'$ choán đúng chỗ hốc. Bên trong quả cầu đặc tích điện đều, định luật Gauss cho $arrow(E) = rho arrow(r)\/3 epsilon_0$.
    #fig(tn-3-7-giai)
    $ arrow(E)_P = (rho arrow(r)) / (3 epsilon_0) - (rho arrow(r)') / (3 epsilon_0) = rho / (3 epsilon_0) (arrow(r) - arrow(r)') = (rho arrow(a)) / (3 epsilon_0), quad arrow(a) = arrow(O O'). $
    Trường trong hốc là trường đều, không phụ thuộc vị trí $P$:
    $ E = (rho a) / (3 epsilon_0) = (2.655 times 10^(-6) times 0.040) / (3 times 8.85 times 10^(-12)) = 4.0 times 10^3 thin "V/m". $
    *Chọn D.*

    _Bẫy:_ $E = 0$ chỉ đúng khi hốc đồng tâm; $1.6$ và $3.0 thin "kV/m"$ là do thay $a$ bằng $O' P$ hoặc bán kính hốc.
  ],
)

#vp-question(
  [Trong miền $abs(z) <= 0.50 thin "m"$, điện thế là $V = 20 - 8 z^2$ ($V$ tính bằng vôn, $z$ tính bằng mét), với điện tích phân bố đều theo thể tích. Ngoài miền này không có điện tích và điện trường liên tục tại mặt biên. Mật độ điện khối trong miền và độ lớn cường độ điện trường ngoài miền là],
  options: (
    [$1.42 times 10^(-10) thin "C/m"^3$; $8 thin "V/m"$],
    [$1.42 times 10^(-10) thin "C/m"^3$; $16 thin "V/m"$],
    [$7.1 times 10^(-11) thin "C/m"^3$; $8 thin "V/m"$],
    [$7.1 times 10^(-11) thin "C/m"^3$; $4 thin "V/m"$],
  ),
  ans: "A",
  sol: [
    *Điện trường trong miền:* $E_z = -dif V\/dif z = 16 z$. Trường hướng ra xa mặt phẳng $z = 0$ nên điện tích dương.

    *Định luật Gauss:* chọn hình trụ có trục song song $O z$, đáy diện tích $S$, hai đáy tại $-z$ và $+z$. Điện thông qua mặt bên bằng không:
    $ 2 E S = (rho dot 2 z S) / epsilon_0 quad => quad E = (rho z) / epsilon_0 = 16 z quad => quad rho = 16 epsilon_0 = 1.42 times 10^(-10) thin "C/m"^3. $
    *Ngoài miền:* điện tích trong mặt Gauss không tăng nữa nên $E$ không đổi, bằng giá trị tại biên $z = 0.50 thin "m"$:
    $ E = 16 times 0.50 = 8 thin "V/m". $
    *Chọn A.*

    _Bẫy:_ $16 thin "V/m"$ là do thay $z = 1 thin "m"$; $7.1 times 10^(-11)$ là do quên hệ số $2$ khi lấy đạo hàm.
  ],
)

#vp-question(
  [Tụ cầu có bản trong bán kính $a = 2.0 thin "cm"$, bản ngoài bán kính $c = 6.0 thin "cm"$. Khoảng $a < r < b$ chứa điện môi $kappa_1 = 2.0$, khoảng $b < r < c$ chứa điện môi $kappa_2 = 6.0$, với $b = 3.0 thin "cm"$. Điện dung của tụ bằng],
  options: ($3.3 thin "pF"$, $10 thin "pF"$, $13 thin "pF"$, $53 thin "pF"$),
  ans: "B", image: fig(ve-de-tu-cau-4-9), image-ratio: 0.45, image-scope: "full",
  sol: [
    Bản trong mang $+Q$. Định luật Gauss trong mỗi lớp: $E = k Q\/(kappa r^2)$. Hiệu điện thế giữa hai bản:
    $ U = integral_a^b (k Q) / (kappa_1 r^2) dif r + integral_b^c (k Q) / (kappa_2 r^2) dif r = k Q [1 / kappa_1 (1 / a - 1 / b) + 1 / kappa_2 (1 / b - 1 / c)]. $
    Thay số: $1\/a - 1\/b = 50 - 33.33 = 16.67 thin "m"^(-1)$; $1\/b - 1\/c = 33.33 - 16.67 = 16.67 thin "m"^(-1)$.
    $ 1 / C = U / Q = 9 times 10^9 (16.67 / 2.0 + 16.67 / 6.0) = 9 times 10^9 times 11.11 = 1.0 times 10^11 thin "F"^(-1) quad => quad C = 10 thin "pF". $
    *Chọn B.*

    _Bẫy:_ $3.3 thin "pF"$ là khi không có điện môi; $13 thin "pF"$ là do lấy trung bình $kappa = 4$; $53 thin "pF"$ là do cộng như mắc song song.
  ],
)

#vp-question(
  [Một tụ phẳng không khí có bản dưới cố định, bản trên treo vào lò xo cách điện có độ cứng $k_0 = 10 thin "N/m"$. Diện tích mỗi bản là $100 thin "cm"^2$. Khi tích điện $plus.minus Q$ với $Q = 60 thin "nC"$ cho hai bản, lò xo dãn thêm một đoạn (so với lúc chưa tích điện) bằng],
  options: ($6.1 thin "mm"$, $4.1 thin "mm"$, $2.0 thin "mm"$, $1.0 thin "mm"$),
  ans: "C", image: fig(tn-3-10-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Bản dưới (mật độ $sigma = Q\/A$) tạo tại bản trên điện trường $E_1 = sigma\/2 epsilon_0$. Lực hút lên bản trên:
    $ F_e = Q E_1 = Q^2 / (2 epsilon_0 A) = (60 times 10^(-9))^2 / (2 times 8.85 times 10^(-12) times 100 times 10^(-4)) = 2.03 times 10^(-2) thin "N". $
    #fig(tn-3-10-giai)
    Phần lực đàn hồi tăng thêm $F_k = k_0 x$ cân bằng với lực hút (trọng lượng bản đã cân bằng từ trước). Lực này không phụ thuộc khoảng cách hai bản vì $Q$ không đổi:
    $ x = F_e / k_0 = Q^2 / (2 k_0 epsilon_0 A) = (2.03 times 10^(-2)) / 10 = 2.0 times 10^(-3) thin "m" = 2.0 thin "mm". $
    *Chọn C.*

    _Bẫy:_ $4.1 thin "mm"$ là do dùng $E = sigma\/epsilon_0$ (trường của cả hai bản; một bản không tự tác dụng lực lên chính nó).
  ],
)

#het
#pagebreak()

#dau-de(4, muc: "nâng cao")

#vp-question(
  [Hai quả cầu nhỏ giống nhau, khối lượng riêng $rho_1 = 1.6 times 10^3 thin "kg/m"^3$, tích điện bằng nhau, treo vào cùng một điểm bằng hai dây mảnh cách điện dài bằng nhau. Trong không khí, góc giữa hai dây là $alpha_1 = 90 degree$. Nhúng cả hệ vào một chất lỏng điện môi có khối lượng riêng $rho_2 = 0.80 times 10^3 thin "kg/m"^3$ thì góc này còn $alpha_2 = 60 degree$. Hằng số điện môi của chất lỏng bằng],
  options: ($2.3$, $3.5$, $4.0$, $6.9$),
  ans: "D", image: fig(scale(90%, reflow: true, ve-de-hai-cau-1-19)), image-ratio: 0.5, image-scope: "full",
  sol: [
    Gọi $l$ là chiều dài dây, $V_0$ là thể tích quả cầu. Khoảng cách hai quả cầu là $r = 2 l sin (alpha\/2)$.

    *Trong không khí:*
    $ tan alpha_1 / 2 = F_1 / P = (k q^2) / (4 l^2 sin^2 (alpha_1\/2)) dot 1 / (rho_1 V_0 g). $
    *Trong chất lỏng*, lực điện giảm $epsilon$ lần và có thêm lực đẩy Archimedes:
    $ tan alpha_2 / 2 = F_2 / (P - F_A) = (k q^2) / (4 epsilon l^2 sin^2 (alpha_2\/2)) dot 1 / ((rho_1 - rho_2) V_0 g). $
    #fig(ve-giai-hai-cau-1-19)
    Chia hai phương trình cho nhau để khử $q$, $l$, $V_0$:
    $ epsilon = rho_1 / (rho_1 - rho_2) dot (sin^2 (alpha_1\/2) tan (alpha_1\/2)) / (sin^2 (alpha_2\/2) tan (alpha_2\/2)) = 1.6 / 0.8 times (sin^2 45 degree tan 45 degree) / (sin^2 30 degree tan 30 degree) = 2 times 0.500 / 0.1443 approx 6.9. $
    *Chọn D.*

    _Bẫy:_ $3.5$ là do quên lực đẩy Archimedes; $2.3$ là do lấy $P + F_A$; $4.0$ là do coi $tan$ của hai góc bằng nhau.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Một vành mảnh bán kính $R = 10 thin "cm"$ được giữ cố định, tích điện đều $Q = +50 thin "nC"$. Một hạt khối lượng $m = 10 thin "mg"$, điện tích $q = -20 thin "nC"$ có thể trượt không ma sát dọc theo trục nằm ngang của vành. Kéo hạt lệch khỏi tâm $O$ một đoạn rất nhỏ so với $R$ rồi thả nhẹ. Chu kì dao động của hạt bằng],
  options: ($0.033 thin "s"$, $0.10 thin "s"$, $0.21 thin "s"$, $0.66 thin "s"$),
  ans: "C", image: fig(tn-4-2-de), image-ratio: 0.48, image-scope: "full",
  sol: [
    Tại điểm cách tâm $z$ trên trục vành, $E = k Q z\/(R^2 + z^2)^(3\/2)$. Vì $q < 0$ nên lực luôn kéo hạt về $O$.
    #fig(tn-4-2-giai)
    Khi $z << R$: $(R^2 + z^2)^(3\/2) approx R^3$, nên
    $ F approx -(k Q abs(q)) / R^3 z quad => quad z'' + omega^2 z = 0, quad omega = sqrt((k Q abs(q)) / (m R^3)). $
    $ omega = sqrt((9 times 10^9 times 50 times 10^(-9) times 20 times 10^(-9)) / (10 times 10^(-6) times (0.10)^3)) = 30 thin "rad/s" quad => quad T = (2 pi) / omega approx 0.21 thin "s". $
    *Chọn C.*

    _Bẫy:_ $0.033 thin "s"$ là $1\/omega$; $0.10 thin "s"$ là nửa chu kì; $0.66 thin "s"$ là do thay $R^3$ bằng $R^2$ (sai thứ nguyên).
  ],
)

#vp-question(
  [Hai thanh mảnh giống nhau, mỗi thanh dài $l = 10 thin "cm"$, tích điện đều với mật độ $lambda = 100 thin "nC/m"$, đặt trên cùng một đường thẳng, hai đầu gần nhau cách nhau $a = 5.0 thin "cm"$. Lực đẩy giữa hai thanh bằng],
  options: ($99 thin "μN"$, $53 thin "μN"$, $45 thin "μN"$, $40 thin "μN"$),
  ans: "B", image: fig(tn-4-3-de), image-ratio: 0.56, image-scope: "full",
  sol: [
    Thanh trái gây ra tại điểm cách đầu gần của nó đoạn $x$ điện trường $E = k lambda (1 / x - 1 / (x + l))$. Phần tử $dif q = lambda dif x$ của thanh phải chịu lực $dif F = E dif q$.
    #fig(tn-4-3-giai)
    $ F = k lambda^2 integral_a^(a + l) (1 / x - 1 / (x + l)) dif x = k lambda^2 [ln x / (x + l)]_a^(a + l) = k lambda^2 ln ((a + l)^2 / (a (a + 2 l))). $
    Thay số: $k lambda^2 = 9 times 10^9 times (10^(-7))^2 = 9.0 times 10^(-5) thin "N"$; $(a + l)^2 \/ [a (a + 2 l)] = 15^2 \/ (5 times 25) = 1.8$.
    $ F = 9.0 times 10^(-5) times ln 1.8 = 9.0 times 10^(-5) times 0.588 approx 5.3 times 10^(-5) thin "N" = 53 thin "μN". $
    *Chọn B.*

    _Bẫy:_ $99 thin "μN"$ là do bỏ số hạng $1\/(x + l)$; $45 thin "μN"$ là do gom một thanh về trung điểm; $40 thin "μN"$ là do gom cả hai.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Từ rất xa, một proton (khối lượng $m_p$, điện tích $+e$) bay với tốc độ $v_0 = 2.0 times 10^6 thin "m/s"$ thẳng vào một hạt $alpha$ (khối lượng $4 m_p$, điện tích $+2e$) đang đứng yên và *có thể chuyển động tự do*. Khoảng cách gần nhất giữa hai hạt bằng],
  options: ($3.4 times 10^(-14) thin "m"$, $8.6 times 10^(-14) thin "m"$, $1.4 times 10^(-13) thin "m"$, $1.7 times 10^(-13) thin "m"$),
  ans: "D",
  sol: [
    Khi gần nhau nhất, hai hạt có *cùng vận tốc* $u$ (khoảng cách không giảm nữa).
    #fig(tn-4-4-giai)
    Bảo toàn động lượng: $m_p v_0 = (m_p + 4 m_p) u$ nên $u = v_0\/5$. Bảo toàn năng lượng:
    $ 1 / 2 m_p v_0^2 = 1 / 2 (5 m_p) (v_0 / 5)^2 + (k dot e dot 2 e) / d quad => quad (2 k e^2) / d = 1 / 2 m_p v_0^2 (1 - 1 / 5) = 2 / 5 m_p v_0^2. $
    $ d = (5 k e^2) / (m_p v_0^2) = (5 times 9 times 10^9 times (1.6 times 10^(-19))^2) / (1.67 times 10^(-27) times (2.0 times 10^6)^2) approx 1.7 times 10^(-13) thin "m". $
    *Chọn D.*

    _Bẫy:_ $1.4 times 10^(-13) thin "m"$ là trường hợp hạt $alpha$ bị giữ cố định; $8.6 times 10^(-14) thin "m"$ là do quên $1\/2$ trong động năng; $3.4 times 10^(-14) thin "m"$ là do lấy nhầm khối lượng hạt $alpha$ trong động năng ban đầu.
  ],
)

#vp-question(
  [Một đĩa mỏng bán kính $R = 10 thin "cm"$ tích điện âm không đều, độ lớn mật độ điện mặt tỉ lệ với khoảng cách $s$ đến tâm: $abs(sigma) = alpha s$. Điện tích tổng cộng của đĩa có độ lớn $2.0 thin "nC"$. Từ rất xa, một electron được bắn dọc theo trục của đĩa về phía tâm $O$. Để tới được $O$, tốc độ ban đầu của electron phải ít nhất bằng],
  options: ($11.3 times 10^6 thin "m/s"$, $9.7 times 10^6 thin "m/s"$, $8.0 times 10^6 thin "m/s"$, $6.9 times 10^6 thin "m/s"$),
  ans: "B", image: fig(tn-4-5-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Chia đĩa thành các vành bán kính $s$, bề rộng $dif s$, có điện tích (độ lớn) $dif q = alpha s dot 2 pi s dif s$.
    #fig(tn-4-5-giai)
    *Tổng điện tích:* $ Q = integral_0^R 2 pi alpha s^2 dif s = (2 pi alpha R^3) / 3. $
    *Điện thế tại tâm* (mỗi vành cách $O$ đúng $s$):
    $ abs(V_O) = integral_0^R (k dot 2 pi alpha s^2 dif s) / s = k dot 2 pi alpha R^2 / 2 = k pi alpha R^2 = (3 k Q) / (2 R) = 3 / 2 times (9 times 10^9 times 2.0 times 10^(-9)) / 0.10 = 270 thin "V". $
    *Bảo toàn năng lượng* (electron bị đẩy, vừa đủ dừng tại $O$):
    $ 1 / 2 m_e v_0^2 = e abs(V_O) quad => quad v_0 = sqrt((2 times 1.6 times 10^(-19) times 270) / (9.1 times 10^(-31))) approx 9.7 times 10^6 thin "m/s". $
    *Chọn B.*

    _Bẫy:_ $11.3 times 10^6$ là do coi đĩa tích điện đều ($V = 2 k Q\/R$); $8.0 times 10^6$ là do gom điện tích ra mép ($V = k Q\/R$); $6.9 times 10^6$ là do quên hệ số $2$.
  ],
)

#vp-question(
  [Một đám mây điện tích hình cầu bán kính $R = 10 thin "cm"$ có mật độ điện khối $rho = rho_0 (1 - r\/R)$ với $rho_0 = 3.82 times 10^(-6) thin "C/m"^3$. Một electron được thả không vận tốc đầu tại mặt ngoài đám mây và chuyển động xuyên vào trong chỉ dưới tác dụng của lực điện. Tốc độ của nó khi cách tâm $R\/2$ bằng],
  options: ($14.3 times 10^6 thin "m/s"$, $11.3 times 10^6 thin "m/s"$, $8.9 times 10^6 thin "m/s"$, $6.9 times 10^6 thin "m/s"$),
  ans: "C", image: fig(ve-de-qua-cau-bien-thien-2-22), image-ratio: 0.4, image-scope: "full",
  sol: [
    *Điện tích trong bán kính* $r$: $ q(r) = integral_0^r rho_0 (1 - s / R) 4 pi s^2 dif s = 4 pi rho_0 (r^3 / 3 - r^4 / (4 R)), quad Q = q(R) = (pi rho_0 R^3) / 3 = 4.0 thin "nC". $
    *Điện trường:* $E = k q(r)\/r^2$. Thay $4 pi rho_0 = 12 Q\/R^3$ và đặt $x = r\/R$: $E = (k Q) / R^2 (4 x - 3 x^2)$.

    *Hiệu điện thế* giữa $x = 1\/2$ và mặt ngoài $x = 1$:
    $ Delta V = integral_(R\/2)^R E dif r = (k Q) / R [2 x^2 - x^3]_(1\/2)^1 = (k Q) / R (1 - 3 / 8) = 0.625 times 360 = 225 thin "V". $
    $ v = sqrt((2 e Delta V) / m_e) = sqrt((2 times 1.6 times 10^(-19) times 225) / (9.1 times 10^(-31))) approx 8.9 times 10^6 thin "m/s". $
    *Chọn C.*

    _Bẫy:_ $6.9 times 10^6$ là do coi $rho$ đều ($Delta V = 0.375 k Q\/R$); $11.3 times 10^6$ là do coi như điện tích điểm ($Delta V = k Q\/R$); $14.3 times 10^6$ là do chỉ dùng $V(R\/2)$ mà quên trừ $V(R)$.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Một ống trụ dày rất dài, bán kính trong $a = 2.0 thin "cm"$, bán kính ngoài $b$, tích điện với mật độ điện khối $rho = alpha\/r$, trong đó $r$ là khoảng cách đến trục, $alpha = 4.0 times 10^(-8) thin "C/m"^2$. Cần đặt dọc theo trục ống một dây dài tích điện đều với mật độ $lambda$ bằng bao nhiêu để điện trường trong lớp $a < r < b$ có độ lớn không phụ thuộc $r$?],
  options: ($5.0 thin "nC/m"$, $2.5 thin "nC/m"$, $1.6 thin "nC/m"$, $0.80 thin "nC/m"$),
  ans: "A", image: fig(tn-4-7-de), image-ratio: 0.4, image-scope: "full",
  sol: [
    Chọn mặt Gauss hình trụ đồng trục, bán kính $r$ ($a < r < b$), dài $h$.
    #fig(tn-4-7-giai)
    Lớp trụ bán kính $s$, dày $dif s$ có thể tích $2 pi s h dif s$, nên điện tích bên trong mặt Gauss là
    $ q_"trong" = lambda h + integral_a^r alpha / s dot 2 pi s h dif s = lambda h + 2 pi alpha h (r - a). $
    $ E dot 2 pi r h = q_"trong" / epsilon_0 quad => quad E = (lambda - 2 pi alpha a + 2 pi alpha r) / (2 pi epsilon_0 r) = alpha / epsilon_0 + (lambda - 2 pi alpha a) / (2 pi epsilon_0 r). $
    $E$ không phụ thuộc $r$ khi số hạng thứ hai bằng không:
    $ lambda = 2 pi alpha a = 2 pi times 4.0 times 10^(-8) times 0.020 approx 5.0 times 10^(-9) thin "C/m". $
    Khi đó $E = alpha\/epsilon_0 approx 4.5 thin "kV/m"$. *Chọn A.*

    _Bẫy:_ $2.5 thin "nC/m"$ là do dùng thể tích $pi s h dif s$; $1.6$ và $0.80 thin "nC/m"$ là do thiếu $pi$ hoặc $2 pi$.
  ],
)

#vp-question(
  [Hai vỏ cầu kim loại mỏng đồng tâm có bán kính $R_1 = 4.0 thin "cm"$, $R_2 = 10 thin "cm"$. Vỏ ngoài mang điện tích $q_2 = +10 thin "nC"$. Vỏ trong được *nối đất* bằng một dây mảnh luồn qua lỗ nhỏ ở vỏ ngoài (không chạm vỏ ngoài). Cường độ điện trường tại điểm cách tâm $20 thin "cm"$ bằng],
  options: ($3150 thin "V/m"$, $2250 thin "V/m"$, $1350 thin "V/m"$, $0$),
  ans: "C", image: fig(tn-4-8-de), image-ratio: 0.4, image-scope: "full",
  sol: [
    Nối đất nghĩa là *điện thế* vỏ trong bằng không (không phải điện tích bằng không). Gọi $q_1$ là điện tích vỏ trong sau khi nối đất.
    #fig(tn-4-8-giai)
    Điện thế của vỏ trong do cả hai vỏ gây ra:
    $ V_1 = (k q_1) / R_1 + (k q_2) / R_2 = 0 quad => quad q_1 = -q_2 R_1 / R_2 = -10 times 4.0 / 10 = -4.0 thin "nC". $
    Với $r = 20 thin "cm" > R_2$, mặt Gauss chứa $q_1 + q_2 = 6.0 thin "nC"$:
    $ E = (k (q_1 + q_2)) / r^2 = (9 times 10^9 times 6.0 times 10^(-9)) / (0.20)^2 = 1350 thin "V/m". $
    *Chọn C.*

    _Bẫy:_ $2250 thin "V/m"$ là do cho $q_1 = 0$; $0$ là do cho $q_1 = -q_2$; $3150 thin "V/m"$ là do sai dấu $q_1$.
  ],
)

#vp-question(
  [Tụ $C_1 = 2.0 thin "μF"$ được tích điện đến $100 thin "V"$, tụ $C_2 = 3.0 thin "μF"$ được tích điện đến $50 thin "V"$. Ngắt cả hai tụ khỏi nguồn rồi nối với nhau sao cho các bản *trái dấu* được nối với nhau như hình. Nhiệt lượng tỏa ra trên dây nối sau khi đóng $K$ bằng],
  options: ($13.5 thin "mJ"$, $12.3 thin "mJ"$, $1.5 thin "mJ"$, $0.25 thin "mJ"$),
  ans: "A", image: fig(tn-4-9-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    *Trước khi nối:* $Q_1 = 200 thin "μC"$, $Q_2 = 150 thin "μC"$.
    $ W_0 = 1 / 2 C_1 U_1^2 + 1 / 2 C_2 U_2^2 = 1 / 2 times 2.0 times 10^(-6) times 100^2 + 1 / 2 times 3.0 times 10^(-6) times 50^2 = 10 + 3.75 = 13.75 thin "mJ". $
    *Sau khi nối:* hai tụ thành bộ song song. Vì nối các bản trái dấu nên điện tích trung hòa bớt:
    $ Q = Q_1 - Q_2 = 50 thin "μC", quad U = Q / (C_1 + C_2) = 50 / 5.0 = 10 thin "V", quad W = 1 / 2 (C_1 + C_2) U^2 = 0.25 thin "mJ". $
    Nhiệt lượng: $W_0 - W = 13.75 - 0.25 = 13.5 thin "mJ"$. *Chọn A.*

    _Bẫy:_ $1.5 thin "mJ"$ là trường hợp nối cùng dấu ($Q = 350 thin "μC"$, $U = 70 thin "V"$); $12.3 thin "mJ"$ là năng lượng còn lại trong trường hợp đó; $0.25 thin "mJ"$ là năng lượng còn lại.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Tụ phẳng khi chưa có điện môi có điện dung $C_0 = 12 thin "pF"$. Lấp khoảng giữa hai bản bằng ba tấm điện môi như hình, $kappa_1 = 2.0$, $kappa_2 = 3.0$, $kappa_3 = 6.0$. Tích điện cho tụ đến $100 thin "V"$, *ngắt khỏi nguồn*, rồi rút chậm tấm $kappa_1$ ra. Công của ngoại lực để rút tấm này (bỏ qua ma sát) bằng],
  options: ($216 thin "nJ"$, $72 thin "nJ"$, $36 thin "nJ"$, $30 thin "nJ"$),
  ans: "C", image: fig(tn-4-10-de), image-ratio: 0.5, image-scope: "full",
  sol: [
    *Điện dung ban đầu.* Nửa trái: $C_t = kappa_1 epsilon_0 (A\/2)\/d = kappa_1 C_0\/2 = 12 thin "pF"$. Nửa phải là hai tụ nối tiếp, mỗi tụ có diện tích $A\/2$, khe $d\/2$:
    $ C_2 = kappa_2 C_0 = 36 thin "pF", quad C_3 = kappa_3 C_0 = 72 thin "pF", quad C_p = (36 times 72) / (36 + 72) = 24 thin "pF". $
    Hai nửa song song: $C = 12 + 24 = 36 thin "pF"$. Điện tích: $Q = C U = 3.6 thin "nC"$, không đổi vì đã ngắt nguồn.

    *Sau khi rút* $kappa_1$: nửa trái còn $C_0\/2 = 6 thin "pF"$, nên $C' = 6 + 24 = 30 thin "pF"$.
    $ A = W' - W = Q^2 / 2 (1 / C' - 1 / C) = (3.6 times 10^(-9))^2 / 2 (1 / (30 times 10^(-12)) - 1 / (36 times 10^(-12))) = 216 - 180 = 36 thin "nJ". $
    Công dương vì phải thắng lực hút tấm điện môi vào trong tụ. *Chọn C.*

    _Bẫy:_ $30 thin "nJ"$ là do giữ $U$ không đổi; $72 thin "nJ"$ là do quên hệ số $1\/2$; $216 thin "nJ"$ là năng lượng sau khi rút.
  ],
)

#het
#pagebreak()

#dau-de(5, muc: "nâng cao")

#vp-question(
  [Một thanh mảnh tích điện đều, $lambda = +10 thin "nC/m"$, nằm trên trục $y$ từ $y = 0$ đến $y = a = 8.0 thin "cm"$. Điểm $P$ nằm trên trục $x$, cách gốc $x = 6.0 thin "cm"$. Cường độ điện trường tại $P$ có độ lớn và hợp với trục $x$ một góc bằng],
  options: (
    [$1.34 thin "kV/m"$; $26.6 degree$],
    [$1.34 thin "kV/m"$; $63.4 degree$],
    [$1.80 thin "kV/m"$; $26.6 degree$],
    [$1.80 thin "kV/m"$; $53.1 degree$],
  ),
  ans: "A", image: fig(tn-5-1-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Phần tử $dif q = lambda dif y$ cách $P$ một khoảng $s = sqrt(x^2 + y^2)$. Chiếu lên hai trục:
    $ E_x = integral_0^a (k lambda x dif y) / s^3 = k lambda x [y / (x^2 s)]_0^a = (k lambda a) / (x d), quad E_y = -integral_0^a (k lambda y dif y) / s^3 = -k lambda (1 / x - 1 / d), $
    với $d = sqrt(x^2 + a^2) = 10 thin "cm"$.
    #fig(tn-5-1-giai)
    Thay số với $k lambda = 90 thin "V"$:
    $ E_x = (90 times 0.080) / (0.060 times 0.10) = 1200 thin "V/m", quad abs(E_y) = 90 (1 / 0.060 - 1 / 0.10) = 600 thin "V/m". $
    $ E = sqrt(1200^2 + 600^2) approx 1.34 times 10^3 thin "V/m", quad tan beta = 600 / 1200 quad => quad beta = 26.6 degree. $
    *Chọn A.*

    _Bẫy:_ $1.80 thin "kV/m"$ là do cộng độ lớn hai thành phần; $63.4 degree$ là góc với trục $y$; $53.1 degree$ là góc ở tam giác hình học ($tan^(-1) a\/x$).
  ],
)

#vp-question(
  [Một vành mảnh bán kính $R = 10 thin "cm"$ đặt nằm ngang, tích điện đều $Q = +100 thin "nC"$. Hạt bụi mang điện tích $q = +10 thin "nC"$ nằm cân bằng trên trục, phía trên tâm vành. Lấy $g = 10 thin "m/s"^2$. Khối lượng lớn nhất của hạt bụi để có vị trí cân bằng như vậy là],
  options: ($17 thin "mg"$, $32 thin "mg"$, $35 thin "mg"$, $90 thin "mg"$),
  ans: "C", image: fig(tn-5-2-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    Cân bằng: $m g = q E(z)$, nên $m$ lớn nhất ứng với $E$ lớn nhất trên trục. Trên trục vành:
    $ E = (k Q z) / (R^2 + z^2)^(3\/2), quad (dif E) / (dif z) = k Q ((R^2 + z^2) - 3 z^2) / (R^2 + z^2)^(5\/2) = 0 quad => quad z = R / sqrt(2). $
    #fig(grid(columns: 2, column-gutter: 1.2cm, align: bottom, tn-5-2-giai, tn-5-2-do-thi))
    $ E_max = (k Q dot R\/sqrt(2)) / (3 R^2\/2)^(3\/2) = (2 k Q) / (3 sqrt(3) R^2) = 0.385 times (9 times 10^9 times 100 times 10^(-9)) / (0.10)^2 = 3.46 times 10^4 thin "V/m". $
    $ m = (q E_max) / g = (10 times 10^(-9) times 3.46 times 10^4) / 10 = 3.5 times 10^(-5) thin "kg" = 35 thin "mg". $
    *Chọn C.*

    _Bẫy:_ $32 thin "mg"$ là giá trị tại $z = R$ (hoặc $z = R\/2$); $90 thin "mg"$ là do dùng $k Q\/R^2$; $17 thin "mg"$ là do quên hệ số $2$ trong $E_max$.
  ],
)

#vp-question(
  [Một dây rất dài tích điện đều, $lambda = 4.0 thin "nC/m"$, được uốn thành hai nhánh thẳng vuông góc với nhau, nối với nhau bằng một phần tư đường tròn tâm $O$ bán kính $R = 3.0 thin "cm"$ (hai nhánh tiếp xúc với cung tại $A$ và $B$). Cường độ điện trường tại $O$ bằng],
  options: ($3.4 thin "kV/m"$, $1.7 thin "kV/m"$, $1.2 thin "kV/m"$, $0$),
  ans: "B", image: fig(tn-5-3-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    *Nửa dây dài vô hạn*, điểm $O$ đối diện đầu dây, cách $R$. Với $u$ từ $0$ đến $90 degree$:
    $ E_perp = (k lambda) / R integral_0^(pi\/2) cos u dif u = (k lambda) / R, quad E_parallel = (k lambda) / R integral_0^(pi\/2) sin u dif u = (k lambda) / R. $
    #fig(tn-5-3-giai)
    Nhánh $A$ cho $E_perp$ sang phải và $E_parallel$ xuống dưới; nhánh $B$ cho $E_perp$ lên trên và $E_parallel$ sang trái. Bốn thành phần bằng nhau *triệt tiêu từng cặp*, nên chỉ còn trường của cung.

    *Cung* $90 degree$: chiếu lên phân giác, góc chạy từ $-45 degree$ đến $45 degree$:
    $ E = (k lambda) / R integral_(-pi\/4)^(pi\/4) cos theta dif theta = (2 k lambda) / R sin 45 degree = sqrt(2) (k lambda) / R = sqrt(2) times (9 times 10^9 times 4.0 times 10^(-9)) / 0.030 approx 1.7 times 10^3 thin "V/m". $
    *Chọn B.*

    _Bẫy:_ $3.4 thin "kV/m"$ là do quên thành phần song song $E_parallel$ của hai nhánh; $1.2 thin "kV/m"$ mới là $k lambda\/R$.
  ],
)

#vp-question(
  [Một dây kim loại bán kính $a = 1.0 thin "mm"$ đặt trên trục một ống trụ kim loại dài, bán kính trong $b = 16 thin "mm"$. Hiệu điện thế giữa dây (điện thế cao) và ống là $900 thin "V"$. Một electron được thả không vận tốc đầu tại $M$ cách trục $8.0 thin "mm"$. Bỏ qua va chạm với khí. Tốc độ của electron khi qua $N$ cách trục $2.0 thin "mm"$ bằng],
  options: ($1.78 times 10^7 thin "m/s"$, $1.26 times 10^7 thin "m/s"$, $1.13 times 10^7 thin "m/s"$, $0.89 times 10^7 thin "m/s"$),
  ans: "B", image: fig(tn-5-4-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Giữa dây và ống, $E = lambda\/(2 pi epsilon_0 r)$ nên hiệu điện thế giữa hai bán kính bất kì tỉ lệ với $ln$ của tỉ số bán kính:
    $ U = lambda / (2 pi epsilon_0) ln b / a, quad V_N - V_M = lambda / (2 pi epsilon_0) ln r_M / r_N = U (ln (r_M\/r_N)) / (ln (b\/a)). $
    $ V_N - V_M = 900 times (ln 4) / (ln 16) = 900 times 1 / 2 = 450 thin "V". $
    $ 1 / 2 m_e v^2 = e (V_N - V_M) quad => quad v = sqrt((2 times 1.6 times 10^(-19) times 450) / (9.1 times 10^(-31))) approx 1.26 times 10^7 thin "m/s". $
    *Chọn B.*

    _Bẫy:_ $1.13 times 10^7$ là do coi điện trường đều ($U times 6\/15 = 360 thin "V"$); $1.78 times 10^7$ là do dùng cả $900 thin "V"$; $0.89 times 10^7$ là do quên hệ số $2$.
  ],
)

#vp-question(
  [Ba hạt giống nhau, mỗi hạt có khối lượng $m = 2.0 thin "g"$, điện tích $q = 0.20 thin "μC"$, được giữ ở ba đỉnh của tam giác đều cạnh $a = 9.0 thin "cm"$ trên mặt bàn nằm ngang nhẵn, cách điện. Thả đồng thời cả ba hạt. Tốc độ của mỗi hạt khi khoảng cách giữa hai hạt bất kì bằng $4a$ là],
  options: ($1.7 thin "m/s"$, $2.0 thin "m/s"$, $2.4 thin "m/s"$, $3.0 thin "m/s"$),
  ans: "A", image: fig(tn-5-5-de), image-ratio: 0.36, image-scope: "full",
  sol: [
    Do đối xứng, ba hạt luôn ở ba đỉnh của một tam giác đều và có cùng tốc độ. Thế năng của hệ khi cạnh là $x$ (ba cặp): $W = 3 k q^2\/x$. Bảo toàn năng lượng:
    $ 3 dot 1 / 2 m v^2 = 3 k q^2 (1 / a - 1 / (4 a)) = 3 k q^2 dot 3 / (4 a) quad => quad v = sqrt((3 k q^2) / (2 m a)). $
    $ v = sqrt((3 times 9 times 10^9 times (0.20 times 10^(-6))^2) / (2 times 2.0 times 10^(-3) times 0.090)) = sqrt(3.0) approx 1.7 thin "m/s". $
    *Chọn A.*

    _Bẫy:_ $2.0 thin "m/s"$ là tốc độ khi ra rất xa; $2.4 thin "m/s"$ là do tính mỗi cặp hai lần; $3.0$ là $v^2$, quên lấy căn.
  ],
)

#vp-question(
  [Một lớp cầu bán kính trong $a = 10 thin "cm"$, bán kính ngoài $b = 20 thin "cm"$ tích điện đều với mật độ điện khối $rho = 1.77 times 10^(-7) thin "C/m"^3$; phần rỗng bên trong không có điện tích. Điện thế tại tâm bằng],
  options: ($400 thin "V"$, $300 thin "V"$, $233 thin "V"$, $67 thin "V"$),
  ans: "B", image: fig(ve-de-lop-cau-3-9), image-ratio: 0.42, image-scope: "full",
  sol: [
    *Cách 1.* Chia lớp cầu thành các vỏ mỏng bán kính $s$. Mọi điểm của vỏ cách tâm đúng $s$:
    $ V(0) = integral_a^b (k rho dot 4 pi s^2 dif s) / s = rho / epsilon_0 integral_a^b s dif s = (rho (b^2 - a^2)) / (2 epsilon_0). $
    $ V(0) = (1.77 times 10^(-7) times (0.040 - 0.010)) / (2 times 8.85 times 10^(-12)) = 300 thin "V". $
    *Cách 2 (kiểm tra).* Trong phần rỗng $E = 0$ nên $V(0) = V(a) = V(b) + integral_a^b E dif r$ với $E = rho (r^3 - a^3)\/(3 epsilon_0 r^2)$:
    $ V(b) = (rho (b^3 - a^3)) / (3 epsilon_0 b) = 233 thin "V", quad integral_a^b E dif r = 67 thin "V", quad V(0) = 300 thin "V". $
    *Chọn B.*

    _Bẫy:_ $400 thin "V"$ là của quả cầu đặc bán kính $b$; $233 thin "V"$ là điện thế mặt ngoài; $67 thin "V"$ là riêng phần trong lớp.
  ],
)

#vp-question(
  [Trong mô hình nguyên tử Thomson, điện tích $+e$ phân bố đều trong quả cầu bán kính $R = 0.10 thin "nm"$ và một electron chuyển động bên trong, đi qua lại tâm $O$. Tần số dao động của electron bằng],
  options: ($1.6 times 10^16 thin "Hz"$, $4.4 times 10^15 thin "Hz"$, $3.1 times 10^15 thin "Hz"$, $2.5 times 10^15 thin "Hz"$),
  ans: "D",
  sol: [
    Mặt Gauss cầu bán kính $r < R$ chứa điện tích $q(r) = e r^3\/R^3$, nên
    $ E = (k q(r)) / r^2 = (k e r) / R^3 quad => quad F = -(k e^2) / R^3 r. $
    #fig(tn-5-7-giai)
    Lực kéo về tỉ lệ với li độ, electron dao động điều hòa:
    $ omega = sqrt((k e^2) / (m_e R^3)) = sqrt((9 times 10^9 times (1.6 times 10^(-19))^2) / (9.1 times 10^(-31) times (10^(-10))^3)) = 1.59 times 10^16 thin "rad/s", $
    $ f = omega / (2 pi) approx 2.5 times 10^15 thin "Hz". $
    *Chọn D.*

    _Bẫy:_ $1.6 times 10^16$ là $omega$, chưa chia $2 pi$; $4.4$ và $3.1 times 10^15$ là do dùng $E = rho r\/epsilon_0$ (tấm) hoặc $rho r\/2 epsilon_0$ (trụ) thay cho $rho r\/3 epsilon_0$.
  ],
)

#vp-question(
  [Một tấm rộng vô hạn chiếm miền $0 <= x <= d$, $d = 4.0 thin "cm"$, tích điện đều với $rho = +2.0 thin "μC/m"^3$. Một mặt phẳng rộng vô hạn đặt song song, ở phía $x < 0$, có mật độ điện mặt $sigma = -40 thin "nC/m"^2$. Điện trường trong tấm bằng không tại vị trí],
  options: ($x = 4.0 thin "cm"$, $x = 3.0 thin "cm"$, $x = 2.0 thin "cm"$, $x = 1.0 thin "cm"$),
  ans: "B", image: fig(tn-5-8-de), image-ratio: 0.45, image-scope: "full",
  sol: [
    Xét điểm có tọa độ $x$ trong tấm. Mỗi lớp phẳng vô hạn cho trường đều $sigma'\/2 epsilon_0$ ở cả hai phía, với $sigma' = rho times "bề dày"$:
    - phần (1), dày $x$, đẩy sang phải: $E_1 = rho x\/2 epsilon_0$;
    - phần (2), dày $d - x$, đẩy sang trái: $E_2 = rho (d - x)\/2 epsilon_0$;
    - mặt phẳng âm, hút sang trái: $E_3 = abs(sigma)\/2 epsilon_0$.
    #fig(tn-5-8-giai)
    $ E_1 = E_2 + E_3 quad => quad rho x = rho (d - x) + abs(sigma) quad => quad x = 1 / 2 (d + abs(sigma) / rho) = 1 / 2 (4.0 + 2.0) = 3.0 thin "cm". $
    ($abs(sigma)\/rho = 40 times 10^(-9) \/ (2.0 times 10^(-6)) = 0.020 thin "m"$.) *Chọn B.*

    _Bẫy:_ $2.0 thin "cm"$ là do bỏ qua mặt phẳng; $1.0 thin "cm"$ là do lấy ngược chiều $E_3$; $4.0 thin "cm"$ là do dùng $E_3 = abs(sigma)\/epsilon_0$.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Một quả cầu kim loại bán kính $R = 2.0 thin "cm"$ mang điện tích $q = 40 thin "nC"$, được bọc sát bằng một lớp điện môi $kappa = 3.0$ dày đến bán kính $b = 6.0 thin "cm"$; bên ngoài là không khí. Năng lượng điện trường toàn phần bằng],
  options: ($80 thin "μJ"$, $120 thin "μJ"$, $200 thin "μJ"$, $360 thin "μJ"$),
  ans: "C", image: fig(tn-5-9-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Trong quả cầu $E = 0$. Trong điện môi $E = k q\/(kappa r^2)$, mật độ năng lượng $w = kappa epsilon_0 E^2\/2$; ngoài không khí $E = k q\/r^2$, $w = epsilon_0 E^2\/2$. Lấy tích phân theo lớp cầu $4 pi r^2 dif r$, với $4 pi epsilon_0 k = 1$:
    $ W_1 = integral_R^b (kappa epsilon_0) / 2 ((k q) / (kappa r^2))^2 4 pi r^2 dif r = (k q^2) / (2 kappa) (1 / R - 1 / b), quad W_2 = (k q^2) / 2 integral_b^infinity (dif r) / r^2 = (k q^2) / (2 b). $
    Thay số: $k q^2\/2 = 9 times 10^9 times (40 times 10^(-9))^2 \/ 2 = 7.2 times 10^(-6) thin "J" dot "m"$.
    $ W_1 = (7.2 times 10^(-6)) / 3.0 (50 - 16.67) = 80 thin "μJ", quad W_2 = 7.2 times 10^(-6) times 16.67 = 120 thin "μJ", quad W = 200 thin "μJ". $
    *Chọn C.*

    _Bẫy:_ $80$ và $120 thin "μJ"$ là riêng từng phần; $360 thin "μJ"$ là khi không có điện môi.
  ],
)

#vp-question(
  [Tụ trụ không khí gồm lõi bán kính $a$ và vỏ bán kính $b = 10 thin "mm"$. Không khí bị đánh thủng khi điện trường đạt $E_d = 3.0 times 10^6 thin "V/m"$. Giữ nguyên $b$, chọn $a$ thích hợp thì hiệu điện thế lớn nhất mà tụ chịu được là],
  options: ($7.5 thin "kV"$, $8.1 thin "kV"$, $10.4 thin "kV"$, $11.0 thin "kV"$),
  ans: "D", image: fig(tn-5-10-de), image-ratio: 0.4, image-scope: "full",
  sol: [
    Giữa hai bản $E = lambda\/(2 pi epsilon_0 r)$ lớn nhất tại mặt lõi $r = a$. Tích $E r$ không đổi nên khi sắp đánh thủng, $E r = E_d a$:
    $ U = integral_a^b (E_d a) / r dif r = E_d a ln b / a. $
    Tìm $a$ để $U$ lớn nhất:
    $ (dif U) / (dif a) = E_d (ln b / a - 1) = 0 quad => quad a = b / e = 10 / 2.718 = 3.7 thin "mm" quad (e = 2.718...). $
    #fig(scale(65%, reflow: true, tn-5-10-giai))
    $ U_max = E_d b / e = (3.0 times 10^6 times 0.010) / 2.718 approx 1.10 times 10^4 thin "V" = 11.0 thin "kV". $
    *Chọn D.*

    _Bẫy:_ $10.4 thin "kV"$ là do chọn $a = b\/2$; $8.1 thin "kV"$ là do chọn $a = b\/e^2$; $7.5 thin "kV"$ là do dùng công thức tụ cầu ($E_d b\/4$).
  ],
)

#het
#pagebreak()

#dau-de(6, muc: "bài lạ")

#vp-question(
  [Ba hạt nhỏ tích điện dương trượt không ma sát trên một vòng tròn cách điện nằm ngang: một hạt mang điện tích $q$, hai hạt còn lại giống nhau, mỗi hạt mang điện tích $Q$. Khi cân bằng, góc ở đỉnh chứa hạt $q$ của tam giác do ba hạt tạo thành bằng $80 degree$. Tỉ số $Q\/q$ bằng],
  options: ($0.16$, $1.7$, $4.8$, $6.1$),
  ans: "D", image: fig(tn-6-1-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Vòng tròn chỉ đẩy hạt theo phương bán kính, nên hạt $Q$ cân bằng khi *các thành phần theo tiếp tuyến* của hai lực điện triệt tiêu.
    #fig(tn-6-1-giai)
    Cung $Q Q$ chắn góc nội tiếp $80 degree$ nên góc ở tâm là $160 degree$; mỗi cung $q Q$ có góc ở tâm $(360 degree - 160 degree)\/2 = 100 degree$. Độ dài các dây cung:
    $ r_(q Q) = 2 R sin 50 degree, quad r_(Q Q) = 2 R sin 80 degree. $
    Lực dọc theo dây cung có góc ở tâm $phi$ hợp với tiếp tuyến góc $phi\/2$, nên phải chiếu bằng $cos 50 degree$ và $cos 80 degree$:
    $ (k q Q) / (4 R^2 sin^2 50 degree) cos 50 degree = (k Q^2) / (4 R^2 sin^2 80 degree) cos 80 degree. $
    $ Q / q = (sin^2 80 degree cos 50 degree) / (sin^2 50 degree cos 80 degree) = (0.970 times 0.643) / (0.587 times 0.174) approx 6.1. $
    Kiểm tra: góc $60 degree$ thì $Q = q$ (tam giác đều). *Chọn D.*

    _Bẫy:_ $1.7$ là do không chiếu lên tiếp tuyến; $4.8$ là do quên bình phương khoảng cách; $0.16$ là tỉ số $q\/Q$.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Quả cầu nhỏ khối lượng $m = 2.0 thin "g"$, điện tích $q = 0.50 thin "μC"$, treo bằng dây mảnh cách điện dài $l = 50 thin "cm"$, đang đứng yên ở vị trí thẳng đứng thì người ta *bật đột ngột* một điện trường đều nằm ngang $E = 2.31 times 10^4 thin "V/m"$. Lấy $g = 10 thin "m/s"^2$. Tốc độ lớn nhất của quả cầu sau đó bằng],
  options: ($1.70 thin "m/s"$, $1.24 thin "m/s"$, $1.16 thin "m/s"$, $0.88 thin "m/s"$),
  ans: "B", image: fig(tn-6-2-de), image-ratio: 0.38, image-scope: "full",
  sol: [
    Tốc độ lớn nhất tại vị trí cân bằng mới, nơi hợp lực $q arrow(E) + m arrow(g)$ nằm dọc theo dây:
    $ tan theta_0 = (q E) / (m g) = (0.50 times 10^(-6) times 2.31 times 10^4) / (2.0 times 10^(-3) times 10) = 0.577 quad => quad theta_0 = 30 degree. $
    #fig(tn-6-2-giai)
    Định lí động năng từ vị trí thẳng đứng (lực căng không sinh công; lực điện sinh công theo độ dời ngang, trọng lực theo độ cao):
    $ 1 / 2 m v^2 = q E l sin theta_0 - m g l (1 - cos theta_0). $
    $ v = sqrt(2 l [(q E) / m sin theta_0 - g (1 - cos theta_0)]) = sqrt(2 times 0.50 (5.775 times 0.500 - 10 times 0.134)) approx 1.24 thin "m/s". $
    *Chọn B.*

    _Bẫy:_ $1.70 thin "m/s"$ là do quên công của trọng lực; $1.16 thin "m/s"$ là do chỉ dùng $m g l (1 - cos theta_0)$; $0.88 thin "m/s"$ là do quên hệ số $2$.
  ],
)

#vp-question(
  [Một mặt phẳng rất rộng tích điện đều, $sigma = 17.7 thin "nC/m"^2$, bị khoét một lỗ tròn bán kính $a = 8.0 thin "cm"$ tâm $O$ (điện tích phần còn lại không đổi). Cường độ điện trường tại điểm $P$ trên trục của lỗ, cách $O$ một đoạn $z = 6.0 thin "cm"$, bằng],
  options: ($1000 thin "V/m"$, $800 thin "V/m"$, $600 thin "V/m"$, $400 thin "V/m"$),
  ans: "C", image: fig(tn-6-3-de), image-ratio: 0.48, image-scope: "full",
  sol: [
    Coi mặt phẳng có lỗ là mặt phẳng nguyên mật độ $sigma$ chồng với một đĩa bán kính $a$ mật độ $-sigma$ đặt đúng chỗ lỗ.
    #fig(scale(88%, reflow: true, tn-6-3-giai))
    Trường của đĩa trên trục là $E_"đĩa" = sigma / (2 epsilon_0) (1 - z / sqrt(a^2 + z^2))$, nên
    $ E = sigma / (2 epsilon_0) - sigma / (2 epsilon_0) (1 - z / sqrt(a^2 + z^2)) = sigma / (2 epsilon_0) dot z / sqrt(a^2 + z^2). $
    $ E = (17.7 times 10^(-9)) / (2 times 8.85 times 10^(-12)) times (0.060) / (0.10) = 1000 times 0.60 = 600 thin "V/m". $
    Kiểm tra: $z = 0$ cho $E = 0$ (đối xứng); $z >> a$ cho $E = sigma\/2 epsilon_0$. *Chọn C.*

    _Bẫy:_ $1000 thin "V/m"$ là khi không khoét; $400 thin "V/m"$ là trường của đĩa bị khoét đi; $800 thin "V/m"$ là do thay $z$ bằng $a$ ở tử.
  ],
)

#vp-question(
  [Mặt xung quanh của một hình nón (không có đáy) bán kính đáy $R = 6.0 thin "cm"$, chiều cao $h = 8.0 thin "cm"$ tích điện đều với mật độ điện mặt $sigma = 35.4 thin "nC/m"^2$. Điện thế tại đỉnh $S$ của hình nón bằng],
  options: ($120 thin "V"$, $75 thin "V"$, $60 thin "V"$, $40 thin "V"$),
  ans: "A", image: fig(tn-6-4-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    Chia mặt nón thành các vành mảnh. Vành cách đỉnh một đoạn $s$ (đo dọc đường sinh) có bán kính $s sin alpha$, bề rộng $dif s$:
    $ dif q = sigma dot 2 pi s sin alpha dif s, quad sin alpha = R / L, quad L = sqrt(R^2 + h^2) = 10 thin "cm". $
    #fig(tn-6-4-giai)
    Mọi điểm của vành cách $S$ đúng $s$, nên $s$ ở tử và mẫu triệt tiêu:
    $ V = integral_0^L (k dif q) / s = integral_0^L k sigma 2 pi sin alpha dif s = 2 pi k sigma L sin alpha = 2 pi k sigma R = (sigma R) / (2 epsilon_0). $
    $ V = (35.4 times 10^(-9) times 0.060) / (2 times 8.85 times 10^(-12)) = 120 thin "V". $
    Kết quả không phụ thuộc $h$; $h = 0$ cho điện thế tại tâm đĩa. *Chọn A.*

    _Bẫy:_ $60 thin "V"$ là do gom điện tích về mép đáy ($k Q\/L$); $75 thin "V"$ là do gom về tâm đáy ($k Q\/h$); $40 thin "V"$ là điện thế của đĩa đáy tại $S$.
  ],
)

#vp-question(
  [Một dây thẳng rất dài tích điện đều với mật độ $lambda = +1.0 thin "nC/m"$. Một electron chuyển động tròn đều quanh dây với bán kính $r_1$. Công tối thiểu của ngoại lực để đưa electron sang quỹ đạo tròn đều bán kính $r_2 = 3 r_1$ bằng],
  options: ($8.6 thin "eV"$, $9.9 thin "eV"$, $12.0 thin "eV"$, $19.8 thin "eV"$),
  ans: "D", image: fig(tn-6-5-de), image-ratio: 0.42, image-scope: "full",
  sol: [
    *Động năng.* Lực điện là lực hướng tâm:
    $ e dot (2 k lambda) / r = (m_e v^2) / r quad => quad m_e v^2 = 2 k lambda e. $
    Tốc độ *không phụ thuộc bán kính*, nên động năng ở hai quỹ đạo bằng nhau.

    *Thế năng.* Công của ngoại lực chỉ dùng để tăng thế năng:
    $ A = Delta W_t = e (V_1 - V_2) = e integral_(r_1)^(r_2) (2 k lambda) / r dif r = 2 k lambda e ln r_2 / r_1. $
    Với $2 k lambda = 2 times 9 times 10^9 times 1.0 times 10^(-9) = 18 thin "V"$:
    $ A = 18 thin "eV" times ln 3 = 18 times 1.0986 approx 19.8 thin "eV". $
    *Chọn D.*

    _Bẫy:_ $9.9 thin "eV"$ là do quên hệ số $2$; $8.6 thin "eV"$ là do dùng $log_10$; $12.0 thin "eV"$ là do dùng $1 - r_1\/r_2$ như điện tích điểm.
  ],
)

#vp-question(
  [Một chuỗi ion thẳng, dài vô hạn gồm các ion $+e$ và $-e$ xen kẽ, cách đều nhau $a = 0.28 thin "nm"$. Cho biết $1 - 1\/2 + 1\/3 - 1\/4 + ... = ln 2$. Thế năng tương tác của một ion $+e$ ở giữa chuỗi với tất cả các ion còn lại bằng],
  options: ($-3.6 thin "eV"$, $-5.1 thin "eV"$, $-7.1 thin "eV"$, $-10.3 thin "eV"$),
  ans: "C", image: fig(tn-6-6-de), image-ratio: 0.5, image-scope: "full",
  sol: [
    Hai ion ở cùng khoảng cách $n a$ (một bên trái, một bên phải) cùng dấu với nhau: âm khi $n$ lẻ, dương khi $n$ chẵn. Điện thế tại ion đang xét:
    $ V = 2 (-(k e) / a + (k e) / (2 a) - (k e) / (3 a) + ...) = -(2 k e) / a (1 - 1 / 2 + 1 / 3 - ...) = -(2 k e) / a ln 2. $
    $ V = -(2 times 9 times 10^9 times 1.6 times 10^(-19)) / (0.28 times 10^(-9)) times 0.693 = -10.29 times 0.693 = -7.1 thin "V". $
    Thế năng $W = e V = -7.1 thin "eV"$. *Chọn C.*

    _Bẫy:_ $-3.6 thin "eV"$ là do chỉ tính một phía; $-5.1 thin "eV"$ là chỉ một ion kề bên; $-10.3 thin "eV"$ là chỉ hai ion kề bên.
  ],
)

#if co-loi-giai { pagebreak(weak: true) }
#vp-question(
  [Khi trời quang, điện trường của khí quyển hướng thẳng đứng xuống dưới. Ở sát mặt đất $E_1 = 120 thin "V/m"$, ở độ cao $h = 1.0 thin "km"$ chỉ còn $E_2 = 40 thin "V/m"$. Coi mặt đất là vật dẫn phẳng. Mật độ điện khối trung bình của lớp không khí này và mật độ điện mặt của mặt đất là],
  options: (
    [$-7.1 times 10^(-13) thin "C/m"^3$; $+1.06 times 10^(-9) thin "C/m"^2$],
    [$+7.1 times 10^(-13) thin "C/m"^3$; $-1.06 times 10^(-9) thin "C/m"^2$],
    [$+1.4 times 10^(-12) thin "C/m"^3$; $-1.06 times 10^(-9) thin "C/m"^2$],
    [$+7.1 times 10^(-13) thin "C/m"^3$; $-2.12 times 10^(-9) thin "C/m"^2$],
  ),
  ans: "B", image: fig(tn-6-7-de), image-ratio: 0.36,
  sol: [
    *Lớp không khí.* Chọn mặt Gauss là hình trụ thẳng đứng, đáy diện tích $S$, đáy dưới ngay trên mặt đất, đáy trên ở độ cao $h$.
    #fig(tn-6-7-giai)
    Đáy dưới: $arrow(E)$ hướng *ra ngoài* mặt Gauss, điện thông $+E_1 S$. Đáy trên: $arrow(E)$ hướng *vào trong*, điện thông $-E_2 S$. Mặt bên: bằng không.
    $ (E_1 - E_2) S = (rho h S) / epsilon_0 quad => quad rho = (epsilon_0 (E_1 - E_2)) / h = (8.85 times 10^(-12) times 80) / 1000 = +7.1 times 10^(-13) thin "C/m"^3. $
    *Mặt đất* là vật dẫn, sát mặt có $E = abs(sigma)\/epsilon_0$; điện trường hướng vào mặt đất nên $sigma$ âm:
    $ sigma = -epsilon_0 E_1 = -8.85 times 10^(-12) times 120 = -1.06 times 10^(-9) thin "C/m"^2. $
    *Chọn B.*

    _Bẫy:_ $1.4 times 10^(-12)$ là do lấy $E_1 + E_2$; $-2.12 times 10^(-9)$ là do dùng $sigma\/2 epsilon_0$ của một mặt phẳng tích điện thay cho mặt vật dẫn.
  ],
)

#vp-question(
  [Trong một vùng không gian, điện trường chỉ có thành phần dọc trục $x$: $E_x = b sqrt(x)$ với $b = 800 thin "V/m"^(3\/2)$, $x > 0$. Một hình lập phương cạnh $a = 10 thin "cm"$ có hai mặt vuông góc với trục $x$ đặt tại $x = a$ và $x = 2a$. Điện tích bên trong hình lập phương bằng],
  options: ($9.3 thin "pC"$, $22 thin "pC"$, $32 thin "pC"$, $54 thin "pC"$),
  ans: "A", image: fig(tn-6-8-de), image-ratio: 0.48, image-scope: "full",
  sol: [
    Bốn mặt song song với trục $x$ có điện thông bằng không. Chỉ còn hai mặt vuông góc với trục $x$:
    - mặt tại $x = a$: $arrow(E)$ đi vào, $Phi_1 = -b sqrt(a) dot a^2$;
    - mặt tại $x = 2 a$: $arrow(E)$ đi ra, $Phi_2 = +b sqrt(2 a) dot a^2$.
    $ Phi = b a^2 (sqrt(2 a) - sqrt(a)) = 800 times 0.010 times (0.4472 - 0.3162) = 1.048 thin "V" dot "m". $
    $ q = epsilon_0 Phi = 8.85 times 10^(-12) times 1.048 approx 9.3 times 10^(-12) thin "C" = 9.3 thin "pC". $
    *Chọn A.*

    _Bẫy:_ $54 thin "pC"$ là do cộng hai điện thông; $32$ và $22 thin "pC"$ là do chỉ tính một mặt.
  ],
)

#vp-question(
  [Cảm biến mức nhiên liệu gồm hai bản phẳng thẳng đứng song song, cao $H = 60 thin "cm"$, đặt trong bình chứa. Khi bình cạn, điện dung của cảm biến là $150 thin "pF"$. Nhiên liệu cách điện có $kappa = 2.2$. Khi điện dung đo được là $231 thin "pF"$, mực nhiên liệu $h$ trong bình bằng],
  options: ($15 thin "cm"$, $27 thin "cm"$, $32 thin "cm"$, $39 thin "cm"$),
  ans: "B", image: fig(tn-6-9-de), image-ratio: 0.4, image-scope: "full",
  sol: [
    Phần ngập và phần không ngập có chung hai bản, nên là *hai tụ song song* với diện tích tỉ lệ với $h$ và $H - h$:
    $ C = C_0 (H - h) / H + kappa C_0 h / H = C_0 [1 + (kappa - 1) h / H]. $
    $ h / H = (C\/C_0 - 1) / (kappa - 1) = (231\/150 - 1) / (2.2 - 1) = 0.54 / 1.2 = 0.45 quad => quad h = 0.45 times 60 = 27 thin "cm". $
    *Chọn B.*

    _Bẫy:_ $39 thin "cm"$ là do coi hai phần nối tiếp; $32 thin "cm"$ là do quên chia $kappa - 1$; $15 thin "cm"$ là do chia cho $kappa$.
  ],
)

#vp-question(
  [Một mạch tụ dài vô hạn gồm các mắt giống nhau như hình, $C_1 = 6.0 thin "μF"$, $C_2 = 1.0 thin "μF"$, ban đầu chưa tích điện. Đặt vào hai đầu $A$, $B$ hiệu điện thế $12 thin "V"$. Điện tích của tụ $C_2$ *gần nguồn nhất* bằng],
  options: ($24 thin "μC"$, $12 thin "μC"$, $10.3 thin "μC"$, $8.0 thin "μC"$),
  ans: "D", image: fig(tn-6-10-de), image-ratio: 0.5, image-scope: "full",
  sol: [
    Mạch dài vô hạn nên bỏ đi mắt đầu tiên thì phần còn lại vẫn có điện dung như cũ, $C_x$.
    #fig(tn-6-10-giai)
    $C_x$ là $C_1$ nối tiếp với bộ ($C_2$ song song $C_x$):
    $ C_x = (C_1 (C_2 + C_x)) / (C_1 + C_2 + C_x) quad => quad C_x^2 + C_2 C_x - C_1 C_2 = 0 quad => quad C_x^2 + C_x - 6 = 0 quad => quad C_x = 2.0 thin "μF". $
    (Loại nghiệm âm.) Điện tích toàn mạch: $Q = C_x U = 2.0 times 12 = 24 thin "μC"$, cũng là điện tích của $C_1$ đầu tiên.
    $ U_1 = Q / C_1 = 24 / 6.0 = 4.0 thin "V", quad U_2 = 12 - 4.0 = 8.0 thin "V", quad Q_2 = C_2 U_2 = 8.0 thin "μC". $
    *Chọn D.*

    _Bẫy:_ $10.3 thin "μC"$ là do chỉ xét một mắt; $12 thin "μC"$ là do cho $C_2$ chịu cả $12 thin "V"$; $24 thin "μC"$ là điện tích của $C_1$.
  ],
)

#het
