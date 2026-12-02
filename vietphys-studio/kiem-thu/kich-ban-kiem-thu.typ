// Kịch bản kiểm thử Vietphys Studio. Biên dịch: typst compile kich-ban-kiem-thu.typ
#set document(title: "Kịch bản kiểm thử Vietphys Studio")
#set page(paper: "a4", margin: (x: 1.5cm, top: 1.7cm, bottom: 1.6cm), numbering: "1 / 1",
  header: text(size: 8.5pt, fill: luma(110))[Kịch bản kiểm thử Vietphys Studio #h(1fr) Bản dùng: ............ Ngày: ............])
#set text(font: "Arial", size: 9.5pt, lang: "vi")
#set par(leading: 0.55em)
#let navy = rgb("#1D3B7A")
#show heading.where(level: 1): it => block(above: 16pt, below: 8pt, sticky: true, text(size: 13pt, fill: navy, it.body))
#show raw: it => box(fill: luma(240), inset: (x: 3pt), outset: (y: 2pt), radius: 2pt, text(font: "Consolas", size: 8.5pt, it))
#let k(x) = box(stroke: 0.5pt + luma(150), inset: (x: 3pt), outset: (y: 2pt), radius: 2pt, text(size: 8.5pt, x))
#let o = box(width: 10pt, height: 10pt, stroke: 0.8pt + luma(90), radius: 1.5pt)
#let bang(..rows) = table(
  columns: (1.05cm, 1.15fr, 1fr, 0.75cm), inset: (x: 5pt, y: 5pt), stroke: 0.4pt + luma(190),
  align: (center + horizon, left + horizon, left + horizon, center + horizon),
  fill: (_, y) => if y == 0 { navy } else if calc.odd(y) { none } else { rgb("#F6F8FC") },
  table.header(..([Mã], [Làm], [Phải thấy], [Đạt]).map(x => text(fill: white, weight: "bold", x))),
  ..rows.pos().map(((ma, lam, thay)) => ([*#ma*], lam, thay, o)).flatten())

#align(center)[
  #text(size: 19pt, weight: "bold", fill: navy)[KỊCH BẢN KIỂM THỬ VIETPHYS STUDIO]
  #v(-4pt)
  #text(fill: luma(90))[Làm lần lượt từ trên xuống. Khớp cột “Phải thấy” thì đánh dấu; không khớp thì ghi vào bảng lỗi cuối tài liệu.]
]

#block(fill: rgb("#FFF8EA"), stroke: 0.6pt + rgb("#E5C98F"), radius: 5pt, inset: 9pt, width: 100%)[
  *Trong thư mục `vietphys-studio\kiem-thu`:* `mau-day-du.vps` là tài liệu mẫu; `mau-day-du.pdf` (học sinh) và `mau-day-du-giao-vien.pdf` là đích cần dựng lại; `tep-phu` có ảnh và đề văn bản để nhập. \
  *Ba mức:* phần 1 – 3 (khoảng 20 phút) là phải thử; phần 4 – 8 (khoảng 60 phút) dựng lại toàn bộ mẫu; phần 9 – 10 là tình huống khó.
]

= 1. Gõ tiếng Việt (quan trọng nhất, chưa ai thử bằng bộ gõ thật)
Mở *Tệp → Tài liệu trống*, bật Unikey hoặc bộ gõ của Windows, thử cả Telex và VNI.
#bang(
  ([1.1], [Gõ nhanh: “Trường Trung học phổ thông Nguyễn Thượng Hiền, quận Tân Bình”.], [Dấu đúng, không mất chữ, không lặp chữ.]),
  ([1.2], [Gõ liên tục 5 dòng, *không dừng*, trong lúc trang đang dựng lại.], [Con trỏ không nhảy, chữ không bị nuốt.]),
  ([1.3], [Quay lại giữa một từ, sửa dấu: “hoa” thành “hóa”, “nghiêng” thành “nghiễng”.], [Chỉ từ đó đổi.]),
  ([1.4], [Gõ trong đề, phương án, lời giải của một câu trắc nghiệm.], [Như trên.]),
  ([1.5], [Gõ trong ô tiêu đề bài học, chú thích hình, ô Nguồn của câu hỏi.], [Như trên.]),
  ([1.6], [Gõ `$v = s/t$` giữa câu khi bộ gõ đang bật.], [Thành công thức ngay khi gõ dấu `$` thứ hai.]),
)

= 2. Soạn trên trang thật
Mở *Tệp → Mở* rồi chọn `mau-day-du.vps`.
#bang(
  ([2.1], [So từng trang với `mau-day-du.pdf`.], [Giống hệt. Không có khối đỏ báo lỗi.]),
  ([2.2], [Bấm vào đoạn A4.], [Đoạn mở tại chỗ, vạch vàng bên trái, con trỏ gần chỗ bấm.]),
  ([2.3], [Gõ thêm vài chữ, đợi dòng “đang dựng” tắt, nhấn #k[Esc].], [Trang thật hiện chữ mới, các đoạn sau dời đúng.]),
  ([2.4], [Bấm câu E2, rồi bấm câu E5, rồi E9.], [Mỗi lần chỉ một câu mở; chỗ vừa bấm không nhảy đi nơi khác.]),
  ([2.5], [Bấm giữ rồi kéo bôi đen trong một đoạn chưa mở.], [Bôi đen được ngay.]),
  ([2.6], [Dùng #k[↑] #k[↓] đi qua nhiều khối.], [Khối đang có con trỏ tự mở, khối cũ đóng lại.]),
  ([2.7], [Nhấp đúp vào đầu trang, rồi vào chân trang.], [Mở hộp Tùy chọn đúng mục.]),
  ([2.8], [Bấm tên câu ở khung Cấu trúc bên trái.], [Cuộn tới và mở đúng câu.]),
  ([2.9], [Chuyển Học sinh / Giáo viên.], [Giáo viên: khoanh đáp án và có lời giải. Học sinh: không lộ.]),
  ([2.10], [*Xem → Song song*, rồi *Trang thật*.], [Hai kiểu đổi qua lại, không mất nội dung.]),
  ([2.11], [Thu phóng bằng thanh trượt góc dưới phải.], [Chữ vẫn nét, trang không lệch.]),
)

= 3. Lưu, khôi phục, hoàn tác
#bang(
  ([3.1], [Sửa mẫu, #k[Ctrl+Z] nhiều lần, #k[Ctrl+Y].], [Lùi, tiến đúng từng bước; lùi hết vẫn còn tài liệu gốc.]),
  ([3.2], [*Lưu thành* tên khác, đóng app, mở lại.], [Nội dung và tùy chọn y nguyên; tệp có trong Gần đây.]),
  ([3.3], [Sửa rồi bấm X đóng app.], [Hỏi Lưu / Không lưu / Hủy; Hủy thì ở lại.]),
  ([3.4], [Sửa, đợi 20 giây, tắt app bằng Task Manager, mở lại.], [Có dòng “Bản chưa lưu…”, bấm Khôi phục lấy lại được.]),
  ([3.5], [Nhấp đúp một tệp `.vps` trong Explorer (sau khi cài).], [App mở đúng tệp.]),
)

= 4. Dựng lại mẫu: văn bản và công thức (mã A, B)
Tạo *Tài liệu trống*, dựng lại theo `mau-day-du.pdf`. Mã trùng mã ghi trong mẫu.
#bang(
  ([A0], [*Chèn → Chương*, *Bài học*; gõ số, tên, phụ đề. *Bố cục → Mục lục đầu tài liệu*.], [Banner và mục lục đúng mẫu.]),
  ([A1], [Dòng định dạng: đậm, nghiêng, gạch chân, gạch ngang, chỉ số, tô nền, màu, cỡ 18, font Arial.], [Đúng như mẫu.]),
  ([A2–A4], [Căn giữa, căn phải, căn đều.], [Đúng.]),
  ([A5], [Gõ 5 dấu cách liền, ngoặc kép, và dãy kí tự đặc biệt.], [Đủ 5 dấu cách; ngoặc tự cong; kí tự ra y nguyên, không báo lỗi.]),
  ([A6], [Nhấn #k[Enter] hai lần để bỏ hai dòng trống.], [Đúng hai dòng trống trên trang.]),
  ([A7], [Gõ dòng bắt đầu bằng `2024.` và dòng bắt đầu bằng `=`.], [Không biến thành danh sách hay tiêu đề.]),
  ([A8], [Danh sách chấm và số; #k[Tab] để lồng; đổi kiểu `a)`, `i)`.], [Đúng cấp và kiểu.]),
  ([B1], [Gõ `$v = s/t$`, `$arrow(F) = m arrow(a)$` (kiểu Typst).], [Thành công thức.]),
  ([B2], [Gõ `$\frac{1}{2}mv^2$`, `$\sqrt{2gh}$` (kiểu LaTeX).], [Thành công thức.]),
  ([B3], [#k[Ctrl+M], gõ trực quan `1/2` rồi `mv^2`; thử bảng Đơn vị và Vật lí 12.], [Ra phân số, mũ; chèn được từ bảng.]),
  ([B4], [*Chèn → Riêng dòng*; nhập hệ phương trình bằng thẻ LaTeX.], [Căn giữa, có ngoặc nhọn.]),
  ([B5], [Bấm công thức có sẵn để sửa, chuyển ba thẻ Trực quan / LaTeX / Typst.], [Nội dung giữ nguyên khi chuyển.]),
)

= 5. Dựng lại mẫu: hộp, bảng, hình (mã C, D)
#bang(
  ([C1–C5], [Chèn đủ 5 loại hộp; đổi loại bằng ô chọn trên hộp.], [Đúng kiểu từng hộp.]),
  ([C6], [Bảng 4 × 3; bôi đen 2 ô rồi *Bảng → Gộp ô* (gộp cột, gộp hàng).], [Đúng mẫu.]),
  ([C7], [*Hai cột*, *Đường kẻ*, *Ngắt trang* (#k[Ctrl+Enter]).], [Đúng mẫu.]),
  ([D1], [*Hình → Ảnh từ máy* → `tep-phu\anh-thu.png`; kéo 45%; chú thích; đánh số.], [“Hình 1: …” tự đánh số.]),
  ([D2], [*Hình* → nhóm Cơ học → Vật trượt trên mặt nghiêng → Chèn.], [“Hình 2: …”.]),
  ([D3], [*Hình* → tìm “song dung” → Sóng dừng trên dây; cỡ 80%; nút Căn phải.], [Hình nhỏ, nằm bên phải.]),
  ([D4], [*Chèn → Mã Typst*: `#rect[Thử]`.], [Hiện khung chữ.]),
  ([D5], [Kiểu Mục 1, Mục 2, Mục 3.], [Đánh số 4, 4.1, 4.1.1 như mẫu.]),
)

= 6. Bảng vẽ
#bang(
  ([6.1], [*Hình → Vẽ mới*, phím #k[N], vẽ tay: đoạn thẳng, hình tròn, chữ nhật, tam giác.], [Nét được nắn thành hình chuẩn; bên phải hiện kết quả thật.]),
  ([6.2], [Tắt *Tự nắn hình*, vẽ một đường lượn sóng; đổi màu, độ dày.], [Giữ dáng nét, đường mượt.]),
  ([6.3], [Phím #k[E], quét qua một hình; rồi hoàn tác.], [Hình bị xóa, hoàn tác lấy lại.]),
  ([6.4], [Thêm đồ thị `f(x)`, mũi tên, chữ, một mẫu ở Thư viện vật lý.], [Kết quả bên phải khớp bảng vẽ.]),
  ([6.5], [*Đưa vào tài liệu*; nhấp đúp hình để sửa lại.], [Mở lại đúng hình, sửa xong thay hình cũ.]),
  ([6.6], [*Lưu thư viện*; mở *Hình* → nhóm Của tôi.], [Thấy hình vừa lưu, chèn lại được.]),
  ([6.7], [Vẽ dở rồi bấm *Hủy*.], [Hỏi có bỏ thay đổi không.]),
)

= 7. Dựng lại mẫu: câu hỏi (mã E)
#bang(
  ([E1–E4], [Bốn câu trắc nghiệm; chọn đáp án bằng cách bấm chữ cái; đặt mức độ, nguồn.], [Tự chia 4, 2, 1 cột như mẫu.]),
  ([E5–E7], [Gắn hình cho câu hỏi; nút tùy chọn câu: phải / trái / dưới, cỡ hình, cạnh cả phương án.], [Đúng vị trí như mẫu.]),
  ([E8], [Đặt con trỏ vào từng phương án rồi chèn hình.], [Bốn hình cạnh A, B, C, D.]),
  ([E9–E10], [Đúng/Sai; bấm Đ hoặc S; nhấn #k[Enter] thêm ý thứ năm.], [Bảng 4 ý và 5 ý.]),
  ([E11–E12], [Trả lời ngắn; đáp số; đổi thành 6 ô.], [Số ô đúng; bản giáo viên hiện đáp số.]),
  ([E13–E14], [Tự luận: điểm, tiền tố Bài, 3 và 8 dòng kẻ, không ngắt trang.], [Đúng mẫu.]),
  ([E15], [Hướng dẫn: bỏ tích “Đánh số câu lại từ 1”.], [Câu sau đếm tiếp.]),
  ([E16], [Đổi dạng một câu trắc nghiệm sang Đúng/Sai rồi đổi lại.], [Nội dung các ý còn nguyên.]),
  ([E17], [Nhân đôi, lên, xuống, xóa, kéo một câu.], [Số câu tự cập nhật.]),
  ([E18], [*Bảng đáp án*; tích *Lời giải ở cuối*.], [Đáp án và lời giải đủ câu.]),
)

= 8. Thiết kế, nhập, xuất
#bang(
  ([8.1], [Thử cả 8 màu, từng mẫu đầu trang, chân trang, tiêu đề.], [Trang đổi ngay, không báo lỗi.]),
  ([8.2], [*Bố cục*: khổ A5, lề, cỡ chữ, giãn dòng; trả lại A4.], [Dàn trang theo.]),
  ([8.3], [*Câu hỏi → Nhập từ văn bản*: dán nội dung `tep-phu\de-van-ban.txt`.], [Báo 5 câu: 2 trắc nghiệm, 1 đúng/sai, 1 trả lời ngắn, 1 tự luận.]),
  ([8.4], [*Nhập tệp .typ*: `du-an/bt-vat-ly-12\30-cau-d-s-klt-01.typ` và `du-an/sbt-vat-li-10\chuong-02-dong-luc-hoc\bai-10.typ`.], [30 câu và 35 câu, có hình.]),
  ([8.5], [Chép một đoạn có đậm, màu, bảng từ Word rồi dán.], [Giữ đậm, nghiêng, màu, bảng, danh sách. Công thức của Word chưa giữ được.]),
  ([8.6], [*Khung đề 2025*.], [18 trắc nghiệm, 4 đúng/sai, 6 trả lời ngắn.]),
  ([8.7], [*Xuất bản → Cả hai bản*.], [Hai PDF giống trang đang xem.]),
  ([8.8], [*Word giáo viên*, mở bằng Word, bấm vào một công thức.], [Công thức sửa được; hình là ảnh; bố cục đơn giản hơn PDF.]),
  ([8.9], [*Trộn đề* với mã 201, 202, mở tệp đáp án bằng Excel.], [Hai PDF khác thứ tự, đáp án khớp. Câu “Cả A và B…” không đảo phương án.]),
  ([8.10], [*Lưu .typ*.], [Có tệp `.typ` và thư mục `assets`.]),
)

= 9. Mẫu và thư viện
#bang(
  ([9.1], [*Tệp → Lưu làm mẫu*, rồi tạo mới từ mẫu đó.], [Mẫu có ảnh thu nhỏ, mở ra đúng.]),
  ([9.2], [*Cài đặt → Chọn thư mục* `E:\vietphys-typst`, sửa một màu trong `themes\theme_colors.typ`, *Nạp lại mẫu*.], [Trang đổi theo, không phải cài lại. (Nhớ trả lại màu.)]),
  ([9.3], [Lưu làm mẫu, tích *Đưa vào bộ mẫu vietphys*.], [Có tệp trong `vietphys-studio\library\templates`.]),
)

= 10. Tình huống khó
#bang(
  ([10.1], [Gõ công thức thiếu ngoặc: `$sqrt(2$`, `$(a+b$`.], [Không làm hỏng cả trang.]),
  ([10.2], [Mã Typst sai: `#khong-co-ham()`.], [Chỉ khối đó đỏ, phần khác vẫn dựng; bấm dòng lỗi nhảy tới khối; xuất PDF bị chặn và báo rõ.]),
  ([10.3], [Mở PDF vừa xuất bằng Foxit/Acrobat rồi xuất đè.], [Báo tệp đang mở, không treo (trình xem không khóa tệp thì xuất được bình thường).]),
  ([10.4], [#k[Ctrl+F] tìm chữ nằm ở trang khác; thay hết.], [Nhảy tới và mở đúng khối.]),
  ([10.5], [#k[Ctrl+A], đổi font, #k[Esc].], [Cả tài liệu đổi.]),
  ([10.6], [Dán ảnh chụp màn hình bằng #k[Ctrl+V]; kéo thả ảnh từ Explorer.], [Ảnh vào tài liệu.]),
  ([10.7], [Nhập `du-an/sbt-vat-li-10\de-kiem-tra\kiem-tra-gk-i.typ` (200 câu), gõ ở giữa.], [Gõ mượt; trang cập nhật sau vài giây.]),
  ([10.8], [Rút mạng rồi soạn, xuất.], [Chạy bình thường.]),
)

= Ghi lỗi
#table(columns: (1.3cm, 1fr, 1fr, 2.6cm), rows: (auto, ..(1.25cm,) * 8), inset: 6pt, stroke: 0.4pt + luma(170),
  ..([Mã], [Đã làm gì], [Thấy gì (kèm ảnh chụp nếu được)], [Nặng / nhẹ]).map(x => text(weight: "bold", x)),
  ..([],) * 32)
Khi báo lỗi, gửi kèm tệp `.vps` đang mở là tôi dựng lại được đúng tình huống.
