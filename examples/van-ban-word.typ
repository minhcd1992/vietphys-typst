// Mẫu dùng các khối dạy học và công cụ văn bản kiểu Word của vietphys, không cần viết thêm hàm nào.
// Bản giáo viên: typst compile examples/van-ban-word.typ --root .
// Bản học sinh:  typst compile examples/van-ban-word.typ --root . --input gv=false
#import "../vietphys.typ": *

#show: vp-workbook.with(title: "Mẫu văn bản kiểu Word")

#vp-doc-header([TRƯỜNG ĐẠI HỌC SƯ PHẠM TP.HCM \ *KHOA VẬT LÍ*])

#align(center, text(size: 15pt, weight: "bold")[THUYẾT MINH ĐỀ TÀI NGHIÊN CỨU KHOA HỌC])

#vp-title-box("1", [Thông tin chung], subtitle: [Điền đầy đủ các mục, đánh dấu ô phù hợp])

#vp-table(style: "form", columns: (auto, 1fr, 1fr),
  table.cell(colspan: 3, fill: luma(240))[*Loại hình nghiên cứu*],
  [Cơ bản #vp-checkbox()], [Ứng dụng #vp-checkbox(checked: true)], [Triển khai #vp-checkbox()],
  [Thời gian], table.cell(colspan: 2)[Từ tháng #vp-blank(width: 1.2cm) đến tháng #vp-blank(width: 1.2cm)],
  table.cell(rowspan: 2)[Thành viên], [Chủ nhiệm], [Nguyễn Văn A #vp-pill[Đã duyệt]],
  [Thư kí], [#vp-blank(width: 1fr)],
)

#vp-table(header: ([Đại lượng], [Kí hiệu], [Đơn vị]), columns: 3,
  [Điện dung], [$C$], [F], [Điện tích], [$Q$], [C], [Hiệu điện thế], [$U$], [V],
)

#vp-dropcap(lines: 3)[Tụ điện là hệ hai vật dẫn đặt gần nhau và ngăn cách bằng lớp cách điện. Mỗi vật dẫn là một bản của tụ. Khi nối hai bản với nguồn điện, hai bản tích điện trái dấu, cùng độ lớn. #vp-mark[Điện dung đặc trưng cho khả năng tích điện của tụ] ở một hiệu điện thế nhất định, đo bằng thương số giữa điện tích và hiệu điện thế giữa hai bản.]

#vp-columns(2)[
  #vp-callout(kind: "tip", title: [Đổi đơn vị])[$1 thin mu "F" = 10^(-6) thin "F"$.]
  #colbreak()
  #vp-callout(kind: "trap")[Quên đổi $mu "F"$ sang F khi tính năng lượng.]
]

#vp-callout(kind: "require")[Nêu được định nghĩa điện dung; vận dụng $Q = C U$.]
#vp-callout(kind: "teacher")[Cho học sinh đo điện dung bằng đồng hồ vạn năng (chỉ in ở bản giáo viên).]

#vp-example([Tụ $2 thin mu "F"$ tích điện ở $10 thin "V"$. Tính điện tích.], [$Q = C U = 20 thin mu "C"$.])
#vp-example([Tính năng lượng của tụ trên.], [$W = frac(1, 2) C U^2 = 10^(-4) thin "J"$.], show-solution: "teacher")

#vp-practice(
  ([Tụ $5 thin mu "F"$ ở $4 thin "V"$. Tính $Q$.], [$20 thin mu "C"$.]),
  ([Ghép song song hai tụ $2 thin mu "F"$. Điện dung tương đương?], [$4 thin mu "F"$.]),
)

Cấp độ: #vp-level(1) #vp-level(2) #vp-level(3) · Lựa chọn: #vp-radio(selected: true, label: [Có]) #h(1em) #vp-radio(label: [Không])

#vp-flow-box[Đặt vấn đề]
#vp-arrow(label: [mô hình hóa])
#vp-flow-box(color: rgb("#0F766E"), dashed: true)[Mô phỏng và đánh giá]

#vp-teacher-only[*Bản giáo viên:* đáp án và lưu ý chấm.]
#vp-student-only[*Bản học sinh:* làm bài vào giấy.]

#vp-signature(place: [TP. Hồ Chí Minh], role: [Người thực hiện], name: [Nguyễn Văn A])

#vp-landscape[
  #vp-title-box("2", [Bảng rộng trên trang ngang])
  #vp-table(style: "lines", header: ([STT], [Nội dung], [Tuần 1], [Tuần 2], [Tuần 3], [Tuần 4], [Sản phẩm]), columns: (auto, 3fr, 1fr, 1fr, 1fr, 1fr, 2fr),
    [1], [Tổng quan tài liệu], [#vp-checkbox(checked: true)], [#vp-checkbox(checked: true)], [], [], [Báo cáo],
    [2], [Mô phỏng], [], [#vp-checkbox(checked: true)], [#vp-checkbox(checked: true)], [#vp-checkbox()], [Mã nguồn],
  )
]
