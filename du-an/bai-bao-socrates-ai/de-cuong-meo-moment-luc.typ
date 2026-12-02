// Biên tập từ đề cương Markdown; bố cục tham chiếu de-cuong-thu-hoi-nang-luong-set.typ.
// Biên dịch tại gốc dự án:
// typst compile du-an/bai-bao-socrates-ai/de-cuong-meo-moment-luc.typ du-an/bai-bao-socrates-ai/de-cuong-meo-moment-luc.pdf
// Thông tin cá nhân giữ theo mẫu, đã được người dùng xác nhận.
#let sv = "Chung Diệu Minh"
#let mssv = "51.01.102.011"
#let lop = "K51 SPLY"
#let gvhd = "TS. Lê Hải Mỹ Ngân"
#let ten = [Sử dụng tình huống gợi cảm xúc trong dạy học bài “Moment lực. Cân bằng của vật rắn” (Vật lí 10): trường hợp tình huống về loài mèo]
#let xanh = rgb("124874")
#let do = rgb("b93640")
#let nhat = rgb("edf3f8")
#let xam = rgb("4b5563")
#let vien = rgb("bbc7d1")
#let xanh-la = rgb("176b61")
#let sans = ("Segoe UI", "Arial")
#set document(title: "Đề cương NCKH – Tình huống gợi cảm xúc trong dạy học Moment lực", author: sv, date: datetime(year: 2026, month: 11, day: 29))
#set page(paper: "a4", margin: (left: 25mm, right: 20mm, top: 22mm, bottom: 21mm),
  header: context {
    set par(first-line-indent: 0pt)
    if here().page() > 1 {
      set text(font: sans, size: 8pt, fill: xam)
      grid(columns: (1fr, auto), [KHOA VẬT LÍ · TRƯỜNG ĐHSP TP. HỒ CHÍ MINH], [ĐỀ CƯƠNG NCKH SINH VIÊN])
      v(3pt)
      line(length: 100%, stroke: .5pt + vien)
    }
  },
  footer: context {
    set par(first-line-indent: 0pt)
    set text(font: sans, size: 8pt, fill: xam)
    line(length: 100%, stroke: .4pt + vien)
    v(3pt)
    grid(columns: (1fr, auto), [#sv · #mssv], [#counter(page).display()])
  },
)
#set text(font: "Times New Roman", size: 12.5pt, lang: "vi", fill: rgb("17212b"))
#set par(justify: true, leading: 8.5pt, spacing: 10pt, first-line-indent: (amount: 8mm, all: true))
#set list(indent: 10pt, body-indent: 5pt, spacing: .7em)
#set enum(indent: 10pt, body-indent: 5pt, spacing: .7em)
#set heading(numbering: none)
#show heading: set par(first-line-indent: 0pt)
#show table: set par(first-line-indent: 0pt)
#show figure: set par(first-line-indent: 0pt)
#show list: set par(first-line-indent: 0pt)
#show enum: set par(first-line-indent: 0pt)
#show heading.where(level: 1): it => block(width: 100%, sticky: true, above: 16pt, below: 10pt, inset: (x: 9pt, y: 7pt), fill: nhat, stroke: (left: 3pt + do))[
  #text(size: 13pt, weight: "bold", fill: xanh, upper(it.body))
]
#show heading.where(level: 2): it => block(sticky: true, above: 13pt, below: 7pt)[#text(size: 13pt, weight: "bold", fill: xanh, it.body)]
#show link: set text(fill: xanh)
#set table(inset: 5pt, stroke: .5pt + vien, align: left + horizon)
#set table.cell(breakable: false)
#set figure(gap: 7pt)
#show figure: set block(above: 11pt, below: 11pt)
#show figure.caption: set text(size: 11.2pt)
#let nho(body) = {
  set text(size: 11.2pt)
  set par(first-line-indent: 0pt, justify: false, leading: 6pt, spacing: 7pt)
  body
}
#let nhan(body) = table.cell(fill: nhat)[*#body*]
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
    #set par(first-line-indent: 0pt, justify: false, leading: .48em)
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

// Sơ đồ dùng từ khóa; phần giải thích đặt ngoài nút.
#let o(body, mau: xanh) = block(width: 100%, inset: (x: 6pt, y: 8pt), radius: 3pt,
  fill: mau.lighten(94%), stroke: .7pt + mau.lighten(35%), breakable: false)[
  #set par(first-line-indent: 0pt, justify: false, leading: 3pt)
  #align(center, text(font: sans, size: 10.5pt, weight: "semibold", fill: mau, body))
]
#let mui = align(center + horizon, text(size: 16pt, fill: xanh)[→])
#let chuoi(..items) = {
  let nodes = items.pos()
  let cells = ()
  let cols = ()
  for (i, node) in nodes.enumerate() {
    if i > 0 { cells.push(mui); cols.push(6mm) }
    cells.push(o(node)); cols.push(1fr)
  }
  grid(columns: cols, align: horizon, ..cells)
}


= 1–9. Thông tin chung về đề tài
#nho[
#table(columns: (43mm, 1fr),
  nhan[1. Tên đề tài], [*#ten*],
  nhan[2. Mã số], [#trong],
  nhan[3. Lĩnh vực], [Khoa học giáo dục – Phương pháp dạy học Vật lí.],
  nhan[4. Loại hình], [Nghiên cứu ứng dụng.],
  nhan[5. Thời gian], [08 tháng; từ tháng ……/…… đến tháng ……/……],
  nhan[6. Cơ quan chủ trì], [Trường Đại học Sư phạm Thành phố Hồ Chí Minh.\ Đơn vị chuyên môn: Khoa Vật lí.],
  nhan[7. Sinh viên thực hiện], [*#sv* · MSSV: #mssv\ Lớp: #lop\ Điện thoại / E-mail: #trong],
  nhan[Người hướng dẫn khoa học], [*#gvhd* · Khoa Vật lí – Trường ĐHSP TP.HCM.],
  nhan[8. Người phối hợp], [GV phổ thông hỗ trợ giảng dạy, thu thập dữ liệu.\ Họ và tên: #trong],
  nhan[9. Đơn vị phối hợp], [Trường THPT: #trong\ Lớp thực nghiệm: ………… Lớp đối chứng: …………\ Thời gian thực nghiệm: ………………………………],
)
]

== Khái quát nghiên cứu
Trong giờ học, GV có thể dùng hình ảnh vui nhộn, gần gũi để tạo hứng thú cho HS. Tuy nhiên, các nghiên cứu về vấn đề này cho kết quả chưa thống nhất: yếu tố gợi cảm xúc có thể giúp người học hiểu bài tốt hơn,#nguon(16) nhưng cũng có thể làm người học phân tán;#nguon(8)#nguon(15) ở trong nước, chưa thấy nghiên cứu nào kiểm chứng điều này trong dạy học Vật lí. Đề tài xây dựng các tình huống gợi cảm xúc, cụ thể là tình huống về loài mèo (gồm ảnh, video và mô hình), và sử dụng trong dạy học bài “Moment lực. Cân bằng của vật rắn” (Vật lí 10). Lớp thực nghiệm học với các tình huống này, còn lớp đối chứng học với những tình huống về đồ vật quen thuộc có cùng nội dung vật lí. Qua đó, đề tài tìm hiểu tính khả thi của bộ tình huống, đồng thời so sánh hứng thú và khả năng vận dụng kiến thức của học sinh ở hai lớp.

#figure(chuoi([08 tình huống], [05 tiết mỗi lớp], [02 lớp so sánh]), caption: [Quy mô dự kiến của đề tài.])

Trong đề cương, các chữ viết tắt được dùng như sau: *GV* – giáo viên; *HS* – học sinh; *TN* – thực nghiệm; *ĐC* – đối chứng.

#pagebreak()
= 10. Tình hình nghiên cứu
Ở nước ngoài, tổng quan của Bennett và cộng sự (2007) cho thấy dạy học theo ngữ cảnh giúp HS có thái độ tích cực hơn với môn khoa học, còn mức độ hiểu kiến thức thì nhìn chung không khác nhiều so với cách dạy thông thường.#nguon(7) Hidi và Renninger (2006) mô tả sự phát triển của hứng thú qua bốn giai đoạn. Theo đó, hứng thú nảy sinh từ một tình huống cụ thể, nếu được nuôi dưỡng, có thể dần trở thành hứng thú lâu dài với môn học.#nguon(9) Dựa trên quan điểm này, Linnenbrink-Garcia và cộng sự (2010) xây dựng thang đo hứng thú tình huống gồm ba thành phần: hứng thú được khơi gợi, hứng thú được duy trì nhờ cảm xúc và hứng thú được duy trì vì người học thấy nội dung có giá trị.#nguon(11)

Riêng với nội dung moment lực, Ortiz, Heron và Shaffer (2005) nhận thấy nhiều sinh viên gặp khó khăn khi dự đoán và giải thích sự cân bằng của một vật đặt trên điểm tựa. Một quan niệm khá phổ biến là vật sẽ cân bằng khi khối lượng hai bên điểm tựa bằng nhau, nghĩa là người học chưa tính đến cánh tay đòn.#nguon(14) Đây cũng là khó khăn mà các tình huống trong đề tài muốn giúp HS vượt qua.

Một số nghiên cứu khác quan tâm đến cảm xúc của con người khi xem hình ảnh con vật. Trong thí nghiệm của Nittono và cộng sự (2012), những người vừa xem ảnh chó con, mèo con làm các bài tập cần sự cẩn thận (như dùng nhíp gắp chi tiết nhỏ) chính xác hơn những người xem ảnh chó, mèo trưởng thành.#nguon(13) Khảo sát gần 6.800 người của Myrick (2015) cho thấy người xem video mèo trên mạng thường thấy phấn chấn hơn và bớt buồn bực sau khi xem, dù đây là kết quả do người tham gia tự đánh giá.#nguon(12) Trong dạy học, Um và cộng sự (2012) ghi nhận học liệu được thiết kế để gợi cảm xúc tích cực có thể giúp người học hiểu bài tốt hơn.#nguon(16)

Tuy vậy, yếu tố gây hứng thú không phải lúc nào cũng có lợi. Harp và Mayer (1998) chỉ ra rằng những chi tiết thú vị nhưng không liên quan đến bài học, thường được gọi là “chi tiết hấp dẫn”, có thể làm người học nhớ bài và vận dụng kém đi.#nguon(8) Phân tích tổng hợp của Rey (2012) trên nhiều nghiên cứu cũng xác nhận ảnh hưởng bất lợi này.#nguon(15) Có thể hiểu rằng hình ảnh gây hứng thú chỉ thực sự có ích khi nó gắn liền với nội dung cần học.

Ở trong nước, Dương Diệp Thanh Hiền và Huỳnh Xuân Lâm (2024) đã thiết kế, chế tạo bộ thí nghiệm moment lực để dạy học theo Chương trình 2018.#nguon(4) Một số tác giả khác xây dựng bài tập có nội dung thực tế cho Vật lí 10, chẳng hạn ở chương “Động lượng”#nguon(5) và phần “Công, năng lượng, công suất”#nguon(6), nhằm phát triển năng lực giải quyết vấn đề và năng lực vận dụng kiến thức của HS.

Qua các tài liệu đã tìm hiểu, có thể thấy các tình huống thực tiễn trong dạy học Vật lí hiện nay phần lớn gắn với đồ vật, máy móc hoặc sinh hoạt hằng ngày. Trong phạm vi các tài liệu này, chưa thấy nghiên cứu nào dùng một chủ đề gần gũi về mặt cảm xúc như loài mèo xuyên suốt bài moment lực, rồi so sánh với các tình huống đồ vật có cùng nội dung vật lí. Đề tài được thực hiện với mong muốn góp phần bổ sung vào khoảng trống này.

= 11. Tính cấp thiết
Để tạo hứng thú cho HS, GV có thể đưa vào bài giảng những hình ảnh vui nhộn, gần gũi như con vật, video ngắn hay ảnh chế. Mức độ GV sử dụng cách làm này trong thực tế sẽ được tìm hiểu qua khảo sát GV (mục 13.2). Điều đáng quan tâm là cách làm đó thực sự giúp HS hiểu bài hơn hay chỉ làm các em vui trong chốc lát.

Với bài moment lực, câu hỏi này càng đáng quan tâm. Để học tốt bài này, HS phải xác định đúng lực tác dụng, trục quay và cánh tay đòn. Thế nhưng HS thường chỉ để ý đến độ lớn của lực hoặc khối lượng của vật mà quên mất cánh tay đòn.#nguon(14) Bên cạnh đó, Chương trình môn Vật lí 2018 yêu cầu HS biết vận dụng kiến thức để giải thích các hiện tượng trong thực tiễn.#nguon(1)#nguon(3) Vì vậy, GV cần những tình huống vừa gần gũi, vừa đủ hấp dẫn để HS chủ động phân tích lực và cánh tay đòn thay vì chỉ thay số vào công thức. Điều quan trọng là phải biết loại tình huống nào thực sự giúp HS học tốt hơn.

== Vấn đề nghiên cứu
Như đã trình bày ở mục 10, các nghiên cứu về yếu tố gợi cảm xúc trong học tập cho kết quả chưa thống nhất. Yếu tố này có thể giúp người học hiểu bài tốt hơn,#nguon(16) nhưng cũng có thể làm người học phân tán nếu không gắn với nội dung cần học.#nguon(8)#nguon(15) Ở trong nước, chưa thấy nghiên cứu nào kiểm chứng điều này trong dạy học Vật lí.

Từ đó, vấn đề đặt ra cho đề tài là:

#block(width: 100%, inset: (x: 10pt, y: 8pt), fill: nhat, stroke: (left: 2pt + xanh))[
  #set par(first-line-indent: 0pt)
  _Khi tình huống gợi cảm xúc được thiết kế gắn chặt với nội dung vật lí, cụ thể là các tình huống về loài mèo trong bài “Moment lực. Cân bằng của vật rắn”, thì HS có hứng thú hơn và vận dụng kiến thức tốt hơn so với khi học bằng tình huống về đồ vật thông thường hay không?_
]

== Lí do chọn tình huống về loài mèo
Lớp ĐC trong đề tài cũng được học với các tình huống thực tiễn như cánh cửa, bập bênh, giá đỡ. Do đó, điều đề tài so sánh không phải là dạy “có liên hệ thực tiễn” với dạy “không liên hệ thực tiễn”, mà là giữa tình huống gắn với một con vật HS yêu thích và tình huống gắn với đồ vật. Đề tài dự kiến tác động của tình huống về mèo diễn ra theo chuỗi sau:#nguon(9)#nguon(11)#nguon(13)#nguon(16)

#figure(chuoi([Mèo gợi\ cảm xúc], [Hứng thú\ với bài học], [Tham gia\ tích cực], [Hiểu rõ\ bản chất], [Vận dụng\ tốt hơn]), caption: [Cách tác động dự kiến của tình huống về mèo.])

Có thể đặt câu hỏi vì sao không chọn một con vật khác, hoặc một đồ vật quen thuộc như xe máy. Bảng dưới đây so sánh các lựa chọn này.

#nho[
#table(columns: (38mm, 1fr),
  table.header(nhan[Lựa chọn], nhan[Nhận xét]),
  [*Mèo*], [Mèo là vật nuôi phổ biến; ảnh và video về mèo rất nhiều và thường gợi cảm xúc tích cực.#nguon(12) Quan trọng hơn, nhiều hành vi quen thuộc của mèo gắn trực tiếp với bài học: mèo đẩy cửa, gạt đồ ra mép bàn, giữ thăng bằng trên tấm ván hay trên trụ hẹp. Đó đều là những tình huống về trục quay, sự lật đổ và cân bằng.],
  [Con vật khác (chó…)], [Cũng gợi cảm xúc, nhưng ít có tình huống tự nhiên về giữ thăng bằng hay làm đổ đồ vật.],
  [Đồ vật, phương tiện (xe máy…)], [Gần gũi nhưng không tạo thêm yếu tố cảm xúc. Đây cũng chính là loại tình huống dùng cho lớp ĐC.],
)
]

Mỗi tình huống về mèo đều có một tình huống tương ứng cho lớp ĐC, giống nhau hoàn toàn về nội dung vật lí: cùng mô hình, cùng số liệu, cùng câu hỏi và mức độ khó, chỉ khác nhân vật trong tình huống. Chẳng hạn ở TH1, lớp TN phân tích cảnh mèo đẩy cửa, còn lớp ĐC phân tích cảnh người đẩy cửa. Đề tài cố ý thiết kế như vậy để nếu kết quả hai lớp khác nhau thì có thể quy cho ngữ cảnh, chứ không phải do bài tập ở một lớp dễ hơn.

Đề tài cũng lường trước khả năng hình ảnh mèo làm HS phân tán, nhất là khi mèo chỉ xuất hiện để trang trí.#nguon(8)#nguon(15) Để hạn chế điều này, các tình huống được chọn sao cho hành động của mèo chính là hiện tượng vật lí HS cần phân tích, như lực đẩy, trục quay, trọng tâm hay sự lật đổ. Tư liệu được giữ ngắn gọn và đi liền với câu hỏi; hình mèo không được dùng chỉ để minh họa cho vui.

= 12. Mục tiêu và giả thuyết
*Mục tiêu:* đề tài nhằm xây dựng bộ tình huống gợi cảm xúc về loài mèo cùng kế hoạch dạy học bài “Moment lực. Cân bằng của vật rắn”, đánh giá tính khả thi khi sử dụng trong lớp học, đồng thời so sánh hứng thú và năng lực vận dụng kiến thức của HS lớp TN và lớp ĐC.

#nho[
#table(columns: (1fr, 1fr),
  nhan[Mục tiêu cụ thể], nhan[Minh chứng dự kiến],
  [Xây dựng học liệu phù hợp với bài học.], [08 tình huống kèm phiên bản cho lớp ĐC; kế hoạch dạy học 03 tiết.],
  [Đánh giá khả năng vận dụng.], [Bài giải các tình huống mới, không có mèo.],
  [Khảo sát hứng thú và tính khả thi.], [Phiếu hỏi, biên bản quan sát, phỏng vấn HS.],
)
]

*Câu hỏi nghiên cứu:* đề tài tập trung trả lời ba câu hỏi sau.
+ Bộ tình huống về loài mèo nên được thiết kế và sử dụng như thế nào trong bài học?
+ Hứng thú và kết quả vận dụng kiến thức của HS hai lớp khác nhau ra sao?
+ Những điều kiện nào thuận lợi hoặc gây khó khăn khi triển khai?

*Giả thuyết khoa học:* nếu các tình huống về loài mèo được lựa chọn phù hợp và sử dụng kết hợp với thí nghiệm, thảo luận nhóm thì HS lớp TN sẽ hứng thú với bài học hơn và đạt điểm vận dụng cao hơn HS lớp ĐC. Kết quả kiểm tra kiến thức cơ bản được theo dõi thêm để tham khảo.

*Tiêu chí đánh giá giả thuyết:* để tránh diễn giải kết quả theo hướng có lợi cho giả thuyết, các tiêu chí dưới đây được đặt ra từ trước và giữ nguyên sau khi có dữ liệu.

#nho[
#table(columns: (22mm, 1fr),
  nhan[Điều kiện], [Điểm kiến thức nền và điểm vận dụng đầu vào của hai lớp chênh lệch không quá 0,25 độ lệch chuẩn.#nguon(17) Nếu chênh lệch lớn hơn, đề tài chỉ mô tả kết quả, không kết luận về giả thuyết.],
  nhan[1], [Điểm vận dụng sau học của lớp TN cao hơn lớp ĐC, với Hedges’ $g$ từ 0,3 trở lên.],
  nhan[2], [Lớp TN cao hơn ở ít nhất 3 trong 4 tiêu chí chấm bài vận dụng.],
  nhan[3], [Hứng thú tình huống của lớp TN cao hơn ở ít nhất 2 trong 3 tiết, và kết quả quan sát, phỏng vấn cũng cho thấy điều tương tự.],
)
]

Giả thuyết được xem là được ủng hộ khi thỏa điều kiện ban đầu và cả ba tiêu chí. Nếu chỉ đạt một phần, kết quả được ghi nhận là chưa đủ bằng chứng; nếu lớp ĐC cao hơn, kết quả được ghi nhận là không ủng hộ giả thuyết.

= 13. Cách tiếp cận và phương pháp nghiên cứu
== 13.1. Đối tượng và phạm vi
*Khách thể nghiên cứu* là quá trình dạy học Vật lí lớp 10. *Đối tượng nghiên cứu* là tình huống gợi cảm xúc, cụ thể là tình huống về loài mèo, và cách sử dụng chúng trong bài “Moment lực. Cân bằng của vật rắn”. Nội dung được giới hạn trong moment lực, quy tắc moment, ngẫu lực và điều kiện cân bằng của vật rắn, theo Bài 21 sách Vật lí 10 bộ Kết nối tri thức với cuộc sống.#nguon(3)

Thực nghiệm dự kiến tiến hành tại một trường THPT ở TP.HCM với 02 lớp giữ nguyên sĩ số, khoảng 70–90 HS. Mỗi lớp cần 05 tiết (45 phút/tiết), gồm 01 tiết kiểm tra đầu vào, 03 tiết dạy và 01 tiết kiểm tra sau. So với phân phối chương trình, đề tài cần thêm khoảng 02 tiết, nên kế hoạch sẽ được đối chiếu với phân phối chương trình của trường và trình tổ chuyên môn, Ban giám hiệu xin phép trước khi thực hiện.

== 13.2. Quy trình nghiên cứu
#figure(chuoi([Khảo sát], [Thiết kế], [Thử nghiệm], [Thực nghiệm], [Phân tích]), caption: [Các bước thực hiện đề tài.])

Trước hết, người nghiên cứu phân tích tài liệu và khảo sát 10–15 GV Vật lí để nắm những khó khăn khi dạy bài này, mức độ GV sử dụng hình ảnh vui nhộn, gần gũi (như con vật, video ngắn, ảnh chế) trong giờ học, cũng như điều kiện thực tế ở trường. Sau khi thiết kế xong, học liệu và công cụ đánh giá được gửi đến 03 chuyên gia để góp ý.

Vì giai đoạn thử nghiệm diễn ra trước khi HS lớp 10 học Bài 21, công cụ sẽ được làm thử với 30–40 HS lớp 11. Các em đã học bài này ở năm lớp 10 và không thuộc mẫu thực nghiệm. Qua lần thử này, người nghiên cứu xem câu hỏi có rõ ràng không, thời gian làm bài có đủ không, đồng thời kiểm tra độ khó, độ phân biệt và độ tin cậy của đề, rồi chỉnh sửa trước khi thực nghiệm chính thức.

== 13.3. Thiết kế hai nhóm
#figure(block(width: 100%)[
  #o[ĐO TRƯỚC · 01 tiết\ Hứng thú với môn Vật lí · Kiến thức nền · Vận dụng đầu vào]
  #grid(columns: (1fr, 1fr), column-gutter: 10pt, xuong, xuong)
  #grid(columns: (1fr, 1fr), gutter: 10pt,
    o[LỚP TN\ Tình huống về mèo · 03 tiết],
    o(mau: xanh-la)[LỚP ĐC\ Tình huống về đồ vật · 03 tiết],
  )
  #grid(columns: (1fr, 1fr), column-gutter: 10pt, xuong, xuong)
  #o[ĐO SAU · Tiết Vật lí kế tiếp\ Kiến thức bài học · Vận dụng sau học]
  #xuong
  #o[ĐỐI CHIẾU · Điểm số, hứng thú, quan sát]
], caption: [Thiết kế bán thực nghiệm có đo trước và đo sau.])

Hai lớp do cùng một GV dạy (nếu sắp xếp được), có cùng mục tiêu, thời lượng, thí nghiệm, mô hình, bài tập và cách đánh giá; điểm khác nhau chủ yếu là ngữ cảnh của tình huống. Cuối mỗi tiết, HS cả hai lớp đều làm phiếu hứng thú. Bài kiểm tra sau được tổ chức vào tiết Vật lí liền sau tiết dạy thứ ba ở cả hai lớp, để thời gian từ lúc học đến lúc làm bài là như nhau.

Vì mỗi điều kiện chỉ có một lớp, đề tài không thể tách ảnh hưởng của bản thân lớp học (như không khí lớp, thói quen học tập) ra khỏi ảnh hưởng của cách dạy.#nguon(17) Do đó, kết quả chỉ được xem là bằng chứng bước đầu, không dùng để khẳng định quan hệ nhân quả hay khái quát cho mọi HS lớp 10.

Nếu nhà trường cho phép, đề tài sẽ bổ sung hai hoạt động. Thứ nhất, sau thực nghiệm khoảng 3–4 tuần, HS hai lớp làm thêm một bài vận dụng ngắn để xem kết quả có còn giữ được hay không, tức là tác động có chỉ dừng ở cảm xúc nhất thời hay không. Thứ hai, đề tài đổi vai hai lớp ở một bài học tiếp theo: lớp ĐC học với tình huống về mèo, còn lớp TN học với tình huống về đồ vật. Khi đó, nếu lớp được học với tình huống về mèo vẫn có kết quả tốt hơn thì bằng chứng về tác dụng của ngữ cảnh sẽ thuyết phục hơn.

== 13.4. Học liệu và tiến trình dạy học
Bộ học liệu gồm 06 tình huống chính và 02 tình huống mở rộng; tình huống nào cũng có phiên bản tương ứng cho lớp ĐC. Mỗi tình huống kèm tư liệu (ảnh hoặc video), câu hỏi, mô hình vật lí và hướng dẫn giải. Khi chọn tình huống, đề tài ưu tiên những tình huống đúng kiến thức, gần gũi, có nhiệm vụ rõ ràng và an toàn.

#nho[
#table(columns: (10mm, 1fr, 1fr, 42mm),
  table.header(nhan[Mã], nhan[Tình huống lớp TN], nhan[Tình huống lớp ĐC], nhan[Trọng tâm]),
  [TH1], [Mèo đẩy cửa khép hờ.], [Người đẩy cửa khép hờ.], [Moment lực; cánh tay đòn.],
  [TH2], [Mèo gạt cốc ra mép bàn.], [Cốc bị đẩy ra mép bàn.], [Trọng tâm; giới hạn bị lật.],
  [TH3], [Bế mèo sát người hoặc xa người.], [Xách túi sát người hoặc xa người.], [Moment của trọng lực.],
  [TH4], [Mèo đứng trên tấm ván nhô ra khỏi bàn.], [Thùng hàng đặt trên tấm ván nhô ra khỏi bàn.], [Quy tắc moment; bài toán định lượng.],
  [TH5], [Mèo đứng lệch trên trụ cào móng.], [Treo đồ lệch một bên cây treo quần áo.], [Cân bằng; đề xuất cách chống lật.],
  [TH6], [Vặn nắp hộp thức ăn cho mèo.], [Vặn nắp hộp thực phẩm.], [Ngẫu lực; moment ngẫu lực.],
  [MR1], [Mèo đứng trên mặt đỡ hẹp.], [Đồ vật đặt trên mặt đỡ hẹp.], [Trọng tâm và mặt chân đế; định tính.],
  [MR2], [Video mèo tự xoay người khi rơi.], [Video vận động viên xoay người khi nhảy cầu.], [Mở rộng, không đưa vào bài kiểm tra.],
)
]

Ở TH2, TH4 và TH5, HS chỉ xét vật khi đứng yên và lúc vật bắt đầu bị lật. TH6 được mô hình hóa bằng hai lực song song, ngược chiều và có độ lớn bằng nhau. Đề tài không dùng điều kiện cân bằng để giải thích mọi chuyển động của mèo; hiện tượng mèo tự xoay người khi rơi chỉ được nêu như một câu hỏi để HS tìm hiểu thêm.#nguon(10)

Đề tài dự kiến làm 01 bộ mô hình thu nhỏ gồm cánh cửa có bản lề (TH1), tấm ván nhô ra khỏi mép bàn (TH4) và trụ đứng có đế (TH5), kèm quả nặng và lực kế. Hai lớp dùng chung bộ mô hình này: ở lớp TN, quả nặng được dán hình mèo; ở lớp ĐC, quả nặng có cùng khối lượng được dán hình thùng hàng hoặc đồ vật.

#figure(block(width: 100%)[
  #grid(columns: (1fr, 6mm, 1fr, 6mm, 1fr), align: horizon,
    o[TIẾT 1\ Moment lực\ TH1 · TH3], mui,
    o[TIẾT 2\ Quy tắc moment, ngẫu lực\ TH4 · TH6], mui,
    o[TIẾT 3\ Cân bằng, vận dụng\ TH2 · TH5],
  )
], caption: [Phân bố nội dung trong 03 tiết dạy.])

Kế hoạch bài dạy được soạn theo bốn hoạt động: mở đầu, hình thành kiến thức, luyện tập và vận dụng.#nguon(2) Với mỗi tình huống, HS quan sát, đưa ra dự đoán, làm thí nghiệm kiểm chứng, sau đó giải thích bằng kiến thức vật lí và giải bài tập mới. Hai tình huống mở rộng chỉ dùng khi còn thời gian, và nếu dùng thì dùng ở cả hai lớp.

#figure(chuoi([Quan sát], [Dự đoán], [Kiểm chứng], [Vận dụng]), caption: [Chuỗi hoạt động học tập.])

HS hai lớp được nhận tư liệu như nhau; các em không cần nuôi mèo hay tự quay video.

== 13.5. Công cụ đánh giá
#nho[
#table(columns: (31mm, 1fr, 29mm),
  table.header(nhan[Nội dung đo], nhan[Công cụ dự kiến], nhan[Thời điểm]),
  [Hứng thú với môn Vật lí], [06 câu hỏi, thang Likert 5 mức; thêm 01 câu hỏi HS có thích mèo hay không.], [Đo trước: 05 phút.],
  [Kiến thức nền], [15 câu trắc nghiệm về lực, tổng hợp và phân tích lực.], [Đo trước: 15 phút.],
  [Vận dụng đầu vào], [02 câu tự luận về nội dung đã học (tổng hợp lực, cân bằng của chất điểm); chấm theo cùng tiêu chí với bài sau học.], [Đo trước: 25 phút.],
  [Vận dụng sau học\ *Kết quả chính*], [02 câu tự luận về moment lực, cân bằng của vật rắn; tình huống mới, không có mèo và khác các tình huống đã học ở lớp ĐC.], [Đo sau: 30 phút.],
  [Kiến thức bài học], [12 câu trắc nghiệm.], [Đo sau: 15 phút.],
  [Vận dụng muộn\ (nếu trường cho phép)], [01 câu tự luận tương đương bài sau học, chấm theo cùng tiêu chí.], [Sau 3–4 tuần: 15–20 phút.],
  [Hứng thú tình huống], [12 câu hỏi, thang Likert 5 mức, chia 3 nhóm, mỗi nhóm 4 câu (khơi gợi, cảm xúc, giá trị), phỏng theo thang đo của Linnenbrink-Garcia và cộng sự.#nguon(11)], [05 phút cuối mỗi tiết dạy.],
  [Mức độ tham gia và ý kiến HS], [Phiếu quan sát, nhật kí của GV; phỏng vấn 6–8 HS lớp TN.], [Trong và sau giờ học.],
)
]

Mỗi câu tự luận được chấm theo 04 tiêu chí dưới đây, mỗi tiêu chí từ 0 đến 2 điểm. Tổng điểm hai câu là 16, sau đó quy về thang điểm 10.

#figure(chuoi([Mô hình hóa], [Chọn kiến thức], [Lập luận], [Giải thích]), caption: [Bốn tiêu chí đánh giá năng lực vận dụng.])

Bài vận dụng đầu vào không hỏi về moment lực vì lúc đó HS chưa học nội dung này. Thay vào đó, bài dùng kiến thức HS đã học và được chấm theo cùng bốn tiêu chí, nhằm xem năng lực vận dụng ban đầu của hai lớp có tương đương nhau không. Hai phiếu hứng thú hiện mới là bản dự kiến, chưa được chuẩn hóa. Sau lần làm thử, người nghiên cứu sẽ kiểm tra độ rõ của từng câu hỏi, cách HS trả lời và độ tin cậy của phiếu (hệ số Cronbach’s alpha của từng nhóm câu, kèm tương quan giữa các câu). Bài làm được mã hóa trước khi chấm; ít nhất 25% số bài do hai người chấm độc lập để kiểm tra mức độ thống nhất.

== 13.6. Xử lí và diễn giải dữ liệu
Số liệu của mỗi lớp được mô tả qua phân bố điểm, điểm trung bình và độ lệch chuẩn, sau đó so sánh theo từng tiêu chí vận dụng và theo diễn biến hứng thú qua ba tiết. Mức chênh lệch giữa hai lớp được thể hiện bằng hệ số Hedges’ $g$ và đối chiếu với các tiêu chí ở mục 12. Diễn biến hứng thú qua ba tiết cũng giúp nhận ra hiệu ứng mới lạ: nếu hứng thú của lớp TN cao ở tiết 1 rồi giảm dần về ngang lớp ĐC, sự hứng thú đó có thể chủ yếu do cách học còn mới. Kết quả phiếu hứng thú với môn Vật lí ở đầu vào giúp kiểm tra xem lớp TN có sẵn hứng thú với môn học hơn lớp ĐC hay không. Nếu lớp TN hứng thú hơn nhưng điểm vận dụng không cao hơn, người nghiên cứu sẽ xem lại biên bản quan sát và nội dung phỏng vấn để tìm hiểu liệu hình ảnh mèo có làm HS phân tán hay không.

Đề tài không dùng kiểm định t làm căn cứ kết luận. Kiểm định t ở cấp HS đòi hỏi các HS độc lập với nhau, trong khi HS trong cùng một lớp học cùng GV, cùng thời khóa biểu và chịu ảnh hưởng của cùng không khí lớp. Khi mỗi điều kiện chỉ có một lớp, ảnh hưởng của lớp và ảnh hưởng của cách dạy trùng nhau hoàn toàn, nên giá trị $p$ tính được sẽ nhỏ hơn thực tế và dễ dẫn đến kết luận sai.#nguon(17) Nếu hội đồng yêu cầu, kết quả kiểm định t sẽ được đưa vào phụ lục để tham khảo, kèm theo lưu ý này.

Do bài vận dụng đầu vào và bài sau học kiểm tra hai nội dung khác nhau, đề tài không lấy hiệu hai điểm này làm mức tiến bộ; điểm đầu vào chỉ dùng để xem hai lớp có tương đương lúc ban đầu hay không. Nội dung phỏng vấn được phân loại theo chủ đề và đối chiếu với kết quả quan sát, bài làm. Báo cáo ghi rõ số HS có đủ dữ liệu; HS vắng buổi kiểm tra không bị tính 0 điểm.

== 13.7. Đạo đức và giới hạn nghiên cứu
Kế hoạch nghiên cứu được thống nhất với nhà trường và có sự đồng ý của HS, cha mẹ HS theo quy định của trường. HS tham gia trên tinh thần tự nguyện, thông tin cá nhân được thay bằng mã số. Sau khi nghiên cứu kết thúc, lớp ĐC cũng được nhận bộ học liệu về mèo. Toàn bộ ảnh, video đều có nguồn rõ ràng; đề tài không mang mèo vào lớp và không tác động lên mèo để tạo tình huống. Với những HS không thích hoặc sợ mèo, GV ghi nhận và tôn trọng cảm nhận của các em.

Đề tài còn một số hạn chế: mẫu được chọn thuận tiện, chỉ có hai lớp, thời gian tác động ngắn, và HS có thể hứng thú một phần vì cách học còn mới lạ. Ngoài bài kiểm tra muộn (nếu thực hiện được), đề tài chưa đánh giá được tác động lâu dài đối với hứng thú học môn Vật lí của HS.

= 14. Tiến độ thực hiện
Đề tài được thực hiện trong 08 tháng, kí hiệu từ T1 đến T8 tính từ tháng bắt đầu. Tháng T4 được bố trí trùng với thời điểm trường dạy Bài 21. Ngày bắt đầu, ngày kết thúc và lịch thực nghiệm cụ thể sẽ được bổ sung sau khi thống nhất với nhà trường.

#let co = table.cell(fill: xanh.lighten(82%), align: center)[●]
#let khong = []
#nho[
#table(columns: (1fr, ..range(8).map(_ => 8mm)), inset: (x: 3pt, y: 5pt),
  table.header(nhan[Công việc], ..range(1,9).map(i => nhan[T#i])),
  [Tổng quan, khảo sát GV], co, co, khong, khong, khong, khong, khong, khong,
  [Xin phép trường, đối chiếu phân phối chương trình], khong, co, co, khong, khong, khong, khong, khong,
  [Thiết kế, thẩm định; thử công cụ trên HS lớp 11], khong, co, co, khong, khong, khong, khong, khong,
  [Dạy thực nghiệm, thu dữ liệu (05 tiết/lớp)], khong, khong, khong, co, khong, khong, khong, khong,
  [Phân tích, viết báo cáo], khong, khong, khong, khong, co, co, co, khong,
  [Hoàn thiện, nghiệm thu], khong, khong, khong, khong, khong, khong, co, co,
)
]

= 15. Sản phẩm và địa chỉ ứng dụng
#grid(columns: (1fr, 1fr), gutter: 7pt,
  o[08 tình huống\ Kèm 08 phiên bản ĐC],
  o[02 kế hoạch bài dạy\ Lớp TN · Lớp ĐC],
  o[01 bộ công cụ\ Đánh giá và quan sát],
  o[01 báo cáo tổng kết\ Kèm dữ liệu đã mã hóa],
)

Các sản phẩm có thể dùng cho GV Vật lí ở trường phối hợp và sinh viên ngành Sư phạm Vật lí. Báo cáo tổng kết gồm cơ sở lí luận, quá trình thiết kế học liệu và kết quả thực nghiệm sư phạm, trong đó trình bày trung thực cả những kết quả không đúng như giả thuyết.

= 16. Kinh phí thực hiện
#nho[
#table(columns: (1fr, 42mm, 29mm), inset: (x: 6pt, y: 6pt),
  table.header(nhan[Khoản chi], nhan[Dự toán], nhan[Thành tiền (đ)]),
  [In đề, phiếu học tập và khảo sát], [], [],
  [Vật tư mô hình (cửa bản lề, ván, trụ thu nhỏ)], [], [],
  [Đi lại, thu thập dữ liệu], [], [],
  [In, đóng báo cáo], [], [],
  table.cell(colspan: 2, fill: nhat)[*Tổng cộng*], table.cell(fill: nhat)[],
)
]

#nho[Nguồn kinh phí: ………………]
#v(5pt)
#align(right)[_TP. Hồ Chí Minh, ngày …… tháng …… năm ……_]
#v(5pt)
#nho[
#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  align(center)[*NGƯỜI HƯỚNG DẪN*\ _Ký, ghi rõ họ tên_ #v(15mm) *#gvhd*],
  align(center)[*SINH VIÊN THỰC HIỆN*\ _Ký, ghi rõ họ tên_ #v(15mm) *#sv*],
)
]

#pagebreak()
= Tài liệu tham khảo

#set text(size: 11.5pt)
#set par(first-line-indent: 0pt, leading: 6pt, spacing: 8pt)
#refitem(1)[Bộ Giáo dục và Đào tạo. (2018). _Chương trình giáo dục phổ thông môn Vật lí_ (ban hành kèm theo Thông tư số 32/2018/TT-BGDĐT ngày 26/12/2018 của Bộ trưởng Bộ Giáo dục và Đào tạo).]
#refitem(2)[Bộ Giáo dục và Đào tạo. (2020). _Công văn số 5512/BGDĐT-GDTrH ngày 18/12/2020 về việc xây dựng và tổ chức thực hiện kế hoạch giáo dục của nhà trường_; Phụ lục IV: Khung kế hoạch bài dạy.]
#refitem(3)[Vũ Văn Hùng (Tổng chủ biên), Bùi Gia Thịnh (Chủ biên), Phạm Kim Chung, Tô Giang, Nguyễn Xuân Quang, & Nguyễn Văn Thụ. (2022). _Vật lí 10_ (Kết nối tri thức với cuộc sống). Nhà xuất bản Giáo dục Việt Nam. ISBN 978-604-0-31092-7.]
#refitem(4)[Dương Diệp Thanh Hiền, & Huỳnh Xuân Lâm. (2024). Thiết kế, chế tạo bộ thí nghiệm mô men lực và vận dụng trong dạy học Vật lí trung học phổ thông theo chương trình 2018. _TNU Journal of Science and Technology, 229_(01/S), 96–102. #link("https://doi.org/10.34238/tnu-jst.9208")[https://doi.org/10.34238/tnu-jst.9208]]
#refitem(5)[Đặng Thị Mỹ Hiền, & Lê Văn Giáo. (2024). Xây dựng và sử dụng bài tập có nội dung thực tế trong dạy học chương “Động lượng” Vật lí lớp 10 theo định hướng phát triển năng lực giải quyết vấn đề của học sinh. _Tạp chí Thiết bị Giáo dục_, (315, kì 2 tháng 6). #link("https://vjol.info.vn/tctbgd/article/view/99577")[https://vjol.info.vn/tctbgd/article/view/99577]]
#refitem(6)[Mai Thị Thuận, & Phùng Việt Hải. (2023). Quy trình xây dựng bài tập có nội dung thực tế bồi dưỡng thành tố năng lực vận dụng kiến thức, kĩ năng đã học trong dạy học phần “Công, năng lượng, công suất” Vật lí lớp 10. _Tạp chí Thiết bị Giáo dục_, (303, kì 2 tháng 12). #link("https://vjol.info.vn/tctbgd/article/view/92851")[https://vjol.info.vn/tctbgd/article/view/92851]]
#refitem(7)[Bennett, J., Lubben, F., & Hogarth, S. (2007). Bringing science to life: A synthesis of the research evidence on the effects of context-based and STS approaches to science teaching. _Science Education, 91_(3), 347–370. #link("https://doi.org/10.1002/sce.20186")[https://doi.org/10.1002/sce.20186]]
#refitem(8)[Harp, S. F., & Mayer, R. E. (1998). How seductive details do their damage: A theory of cognitive interest in science learning. _Journal of Educational Psychology, 90_(3), 414–434. #link("https://doi.org/10.1037/0022-0663.90.3.414")[https://doi.org/10.1037/0022-0663.90.3.414]]
#refitem(9)[Hidi, S., & Renninger, K. A. (2006). The four-phase model of interest development. _Educational Psychologist, 41_(2), 111–127. #link("https://doi.org/10.1207/s15326985ep4102_4")[https://doi.org/10.1207/s15326985ep4102_4]]
#refitem(10)[Kane, T. R., & Scher, M. P. (1969). A dynamical explanation of the falling cat phenomenon. _International Journal of Solids and Structures, 5_(7), 663–670. #link("https://doi.org/10.1016/0020-7683(69)90086-9")[https://doi.org/10.1016/0020-7683(69)90086-9]]
#refitem(11)[Linnenbrink-Garcia, L., Durik, A. M., Conley, A. M., Barron, K. E., Tauer, J. M., Karabenick, S. A., & Harackiewicz, J. M. (2010). Measuring situational interest in academic domains. _Educational and Psychological Measurement, 70_(4), 647–671. #link("https://doi.org/10.1177/0013164409355699")[https://doi.org/10.1177/0013164409355699]]
#refitem(12)[Myrick, J. G. (2015). Emotion regulation, procrastination, and watching cat videos online: Who watches Internet cats, why, and to what effect? _Computers in Human Behavior, 52_, 168–176. #link("https://doi.org/10.1016/j.chb.2015.06.001")[https://doi.org/10.1016/j.chb.2015.06.001]]
#refitem(13)[Nittono, H., Fukushima, M., Yano, A., & Moriya, H. (2012). The power of kawaii: Viewing cute images promotes a careful behavior and narrows attentional focus. _PLoS ONE, 7_(9), e46362. #link("https://doi.org/10.1371/journal.pone.0046362")[https://doi.org/10.1371/journal.pone.0046362]]
#refitem(14)[Ortiz, L. G., Heron, P. R. L., & Shaffer, P. S. (2005). Student understanding of static equilibrium: Predicting and accounting for balancing. _American Journal of Physics, 73_(6), 545–553. #link("https://doi.org/10.1119/1.1862640")[https://doi.org/10.1119/1.1862640]]
#refitem(15)[Rey, G. D. (2012). A review of research and a meta-analysis of the seductive detail effect. _Educational Research Review, 7_(3), 216–237. #link("https://doi.org/10.1016/j.edurev.2012.05.003")[https://doi.org/10.1016/j.edurev.2012.05.003]]
#refitem(16)[Um, E. R., Plass, J. L., Hayward, E. O., & Homer, B. D. (2012). Emotional design in multimedia learning. _Journal of Educational Psychology, 104_(2), 485–498. #link("https://doi.org/10.1037/a0026609")[https://doi.org/10.1037/a0026609]]
#refitem(17)[What Works Clearinghouse. (2022). _What Works Clearinghouse procedures and standards handbook, version 5.0_. U.S. Department of Education, Institute of Education Sciences. #link("https://ies.ed.gov/ncee/wwc/Docs/referenceresources/Final_WWC-HandbookVer5_0-0-508.pdf")[Bản PDF của Institute of Education Sciences].]
