// HƯỚNG DẪN SỬ DỤNG VIETPHYS STUDIO
// Biên dịch từ gốc kho: typst compile --root . vietphys-studio/huong-dan/huong-dan-su-dung.typ
// Ảnh trong hinh/ chụp tự động từ app; vị trí các số đánh dấu nằm trong hinh/danh-dau.json.
#import "../../vietphys.typ": *

#let mau = rgb("#1D3B7A")
#show: vp-page-setup.with(
  margin: (x: 1.9cm, top: 2.5cm, bottom: 2.2cm),
  theme-color: mau,
  font: "Arial", font-size: 10pt, leading: 0.72em,
  heading-theme: vp-heading-theme-modern.with(font: "Arial"),
  header: vp-header-modern(title: "VIETPHYS STUDIO 0.2", subtitle: "Hướng dẫn sử dụng", icon: "book-open", color: mau),
  footer: vp-footer-kage-enso(title: "VIETPHYS STUDIO", slogan: "Soạn tài liệu Vật lí như dùng Word", color: mau, icon: "shuriken", divider: "line", page-format: "1 / total"),
)
#set text(lang: "vi")
#set par(justify: true)
#set heading(numbering: "1.1")

// Ảnh chụp: hinh(ten) đọc ảnh và các mốc đánh số đã ghi lúc chụp.
#let _moc = json("hinh/danh-dau.json")
#let hinh(ten, width: 100%) = { let m = _moc.at(ten, default: (size: none, marks: ())); vp-screenshot(image("hinh/" + ten + ".png"), size: m.size, marks: m.marks, width: width) }

// ============================================================================
// BÌA
// ============================================================================
#page(header: none, footer: none, margin: (x: 2cm, y: 2.2cm))[
  #v(1.2cm)
  #text(font: "Arial", size: 11pt, weight: "bold", fill: mau.lighten(25%), tracking: 0.12em)[TÀI LIỆU HƯỚNG DẪN]
  #v(0.2cm)
  #text(font: "Arial", size: 34pt, weight: "bold", fill: mau)[Vietphys Studio]
  #v(-0.3cm)
  #text(font: "Arial", size: 15pt, fill: luma(35%))[Soạn đề, tài liệu dạy học và văn bản — xuất PDF, Word]
  #v(0.5cm)
  #line(length: 3.5cm, stroke: 3pt + rgb("#E8590C"))
  #v(0.7cm)
  #hinh("03-giao-dien")
  #v(0.8cm)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6cm,
    ..(([Làm quen], [Cài đặt, giao diện, hai kiểu soạn]), ([Soạn thảo và câu hỏi], [Chữ, công thức, hình, bảng, 4 dạng câu, kho, ma trận, trộn đề]), ([Tài liệu thường dùng], [Từng bước soạn đề kiểm tra, ôn tập, chuyên đề HSG, sách bài tập, văn bản…])).map(((a, b)) =>
      block(width: 100%, inset: (left: 9pt, y: 4pt), stroke: (left: 2.5pt + mau))[#text(weight: "bold", fill: mau, a) \ #text(size: 9pt, fill: luma(35%), b)]))
  #v(1fr)
  #text(size: 9pt, fill: luma(45%))[Phiên bản 0.2.0 · Ảnh minh họa chụp trực tiếp từ phần mềm.]
]

#outline(title: [Mục lục], depth: 2, indent: auto)
#pagebreak()

// ============================================================================
= Làm quen với Vietphys Studio
// ============================================================================

Vietphys Studio là phần mềm soạn tài liệu kiểu Microsoft Word dành cho giáo viên Vật lí. Bạn gõ, chèn công thức, hình, bảng, câu hỏi như trong Word; phần mềm dựng trang bằng gói *vietphys* (Typst) nên tài liệu luôn đẹp, đánh số tự động và xuất được cả *bản học sinh* lẫn *bản giáo viên* từ cùng một nội dung.

#vp-callout(kind: "insight", title: [Soạn một lần, dùng nhiều nơi])[
  Một tài liệu gồm *nội dung* (chữ, câu hỏi, lời giải) và *định dạng* (mẫu trang, màu, đầu trang…). Hai phần tách riêng: đổi mẫu không mất nội dung; câu hỏi lưu vào kho dùng lại cho đề khác; một tệp xuất ra PDF học sinh, PDF giáo viên, Word, nhiều mã đề.
]

== Có gì mới trong bản này <moi>

Đã sửa bảng Word có chiều cao hàng tối thiểu khi qua trang để chữ không đè hàng sau; giữ tùy chọn không ngắt từng hàng khi nhập và xuất Word. Nhãn viết dạng `*chữ đậm*` trên bảng vẽ hiển thị đậm, không hiện dấu sao.

#vp-table(columns: (auto, 1fr, auto), header: ([Tính năng], [Dùng thế nào], [Xem]), style: "lines",
  [*Bảng vẽ như phần mềm vẽ*], [Khung biến đổi (kéo co giãn, xoay), Shift/Alt, chuột phải, nhóm, ghép hình (hợp, trừ, giao), gạch chéo, căn hàng, *Mẫu của tôi*; gần 50 vật mẫu mới (cơ, nhiệt, điện, quang, hạt nhân, lượng tử, toán)], [@bang-ve],
  [*Gõ công thức siêu nhanh*], [Gõ `$` là vào công thức, `$` hoặc Enter là ra; `$$` hoặc Ctrl+Shift+M: riêng dòng; bôi đen chữ + Ctrl+M: chữ thành công thức; thẻ *Gần đây*, *★ Của tôi*; gõ tắt `->`, `>=`, `~~`…], [@cong-thuc],
  [*Biểu tượng*], [Chèn → *Biểu tượng*: gần 2.000 biểu tượng Font Awesome trong dòng chữ, tìm bằng tiếng Việt, chọn màu, cỡ], [@bieu-tuong],
  [*Ribbon tự co*], [Cửa sổ hẹp: nhóm lệnh tự chuyển nút nhỏ rồi thu thành nút *tên nhóm ▾* — không phải kéo ngang], [@giao-dien],
  [*Thấy đủ mọi thứ sẽ in*], [Đầu/chân trang hiện mờ trong khung soạn (nhấp đúp để sửa); bảng đáp án, lời giải gom, mục lục là khối thật trong bài; Thuộc tính *Chia cột*], [@thay-du],
  [*Công cụ khối gọn*], [Thanh công cụ câu hỏi, hộp, hình chỉ hiện khi bấm vào khối; muốn hiện khi rê chuột: Xem → *Hiện khi rê chuột*], [@thay-du],
  [*Thẻ Tham chiếu*], [Mục lục, danh mục hình/bảng, chú thích, tham chiếu chéo, trích dẫn, tài liệu tham khảo (APA, IEEE…)], [@tham-chieu],
  [*Lệnh Typst*], [Gần 50 lệnh Typst (khung, lưới, xoay, hình khối, dòng chấm, ma trận…) điền bằng biểu mẫu, xem trước ngay], [@lenh-typst],
  [*Mở tệp Typst bất kì*], [Tệp .typ không dùng vietphys mở ra giữ nguyên trình bày, xuất giống hệt PDF gốc], [@nhap],
  [*Bảng như Word*], [Kéo đường kẻ, nét viền (kiểu, độ dày, màu), tô nền, nhân đôi hàng/cột, menu chuột phải đầy đủ], [@bang],
)

== Cài đặt

Thư mục `vietphys-studio/release` có hai tệp, chọn *một*:

#vp-table(columns: (auto, 1fr, 1fr), header: ([], [Bản cài đặt `…-cai-dat.exe`], [Bản portable `…-portable.exe`]), style: "lines",
  [Cách dùng], [Chạy tệp, bấm *Tiếp* đến hết. Lần sau mở từ menu Start hoặc biểu tượng ngoài màn hình.], [Chép tệp vào đâu cũng được (kể cả USB), bấm đúp để chạy.],
  [Mở app], [Nhanh.], [Chậm hơn vài giây (tự giải nén mỗi lần mở).],
  [Mở tệp `.vps`], [Bấm đúp tệp là mở.], [Phải mở app rồi chọn *Tệp → Mở…*],
  [Nên dùng khi], [Dùng hằng ngày trên máy của mình.], [Mang sang máy khác, máy không cho cài phần mềm.],
)

*Cập nhật lên bản mới:* với bản cài đặt, chạy tệp cài mới đè lên (không cần gỡ bản cũ); với bản portable, chép tệp mới đè tệp cũ. Cài đặt và kho học liệu của bạn được giữ nguyên.

== Màn hình bắt đầu

Mở app, bạn thấy trang *Tệp* — nơi tạo tài liệu mới, mở tệp cũ và chỉnh cài đặt. Trong khi soạn, bấm nút #box(fill: mau, radius: 3pt, inset: (x: 5pt, y: 2pt), text(fill: white, weight: "bold", size: 0.9em)[Tệp]) ở góc trái để quay lại đây.

#hinh("01-bat-dau")
#vp-legend(
  (1, [*Tạo mới*: chọn mẫu tài liệu (khung bên phải).]),
  (2, [*Mở…*: mở tệp `.vps` đã lưu, tệp Word `.docx` hoặc `.typ`.]),
  (3, [*Gần đây*: các tệp và dự án mở gần đây.]),
  (4, [*Mở dự án…*: mở cả một thư mục tài liệu (sách nhiều chương…), xem @du-an.]),
  (5, [*Nhập tệp .typ*: đọc tài liệu Typst có sẵn thành tài liệu soạn được.]),
  (6, [*Nhập tệp Word*: giữ nguyên trình bày bản Word, hoặc tách câu hỏi nếu là đề thi.]),
  (7, [*Cài đặt*: thư viện vietphys, tên tác giả mặc định.]),
  (8, [*Tài liệu trống*: trang trắng, tự thiết kế từ đầu (#vp-kbd("Ctrl+N")).]),
  (9, [*Ôn tập chương*: tài liệu ôn tập có sẵn khung bài mẫu.]),
  (10, [Các mẫu khác: đề kiểm tra, phiếu bài tập, đề cương, sách bài tập, chuyên đề, bài báo. Mỗi mẫu đã chọn sẵn đầu trang, màu, kiểu đánh số phù hợp.]),
)

#vp-callout(kind: "tip")[Chưa biết chọn mẫu nào? Cứ chọn gần đúng — sau này vào *Tệp → Tạo mới*, bấm *Chỉ lấy định dạng* dưới mẫu khác để đổi giao diện mà *giữ nguyên nội dung*.]

== Cài đặt thư viện

#hinh("02-cai-dat", width: 80%)
#vp-legend(columns: 1,
  (1, [*Thư viện vietphys*: mặc định dùng *Bản đi kèm app*. Nếu máy có thư mục kho `vietphys-typst` (gói đang được phát triển), bấm *Chọn thư mục…* trỏ tới đó để app dùng ngay bản mới nhất của gói, mẫu và hình trong kho — không cần cài lại app. Sửa gói xong bấm *Nạp lại*.]),
  (2, [*Tác giả mặc định*: tên in trên tài liệu mới tạo.]),
)

== Giao diện chính <giao-dien>

Chọn một mẫu (ví dụ *Đề kiểm tra*), app mở màn hình soạn thảo. Bố cục giống Word: dải lệnh (ribbon) ở trên, trang giấy ở giữa, các khung phụ hai bên.

#hinh("03-giao-dien")
#vp-legend(
  (1, [*Lưu* (#vp-kbd("Ctrl+S")), *Hoàn tác* (#vp-kbd("Ctrl+Z")), *Làm lại* (#vp-kbd("Ctrl+Y")).]),
  (2, [Nút *Tệp*: về màn hình bắt đầu — lưu, xuất, mở tệp khác.]),
  (3, [Các *thẻ lệnh*: Trang chủ, Chèn, Câu hỏi, Dạy học, Thiết kế, Bố cục, Tham chiếu, Xuất bản, Xem. Khi con trỏ ở trong bảng có thêm thẻ *Bảng*.]),
  (4, [Chọn *bản xem*: Học sinh (ẩn đáp án, lời giải) hay Giáo viên (hiện đủ).]),
  (5, [*Xuất PDF* nhanh đúng bản đang xem (#vp-kbd("Ctrl+P")).]),
  (6, [*Dải lệnh* của thẻ đang chọn, chia theo nhóm (tên nhóm ở dòng dưới).]),
  (7, [Khung trái: *Cấu trúc* (mục lục để nhảy nhanh tới phần, câu), *Dự án*, *Kho* học liệu.]),
  (8, [*Thước kẻ*: kéo để chỉnh lề trang, thụt lề đoạn như Word.]),
  (9, [*Trang soạn thảo*: gõ trực tiếp trên trang đã dàn đúng như bản in.]),
  (10, [*Thuộc tính*: tùy chỉnh đối tượng đang chọn (đoạn văn, câu hỏi, bảng, hình…).]),
  (11, [*Thanh trạng thái*: số trang, số câu, số chữ, cảnh báo (ví dụ "1 câu chưa có đáp án") và thanh thu phóng.]),
)

*Dải lệnh tự co như Word.* Khi cửa sổ hẹp, các nhóm bên phải tự chuyển nút lớn thành nút nhỏ (biểu tượng + chữ, xếp 3 hàng); vẫn thiếu chỗ thì nhóm thu thành một nút *tên nhóm ▾* — bấm để xổ ra đủ các lệnh của nhóm, bấm lệnh xong tự đóng. Không còn phải kéo ngang dải lệnh. Phóng to cửa sổ là các nhóm hiện lại đầy đủ.

#hinh("32-ribbon-tu-co")

== Hai kiểu soạn: Trang thật và Song song

Thẻ *Xem* có hai kiểu soạn:
- *Trang thật* (mặc định): soạn ngay trên trang do Typst dựng — thấy gì in nấy. Khối đang gõ hiện dạng soạn thảo, gõ xong (bấm ra ngoài hoặc #vp-kbd("Esc")) khối được dựng lại đúng như bản in.
- *Song song*: trang gõ bên trái, bản PDF xem trước bên phải. Hợp khi soạn nhanh nội dung dài, máy yếu, hoặc muốn so bản học sinh và giáo viên.

#hinh("04-song-song")
#vp-legend(
  (1, [Kiểu *Trang thật*.]), (2, [Kiểu *Song song*.]),
  (3, [Trang gõ: chữ, câu hỏi hiện ở dạng soạn thảo.]), (4, [Bản xem trước PDF, tự cập nhật sau vài giây.]),
  (5, [Trạng thái dựng trang, số trang, lật trang, thu phóng bản xem trước.]), (6, [Xem trước bản *Học sinh*.]), (7, [Xem trước bản *Giáo viên*.]),
)

#vp-callout(kind: "tip")[Thẻ *Xem* còn bật/tắt các khung *Cấu trúc*, *Thước*, *Thuộc tính* — tắt bớt khi màn hình nhỏ.]

// ============================================================================
= Soạn thảo nội dung <soan-thao>
// ============================================================================

Gõ chữ trên trang như Word. Mọi định dạng (font, cỡ, đậm, màu, căn lề, danh sách…) nằm ở thẻ *Trang chủ*; mọi đối tượng chèn vào (công thức, hình, bảng, hộp, chương, bài…) nằm ở thẻ *Chèn*.

== Thẻ Trang chủ: chữ và đoạn văn

#hinh("05-trang-chu")
#vp-legend(columns: 3,
  (1, [Hoàn tác, làm lại.]), (2, [Font, cỡ chữ, xóa định dạng; đậm, nghiêng, gạch chân, gạch ngang, chỉ số dưới/trên, *tô nền chữ* (highlight), *màu chữ*.]), (3, [Danh sách chấm, đánh số (chọn kiểu 1. a) A. i)…), tăng/giảm cấp; căn trái, giữa, phải, đều.]),
  (4, [*Kiểu đoạn*: Nội dung, Mục 1–3, Nhãn phần, Phần đề, Hướng dẫn.]), (5, [*Nhãn* trong dòng: NÂNG CAO, MỚI… (bôi đen chữ rồi chọn màu).]), (6, [Chèn công thức (#vp-kbd("Ctrl+M")).]),
  (7, [Chèn hình.]), (8, [Chèn nhanh câu trắc nghiệm, Đúng/Sai.]), (9, [Tìm và thay (#vp-kbd("Ctrl+F"), #vp-kbd("Ctrl+H")).]),
)

#vp-table(columns: (auto, 1fr), header: ([Kiểu đoạn], [Dùng cho]), style: "lines",
  [*Mục 1, 2, 3*], [Tiêu đề các cấp — tự đánh số theo mẫu, tự vào *Mục lục* và khung *Cấu trúc*.],
  [*Nhãn phần*], [Nhãn lớn của một phần trong bài (I. Kiến thức cơ bản…).],
  [*Phần đề*], [Tên phần trong đề: PHẦN I. Trắc nghiệm nhiều phương án…],
  [*Hướng dẫn*], [Dòng hướng dẫn làm bài in nghiêng; bật *Đánh số câu lại từ 1* (thẻ Câu hỏi) để phần sau đánh số lại từ Câu 1.],
)

#vp-callout(kind: "tip", title: [Gõ nhanh như Word])[
  Gõ `1.` rồi dấu cách ở đầu dòng để bắt đầu danh sách đánh số; gõ `$v = s/t$` để thành công thức trong dòng, `$$…$$` ở dòng trống để thành công thức riêng dòng. Dấu ngoặc kép tự đổi thành “…”.
]

*Thụt lề, khoảng cách đoạn.* Đặt con trỏ trong đoạn, chỉnh ở khung *Thuộc tính → Đoạn văn* (hình ở mục Giao diện chính, số 10): căn lề, thụt trái/phải, dòng đầu (số âm = thụt treo), khoảng trước/sau đoạn, giãn dòng, chữ hoa đầu đoạn. Hoặc kéo các tam giác trên *thước kẻ*; kéo vùng xám hai đầu thước để đổi lề trang (giữ #vp-kbd("Alt") để chỉnh mịn, bấm đúp thước để mở tùy chọn trang).

== Thẻ Chèn

#hinh("06-chen-1", width: 62%)
#hinh("06-chen-2")
#vp-legend(columns: 3,
  (1, [*Chương*, *Bài học* (banner có số tự động), *Nhãn phần*, *Hướng dẫn*.]), (2, [Công thức *trong dòng* hoặc *riêng dòng*.]), (3, [Hình: vẽ mới, hình mẫu, ảnh, mã Typst.]),
  (4, [*Hộp kiến thức*: Định nghĩa, Định lí, Ghi chú, Lưu ý, Giấy nhớ.]), (5, [*Ôn tập*: Yêu cầu cần đạt, Ghi nhớ, Lỗi thường gặp, Khung nhấn, Ví dụ có lời giải, Khung bài ôn tập.]), (6, [*Bảng* (kéo chọn số hàng × cột), *Hai cột*.]),
  (7, [*Kiểu Word*: ô đánh dấu ☐/☑, chú thích chân trang, chữ hoa đầu đoạn, mục lục, chia cột văn bản, trang ngang.]), (8, [*Văn bản*: Quốc hiệu, Chữ ký, Khung mục, Sơ đồ khối.]), (9, [Ngắt trang (#vp-kbd("Ctrl+Enter")), đường kẻ, mã Typst tự viết.]),
)

Mỗi hộp, khối sau khi chèn có thanh công cụ nhỏ (đổi loại hộp, đổi màu, chọn *hiện ở bản nào*: mọi bản, chỉ giáo viên, chỉ học sinh; xóa). Cùng các tùy chọn đó ở khung *Thuộc tính*.

== Công thức <cong-thuc>

Bấm #vp-kbd("Ctrl+M") (hoặc *Chèn → Trong dòng / Riêng dòng*). Hộp soạn công thức hiện ngay dưới con trỏ:

#hinh("07-cong-thuc")
#vp-legend(
  (1, [Ba cách nhập: *Trực quan* (gõ như MathType: `/` thành phân số, `^` lên mũ, `_` chỉ số), *LaTeX* (`\frac{s}{t}`), *Typst* (`s/t`).]),
  (2, [Ô soạn: thấy ngay công thức.]),
  (3, [Nhóm kí hiệu: cấu trúc, giải tích, chữ Hi Lạp, quan hệ, *đơn vị*, và *công thức Vật lí 10, 11, 12* soạn sẵn.]),
  (4, [Bấm một kí hiệu để chèn vào chỗ con trỏ trong công thức.]),
  (5, [#vp-kbd("Enter"): xong; #vp-kbd("Esc"): đóng. Bấm vào công thức trên trang để sửa lại.]),
)

*Cách nhanh nhất* (không cần chuột):
- Gõ #vp-kbd("$") giữa đoạn văn: vào ô công thức ngay; gõ công thức rồi #vp-kbd("$") (hoặc #vp-kbd("Enter")) là ra, gõ tiếp chữ. Ví dụ gõ liền: `Vận tốc $v=s/t$ với…`. Dấu `$` dính sau số (`5$`) vẫn là chữ.
- Gõ #vp-kbd("$") #vp-kbd("$") (hai lần): công thức *riêng dòng*; xong thì con trỏ xuống dòng dưới. Hoặc #vp-kbd("Ctrl+Shift+M").
- *Bôi đen* chữ đã gõ (vd `F = m a`, `\frac{1}{2}mv^2`) rồi #vp-kbd("Ctrl+M"): chữ đó thành công thức.
- Gõ tắt trong ô: `/` phân số, `^` mũ, `_` chỉ số, `->` →, `=>` ⇒, `>=` ≥, `<=` ≤, `!=` ≠, `~~` ≈, `+-` ±, `xx` ×, `**` ·, `deg` °, `vec` vectơ, `sqrt` căn, `abs` trị tuyệt đối, `alpha`, `omega`… chữ Hi Lạp.
- Thẻ *Gần đây* tự nhớ 30 công thức vừa gõ; nút ☆ lưu công thức hay dùng vào thẻ *Của tôi* — chèn lại bằng một cú bấm. Nút *⇄ Riêng dòng / Trong dòng* đổi kiểu công thức.

#hinh("35-cong-thuc-nhanh", width: 70%)

== Hình vẽ và ảnh

*Vẽ hình mới*: bấm *Vẽ hình* (Trang chủ hoặc Chèn, phím #vp-kbd("Ctrl+Alt+G")) — bảng vẽ lớn mở ngay, vẽ bằng bút tay (tự nắn thành đoạn thẳng, đường tròn…) hoặc bằng công cụ vật lí, xem trước kết quả Typst bên phải, rồi bấm *Đưa vào tài liệu*: hình nằm ở chỗ con trỏ. Muốn sửa: nhấp đúp vào hình, hoặc chọn hình rồi bấm nút *Sửa trên bảng vẽ* — mọi nét vẫn kéo, đổi màu, xóa được.

*Hình mẫu* mở thư viện hình:

#hinh("08-hop-hinh", width: 92%)
#vp-legend(
  (1, [*Vẽ mới*: mở bảng vẽ — kéo thả vật, lò xo, ròng rọc, vectơ lực… rồi chèn.]), (2, [*Ảnh từ máy* (hoặc kéo thả tệp ảnh vào nút này).]),
  (3, [*Mã Typst*: dán mã CeTZ/Typst tự viết.]), (4, [Tìm hình mẫu theo tên.]),
  (5, [Nhóm hình mẫu: cơ học, nhiệt – điện – từ, quang hình, sóng, *Của tôi*…]), (6, [Bấm chọn một hình (bấm đúp để chèn luôn).]),
  (7, [Xem trước, chỉnh *cỡ hình*; hình kéo thả có nút *Sửa trên bảng vẽ*.]), (8, [*Chèn*.]),
)
Hình trên trang có chú thích, ô *đánh số* hình tự động, thanh kéo cỡ hình. Hình kèm câu hỏi chèn bằng nút *Thêm hình* ở khung Thuộc tính của câu (xem @cau-hoi).

=== Bảng vẽ: thao tác như phần mềm vẽ <bang-ve>

#hinh("37-bang-ve", width: 100%)

*Ghép hình một bài toán*: *Thư viện vật lý* (góc trên) có gần 150 vật mẫu chia theo chủ đề — cơ (vật nặng, lò xo, ròng rọc, mặt phẳng nghiêng, tường, trần, sàn gạch chéo…), nhiệt (xilanh, áp kế, nhiệt lượng kế), điện – từ (tụ, bóng đèn, nam châm, thanh ray…), quang (tia sáng, gương, thấu kính, kính lúp), hạt nhân (tia α, β, γ, phân hạch), *Lượng tử* (photon, tế bào quang điện, mẫu Bohr, quang phổ) và *Toán học* (thước đo góc, êke, compa, đường tròn lượng giác, trục số, giấy kẻ ô). Gõ tên không dấu để tìm (vd `lo xo`), bấm mẫu rồi bấm lên bảng để đặt.

#vp-table(columns: (auto, 1fr), header: ([Muốn], [Làm]), style: "lines",
  [Phóng to, thu nhỏ, xoay], [Chọn vật → kéo 8 ô vuông của *khung biến đổi*; kéo chấm tròn phía trên để xoay. Giữ *Shift*: giữ tỉ lệ, xoay từng 15°; giữ *Alt*: co giãn quanh tâm.],
  [Vẽ đường thẳng đẹp], [Giữ *Shift* khi vẽ: góc tròn 15° (ngang, dọc, 45°…); hình chữ nhật, elip thành vuông, tròn.],
  [Chọn vật nằm chồng lên nhau], [*Alt + bấm* nhiều lần: lần lượt chọn vật bên dưới; hoặc *chuột phải* → danh sách *Các vật tại đây*.],
  [Chọn nhiều vật], [*Shift + bấm* thêm/bớt từng vật, hoặc kéo khung trên chỗ trống.],
  [Dịch chuyển chính xác], [Phím mũi tên (0,1 đơn vị), *Shift* + mũi tên (1 đơn vị); kéo vật kèm *Shift*: chỉ đi ngang hoặc dọc.],
  [Gộp vật thành một khối], [*Ctrl+G* (Nhóm) — bấm một phần là chọn cả nhóm; *Ctrl+Shift+G* bỏ nhóm; *Ctrl + bấm*: chọn riêng một vật trong nhóm.],
  [Cắt, ghép hình kín], [Chọn các hình → thanh *Sắp xếp*: *Hợp*, *Trừ* (hình dưới cùng trừ các hình nằm trên — vd vành khuyên, chữ U), *Giao*, *Loại trừ*. Hình ghép tô màu, *gạch chéo* được.],
  [Gạch chéo mặt đất, mặt tường], [Nhanh nhất: mẫu *Mặt sàn*, *Trần treo*, *Tường bên trái* (kéo dài, xoay tùy ý). Tự vẽ: đa giác kín → khung trái *Gạch vùng đa giác* (khoảng cách, góc, hai hướng); hình ghép → ô *Gạch* trên thanh Sắp xếp.],
  [Lật, xoay 90°, căn hàng], [Thanh *Sắp xếp*: ⇋ lật ngang, ⇵ lật dọc, ↺90°, *Căn…* (trái, giữa, phải, trên, dưới, chia đều).],
  [Sao chép], [*Ctrl+C*, *Ctrl+V*, *Ctrl+D* (nhân bản), *Ctrl+X*.],
  [Kéo khung nhìn], [Giữ *Space* rồi kéo, hoặc kéo bằng chuột giữa; con lăn để phóng to.],
  [Dùng lại hình tự ghép], [Chọn cả cụm → *★ Lưu mẫu* (hoặc chuột phải → *Lưu vào Mẫu của tôi…*), đặt tên. Lần sau: *Thư viện vật lý* → chủ đề *Mẫu của tôi* → bấm để chèn (chèn vào thành một nhóm).],
)
Đường cong, cung tròn, kí hiệu góc, đồ thị hàm số nằm ở các nút *Đường*, *Chú thích*, *Đồ thị* trên thanh công cụ; nét, kiểu nét, màu nét, màu tô chỉnh ở thanh ngay dưới. Mọi thao tác kéo chỉ tính *một lần hoàn tác* (Ctrl+Z).

== Biểu tượng (icon) <bieu-tuong>

*Chèn → Biểu tượng* (hoặc gõ `/bieu tuong`, chuột phải → *Chèn đối tượng → Biểu tượng…*) mở bảng gần 2.000 biểu tượng Font Awesome có sẵn trong app: bút, sách, nguyên tử, nam châm, đúng/sai, cảnh báo, mũi tên, đồng hồ, cúp, logo YouTube, Facebook…

#hinh("33-bieu-tuong", width: 88%)

- Ô tìm hiểu cả tiếng Việt: gõ `nam châm`, `bút`, `đúng`, `cảnh báo`, `thí nghiệm`… (hoặc tên tiếng Anh: `magnet`, `pen`, `check`).
- Nhóm *Thường dùng* (biểu tượng hay dùng trong dạy học), *Đặc*, *Viền*, *Thương hiệu*.
- Chọn *kiểu* (đặc / viền nếu có), *cỡ* (mặc định theo cỡ chữ), *màu* — xem trước ở bên phải; *Chèn* (hoặc nhấp đúp vào biểu tượng).

Biểu tượng nằm *trong dòng chữ* như một kí tự: gõ tiếp, xóa, sao chép như chữ. Nhấp đúp vào biểu tượng trên trang để đổi; chọn nó để chỉnh màu, cỡ ở bảng Thuộc tính. Bản PDF in đúng biểu tượng; bản Word dùng font Font Awesome 7 (máy mở tệp cần có font này).

#hinh("36-bieu-tuong-pdf", width: 45%)

== Bảng: gộp ô, tô màu, kẻ viền <bang>

+ *Chèn → Bảng*, rê chuột chọn số hàng × cột rồi bấm.
+ Gõ nội dung từng ô. Khi con trỏ ở trong bảng có thêm thẻ *Bảng* trên dải lệnh.
+ *Gộp ô*: giữ #vp-kbd("Shift") bấm ô đầu và ô cuối (hoặc kéo chuột) để chọn nhiều ô, bấm *Gộp ô*. *Tách ô* để tách lại.
+ Tô nền, căn lề từng ô, kiểu viền: ở khung *Thuộc tính → Bảng*.
+ *Viền từng ô* như Word: chọn ô (kéo chuột để chọn nhiều ô), chọn *Nét viền* (liền, gạch, chấm, gạch chấm; độ dày 0,25–3 pt; màu) rồi bấm *Bảng → Viền ô*: Tất cả, Ngoài, Trong, Không, hoặc bật/tắt từng cạnh Trên, Dưới, Trái, Phải.
+ Thẻ *Bảng* còn có: *Nhân đôi* hàng/cột (chép cả nội dung), *Chọn* hàng/cột/cả bảng, *Tô nền* ô, *Căn ô* 9 vị trí, *Kích thước* (gõ chiều cao hàng, bề rộng cột theo cm; *Đều cột*, *Đều hàng*).
+ *Chuột phải* (ở chữ, trong bảng, trên hình) mở menu như Word: định dạng nhanh, Cắt, Sao chép, Dán, Dán chỉ chữ, các lệnh bảng (chèn, xóa, nhân đôi, gộp/tách ô, viền, tô nền, căn ô, phân bố đều), lệnh hình (sửa, căn, đánh số, xóa), chèn đối tượng.
+ *Kéo đường kẻ*: rê chuột lên đường kẻ dọc (con trỏ ↔) rồi kéo để đổi bề rộng cột — ô bên kia co lại bù, bảng không phình; ô bị kéo hẹp hơn chữ thì chữ tự xuống dòng như Word. Rê lên đường kẻ ngang (con trỏ ↕) rồi kéo xuống để hàng cao hơn. #vp-kbd("Ctrl+Z") để hoàn tác.

#hinh("10-bang")
#vp-legend(columns: 3,
  (1, [Thẻ *Bảng* (chỉ hiện khi con trỏ trong bảng).]), (2, [Chèn hàng trên/dưới, xóa hàng.]), (3, [Chèn cột trái/phải, xóa cột.]),
  (4, [*Gộp ô*, tách ô, bật/tắt hàng tiêu đề.]), (5, [Bảng màu theo chủ đề, không viền, căn giữa ô, xóa bảng.]), (6, [Bảng đang soạn.]),
  (7, [Thuộc tính bảng và các ô đang chọn.]),
)

#grid(columns: (38%, 1fr), column-gutter: 14pt, align: top,
  hinh("10c-bang-thuoc-tinh"),
  [
    *Khung Thuộc tính → Bảng*
    - *Kiểu*: kẻ ô, bảng màu, chỉ kẻ ngang, chỉ viền ngoài, không viền.
    - *Ô đang chọn*: màu nền, căn ngang, căn dọc (áp dụng cho mọi ô đang chọn).
    - *Lặp hàng tiêu đề khi sang trang*, *Không tách một hàng qua hai trang* — giống Word.
    - Các nút thêm/xóa hàng, cột, gộp/tách ô.

    *Kết quả* (hàng tiêu đề tô xanh, hàng cuối gộp hai ô):
    #hinh("10b-bang-ket-qua")
  ],
)

== Menu chèn nhanh "/"

Ở đầu một dòng trống, gõ #vp-kbd("/"): hiện danh sách mọi thứ chèn được. Gõ tiếp vài chữ (không dấu cũng được) để lọc, #vp-kbd("Enter") để chèn.

#grid(columns: (1fr, 1fr), column-gutter: 14pt, align: top, hinh("11-menu-nhanh"), [#hinh("11b-menu-loc") #v(4pt) Gõ `/dinh ng` → còn *Định nghĩa*; #vp-kbd("Enter") là chèn hộp định nghĩa. Danh sách gồm: 4 dạng câu hỏi, vẽ, hình mẫu, ảnh, các hộp kiến thức, chương, bài, nhãn phần, ngắt trang, các khối ôn tập, khối dạy học (Mẹo, Bẫy, Hoạt động, Thí nghiệm…), kho học liệu, kiểm tra tài liệu, ma trận đề, lệnh Typst, tham chiếu chéo, trích dẫn, tài liệu tham khảo, mục lục.])

== Lệnh Typst: mọi lệnh thường dùng, không cần nhớ cú pháp <lenh-typst>

*Chèn → Lệnh Typst* (hoặc *Tham chiếu → Lệnh Typst*, chuột phải *Chèn đối tượng → Lệnh Typst…*, gõ `/lenh`) mở bảng gồm gần 50 lệnh Typst chia nhóm: *Bố cục* (khung chữ, lưới nhiều ô, chia cột, đẩy về hai bên, đặt tự do, xoay, co giãn, xếp chồng, giữ trên cùng trang, ẩn giữ chỗ), *Hình khối* (chữ nhật, tròn, elip, đa giác đều, đoạn thẳng, nền chuyển màu, vùng gạch chéo kiểu tường/mặt đất), *Chữ* (định dạng font/cỡ/màu/giãn chữ, gạch chân/ngang tùy chỉnh, tô nền, nhãn bo tròn, liên kết web, *dòng chấm điền* "Họ và tên: ……", trích dẫn khối, mã nguồn), *Đoạn, danh sách* (giãn dòng riêng, đánh số kiểu a), (i), Bước 1:, kí hiệu đầu dòng riêng, thuật ngữ), *Trường tự động* (số trang, tổng số trang, ngày hôm nay, biểu tượng), *Toán* (ma trận, định thức, hệ phương trình, biến đổi nhiều dòng thẳng dấu =) và *Bảng Typst* (sọc màu xen kẽ, kẻ ba đường).

#hinh("30-lenh-typst")

Chọn lệnh ở cột trái (ô *Tìm lệnh…* gõ không dấu cũng được), điền tham số ở giữa — màu chọn bằng bảng màu, độ dài ghi `1cm`, `8pt`, `100%` — khung *Xem trước* bên phải dựng lại ngay bằng Typst. Ô *Mã Typst* cho thấy lệnh tương ứng để học dần; sửa tay được, mã sai thì khung xem trước báo lỗi và nút *Chèn* bị khóa (*Tạo lại từ biểu mẫu* để quay về). Khối chèn vào là khối mã Typst: nhấp đúp để sửa.

// ============================================================================
= Câu hỏi, đáp án và đề <cau-hoi>
// ============================================================================

== Thẻ Câu hỏi

#hinh("15-cau-hoi-ribbon")
#vp-legend(columns: 3,
  (1, [Chèn câu: *Trắc nghiệm*, *Đúng/Sai*, *Trả lời ngắn*, *Tự luận*.]), (2, [*Soạn nhanh*: nhập từ văn bản, tệp .typ, Word; khung bài ôn tập; *khung đề 2025* (18 + 4 + 6 câu).]), (3, [*Trộn đề* nhiều mã.]),
  (4, [Chèn *bảng đáp án*, *lời giải gom* tại con trỏ; hoặc bật để in *ở cuối tài liệu*.]), (5, [Hiện *mức độ*, *nguồn câu*; tiền tố số câu ("Câu", "Bài"…).]), (6, [*Kiểu câu hỏi*: nhãn câu, khung câu, dàn phương án.]),
)

== Soạn một câu trắc nghiệm

#vp-callout(kind: "trap")[Ô *Lời giải* chỉ hiện ở *bản Giáo viên* (nút số 4 ở giao diện chính) và khi rê chuột vào câu. Hãy chuyển sang bản Giáo viên trước khi soạn lời giải.]

+ *Câu hỏi → Trắc nghiệm*. Câu mới có sẵn đề và 4 phương án A–D.
+ Gõ đề, bấm vào từng phương án để gõ. Thêm phương án: nút *+ phương án* dưới câu.
+ *Chọn đáp án đúng*: bấm vào chữ cái A/B/C/D trước phương án (chữ cái được khoanh, phương án tô màu) — hoặc bấm nút A B C D ở khung Thuộc tính.
+ Rê chuột vào câu, gõ lời giải vào ô *Lời giải*.
+ Ở khung Thuộc tính: chọn mức độ, chủ đề, nguồn, điểm.

#hinh("13-cau-trac-nghiem")
#vp-legend(
  (1, [Đề câu hỏi.]), (2, [Phương án đúng (A) — bấm chữ cái để chọn.]),
  (3, [Lời giải (chỉ in ở bản giáo viên).]), (4, [*Dạng câu*: đổi qua lại 4 dạng, giữ nội dung.]),
  (5, [*Đáp án*: bấm A, B, C, D.]), (6, [*Mức độ*: Nhận biết, Thông hiểu, Vận dụng, Vận dụng cao (dùng cho ma trận đề).]),
  (7, [*Chủ đề*, *Nguồn*: để lọc trong kho và lập ma trận.]), (8, [*Trộn đề*: khóa vị trí câu, giữ thứ tự phương án ("Cả A và B đều đúng").]),
  (9, [*Hình kèm câu*: ảnh/hình đặt cạnh hoặc dưới đề.]), (10, [*Kho học liệu*: lưu câu vào kho, đổi sang câu khác cùng tiêu chí.]),
)
Thanh nhỏ phía trên mỗi câu (khi soạn) có: kéo để di chuyển (⋮⋮), lên, xuống, *nhân đôi*, xóa câu, thêm hình, lưu vào kho. Ở mục *Khoảng trống và trình bày*: số *dòng kẻ* để học sinh viết, tiền tố riêng, *giữ câu cùng phương án* (không ngắt trang giữa đề và phương án).

== Câu Đúng/Sai, trả lời ngắn, tự luận

#grid(columns: (55%, 1fr), column-gutter: 14pt, align: top,
  hinh("14-cau-dung-sai"),
  [
    *Đúng/Sai*: gõ đề và 4 phát biểu a)–d). Bấm #box(fill: rgb("#389e0d"), inset: (x: 3pt), radius: 2pt, text(white, weight: "bold", size: 0.85em)[Đ]) hoặc #box(fill: rgb("#cf1322"), inset: (x: 3pt), radius: 2pt, text(white, weight: "bold", size: 0.85em)[S]) cạnh mỗi phát biểu #vp-step-num(1) (bấm lại để bỏ). Lời giải chung ở dưới #vp-step-num(2).

    *Trả lời ngắn*: gõ đáp số vào ô *Đáp số* ở khung Thuộc tính; bản giáo viên điền đáp số vào các ô, bản học sinh để ô trống.

    *Tự luận*: có *Đáp số*, *Điểm* (in sau số câu: "Câu 4 (1,0 điểm).") và số *dòng kẻ* để học sinh làm bài.
  ],
)
#hinh("14b-tu-luan")
#vp-legend(columns: 3, (1, [Đáp số (bản GV in "→ Đáp số: …").]), (2, [Điểm của câu.]), (3, [Số dòng kẻ trống cho học sinh viết.]))

== Bản học sinh và bản giáo viên

Một tài liệu cho hai bản. Đổi bản xem bằng nút *Học sinh / Giáo viên* góc trên phải. Bản học sinh: ẩn đáp án, lời giải, ghi chú giáo viên, giữ dòng kẻ để làm bài. Bản giáo viên: khoanh đáp án, điền Đ/S, đáp số, in lời giải.

#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [#hinh("kq-A-hs-1") #align(center, text(size: 9pt)[*Bản học sinh*: không đáp án, ô trả lời để trống])],
  [#hinh("kq-A-gv-1") #align(center, text(size: 9pt)[*Bản giáo viên*: khoanh đáp án, lời giải ngay dưới câu])],
)

== Nhập nhanh từ văn bản, Word, tệp .typ <nhap>

*Từ văn bản* (*Câu hỏi → Nhập từ văn bản*): dán đề chép từ Word, PDF, web hay do AI soạn. App tự tách câu, phương án, đáp án, lời giải — kể cả khi cả đề *dính liền một dòng* (`Câu 1.Nội dung?A. …B. …Câu 2.…`); công thức LaTeX trong `$…$` (`$\frac{N_A}{N_B}$`, `$300\text{ K}$`, `$0^\circ\text{C}$`) thành công thức chuẩn. Dòng dưới hộp báo số câu nhận được trước khi chèn.

#hinh("16-nhap-van-ban", width: 92%)
#vp-legend(columns: 3, (1, [Dán đề vào đây.]), (2, [Số câu và dạng câu app nhận ra.]), (3, [*Chèn vào tài liệu* tại con trỏ.]))

#vp-table(columns: (auto, 1fr), header: ([Viết trong văn bản], [App hiểu là]), style: "lines",
  [`Câu 1.` / `Câu 1:`], [Bắt đầu một câu mới.],
  [`[NB]`, `[TH]`, `[VD]`, `[VDC]` sau số câu], [Mức độ Nhận biết, Thông hiểu, Vận dụng, Vận dụng cao.],
  [`A.` `B.` `C.` `D.` (cùng dòng hoặc mỗi dòng một phương án)], [Phương án trắc nghiệm. Dấu `*` trước chữ cái (`*B.`) là đáp án đúng.],
  [`a)` … `(Đ)` / `(S)`], [Phát biểu của câu Đúng/Sai và đáp án từng ý.],
  [`Đáp án: 44,1`], [Đáp án; câu không có phương án sẽ thành câu *trả lời ngắn*.],
  [`Lời giải: …`], [Lời giải của câu (có thể nhiều dòng).],
  [`$…$`], [Công thức (viết kiểu LaTeX hoặc Typst đều được).],
  [`Đáp án: 1A 2C 3B …` (cuối đề)], [Bảng đáp án: tự đánh dấu đáp án đúng cho từng câu trắc nghiệm.],
)

*Từ Word* (*Tệp → Mở…* hoặc *Tệp → Nhập tệp Word*, chèn vào chỗ con trỏ: *Câu hỏi → Nhập Word*). Có hai cách mở:
- *Giữ nguyên trình bày* (mặc định cho văn bản thường: biểu mẫu, đề cương, công văn…): giống bản Word — khổ giấy, lề, phông, cỡ chữ, giãn dòng, căn lề, thụt lề, điểm dừng tab và dòng chấm, số thứ tự tự động, bảng (độ rộng cột, gộp ô, viền từng ô, chiều cao hàng), ô đánh dấu ☐, ảnh, đường kẻ dưới tiêu đề, công thức Equation (sửa được) và công thức MathType (hiện thành ảnh đúng chỗ).
- *Tách câu hỏi*: tệp giống đề thi thì app hỏi; chọn cách này để mỗi câu thành khối câu hỏi (trộn đề, bảng đáp án, kho học liệu) như phần trên.

*Từ tệp .typ* (*Tệp → Nhập tệp .typ*): đọc tài liệu Typst soạn bằng gói vietphys (kể cả các tệp con `#include`) thành tài liệu soạn được trong app.

*Tệp Typst độc lập* (không dùng gói vietphys, tự đặt trang, phông, màu, hàm khung riêng như `#note-box`, `#example-box`): app *giữ nguyên trình bày* — phần khai báo đầu tệp (`#set`, `#show`, `#let`, `#import`) thay cho mẫu vietphys, ảnh và dữ liệu cạnh tệp được mang theo đúng đường dẫn, nên bản xuất ra giống hệt PDF dựng từ tệp gốc. Đoạn văn, tiêu đề, công thức sửa được như thường; khung tự định nghĩa thành khối mã Typst (nhấp đúp để sửa); mã trong dòng có gạch chấm dưới, chọn rồi sửa ở bảng *Thuộc tính*.

== Thẻ Dạy học

#hinh("22-day-hoc")
#vp-legend(columns: 3,
  (1, [*Khối dạy học*: Ví dụ có lời giải, Hoạt động, Thí nghiệm, Gợi ý, Ghi chú GV (chỉ in ở bản giáo viên).]),
  (2, [*Hộp nhấn* cho tài liệu chuyên sâu: Mẹo, Bẫy thường gặp, Hiểu bản chất, Chứng minh chi tiết.]),
  (3, [*Khung mẫu*: khung hoạt động, khung thực hành, tiêu chí đánh giá (rubric), khung bài ôn tập.]),
  (4, [*Nhóm câu* dùng chung đoạn dẫn, *Ma trận đề*.]), (5, [*Kho học liệu*: mở kho, lưu vào kho.]), (6, [*Kiểm tra* tài liệu trước khi in.]), (7, [Bản xem học sinh / giáo viên.]),
)

== Nhóm câu dùng chung đoạn dẫn

Đề 2025 hay có "Sử dụng các thông tin sau cho Câu 3 và Câu 4". Chọn các câu liên tiếp (kéo chuột từ câu đầu đến câu cuối) rồi bấm *Dạy học → Nhóm câu*; không chọn câu nào thì app tạo nhóm mới để bạn gõ đoạn dẫn và thêm câu. Dòng "Sử dụng các thông tin sau cho câu… và câu…" tự cập nhật số câu; khi trộn đề cả nhóm đi cùng nhau. Nút *Tách nhóm* để bỏ nhóm.

#hinh("17-nhom-cau", width: 80%)

== Kho học liệu, ma trận đề, kiểm tra tài liệu

*Kho học liệu* — soạn một lần, dùng cho nhiều đề. Chọn câu (hoặc ví dụ, hộp), bấm *Dạy học → Lưu vào kho*, điền chủ đề, lớp, bài, mức độ, trạng thái (bản nháp / đã duyệt), ghi chú sau khi dùng. App báo nếu kho đã có câu gần giống. Đánh dấu *Lưu vào kho chung* để cả tổ dùng (kho nằm trong thư mục thư viện).

#grid(columns: (1fr, 1fr), column-gutter: 10pt, align: top, hinh("19-luu-kho"), hinh("19b-kho"))
Mở kho ở thẻ *Kho* của khung trái #vp-step-num(1): lọc theo loại, mức độ, trạng thái, lớp, "chưa dùng ở tài liệu này" #vp-step-num(2); bấm *Chèn* để đưa câu vào chỗ con trỏ. Câu chèn từ kho nhớ nguồn gốc: khi kho có bản sửa mới, app báo để bạn chọn cập nhật hay giữ nguyên.

*Ma trận đề* (*Dạy học → Ma trận đề*): bảng thống kê số câu theo chủ đề × mức độ của tài liệu đang soạn; thêm *dòng yêu cầu* (chủ đề, dạng câu, mức độ, số câu, điểm/câu) để so với số câu hiện có và lấy câu còn thiếu từ kho.

#hinh("18-ma-tran", width: 85%)

*Kiểm tra tài liệu* (*Dạy học → Kiểm tra*): trước khi in, app liệt kê lỗi chắc chắn (câu thiếu đáp án, phương án trùng, lỗi dựng trang) và mục nên xem lại (câu chưa có lời giải, tài liệu chưa có tiêu đề…).

#hinh("20-kiem-tra", width: 70%)

== Trộn đề

*Câu hỏi → Trộn đề* (hoặc *Xuất bản → Trộn đề*):

#grid(columns: (48%, 1fr), column-gutter: 14pt, align: top, hinh("21-tron-de"), [
  #vp-legend(columns: 1,
    (1, [Gõ các mã đề, cách nhau bởi dấu phẩy.]),
    (2, [Chọn cách trộn: đảo câu trong từng phần, đảo phương án A–D, đảo ý a–d của câu Đúng/Sai.]),
    (3, [Xuất kèm bản Word.]),
    (4, [Chọn thư mục lưu. Mỗi mã đề ra một PDF, kèm *bảng đáp án tổng hợp* (CSV mở bằng Excel) và tệp *cách trộn* (câu nào của mã nào ứng với câu gốc nào).]),
  )
  #vp-callout(kind: "tip")[Cùng một mã luôn cho cùng một bản trộn — in lại không lệch đáp án. Câu "khóa vị trí" và nhóm câu được giữ nguyên chỗ; câu "giữ thứ tự phương án" không bị đảo A–D.]
])

// ============================================================================
= Trình bày và xuất bản
// ============================================================================

== Thẻ Thiết kế: màu, đầu trang, chân trang <thay-du>

#hinh("23-thiet-ke")
#vp-legend(columns: 3,
  (1, [*Màu chủ đạo* của tài liệu (hoặc tự chọn màu).]), (2, [Mẫu *đầu trang*; nút ⚙ để tùy chỉnh.]), (3, [Mẫu *chân trang*; nút ⚙ để tùy chỉnh.]),
  (4, [Kiểu *tiêu đề mục*.]), (5, [*Tùy chọn* toàn bộ tài liệu; *Nạp lại mẫu* khi dùng thư viện trong kho.]),
)

*Thanh công cụ của khối* (câu hỏi, hộp kiến thức, hình, ví dụ) chỉ hiện khi đang soạn khối đó — bấm vào khối là hiện, bấm ra ngoài là ẩn. Muốn hiện ngay khi rê chuột như trước: *Xem → Công cụ khối → Hiện khi rê chuột*.

#hinh("34-khung-soan-du")

*Mọi thứ in ra đều thấy trong khung soạn* (như Word): ở kiểu *Song song*, đầu trang và chân trang hiện mờ ở đầu và cuối trang soạn (lấy đúng từ bản dựng) — *nhấp đúp* để sửa. Mục lục, bảng đáp án nhanh, hướng dẫn giải gom cuối là *khối thật* trong bài: thấy nội dung (danh sách mục, đáp án từng câu), chọn, kéo đổi chỗ, xóa được. Khối hai cột đầu đề (Sở GD bên trái, tên kì thi bên phải): bấm vào để chỉnh ở bảng *Thuộc tính → Chia cột* (số cột, tỉ lệ độ rộng như 1 : 2, khoảng cách, bỏ chia cột).

Nút ⚙ cạnh mỗi nhóm mở hộp *Tùy chọn tài liệu* đúng mục đó. Ví dụ đầu trang của đề kiểm tra: tiêu đề, phụ đề, kiểu, biểu tượng, các ô thông tin bên phải (mã đề, thời gian, ngày…).

#hinh("24-tuy-chon", width: 92%)

== Thẻ Bố cục: giấy, lề, chữ chìm

#hinh("25-bo-cuc")
#vp-legend(columns: 4,
  (1, [Khổ giấy, lề mẫu (chuẩn, hẹp, rộng, đề kiểm tra).]), (2, [Lề trên, dưới, trái, phải.]), (3, [Thụt lề đoạn đang chọn.]), (4, [Font, cỡ, giãn dòng toàn tài liệu.]),
  (5, [Cấu trúc đánh số; *mục lục đầu tài liệu*.]), (6, [Khoảng cách giữa các câu, đề – phương án, dòng kẻ; *giữa phương án* (đều như dòng chữ / sát / thoáng); *phân số trong dòng* (vừa dòng như LaTeX / to).]), (7, [*Chữ chìm* (BẢN NHÁP, LƯU HÀNH NỘI BỘ…), giãn dòng đoạn đang chọn.]), (8, [Mọi tùy chọn trang.]),
)

== Thẻ Tham chiếu: mục lục, chú thích, tham chiếu chéo, trích dẫn <tham-chieu>

Giống thẻ References của Word, nhưng số thứ tự do Typst tự đánh khi xuất bản nên luôn đúng dù thêm, bớt, đổi chỗ.

#hinh("29-tham-chieu")

- *Mục lục*, *Danh mục hình*, *Danh mục bảng*, *Danh mục công thức*: tự liệt kê kèm số trang.
- *Chèn chú thích*: chú thích chân trang (#vp-kbd("Ctrl+Alt+F")).
- *Thêm chú thích*: chọn một hình, bảng (đặt con trỏ trong bảng) hoặc công thức riêng dòng rồi bấm — hình thành "Hình N: …" (dưới hình), bảng thành "Bảng N: …" (trên bảng), công thức được đánh số (N) ở lề phải. *Đánh số công thức* đánh số mọi công thức riêng dòng.
- *Tham chiếu chéo*: chọn loại (Mục, Hình, Bảng, Công thức) và mục cần trỏ tới; chèn dạng "Bảng 1", "Hình 2", "(3)", "Mục 1.2" hoặc *số trang*. Trong khung soạn hiện thành chip xanh.
- *Thêm nguồn*: gõ thông tin sách, bài báo, luận văn, trang web (tên người Việt giữ nguyên thứ tự họ tên). *Nạp tệp .bib*: dùng tệp BibTeX xuất từ Zotero, Mendeley, Google Scholar (gộp với nguồn đã có).
- *Chèn trích dẫn*: chọn một hay nhiều nguồn, ghi thêm vị trí (`tr. 12`). *Kiểu*: IEEE [1], APA (Tác giả, năm), Chicago, MLA, Harvard, Vancouver, APS, Nature — đổi là mọi trích dẫn và danh mục đổi theo.
- *Tài liệu tham khảo*: danh mục tự sinh từ các nguồn đã trích dẫn.

#hinh("31-tham-chieu-pdf", width: 70%)

Khi xuất Word, tham chiếu ghi sẵn chữ ("Bảng 1", "Hình 1"), trích dẫn thành [1], [2] theo thứ tự trong danh mục.

== Lưu, mẫu riêng và xuất bản

- *Lưu* (#vp-kbd("Ctrl+S")): tệp `.vps` chứa toàn bộ nội dung, định dạng và ảnh. App *tự lưu bản phòng hờ* mỗi 15 giây; nếu máy tắt đột ngột, lần mở sau trang *Tệp* hiện *Bản chưa lưu… Khôi phục*.
- *Lưu làm mẫu* (*Tệp → Lưu làm mẫu*): lưu định dạng (và nội dung khung nếu muốn) thành mẫu trong mục *Mẫu của tôi* ở trang Tạo mới.
- *Chỉ lấy định dạng*: trong *Tệp → Tạo mới*, nút dưới mỗi mẫu — giữ nguyên nội dung đang soạn, đổi sang giao diện của mẫu đó.

#hinh("26-xuat-ban", width: 62%)
#vp-legend(columns: 4,
  (1, [*PDF* học sinh, giáo viên, hoặc cả hai một lần.]), (2, [*Word* (.docx) học sinh / giáo viên: công thức Word, chú thích chân trang, mục lục, bảng giữ màu ô.]), (3, [*Trộn đề* nhiều mã.]), (4, [Xem / lưu *mã Typst* (`.typ`) để biên dịch ngoài app.]),
)

== Thẻ Xem

#hinh("27-xem", width: 70%)
#vp-legend(columns: 3,
  (1, [Kiểu soạn: Trang thật / Song song.]), (2, [Bật/tắt khung Cấu trúc, Thước, Thuộc tính, Xem trước.]), (3, [Bản xem học sinh / giáo viên.]),
  (4, [Thu nhỏ, phóng to, vừa khung (hoặc kéo thanh thu phóng ở góc dưới phải).]), (5, [Xem mã Typst của tài liệu.]),
)

== Làm việc với dự án nhiều tệp <du-an>

Sách, chuyên đề dài thường chia thành nhiều tệp `.typ` trong một thư mục (tệp chính `main.typ` gộp các chương bằng `#include`). *Tệp → Mở dự án…* chọn thư mục đó:

#hinh("28-du-an")
App liệt kê *tài liệu chính* (tệp có định dạng trang) và *tất cả tệp*. Bấm tài liệu chính để mở: app nhập luôn mọi tệp con, khung trái có thẻ *Dự án* để chuyển tệp. Ví dụ dưới là sách bài tập Vật lí 10 (283 trang, gần 1000 câu) mở trong app:

#hinh("28b-du-an-mo")

// ============================================================================
= Soạn các tài liệu thường dùng
// ============================================================================

Mỗi mục dưới đây là một "công thức" đi từ mẫu trống đến bản in, kèm *kết quả thật* xuất từ app.

== Đề kiểm tra theo cấu trúc 2025

#vp-pill[Mẫu: Đề kiểm tra] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: PDF học sinh, PDF giáo viên có bảng đáp án, nhiều mã đề]

+ *Tệp → Tạo mới → Đề kiểm tra*.
+ Sửa đầu trang: *Thiết kế → Đầu trang → ⚙* — tên kì kiểm tra, môn, *mã đề*, *thời gian* (hình ở mục Thẻ Thiết kế). Khối "SỞ GD&ĐT…, TRƯỜNG…" trên trang: bấm vào để gõ đè.
+ Muốn khung trống đúng cấu trúc 2025: xóa nội dung mẫu, bấm *Câu hỏi → Khung đề 2025* — app tạo PHẦN I (18 câu trắc nghiệm), PHẦN II (4 câu Đúng/Sai), PHẦN III (6 câu trả lời ngắn) có sẵn dòng hướng dẫn.
+ Điền từng câu (bấm câu trong khung *Cấu trúc* để nhảy tới), chọn đáp án, mức độ; hoặc đặt con trỏ trong phần tương ứng và *Nhập từ văn bản* để dán cả loạt câu.
+ *Dạy học → Kiểm tra* để chắc không câu nào thiếu đáp án.
+ *Xuất bản → PDF học sinh* và *PDF giáo viên*; hoặc *Trộn đề* để ra nhiều mã cùng bảng đáp án.

#hinh("A2-khung-2025")
#vp-legend(columns: 3, (1, [*Khung đề 2025*.]), (2, [Cấu trúc đề: 3 phần, 28 câu.]), (3, [Thanh trạng thái nhắc số câu chưa có đáp án.]))
#hinh("A1-dien-cau")
#vp-legend(columns: 3, (1, [Bấm câu trong khung Cấu trúc để nhảy tới.]), (2, [Chọn đáp án.]), (3, [Mức độ.]))

#block(breakable: false)[*Kết quả:*
#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [#hinh("kq-A-hs-1") #align(center, text(size: 9pt)[Bản học sinh — trang 1])],
  [#hinh("kq-A-gv-cuoi-1") #align(center, text(size: 9pt)[Bản giáo viên — lời giải và *bảng đáp án nhanh* cuối đề])],
)
]

== Phiếu bài tập Đúng/Sai theo chủ đề

#vp-pill[Mẫu: Phiếu bài tập] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: phiếu học sinh có ô Đ/S để tích, bản giáo viên có đáp án, lời giải]

+ *Tệp → Tạo mới → Phiếu bài tập*, xóa nội dung mẫu.
+ Gõ tên chủ đề, chọn kiểu *Mục 1*; xuống dòng, chọn kiểu *Hướng dẫn* và gõ yêu cầu làm bài; xuống dòng, chọn lại *Nội dung*.
+ *Câu hỏi → Nhập từ văn bản*, dán các câu Đúng/Sai theo mẫu: mỗi ý `a) … (Đ)`, cuối câu `Lời giải: …`.
+ Nếu nhiều câu dùng chung một đoạn thông tin: *Dạy học → Nhóm câu*.
+ Xuất PDF học sinh và giáo viên.

#hinh("B1-phieu")
#vp-legend(columns: 2, (1, [Kiểu đoạn: Mục 1, Hướng dẫn, Nội dung.]), (2, [Các câu đã nhập.]))
#block(breakable: false)[*Kết quả:*
#grid(columns: (1fr, 1fr), column-gutter: 10pt,
  [#hinh("kq-B-hs-1") #align(center, text(size: 9pt)[Bản học sinh])],
  [#hinh("kq-B-gv-1") #align(center, text(size: 9pt)[Bản giáo viên])],
)
]

== Tài liệu ôn tập chương

#vp-pill[Mẫu: Ôn tập chương] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: mỗi bài một khung đủ 4 phần]

+ *Tệp → Tạo mới → Ôn tập chương*. Tài liệu mở sẵn mục lục và một bài mẫu theo khung: *Yêu cầu cần đạt → I. Kiến thức cơ bản (bảng công thức) → II. Kiến thức nâng cao (Ghi nhớ, Lỗi thường gặp) → III. Ví dụ minh họa → IV. Luyện tập* (3 phần trắc nghiệm, Đúng/Sai, trả lời ngắn).
+ Gõ đè vào các chỗ "…". Thêm bài mới: đặt con trỏ cuối tài liệu, *Chèn → Khung bài* (hoặc *Câu hỏi → Khung bài ôn tập*) — app chèn trọn một bài theo khung trên.
+ Nhãn NÂNG CAO cho ví dụ khó: bôi đen chữ, *Trang chủ → Nhãn*.
+ Luyện tập: điền câu hỏi hoặc lấy từ *Kho học liệu*.

#hinh("C1-on-tap")
#block(breakable: false)[*Kết quả (bản giáo viên):*
#grid(columns: (1fr, 1fr), column-gutter: 10pt, hinh("kq-C-gv-1"), hinh("kq-C-gv-2"))
]

== Chuyên đề bồi dưỡng học sinh giỏi

#vp-pill[Mẫu: Sách / chuyên đề nhiều chương] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: mục lục tự động, banner chương – bài, hộp Mẹo / Bẫy, ví dụ có lời giải]

+ *Tệp → Tạo mới → Sách / chuyên đề nhiều chương*, xóa nội dung mẫu (ở kiểu *Song song*: bấm vào trang gõ, #vp-kbd("Ctrl+A"), #vp-kbd("Delete")).
+ *Chèn → Chương*: gõ tên chương vào banner. *Chèn → Bài học*: tên bài, phụ đề (ví dụ "Từ nền tảng đến HSG quốc gia").
+ Lí thuyết: gõ đoạn văn, công thức; *Chèn → Định nghĩa / Định lí* cho kiến thức cốt lõi.
+ *Dạy học → Mẹo / Bẫy / Bản chất / Chứng minh*: các hộp nhấn có thanh màu, sửa tiêu đề hộp để thêm tên riêng (MẸO — Bảng đổi nhanh).
+ *Dạy học → Ví dụ*: gõ đề và lời giải; lời giải có thể chỉ in ở bản giáo viên (chọn trên thanh của khối ví dụ).
+ Bài tự luyện: *Câu hỏi → Tự luận* kèm đáp số; bật *Bố cục → Mục lục đầu tài liệu*.

#hinh("D1-chuyen-de")
#vp-legend(columns: 4, (1, [Hộp *Mẹo*.]), (2, [Hộp *Bẫy thường gặp*.]), (3, [*Ví dụ* có lời giải.]), (4, [Bài học vừa soạn.]))
#block(breakable: false)[*Kết quả:*
#align(center, box(width: 62%, hinh("kq-D-gv2-1")))
]

== Sách bài tập nhiều chương

#vp-pill[Mẫu: Sách bài tập] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: bìa, trang chương có nội dung chương, mỗi bài sang trang mới, 4 dạng câu]

+ Sách nhỏ: *Tệp → Tạo mới → Sách bài tập*; *Chèn → Chương*, *Chèn → Bài học*; dưới mỗi bài dùng kiểu *Phần đề* (A. Trắc nghiệm…) và *Hướng dẫn* rồi chèn câu hỏi.
+ Sách lớn (hàng trăm trang): chia mỗi bài một tệp trong thư mục dự án, mở bằng *Tệp → Mở dự án…* (xem @du-an); sửa từng bài mà không phải mở cả sách.
+ Đáp án, lời giải gom cuối sách: *Câu hỏi → Đáp án ở cuối tài liệu / Lời giải ở cuối*.

#block(breakable: false)[*Kết quả (sách bài tập Vật lí 10):*
#grid(columns: (1fr, 1fr), column-gutter: 10pt, hinh("kq-E-1"), hinh("kq-E-2"))
]

== Bài tập tự luận, lời giải gom cuối tài liệu

#vp-pill[Mẫu: Đề cương ôn tập] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: đề có dòng kẻ để làm bài, phần "Hướng dẫn giải chi tiết" và "Bảng đáp án nhanh" ở cuối]

+ *Tệp → Tạo mới → Đề cương ôn tập* (mẫu này gom lời giải, đáp án về cuối), xóa nội dung mẫu.
+ Gõ tiêu đề kiểu *Mục 1*. *Câu hỏi → Nhập từ văn bản*, dán các bài: mỗi bài `Câu n.` + đề + `Lời giải: …` (không có phương án → câu tự luận).
+ Ở thẻ *Câu hỏi*: bật/tắt *Đáp án ở cuối tài liệu*, *Lời giải ở cuối (bản HS)*; hoặc tự đặt chỗ in bằng *Lời giải gom*.
+ Xuất PDF học sinh: đề trước, lời giải chi tiết ở cuối — hợp để phát cho học sinh tự học.

#hinh("F1-tu-luan")
#vp-legend(columns: 3, (1, [Đáp án ở cuối tài liệu.]), (2, [Lời giải ở cuối (bản học sinh).]), (3, [Chèn phần lời giải gom tại con trỏ.]))
#block(breakable: false)[*Kết quả (bản học sinh):*
#grid(columns: (1fr, 1fr), column-gutter: 10pt, hinh("kq-F-hs-1"), hinh("kq-F-hs-giai-1"))
]

== Văn bản, đề cương, phiếu đăng kí (bảng, ô đánh dấu, chữ ký)

#vp-pill[Mẫu: Tài liệu trống] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: văn bản kiểu hành chính có quốc hiệu, bảng gộp ô, ô ☐/☑, chữ ký, chữ chìm]

+ *Tệp → Tạo mới → Tài liệu trống*.
+ *Chèn → Quốc hiệu*: khối tên cơ quan bên trái, quốc hiệu – tiêu ngữ bên phải (bấm khối để sửa chữ).
+ Tiêu đề: *Trang chủ → Căn giữa*, *Đậm*, gõ tên văn bản. Các mục lớn kiểu đề cương: *Chèn → Khung mục*.
+ *Chèn → Bảng*; ô cần đánh dấu: *Chèn → Ô đánh dấu* (bấm vào ô ☐ để thành ☑). Gộp ô hàng ghi chú: chọn các ô, *Bảng → Gộp ô*.
+ Cuối văn bản: *Chèn → Chữ ký* (nơi, ngày tháng, chức danh, họ tên). Nếu là bản nháp: *Bố cục → Chữ chìm* gõ "BẢN NHÁP".
+ Thêm khi cần: *Chú thích* chân trang, *Mục lục*, *Chia cột*, *Trang ngang* cho bảng rộng, *Sơ đồ khối* cho quy trình.

#hinh("G1-bang-o-danh-dau")
#vp-legend(columns: 3, (1, [Bảng có ô đánh dấu, hàng ghi chú gộp ô.]), (2, [*Gộp ô*.]), (3, [Ô đánh dấu: bấm để tích.]))
#hinh("G2-van-ban")
#vp-legend(columns: 4, (1, [Quốc hiệu.]), (2, [Chữ ký.]), (3, [Ô đánh dấu.]), (4, [Văn bản trên trang.]))
#block(breakable: false)[*Kết quả:*
#align(center, box(width: 62%, hinh("kq-G-1")))
]

== Kế hoạch bài dạy, phiếu thực hành

#vp-pill[Mẫu: Bài học / lí thuyết] #h(4pt) #vp-pill(color: rgb("#047857"))[Kết quả: khung hoạt động, phiếu thực hành, bảng tiêu chí đánh giá]

+ *Tệp → Tạo mới → Bài học / lí thuyết*, xóa nội dung mẫu; *Chèn → Bài học*: tên bài, phụ đề (Kế hoạch bài dạy — 2 tiết).
+ *Dạy học → Khung hoạt động*: mục tiêu, nhiệm vụ, tổ chức, thời lượng, sản phẩm, đánh giá — điền từng dòng. Lặp lại cho mỗi hoạt động.
+ *Dạy học → Khung thực hành*: mục đích, dụng cụ, sơ đồ bố trí, dự đoán, tiến hành, bảng số liệu, xử lí, kết luận.
+ *Dạy học → Tiêu chí đánh giá*: bảng rubric các mức.
+ *Dạy học → Ghi chú GV*: lưu ý chỉ in ở bản giáo viên (chuẩn bị dụng cụ, chia nhóm…). Bản học sinh không có các ghi chú này — dùng luôn làm phiếu học tập.

#hinh("H1-ke-hoach")
#vp-legend(columns: 4, (1, [Khung hoạt động.]), (2, [Khung thực hành.]), (3, [Tiêu chí đánh giá.]), (4, [Ghi chú GV.]))
#block(breakable: false)[*Kết quả (bản giáo viên):*
#grid(columns: (1fr, 1fr), column-gutter: 10pt, hinh("kq-H-1"), hinh("kq-H2-1"))
]

// ============================================================================
= Phụ lục
// ============================================================================

== Phím tắt

Bảng đầy đủ xem trong app bằng #vp-kbd("F1"). Lệnh nhanh: gõ #vp-kbd("/") ở đầu dòng trống (vd `/bieu tuong`, `/lenh`, `/tham chieu`).

#vp-table(columns: (auto, 1fr, auto, 1fr), header: ([Phím], [Việc], [Phím], [Việc]), style: "lines",
  vp-kbd("Ctrl+N"), [Tài liệu trống mới], [#vp-kbd("Ctrl+M") / #vp-kbd("Alt+=")], [Chèn / sửa công thức],
  vp-kbd("$"), [Vào công thức ngay (\$ hoặc Enter để ra)], [#vp-kbd("$ $") / #vp-kbd("Ctrl+Shift+M")], [Công thức riêng dòng],
  vp-kbd("Ctrl+O"), [Mở tệp], vp-kbd("Ctrl+Enter"), [Ngắt trang],
  vp-kbd("Ctrl+S"), [Lưu], vp-kbd("Ctrl+B / I / U"), [Đậm / nghiêng / gạch chân],
  [#vp-kbd("Ctrl+Shift+S") / #vp-kbd("F12")], [Lưu thành…], [#vp-kbd("Ctrl+=") / #vp-kbd("Ctrl+Shift+=")], [Chỉ số dưới / trên (hoặc Ctrl+, / .)],
  vp-kbd("Ctrl+P"), [Xuất PDF bản đang xem], vp-kbd("Ctrl+Z / Y"), [Hoàn tác / làm lại],
  vp-kbd("Ctrl+F / H"), [Tìm / thay], vp-kbd("Esc"), [Thôi soạn khối (Trang thật), đóng hộp thoại],
  vp-kbd("Ctrl+L / E / R / J"), [Căn trái / giữa / phải / đều], vp-kbd("Ctrl+] / ["), [Tăng / giảm cỡ chữ 1 pt],
  vp-kbd("Ctrl+1 / 5 / 2"), [Giãn dòng 1,0 / 1,5 / 2,0], vp-kbd("Ctrl+Shift+> / <"), [Tăng / giảm cỡ chữ theo bậc],
  vp-kbd("Ctrl+Space"), [Xóa định dạng chữ], vp-kbd("Ctrl+Q"), [Xóa định dạng đoạn],
  vp-kbd("Ctrl+Shift+C / V"), [Sao chép / dán định dạng], vp-kbd("Shift+F3"), [Đổi chữ thường / HOA / Hoa Đầu Từ],
  vp-kbd("Ctrl+Shift+L"), [Danh sách chấm], vp-kbd("Ctrl+Shift+X"), [Gạch ngang],
  vp-kbd("Ctrl+Alt+G"), [Vẽ hình mới (bảng vẽ)], vp-kbd("Ctrl+Alt+F"), [Chú thích chân trang],
  vp-kbd("/"), [Menu chèn nhanh (đầu dòng trống)], [`$…$`, `$$…$$`], [Công thức trong dòng / riêng dòng],
  vp-kbd("F1"), [Bảng phím tắt trong app], [], [],
)

== Khi gặp sự cố

#vp-table(columns: (38%, 1fr), header: ([Hiện tượng], [Cách xử lí]), style: "lines",
  [Không thấy ô *Lời giải*], [Chuyển sang bản *Giáo viên*, rê chuột vào câu.],
  [Trang không cập nhật sau khi gõ], [Bấm ra ngoài khối hoặc #vp-kbd("Esc"); chờ vài giây (dấu ✓ ở thanh xem trước). Máy yếu: dùng kiểu *Song song*.],
  [Thanh trạng thái báo lỗi dựng trang], [Thường do khối *Mã Typst* tự viết sai cú pháp: mở khối đó sửa, hoặc *Xem → Mã Typst* để tìm dòng lỗi.],
  [Dải lệnh bị khuất bớt nút], [Màn hình hẹp: kéo thanh cuộn ngang dưới dải lệnh, hoặc tắt khung *Thuộc tính*.],
  [Máy tắt khi chưa lưu], [Mở lại app: trang *Tệp* có mục *Bản chưa lưu… → Khôi phục*.],
  [Nhập Word ra công thức "CẦN NHẬP LẠI"], [Công thức MathType không đọc được (hoặc mở kiểu *Tách câu hỏi*): gõ lại bằng #vp-kbd("Ctrl+M").],
  [Muốn dùng bản gói vietphys mới nhất], [*Tệp → Cài đặt → Thư viện vietphys → Chọn thư mục…* trỏ tới kho `vietphys-typst`, bấm *Nạp lại*.],
)
