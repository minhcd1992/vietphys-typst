// Biên tập từ đề cương Markdown; bố cục tham chiếu de-cuong-thu-hoi-nang-luong-set.typ.
// Biên dịch tại gốc dự án:
// typst compile du-an/bai-bao-socrates-ai/de-cuong-meo-moment-luc.typ du-an/bai-bao-socrates-ai/de-cuong-meo-moment-luc.pdf
// Thông tin cá nhân giữ theo mẫu, đã được người dùng xác nhận.
#let sv = "Chung Diệu Minh"
#let mssv = "51.01.102.011"
#let lop = "K51 SPLY"
#let gvhd = "TS. Lê Hải Mỹ Ngân"
#let ten = [Xây dựng và sử dụng tình huống về loài mèo trong dạy học bài “Moment lực. Cân bằng của vật rắn” (Vật lí 10) nhằm phát triển hứng thú và năng lực vận dụng kiến thức của học sinh]
#let xanh = rgb("124874")
#let do = rgb("b93640")
#let nhat = rgb("edf3f8")
#let xam = rgb("4b5563")
#let vien = rgb("bbc7d1")
#let xanh-la = rgb("176b61")
#let sans = ("Segoe UI", "Arial")
#set document(title: "Đề cương NCKH – Tình huống về loài mèo trong dạy học Moment lực", author: sv, date: datetime(year: 2026, month: 11, day: 28))
#set page(paper: "a4", margin: (left: 25mm, right: 20mm, top: 22mm, bottom: 21mm),
  header: context {
    if here().page() > 2 {
      set text(font: sans, size: 8pt, fill: xam)
      grid(columns: (1fr, auto), [KHOA VẬT LÍ · TRƯỜNG ĐHSP TP. HỒ CHÍ MINH], [ĐỀ CƯƠNG NCKH SINH VIÊN])
      v(3pt)
      line(length: 100%, stroke: .5pt + vien)
    }
  },
  footer: context {
    set text(font: sans, size: 8pt, fill: xam)
    line(length: 100%, stroke: .4pt + vien)
    v(3pt)
    grid(columns: (1fr, auto), [#sv · #mssv], [#counter(page).display()])
  },
)
#set text(font: "Times New Roman", size: 13pt, lang: "vi", fill: rgb("17212b"))
#set par(justify: true, leading: 6.5pt, spacing: 7pt)
#set list(indent: 10pt, body-indent: 5pt, spacing: .4em)
#set enum(indent: 10pt, body-indent: 5pt, spacing: .4em)
#set heading(numbering: none)
#show heading.where(level: 1): it => block(width: 100%, sticky: true, above: 10pt, below: 8pt, inset: (x: 9pt, y: 7pt), fill: nhat, stroke: (left: 3pt + do))[
  #text(size: 13pt, weight: "bold", fill: xanh, upper(it.body))
]
#show heading.where(level: 2): it => block(sticky: true, above: 8pt, below: 5pt)[#text(size: 13pt, weight: "bold", fill: xanh, it.body)]
#show link: set text(fill: xanh)
#set table(inset: 6pt, stroke: .5pt + vien, align: left + horizon)
#set table.cell(breakable: false)
#set figure(gap: 6pt)
#show figure.caption: set text(size: 11.2pt)
#let nho(body) = {
  set text(size: 11.2pt)
  set par(justify: false, leading: 4pt, spacing: 5pt)
  body
}
#let nhan(body) = table.cell(fill: nhat)[*#body*]
#let hop(body, mau: xanh) = block(width: 100%, breakable: false, fill: mau.lighten(94%), stroke: .7pt + mau.lighten(35%), radius: 3pt, inset: 8pt)[
  #set par(justify: false, leading: .4em)
  #body
]
#let nut(tieu, body, mau: xanh) = hop(mau: mau)[
  #text(font: sans, size: 10pt, weight: "bold", fill: mau)[#tieu]
  #v(3pt)
  #text(size: 10.5pt)[#body]
]
#let xuong = align(center, text(size: 17pt, fill: xanh)[↓])
#let trong = [................................................]
#let nguon(so) = super(link(label("tl-" + str(so)))[[#so]])
#let refitem(so, body) = block(above: 6pt, below: 6pt)[
  #text(weight: "bold")[[#so]] #body
  #label("tl-" + str(so))
]

// Bìa riêng; không đánh số trang.
#page(margin: 0pt, header: none, footer: none, background: {
  place(top + left, dx: 13mm, dy: 13mm, rect(width: 184mm, height: 271mm, stroke: 1.5pt + xanh))
  place(top + left, dx: 15mm, dy: 15mm, rect(width: 180mm, height: 267mm, stroke: .5pt + do))
})[
  #block(width: 100%, height: 100%, inset: (x: 25mm, top: 25mm, bottom: 25mm))[
    #set par(justify: false, leading: .48em)
    #align(center)[
      #text(size: 12pt, weight: "bold")[BỘ GIÁO DỤC VÀ ĐÀO TẠO]
      #v(3pt)
      #text(size: 14pt, weight: "bold", fill: xanh)[TRƯỜNG ĐẠI HỌC SƯ PHẠM\ THÀNH PHỐ HỒ CHÍ MINH]
      #v(3pt)
      #text(font: sans, size: 11pt, weight: "bold", fill: do)[KHOA VẬT LÍ]
      #v(7mm)
      #image("hinh/logo-hcmue.png", height: 29mm)
      #v(9mm)
      #text(size: 17pt, weight: "bold", fill: xanh)[ĐỀ CƯƠNG NGHIÊN CỨU KHOA HỌC]
      #v(3mm)
      #text(size: 12pt)[THUYẾT MINH ĐỀ TÀI NGHIÊN CỨU KHOA HỌC CỦA SINH VIÊN]
      #v(10mm)
      #block(inset: (x: 9pt, y: 13pt), fill: nhat, stroke: (top: 1pt + xanh, bottom: 1pt + xanh))[
        #text(size: 16pt, weight: "bold", fill: xanh)[#upper(ten)]
      ]
    ]
    #v(1fr)
    #grid(columns: (46mm, 1fr), row-gutter: 7pt,
      [Sinh viên thực hiện:], [*#sv*],
      [Mã số sinh viên:], [#mssv],
      [Lớp:], [#lop],
      [Người hướng dẫn:], [*#gvhd*],
    )
    #v(12mm)
    #align(center, text(size: 12pt, weight: "bold", fill: xanh)[THÀNH PHỐ HỒ CHÍ MINH – NĂM 2026])
  ]
]

#counter(page).update(1)
#heading(outlined: false)[Mục lục]
#set outline(indent: 0pt)
#outline(title: none, depth: 1)
#v(8mm)
#nho[
  *Các chữ viết tắt:* NCKH: nghiên cứu khoa học; GV: giáo viên; HS: học sinh; THPT: trung học phổ thông; TN: thực nghiệm; ĐC: đối chứng.

  *Quy ước:* T1–T8 là các tháng tính từ thời điểm bắt đầu đề tài. Bộ tình huống và công cụ ở phụ lục là bản dự kiến, được thẩm định và thử nghiệm trước khi thu thập dữ liệu chính thức.
]

#pagebreak()
= 1–9. Thông tin chung về đề tài
#nho[
#table(columns: (43mm, 1fr),
  nhan[1. Tên đề tài], [*#ten*],
  nhan[2. Mã số], [#trong],
  nhan[3. Lĩnh vực nghiên cứu], [Khoa học giáo dục – Lí luận và phương pháp dạy học Vật lí.],
  nhan[4. Loại hình nghiên cứu], [Nghiên cứu ứng dụng.],
  nhan[5. Thời gian thực hiện], [08 tháng.\ Từ tháng ……/…… đến tháng ……/……],
  nhan[6. Cơ quan chủ trì], [Trường Đại học Sư phạm Thành phố Hồ Chí Minh.\ Đơn vị chuyên môn: Khoa Vật lí.],
  nhan[7. Sinh viên thực hiện], [Họ và tên: *#sv*\ MSSV: #mssv · Lớp: #lop\ Điện thoại: #trong\ E-mail: #trong],
  nhan[Người hướng dẫn khoa học], [*#gvhd*\ Khoa Vật lí – Trường ĐHSP TP. Hồ Chí Minh.],
  nhan[8. Thành viên tham gia], [Chủ nhiệm đề tài trực tiếp thực hiện; GV hướng dẫn tư vấn chuyên môn. GV phổ thông phối hợp giảng dạy và tổ chức thu thập dữ liệu.],
  nhan[9. Đơn vị phối hợp], [Trường THPT: #trong\ GV phối hợp: #trong\ Lớp TN: ……………… Lớp ĐC: ………………\ Thời gian dạy thực nghiệm: …………………………],
)
]

== Tóm tắt đề xuất
Đề tài xây dựng bộ tình huống về loài mèo và tổ chức dạy học bài “Moment lực. Cân bằng của vật rắn” theo ngữ cảnh gần gũi với HS lớp 10. Học liệu gồm ảnh, video có sẵn và mô hình vật lí đơn giản; không đưa động vật vào lớp và không yêu cầu HS tác động lên mèo.

Nghiên cứu dự kiến triển khai tại hai lớp nguyên vẹn, khoảng 70–90 HS, có đo trước và sau can thiệp. Kết quả chính là điểm vận dụng kiến thức trong tình huống mới; kết quả bổ trợ gồm hứng thú tình huống, kiến thức cơ bản và biểu hiện tham gia học tập. Với quy mô hai lớp, kết quả được diễn giải như bằng chứng thăm dò về tính khả thi và xu hướng khác biệt giữa hai lớp.

#pagebreak()
= 10. Tình hình nghiên cứu trong và ngoài nước
== 10.1. Nghiên cứu ngoài nước
*Dạy học theo ngữ cảnh.* Bennett, Lubben và Hogarth (2007) tổng hợp 17 nghiên cứu, ghi nhận ưu thế của các cách tiếp cận theo ngữ cảnh và khoa học–công nghệ–xã hội đối với thái độ học tập; mức độ hiểu kiến thức nhìn chung tương đương cách dạy thông thường. Kết quả này gợi ý cần đo đồng thời yếu tố cảm xúc và kết quả học tập, thay vì mặc nhiên xem hứng thú là bằng chứng của hiểu bài.#nguon(4)

*Hứng thú tình huống.* Linnenbrink-Garcia và cộng sự (2010) phát triển công cụ đo hứng thú tình huống với các mặt: được khơi gợi, được duy trì về cảm xúc và được duy trì nhờ giá trị cảm nhận. Đây là cơ sở để xây dựng các chỉ báo phù hợp với một can thiệp ngắn, nhưng bản tiếng Việt vẫn cần thẩm định và thử nghiệm.#nguon(5)

*Giới hạn của ngữ cảnh vật lí.* Nghiên cứu của Kane và Scher (1969) cho thấy có thể mô hình hóa chuyển động tự xoay của mèo khi rơi bằng cơ học của hệ nhiều phần. Tình huống này vượt phạm vi cân bằng vật rắn ở lớp 10; đề tài chỉ dùng để mở rộng, không giải thích bằng quy tắc moment của cân bằng tĩnh.#nguon(7)

== 10.2. Nghiên cứu trong nước
Dương Diệp Thanh Hiền và Huỳnh Xuân Lâm (2024) thiết kế bộ thí nghiệm moment lực phục vụ dạy học theo Chương trình 2018. Công trình cung cấp cơ sở trực tiếp để kết hợp tình huống thực tiễn với thí nghiệm, giúp HS kiểm tra dự đoán và hình thành mô hình vật lí.#nguon(6)

Chương trình môn Vật lí và sách giáo khoa Vật lí 10 đặt ra yêu cầu vận dụng kiến thức vào thực tiễn. Đề tài kế thừa định hướng này để tổ chức chuỗi quan sát, dự đoán, mô hình hóa, kiểm chứng và vận dụng; các tình huống về mèo được lựa chọn theo mục tiêu bài học.#nguon(1)#nguon(3)

== 10.3. Vấn đề nghiên cứu được lựa chọn
Trong phạm vi các tài liệu đã đối chiếu, còn cần làm rõ cách tổ chức một ngữ cảnh xuyên suốt về loài mèo cho bài học và cách đánh giá khả năng chuyển giao sang tình huống khác. Đề tài tập trung vào vấn đề này; không khẳng định đây là nghiên cứu đầu tiên sử dụng ngữ cảnh loài mèo.

= 11. Tính cấp thiết của đề tài
Moment lực đòi hỏi HS xác định đúng lực, trục quay và khoảng cách vuông góc từ trục đến giá của lực. Các tình huống như mèo đẩy cửa, đứng trên ván hoặc làm lệch tải trên giá đỡ tạo cơ hội đặt câu hỏi vật lí từ quan sát gần gũi. Tuy nhiên, hình ảnh hấp dẫn chỉ có giá trị khi được chuyển thành nhiệm vụ học tập rõ ràng và mô hình đúng.

Vì vậy, cần xây dựng một bộ học liệu có tiêu chí lựa chọn, tiến trình sử dụng và công cụ đánh giá thống nhất. Nghiên cứu góp phần cung cấp phương án dạy học có thể triển khai trong điều kiện thông thường của trường THPT, đồng thời kiểm tra mức độ phù hợp của phương án đó bằng dữ liệu thực tế.

#pagebreak()
= 12. Mục tiêu đề tài
== 12.1. Mục tiêu tổng quát
Xây dựng bộ tình huống về loài mèo và tiến trình dạy học bài “Moment lực. Cân bằng của vật rắn” (Vật lí 10); đánh giá tính khả thi và khảo sát xu hướng khác biệt về hứng thú tình huống, năng lực vận dụng kiến thức giữa lớp được học theo tiến trình đề xuất và lớp đối chứng.

== 12.2. Mục tiêu cụ thể
+ Xây dựng 08 tình huống, gồm 06 tình huống cốt lõi và 02 tình huống mở rộng, có câu hỏi, mô hình vật lí và hướng dẫn sử dụng.
+ Thiết kế kế hoạch bài dạy 03 tiết, mỗi tiết 45 phút, cùng phương án đối chứng tương ứng về mục tiêu, thời lượng và hoạt động học tập.
+ Xây dựng và thử nghiệm bộ công cụ đánh giá kiến thức, vận dụng kiến thức, hứng thú tình huống và mức độ tham gia.
+ Triển khai thực nghiệm sư phạm; xác định ưu điểm, khó khăn và điều kiện sử dụng bộ học liệu.

= 13. Cách tiếp cận và phương pháp nghiên cứu
== 13.1. Cách tiếp cận
Tiếp cận dạy học theo ngữ cảnh, lấy hoạt động mô hình hóa hiện tượng và vận dụng kiến thức làm trọng tâm. Nghiên cứu kết hợp dữ liệu định lượng với quan sát, phỏng vấn để giải thích kết quả và điều chỉnh học liệu.

== 13.2. Câu hỏi nghiên cứu
+ Những nguyên tắc nào giúp chuyển tình huống về mèo thành nhiệm vụ học tập phù hợp với nội dung moment lực và cân bằng vật rắn?
+ Sau bài học, kết quả vận dụng kiến thức trong tình huống mới của hai lớp khác nhau như thế nào khi xem xét mức xuất phát?
+ Hứng thú tình huống và mức độ tham gia của HS thể hiện ra sao; những yếu tố nào hỗ trợ hoặc cản trở việc triển khai?

== 13.3. Giả thuyết khoa học
Nếu tình huống về loài mèo được lựa chọn đúng nội dung, mô hình hóa phù hợp và kết hợp với thí nghiệm, thảo luận, luyện tập, thì lớp TN được kỳ vọng có điểm vận dụng và hứng thú tình huống cao hơn lớp ĐC. Đây là giả thuyết cần đối chiếu với dữ liệu, không phải kết luận có trước.

Điểm kiến thức cơ bản được theo dõi như chỉ báo bổ trợ. Nghiên cứu không đặt giả thuyết “không kém hơn” vì chưa có thiết kế, ngưỡng khác biệt và cỡ mẫu phù hợp để kiểm định điều đó.

== 13.4. Khách thể, đối tượng và phạm vi
- *Khách thể:* quá trình dạy học Vật lí lớp 10 ở trường THPT.
- *Đối tượng:* bộ tình huống về loài mèo và cách tổ chức sử dụng trong bài “Moment lực. Cân bằng của vật rắn”.
- *Nội dung:* moment lực, quy tắc moment, ngẫu lực và điều kiện cân bằng; tham chiếu Bài 21, bộ Kết nối tri thức với cuộc sống.
- *Phạm vi:* một trường THPT tại TP. Hồ Chí Minh; 02 lớp nguyên vẹn; can thiệp 03 tiết; thời gian thực hiện đề tài 08 tháng.

#pagebreak()
== 13.5. Nhiệm vụ và quy trình nghiên cứu
#figure(
  block(width: 100%)[
    #nut[BƯỚC 1 · XÁC ĐỊNH YÊU CẦU][Phân tích chương trình, bài học và tài liệu nghiên cứu; khảo sát GV và điều kiện tại trường.]
    #xuong
    #nut[BƯỚC 2 · THIẾT KẾ HỌC LIỆU VÀ CÔNG CỤ][Xây dựng tình huống, kế hoạch hai lớp, đề kiểm tra, tiêu chí chấm và phiếu hỏi.]
    #xuong
    #nut[BƯỚC 3 · THẨM ĐỊNH – THỬ NGHIỆM – CHỈNH SỬA][Lấy ý kiến 03 chuyên gia; thử công cụ ở nhóm ngoài mẫu; chốt phiên bản trước thực nghiệm.]
    #xuong
    #nut[BƯỚC 4 · THỰC NGHIỆM SƯ PHẠM][Đo trước → tổ chức dạy học 03 tiết → đo sau; quan sát và phỏng vấn bổ sung.]
    #xuong
    #nut[BƯỚC 5 · PHÂN TÍCH VÀ HOÀN THIỆN][Đối chiếu các nguồn dữ liệu; nêu giới hạn; điều chỉnh học liệu và viết báo cáo.]
  ], caption: [Quy trình nghiên cứu và các sản phẩm trung gian.],
)

== 13.6. Nghiên cứu lí luận và khảo sát thực tiễn
Phân tích chương trình, sách giáo khoa và các công trình liên quan để xác định yêu cầu cần đạt, tiêu chí tình huống và chỉ báo đánh giá. Khảo sát dự kiến 10–15 GV Vật lí về khó khăn của HS, cách dùng ngữ cảnh thực tiễn và điều kiện thiết bị. Đây là khảo sát thuận tiện phục vụ thiết kế, không đại diện cho toàn bộ GV phổ thông.

Trước can thiệp, thu thập thông tin nền của HS về trải nghiệm học Vật lí, mức độ quen thuộc và cảm nhận đối với mèo. HS không nuôi mèo được cung cấp cùng bộ tư liệu; việc tự quay video chỉ là lựa chọn bổ sung.

== 13.7. Lựa chọn mẫu và chuẩn bị thực nghiệm
Chọn 02 lớp cùng khối, cùng bộ sách và tiến độ học, ưu tiên cùng một GV dạy. Quy mô dự kiến 35–45 HS/lớp, tổng 70–90 HS, được xác định theo điều kiện tiếp cận, chưa phải cỡ mẫu tính từ phân tích lực thống kê.

Mô tả điểm nền, phân bố học lực và mức độ quen thuộc với ngữ cảnh của hai lớp. Không dùng kết quả “không có ý nghĩa thống kê” của kiểm định trước học để kết luận hai lớp tương đương. Nếu chênh lệch nền lớn, trao đổi để chọn cặp lớp phù hợp hơn trước khi triển khai; mọi quyết định được ghi trong nhật kí nghiên cứu.

#pagebreak()
== 13.8. Thiết kế thực nghiệm sư phạm
Sử dụng thiết kế bán thực nghiệm, hai lớp nguyên vẹn, có đo trước và sau; không phân nhóm ngẫu nhiên từng HS. Lớp là đơn vị nhận can thiệp, HS là đơn vị đo lường.

#figure(
  block(width: 100%)[
    #nut[TRƯỚC CAN THIỆP · CÙNG QUY TRÌNH][Hai lớp làm bài kiểm tra nền và phần vận dụng dạng A; khảo sát thông tin nền; ghép mã HS.]
    #xuong
    #grid(columns: (1fr, 1fr), column-gutter: 10pt,
      nut(mau: xanh)[LỚP THỰC NGHIỆM][03 tiết: tình huống về mèo → dự đoán → thí nghiệm, mô hình hóa → luyện tập và vận dụng.],
      nut(mau: xanh-la)[LỚP ĐỐI CHỨNG][03 tiết: ngữ cảnh thông thường → dự đoán → thí nghiệm, mô hình hóa → luyện tập và vận dụng.],
    )
    #grid(columns: (1fr, 1fr), column-gutter: 10pt, xuong, xuong)
    #grid(columns: (1fr, 1fr), column-gutter: 10pt,
      nut[TRONG MỖI TIẾT][Phiếu hứng thú cuối tiết; quan sát mức tham gia; nhật kí thực hiện.],
      nut(mau: xanh-la)[TRONG MỖI TIẾT][Cùng phiếu hỏi, thời điểm đo và cách ghi nhận như lớp TN.],
    )
    #xuong
    #nut[SAU CAN THIỆP · CÙNG BÀI ĐO][Kiến thức cơ bản + vận dụng dạng B trong ngữ cảnh không có mèo; chấm theo mã ẩn tên lớp.]
    #xuong
    #nut[ĐỐI CHIẾU VÀ GIẢI THÍCH][So sánh mô tả, xem xét điểm nền; kết hợp quan sát và phỏng vấn; nêu rõ giới hạn của hai lớp.]
  ], caption: [Thiết kế hai nhóm và các thời điểm thu thập dữ liệu.],
)

*Điều kiện được giữ thống nhất:* GV, mục tiêu, số tiết, thí nghiệm, thời lượng thảo luận, lượng bài tập và cách đánh giá. Bài tập ở hai lớp tương đương về thao tác tư duy, số liệu và độ khó; khác biệt chủ yếu là hệ thống ngữ cảnh. Hai lớp được dạy gần nhau về thời gian; ghi nhận việc trao đổi học liệu giữa các lớp nếu có.

*Giới hạn suy luận:* một lớp cho mỗi điều kiện khiến đặc điểm lớp và can thiệp đi cùng nhau; cùng GV và điều chỉnh điểm nền không loại bỏ hoàn toàn vấn đề này.#nguon(8) Vì vậy, kết quả chính là bằng chứng thăm dò. Nếu mở rộng được số lớp, cần cập nhật đề cương và kế hoạch phân tích trước khi thu thập dữ liệu; không coi tăng số HS trong hai lớp là thay thế cho tăng số lớp.

#pagebreak()
== 13.9. Bộ tình huống và nguyên tắc xây dựng
Mỗi tình huống gồm: tư liệu có nguồn, mục tiêu, câu hỏi dự đoán, mô hình và giả thiết, nhiệm vụ học tập, sản phẩm mong đợi, đáp án và lưu ý an toàn. Sáu tình huống cốt lõi được dùng trong tiến trình; hai tình huống mở rộng chỉ dùng khi phù hợp thời lượng.

#nho[
#table(columns: (9mm, 37mm, 1fr, 31mm),
  table.header(nhan[Mã], nhan[Tình huống], nhan[Nhiệm vụ và giới hạn mô hình], nhan[Kiến thức / vai trò]),
  [TH1], [Mèo đẩy cửa khép hờ.], [So sánh tác dụng làm quay khi lực có cùng độ lớn, phương vuông góc cửa, nhưng điểm đặt cách bản lề khác nhau.], [Moment, cánh tay đòn.\ Mở đầu.],
  [TH2], [Cốc bị gạt dần ra mép bàn.], [Xét cốc đã đứng yên, bỏ lực đẩy; xác định khi đường tác dụng trọng lực ra ngoài miền đỡ. Phân biệt trượt với lật.], [Trọng tâm, cân bằng.\ Luyện tập.],
  [TH3], [Bế mèo sát người hoặc xa người.], [Dùng hình vẽ với cùng trọng lượng, so sánh moment đối với khớp; không thực hành giữ mèo ở tư thế bất tiện.], [Moment trọng lực.\ Hình thành kiến thức.],
  [TH4], [Mèo đứng trên phần ván nhô ra.], [Mô hình ván đồng chất và tải đặt tại một điểm; tìm vị trí giới hạn bắt đầu lật quanh mép bàn.], [Quy tắc moment.\ Luyện tập định lượng.],
  [TH5], [Mèo đứng lệch trên trụ cào móng.], [Xét trạng thái đứng yên, không xét cú nhảy; so sánh moment quanh mép đế và đề xuất tăng độ vững.], [Cân bằng vật rắn.\ Vận dụng.],
  [TH6], [Vặn nắp hộp thức ăn cho mèo.], [Mô hình hai lực tiếp tuyến song song, ngược chiều, bằng nhau; xác định khoảng cách giữa hai giá lực.], [Ngẫu lực.\ Hình thành kiến thức.],
  [MR1], [Mèo trên mặt đỡ hẹp.], [Từ ảnh gần trạng thái nghỉ, thảo luận vị trí trọng tâm và miền đỡ; không quy mọi chuyển động của đuôi về cân bằng tĩnh.], [Mở rộng định tính.],
  [MR2], [Video mèo tự xoay khi rơi.], [Đặt câu hỏi về giới hạn mô hình vật rắn; không yêu cầu giải bằng kiến thức của bài. Chỉ dùng video có sẵn.], [Mở rộng ngoài yêu cầu kiểm tra.],
)
]

*Tiêu chí duyệt học liệu:* đúng vật lí; phù hợp yêu cầu cần đạt; hình ảnh rõ; câu hỏi tạo được hoạt động tư duy; dùng được trong lớp học; tôn trọng quyền sử dụng tư liệu và an toàn. Không chọn video chỉ gây chú ý nhưng thiếu thông tin để phân tích.

*Thẩm định:* 03 người có chuyên môn Vật lí hoặc phương pháp dạy học nhận xét độc lập. Các lỗi vật lí phải được sửa trước khi thử nghiệm; phản hồi được ghi thành bảng “vấn đề – chỉnh sửa – lí do”. Phiên bản sử dụng chính thức được chốt trước khi dạy hai lớp.

#pagebreak()
== 13.10. Tiến trình dạy học dự kiến
Kế hoạch bài dạy được tổ chức theo bốn hoạt động: mở đầu, hình thành kiến thức, luyện tập và vận dụng; mỗi hoạt động xác định mục tiêu, nhiệm vụ, sản phẩm và cách tổ chức.#nguon(2) Phương án dưới đây dành cho 03 tiết, mỗi tiết 45 phút; thời gian đo trước và đo sau được bố trí riêng, thống nhất với nhà trường.

#nho[
#table(columns: (17mm, 1fr, 49mm),
  table.header(nhan[Thời điểm], nhan[Hoạt động của lớp TN], nhan[Sản phẩm / minh chứng]),
  [Trước học], [GV cung cấp ảnh, video; HS ghi một dự đoán. Tư liệu tự quay không bắt buộc và không có điểm thưởng riêng.], [Phiếu quan sát ngắn; mức tiếp cận học liệu được ghi nhận.],
  [Tiết 1\ 45 phút], [Mở đầu TH1 (7 phút); thí nghiệm và mô hình hóa moment, TH3 (23 phút); luyện tập xác định cánh tay đòn (12 phút); phiếu hứng thú (3 phút).], [Sơ đồ lực; phân biệt độ dài từ trục đến điểm đặt với khoảng cách đến giá lực.],
  [Tiết 2\ 45 phút], [Ôn dự đoán (5 phút); thí nghiệm quy tắc moment (15 phút); ngẫu lực qua TH6 (10 phút); TH4 (12 phút); phiếu hứng thú (3 phút).], [Kết quả thí nghiệm; phương trình moment; lời giải bài toán giới hạn lật.],
  [Tiết 3\ 45 phút], [Điều kiện cân bằng và TH2 (12 phút); nhóm phân tích TH5 (18 phút); vận dụng sang giá đỡ không có mèo (10 phút); mở rộng tự chọn (2 phút); phiếu hứng thú (3 phút).], [Đề xuất chống lật có căn cứ; lời giải tình huống chuyển giao.],
  [Sau học], [Bài kiểm tra chung 45 phút trong vòng 01 tuần; phỏng vấn tự nguyện sau kiểm tra.], [Điểm kiến thức; điểm vận dụng; nhận xét về học liệu.],
)
]

#figure(
  block(width: 100%)[
    #grid(columns: (1fr, 1fr, 1fr), column-gutter: 8pt,
      nut[QUAN SÁT → DỰ ĐOÁN][Hiện tượng nào cần giải thích? Lực nào có thể làm vật quay?],
      nut[MÔ HÌNH → KIỂM CHỨNG][Chọn hệ vật, trục và giá lực; đo hoặc tính; so với dự đoán.],
      nut[GIẢI THÍCH → VẬN DỤNG][Nêu kết luận và giới hạn; giải tình huống có ngữ cảnh khác.],
    )
  ], caption: [Chuỗi hoạt động tư duy được giữ thống nhất ở cả hai lớp.],
)

*Mô hình cốt lõi.* Độ lớn moment của lực đối với trục quay cố định là $M = F d$, trong đó $d$ là khoảng cách vuông góc từ trục đến giá của lực. Với hệ lực trong mặt phẳng, vật ở trạng thái cân bằng cần thỏa mãn $sum vec(F) = vec(0)$ và $sum M_O = 0$, theo quy ước dấu đã chọn. Ngẫu lực gồm hai lực song song, ngược chiều, bằng nhau, có hai giá khác nhau; độ lớn moment là $M = F a$, với $a$ là khoảng cách giữa hai giá lực.

Khi dùng TH5, độ cao của mèo không tự làm tăng moment của trọng lực nếu khoảng cách ngang đến mép đế không đổi. Đề xuất thiết kế cần căn cứ vào vị trí trọng tâm, bề rộng đế và loại lực được xét.

#pagebreak()
== 13.11. Công cụ và kế hoạch đo lường
#nho[
#table(columns: (28mm, 1fr, 35mm),
  table.header(nhan[Biến / dữ liệu], nhan[Công cụ và cách ghi điểm], nhan[Thời điểm]),
  [Kiến thức nền], [15 câu trắc nghiệm về lực, tổng hợp lực, khoảng cách vuông góc và kiến thức tiền đề; 15 điểm, quy đổi về thang 10.], [Trước can thiệp, 20 phút.],
  [Vận dụng kiến thức\ *Kết quả chính*], [Dạng A trước học và dạng B sau học: mỗi dạng 02 câu tự luận theo cùng ma trận; ngữ cảnh không có mèo. Mỗi câu 4 tiêu chí × 0–2 điểm; tổng 16, quy đổi thang 10.], [Trước: thêm 20 phút.\ Sau: 30 phút trong bài 45 phút.],
  [Kiến thức cơ bản], [12 câu trắc nghiệm về moment, ngẫu lực và cân bằng; 12 điểm, quy đổi thang 10; báo cáo riêng với vận dụng.], [Sau can thiệp: 15 phút trong bài 45 phút.],
  [Hứng thú tình huống], [Phiếu dự kiến 06 phát biểu, Likert 5 mức; 03 nhóm chỉ báo, mỗi nhóm 02 mục. Không có câu nhắc đến mèo.], [03 phút cuối mỗi tiết, cả hai lớp.],
  [Mức độ tham gia], [Phiếu quan sát theo các khoảng 5 phút: số HS tham gia nhiệm vụ, lượt giải thích có căn cứ, mức phối hợp nhóm.], [Trong 03 tiết, cùng quy tắc ghi ở hai lớp.],
  [Độ trung thành với kế hoạch], [Nhật kí GV: nội dung, thời lượng, thiết bị, sự cố, thay đổi hoạt động và mức hoàn thành nhiệm vụ.], [Sau mỗi tiết.],
  [Cảm nhận của HS], [Phỏng vấn 6–8 HS lớp TN tự nguyện, có mức học lực và mức thích mèo đa dạng; 10–15 phút/HS.], [Sau bài kiểm tra cuối.],
)
]

*Thử nghiệm công cụ.* Mời 03 chuyên gia góp ý mức phù hợp, độ rõ và sự tương ứng với mục tiêu. Thử cách hiểu phiếu hỏi ở 5–8 HS; thử bài kiểm tra trên một lớp ngoài mẫu có điều kiện học phù hợp. Hai dạng A/B được rà soát theo cùng ma trận, không xem là tương đương chỉ vì có cùng số câu. Nếu chưa đủ dữ liệu để xác nhận độ tương đương, dùng điểm A làm thông tin nền, không diễn giải chênh lệch B–A như mức tăng tuyệt đối.

*Chất lượng chấm điểm.* Lập đáp án và ví dụ chấm trước thực nghiệm; mã hóa bài để người chấm không biết lớp. Hai người chấm độc lập tối thiểu 25% số bài, chọn trải đều hai lớp và các mức điểm; báo cáo mức nhất trí trước khi thống nhất điểm cuối.

*Độ tin cậy.* Phân tích độ khó và độ phân biệt của câu trắc nghiệm. Với phiếu hứng thú, xem phân bố từng mục, tương quan giữa hai mục trong từng nhóm chỉ báo và phản hồi về cách hiểu; chỉ tính alpha hoặc omega cho tập mục có cơ sở đo cùng cấu trúc. Không dùng một ngưỡng độ tin cậy duy nhất để khẳng định công cụ đã có giá trị.

#pagebreak()
== 13.12. Phương án xử lí và diễn giải dữ liệu
*Chuẩn bị dữ liệu.* Dùng mã HS để ghép các lần đo; tách bảng thông tin nhận diện khỏi dữ liệu phân tích. Kiểm tra điểm bất thường theo bài gốc; ghi số HS tham gia, vắng mặt và thiếu dữ liệu ở từng thời điểm. Không thay điểm thiếu bằng 0; báo cáo số quan sát thực dùng cho từng kết quả.

*Phân tích chính với hai lớp.* Trình bày trung bình, độ lệch chuẩn, trung vị, khoảng tứ phân vị và biểu đồ phân bố điểm vận dụng sau học; đối chiếu với điểm trước học. Báo cáo chênh lệch trung bình và cỡ khác biệt chuẩn hóa Hedges’ $g$ như mô tả của hai lớp quan sát được. Phân tích theo từng tiêu chí chấm giúp nhận diện HS tiến bộ hoặc còn khó ở bước nào.

Không dùng kiểm định $t$, Mann–Whitney hay ANCOVA ở cấp HS để khẳng định hiệu quả can thiệp khi mỗi điều kiện chỉ có một lớp; các cách này không giải quyết sự phụ thuộc trong lớp và sự lẫn lộn giữa lớp với can thiệp. Không báo cáo khoảng tin cậy suy rộng cho hiệu quả dựa trên giả định toàn bộ HS độc lập. Nếu có đủ số lớp ở giai đoạn mở rộng, kế hoạch phân tích theo cụm và tính cỡ mẫu phải được lập riêng trước khi triển khai.

*Kết quả bổ trợ.* Mô tả điểm kiến thức cơ bản; điểm từng nhóm chỉ báo hứng thú theo tiết; số liệu tham gia học tập. Ba lần đo của cùng HS không được coi là ba quan sát độc lập. Phân tích theo mức quen thuộc với mèo chỉ nhằm thăm dò, không kết luận khác biệt nhóm từ mẫu quá nhỏ.

*Dữ liệu định tính.* Mã hóa câu trả lời theo các chủ đề: sự gần gũi, quá trình hiểu kiến thức, khó khăn mô hình hóa, cảm xúc và mức phù hợp của học liệu. Giữ lại ý kiến trái chiều; đối chiếu phỏng vấn với bài làm và nhật kí quan sát. Không dùng một phát biểu tích cực riêng lẻ để đại diện cho toàn lớp.

*Công cụ xử lí:* bảng tính và JASP hoặc R; lưu bảng mã biến, quy tắc tính điểm và các bước xử lí để có thể kiểm tra lại.

== 13.13. Đạo đức nghiên cứu và hạn chế
Thống nhất kế hoạch với nhà trường và GV trước khi thực hiện; lấy sự đồng thuận phù hợp của HS và cha mẹ/người giám hộ theo quy trình được đơn vị chấp thuận. Việc cho phép sử dụng dữ liệu nghiên cứu là tự nguyện; từ chối không ảnh hưởng quyền học tập hay điểm số. Bài đo nghiên cứu không tự động dùng làm điểm đánh giá thường xuyên.

Không mang mèo vào lớp, không thả, đẩy, làm giật mình hay ép mèo thực hiện hành vi. HS có thể dùng hoàn toàn tư liệu do GV cung cấp. Video được ghi nguồn; tránh dữ liệu nhận diện cá nhân và không công khai tư liệu của HS khi chưa được cho phép. Dữ liệu có mã được lưu với quyền truy cập giới hạn cho nhóm nghiên cứu và GVHD; thời hạn lưu được thống nhất trước thu thập. Sau nghiên cứu, chia sẻ bộ học liệu cho lớp ĐC.

Các hạn chế chính gồm mẫu thuận tiện ở một trường, một lớp mỗi điều kiện, can thiệp ngắn và khả năng có hiệu ứng mới lạ. Nghiên cứu chưa đánh giá tác động lâu dài, chưa tách được riêng hiệu ứng “yêu thích mèo” khỏi toàn bộ cách tổ chức ngữ cảnh; các kết luận phải giữ đúng phạm vi này.

#pagebreak()
= 14. Nội dung nghiên cứu và tiến độ thực hiện
Thời gian dự kiến 08 tháng. Tháng bắt đầu và kết thúc để trống chờ thống nhất với trường; T4 được bố trí trùng thời điểm hai lớp học bài trong kế hoạch giáo dục của nhà trường.

#let co = table.cell(fill: xanh.lighten(82%), align: center)[●]
#let khong = []
#nho[
#table(columns: (1fr, 8mm, 8mm, 8mm, 8mm, 8mm, 8mm, 8mm, 8mm), inset: (x: 3pt, y: 7pt),
  table.header(nhan[Công việc], ..range(1,9).map(i => nhan[T#i])),
  [1. Tổng quan; xác định trường và lịch dạy], co, co, khong, khong, khong, khong, khong, khong,
  [2. Khảo sát GV, điều kiện triển khai], khong, co, khong, khong, khong, khong, khong, khong,
  [3. Xây dựng tình huống, kế hoạch, công cụ], khong, co, co, khong, khong, khong, khong, khong,
  [4. Thẩm định, thử công cụ, chỉnh sửa], khong, khong, co, khong, khong, khong, khong, khong,
  [5. Đo trước, dạy thực nghiệm, đo sau], khong, khong, khong, co, khong, khong, khong, khong,
  [6. Chấm bài, phỏng vấn, phân tích], khong, khong, khong, co, co, khong, khong, khong,
  [7. Viết báo cáo, hoàn thiện học liệu], khong, khong, khong, khong, co, co, co, khong,
  [8. Lấy góp ý, chỉnh sửa và nghiệm thu], khong, khong, khong, khong, khong, khong, co, co,
)
]
#align(center, text(size: 10.5pt, style: "italic")[Bảng tiến độ: ● biểu thị tháng thực hiện công việc.])

== Các mốc kiểm soát
- *Cuối T1:* có đầu mối phối hợp và lịch dạy dự kiến; xác định tính khả thi trước khi phát triển toàn bộ học liệu.
- *Cuối T3:* chốt bộ học liệu, ma trận đánh giá, quy tắc chấm, kế hoạch thu thập và xử lí dữ liệu; hoàn tất thủ tục triển khai.
- *Cuối T4:* hoàn thành dạy và các lần đo; kiểm tra số lượng dữ liệu, lưu nhật kí thay đổi.
- *Cuối T6:* hoàn thành kết quả phân tích và bản thảo báo cáo.
- *Cuối T8:* nộp báo cáo, phụ lục và sản phẩm học liệu đã chỉnh sửa.

== Phương án xử lí khi điều kiện thay đổi
Nếu lịch học thay đổi, dịch chuyển các mốc tương ứng nhưng giữ thứ tự thẩm định → thử công cụ → thực nghiệm. Nếu chưa chuẩn bị xong trước tuần dạy bài, chuyển thời điểm triển khai theo thỏa thuận mới; không thu thập dữ liệu rồi hoàn thiện công cụ hồi cứu.

Nếu không bố trí đủ 03 tiết, điều chỉnh kế hoạch cho cả hai lớp trước triển khai và thử lại mức phù hợp của nhiệm vụ. Khi một lớp không thể tiếp tục, báo cáo phần đã thực hiện như nghiên cứu khả thi và cập nhật phạm vi; không giữ kết luận so sánh có đối chứng.

#pagebreak()
= 15. Sản phẩm và địa chỉ ứng dụng
== 15.1. Sản phẩm dự kiến
#nho[
#table(columns: (37mm, 17mm, 1fr),
  table.header(nhan[Sản phẩm], nhan[Số lượng], nhan[Yêu cầu]),
  [Bộ tình huống về mèo], [08], [06 cốt lõi, 02 mở rộng; có nguồn tư liệu, nhiệm vụ, mô hình, đáp án và giới hạn sử dụng.],
  [Kế hoạch bài dạy], [02 bộ], [Một bộ cho lớp TN và một bộ cho lớp ĐC, mỗi bộ 03 tiết; có đối chiếu mục tiêu và thời lượng.],
  [Bộ công cụ đánh giá], [01 bộ], [Đề và ma trận; bảng tiêu chí chấm; phiếu hứng thú; phiếu quan sát; hướng dẫn phỏng vấn; kết quả thử công cụ.],
  [Hồ sơ dữ liệu], [01 bộ], [Dữ liệu bỏ thông tin nhận diện, bảng mã, nhật kí xử lí, minh chứng chấm; sử dụng trong phạm vi được đồng ý.],
  [Báo cáo tổng kết], [01], [Trình bày quy trình, kết quả, hạn chế và khuyến nghị; kèm phụ lục đủ để kiểm tra và áp dụng.],
)
]

== 15.2. Đóng góp và địa chỉ ứng dụng
Đề tài đề xuất quy trình lựa chọn và sử dụng ngữ cảnh xuyên suốt cho một bài Vật lí, cùng bộ học liệu có thể điều chỉnh theo điều kiện lớp học. Sản phẩm dự kiến phục vụ GV tại trường phối hợp và sinh viên ngành Sư phạm Vật lí trong học tập, thực hành thiết kế bài dạy. Một báo cáo hội thảo sinh viên có thể được phát triển từ kết quả nếu đáp ứng yêu cầu chất lượng; không xem việc công bố là kết quả đã được bảo đảm.

== 15.3. Cấu trúc dự kiến của báo cáo tổng kết
+ *Mở đầu:* lí do, mục tiêu, câu hỏi, giả thuyết, nhiệm vụ, phạm vi và phương pháp.
+ *Chương 1. Cơ sở lí luận và thực tiễn:* dạy học theo ngữ cảnh; hứng thú tình huống; vận dụng kiến thức; khảo sát điều kiện dạy học.
+ *Chương 2. Xây dựng và sử dụng bộ tình huống:* phân tích bài học; nguyên tắc và quy trình thiết kế; bộ tình huống; kế hoạch dạy học; thẩm định.
+ *Chương 3. Thực nghiệm sư phạm:* mẫu, công cụ, quy trình, kết quả định lượng và định tính; bàn luận và hạn chế.
+ *Kết luận, kiến nghị, tài liệu tham khảo và phụ lục.*

== 15.4. Tiêu chí hoàn thành đề tài
Hoàn thành đủ sản phẩm; sửa các lỗi vật lí và lỗi công cụ đã phát hiện; công khai trong báo cáo những thay đổi so với đề cương; trình bày đầy đủ kết quả thuận và không thuận giả thuyết. Chất lượng đề tài được đánh giá qua độ rõ của thiết kế, tính phù hợp của học liệu và sự trung thực của diễn giải, không phụ thuộc vào việc lớp TN có điểm cao hơn hay không.

#pagebreak()
= 16. Kinh phí thực hiện đề tài
Tổng kinh phí dự kiến: *2.750.000 đồng* (Hai triệu bảy trăm năm mươi nghìn đồng). Dự toán phục vụ phương án 02 lớp, khoảng 80 HS; mức chi và nguồn cấp được xác định khi đăng ký đề tài.

#nho[
#table(columns: (9mm, 1fr, 36mm, 30mm),
  table.header(nhan[TT], nhan[Nội dung chi], nhan[Cách tính dự kiến], nhan[Thành tiền (đ)]),
  [1], [In đề kiểm tra, phiếu hỏi, phiếu học tập và phiếu quan sát], [1.000 trang × 500 đ], [500.000],
  [2], [Vật tư mô hình: ván nhỏ, tải trọng, giá đỡ và vật dụng thay thế], [01 bộ × 750.000 đ], [750.000],
  [3], [Đi lại khảo sát, dạy học và thu thập dữ liệu], [10 lượt × 100.000 đ], [1.000.000],
  [4], [In, đóng quyển báo cáo và phụ lục], [05 bộ × 100.000 đ], [500.000],
  [5], [Phần mềm và tư liệu có quyền sử dụng miễn phí], [JASP/R; tư liệu phù hợp], [0],
  table.cell(colspan: 3, fill: nhat)[*Tổng cộng*], nhan[2.750.000],
)
]

Máy tính, máy chiếu và dụng cụ thí nghiệm sẵn có được sử dụng theo điều kiện của đơn vị phối hợp. Dự toán không bao gồm khoản trả cho HS để đổi lấy việc tham gia nghiên cứu. Khi điều kiện triển khai thay đổi, lập dự toán điều chỉnh trước khi phát sinh chi phí.

#v(6mm)
#nho[
  *Nguồn kinh phí đề nghị:* …………………………………………………………\
  *Nguồn kinh phí khác (nếu có):* …………………………………………………
]
#v(9mm)
#align(right)[_TP. Hồ Chí Minh, ngày …… tháng …… năm ……_]
#v(7mm)
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  align(center)[*NGƯỜI HƯỚNG DẪN KHOA HỌC*\ _Ký, ghi rõ họ tên_ #v(23mm) *#gvhd*],
  align(center)[*SINH VIÊN THỰC HIỆN*\ _Ký, ghi rõ họ tên_ #v(23mm) *#sv*],
)
#v(12mm)
#align(center)[*XÁC NHẬN CỦA ĐƠN VỊ*\ _Theo quy trình đăng ký đề tài của Trường_]

#pagebreak()
= Tài liệu tham khảo
#set par(leading: 5pt, spacing: 7pt)
#set text(size: 12pt)
#refitem(1)[Bộ Giáo dục và Đào tạo. (2018). _Chương trình giáo dục phổ thông môn Vật lí_ (ban hành kèm theo Thông tư số 32/2018/TT-BGDĐT ngày 26/12/2018). #link("https://thcsandong.haiphong.edu.vn/van-ban-bo-gddt/chuong-trinh-giao-duc-pho-thong-mon-vat-ly-ban-hanh-kem-theo-thong-tu-so-322018/vbct/20343/91436")[Bản đăng trên cổng thông tin giáo dục Hải Phòng].]
#refitem(2)[Bộ Giáo dục và Đào tạo. (2020). _Công văn số 5512/BGDĐT-GDTrH ngày 18/12/2020 về việc xây dựng và tổ chức thực hiện kế hoạch giáo dục của nhà trường_; Phụ lục IV: Khung kế hoạch bài dạy. #link("https://thcsvotruongtoan.hcm.edu.vn/van-ban/5512bgddt-gdtrh/vbctmb/78260/552438")[Trang văn bản của Trường THCS Võ Trường Toản].]
#refitem(3)[Vũ Văn Hùng (Tổng chủ biên), Bùi Gia Thịnh (Chủ biên), Phạm Kim Chung, Tô Giang, Nguyễn Xuân Quang, & Nguyễn Văn Thụ. (2022). _Vật lí 10_ (Kết nối tri thức với cuộc sống). Nhà xuất bản Giáo dục Việt Nam. ISBN 978-604-0-31092-7.]
#refitem(4)[Bennett, J., Lubben, F., & Hogarth, S. (2007). Bringing science to life: A synthesis of the research evidence on the effects of context-based and STS approaches to science teaching. _Science Education, 91_(3), 347–370. #link("https://doi.org/10.1002/sce.20186")[https://doi.org/10.1002/sce.20186]]
#refitem(5)[Linnenbrink-Garcia, L., Durik, A. M., Conley, A. M., Barron, K. E., Tauer, J. M., Karabenick, S. A., & Harackiewicz, J. M. (2010). Measuring situational interest in academic domains. _Educational and Psychological Measurement, 70_(4), 647–671. #link("https://doi.org/10.1177/0013164409355699")[https://doi.org/10.1177/0013164409355699]]
#refitem(6)[Dương Diệp Thanh Hiền, & Huỳnh Xuân Lâm. (2024). Thiết kế, chế tạo bộ thí nghiệm mô men lực và vận dụng trong dạy học Vật lí trung học phổ thông theo chương trình 2018. _TNU Journal of Science and Technology, 229_(01/S), 96–102. #link("https://doi.org/10.34238/tnu-jst.9208")[https://doi.org/10.34238/tnu-jst.9208]]
#refitem(7)[Kane, T. R., & Scher, M. P. (1969). A dynamical explanation of the falling cat phenomenon. _International Journal of Solids and Structures, 5_(7), 663–670. #link("https://doi.org/10.1016/0020-7683(69)90086-9")[https://doi.org/10.1016/0020-7683(69)90086-9]]
#refitem(8)[What Works Clearinghouse. (2022). _What Works Clearinghouse procedures and standards handbook, version 5.0_. U.S. Department of Education, Institute of Education Sciences. #link("https://ies.ed.gov/ncee/wwc/Docs/referenceresources/Final_WWC-HandbookVer5_0-0-508.pdf")[Bản PDF của Institute of Education Sciences].]

#set text(size: 13pt)
#set par(leading: 6.5pt, spacing: 7pt)
#pagebreak()
= Phụ lục A. Minh họa tình huống và mô hình
== A1. Mèo đứng trên tấm ván nhô ra khỏi bàn
*Đề bài dự kiến.* Tấm ván đồng chất dài $1","20 thin upright(m)$, khối lượng $2","0 thin upright("kg")$, đặt trên bàn; phần nhô ra khỏi mép bàn dài $0","40 thin upright(m)$. Mô hình con mèo bằng tải trọng $3","0 thin upright("kg")$ đặt tại vị trí cách mép bàn một đoạn $x$ trên phần nhô ra. Coi tải đứng yên, ván cứng, không trượt. Tìm giá trị giới hạn của $x$ trước khi ván bắt đầu lật.

#figure(image("hinh/mo-hinh-van-meo.svg", width: 100%), caption: [Sơ đồ lực tại ngưỡng bắt đầu lật; kích thước minh họa không theo tỉ lệ.])

*Mô hình và lời giải.* Xét hệ ván và tải. Mép bàn O là trục quay tại ngưỡng lật; trọng tâm ván nằm phía trong bàn, cách O một đoạn $0","20 thin upright(m)$. Tại ngưỡng, phản lực đỡ đi qua O nên không tạo moment đối với O:
$ m_"ván" g dot 0","20 = m_"mèo" g x_"gh". $
$ x_"gh" = (2","0 dot 0","20) / (3","0) approx 0","133 thin upright(m) = 13","3 thin upright("cm"). $
Với $x < x_"gh"$, hệ chưa lật theo mô hình; tại $x = x_"gh"$ hệ ở ngưỡng lật; vượt ngưỡng, moment làm lật lớn hơn moment giữ. Không thử bằng mèo thật; dùng tải trọng nhỏ trên mô hình có chặn an toàn.

== A2. Điều chỉnh trụ cào móng để tăng độ vững
Cho ảnh mô hình trụ và vị trí tải; HS xác định mép đế có thể là trục lật, vẽ trọng lực của trụ và của tải rồi so sánh moment. Các phương án có thể gồm mở rộng đế theo phía có nguy cơ lật, tăng khối lượng phần đế hoặc đưa vị trí tải về gần tâm đế.

Khi so sánh hai phương án, phải giữ rõ giả thiết về lực và vị trí tải. Nếu chỉ xét trọng lực trong trạng thái đứng yên, khoảng cách ngang đến trục lật quyết định moment; không kết luận “đứng càng cao thì moment trọng lực càng lớn” khi khoảng cách ngang giữ nguyên. Tác động của lực ngang hoặc cú nhảy thuộc mô hình khác.

#pagebreak()
= Phụ lục B. Đánh giá năng lực vận dụng
== B1. Bảng tiêu chí chấm dự kiến
Mỗi câu tự luận được chấm theo 04 tiêu chí, mỗi tiêu chí 0–2 điểm. Hai câu có tổng tối đa 16 điểm; điểm quy đổi bằng tổng điểm nhân $10/16$. Người chấm dùng đáp án riêng của từng câu để áp dụng các mô tả dưới đây.

#nho[
#table(columns: (29mm, 1fr, 1fr, 1fr),
  table.header(nhan[Tiêu chí], nhan[0 điểm], nhan[1 điểm], nhan[2 điểm]),
  [1. Nhận diện và mô hình hóa], [Không xác định được hệ, lực hay trục liên quan.], [Nêu được một số yếu tố nhưng thiếu lực hoặc nhầm khoảng cách cần dùng.], [Chọn đúng hệ, trục, lực và cánh tay đòn; nêu giả thiết cần thiết.],
  [2. Lựa chọn kiến thức], [Không nêu quy tắc phù hợp hoặc dùng sai bản chất.], [Chọn được quy tắc nhưng biểu diễn còn thiếu hoặc chưa nhất quán.], [Chọn đúng điều kiện cân bằng hoặc quy tắc moment; biểu diễn đúng dấu, đại lượng.],
  [3. Thực hiện lập luận], [Không có bước giải phù hợp.], [Có hướng giải đúng nhưng tính toán hoặc liên kết lập luận chưa hoàn chỉnh.], [Lập luận và tính toán đúng; đơn vị phù hợp; kết quả nhất quán với dữ kiện.],
  [4. Giải thích và đề xuất], [Không kết luận hoặc kết luận trái kết quả.], [Có kết luận nhưng thiếu căn cứ hoặc chưa xét điều kiện áp dụng.], [Giải thích theo mô hình; đề xuất hợp lí; chỉ ra điều kiện hay giới hạn liên quan.],
)
]

== B2. Câu hỏi minh họa không dùng ngữ cảnh mèo
*Nhiệm vụ 1 – Mở cửa.* Một cánh cửa quay quanh trục bản lề thẳng đứng. Để tạo moment $12 thin upright(N) thin upright(m)$, người dùng tác dụng lực nằm ngang, vuông góc mặt cửa tại điểm cách trục $0","80 thin upright(m)$. Tính lực cần thiết. Nếu đẩy tại điểm cách trục $0","20 thin upright(m)$ thì lực thay đổi thế nào? Vẽ mô hình và giải thích cách đẩy thuận lợi hơn, nêu điều kiện so sánh.

*Định hướng chấm:* xác định đúng trục và cánh tay đòn; dùng $F = M/d$; thu được $15 thin upright(N)$ và $60 thin upright(N)$; kết luận đẩy xa bản lề cần lực nhỏ hơn khi giữ cùng moment và cùng phương lực.

*Nhiệm vụ 2 – Xe đẩy hàng.* Xe có trọng lượng $200 thin upright(N)$ đặt tại trọng tâm cách trục bánh xe $0","30 thin upright(m)$ về phía tay cầm. Hàng nặng $300 thin upright(N)$ có trọng tâm cách trục $0","50 thin upright(m)$ cùng phía. Người dùng nâng thẳng đứng tại tay cầm cách trục $1","00 thin upright(m)$ để xe nằm ngang, đứng yên. Tính lực nâng, phản lực tại trục bánh và đề xuất cách xếp hàng giúp giảm lực nâng.

*Định hướng chấm:* $F dot 1","00 = 200 dot 0","30 + 300 dot 0","50$, suy ra $F = 210 thin upright(N)$; phản lực $N = 200 + 300 - 210 = 290 thin upright(N)$. Đưa trọng tâm hàng về gần trục làm giảm moment của hàng, với điều kiện vẫn bảo đảm ổn định và hàng được giữ chắc. Đây là ví dụ để xây dựng công cụ, chưa thay thế bộ đề đã thử nghiệm.

#pagebreak()
= Phụ lục C. Phiếu hứng thú và hướng dẫn thu thập
== C1. Phiếu hứng thú tình huống dự kiến
*Mã HS:* ……………… *Lớp (mã):* ……………… *Tiết:* ………………

Em hãy chọn mức phù hợp với trải nghiệm của mình trong *tiết học vừa kết thúc*. Không có câu trả lời đúng hoặc sai. Phiếu không dùng để cho điểm môn học.

*Mức trả lời:* 1 – Hoàn toàn không đồng ý; 2 – Không đồng ý; 3 – Phân vân; 4 – Đồng ý; 5 – Hoàn toàn đồng ý.

#nho[
#table(columns: (10mm, 1fr, 9mm, 9mm, 9mm, 9mm, 9mm),
  table.header(nhan[Mã], nhan[Phát biểu], nhan[1], nhan[2], nhan[3], nhan[4], nhan[5]),
  [HT1], [Tình huống mở đầu khiến em muốn tìm hiểu lời giải thích.], [○], [○], [○], [○], [○],
  [HT2], [Những vấn đề được nêu trong tiết học thu hút sự chú ý của em.], [○], [○], [○], [○], [○],
  [HT3], [Em thấy thích thú khi thực hiện các nhiệm vụ trong tiết học.], [○], [○], [○], [○], [○],
  [HT4], [Đến cuối tiết học, em vẫn muốn tiếp tục tìm hiểu nội dung vừa học.], [○], [○], [○], [○], [○],
  [HT5], [Nội dung tiết học giúp em thấy kiến thức vật lí có ích trong đời sống.], [○], [○], [○], [○], [○],
  [HT6], [Em thấy việc hiểu các kiến thức trong tiết học này có ý nghĩa với mình.], [○], [○], [○], [○], [○],
)
]

*Cách tổng hợp dự kiến:* HT1–HT2: khơi gợi; HT3–HT4: duy trì về cảm xúc; HT5–HT6: giá trị cảm nhận. Lấy trung bình hai mục trong mỗi nhóm ở từng tiết; nếu thiếu một mục, không tính điểm nhóm của tiết đó. Báo cáo số phiếu hợp lệ và phân bố từng mục; không tự gộp thành một điểm chung khi chưa có cơ sở.

Các phát biểu trên do đề tài xây dựng, tham khảo cấu trúc của Linnenbrink-Garcia và cộng sự (2010), không phải bản dịch chuẩn hóa hay thang đo đã được kiểm định.#nguon(5) Cần thẩm định, thử cách hiểu và chốt phiên bản trước thực nghiệm.

== C2. Quan sát và phỏng vấn bổ trợ
*Phiếu quan sát:* ghi mã lớp, tiết, thời điểm, hoạt động; cứ 5 phút ghi số HS đang thực hiện nhiệm vụ trên tổng số HS có mặt, số lượt giải thích có sử dụng kiến thức vật lí và một mô tả hành vi tiêu biểu. Dùng cùng định nghĩa “tham gia nhiệm vụ” cho cả hai lớp; không suy hứng thú chỉ từ việc cười hoặc xem video.

*Câu hỏi phỏng vấn gợi ý:*
+ Tình huống nào giúp em hiểu bài rõ hơn? Em có thể nêu một ví dụ cụ thể không?
+ Khi chuyển từ hình ảnh sang sơ đồ lực và phép tính, em gặp khó khăn ở bước nào?
+ Em có dùng được cách giải thích đó cho tình huống khác không? Hãy thử nêu một trường hợp.
+ Có hoạt động nào khiến em khó tập trung hoặc không thoải mái? Em đề nghị thay đổi điều gì?

Ghi âm chỉ khi được đồng ý; nếu không, ghi chép và xác nhận lại ý chính. Trích dẫn trong báo cáo dùng mã số, tránh thông tin có thể nhận diện HS.
