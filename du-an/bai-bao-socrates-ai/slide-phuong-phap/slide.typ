// Slide Nhóm 1: phân tích phương pháp bài báo
// Effects of generative AI-mediated socratic dialogue on preservice physics teachers' critical thinking in kinematics (PRPER 2026)
// Ảnh: chạy trước  python du-an/bai-bao-socrates-ai/danh-dau-phuong-phap.py  và  python du-an/bai-bao-socrates-ai/cat-bang-phu-luc.py
// Biên dịch: typst compile du-an/bai-bao-socrates-ai/slide-phuong-phap/slide.typ du-an/bai-bao-socrates-ai/slide-phuong-phap/slide-phuong-phap.pdf

#let main = rgb("#1f5c38")
#let accent = rgb("#c0392b")
#let c1 = rgb("#6129a8")   // câu 1
#let c2 = rgb("#9e5c00")   // câu 2
#let c3 = rgb("#006661")   // câu 3
#let c4 = rgb("#94148a")   // câu 4
#let paper = rgb("#f7f5ef")

#set document(title: "Nhóm 1 - Phân tích phương pháp nghiên cứu", author: "Nhóm 1")
#set text(font: "Segoe UI", size: 18pt, lang: "vi")
#set par(justify: false, leading: 0.5em, spacing: 0.6em)
#set list(spacing: 0.6em, indent: 2pt, marker: text(fill: main)[•])
#set table(inset: 6pt, stroke: 0.5pt + luma(190))
#set page(
  paper: "presentation-16-9",
  margin: (x: 0.9cm, top: 0.6cm, bottom: 0.75cm),
  footer: context {
    let n = counter(page).get().first()
    if n > 1 {
      set text(9pt, fill: luma(140))
      [Nhóm 1]
      h(1fr)
      [#n]
    }
  },
)

#let slide(title, tag: none, color: main, body) = {
  pagebreak(weak: true)
  grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    text(26pt, weight: "bold", fill: main, title),
    if tag != none { box(fill: color, inset: (x: 8pt, y: 4pt), radius: 3pt, text(12pt, weight: "bold", fill: white, tag)) },
  )
  v(-8pt)
  line(length: 100%, stroke: 1.5pt + main)
  v(4pt)
  body
}

#let card(c, title, body, fill: auto) = block(
  width: 100%, fill: if fill == auto { c.lighten(92%) } else { fill },
  stroke: (left: 4pt + c), inset: (x: 11pt, y: 8pt), radius: 3pt, spacing: 10pt,
)[#if title != none [#text(fill: c, weight: "bold", title) \ ]#body]
// ảnh chụp từ bài báo/phụ lục: rộng theo cột, nhưng không cao quá `height`
#let shot(name, width: 100%, height: auto, cap: none) = layout(sz => {
  let w = if type(width) == ratio { sz.width * width } else { width }
  let img = image("hinh/" + name, width: w)
  if height != auto and measure(img).height > height { img = image("hinh/" + name, height: height) }
  figure(
    box(stroke: 0.6pt + luma(170), radius: 2pt, clip: true, img),
    caption: if cap != none { text(11pt, fill: luma(110), cap) },
    gap: 3pt, supplement: none, numbering: none,
  )
})
#let big(c, body) = block(width: 100%, fill: c.lighten(90%), radius: 4pt, inset: (x: 12pt, y: 9pt), spacing: 8pt,
  text(19pt, weight: "bold", fill: c.darken(10%), body))
#let arr = text(fill: accent, size: 18pt, weight: "bold", sym.arrow.r)
#let node(c, body) = block(width: 100%, height: 100%, fill: c.lighten(90%), stroke: 1pt + c, inset: 6pt, radius: 4pt, align(center + horizon, body))

// ===================== BÌA =====================
#page(margin: 0pt, footer: none, fill: paper)[
  #block(width: 100%, height: 100%, inset: (x: 1.6cm, top: 0.9cm, bottom: 0.7cm))[
    #set align(center)
    #text(58pt, weight: "bold", fill: main, font: "Cambria")[NHÓM 1]
    #v(-4pt)
    #text(15pt, weight: "bold", fill: main, tracking: 0.3pt)[
      EFFECTS OF GENERATIVE AI-MEDIATED SOCRATIC DIALOGUE ON PRESERVICE \
      PHYSICS TEACHERS' CRITICAL THINKING IN KINEMATICS
    ]
    #v(6pt)
    #text(16pt, style: "italic", fill: main, font: "Cambria")[Giảng viên: TS. Lê Hải Mỹ Ngân]
    #v(10pt)
    #block(width: 56%, fill: white, stroke: 0.8pt + luma(200), radius: 6pt, inset: (x: 14pt, y: 10pt))[
      #text(15pt, weight: "bold", fill: rgb("#e8a33d"))[THÀNH VIÊN]
      #v(2pt)
      #set text(13pt)
      #table(
        columns: (1.6fr, 1fr), inset: (x: 9pt, y: 6pt), align: left + horizon,
        fill: (x, y) => if y == 0 { main.lighten(88%) },
        [*Họ và tên*], [*MSSV*],
        [Huỳnh Thiên Phúc], [51.01.102.017],
        [Chung Diệu Minh], [51.01.102.011],
        [Lê Minh Thắng], [51.01.102.021],
        [Võ Thành Nhân], [51.01.102.015],
        [Vương Hồ Tân Sang], [51.01.102.019],
      )
    ]
  ]
]

// ===================== TỔNG QUAN =====================
#slide([Nghiên cứu này làm gì?])[
  #shot("hinh-1.png", height: 319pt, cap: [Hình 1 (trang 5): quy trình SOCRATIC-IA, hai nhánh A1 và A2 có cùng các bước])
  #v(4pt)
  #grid(
    columns: (1fr, 1fr, 1.4fr), column-gutter: 10pt,
    big(main)[18 sinh viên · 6 nhóm],
    big(main)[5 bài toán động học],
    big(main)[A1: GV dẫn dắt #h(3pt) #sym.arrow.r #h(3pt) A2: GV + Gemini],
  )
]

#slide([Nội dung trình bày])[
  #v(6pt)
  #let item(c, n, t) = block(width: 100%, fill: c.lighten(92%), stroke: (left: 5pt + c), inset: (x: 18pt, y: 22pt), radius: 3pt, spacing: 20pt)[
    #text(25pt)[#text(fill: c, weight: "bold")[Câu #n.] #t]
  ]
  #item(c1, 1)[Công cụ đo thể hiện độ tin cậy và tính giá trị như thế nào?]
  #item(c2, 2)[Tác giả đã làm gì để có được độ tin cậy?]
  #item(c3, 3)[Tác giả dùng công cụ, phần mềm nào để xử lí dữ liệu?]
  #item(c4, 4)[Phần nghiên cứu định tính là gì, vì sao tác giả chọn?]
]

// ===================== CÂU 1 =====================
#slide([Câu 1. Nghiên cứu dùng những công cụ đo nào?], tag: "Câu 1", color: c1)[
  #shot("bang-1.png", height: 224pt, cap: [Bảng I (trang 4): giai đoạn 2 và 3 đều được đánh giá bằng rubric và phiếu khảo sát])
  #v(4pt)
  #grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 10pt,
    card(c1, [Rubric])[Chấm bài làm của 6 nhóm],
    card(c1, [Phiếu khảo sát])[Thang Likert, mỗi sinh viên tự trả lời],
    card(c1, [Câu hỏi mở])[Cuối mỗi phiếu khảo sát],
  )
  #v(1fr)
  #big(c1)[Đo cả *kết quả* (rubric) lẫn *cảm nhận* (khảo sát, câu hỏi mở)]
]

#slide([Câu 1. Rubric chấm tư duy phản biện (Phụ lục S3)], tag: "Câu 1", color: c1)[
  #shot("s3-thang-diem.png", cap: [Phụ lục S3: cách tính điểm])
  #v(2pt)
  #shot("s3-rubric.png", cap: [Phụ lục S3: rubric 5 tiêu chí × 4 mức])
  #v(1fr)
  #big(c1)[5 tiêu chí × 4 mức (0–3 điểm) #h(4pt) #sym.arrow.r #h(4pt) tối đa 15 điểm/bài, 75 điểm cho 5 bài]
]

#slide([Câu 1. Bộ câu hỏi Socrates gắn với rubric (Phụ lục S2)], tag: "Câu 1", color: c1)[
  #shot("s2-muc-dich.png", cap: [Phụ lục S2: mục đích của bộ câu hỏi])
  #v(2pt)
  #shot("s2-vi-du.png", cap: [Phụ lục S2: ví dụ câu hỏi cho Bài 1, mỗi câu gắn với một tiêu chí của rubric])
  #v(1fr)
  #grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 10pt,
    card(c1, none)[Câu hỏi do *giảng viên* soạn],
    card(c1, none)[Bám đúng *5 tiêu chí* của rubric],
    card(c1, none)[Gemini *không* tạo câu hỏi],
  )
]

#slide([Câu 1. Tính giá trị: chỉ số CVI], tag: "Câu 1", color: c1)[
  #grid(
    columns: (1.35fr, 1fr), column-gutter: 14pt,
    [
      #shot("tc-gt-cvi.png", height: 190pt, cap: [Trang 3: CVI qua hai vòng])
      #v(2pt)
      #shot("gt-cvi-ket-luan.png", height: 196pt, cap: [Trang 5: tất cả công cụ đạt CVI = 1.00])
    ],
    [
      #table(
        columns: (1.5fr, 1fr, 1fr), align: center + horizon, inset: 8pt,
        fill: (x, y) => if y == 0 { c1.lighten(80%) },
        [*Công cụ*], [*Vòng 1*], [*Vòng 2*],
        [Rubric], [0.944], [*1.00*],
        [Bài toán, câu hỏi], [0.886], [*1.00*],
        [Phiếu khảo sát], [–], [*1.00*],
      )
      #v(4pt)
      #card(c1, [Nhóm nhận xét])[
        Chỉ có 3 chuyên gia cho mỗi công cụ, nên CVI = 1.00 chỉ là mức tối thiểu cần đạt.
      ]
    ],
  )
]

#slide([Câu 1. Độ tin cậy: gần như không được báo cáo], tag: "Câu 1", color: c1)[
  #grid(
    columns: (2fr, 1fr), column-gutter: 14pt,
    shot("tc-han-che.png", height: 300pt, cap: [Trang 11: tác giả tự nêu hạn chế]),
    [
      #card(c1, none)[
        - Chấm theo điểm thống nhất chung, nên *không tính được ICC*.
        - *Không có* Cronbach's alpha cho phiếu khảo sát.
        - Tác giả tự nhận cần báo cáo độ thống nhất giữa người chấm.
      ]
    ],
  )
  #v(1fr)
  #big(accent)[Giá trị: có minh chứng #h(1fr) Độ tin cậy: còn thiếu]
]

// ===================== CÂU 2 =====================
#slide([Câu 2. Quy trình thẩm định công cụ], tag: "Câu 2", color: c2)[
  #set text(17pt)
  #block(height: 115pt, grid(
    columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 5pt, align: horizon,
    node(c2)[*Thiết kế* \ Nhóm tác giả soạn công cụ],
    arr,
    node(c2)[*Chuyên gia* \ 3 GD Vật lí \ 3 thống kê],
    arr,
    node(c2)[*Vòng 1* \ CVI 0.944 \ và 0.886],
    arr,
    node(c2)[*Sửa, vòng 2* \ CVI = 1.00],
  ))
  #v(6pt)
  #set text(18pt)
  #grid(
    columns: (1.25fr, 1fr), column-gutter: 14pt,
    shot("gt-cvi-ket-luan.png", height: 240pt, cap: [Trang 5: chuyên gia đánh giá, tính CVI]),
    [
      #shot("qt-buoc-1.png", cap: [Trang 4: quy trình thẩm định hai bước])
      #v(6pt)
      #card(c2, none)[Mỗi loại công cụ do chuyên gia đúng chuyên môn thẩm định.]
    ],
  )
  #v(1fr)
  #big(c2)[Đây là thẩm định *giá trị nội dung*; bài không thử nghiệm trước để kiểm tra độ tin cậy.]
]

#slide([Câu 2. Giữ cho hai giai đoạn so sánh được], tag: "Câu 2", color: c2)[
  #grid(
    columns: (1.5fr, 1fr), column-gutter: 14pt,
    [
      #shot("qt-mo-hinh.png", cap: [Trang 4: giữ nguyên nội dung và trình tự giải bài])
      #v(2pt)
      #shot("s2-ghi-chu.png", cap: [Phụ lục S2: cùng bộ câu hỏi cho cả hai giai đoạn])
      #v(2pt)
      #shot("qt-so-sanh-duoc.png", height: 175pt, cap: [Trang 3: chỉ so sánh những gì đo ở cả hai lần])
    ],
    [
      #card(c2, none)[
        - Cùng trình tự, cùng câu hỏi; chỉ khác *có hay không có AI*.
        - Cùng 5 bài, cùng rubric cho A1 và A2.
        - Chỉ so sánh KSE, CL, IM vì có ở cả hai phiếu.
      ]
      #card(accent, [Mặt trái])[Làm lại bài cũ nên sinh viên có thể đã quen bài.]
    ],
  )
  #v(1fr)
  #big(c2)[Mục đích: khác biệt giữa A1 và A2 chỉ đến từ việc có hay không có AI.]
]

#slide([Câu 2. Cẩn trọng khi kiểm định và kết luận], tag: "Câu 2", color: c2)[
  #grid(
    columns: (1.3fr, 1fr), column-gutter: 14pt,
    [
      #shot("xl-shapiro-wilcoxon.png", height: 232pt, cap: [Trang 5: kiểm tra phân phối rồi mới chọn kiểm định])
      #v(2pt)
      #shot("gt-ben-trong.png", height: 96pt, cap: [Trang 3: thừa nhận hạn chế của thiết kế])
    ],
    [
      #card(c2, none)[
        - Kiểm tra phân phối trước, rồi chọn kiểm định phù hợp.
        - Nêu hướng giả thuyết *trước* khi xem dữ liệu.
        - Không kết luận AI là nguyên nhân, chỉ nói "có liên quan".
        - Đối chiếu số liệu với dữ liệu định tính.
      ]
    ],
  )
  #v(1fr)
  #big(c2)[Kết quả được trình bày thận trọng, đúng với thiết kế tiền thực nghiệm.]
]

// ===================== CÂU 3 =====================
#slide([Câu 3. Kiểm tra phân phối: Shapiro–Wilk], tag: "Câu 3", color: c3)[
  #shot("bang-2.png", height: 240pt, cap: [Bảng II (trang 6): kiểm định Shapiro–Wilk cho từng bài])
  #v(6pt)
  #grid(
    columns: (1fr, 1fr), column-gutter: 14pt,
    shot("xl-phi-tham-so.png", cap: [Trang 6: lí do dùng kiểm định phi tham số cho mọi bài]),
    [
      #set text(19pt)
      #card(c3, none)[Bài 2 và 4 có p < 0.05 → không phân phối chuẩn.]
      #card(c3, none)[Mẫu nhỏ, điểm là thang thứ bậc → dùng kiểm định *phi tham số* cho mọi bài.]
    ],
  )
]

#slide([Câu 3. So sánh A1 và A2: kiểm định Wilcoxon], tag: "Câu 3", color: c3)[
  #shot("bang-3.png", height: 240pt, cap: [Bảng III (trang 6): Wilcoxon dấu-hạng cho từng bài])
  #v(1fr)
  #set text(19pt)
  #grid(
    columns: (1fr, 1fr), column-gutter: 14pt,
    card(c3, none)[
      - Điểm tổng: Wilcoxon *một phía*, p = 0.031.
      - Từng bài: Wilcoxon *hai phía*; chỉ P1, P4 có p < 0.05.
    ],
    card(accent, [Nhóm nhận thấy])[
      Mọi bài đều có W = 0 (không nhóm nào giảm điểm). P2, P3, P5 "không ý nghĩa" vì ít nhóm thay đổi, không phải vì không tiến bộ.
    ],
  )
]

#slide([Câu 3. Thống kê mô tả và biểu đồ (Hình 2)], tag: "Câu 3", color: c3)[
  #grid(
    columns: (1fr, 1fr), column-gutter: 14pt,
    shot("hinh-2.png", height: 370pt, cap: [Hình 2 (trang 7): điểm tổng và biểu đồ nhiệt]),
    [
      #card(c3, none)[
        - *Biểu đồ cột:* điểm tổng 6 nhóm ở A1 và A2.
        - *Biểu đồ nhiệt:* điểm từng nhóm, từng bài (tối đa 15).
        - Nhóm nào cũng tăng 8 đến 11 điểm.
      ]
      #card(c3, none)[Hình chỉ để mô tả, không thay cho kiểm định.]
    ],
  )
]

#slide([Câu 3. Nhóm đối chiếu Hình 2 với Bảng III], tag: "Câu 3", color: c3)[
  #grid(
    columns: (1fr, 1fr), column-gutter: 16pt,
    [
      #set text(19pt)
      #table(
        columns: (0.7fr, 1fr, 1fr), align: center + horizon, inset: 9pt,
        fill: (x, y) => if y == 0 { c3.lighten(80%) } else if x == 1 and y in (2, 3, 5) { accent.lighten(85%) },
        [*Bài*], [*Bảng III* \ số nhóm thay đổi], [*Hình 2* \ số nhóm tăng điểm],
        [P1], [6], [6],
        [P2], [5], [6],
        [P3], [5], [6],
        [P4], [6], [6],
        [P5], [4], [6],
      )
      #v(4pt)
      #table(
        columns: (1.7fr, 1fr), align: (left + horizon, center + horizon), inset: 9pt,
        [Điểm tăng TB (bài báo ghi)], [*8.3*],
        [Điểm tăng TB (tính từ Hình 2)], [*9.5*],
      )
    ],
    [
      #card(accent, [Số liệu chưa khớp])[
        - Theo Hình 2, cả 5 bài đều có 6/6 nhóm tăng điểm.
        - Một số trung vị ở Bảng III cũng lệch so với Hình 2.
      ]
      #card(c3, [Ý nghĩa])[
        Nếu Hình 2 đúng thì bài nào cũng có p = 0.031. Số liệu không thống nhất làm giảm độ tin cậy của phần báo cáo kết quả.
      ]
    ],
  )
]

#slide([Câu 3. Xử lí phiếu khảo sát (Hình 3)], tag: "Câu 3", color: c3)[
  #grid(
    columns: (1.4fr, 1fr), column-gutter: 14pt,
    [
      #shot("hinh-3.png", height: 291pt, cap: [Hình 3 (trang 9): điểm trung bình từng câu khảo sát])
      #v(2pt)
      #shot("xl-phan-tram.png", cap: [Trang 8: báo cáo bằng tỉ lệ % đồng ý])
    ],
    [
      #card(c3, none)[
        - Chỉ dùng *tỉ lệ %* và *điểm trung bình*.
        - *Không* có kiểm định cho phần khảo sát.
      ]
      #card(accent, [Lưu ý])[
        Ở A1, điểm trung bình chỉ khoảng 2, nhưng bài ghi 84.7% đồng ý về KSE. Hai số liệu khó khớp; bài không giải thích thang điểm của hình.
      ]
    ],
  )
]

#slide([Câu 3. Đối chiếu định lượng và định tính (Bảng IV)], tag: "Câu 3", color: c3)[
  #shot("bang-4.png", height: 318pt, cap: [Bảng IV (trang 8): ma trận hội tụ; mỗi phát hiện đặt cạnh số liệu và chủ đề định tính])
  #v(1fr)
  #grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 10pt,
    big(c3)[Agree: khớp],
    big(c3)[Partial: khớp một phần],
    big(c3)[Silence: không có thông tin],
  )
]

#slide([Câu 3. Tác giả dùng phần mềm nào?], tag: "Câu 3", color: c3)[
  #align(center, block(width: 92%)[
    #shot("pm-du-lieu.png", cap: [Trang 12: mục Data availability])
    #v(4pt)
    #shot("pm-spss.png", cap: [Trang 13: tài liệu tham khảo [20]])
  ])
  #v(1fr)
  #set text(20pt)
  #grid(
    columns: (1fr, 1fr), column-gutter: 14pt,
    card(c3, none)[Bài *không ghi tên* phần mềm xử lí dữ liệu. Chỉ trích sách về SPSS → có thể đoán là SPSS.],
    card(c3, none)[*Gemini* là công cụ AI sinh viên dùng khi học, *không phải* phần mềm xử lí dữ liệu.],
  )
]

// ===================== CÂU 4 =====================
#slide([Câu 4. Phần định tính trong bài], tag: "Câu 4", color: c4)[
  #grid(
    columns: (1fr, 1.05fr), column-gutter: 14pt,
    [
      #shot("dt-chu-de.png", height: 250pt, cap: [Trang 10: phân tích chủ đề theo Braun và Clarke])
      #v(1fr)
      #card(c4, none)[Dữ liệu: câu trả lời mở của 18 sinh viên ở mỗi giai đoạn.]
    ],
    [
      #set text(19pt)
      #table(
        columns: (0.55fr, 2.4fr, 0.6fr),
        align: (center + horizon, left + horizon, center + horizon), inset: 8pt,
        fill: (x, y) => if y == 0 { c4 } else if x == 0 { c4.lighten(88%) },
        table.header(
          text(fill: white, weight: "bold")[],
          text(fill: white, weight: "bold")[Chủ đề chính],
          text(fill: white, weight: "bold")[%],
        ),
        table.cell(rowspan: 3)[*A1*],
        [Hiểu khái niệm rõ hơn], [44],
        [Tự xem lại cách nghĩ], [39],
        [Lập luận có trật tự hơn], [28],
        table.cell(rowspan: 4)[*A2*],
        [AI giúp hiểu khái niệm], [44],
        [Phải kiểm tra lại AI], [33],
        [AI tính toán sai], [28],
        [Phụ thuộc cách hỏi AI], [22],
      )
    ],
  )
]

#slide([Câu 4. Vì sao chọn hướng nghiêng về định tính? (1)], tag: "Câu 4", color: c4)[
  #grid(
    columns: (1.25fr, 1fr), column-gutter: 14pt,
    shot("dt-thiet-ke.png", height: 370pt, cap: [Trang 2: mục II.A, thiết kế nghiên cứu]),
    [
      #card(c4, [1\. Hỏi "như thế nào"])[Muốn biết tư duy phản biện *phát triển ra sao*, nên cần dữ liệu để diễn giải.]
      #card(c4, [2\. Số liệu chỉ bổ sung])[Chỉ cho biết điểm thay đổi theo hướng nào, nhiều hay ít.]
      #card(c4, [3\. Không chứng minh nhân quả])[Một nhóm, không đối chứng, không ngẫu nhiên.]
    ],
  )
  #v(1fr)
  #big(c4)[Câu hỏi về quá trình + không thể kết luận nhân quả → cần dữ liệu định tính.]
]

#slide([Câu 4. Vì sao chọn hướng nghiêng về định tính? (2)], tag: "Câu 4", color: c4)[
  #grid(
    columns: (1.2fr, 1fr), column-gutter: 14pt,
    shot("dt-mau.png", height: 370pt, cap: [Trang 3: mục II.B, người tham gia]),
    [
      #card(c4, [4\. Mẫu quá nhỏ])[
        - 18/97 sinh viên tham gia (18.6%).
        - Điểm tính theo 6 nhóm.
      ]
      #shot("dt-mau-nho.png", height: 168pt, cap: [Trang 3: vì mẫu nhỏ, định lượng chỉ là thăm dò])
      #card(c4, none)[Phân tích chủ đề phù hợp với mẫu nhỏ.]
    ],
  )
  #v(1fr)
  #big(c4)[Mẫu nhỏ → số liệu chỉ để tham khảo, định tính giúp hiểu sâu hơn.]
]

#slide([Câu 4. Vì sao chọn hướng nghiêng về định tính? (3)], tag: "Câu 4", color: c4)[
  #grid(
    columns: (1.5fr, 1fr), column-gutter: 14pt,
    shot("dt-vai-tro.png", height: 300pt, cap: [Trang 3: vai trò của phần định tính]),
    [
      #card(c4, [5\. Hai loại dữ liệu bổ sung nhau])[Số liệu: thay đổi bao nhiêu. \ Định tính: thay đổi như thế nào.]
      #card(accent, [Nhóm nhận xét])[Dữ liệu định tính chủ yếu là câu trả lời ngắn; chưa phân tích đoạn đối thoại.]
      #shot("dt-han-che.png", cap: [Trang 11: tác giả muốn làm sâu hơn ở nghiên cứu sau])
    ],
  )
  #v(1fr)
  #big(c4)[Số liệu cho biết *bao nhiêu*, định tính giải thích *vì sao*.]
]

// ===================== TỔNG KẾT =====================
#slide([Tổng kết])[
  #v(4pt)
  #set text(21pt)
  #table(
    columns: (1fr, 3fr),
    align: (left + horizon, left + horizon), inset: 15pt,
    fill: (x, y) => if y == 0 { main } else if x == 0 { (c1, c2, c3, c4).at(y - 1).lighten(85%) },
    table.header(
      text(fill: white, weight: "bold")[Câu hỏi],
      text(fill: white, weight: "bold")[Điều nhóm tìm được],
    ),
    [*1.* Tin cậy, giá trị], [Có minh chứng giá trị (CVI = 1.00); độ tin cậy gần như không báo cáo.],
    [*2.* Cách làm], [Thẩm định 2 vòng với chuyên gia; giữ nguyên quy trình, câu hỏi, rubric cho A1 và A2.],
    [*3.* Xử lí dữ liệu], [Shapiro–Wilk, Wilcoxon, %, biểu đồ, phân tích chủ đề, ma trận hội tụ. Không nêu phần mềm. Hình 2 và Bảng III chưa khớp.],
    [*4.* Định tính], [Phân tích chủ đề câu trả lời mở; chọn vì hỏi "như thế nào" và mẫu nhỏ.],
  )
]

#page(margin: 0pt, footer: none, fill: paper)[
  #align(center + horizon)[
    #text(40pt, weight: "bold", fill: main, font: "Cambria")[Cảm ơn cô và các bạn \ đã lắng nghe!]
    #v(10pt)
    #text(16pt, style: "italic", fill: main, font: "Cambria")[Nhóm 1]
  ]
]
