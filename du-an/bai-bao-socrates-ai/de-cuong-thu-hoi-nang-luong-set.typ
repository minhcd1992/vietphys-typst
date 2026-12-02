// Đề cương NCKH Sinh viên HCMUE (Mẫu 2-SV NCKH theo HD16_Template_DCNC.docx)
// Bản tối ưu học thuật & trực quan hóa mô hình vật lí – kỹ thuật – sư phạm STEM
// Biên dịch: typst compile du-an/bai-bao-socrates-ai/de-cuong-thu-hoi-nang-luong-set.typ du-an/bai-bao-socrates-ai/de-cuong-thu-hoi-nang-luong-set.pdf

#import "@preview/cetz:0.5.2": canvas, draw

// ===================== BẢNG MÀU NHẬN DIỆN HCMUE & SƠ ĐỒ =====================
#let hcmue-blue = rgb("#124874")
#let hcmue-dark = rgb("#0a2840")
#let hcmue-red = rgb("#CF373D")
#let hcmue-light = rgb("#eaf2f8")
#let c-teal = rgb("#0d7369")
#let c-amber = rgb("#b45309")
#let c-purple = rgb("#6d28d9")
#let c-green = rgb("#15803d")
#let c-slate = rgb("#475569")
#let c-border = rgb("#94a3b8")

#let font-serif = ("Times New Roman",)
#let font-sans = ("Segoe UI", "Arial")

#set document(
  title: "Thuyết minh đề tài NCKH sinh viên – Mô phỏng và đánh giá tiềm năng thu hồi năng lượng từ xung sét",
  author: "Chung Diệu Minh",
  keywords: ("NCKH sinh viên", "HCMUE", "xung sét", "thu hồi năng lượng", "mạch tương đương", "Monte Carlo", "STEM"),
)

#set page(
  paper: "a4",
  margin: (top: 20mm, bottom: 20mm, left: 25mm, right: 18mm),
  header: context {
    if here().page() > 2 {
      set text(font: font-sans, size: 8pt, fill: c-slate)
      grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        [TRƯỜNG ĐẠI HỌC SƯ PHẠM TP. HỒ CHÍ MINH · KHOA VẬT LÍ],
        [THUYẾT MINH ĐỀ TÀI NCKH SINH VIÊN (MẪU 2-SV NCKH)],
      )
      v(2.5pt)
      line(length: 100%, stroke: 0.5pt + hcmue-blue.lighten(45%))
    }
  },
  footer: context {
    let p = counter(page).get().first()
    let total = counter(page).final().first()
    if here().page() >= 2 {
      set text(font: font-sans, size: 8.2pt, fill: c-slate)
      line(length: 100%, stroke: 0.4pt + luma(200))
      v(3pt)
      grid(
        columns: (1fr, auto),
        [Đề cương NCKH Sinh viên · Chung Diệu Minh (51.01.102.011) · Khoa Vật lí – ĐHSP TP.HCM],
        [*Trang #p / #total*],
      )
    }
  },
)

#set text(font: font-serif, size: 11.4pt, lang: "vi", fill: rgb("#111827"))
#set par(justify: true, leading: 0.58em, spacing: 0.65em)
#set list(indent: 6pt, body-indent: 5pt, spacing: 0.42em)
#set enum(indent: 6pt, body-indent: 5pt, spacing: 0.42em)
#set table.cell(breakable: false)
#show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)
#show link: set text(fill: hcmue-blue)

// ===================== HÀM TIỆN ÍCH BIỂU MẪU & SƠ ĐỒ =====================
#let cb(checked: false) = box(
  width: 9.5pt,
  height: 9.5pt,
  baseline: 1.2pt,
  stroke: 0.8pt + (if checked { hcmue-blue } else { luma(90) }),
  fill: if checked { hcmue-blue.lighten(88%) } else { white },
  radius: 1.2pt,
)[
  #if checked {
    align(center + horizon, text(font: font-sans, size: 7.5pt, weight: "bold", fill: hcmue-red)[✓])
  }
]

#let badge(bg, fg: white, size: 8.2pt, body) = box(
  fill: bg,
  inset: (x: 6pt, y: 2.2pt),
  radius: 3pt,
  text(font: font-sans, fill: fg, weight: "bold", size: size, body),
)

#let pill(c, size: 8pt, body) = box(
  fill: c.lighten(90%),
  stroke: 0.65pt + c.lighten(25%),
  inset: (x: 5.5pt, y: 1.8pt),
  radius: 9pt,
  text(font: font-sans, fill: c.darken(15%), weight: "bold", size: size, body),
)

#let muc-lon(so, tieu-de, phu-de: none) = {
  block(
    width: 100%,
    breakable: false,
    sticky: true,
    above: 1.1em,
    below: 0.52em,
    fill: hcmue-light,
    stroke: (left: 3.5pt + hcmue-red, top: 0.6pt + hcmue-blue.lighten(45%), right: 0.6pt + hcmue-blue.lighten(45%), bottom: 0.6pt + hcmue-blue.lighten(45%)),
    inset: (x: 9pt, y: 5.8pt),
    radius: (right: 2.5pt),
  )[
    #set par(justify: false, leading: 0.45em)
    #text(font: font-serif, size: 11.7pt, weight: "bold", fill: hcmue-blue)[#so. #upper(tieu-de)]
    #if phu-de != none [
      \ #text(font: font-serif, size: 10pt, style: "italic", fill: c-slate)[#phu-de]
    ]
  ]
}

#let muc-con(ma, tieu-de) = {
  block(
    breakable: false,
    sticky: true,
    above: 0.82em,
    below: 0.38em,
  )[
    #text(font: font-serif, size: 11.4pt, weight: "bold", fill: hcmue-dark)[#ma #tieu-de]
  ]
}

#let hop-nhan(mau: hcmue-blue, tieu-de: none, body) = block(
  width: 100%,
  breakable: false,
  fill: mau.lighten(94%),
  stroke: (left: 3pt + mau, top: 0.4pt + mau.lighten(55%), right: 0.4pt + mau.lighten(55%), bottom: 0.4pt + mau.lighten(55%)),
  inset: (x: 9pt, y: 6.5pt),
  radius: 2.5pt,
  spacing: 0.6em,
)[
  #if tieu-de != none [#text(weight: "bold", fill: mau.darken(10%))[#tieu-de] \ ]
  #body
]

#let sbox(stroke-c: c-slate, fill-c: white, radius: 4pt, inset: (x: 6.5pt, y: 4.8pt), dashed: false, body) = block(
  width: 100%,
  breakable: false,
  fill: fill-c,
  stroke: if dashed { (paint: stroke-c, thickness: 0.8pt, dash: "dashed") } else { 0.8pt + stroke-c },
  radius: radius,
  inset: inset,
  spacing: 0pt,
)[
  #set align(left)
  #body
]

#let d-arrow(label: none, c: hcmue-blue) = align(center)[
  #v(1.5pt)
  #if label != none [
    #grid(
      columns: (auto, auto),
      column-gutter: 4pt,
      align: horizon,
      text(font: font-sans, size: 10.5pt, weight: "bold", fill: c, sym.arrow.b),
      text(font: font-sans, size: 8pt, fill: c.darken(10%), style: "italic", weight: "semibold", label),
    )
  ] else [
    #text(font: font-sans, size: 10pt, weight: "bold", fill: c, sym.arrow.b)
  ]
  #v(1.5pt)
]

#let r-arrow(c: hcmue-blue) = align(center + horizon)[
  #text(font: font-sans, size: 11.5pt, weight: "bold", fill: c, sym.arrow.r)
]

#let dots(w: 32mm) = box(width: w, repeat[.])

// =====================================================================
// TRANG BÌA CHUẨN NHẬN DIỆN HCMUE (KHÔNG ĐÁNH SỐ TRANG)
// =====================================================================
#page(
  margin: 0pt,
  header: none,
  footer: none,
  background: {
    place(top + left, dx: 12mm, dy: 12mm, rect(
      width: 186mm,
      height: 273mm,
      stroke: 1.8pt + hcmue-blue,
      radius: 2pt,
    ))
    place(top + left, dx: 14.2mm, dy: 14.2mm, rect(
      width: 181.6mm,
      height: 268.6mm,
      stroke: 0.6pt + hcmue-red,
      radius: 1pt,
    ))
    place(top + left, dx: 14.2mm, dy: 14.2mm, rect(
      width: 181.6mm,
      height: 3.2mm,
      fill: hcmue-blue,
      stroke: none,
    ))
    place(top + left, dx: 14.2mm, dy: 17.4mm, rect(
      width: 62mm,
      height: 1.3mm,
      fill: hcmue-red,
      stroke: none,
    ))
    place(bottom + right, dx: -14.5mm, dy: -14.5mm, canvas(length: 1mm, {
      import draw: *
      for (x, w2, mau) in ((0, 5, hcmue-blue.lighten(75%)), (8, 7, hcmue-red.lighten(20%)), (18, 4, hcmue-blue.lighten(75%)), (25, 13, hcmue-blue)) {
        line((x, 0), (x + w2, 0), (x + w2 + 8, 8), (x + 8, 8), close: true, fill: mau, stroke: none)
      }
    }))
  },
)[
  #block(width: 100%, height: 100%, inset: (x: 23mm, top: 24mm, bottom: 22mm))[
    #set par(justify: false, leading: 0.48em)
    #align(center)[
      #text(font: font-serif, size: 12pt, weight: "bold", fill: hcmue-dark, tracking: 0.4pt)[BỘ GIÁO DỤC VÀ ĐÀO TẠO]
      #v(2.5pt)
      #text(font: font-serif, size: 13.8pt, weight: "bold", fill: hcmue-blue, tracking: 0.3pt)[TRƯỜNG ĐẠI HỌC SƯ PHẠM THÀNH PHỐ HỒ CHÍ MINH]
      #v(2pt)
      #text(font: font-sans, size: 10.5pt, weight: "bold", fill: hcmue-red, tracking: 1.4pt)[KHOA VẬT LÍ]
      #v(3pt)
      #line(length: 58mm, stroke: 0.8pt + hcmue-blue.lighten(35%))
      #v(5mm)
      #image("hinh/logo-hcmue.png", height: 30mm)
      #v(2.5mm)
      #text(font: font-serif, size: 9.8pt, style: "italic", fill: c-slate)[Chất lượng – Sáng tạo – Nhân văn]

      #v(9mm)
      #box(
        fill: hcmue-blue,
        inset: (x: 15pt, y: 6pt),
        radius: 3pt,
        text(font: font-sans, size: 11.2pt, weight: "bold", fill: white, tracking: 0.8pt)[
          THUYẾT MINH ĐỀ TÀI NGHIÊN CỨU KHOA HỌC CỦA SINH VIÊN
        ],
      )
      #v(3mm)
      #text(font: font-sans, size: 9.6pt, weight: "semibold", fill: hcmue-red)[
        Biểu mẫu: Mẫu 2-SV NCKH · Học phần: Phương pháp nghiên cứu khoa học và sư phạm ứng dụng
      ]

      #v(8mm)
      #block(
        width: 100%,
        fill: rgb("#f8fafc"),
        stroke: (top: 1.4pt + hcmue-blue, bottom: 1.4pt + hcmue-blue, left: 4pt + hcmue-red, right: 0.6pt + c-border),
        radius: 3pt,
        inset: (x: 11pt, y: 15pt),
      )[
        #text(font: font-sans, size: 8.8pt, weight: "bold", fill: c-slate, tracking: 1.2pt)[TÊN ĐỀ TÀI NGHIÊN CỨU]
        #v(3.5mm)
        #set par(leading: 0.58em)
        #text(font: font-serif, size: 13.8pt, weight: "bold", fill: hcmue-dark)[
          MÔ PHỎNG VÀ ĐÁNH GIÁ TIỀM NĂNG \
          THU HỒI NĂNG LƯỢNG TỪ XUNG SÉT \
          BẰNG MẠCH TƯƠNG ĐƯƠNG VÀ DỮ LIỆU SÉT CÔNG KHAI: \
          NGHIÊN CỨU KHẢ THI CHO BỐI CẢNH VIỆT NAM
        ]
        #v(4mm)
        #line(length: 100%, stroke: 0.5pt + luma(210))
        #v(3mm)
        #grid(
          columns: (1fr, 1fr),
          align: (left + horizon, right + horizon),
          text(font: font-sans, size: 8.8pt, fill: hcmue-blue)[*Lĩnh vực:* Kỹ thuật · Tự nhiên · Giáo dục STEM],
          text(font: font-sans, size: 8.8pt, fill: hcmue-red)[*Loại hình:* Nghiên cứu ứng dụng & Mô phỏng],
        )
      ]
    ]

    #v(1fr)
    #block(
      width: 100%,
      fill: white,
      stroke: (left: 3.5pt + hcmue-red, top: 0.8pt + hcmue-blue.lighten(35%), right: 0.8pt + hcmue-blue.lighten(35%), bottom: 0.8pt + hcmue-blue.lighten(35%)),
      radius: (right: 4pt, left: 2pt),
      inset: (x: 14pt, y: 12pt),
    )[
      #grid(
        columns: (1fr, 0.7pt, 1fr),
        column-gutter: 13pt,
        align: horizon,
        [
          #text(font: font-sans, size: 8pt, weight: "bold", tracking: 1pt, fill: hcmue-red)[SINH VIÊN THỰC HIỆN ĐỀ TÀI]
          #v(2mm)
          #text(font: font-serif, size: 14pt, weight: "bold", fill: hcmue-blue)[Chung Diệu Minh]
          #v(1.5mm)
          #text(font: font-serif, size: 10.5pt)[
            Mã số SV: *51.01.102.011* \
            Lớp: *K51 SPLY* · Khoa Vật lí
          ]
        ],
        rect(width: 0.7pt, height: 24mm, fill: hcmue-blue.lighten(55%), stroke: none),
        [
          #text(font: font-sans, size: 8pt, weight: "bold", tracking: 1pt, fill: hcmue-red)[NGƯỜI HƯỚNG DẪN KHOA HỌC]
          #v(2mm)
          #text(font: font-serif, size: 14pt, weight: "bold", fill: hcmue-blue)[TS. Lê Hải Mỹ Ngân]
          #v(1.5mm)
          #text(font: font-serif, size: 10.5pt)[
            Khoa Vật lí – Trường ĐHSP TP.HCM \
            Thời gian: *06 tháng* (01/2027 – 06/2027)
          ]
        ],
      )
    ]

    #v(9mm)
    #align(center)[
      #text(font: font-sans, size: 9.8pt, weight: "bold", tracking: 1.2pt, fill: hcmue-blue)[
        THÀNH PHỐ HỒ CHÍ MINH – NĂM 2026
      ]
    ]
  ]
]

#counter(page).update(1)

// =====================================================================
// PHẦN BIỂU MẪU CHÍNH: MẪU 2-SV NCKH (THEO HD16_Template_DCNC.docx)
// =====================================================================

#align(right)[
  #text(font: font-serif, size: 10.5pt, style: "italic")[Mẫu 2-SV NCKH]
]
#v(-4pt)
#align(center)[
  #set par(leading: 0.45em)
  #text(size: 11.5pt)[BỘ GIÁO DỤC VÀ ĐÀO TẠO] \
  #text(size: 12pt, weight: "bold", fill: hcmue-blue)[TRƯỜNG ĐẠI HỌC SƯ PHẠM THÀNH PHỐ HỒ CHÍ MINH]
  #v(2pt)
  #line(length: 48mm, stroke: 0.7pt + hcmue-blue)
  #v(7pt)
  #text(size: 14.5pt, weight: "bold", fill: hcmue-dark)[THUYẾT MINH ĐỀ TÀI \ NGHIÊN CỨU KHOA HỌC CỦA SINH VIÊN]
  #v(2pt)
  #text(size: 10.5pt, style: "italic", fill: c-slate)[Học phần: Phương pháp nghiên cứu khoa học và sư phạm ứng dụng]
]

#v(6pt)

// --------------------- KHUNG MỤC 1 – MỤC 9 (CHUẨN BẢNG HD16) ---------------------
#block(width: 100%)[
  #set text(size: 10.3pt)
  #set par(justify: false, leading: 0.46em)
  #table(
    columns: (1fr, 1fr, 1fr, 1fr, 1.15fr, 0.85fr, 0.95fr, 0.9fr, 0.95fr, 0.95fr),
    inset: (x: 5pt, y: 4.1pt),
    stroke: 0.55pt + luma(120),
    align: left + horizon,

    table.cell(colspan: 7, fill: rgb("#fafcfe"))[
      *1. TÊN ĐỀ TÀI:* \
      #v(1.5pt)
      #text(weight: "bold", size: 10.7pt, fill: hcmue-dark)[
        Mô phỏng và đánh giá tiềm năng thu hồi năng lượng từ xung sét \
        bằng mạch tương đương và dữ liệu sét công khai: \
        nghiên cứu khả thi cho bối cảnh Việt Nam.
      ]
    ],
    table.cell(colspan: 3, align: center + top, fill: rgb("#fafcfe"))[
      *2. MÃ SỐ* \
      #v(12pt)
      #dots(w: 34mm)
    ],

    table.cell(colspan: 7, fill: hcmue-light)[*3. LĨNH VỰC NGHIÊN CỨU*],
    table.cell(colspan: 3, fill: hcmue-light)[*4. LOẠI HÌNH NGHIÊN CỨU*],

    table.cell(align: center + horizon, stroke: (bottom: none))[Tự nhiên],
    table.cell(align: center + horizon, stroke: (bottom: none))[Xã hội \ nhân văn],
    table.cell(align: center + horizon, stroke: (bottom: none))[Giáo dục \ (STEM)],
    table.cell(align: center + horizon, stroke: (bottom: none))[Kỹ thuật],
    table.cell(align: center + horizon, stroke: (bottom: none))[Nông \ Lâm-Ngư],
    table.cell(align: center + horizon, stroke: (bottom: none))[Y dược],
    table.cell(align: center + horizon, stroke: (bottom: none))[Môi \ trường],
    table.cell(align: center + horizon, stroke: (bottom: none))[Cơ bản],
    table.cell(align: center + horizon, stroke: (bottom: none))[Ứng \ dụng],
    table.cell(align: center + horizon, stroke: (bottom: none))[Triển \ khai],

    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb(checked: true)],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb()],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb(checked: true)],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb(checked: true)],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb()],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb()],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb()],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb()],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb(checked: true)],
    table.cell(align: center + horizon, inset: (y: 4pt), stroke: (top: none))[#cb()],

    table.cell(colspan: 7)[
      #text(size: 9.5pt, style: "italic", fill: c-slate)[Liên ngành: Vật lí điện từ – Kỹ thuật điện cao áp quá độ – Học liệu giáo dục STEM Vật lí.]
    ],
    table.cell(colspan: 3)[
      #text(size: 9.5pt, style: "italic", fill: c-slate)[Mô phỏng định lượng & ứng dụng.]
    ],

    table.cell(colspan: 3, fill: hcmue-light)[*5. THỜI GIAN THỰC HIỆN*],
    table.cell(colspan: 7)[*06 tháng*, từ tháng *01/2027* đến tháng *06/2027*.],

    table.cell(colspan: 10, fill: hcmue-light)[*6. CƠ QUAN CHỦ TRÌ*],
    table.cell(colspan: 10)[
      *Trường Đại học Sư phạm Thành phố Hồ Chí Minh* · Khoa/Bộ môn trực thuộc: *Khoa Vật lí* (Ngành Sư phạm Vật lí – K51).
    ],

    table.cell(colspan: 10, fill: hcmue-light)[*7. SINH VIÊN THỰC HIỆN ĐỀ TÀI*],
    table.cell(colspan: 10)[
      #grid(
        columns: (1.3fr, 1.05fr, 0.7fr),
        column-gutter: 8pt,
        row-gutter: 5pt,
        [Họ và tên: *Chung Diệu Minh*],
        [Mã số SV: *51.01.102.011*],
        [Lớp: *K51 SPLY*],
        grid.cell(colspan: 3)[Địa chỉ NR: #dots(w: 132mm)],
        [Điện thoại: #dots(w: 50mm)],
        grid.cell(colspan: 2)[E-mail: #dots(w: 68mm)],
      )
    ],
    table.cell(colspan: 5)[
      *NGƯỜI HƯỚNG DẪN KHOA HỌC* \
      Họ và tên: *TS. Lê Hải Mỹ Ngân* \
      Địa chỉ NR: #dots(w: 52mm) \
      Điện thoại: #dots(w: 53mm)
    ],
    table.cell(colspan: 5, align: left + top)[
      #v(12pt)
      Đơn vị: Khoa Vật lí – Trường ĐHSP TP.HCM \
      E-mail: #dots(w: 58mm)
    ],

    table.cell(colspan: 10, fill: hcmue-light)[*8. NHỮNG NGƯỜI THAM GIA THỰC HIỆN ĐỀ TÀI (NẾU CÓ)*],
    table.cell(colspan: 3, align: center, fill: rgb("#f8fafc"))[*Họ và tên*],
    table.cell(colspan: 3, align: center, fill: rgb("#f8fafc"))[*Đơn vị công tác và lĩnh vực chuyên môn*],
    table.cell(colspan: 3, align: center, fill: rgb("#f8fafc"))[*Nội dung nghiên cứu cụ thể được giao*],
    table.cell(colspan: 1, align: center, fill: rgb("#f8fafc"))[*Chữ ký*],

    table.cell(colspan: 3, align: center)[#text(style: "italic", fill: c-slate)[Không có]],
    table.cell(colspan: 3, align: center)[—],
    table.cell(colspan: 3)[#text(size: 9.6pt, style: "italic", fill: c-slate)[Đề tài do 01 sinh viên chủ nhiệm tự thực hiện độc lập.]],
    table.cell(colspan: 1)[],

    table.cell(colspan: 3)[#v(6pt)],
    table.cell(colspan: 3)[],
    table.cell(colspan: 3)[],
    table.cell(colspan: 1)[],

    table.cell(colspan: 10, fill: hcmue-light)[*9. ĐƠN VỊ PHỐI HỢP CHÍNH (NẾU CÓ)*],
    table.cell(colspan: 3, align: center, fill: rgb("#f8fafc"))[*Tên đơn vị trong và ngoài nước*],
    table.cell(colspan: 5, align: center, fill: rgb("#f8fafc"))[*Nội dung phối hợp*],
    table.cell(colspan: 2, align: center, fill: rgb("#f8fafc"))[*Họ và tên người đại diện*],

    table.cell(colspan: 3)[Khoa Vật lí – Trường ĐHSP TP.HCM \ #text(size: 9pt, style: "italic", fill: c-slate)[(Phối hợp chuyên môn nội bộ)]],
    table.cell(colspan: 5)[Hỗ trợ thẩm định chuyên gia (03 giảng viên/GV Vật lí) và khảo sát thử nghiệm học liệu tương tác STEM trên lớp học phần phù hợp.],
    table.cell(colspan: 2, align: center)[#dots(w: 26mm)],
  )
]

// =====================================================================
// MỤC 10. TÌNH HÌNH NGHIÊN CỨU TRONG VÀ NGOÀI NƯỚC
// =====================================================================
#muc-lon("10", "Tình hình nghiên cứu trong và ngoài nước")

#muc-con("10.1.", "Tổng quan tình hình nghiên cứu thuộc lĩnh vực của đề tài")

Một lần phóng điện sét mây – đất (_cloud-to-ground flash_) có dòng điện đỉnh rất lớn ($10$–$200" kA"$) và công suất tức thời cực đại lên tới hàng chục gigawatt, nhưng tổng năng lượng vật lí giải phóng dọc toàn bộ kênh sét dài nhiều kilômét thực chất chỉ vào cỡ $10^8$–$10^9" J"$ (tương đương khoảng $30$–$1.400" kWh"$). Hơn nữa, phần lớn năng lượng này đã tiêu tán trong khí quyển dưới dạng nhiệt nung nóng kênh plasma ($tilde.op  30.000" K"$), bức xạ quang học và sóng xung kích âm thanh (tiếng sấm) trước khi tới mặt đất [1]. Do đó, trong khoa học kỹ thuật hiện đại, cần phân biệt rạch ròi giữa *tổng năng lượng vật lí của tia sét* với *năng lượng điện thực tế có thể thu nhận, chuyển đổi an toàn và tích trữ vào bộ lưu trữ dưới mặt đất*.

*a) Tình hình nghiên cứu quốc tế*

Các công trình quốc tế uy tín hiện phát triển mạnh ở bốn nhánh nghiên cứu chính:
- *Đo đạc thực nghiệm và mô hình hóa dòng sét:* Các chương trình sét kích hoạt bằng tên lửa kéo dây (_rocket-triggered lightning_) và quan trắc trên tháp cao đã xác lập bộ dữ liệu chuẩn xác về dòng đỉnh $I_"peak"$, thời gian sườn trước/sườn sau, điện tích chuyển $Q$, thành phần dòng duy trì (_continuing current_) và tích phân bình phương dòng điện (_action integral_, $integral i^2 dif t$ – đặc trưng cho năng lượng riêng làm nóng chảy dây dẫn) [4–6, 13, 19, 21].
- *Điều khiển đường dẫn tiên đạo sét:* Thí nghiệm _Laser Lightning Rod_ tại đỉnh núi Säntis (Thụy Sĩ) chứng minh chùm xung laser công suất terawatt tạo kênh ion hóa có thể dẫn đường cho tiên đạo sét (_leader_) trên đoạn vài chục mét gần đỉnh tháp [2, 3], mở ra khả năng chủ động hướng sét vào vị trí thu định sẵn [11].
- *Quá độ điện từ và tương tác sét – công trình cao tầng:* Hàng loạt nghiên cứu trên trụ điện gió cung cấp mô hình mạch quá độ chi tiết (EMTP), cơ chế khởi phát sét hướng lên (_upward lightning_), sự phụ thuộc vào điều kiện khí tượng và giới hạn chịu đựng của vật liệu/phần tử bảo vệ trước xung sét [7–10, 12, 14–18, 20].
- *Mô hình thu hồi năng lượng sét trực tiếp:* Khác với ba nhánh trên, các nghiên cứu nhắm thẳng vào thu hồi điện năng từ sét hiện mới dừng ở mô hình lí thuyết sơ bộ: Salinas và cộng sự (2021) dùng mô hình tụ điện khí quyển để ước lượng năng lượng phóng điện từ dữ liệu định vị sét [1]; Uddin và cộng sự (2022) khảo sát vật liệu điện môi (rutile, mica, thạch anh) cho tụ điện cao áp nối với kim thu sét [22]; Jana, Biswas và Sain (2022) đề xuất mô hình toán bộ điều khiển tách xung (_impulse island controller_) nhằm cô lập xung quá áp trước khi nạp vào siêu tụ điện [23]. Tuy nhiên, đến nay *chưa có bất kỳ hệ thống thương mại nào trên thế giới* chứng minh được khả năng thu sét tự nhiên và phát điện kinh tế ở quy mô lưới.

*b) Tình hình nghiên cứu trong nước*

Việt Nam nằm tại tâm dông châu Á với mật độ sét đánh xuống đất trung bình năm thuộc nhóm cao trên thế giới, phổ biến từ $4$ đến $25 thin "lần/km"^2"/năm"$ tùy vùng địa lí (cao nhất tại Đông Nam Bộ, Đồng bằng sông Cửu Long và Tây Nguyên) theo mạng lưới trạm định vị sét của Viện Vật lý Địa cầu và Quy chuẩn kỹ thuật quốc gia *QCVN 02:2022/BXD* [25]. Dù vậy, các nghiên cứu trong nước hiện tập trung vào bản đồ mật độ sét, cảnh báo dông sét, thiết kế tiếp địa và chống sét lan truyền cho lưới điện/công trình theo tiêu chuẩn *TCVN 9385:2012 / IEC 62305* [26]; chưa có công bố định lượng công khai nào mô phỏng khép kín hiệu suất thu hồi năng lượng xung sét gắn với dữ liệu mật độ sét của Việt Nam. Ở góc độ giáo dục Vật lí, nghịch lí giữa _“công suất cực đại hàng chục gigawatt”_ và _“năng lượng tích phân hữu ích ít ỏi”_ của tia sét lại là tình huống thực tiễn rất điển hình nhưng chưa được khai thác thành học liệu mô phỏng STEM cho Chương trình GDPT 2018 [28].

*c) Khoảng trống nghiên cứu và hướng đi của đề tài*

Các mô hình thu hồi sơ bộ [22, 23] thường xét riêng lẻ một xung sét lí tưởng mà chưa ghép nối đồng thời *tổn hao kẹp áp bảo vệ*, *giới hạn công suất nạp tức thời* và *tần suất sét đánh thực tế vào công trình theo năm*. Ngược lại, các nghiên cứu dòng sét và quá độ [4–21] có dữ liệu vật lí rất tốt nhưng chỉ dừng ở bài toán bảo vệ (tiêu tán năng lượng sét xuống đất càng nhanh càng tốt). Đề tài lấp khoảng trống giao thoa này bằng cách xây dựng một *mô hình mạch tương đương thống nhất toàn chuỗi* kết hợp *mô phỏng ngẫu nhiên Monte Carlo trên dữ liệu mật độ sét Việt Nam*, thực hiện hoàn toàn bằng mô phỏng số an toàn tuyệt đối.

// --------------------- SƠ ĐỒ 1: TỔNG QUAN & KHOẢNG TRỐNG NGHIÊN CỨU ---------------------
#figure(
  kind: image,
  supplement: [Hình],
  block(
    width: 100%,
    breakable: false,
    fill: rgb("#f8fafc"),
    stroke: 0.75pt + hcmue-blue.lighten(35%),
    radius: 4.5pt,
    inset: (x: 9pt, y: 7.5pt),
  )[
    #set text(font: font-sans, size: 8.4pt)
    #set par(justify: false, leading: 0.42em)
    #align(center)[
      #badge(hcmue-blue, size: 8.3pt)[TỔNG HỢP BỐN NHÁNH TÀI LIỆU & XÁC LẬP KHOẢNG TRỐNG NGHIÊN CỨU]
    ]
    #v(4.5pt)
    #grid(
      columns: (1fr, 1fr, 1fr, 1.05fr),
      column-gutter: 5pt,
      sbox(stroke-c: hcmue-blue, fill-c: white, inset: 4.8pt)[
        #text(weight: "bold", fill: hcmue-blue)[1. Tham số dòng sét] \
        #pill(hcmue-blue, size: 7pt)[Q1: [4–6, 13, 19, 21] & [26]]
        #v(2pt)
        Đo thực nghiệm $I_"peak"$, $t_"front"\/t_"tail"$, điện tích $Q$, dòng duy trì $i_"cc"$, năng lượng riêng $integral i^2 dif t$.
      ],
      sbox(stroke-c: c-teal, fill-c: white, inset: 4.8pt)[
        #text(weight: "bold", fill: c-teal)[2. Dẫn đường & thu sét] \
        #pill(c-teal, size: 7pt)[Q1: [2, 3, 11]]
        #v(2pt)
        Kênh plasma laser (_Laser Lightning Rod_) và tháp cao hỗ trợ định hướng điểm sét đánh, nhưng không tự sinh thêm năng lượng.
      ],
      sbox(stroke-c: c-purple, fill-c: white, inset: 4.8pt)[
        #text(weight: "bold", fill: c-purple)[3. Quá độ & mật độ sét VN] \
        #pill(c-purple, size: 7pt)[Q1: [7–10, 12, 14–18, 20]; [24, 25]]
        #v(2pt)
        Mô hình mạch EMTP, chống sét công trình và dữ liệu mật độ sét $N_g$ tại Việt Nam ($4$–$25 thin "lần/km"^2"/năm"$).
      ],
      sbox(stroke-c: c-amber, fill-c: rgb("#fffbeb"), inset: 4.8pt)[
        #text(weight: "bold", fill: c-amber.darken(10%))[4. Mạch thu hồi khái niệm] \
        #pill(c-amber, size: 7pt)[[1, 22, 23]]
        #v(2pt)
        Tụ điện cao áp điện môi mica [22], bộ tách xung _impulse island_ [23] — chưa xét đồng bộ kẹp áp & tần suất năm.
      ],
    )
    #d-arrow(label: "Phân tích ba rào cản vật lí thường bị bỏ qua khi ước tính cảm tính", c: hcmue-red)
    #grid(
      columns: (1.02fr, auto, 1.22fr),
      column-gutter: 6pt,
      align: horizon,
      sbox(stroke-c: hcmue-red, fill-c: rgb("#fef2f2"), dashed: true, inset: 5pt)[
        #text(weight: "bold", fill: hcmue-red)[Ba rào cản vật lí gây ngộ nhận phổ biến] \
        #v(1.5pt)
        - *Rào cản 1:* $>95%$ năng lượng flash mất trên kênh khí quyển. \
        - *Rào cản 2:* Xung $mu"s"$ tạo quá áp cực lớn $arrow.r$ van bảo vệ phải xả phần lớn năng lượng xuống đất để cứu mạch nạp. \
        - *Rào cản 3:* Số lần sét đánh trực tiếp vào 01 cột thu/năm rất thấp và biến thiên ngẫu nhiên mạnh.
      ],
      r-arrow(c: hcmue-red),
      sbox(stroke-c: c-green, fill-c: rgb("#f0fdf4"), inset: 5pt)[
        #text(weight: "bold", fill: c-green.darken(15%))[ĐÓNG GÓP MỚI CỦA ĐỀ TÀI (AN TOÀN – TÁI LẬP ĐƯỢC)] \
        #v(1.5pt)
        - Thiết lập *mô hình vi phân mạch tương đương 5 khâu* (Python + kiểm chứng chéo LTspice) tính chính xác $E_"stored"$ và hiệu suất $eta_"chain"$. \
        - Ghép nối dữ liệu mật độ sét Việt Nam (*QCVN 02:2022/BXD* & *NASA LIS/OTD*) qua mô phỏng *Monte Carlo 10.000 năm* & chuyển hóa thành *học liệu STEM Vật lí*.
      ],
    )
  ],
  caption: [Tổng hợp các hướng nghiên cứu hiện hành, ba rào cản vật lí và định vị đóng góp của đề tài.],
)

#muc-con("10.2.", "Danh mục các công trình liên quan")

Hệ thống 28 tài liệu tham khảo nền tảng của đề cương được phân thành bốn nhóm chức năng rõ ràng:
- *Nhóm A (03 công trình: [1], [22], [23]):* Nghiên cứu trực tiếp về năng lượng phóng điện sét và mạch thu hồi/lưu trữ xung sét.
- *Nhóm B (12 công trình: [2–11], [13], [20]) & B/C (03 công trình: [12], [19], [21]):* Công bố quốc tế Q1 về vật lí dòng sét thực đo, dạng sóng dòng duy trì, sét hướng lên và điều khiển tiên đạo sét.
- *Nhóm C (05 công trình: [14–18]):* Công bố quốc tế Q1 về mô hình mạch quá độ EMTP, ứng suất điện – nhiệt và bảo vệ công trình.
- *Nhóm D (05 tài liệu chuẩn & phương pháp: [24–28]):* Dữ liệu vệ tinh NASA LIS/OTD, Quy chuẩn Việt Nam *QCVN 02:2022/BXD*, Tiêu chuẩn quốc tế *IEC 62305*, phương pháp độ nhạy toàn cục Sobol và Chương trình GDPT 2018 môn Vật lí.

#v(2pt)
#block(width: 100%)[
  #set text(size: 9.3pt)
  #set par(justify: false, leading: 0.44em)
  #table(
    columns: (25pt, 44pt, 1.05fr, 1.95fr, 1.2fr),
    inset: (x: 4.2pt, y: 3.6pt),
    stroke: 0.45pt + luma(175),
    align: (center + horizon, center + horizon, left + horizon, left + horizon, left + horizon),
    fill: (x, y) => if y == 0 { hcmue-blue } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      text(fill: white, weight: "bold")[Mã],
      text(fill: white, weight: "bold")[Nhóm],
      text(fill: white, weight: "bold")[Tác giả (Năm)],
      text(fill: white, weight: "bold")[Nhan đề bài báo, ấn phẩm, tiêu chuẩn],
      text(fill: white, weight: "bold")[Nguồn xuất bản & DOI],
    ),
    [[1]], [#pill(c-amber, size: 7pt)[A · Q1]], [Salinas et al. (2021)], [Modeling the Electrical Energy Discharged by Lightning Flashes Using Capacitors for Application with Lightning Datasets], [_J. Atmos. Sci._ \ `10.1175/JAS-D-21-0073.1`],
    [[2]], [#pill(c-teal, size: 7pt)[B · Q1]], [Houard et al. (2023)], [Laser-guided lightning], [_Nature Photonics_ \ `10.1038/s41566-022-01139-z`],
    [[3]], [#pill(c-teal, size: 7pt)[B · Q1]], [Produit et al. (2024)], [Physics and technology of laser lightning control], [_Rep. Prog. Phys._ \ `10.1088/1361-6633/ad7bc8`],
    [[4]], [#pill(c-teal, size: 7pt)[B · Q1]], [Winn et al. (2021)], [Triggered Negative Lightning-Leaders That Propagated Into Thunderstorm Lower Positive Charge], [_JGR: Atmospheres_ \ `10.1029/2021JD034938`],
    [[5]], [#pill(c-teal, size: 7pt)[B · Q1]], [Cai et al. (2021)], [On the Transition From Precursors to the Initial Upward Positive Leader in Negative Rocket-Triggered Lightning], [_JGR: Atmospheres_ \ `10.1029/2020JD033926`],
    [[6]], [#pill(c-teal, size: 7pt)[B · Q1]], [Cai et al. (2022)], [Characteristics of Continuing Current Waveforms and M-Component Parameters in Triggered Lightning], [_JGR: Atmospheres_ \ `10.1029/2022JD036878`],
    [[7]], [#pill(c-teal, size: 7pt)[B · Q1]], [Stucke et al. (2023)], [Upward Lightning at the Gaisberg Tower: The Larger-Scale Meteorological Influence on the Triggering Mode and Flash Type], [_JGR: Atmospheres_ \ `10.1029/2022JD037776`],
    [[8]], [#pill(c-teal, size: 7pt)[B · Q1]], [Stucke et al. (2024)], [Upward Lightning at Wind Turbines: Risk Assessment From Larger-Scale Meteorology], [_JGR: Atmospheres_ \ `10.1029/2023JD039505`],
    [[9]], [#pill(c-teal, size: 7pt)[B · Q1]], [da Silva (2024)], [Modeling the Inception and Stepped Propagation of Upward Positive Lightning Leaders], [_JGR: Atmospheres_ \ `10.1029/2024JD041596`],
    [[10]], [#pill(c-teal, size: 7pt)[B · Q1]], [Oregel-Chaumont et al. (2025)], [Underlying Physical Mechanisms in Upward Positive Flashes], [_JGR: Atmospheres_ \ `10.1029/2024JD042754`],
    [[11]], [#pill(c-teal, size: 7pt)[B · Q1]], [Li et al. (2024)], [First Altitude-Triggered Lightning Experiment Associated With an Elevated Wind Turbine Blade on the Ground], [_Geophys. Res. Lett._ \ `10.1029/2024GL109400`],
    [[12]], [#pill(hcmue-blue, size: 7pt)[B/C · Q1]], [Matsui et al. (2023)], [Influence of the $minus 10 degree"C"$ isotherm altitudes on winter lightning incidence at wind turbines], [_Atmospheric Research_ \ `10.1016/j.atmosres.2023.107071`],
    [[13]], [#pill(c-teal, size: 7pt)[B · Q1]], [Zhang et al. (2024)], [Using the space-time evolution spectrum to investigate the transmission characteristics of lightning return stroke current], [_Atmospheric Research_ \ `10.1016/j.atmosres.2024.107648`],
    [[14]], [#pill(c-purple, size: 7pt)[C · Q1]], [Wu et al. (2024)], [Scaled experiment and observation of the lightning discharge process of rotating wind turbines], [_Electr. Power Syst. Res._ \ `10.1016/j.epsr.2024.110339`],
    [[15]], [#pill(c-purple, size: 7pt)[C · Q1]], [Zhao et al. (2023)], [Lightning damage on GFRP materials of wind turbines under positive first return stroke], [_Electr. Power Syst. Res._ \ `10.1016/j.epsr.2022.108978`],
    [[16]], [#pill(c-purple, size: 7pt)[C · Q1]], [Vukovic et al. (2026)], [Electromagnetic transients and failed upward leaders observed during lightning activity in an onshore wind farm], [_Electr. Power Syst. Res._ \ `10.1016/j.epsr.2025.112216`],
    [[17]], [#pill(c-purple, size: 7pt)[C · Q1]], [Miloš, Milardić & Tokić (2026)], [Detailed EMTP wind turbine model for simulation transient phenomena during lightning strikes], [_Electr. Power Syst. Res._ \ `10.1016/j.epsr.2025.112323`],
    [[18]], [#pill(c-purple, size: 7pt)[C · Q1]], [Vukovic, Montanyà & Filipovic-Grcic (2026)], [Lightning flash observations on a wind turbine in Croatia: Insights from current measurements, high-speed camera, LLS and lightning imager data], [_Electr. Power Syst. Res._ \ `10.1016/j.epsr.2025.112315`],
    [[19]], [#pill(hcmue-blue, size: 7pt)[B/C · Q1]], [Cai et al. (2022)], [Differences between triggered lightning striking to ground and distribution line inferred from measured currents and electromagnetic fields], [_High Voltage_ \ `10.1049/hve2.12187`],
    [[20]], [#pill(c-teal, size: 7pt)[B · Q1]], [Cai et al. (2024)], [Observation of an upward lightning flash with 21 upward positive leaders initiated from different wind turbines in wind farm], [_High Voltage_ \ `10.1049/hve2.12342`],
    [[21]], [#pill(hcmue-blue, size: 7pt)[B/C · Q1]], [Cai et al. (2021)], [Rocket-Triggered-Lightning Strikes to 10 kV Power Distribution Lines and Associated Measured Parameters of Lightning Current], [_IEEE Trans. EMC_ \ `10.1109/TEMC.2021.3112713`],
    [[22]], [#pill(hcmue-red, size: 7pt)[A · Mạch]], [Uddin et al. (2022)], [Theoretical evaluation of dielectric materials for lightning energy harvesting system], [_Clean Energy_, 6(6), 869–878 \ `10.1093/ce/zkac064`],
    [[23]], [#pill(hcmue-red, size: 7pt)[A · Mạch]], [Jana, Biswas & Sain (2022)], [Mathematical modeling of impulse island controller to safely store the energy from high-voltage lightning impulse], [_Energy Storage_, 4(4), e325 \ `10.1002/est2.325`],
    [[24]], [#pill(c-green, size: 7pt)[D · Dữ liệu]], [Cecil, Buechler & Blakeslee (2014)], [Gridded lightning climatology from TRMM-LIS and OTD: Dataset description (NASA GHRC)], [_Atmos. Res._, 135–136, 404–414 \ `10.1016/j.atmosres.2012.06.028`],
    [[25]], [#pill(c-green, size: 7pt)[D · QCVN]], [Bộ Xây dựng (2022)], [QCVN 02:2022/BXD – Quy chuẩn kỹ thuật quốc gia về Số liệu điều kiện tự nhiên dùng trong xây dựng (Bản đồ & bảng mật độ sét Viện Vật lý Địa cầu)], [Hà Nội: Bộ Xây dựng],
    [[26]], [#pill(c-green, size: 7pt)[D · Chuẩn]], [IEC (2010) / Bộ KH&CN (2012)], [IEC 62305-1 & IEC 62305-2: Protection against lightning (tương đương TCVN 9385:2012 – Chống sét cho công trình xây dựng)], [Geneva: IEC],
    [[27]], [#pill(c-green, size: 7pt)[D · Độ nhạy]], [Saltelli et al. (2010)], [Variance based sensitivity analysis of model output. Design and estimator for the total sensitivity index], [_Comput. Phys. Commun._, 181(2) \ `10.1016/j.cpc.2009.09.018`],
    [[28]], [#pill(c-green, size: 7pt)[D · Giáo dục]], [Bộ Giáo dục và Đào tạo (2018)], [Chương trình giáo dục phổ thông môn Vật lí (Ban hành kèm Thông tư số 32/2018/TT-BGDĐT ngày 26/12/2018)], [Hà Nội: Bộ GD&ĐT],
  )
]

// =====================================================================
// MỤC 11. TÍNH CẤP THIẾT CỦA ĐỀ TÀI
// =====================================================================
#muc-lon("11", "Tính cấp thiết của đề tài")

Đề tài xuất phát từ ba yêu cầu thực tiễn và học thuật cấp thiết sau đây:

*Thứ nhất, nhu cầu giải mã định lượng một ngộ nhận phổ biến về năng lượng tái tạo phi truyền thống.* Trong truyền thông đại chúng cũng như ở không ít sinh viên kỹ thuật – tự nhiên, câu hỏi _“tại sao con người không tích trữ điện từ sét?”_ thường được trả lời cảm tính theo hai thái cực: hoặc lạc quan quá mức vì thấy công suất đỉnh hàng chục gigawatt, hoặc bác bỏ chung chung mà thiếu con số cụ thể. Việc giải hệ phương trình mạch quá độ để chỉ ra chính xác *bao nhiêu phần trăm năng lượng mất ở dây dẫn/tiếp địa, bao nhiêu phần trăm bị kẹp xả tại van bảo vệ và bao nhiêu joule thực sự nạp được vào tụ lưu trữ* cung cấp câu trả lời khoa học thuyết phục, minh bạch bằng con số.

*Thứ hai, sự thiếu vắng nghiên cứu đánh giá tiềm năng theo điều kiện dông sét đặc thù của Việt Nam.* Việt Nam có mật độ sét cao ($N_g$ tới $15$–$25 thin "lần/km"^2"/năm"$ tại Nam Bộ và Tây Nguyên [25]), nhiều công trình tháp viễn thông và trụ điện gió ven biển/cao nguyên thường xuyên chịu sét đánh trực tiếp hoặc sét hướng lên [8, 20]. Đặt bài toán thu hồi năng lượng xung sét vào đúng phân bố mật độ sét Việt Nam giúp kiểm chứng liệu có tồn tại kịch bản ứng dụng ngách nào (ví dụ cấp nguồn phụ trợ công suất nhỏ cho cảm biến quan trắc sét tại chỗ trên tháp cao) đạt ngưỡng khả thi kỹ thuật hay không.

*Thứ ba, giá trị trực tiếp đối với đào tạo Sư phạm Vật lí và giáo dục STEM tại Trường ĐHSP TP.HCM.* Trong dạy học Vật lí phổ thông (chủ đề *Năng lượng điện – Công suất điện – Tụ điện*, Vật lí 11 [28]) và Điện từ học đại cương, học sinh và sinh viên rất hay đồng nhất *công suất tức thời cực đại* $P_"max"$ với *điện năng tiêu thụ/tích trữ* $E = integral p(t) dif t$. Một mô phỏng tương tác trực quan cho phép người học tự kéo thanh trượt thay đổi độ rộng xung $mu"s"$ và điện áp kẹp sẽ biến một bài toán nghiên cứu quá độ điện từ thành học liệu STEM sống động, an toàn tuyệt đối.

#hop-nhan(mau: hcmue-red, tieu-de: "Trọng tâm đặt vấn đề khoa học của đề tài:")[
  #grid(
    columns: (0.92fr, auto, 1.43fr),
    column-gutter: 6pt,
    align: horizon,
    box(width: 100%, fill: white, stroke: 0.6pt + luma(180), radius: 3pt, inset: (x: 7pt, y: 5pt))[
      #align(center)[_Câu hỏi cảm tính thường gặp:_ \ “Một tia sét chứa bao nhiêu điện năng?”]
    ],
    text(size: 13pt, weight: "bold", fill: hcmue-red, sym.arrow.r),
    box(width: 100%, fill: white, stroke: 0.9pt + hcmue-blue, radius: 3pt, inset: (x: 8pt, y: 5pt))[
      #set par(justify: false, leading: 0.45em)
      *Bài toán định lượng kiểm chứng được của đề tài:* \
      “Qua toàn bộ giới hạn trở kháng, kẹp áp bảo vệ, công suất nạp và tần suất sét tại Việt Nam, bao nhiêu năng lượng thực sự nạp được vào bộ lưu trữ ($"J"$, $"kWh/năm"$), với phân bố xác suất nào?”
    ],
  )
]

// =====================================================================
// MỤC 12. MỤC TIÊU ĐỀ TÀI
// =====================================================================
#muc-lon("12", "Mục tiêu đề tài")

#muc-con("12.1.", "Mục tiêu tổng quát")

Xây dựng và kiểm chứng mô hình toán – mạch điện tương đương nhằm định lượng phần năng lượng hữu ích thực sự thu hồi được từ xung sét qua chuỗi *dẫn sét – bảo vệ quá áp – ghép/chuyển đổi – lưu trữ*, đánh giá độ nhạy tham số, phân bố điện năng thu hồi theo năm trong điều kiện mật độ sét Việt Nam, từ đó xác định ngưỡng khả thi kỹ thuật – kinh tế và chuyển hóa mô hình thành học liệu tương tác STEM Vật lí.

#muc-con("12.2.", "Mục tiêu cụ thể")

+ *Mục tiêu 1 (Dữ liệu & Mô hình mạch):* Chuẩn hóa bộ tham số dạng sóng dòng sét (theo chuẩn *IEC 62305-1* và dữ liệu thực đo Q1) cùng dữ liệu mật độ sét Việt Nam (*QCVN 02:2022/BXD*, *NASA LIS/OTD*); thiết lập hệ phương trình vi phân mạch tương đương 5 khâu trên Python và kiểm chứng chéo với phần mềm LTspice (sai số đối chiếu chuẩn $<=  10%$).
+ *Mục tiêu 2 (Cân bằng năng lượng & Độ nhạy):* Tính toán tường minh phân bố năng lượng tại từng nút (tổn hao dây dẫn/tiếp địa, năng lượng xả qua van bảo vệ, năng lượng nạp vào tụ lưu trữ) và xếp hạng mức độ chi phối của các biến vật lí – thiết kế bằng phân tích độ nhạy cục bộ (OAT) và toàn cục (PRCC, chỉ số Sobol).
+ *Mục tiêu 3 (Tiềm năng năm & Khả thi tại Việt Nam):* Thực hiện mô phỏng Monte Carlo ($10.000$ năm giả định) kết hợp biến thiên tham số xung sét với tần suất sét đánh công trình theo chiều cao tháp thu tại 03 vùng dông sét đại diện của Việt Nam; xác định các phân vị $P_5, P_50, P_95$ của sản lượng điện năng năm và chỉ rõ nút thắt khả thi.
+ *Mục tiêu 4 (Ứng dụng Sư phạm Vật lí – STEM):* Thiết kế, thẩm định chuyên gia và thử nghiệm bước đầu 01 bộ học liệu mô phỏng tương tác STEM (thời lượng 45 phút) giúp người học phân biệt bản chất giữa công suất đỉnh tức thời ($"GW"$), năng lượng tích phân ($"J", "kWh"$) và hiệu suất truyền tải chuỗi.

// =====================================================================
// MỤC 13. CÁCH TIẾP CẬN, PHẠM VI, NHIỆM VỤ VÀ PHƯƠNG PHÁP NGHIÊN CỨU
// =====================================================================
#muc-lon("13", "Cách tiếp cận, phạm vi nghiên cứu, nhiệm vụ nghiên cứu, phương pháp nghiên cứu")

#muc-con("13.1.", "Cách tiếp cận và thiết kế nghiên cứu")

Đề tài áp dụng *cách tiếp cận mô hình hóa vật lí định lượng có kiểm chứng chéo* (_cross-validated physical & circuit modeling_) làm trục chính (chiếm 80% khối lượng nghiên cứu), kết hợp *nghiên cứu thiết kế & đánh giá học liệu STEM* ở giai đoạn chuyển hóa ứng dụng (chiếm 20% khối lượng).

Về mặt tổ chức, thiết kế nghiên cứu gồm *4 giai đoạn nối tiếp với 9 bước tường minh* (Hình 2): đi từ chuẩn hóa dữ liệu đầu vào $arrow.r$ giải hệ phương trình vi phân mạch tương đương và khóa mô hình sau khi vượt qua kiểm chứng _benchmark_ $arrow.r$ thực hiện ba nhánh thực nghiệm số (cân bằng năng lượng kịch bản, độ nhạy toàn cục PRCC/Sobol, mô phỏng ngẫu nhiên Monte Carlo theo năm cho bối cảnh Việt Nam) $arrow.r$ tổng hợp ngưỡng khả thi và đóng gói thành mô-đun học liệu tương tác STEM. Hai đơn vị phân tích kỹ thuật được tách bạch rõ: (i) *cấp độ sự kiện đơn lẻ* (01 lần sét đánh với cấu trúc xung xác định) và (ii) *cấp độ chu kì năm* (tổng hợp ngẫu nhiên các sự kiện sét đánh vào công trình trong 01 năm).

#muc-con("13.2.", "Hệ thống câu hỏi nghiên cứu")

- *RQ1 (Cân bằng năng lượng sự kiện đơn):* Khi một xung sét tiêu chuẩn đánh vào hệ thu nhận, tổng năng lượng đầu vào tại chân kênh sét phân bố như thế nào giữa tổn hao dây dẫn/tiếp địa, phần năng lượng bị van bảo vệ kẹp xả xuống đất và phần năng lượng hữu ích thực sự tích trữ được trong tụ lưu trữ ($E_"stored"$)?
- *RQ2 (Yếu tố chi phối hiệu suất):* Trong các tham số nguồn sét ($I_0, tau_1, tau_2, Q, i_"cc"$) và các tham số thiết kế mạch ($R_"gnd", V_"clamp", P_"max", C_"store"$), những biến nào chi phối mạnh nhất đến năng lượng hữu ích $E_"stored"$ và ứng suất điện – nhiệt trên linh kiện?
- *RQ3 (Sản lượng năm tại Việt Nam):* Khi ghép biến thiên ngẫu nhiên của tham số sét với mật độ sét thực tế tại các vùng đại diện của Việt Nam (*QCVN 02:2022/BXD*) và chiều cao công trình thu $h$, phân bố xác suất (các phân vị $P_5, P_50, P_95$) của điện năng hữu ích thu được trong một năm bằng bao nhiêu $"MJ"$ hay $"kWh"$?
- *RQ4 (Ngưỡng khả thi & Kịch bản ngách):* Đâu là nút thắt vật lí – kỹ thuật lớn nhất ngăn cản thu sét quy mô lưới điện, và hệ thống cần thỏa mãn điều kiện ngưỡng nào để khả thi cho các ứng dụng ngách công suất nhỏ (như tự cấp nguồn cho trạm cảm biến đo sét trên tháp cao)?
- *RQ5 (Hiệu quả học liệu STEM):* Bộ học liệu tương tác STEM xây dựng từ mô hình số của đề tài đạt mức độ phù hợp nội dung (chỉ số CVI) như thế nào và giúp người học cải thiện nhận thức phân biệt giữa _công suất đỉnh_, _năng lượng tích phân_ và _hiệu suất chuỗi_ ra sao qua bài đo trước – sau?

// --------------------- SƠ ĐỒ 2 (TRỌNG TÂM): THIẾT KẾ NGHIÊN CỨU 9 BƯỚC ---------------------
#figure(
  kind: image,
  supplement: [Hình],
  block(
    width: 100%,
    breakable: false,
    fill: rgb("#f8fafc"),
    stroke: 0.9pt + hcmue-blue,
    radius: 5pt,
    inset: (x: 8.5pt, y: 7.5pt),
  )[
    #set text(font: font-sans, size: 8.1pt)
    #set par(justify: false, leading: 0.41em)

    #block(width: 100%, fill: hcmue-blue, radius: 3.5pt, inset: (x: 9pt, y: 4.5pt))[
      #grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(fill: white, weight: "bold", size: 9pt)[SƠ ĐỒ TỔNG THỂ THIẾT KẾ NGHIÊN CỨU 4 GIAI ĐOẠN – 9 BƯỚC],
        badge(hcmue-red, size: 7.4pt)[Python (SciPy/SALib) + LTspice],
      )
    ]
    #v(4.5pt)

    // GĐ I
    #grid(
      columns: (auto, 1fr, auto, 1.08fr),
      column-gutter: 5pt,
      align: horizon,
      badge(hcmue-blue, size: 7.5pt)[GĐ I \ ĐẦU VÀO],
      sbox(stroke-c: hcmue-blue, fill-c: white, inset: 4.8pt)[
        #text(weight: "bold", fill: hcmue-blue)[Bước 1 · Tổng hợp & Chuẩn hóa nguồn dữ liệu] \
        - Dạng sóng & tham số thực đo: *IEC 62305-1* [26] + 21 bài Q1 [1–21]. \
        - Mật độ sét Việt Nam $N_g$: *QCVN 02:2022/BXD* [25] & *NASA LIS/OTD* [24].
      ],
      r-arrow(c: hcmue-blue),
      sbox(stroke-c: hcmue-blue, fill-c: white, inset: 4.8pt)[
        #text(weight: "bold", fill: hcmue-blue)[Bước 2 · Thiết lập phân bố tham số & kịch bản] \
        - Đồng bộ hệ SI; xác lập phân bố Lognormal cho $I_0, Q, tau_1, tau_2$ và phân bố Poisson cho số lần sét đánh công trình $N_d (N_g, h)$.
      ],
    )

    #d-arrow(label: "Đưa bộ tham số chuẩn hóa vào hệ phương trình vi phân mạch quá độ", c: c-teal)

    // GĐ II
    #grid(
      columns: (auto, 1.05fr, auto, 1.05fr),
      column-gutter: 5pt,
      align: horizon,
      badge(c-teal, size: 7.5pt)[GĐ II \ MÔ HÌNH],
      sbox(stroke-c: c-teal, fill-c: rgb("#f0fdfa"), inset: 4.8pt)[
        #text(weight: "bold", fill: c-teal.darken(15%))[Bước 3 · Giải số mạch tương đương 5 khâu] \
        - Lập hệ ODE Kirchhoff cho chuỗi: Nguồn Heidler $i_s (t)$ $arrow.r$ Dây dẫn/Tiếp địa $arrow.r$ Van kẹp áp MOV $arrow.r$ Mạch ghép hạn công suất $arrow.r$ Tụ $C_"store"$. \
        - Giải bằng bộ giải cứng `SciPy Radau/BDF` (đa thang thời gian $"ns"$–$"ms"$).
      ],
      align(center + horizon)[
        #text(size: 10pt, weight: "bold", fill: c-teal)[$arrow.r$] \
        #text(size: 6.8pt, fill: hcmue-red)[Hiệu chỉnh \ bước lưới $Delta  t$] \
        #text(size: 10pt, weight: "bold", fill: hcmue-red)[$arrow.l$]
      ],
      sbox(stroke-c: c-teal, fill-c: white, inset: 4.8pt)[
        #text(weight: "bold", fill: c-teal.darken(15%))[Bước 4 · Kiểm chứng chéo (Benchmark $<=  10%$)] \
        - Kiểm tra bảo toàn năng lượng tuyệt đối: $|Delta E| \/ E_"in" < 10^(-4)$. \
        - Đối chiếu chéo kết quả Python với *LTspice* trên 03 kịch bản mạch và đối chiếu dạng sóng với công bố [6, 22, 23] (yêu cầu sai khác $<=  10%$).
      ],
    )

    #d-arrow(label: "Khóa cấu trúc mô hình đã kiểm chứng để chạy thực nghiệm số quy mô lớn", c: c-amber)

    // GĐ III
    #block(width: 100%, fill: rgb("#fffbeb"), stroke: 0.75pt + c-amber.lighten(20%), radius: 4pt, inset: 5pt)[
      #grid(
        columns: (auto, 1fr),
        column-gutter: 6pt,
        align: horizon,
        badge(c-amber, size: 7.5pt)[GĐ III · THỰC NGHIỆM SỐ],
        text(size: 7.7pt, fill: c-amber.darken(20%))[*Ba nhánh phân tích định lượng trả lời trực tiếp các câu hỏi nghiên cứu kỹ thuật (RQ1 – RQ3):*],
      )
      #v(3.5pt)
      #grid(
        columns: (1fr, 1fr, 1.08fr),
        column-gutter: 5pt,
        sbox(stroke-c: c-amber, fill-c: white, inset: 4.5pt)[
          #text(weight: "bold", fill: c-amber.darken(15%))[Bước 5 · Giải phẫu cán cân năng lượng] \
          Lượng hóa tỷ phần $E_"line+gnd"$, $E_"clamp"$, $E_"conv,loss"$ và $E_"stored"$ trên xung dương $10\/350 thin mu"s"$, xung âm $0,25\/100 thin mu"s"$ & dòng duy trì. \
          #v(1.5pt) #pill(hcmue-blue, size: 6.9pt)[Trả lời RQ1 · Kiểm định H1]
        ],
        sbox(stroke-c: c-amber, fill-c: white, inset: 4.5pt)[
          #text(weight: "bold", fill: c-amber.darken(15%))[Bước 6 · Độ nhạy cục bộ & toàn cục] \
          Quét OAT (biểu đồ Tornado) $arrow.r$ Tính *PRCC* và *chỉ số Sobol ($S_i, S_(T i)$)* qua `SALib` để xếp hạng biến quyết định. \
          #v(1.5pt) #pill(c-teal, size: 6.9pt)[Trả lời RQ2 · Kiểm định H2]
        ],
        sbox(stroke-c: c-amber, fill-c: white, inset: 4.5pt)[
          #text(weight: "bold", fill: c-amber.darken(15%))[Bước 7 · Monte Carlo 10.000 năm tại VN] \
          Mô phỏng quá trình Poisson hợp thành cho 03 vùng (Nam Bộ, Bắc Bộ, Trung Bộ) $times $ chiều cao tháp $h$; xuất $P_5, P_50, P_95$. \
          #v(1.5pt) #pill(c-purple, size: 6.9pt)[Trả lời RQ3 · Kiểm định H3]
        ],
      )
    ]

    #d-arrow(label: "Tổng hợp bằng chứng định lượng để kết luận khả thi & chuyển hóa thành học liệu", c: c-green)

    // GĐ IV
    #grid(
      columns: (auto, 1.03fr, 1.07fr),
      column-gutter: 5pt,
      align: horizon,
      badge(c-green, size: 7.5pt)[GĐ IV \ ỨNG DỤNG],
      sbox(stroke-c: c-green, fill-c: rgb("#f0fdf4"), inset: 4.8pt)[
        #text(weight: "bold", fill: c-green.darken(15%))[Bước 8 · Phân tích ngưỡng khả thi & kịch bản ngách] \
        - Đối chiếu sản lượng kWh/năm và ứng suất linh kiện với chi phí thiết bị cao áp; xác định điều kiện khả thi cho trạm cảm biến tự nuôi trên tháp cao. \
        #pill(c-green, size: 6.9pt)[Trả lời RQ4 · Kiểm định H4]
      ],
      sbox(stroke-c: c-purple, fill-c: rgb("#f5f3ff"), inset: 4.8pt)[
        #text(weight: "bold", fill: c-purple.darken(15%))[Bước 9 · Học liệu tương tác STEM & Đánh giá CVI / Pre–Post] \
        - Đóng gói giao diện mô phỏng tương tác + Phiếu học tập 45 phút. \
        - Thẩm định chuyên gia (03 GV, tính CVI) & khảo sát thử nghiệm 01 nhóm đo trước–sau ($O_1 arrow.r X arrow.r O_2$). #pill(c-purple, size: 6.9pt)[Trả lời RQ5 · H5]
      ],
    )
  ],
  caption: [Sơ đồ thiết kế nghiên cứu 4 giai đoạn – 9 bước và liên kết trực tiếp với hệ thống câu hỏi – giả thuyết nghiên cứu.],
)

#muc-con("13.3.", "Giả thuyết khoa học")

- *H1 (gắn với RQ1):* Do thời gian xung cực ngắn ($mu"s"$) và yêu cầu kẹp áp bảo vệ phần cứng, phần lớn năng lượng tại chân kênh sét bị tiêu tán trên tiếp địa và xả qua van bảo vệ; năng lượng hữu ích tích trữ được $E_"stored"$ chỉ chiếm một tỷ lệ rất nhỏ (dự kiến cỡ vài phần trăm trở xuống) so với năng lượng đầu vào mạch.
- *H2 (gắn với RQ2):* Đối với năng lượng nạp hữu ích $E_"stored"$, *điện tích chuyển tổng cộng* (đặc biệt khi có dòng duy trì kéo dài hàng trăm mili-giây), *ngưỡng điện áp kẹp* $V_"clamp"$ và *giới hạn công suất nạp* $P_"max"$ có ảnh hưởng quyết định hơn so với biên độ dòng đỉnh $I_0$ đơn thuần.
- *H3 (gắn với RQ3):* Sản lượng điện năng thu hồi theo năm tại Việt Nam có phân bố lệch phải rất mạnh và biến thiên lớn theo chiều cao công trình thu $h$ cùng mật độ sét vùng $N_g$; vì vậy giá trị trung vị ($P_50$) thấp hơn đáng kể so với trung bình cộng đơn thuần.
- *H4 (gắn với RQ4):* Với tần suất sét đánh trực tiếp thực tế và giới hạn linh kiện hiện nay, thu hồi năng lượng sét không khả thi để phát điện thương mại nối lưới, nhưng có thể đạt ngưỡng cung cấp năng lượng bổ trợ (cỡ kilojoule đến megajoule/sự kiện) cho các thiết bị đo lường – cảnh báo sét tự hành đặt ngay trên tháp cao ở vùng tâm dông. _(Giả thuyết này được kiểm định khách quan bằng số liệu mô phỏng, không áp đặt kết luận trước)._
- *H5 (gắn với RQ5):* Học liệu mô phỏng tương tác STEM đạt chỉ số giá trị nội dung chuyên gia $"S-CVI/Ave" >=  0,85$ và giúp người học tăng điểm kiểm tra nhận thức khái niệm phân biệt công suất đỉnh – năng lượng tích phân có ý nghĩa thống kê sau hoạt động ($p < 0,05$).

#muc-con("13.4.", "Khách thể, đối tượng và phạm vi nghiên cứu")

- *Đối tượng nghiên cứu:* Quá trình truyền – biến đổi – tích trữ năng lượng xung sét trên mô hình mạch điện tương đương và mô hình xác suất sản lượng điện năng theo năm; cấu trúc sư phạm của học liệu mô phỏng STEM dẫn xuất từ mô hình.
- *Khách thể nghiên cứu:* Hệ thống mạch thu hồi năng lượng xung sét giả định đặt tại bối cảnh khí hậu dông sét Việt Nam (hợp phần kỹ thuật); và quá trình dạy học chủ đề Năng lượng điện – Tụ điện thông qua mô phỏng tương tác (hợp phần sư phạm ứng dụng).
- *Phạm vi nội dung và không gian:* Xét sét đánh trực tiếp vào công trình thu độc lập có chiều cao $h in  [20, 100]" m"$ tại 03 vùng mật độ sét đặc trưng của Việt Nam: vùng cao (Đông Nam Bộ / Tây Nguyên, $N_g = 15$–$25$), vùng trung bình (Đồng bằng Bắc Bộ, $N_g = 8$–$14$) và vùng thấp – trung bình (Duyên hải Trung Bộ, $N_g = 4$–$8 thin "lần/km"^2"/năm"$) [25].

#hop-nhan(mau: hcmue-red, tieu-de: "Nguyên tắc giới hạn an toàn bắt buộc của đề tài:")[
  Đề tài thực hiện *100% bằng mô phỏng toán học – mạch điện trên máy tính và khai thác dữ liệu khí tượng công khai*. Sinh viên *tuyệt đối không* chế tạo mạch cao áp thực, không thu sét tự nhiên, không thả drone/khí cầu trong dông và không can thiệp vào hệ thống chống sét của bất kỳ tòa nhà nào.
]

#muc-con("13.5.", "Nhiệm vụ nghiên cứu")

+ *NV1:* Hệ thống hóa cơ sở vật lí của phóng điện sét, chuẩn hóa bộ tham số dạng sóng *IEC 62305-1* [26], dữ liệu thực đo từ 21 công trình Q1 [1–21] và dữ liệu mật độ sét Việt Nam (*QCVN 02:2022/BXD* [25], *NASA LIS/OTD* [24]).
+ *NV2:* Xây dựng mô hình toán và sơ đồ mạch tương đương 5 khâu; lập trình bộ giải vi phân trên Python và kiểm chứng chéo với phần mềm mô phỏng mạch LTspice.
+ *NV3:* Phân tích cán cân năng lượng theo từng loại xung sét và thực hiện phân tích độ nhạy cục bộ (OAT) – toàn cục (PRCC, chỉ số Sobol) để xếp hạng các biến chi phối.
+ *NV4:* Lập trình mô phỏng Monte Carlo ($10.000$ năm giả định) ước tính phân bố sản lượng điện năng năm ($P_5, P_50, P_95$) tại 03 vùng đại diện của Việt Nam và đánh giá ngưỡng khả thi kỹ thuật – kinh tế.
+ *NV5:* Thiết kế mô-đun học liệu tương tác STEM (kèm phiếu học tập 45 phút và bộ 12 câu hỏi khái niệm); tổ chức xin ý kiến thẩm định của 03 giảng viên/giáo viên Vật lí và khảo sát thử nghiệm nhỏ 01 nhóm đo trước – đo sau ($n approx  25$–$35$ sinh viên Sư phạm Vật lí).
+ *NV6:* Viết báo cáo tổng kết đề tài, đóng gói công khai mã nguồn mở tái lập được, bộ dữ liệu truy vết và thiết kế poster/slide báo cáo nghiệm thu.

#muc-con("13.6.", "Hệ thống biến số và bảng dải tham số mô phỏng cụ thể")

Để loại bỏ hoàn toàn sự mơ hồ khi lập trình và kiểm chứng, toàn bộ các biến đầu vào, biến thiết kế mạch, biến phụ thuộc và dải giá trị quét trong mô phỏng được xác lập cụ thể tại Bảng 1.

#block(width: 100%)[
  #set text(size: 9.3pt)
  #set par(justify: false, leading: 0.44em)
  #table(
    columns: (56pt, 1.32fr, 1.02fr, 66pt, 64pt),
    inset: (x: 4.5pt, y: 4pt),
    stroke: 0.45pt + luma(170),
    align: (center + horizon, left + horizon, center + horizon, center + horizon, center + horizon),
    fill: (x, y) => if y == 0 { hcmue-blue } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      text(fill: white, weight: "bold")[Kí hiệu],
      text(fill: white, weight: "bold")[Tên đại lượng & vai trò trong mô hình],
      text(fill: white, weight: "bold")[Giá trị chuẩn / Dải quét],
      text(fill: white, weight: "bold")[Đơn vị],
      text(fill: white, weight: "bold")[Nguồn],
    ),
    [$I_0$], [*Biến đầu vào:* Biên độ dòng sét đỉnh (xung chính)], [$30$ (quét: $10$ – $200$)], [$"kA"$], [[4–6, 21, 26]],
    [$T_1 \/ T_2$], [*Biến đầu vào:* Thời gian sườn trước / sườn nửa đỉnh chuẩn], [$10\/350$ và $0,25\/100$], [$mu"s"$], [[26]],
    [$I_"cc", T_"cc"$], [*Biến đầu vào:* Biên độ & thời gian dòng duy trì], [$100$–$400" A"$; $50$–$500" ms"$], [$"A", "ms"$], [[6, 26]],
    [$N_g$], [*Biến khí hậu VN:* Mật độ sét đánh xuống đất trung bình năm], [$4$ – $25$ (3 vùng VN)], [$"lần/km"^2"/năm"$], [[24, 25]],
    [$h$], [*Biến công trình:* Chiều cao hiệu dụng cột / tháp thu sét], [$30$ (quét: $20$ – $100$)], [$"m"$], [[8, 20, 26]],
    [$Z_"ch"$], [*Tham số kênh sét:* Trở kháng sóng tương đương kênh sét], [$400$ – $1.500$], [$Omega$], [[13, 17, 26]],
    [$R_d, L_d$], [*Biến thiết kế:* Điện trở & điện cảm dây dẫn xuống], [$0,05$–$0,5 thin Omega$; $10$–$60 thin mu"H"$], [$Omega, mu"H"$], [[17, 26]],
    [$R_"gnd"$], [*Biến thiết kế:* Điện trở tiếp địa xung kích tại chân cột], [$5$ (quét: $1$ – $20$)], [$Omega$], [[17, 21, 26]],
    [$V_"clamp"$], [*Biến thiết kế:* Điện áp kẹp ngưỡng của khối bảo vệ MOV], [$10$ – $100$], [$"kV"$], [[22, 23]],
    [$P_"max", eta_"conv"$], [*Biến thiết kế:* Giới hạn công suất nạp tức thời & hiệu suất đổi], [$0,5$–$50" MW"$; $60$–$90%$], [$"MW", %$], [[22, 23] _(kịch bản)_],
    [$C_"store"$], [*Biến thiết kế:* Điện dung quy đổi của khối tụ / siêu tụ lưu trữ], [$10^(-4)$ – $10$], [$"F"$], [[1, 22, 23]],
    [$E_"stored", eta_"chain"$], [*Biến phụ thuộc chính:* Năng lượng nạp hữu ích & hiệu suất chuỗi], [Đầu ra tính từ tích phân ODE], [$"J", "kWh", %$], [Mô phỏng],
    [$E_"year"$], [*Biến phụ thuộc năm:* Sản lượng điện năng hữu ích/năm ($P_5, P_50, P_95$)], [Đầu ra Monte Carlo $10.000$ năm], [$"MJ/năm"$, \ $"kWh/năm"$], [Mô phỏng],
  )
]
#align(center, text(size: 9.3pt, style: "italic", fill: c-slate)[Bảng 1. Hệ thống biến số, dải tham số vật lí – thiết kế và nguồn truy vết sử dụng trong mô hình.])

#muc-con("13.7.", "Nguồn dữ liệu và quy tắc minh bạch hóa giả định")

- *Dữ liệu thực nghiệm & quy chuẩn:* Tham số dạng sóng và phân bố xác suất biên độ dòng sét lấy từ Phụ lục tiêu chuẩn *IEC 62305-1* [26] cùng số liệu đo dòng sét thực tế trong các bài Q1 [4–8, 19, 21]. Dữ liệu mật độ sét Việt Nam $N_g$ lấy từ bảng tra cấp tỉnh/huyện trong *QCVN 02:2022/BXD* (nguồn Viện Vật lý Địa cầu) [25], đối chiếu không gian với tập dữ liệu lưới vệ tinh công khai *NASA TRMM-LIS/OTD* ($0,5 degree times  0,5 degree$) [24].
- *Quy tắc gắn nhãn giả định:* Các thông số thuộc về cấu hình phần cứng giả định chưa có chuẩn thương mại (như giới hạn công suất bộ chuyển đổi $P_"max"$ hoặc chi phí đơn vị lưu trữ cao áp) được gắn nhãn tường minh là *“tham số kịch bản thiết kế”* và bắt buộc đi kèm quét độ nhạy rộng, tuyệt đối không trộn lẫn với dữ liệu đo vật lí.

#muc-con("13.8.", "Mô hình toán – vật lí và phương trình mạch tương đương")

Để quá trình tính toán hoàn toàn tường minh, mô hình số của đề tài được xác lập bởi 03 cụm phương trình cốt lõi tương ứng với sơ đồ mạch tương đương tại Hình 3:

*(1) Mô hình nguồn dòng xung sét Heidler kết hợp dòng duy trì (theo chuẩn IEC 62305-1 [26]):*
Dòng điện sét tổng cộng $i_s (t)$ tại gốc kênh sét là chồng chất của xung dòng chính dạng hàm Heidler (khả vi trơn tại $t=0$, không gây nhiễu số đạo hàm $dif i \/ dif t$) và thành phần dòng duy trì $i_"cc" (t)$:
$ i_s (t) = I_0 / eta_H dot ((t \/ tau_1)^n) / (1 + (t \/ tau_1)^n) dot exp(- t / tau_2) + i_"cc" (t), quad eta_H = exp[- (tau_1 / tau_2) (n tau_2 / tau_1)^(1\/n)] $
trong đó $I_0$ là dòng đỉnh, $tau_1$ và $tau_2$ là hằng số thời gian sườn trước và sườn sau (ví dụ với xung dương chuẩn $10\/350 thin mu"s"$: $n=10, tau_1 approx  19 thin mu"s", tau_2 approx  485 thin mu"s", eta_H approx  0,93$ [26]), còn $i_"cc" (t)$ mô tả dòng duy trì cỡ trăm ampe kéo dài hàng chục đến hàng trăm mili-giây [6].

*(2) Phương trình mạch tương đương 5 khâu và phương trình cân bằng năng lượng:*
Dòng sét đi qua trở kháng kênh sét $Z_"ch"$, nhánh dây dẫn xuống ($R_d, L_d$) tới nút phân nhánh gồm: tiếp địa bảo vệ ($R_"gnd"$), van chống sét phi tuyến kẹp áp MOV ($i_"MOV" (v) = I_"ref" (v \/ V_"clamp")^alpha$ với hệ số phi tuyến $alpha approx  25$–$50$) và khối ghép – chuyển đổi hạn công suất ($P_"max", eta_"conv"$) nạp vào tụ lưu trữ $C_"store"$. Công suất tức thời tại mỗi phần tử thứ $k$ là $p_k (t) = v_k (t) i_k (t)$. Tích phân trên toàn bộ thời gian sự kiện $[0, T]$ cho phương trình cân bằng năng lượng khép kín:
$ E_"in" = underbrace(integral_0^T i_d^2 R_d dif t + integral_0^T i_"gnd"^2 R_"gnd" dif t, E_"line+gnd" " (tổn hao dẫn & đất)") + underbrace(integral_0^T v_"clamp" (t) i_"MOV" (t) dif t, E_"clamp" " (xả bảo vệ quá áp)") + E_"conv,loss" + underbrace(1/2 C_"store" (V_f^2 - V_0^2), E_"stored" " (năng lượng hữu ích)") $
Hiệu suất thu hồi toàn chuỗi được định nghĩa rõ theo ranh giới chân kênh sét: $eta_"chain" = E_"stored" / E_"in"$ (quy đổi $1" kWh" = 3,6 times  10^6" J"$). Đồng thời tại mỗi nút đều ghi nhận ứng suất đỉnh $V_"peak", I_"peak", P_"peak"$ và tích phân dòng $W/R = integral_0^T i^2(t) dif t$ để kiểm tra điều kiện sống còn của linh kiện.

*(3) Mô hình tần suất sét đánh công trình và sản lượng năm tại Việt Nam (theo IEC 62305-2 [26]):*
Không đồng nhất mật độ sét vùng $N_g$ ($"lần/km"^2"/năm"$) với số lần sét đánh vào mạch thu. Đối với công trình/tháp thu độc lập chiều cao $h$ ($"m"$), diện tích thu tương đương là $A_e = 9pi  h^2$, cho số lần sét đánh trực tiếp kỳ vọng trung bình năm:
$ N_d = N_g dot A_e dot C_d dot 10^(-6) = N_g dot (9 pi h^2) dot C_d dot 10^(-6) quad ("lần/năm") $
với $C_d$ là hệ số vị trí địa hình ($C_d = 1$ trên mặt đất bằng phẳng; $C_d = 2$ trên đỉnh đồi/cột cô lập [26]). Trong năm giả định thứ $j$ ($j = 1, ..., 10.000$), số cú sét đánh trực tiếp được lấy mẫu theo phân bố Poisson $K_j tilde.op  "Poisson"(N_d)$, và điện năng hữu ích cả năm là tổng ngẫu nhiên hợp thành:
$ E_("year", j) = sum_(k=1)^(K_j) E_("stored", (j, k)) $

// --------------------- SƠ ĐỒ 3 (CeTZ): MẠCH TƯƠNG ĐƯƠNG 5 KHÂU & CÂN BẰNG NĂNG LƯỢNG ---------------------
#figure(
  kind: image,
  supplement: [Hình],
  block(
    width: 100%,
    breakable: false,
    fill: white,
    stroke: 0.8pt + hcmue-blue.lighten(30%),
    radius: 4.5pt,
    inset: (x: 6pt, y: 6.5pt),
  )[
    #canvas(length: 1mm, {
      import draw: *

      // Khung ranh giới hệ thống mạch mặt đất
      rect((32, 11.5), (160, 46.5), stroke: (paint: hcmue-blue.lighten(25%), thickness: 0.7pt, dash: "dashed"), fill: rgb("#f8fafc"), radius: 2)
      rect((99, 12.5), (158.5, 16.8), fill: hcmue-light, stroke: 0.4pt + hcmue-blue.lighten(40%), radius: 1)
      content((128.75, 14.65), text(font: font-sans, size: 6.3pt, weight: "bold", fill: hcmue-blue)[RANH GIỚI HỆ MẠCH THU HỒI ($E_"in" = sum E_"loss" + E_"stored"$)])

      // Khối 1: Nguồn dòng Heidler + Z_ch
      rect((0.5, 17.5), (27.5, 43.5), fill: rgb("#fef2f2"), stroke: 0.8pt + hcmue-red, radius: 2)
      content((14.0, 40.3), text(font: font-sans, size: 6.6pt, weight: "bold", fill: hcmue-red)[1. Nguồn & Kênh sét])
      content((14.0, 36.6), text(font: font-sans, size: 6.2pt, fill: c-slate)[$i_s (t) parallel Z_"ch"$])
      line((3, 20), (24, 20), stroke: 0.4pt + c-slate)
      line((3, 20), (3, 33), stroke: 0.4pt + c-slate)
      line((3, 20), (4.3, 32), (6.2, 29.5), (10, 25), (15.5, 22.8), (23.2, 22.2), stroke: 0.95pt + hcmue-red)
      content((15.5, 29.5), text(font: font-sans, size: 6pt, fill: hcmue-red)[$10\/350 thin mu"s" + i_"cc"$])

      // Mũi tên E_in vào Khối 2
      line((27.5, 31.5), (35.5, 31.5), stroke: 0.9pt + hcmue-red, mark: (end: "stealth", fill: hcmue-red, scale: 0.45))
      rect((28.0, 33.2), (34.9, 37.2), fill: white, stroke: none)
      content((31.5, 35.1), text(font: font-sans, size: 6.7pt, weight: "bold", fill: hcmue-red)[$E_"in"$])

      // Khối 2: Kim thu & Dây dẫn xuống (R_d, L_d) + Nhánh R_gnd
      rect((35.5, 24.5), (58.5, 39.5), fill: white, stroke: 0.8pt + hcmue-blue, radius: 1.8)
      content((47, 35.7), text(font: font-sans, size: 6.6pt, weight: "bold", fill: hcmue-blue)[2. Dây dẫn & Đất])
      content((47, 31.7), text(font: font-sans, size: 6.5pt, fill: c-slate)[Dây xuống $R_d, L_d$])
      content((47, 27.7), text(font: font-sans, size: 6.5pt, fill: c-slate)[Tiếp địa $R_"gnd"$])
      line((47, 24.5), (47, 17.5), stroke: 0.7pt + c-slate, mark: (end: "stealth", fill: c-slate, scale: 0.36))
      content((47, 14.6), text(font: font-sans, size: 6.1pt, fill: c-slate)[Tổn hao $E_"line+gnd"$])

      line((58.5, 32), (64, 32), stroke: 0.85pt + hcmue-blue, mark: (end: "stealth", fill: hcmue-blue, scale: 0.45))

      // Khối 3: Bảo vệ quá áp MOV (V_clamp)
      rect((64, 24.5), (87.5, 39.5), fill: rgb("#fffbeb"), stroke: 0.8pt + c-amber, radius: 1.8)
      content((75.75, 35.7), text(font: font-sans, size: 7pt, weight: "bold", fill: c-amber.darken(15%))[3. Kẹp áp MOV])
      content((75.75, 31.7), text(font: font-sans, size: 6.5pt, fill: c-slate)[Ngưỡng $V_"clamp"$])
      content((75.75, 27.7), text(font: font-sans, size: 6.3pt, fill: c-slate)[$i_"MOV" = I_"ref" (v \/ V_"clamp")^alpha$])
      line((75.75, 24.5), (75.75, 17.5), stroke: 0.7pt + hcmue-red, mark: (end: "stealth", fill: hcmue-red, scale: 0.36))
      content((75.75, 14.6), text(font: font-sans, size: 6.1pt, weight: "bold", fill: hcmue-red)[Xả quá áp $E_"clamp"$])

      // Mũi tên E_coupled sang Khối 4
      line((87.5, 32), (97, 32), stroke: 0.85pt + c-teal, mark: (end: "stealth", fill: c-teal, scale: 0.45))
      content((92.25, 35.4), text(font: font-sans, size: 6.6pt, weight: "bold", fill: c-teal)[$E_"coupled"$])

      // Khối 4: Mạch ghép / Impulse Island & Giới hạn công suất
      rect((97, 24.5), (126, 39.5), fill: rgb("#f0fdfa"), stroke: 0.8pt + c-teal, radius: 1.8)
      content((111.5, 35.7), text(font: font-sans, size: 7pt, weight: "bold", fill: c-teal.darken(15%))[4. Ghép & Đổi điện])
      content((111.5, 31.7), text(font: font-sans, size: 6.4pt, fill: c-slate)[Tách xung / Chỉnh lưu $eta_"conv"$])
      content((111.5, 27.7), text(font: font-sans, size: 6.4pt, fill: hcmue-red)[Trần công suất $P_"max"$])

      line((126, 32), (130.5, 32), stroke: 0.85pt + c-green, mark: (end: "stealth", fill: c-green, scale: 0.45))

      // Khối 5: Tụ / Siêu tụ lưu trữ C_store
      rect((130.5, 24.5), (159.5, 39.5), fill: rgb("#f0fdf4"), stroke: 0.85pt + c-green, radius: 1.8)
      content((145.25, 35.7), text(font: font-sans, size: 6.7pt, weight: "bold", fill: c-green.darken(15%))[5. Tụ lưu trữ $C_"store"$])
      content((145.0, 31.7), text(font: font-sans, size: 5.9pt, weight: "bold", fill: c-green.darken(20%))[$E_"stored" = 1\/2 thin C_"store" (V_f^2 - V_0^2)$])
      content((145.25, 27.7), text(font: font-sans, size: 6.0pt, fill: c-slate)[$eta_"chain" = E_"stored" \/ E_"in"$])

      // Hàng trên (y = 49.5..59): Biến đầu vào, Biến thiết kế, Biến đầu ra
      rect((0.5, 49.5), (53.5, 59), fill: white, stroke: 0.65pt + hcmue-red, radius: 1.5)
      content((27, 56.2), text(font: font-sans, size: 6.8pt, weight: "bold", fill: hcmue-red)[THAM SỐ SÉT & KHÍ HẬU VN])
      content((27, 52.1), text(font: font-sans, size: 6.3pt, fill: c-slate)[$I_0, tau_1, tau_2, I_"cc", T_"cc"$ · $N_g, h arrow.r N_d$])
      line((13.5, 49.5), (13.5, 43.5), stroke: 0.65pt + hcmue-red, mark: (end: "stealth", fill: hcmue-red, scale: 0.36))

      rect((56.5, 49.5), (126, 59), fill: white, stroke: 0.65pt + hcmue-blue, radius: 1.5)
      content((91.25, 56.2), text(font: font-sans, size: 6.8pt, weight: "bold", fill: hcmue-blue)[THAM SỐ THIẾT KẾ MẠCH & PHẦN CỨNG])
      content((91.25, 52.1), text(font: font-sans, size: 6.3pt, fill: c-slate)[$R_d, L_d, R_"gnd", V_"clamp", P_"max", eta_"conv", C_"store"$])
      line((75.75, 49.5), (75.75, 39.5), stroke: 0.65pt + hcmue-blue, mark: (end: "stealth", fill: hcmue-blue, scale: 0.36))
      line((111.5, 49.5), (111.5, 39.5), stroke: 0.65pt + hcmue-blue, mark: (end: "stealth", fill: hcmue-blue, scale: 0.36))

      rect((129, 49.5), (160, 59), fill: white, stroke: 0.65pt + c-green, radius: 1.5)
      content((144.5, 56.2), text(font: font-sans, size: 6.8pt, weight: "bold", fill: c-green.darken(15%))[ĐẦU RA ĐỊNH LƯỢNG])
      content((144.5, 52.1), text(font: font-sans, size: 6.3pt, fill: c-slate)[$E_"stored", eta_"chain", E_"year"$])
      line((145.25, 39.5), (145.25, 49.5), stroke: 0.65pt + c-green, mark: (end: "stealth", fill: c-green, scale: 0.36))

      // Hàng dưới (y = 0.5..9): Chỉ số ứng suất & Kiểm chứng số học
      rect((0.5, 0.5), (84.5, 9), fill: rgb("#f5f3ff"), stroke: 0.6pt + c-purple, radius: 1.5)
      content((42.5, 6.3), text(font: font-sans, size: 6.7pt, weight: "bold", fill: c-purple.darken(10%))[CHỈ SỐ ỨNG SUẤT KIỂM TRA BỀN LINH KIỆN])
      content((42.5, 2.6), text(font: font-sans, size: 6.3pt, fill: c-slate)[$V_"peak", thin I_"peak", thin P_"peak", thin "Năng lượng riêng" integral i^2(t) dif t$])

      rect((88, 0.5), (160, 9), fill: rgb("#f1f5f9"), stroke: 0.6pt + c-slate, radius: 1.5)
      content((124, 6.3), text(font: font-sans, size: 6.7pt, weight: "bold", fill: c-slate.darken(15%))[BỘ GIẢI SỐ & KIỂM CHỨNG CHÉO])
      content((124, 2.6), text(font: font-sans, size: 6.3pt, fill: c-slate)[Python (`SciPy Radau/BDF`) đối chiếu chéo `LTspice` ($<=  10%$)])
    })
  ],
  caption: [Sơ đồ kiến trúc mô hình mạch tương đương 5 khâu, các nhánh rẽ tổn hao năng lượng và liên kết biến số.],
)

#muc-con("13.9.", "Quy trình kiểm chứng mô hình (Verification & Benchmark)")

Để đảm bảo mô hình Python không mắc lỗi lập trình hay sai lệch tích phân số cứng, đề tài thực hiện ba phép kiểm chứng bắt buộc trước khi chạy kịch bản Việt Nam:
+ *Kiểm tra thứ nguyên và bảo toàn năng lượng nội tại:* Tại mọi lượt chạy, sai số khép kín năng lượng $|E_"in" - (E_"line+gnd" + E_"clamp" + E_"conv,loss" + E_"stored")| \/ E_"in"$ phải nhỏ hơn $10^(-4)$ ($0,01%$).
+ *Kiểm chứng chéo phần mềm mạch (Cross-validation):* Dựng 03 mạch chuẩn tương ứng trên phần mềm *LTspice* (xung $10\/350 thin mu"s"$ thuần trở – cảm – tụ; mạch có van kẹp áp MOV; mạch có dòng duy trì) để so sánh dạng sóng $v(t), i(t)$ và năng lượng tích lũy với bộ giải Python.
+ *Đối chiếu công bố quốc tế (Benchmark):* Tái lập lại ca tính toán chuẩn trong bài báo của Uddin và cộng sự [22] và Jana và cộng sự [23]. Ngưỡng chấp nhận đạt kiểm chứng là sai khác tương đối *không vượt quá 10%*; trường hợp có khác biệt do giả định phần tử phi tuyến, báo cáo sẽ phân tích tường minh nguyên nhân vật lí, tuyệt đối không chỉnh sửa tham số tùy tiện để ép khớp số liệu.

#muc-con("13.10.", "Phân tích độ nhạy đa tầng và mô phỏng bất định Monte Carlo")

- *Phân tích độ nhạy (Python `SALib` [27]):* (i) *Cục bộ (OAT):* Biến thiên từng tham số quanh giá trị cơ sở để vẽ biểu đồ Tornado trực quan; (ii) *Toàn cục:* Lấy mẫu Saltelli ($N_"base" = 1.024 => $ khoảng $12.000$ lượt chạy mô hình) để tính đồng thời *hệ số tương quan hạng từng phần (PRCC)* và *chỉ số độ nhạy phương sai Sobol bậc nhất $S_i$ cùng bậc tổng $S_(T i)$*, qua đó nhận diện cả tác động riêng lẻ lẫn tương tác phi tuyến giữa dạng sóng sét và ngưỡng kẹp áp.
- *Mô phỏng Monte Carlo theo năm:* Thực hiện $M = 10.000$ năm mô phỏng cho mỗi tổ hợp (Vùng dông sét Việt Nam $times $ Chiều cao tháp thu $h in  \{20, 40, 60, 100\}" m"$), kiểm tra hội tụ sai số chuẩn của trung vị dưới $1%$ và báo cáo đầy đủ bộ ba phân vị *$P_5$ (kịch bản thận trọng), $P_50$ (trung vị điển hình) và $P_95$ (năm dông sét mạnh)* cho sản lượng điện năng hữu ích/năm.

#muc-con("13.11.", "Thiết kế và đánh giá hợp phần học liệu tương tác STEM Vật lí")

Nhằm phát huy thế mạnh đào tạo của Khoa Vật lí – Trường ĐHSP TP.HCM, kết quả mô hình số được đóng gói thành một *ứng dụng mô phỏng tương tác trực quan* (chạy trực tiếp trên trình duyệt web qua Python `Streamlit` / HTML-JS) phục vụ hoạt động STEM kéo dài 45 phút (Hình 4):
- *Cấu trúc hoạt động STEM (45 phút):* (1) *Đặt vấn đề (5 phút):* Nêu câu hỏi thực tiễn về “thu điện từ sét”; (2) *Khám phá trên mô phỏng (20 phút):* Người học tự điều chỉnh biên độ $I_0$, độ rộng xung $T_2$ và ngưỡng kẹp áp $V_"clamp"$, quan sát đồ thị $p(t)$ và diện tích tích phân $E = integral p(t) dif t$ thay đổi theo thời gian thực; (3) *Lập luận & Kết luận (20 phút):* Giải thích vì sao công suất cực đại hàng chục $"GW"$ chỉ tạo ra năng lượng lưu trữ cỡ $"MJ"$ (vài phần mười $"kWh"$).
- *Thẩm định chuyên gia & Khảo sát thử nghiệm:* Học liệu và đề kiểm tra khái niệm ngắn (12 câu trắc nghiệm giải thích ngắn phân biệt $P_"peak"$, $E$, $eta$) được xin ý kiến thẩm định của *03 giảng viên/giáo viên Vật lí* (tính chỉ số CVI, yêu cầu $"S-CVI/Ave" >=  0,85$). Sau đó triển khai thử nghiệm tiền thực nghiệm *một nhóm đo trước – đo sau* ($O_1 arrow.r X arrow.r O_2$) trên khoảng $25$–$35$ sinh viên Sư phạm Vật lí tự nguyện tham gia; xử lí bằng kiểm định cặp *Paired $t$-test* (hoặc *Wilcoxon signed-rank* khi hiệu số không chuẩn theo kiểm định Shapiro–Wilk), báo cáo cỡ ảnh hưởng (Cohen's $d$ / $r$) và khoảng tin cậy 95%. Đề tài nêu rõ giới hạn: thiết kế một nhóm không đối chứng chỉ đánh giá sự thay đổi trước – sau trong mẫu thử nghiệm, không dùng để quy kết nhân quả rộng.

// --------------------- SƠ ĐỒ 4: LUỒNG MONTE CARLO & THIẾT KẾ HỌC LIỆU STEM ---------------------
#figure(
  kind: image,
  supplement: [Hình],
  block(
    width: 100%,
    breakable: false,
    fill: rgb("#f8fafc"),
    stroke: 0.75pt + c-border,
    radius: 4.5pt,
    inset: (x: 8pt, y: 6.5pt),
  )[
    #set text(font: font-sans, size: 8.1pt)
    #set par(justify: false, leading: 0.41em)
    #grid(
      columns: (1.08fr, 1fr),
      column-gutter: 8pt,
      sbox(stroke-c: c-amber, fill-c: white, inset: 5.5pt)[
        #align(center, badge(c-amber, size: 7.9pt)[A. THUẬT TOÁN MONTE CARLO SẢN LƯỢNG NĂM TẠI VN])
        #v(3.5pt)
        #sbox(stroke-c: c-amber.lighten(30%), fill-c: rgb("#fffbeb"), inset: 4.2pt)[
          *1. Đầu vào vùng & công trình:* Chọn $N_g$ từ *QCVN 02:2022/BXD* [25] và chiều cao tháp $h$ $arrow.r$ Tính kỳ vọng $N_d = 9pi  h^2 N_g C_d dot  10^(-6)$.
        ]
        #d-arrow(c: c-amber)
        #sbox(stroke-c: c-amber.lighten(30%), fill-c: white, inset: 4.2pt)[
          *2. Vòng lặp $j = 1 ... 10.000$ năm:* Sinh số cú sét $K_j tilde.op  "Poisson"(N_d)$. Với mỗi cú sét $k = 1 ... K_j$, lấy mẫu $(I_0, tau_1, tau_2, I_"cc", T_"cc")$ và giải ODE mạch để thu $E_("stored", j, k)$.
        ]
        #d-arrow(c: c-amber)
        #sbox(stroke-c: c-amber.lighten(30%), fill-c: white, inset: 4.2pt)[
          *3. Cộng dồn & phân tích độ nhạy:* Tính $E_("year", j) = sum_(k=1)^(K_j) E_("stored", j, k)$; đồng thời trích xuất chỉ số *PRCC & Sobol ($S_i, S_(T i)$)* qua `SALib`.
        ]
        #d-arrow(c: c-amber)
        #sbox(stroke-c: c-green, fill-c: rgb("#f0fdf4"), inset: 4.2pt)[
          *4. Xuất kết quả chuẩn hóa:* Phân vị *$P_5 \/ P_50 \/ P_95$* ($"MJ/năm"$, $"kWh/năm"$) + Biểu đồ xếp hạng biến chi phối & ngưỡng khả thi.
        ]
      ],
      sbox(stroke-c: c-purple, fill-c: white, inset: 5.5pt)[
        #align(center, badge(c-purple, size: 7.9pt)[B. THẨM ĐỊNH & THỬ NGHIỆM HỌC LIỆU STEM VẬT LÍ])
        #v(3.5pt)
        #sbox(stroke-c: hcmue-blue.lighten(25%), fill-c: hcmue-light, inset: 4.2pt)[
          *Bước chuẩn bị:* Xây dựng Web-app mô phỏng tương tác + Phiếu học tập 45p $arrow.r$ *03 chuyên gia thẩm định ($"S-CVI/Ave" >=  0,85$)*.
        ]
        #d-arrow(c: c-purple)
        #grid(
          columns: (1fr, auto, 1.15fr, auto, 1fr),
          column-gutter: 3pt,
          align: horizon,
          sbox(stroke-c: c-purple, fill-c: rgb("#f5f3ff"), inset: 3.8pt)[
            #align(center)[*Đo trước ($O_1$)* \ 12 câu khái niệm + tự tin]
          ],
          r-arrow(c: c-purple),
          sbox(stroke-c: c-teal, fill-c: rgb("#f0fdfa"), inset: 3.8pt)[
            #align(center)[*Hoạt động ($X$)* \ 45p kéo trượt dạng sóng & mạch]
          ],
          r-arrow(c: c-purple),
          sbox(stroke-c: c-purple, fill-c: rgb("#f5f3ff"), inset: 3.8pt)[
            #align(center)[*Đo sau ($O_2$)* \ Cùng cấu trúc đề đo]
          ],
        )
        #d-arrow(label: "Kiểm định Shapiro–Wilk trên hiệu số Δ = O2 − O1 (n ≈ 25–35 SV)", c: c-purple)
        #grid(
          columns: (1fr, 1fr),
          column-gutter: 4pt,
          sbox(stroke-c: c-teal, fill-c: white, inset: 3.8pt)[
            *Phân phối chuẩn:* \ *Paired $t$-test* + Cohen's $d$ + CI 95%.
          ],
          sbox(stroke-c: hcmue-blue, fill-c: white, inset: 3.8pt)[
            *Vi phạm chuẩn:* \ *Wilcoxon signed-rank* + cỡ ảnh hưởng $r$.
          ],
        )
        #v(3.5pt)
        #sbox(stroke-c: hcmue-red, fill-c: rgb("#fef2f2"), inset: 4pt)[
          *Đạo đức & giới hạn:* Tham gia tự nguyện, ẩn danh dữ liệu; báo cáo trung thực cỡ mẫu thực tế và không suy diễn nhân quả vượt quá thiết kế 1 nhóm.
        ]
      ],
    )
  ],
  caption: [Thuật toán Monte Carlo ước tính điện năng năm tại Việt Nam (A) và quy trình thẩm định – thử nghiệm học liệu STEM (B).],
)

#muc-con("13.12.", "Ma trận liên kết Câu hỏi nghiên cứu – Giả thuyết – Biến số – Phương pháp – Đầu ra")

Sự khớp nối chặt chẽ giữa toàn bộ 5 câu hỏi nghiên cứu, giả thuyết, phương pháp xử lí và chỉ số báo cáo được tổng hợp tại Bảng 2.

#block(width: 100%)[
  #set text(size: 9.3pt)
  #set par(justify: false, leading: 0.45em)
  #table(
    columns: (52pt, 1.1fr, 1.18fr, 1.15fr),
    inset: (x: 4.8pt, y: 4.4pt),
    stroke: 0.45pt + luma(170),
    align: (center + horizon, left + horizon, left + horizon, left + horizon),
    fill: (x, y) => if y == 0 { hcmue-blue } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      text(fill: white, weight: "bold")[Cặp \ RQ / H],
      text(fill: white, weight: "bold")[Biến số trọng tâm],
      text(fill: white, weight: "bold")[Công cụ & phương pháp giải],
      text(fill: white, weight: "bold")[Chỉ số & sản phẩm đầu ra],
    ),
    [*RQ1 / H1*], [$E_"in", E_"line+gnd", E_"clamp", E_"stored"$ và hiệu suất chuỗi $eta_"chain"$], [Giải hệ ODE mạch 5 khâu trên Python (`SciPy Radau`); kiểm chứng chéo `LTspice` ($<=  10%$)], [Bảng cán cân năng lượng ($"J", "kWh", %$) và đồ thị dạng sóng $i(t), v(t), p(t)$ tại các nút],
    [*RQ2 / H2*], [Tham số sét ($I_0, tau_1, tau_2, I_"cc", T_"cc"$) & thiết kế ($R_"gnd", V_"clamp", P_"max", C_"store"$)], [Quét cục bộ OAT + Độ nhạy toàn cục *PRCC* và *chỉ số Sobol ($S_i, S_(T i)$)* bằng `SALib`], [Biểu đồ Tornado, bảng xếp hạng chỉ số Sobol ($S_i, S_(T i)$) và bản đồ nhiệt ứng suất linh kiện],
    [*RQ3 / H3*], [Mật độ sét Việt Nam $N_g$, chiều cao $h$, tần suất $N_d$ và sản lượng năm $E_"year"$], [Mô phỏng quá trình Poisson hợp thành *Monte Carlo* ($10.000$ năm $times $ 3 vùng VN)], [Phân phối xác suất, bộ phân vị *$P_5 \/ P_50 \/ P_95$* ($"MJ/năm", "kWh/năm"$) theo vùng & chiều cao tháp],
    [*RQ4 / H4*], [Sản lượng $E_"year"$, ứng suất đỉnh ($V_"peak", integral i^2 dif t$) và ngưỡng công suất tải], [Phân tích kịch bản kỹ thuật – kinh tế đối chứng giữa phát điện lưới và cấp nguồn trạm cảm biến ngách], [Bảng phân định ngưỡng khả thi, nút thắt phần cứng chính và điều kiện ứng dụng ngách],
    [*RQ5 / H5*], [Chỉ số CVI (03 chuyên gia); điểm khái niệm 12 câu trước ($O_1$) và sau ($O_2$)], [Thẩm định chuyên gia CVI; thử nghiệm 01 nhóm $O_1 arrow.r X arrow.r O_2$ ($n approx  25$–$35$), Paired $t$-test / Wilcoxon], [Báo cáo $"S-CVI/Ave"$, độ lệch điểm trung bình, $p$-value, cỡ ảnh hưởng Cohen's $d$ và CI 95%],
  )
]
#align(center, text(size: 9.3pt, style: "italic", fill: c-slate)[Bảng 2. Ma trận tổng hợp thiết kế phương pháp luận của đề tài.])

#muc-con("13.13.", "Tiêu chí đánh giá chất lượng và giới hạn diễn giải của đề tài")

- *Năm tiêu chí nghiệm thu tường minh:* (1) Khép kín cân bằng năng lượng nội tại $< 0,01%$ và sai khác đối chiếu chuẩn LTspice / bài báo gốc $<=  10%$; (2) Toàn bộ mã nguồn Python và kịch bản LTspice đóng gói mở, chạy tái lập lại đúng 100% bảng biểu; (3) Tách biệt minh bạch dữ liệu đo Q1 / quy chuẩn với tham số kịch bản; (4) Báo cáo đầy đủ dải bất định $P_5, P_50, P_95$; (5) Học liệu STEM đạt $"S-CVI/Ave" >=  0,85$ và tuân thủ tuyệt đối an toàn, đạo đức nghiên cứu.
- *Giới hạn diễn giải:* Đề tài là nghiên cứu mô phỏng mạch thông số tập trung (_lumped-element circuit_) và đánh giá khả thi sơ bộ; kết quả của đề tài không thay thế cho thử nghiệm xung cao áp trong phòng thí nghiệm chuyên dụng hay hồ sơ thiết kế chống sét công trình thực địa.

// =====================================================================
// MỤC 14. NỘI DUNG NGHIÊN CỨU VÀ TIẾN ĐỘ THỰC HIỆN (CHUẨN BẢNG HD16)
// =====================================================================
#muc-lon("14", "Nội dung nghiên cứu và tiến độ thực hiện", phu-de: "Kế hoạch chi tiết trong 06 tháng dành cho 01 sinh viên thực hiện (01/2027 – 06/2027)")

#block(width: 100%)[
  #set text(size: 9.8pt)
  #set par(justify: false, leading: 0.46em)
  #table(
    columns: (22pt, 1.58fr, 1.15fr, 68pt, 84pt),
    inset: (x: 4.8pt, y: 4.6pt),
    stroke: 0.5pt + luma(150),
    align: (center + horizon, left + horizon, left + horizon, center + horizon, left + horizon),
    fill: (x, y) => if y == 0 { hcmue-blue } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      text(fill: white, weight: "bold")[STT],
      text(fill: white, weight: "bold")[Các nội dung, công việc thực hiện chủ yếu],
      text(fill: white, weight: "bold")[Sản phẩm phải đạt],
      text(fill: white, weight: "bold")[Thời gian],
      text(fill: white, weight: "bold")[Người thực hiện],
    ),
    [1], [Tổng quan 28 tài liệu nền tảng; trích xuất bộ tham số dòng sét *IEC 62305-1* và dữ liệu mật độ sét Việt Nam (*QCVN 02:2022/BXD*, *NASA LIS/OTD*).], [Ma trận tổng quan tài liệu & Bảng dữ liệu tham số đầu vào chuẩn SI.], [01/2027], [Chung Diệu Minh; GVHD định hướng],
    [2], [Thiết lập hệ phương trình vi phân mạch tương đương 5 khâu; lập trình mô-đun nguồn sét Heidler và bộ giải số trên Python.], [Mã nguồn mô-đun nguồn sét & mạch tương đương chạy ổn định.], [02/2027], [Chung Diệu Minh],
    [3], [Dựng 03 mạch đối chứng trên *LTspice*; kiểm tra khép kín năng lượng ($<0,01%$) và đối chiếu chuẩn với bài báo [22, 23] ($<=  10%$).], [File mạch LTspice và Báo cáo kiểm chứng mô hình (_Benchmark_).], [03/2027], [Chung Diệu Minh; GVHD góp ý],
    [4], [Chạy phân tích cán cân năng lượng, độ nhạy cục bộ OAT, độ nhạy toàn cục PRCC/Sobol (`SALib`) và Monte Carlo $10.000$ năm cho 03 vùng Việt Nam.], [Bộ dữ liệu kết quả mô phỏng, biểu đồ Sobol và phân vị $P_5\/P_50\/P_95$.], [04/2027], [Chung Diệu Minh],
    [5], [Phân tích ngưỡng khả thi ứng dụng ngách; xây dựng Web-app mô phỏng STEM + Phiếu học tập 45p; xin ý kiến 03 chuyên gia (CVI) & khảo sát thử nghiệm $O_1$–$O_2$.], [Báo cáo khả thi; Web-app & học liệu STEM; biên bản CVI & dữ liệu thử nghiệm.], [05/2027], [Chung Diệu Minh; GVHD góp ý],
    [6], [Xử lí thống kê dữ liệu STEM, viết và hiệu đính Báo cáo tổng kết đề tài, đóng gói kho mã nguồn mở GitHub/OSF và thiết kế slide/poster nghiệm thu.], [01 Báo cáo tổng kết hoàn chỉnh, kho mã nguồn tái lập & bộ slide/poster.], [06/2027], [Chung Diệu Minh; GVHD duyệt],
  )
]

#v(4pt)
#figure(
  kind: image,
  supplement: [Hình],
  block(
    width: 100%,
    breakable: false,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + c-border,
    radius: 4pt,
    inset: (x: 8pt, y: 5.5pt),
  )[
    #set text(font: font-sans, size: 8.1pt)
    #let bar(col) = box(width: 100%, height: 8.5pt, fill: col, radius: 2pt)
    #let subbar(col) = box(width: 100%, height: 8.5pt, fill: col.lighten(72%), stroke: 0.5pt + col, radius: 2pt)
    #table(
      columns: (1.75fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      inset: (x: 4pt, y: 3.4pt),
      stroke: 0.4pt + luma(205),
      align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
      fill: (x, y) => if y == 0 { hcmue-light } else { white },
      [*Gói công việc thực hiện cá nhân*], [*T01/27*], [*T02/27*], [*T03/27*], [*T04/27*], [*T05/27*], [*T06/27*],
      [1. Tổng quan & chuẩn hóa dữ liệu QCVN/IEC], [#bar(hcmue-blue)], [], [], [], [], [],
      [2. Lập trình hệ ODE mạch 5 khâu (Python)], [#subbar(hcmue-blue)], [#bar(hcmue-blue)], [], [], [], [],
      [3. Kiểm chứng chéo LTspice & Benchmark], [], [#subbar(c-teal)], [#bar(c-teal)], [], [], [],
      [4. Độ nhạy PRCC/Sobol & Monte Carlo VN], [], [], [#subbar(c-amber)], [#bar(c-amber)], [], [],
      [5. Khả thi, Web-app STEM, CVI & khảo sát thử], [], [], [], [#subbar(c-purple)], [#bar(c-purple)], [],
      [6. Báo cáo tổng kết, đóng gói code & nghiệm thu], [], [], [], [], [#subbar(c-green)], [#bar(c-green)],
    )
  ],
  caption: [Biểu đồ Gantt lộ trình triển khai 06 gói công việc từ tháng 01/2027 đến tháng 06/2027 (ô đậm: trọng tâm; ô nhạt: chuẩn bị/gối đầu).],
)

// =====================================================================
// MỤC 15. SẢN PHẨM VÀ ĐỊA CHỈ ỨNG DỤNG (CHUẨN BẢNG HD16)
// =====================================================================
#muc-lon("15", "Sản phẩm và địa chỉ ứng dụng")

#muc-con("15.1.", "Loại sản phẩm (theo phân loại biểu mẫu Mẫu 2-SV NCKH)")

#block(width: 100%, breakable: false)[
  #set text(size: 10pt)
  #set par(justify: false, leading: 0.46em)
  #table(
    columns: (1fr, 1fr, 1.15fr, 1.2fr),
    inset: (x: 6pt, y: 4.2pt),
    stroke: 0.45pt + luma(165),
    [#cb() Mẫu], [#cb() Vật liệu], [#cb() Thiết bị máy móc], [#cb() Dây chuyền công nghệ],
    [#cb() Giống cây trồng], [#cb() Giống gia súc], [#cb() Qui trình công nghệ], [#cb(checked: true) *Phương pháp*],
    [#cb() Tiêu chuẩn], [#cb() Qui phạm], [#cb(checked: true) *Sơ đồ / Mô hình*], [#cb(checked: true) *Báo cáo phân tích*],
    [#cb() Tài liệu dự báo], [#cb() Đề án], [#cb() Luận chứng kinh tế], [#cb(checked: true) *Chương trình máy tính*],
    table.cell(colspan: 4)[
      #cb() Bản kiến nghị #h(14pt) #cb(checked: true) *Sản phẩm khác:* Bộ dữ liệu tham số có truy vết; Web-app & Phiếu học tập STEM Vật lí (đã thẩm định CVI); bộ slide/poster báo cáo.
    ],
  )
]

#muc-con("15.2.", "Tên sản phẩm, số lượng và yêu cầu khoa học đối với sản phẩm")

#block(width: 100%)[
  #set text(size: 9.8pt)
  #set par(justify: false, leading: 0.46em)
  #table(
    columns: (24pt, 1.35fr, 52pt, 1.6fr),
    inset: (x: 5pt, y: 4.6pt),
    stroke: 0.5pt + luma(150),
    align: (center + horizon, left + horizon, center + horizon, left + horizon),
    fill: (x, y) => if y == 0 { hcmue-blue } else if calc.even(y) { rgb("#f8fafc") } else { white },
    table.header(
      text(fill: white, weight: "bold")[STT],
      text(fill: white, weight: "bold")[Tên sản phẩm],
      text(fill: white, weight: "bold")[Số lượng],
      text(fill: white, weight: "bold")[Yêu cầu khoa học cụ thể],
    ),
    [1], [Báo cáo tổng kết đề tài NCKH sinh viên], [01 quyển], [Đúng quy định của Trường ĐHSP TP.HCM; trình bày trọn vẹn phương trình mạch, kiểm chứng LTspice ($<=  10%$), chỉ số Sobol và phân vị $P_5\/P_50\/P_95$.],
    [2], [Gói mã nguồn Python & bộ file mạch đối chứng LTspice], [01 bộ], [Mã nguồn mở có chú thích rõ ràng; sai số bảo toàn năng lượng nội tại $<0,01%$; kèm hướng dẫn chạy tái lập 100% kết quả và hình vẽ.],
    [3], [Bộ dữ liệu tham số dòng sét & mật độ sét Việt Nam chuẩn hóa], [01 bộ], [Định dạng CSV/JSON truy vết trực tiếp tới 21 bài Q1, *IEC 62305-1/2*, *QCVN 02:2022/BXD* và *NASA LIS/OTD*.],
    [4], [Mô-đun Web-app tương tác & Bộ phiếu học tập STEM Vật lí (45 phút)], [01 bộ], [Giao diện trực quan tiếng Việt chạy trên trình duyệt; đạt chỉ số thẩm định chuyên gia $"S-CVI/Ave" >=  0,85$; kèm bộ 12 câu hỏi đánh giá khái niệm.],
    [5], [Bộ slide thuyết trình và poster khoa học tổng kết], [01 bộ], [Tóm tắt trực quan mô hình mạch, kết quả tiềm năng tại Việt Nam và hiệu quả thử nghiệm học liệu STEM.],
  )
]

#muc-con("15.3.", "Địa chỉ có thể ứng dụng")

- *Tại Trường Đại học Sư phạm TP. Hồ Chí Minh (Khoa Vật lí):* Làm tài liệu tham khảo và công cụ mô phỏng minh họa trực tiếp trong các học phần *Điện từ học*, *Vật lí đại cương*, *Phương pháp nghiên cứu khoa học* và *Dạy học STEM môn Vật lí*.
- *Tại các trường THPT:* Giáo viên Vật lí sử dụng trực tiếp Web-app mô phỏng và Phiếu học tập 45 phút khi dạy chủ đề *Năng lượng điện – Công suất điện* và *Năng lượng tụ điện* (Chương trình Vật lí 11 – GDPT 2018 [28]).

// =====================================================================
// MỤC 16. KINH PHÍ THỰC HIỆN ĐỀ TÀI & CHỮ KÝ XÁC NHẬN (ĐẦY ĐỦ CHUẨN HD16)
// =====================================================================
#muc-lon("16", "Kinh phí thực hiện đề tài")

#block(width: 100%, breakable: false)[
  #set text(size: 9.9pt)
  #set par(justify: false, leading: 0.46em)
  #table(
    columns: (24pt, 2.15fr, 1fr),
    inset: (x: 6pt, y: 4.2pt),
    stroke: 0.5pt + luma(140),
    align: (center + horizon, left + horizon, right + horizon),
    table.cell(colspan: 2, align: left)[*Tổng kinh phí thực hiện đề tài:*], [*2.000.000 đồng* _(Hai triệu đồng chẵn)_],
    table.cell(colspan: 2, align: left)[Trong đó: – Kinh phí đề nghị Trường hỗ trợ:], [2.000.000 đồng],
    table.cell(colspan: 2, align: left)[#h(43pt) – Nguồn kinh phí khác (tự túc thiết bị máy tính & phần mềm mã nguồn mở):], [0 đồng],
    table.cell(colspan: 3, align: left, fill: hcmue-light)[*Dự trù kinh phí chi tiết theo các mục chi (theo định mức hiện hành của Trường):*],
    table.cell(fill: rgb("#f8fafc"))[*STT*], table.cell(align: center, fill: rgb("#f8fafc"))[*Nội dung các khoản chi*], table.cell(align: center, fill: rgb("#f8fafc"))[*Thành tiền (đồng)*],
    [1], [Chi phí bồi dưỡng chuyên gia thẩm định học liệu & câu hỏi khái niệm STEM (03 người $times $ 200.000 đ)], [600.000],
    [2], [In ấn phiếu học tập, đề đo trước – sau phục vụ thử nghiệm học liệu STEM ($tilde.op  35$ SV) & tài liệu quy chuẩn], [450.000],
    [3], [In ấn, đóng quyển Báo cáo tổng kết đề tài (05 quyển) và in Poster khoa học nghiệm thu (khổ A0)], [650.000],
    [4], [Văn phòng phẩm và chi phí khác phục vụ nghiệm thu đề tài], [300.000],
    table.cell(colspan: 2, align: right, fill: rgb("#fafcfe"))[*Tổng cộng:*], table.cell(fill: rgb("#fafcfe"))[*2.000.000*],

    // Khối chữ ký xác nhận chuẩn biểu mẫu Mẫu 2-SV NCKH (HD16)
    table.cell(colspan: 3, inset: 0pt)[
      #table(
        columns: (1fr, 1.85fr),
        inset: (x: 6pt, y: 5pt),
        stroke: (top: none, left: none, right: none, bottom: 0.5pt + luma(140), x: 0.5pt + luma(140)),
        align: center + top,
        [
          _TP. Hồ Chí Minh, ngày ...... tháng ...... năm 20......_ \
          *Trưởng Khoa / Xác nhận đơn vị chủ trì* \
          _(Ký tên, đóng dấu)_
          #v(17mm)
        ],
        [
          _TP. Hồ Chí Minh, ngày ...... tháng ...... năm 20......_ \
          #grid(
            columns: (1fr, 1fr),
            [
              *Người hướng dẫn khoa học* \
              _(Ký, ghi rõ họ và tên)_
              #v(14mm)
              *TS. Lê Hải Mỹ Ngân*
            ],
            [
              *Sinh viên thực hiện đề tài* \
              _(Ký, ghi rõ họ và tên)_
              #v(14mm)
              *Chung Diệu Minh*
            ],
          )
        ],
        table.cell(colspan: 2)[
          _TP. Hồ Chí Minh, ngày ...... tháng ...... năm 20......_ \
          *HIỆU TRƯỞNG* \
          _(Ký tên, đóng dấu)_
          #v(15mm)
        ],
      )
    ],
  )
]

// =====================================================================
// PHỤ LỤC: ĐỐI CHIẾU KHUNG ĐỀ CƯƠNG KHÓA LUẬN TỐT NGHIỆP (PHỤ LỤC 3 – HD16)
// =====================================================================
#v(6pt)
#block(
  width: 100%,
  breakable: false,
  fill: rgb("#f8fafc"),
  stroke: 0.7pt + hcmue-blue.lighten(35%),
  radius: 4pt,
  inset: (x: 10pt, y: 7.5pt),
)[
  #set text(size: 9.8pt)
  #set par(justify: false, leading: 0.46em)
  #text(weight: "bold", size: 10.6pt, fill: hcmue-blue)[
    PHỤ LỤC. BẢNG ĐỐI CHIẾU VỚI KHUNG ĐỀ CƯƠNG KHÓA LUẬN TỐT NGHIỆP (PHỤ LỤC 3 – HD16)
  ]
  #v(3.5pt)
  #table(
    columns: (1.2fr, 1fr, 1.2fr, 1fr),
    inset: (x: 6pt, y: 3.8pt),
    stroke: 0.45pt + luma(175),
    fill: (x, y) => if y == 0 { hcmue-light } else { white },
    [*Mục theo Phụ lục 3 (KLTN)*], [*Vị trí trong Đề cương*], [*Mục theo Phụ lục 3 (KLTN)*], [*Vị trí trong Đề cương*],
    [I. Phần thông tin chung], [Trang bìa & Mục 1 – 9], [II.5. Giả thuyết khoa học], [Mục 13.3 (H1 – H5)],
    [II.1. Tổng quan tình hình NC], [Mục 10.1 & Hình 1], [II.6. Phạm vi nghiên cứu], [Mục 13.4],
    [II.2. Lí do chọn đề tài], [Mục 11], [II.7. Nhiệm vụ nghiên cứu], [Mục 13.5 (NV1 – NV6)],
    [II.3. Mục tiêu nghiên cứu], [Mục 12 (12.1 & 12.2)], [II.8. Phương pháp nghiên cứu], [Mục 13.1 & Mục 13.6 – 13.13],
    [II.4. Khách thể & đối tượng], [Mục 13.4], [II.9. Kế hoạch & Tài liệu TK], [Mục 14 (Hình 5) & Mục 10.2],
  )
  #v(3.5pt)
  #text(size: 9.3pt, style: "italic", fill: c-slate)[
    *Ghi chú phương pháp luận:* Hệ thống *Câu hỏi nghiên cứu* (Mục 13.2), *Thiết kế nghiên cứu 9 bước* (Mục 13.1 – Hình 2), *Bảng dải tham số đầu vào* (Bảng 1) và *Hệ phương trình toán – mạch tương đương* (Mục 13.8 – Hình 3) được trình bày thành các tiểu mục độc lập nhằm đáp ứng trọn vẹn cả tiêu chí xét duyệt đề tài NCKH sinh viên (Mẫu 2-SV NCKH) lẫn yêu cầu phương pháp luận của học phần.
  ]
]
