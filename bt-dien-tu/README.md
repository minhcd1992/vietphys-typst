# Bài tập điện từ — Đề và lời giải

Chuyển soạn từ **BT-DienTu-SV in.pdf**, tài liệu *Bài tập học phần Điện từ học*, Khoa Vật lý, Trường Đại học Sư phạm TP. Hồ Chí Minh, Phạm Nguyễn Thành Vinh và Trương Đặng Hoài Thu, 09/2024. Bản nguồn có 28 trang, gồm bìa và 27 trang đánh số. Bản gốc được sao chép nguyên vẹn vào `nguon/BT-DienTu-SV.pdf`.

Đã soạn **113 bài**, gồm đầy đủ các ý hỏi, công thức, phép thế số và lời giải. Các câu thiếu điều kiện được giải theo giả thiết nêu rõ tại bài, hoặc trình bày các khả năng. Lời giải được biên soạn mới, **không phải đáp án chính thức** của tác giả tài liệu.

Đề được diễn đạt lại gọn, chuẩn hóa lỗi chính tả và ký hiệu; một số đoạn dẫn nhập được lược bớt. Đây không phải bản chép nguyên văn từng dòng. Riêng các bài P1 mục 2, 3, 4 (Điện thế, Gauss, Tụ điện) và 22 bài tối thiểu từ mục 3 trở đi ghi đề đầy đủ theo bản gốc. Dữ kiện trong các hình cần để tính toán đã được đưa vào lời văn hoặc sơ đồ. Các bài trùng nội dung vẫn giữ theo số gốc. Để định danh duy nhất, dùng phần và số bài, ví dụ `P1/2.1` khác `P2/2.1`.

## Mở và sử dụng

- `main.typ`: mở bằng Typst Preview để sửa toàn bộ tài liệu.
- `bt-dien-tu-loi-giai.pdf`: bản đề kèm lời giải chi tiết.
- `bt-dien-tu-de-bai.pdf`: bản chỉ có đề, dùng giao bài hoặc in.
- `cong-thuc-tinh-dien.typ`: công thức, tích phân, khai triển Taylor đã dùng trong Phần 1 (biên dịch như `main.typ`, với `--root .`).
- `de-trac-nghiem.typ`: sáu đề trắc nghiệm tính toán tĩnh điện (chương 1–4, 10 câu, 60 phút; đề 4 và 5 nâng cao, đề 6 gồm các bài lạ); hình ở `hinh/hinh-05-trac-nghiem.typ`. Thêm `--input loi-giai=khong` để xuất bản đề bài.
- `on-tap-tu-truong.typ`: ôn tập Chương III. Từ trường, Vật lí 12 CT GDPT 2018, viết theo từng bài SGK Kết nối tri thức (Bài 14–20). Mỗi bài có yêu cầu cần đạt, kiến thức cơ bản, kiến thức nâng cao (MIT 8.02, tài liệu HSG), ghi nhớ, ví dụ có lời giải và luyện tập ba dạng (trắc nghiệm, đúng/sai, trả lời ngắn); cuối có bảng công thức và bảng đáp án. Hình dùng lại một số hình của `tai-lieu-hsg/tu-truong.typ`. Thêm `--input loi-giai=khong` để bỏ lời giải (vẫn giữ bảng đáp án).
- `danh-muc.csv`: danh mục đủ 113 bài, phần, trang nguồn và tệp chứa bài.
- `cau-hinh.typ`: chỉ chứa các tùy chọn truyền cho `vp-workbook`, `vp-header`, `vp-footer` và theme tiêu đề có sẵn; không định nghĩa môi trường bài tập riêng.

| Thư mục/tệp nội dung | Bài | Số lượng |
|---|---|---:|
| `phan-1-tinh-dien/01-dien-truong.typ` | 1.1–1.22 | 22 |
| `phan-1-tinh-dien/02-dien-the.typ` | 2.1–2.22 | 22 |
| `phan-1-tinh-dien/03-gauss.typ` | 3.1–3.16 | 16 |
| `phan-1-tinh-dien/04-tu-dien.typ` | 4.1–4.10 | 10 |
| `phan-2-dong-dien/bai-tap.typ` | 2.1–2.11 | 11 |
| `phan-3-tu-truong/bai-tap.typ` | 3.1–3.22 | 22 |
| `phan-4-cam-ung/bai-tap.typ` | 4.1–4.10 | 10 |

## Biên dịch

Từ thư mục gốc `E:\vietphys-typst`:

```powershell
typst compile bt-dien-tu/main.typ bt-dien-tu/bt-dien-tu-loi-giai.pdf --root .
typst compile bt-dien-tu/main.typ bt-dien-tu/bt-dien-tu-de-bai.pdf --root . --input loi-giai=khong
```

Dùng gói Vietphys ngay trong kho qua `../vietphys.typ`, Typst 0.15.1, Times New Roman và `@preview/cetz:0.5.2`. Khi máy chưa có các gói preview mà Vietphys/CeTZ sử dụng trong bộ nhớ đệm, lần biên dịch đầu cần tải gói. Cần `--root .` từ gốc kho để Typst đọc được thư viện bên ngoài thư mục `bt-dien-tu`. Nếu chạy ngay trong `bt-dien-tu`, dùng `--root ..`. Không phụ thuộc các bộ bài tập khác trong kho.

## Dùng môi trường Vietphys

Cả **113 bài gọi trực tiếp `vp-question(..., type: "essay", sol: [...])`**. Không còn các hàm tự viết `bai`, `trinh-bay`, `luu-y`, `hinh` hay `goc`.

- `vp-workbook` quản lý dàn trang và chế độ lời giải; `vp-header`, `vp-footer`, `vp-heading-theme-native` quản lý đầu/chân trang và tiêu đề.
- `source` giữ trang PDF nguồn. `num-style` của từng câu giữ đúng số gốc, kể cả khi trích riêng một bài.
- `listEs` đánh số tự động a), b)… cho các ý hỏi độc lập; bài có hình bên phải (P1 mục 2–4) đặt ý hỏi ngay trong đề bằng `#set enum(numbering: "a)")` để chữ chạy cạnh hình.
- `sol` đưa lời giải vào kho `vp-sol-store` của gói; `show-solutions` bật/tắt hiển thị. `lines: 0` qua `vp-set-question-style` giúp bản đề không tự thêm dòng viết.
- `image` và `image-side: "bottom"` của câu hỏi nhận hình CeTZ hoặc `vp-image`. Hình CeTZ dùng `figure` chuẩn của Typst; ảnh nguồn dùng `vp-image(path(...))` để giải quyết đường dẫn đúng tại tệp gọi.
- `vp-knowledge-box(type: "note", ...)` trình bày các giả thiết và lưu ý về đề.

Mẫu sửa/thêm một bài ngay trong tệp nội dung:

```typst
#vp-question(
  [Nội dung đề bài.],
  type: "essay",
  num-style: _ => "1.1",
  source: [PDF gốc, trang 2],
  listEs: ([Yêu cầu thứ nhất.], [Yêu cầu thứ hai.]),
  sol: [Lập luận, công thức, thay số và kết luận.],
)
```

Giữ dòng `// source-id: P1/1.1; pdf: 2` tương ứng để script lập danh mục đối chiếu. Việc chuyển môi trường giữ nguyên nội dung và công thức lời giải; không sửa mã thư viện Vietphys.

## Hình vẽ

- `hinh/cong-cu.typ`: hàm vẽ dùng chung (mũi tên vector, đường kích thước, điện tích, trục, bản tích điện, mẫu hàm) cho `hinh-01-dien-truong.typ`, `hinh-02-dien-the.typ`, `hinh-03-gauss.typ` và `hinh-04-tu-dien.typ`. Đường sức P1/1.5 và các đồ thị được tính từ công thức, không chép tọa độ.
- `hinh/hinh-02-dien-the.typ` (22 bài Điện thế), `hinh/hinh-03-gauss.typ` (16 bài Gauss và P1/4.6–4.8), `hinh/hinh-04-tu-dien.typ` (P1/4.1–4.5, 4.9, 4.10): hình đề dựng theo hình gốc, hình lời giải và đồ thị tính từ công thức, đúng tỉ lệ khi đề cho số liệu.
- `hinh/hinh-03-gauss.typ`, `hinh/hinh-p2-dong-dien.typ`, `hinh/hinh-p3-tu-truong.typ`, `hinh/hinh-p4-cam-ung.typ`: hình đề và hình lời giải (`ve-de-…`, `ve-giai-…`) cho 22 bài tối thiểu từ mục 3 Định luật Gauss trở đi, cùng phong cách với hai tệp trên. Mạch điện Phần 2 dùng linh kiện `element` của `components/drawing/circuit.typ`, dựng lại đúng cấu trúc, cực nguồn và vị trí ampe kế/vôn kế của hình gốc; quỹ đạo P3/3.22, đường đinh ốc P3/3.17 và các đồ thị được vẽ đúng tỉ lệ từ công thức.
- `hinh/ve-hinh.typ`: sơ đồ mạch điện của các bài Phần 2 ngoài danh sách tối thiểu (2.1, 2.2, 2.6, 2.7, 2.10), sơ đồ lực.
- `hinh/so-do-vat-li.typ` (đổi tên từ `bo-sung.typ`): hình điện tích, hai bản, thanh tích điện, hốc cầu, dây mang dòng, hình thang, khung khuyết, mạch RL ngắt điện và hai ống dây P4/4.1 (ba trạng thái: đề, vừa đóng khóa, vừa mở khóa). Đây chỉ là mã hình chuyên biệt của tài liệu.
- Các hình trên được gọi trực tiếp từ mã Typst/CeTZ, chỉnh sửa được, không qua ảnh trung gian.
- **Các hình còn dùng ảnh nguồn**: P3/3.13–3.14, P4/4.2–4.4. Giữ chúng để đối chiếu ký hiệu mờ và phối cảnh cuộn dây. Không coi các hình này là đã vector hóa. P4/4.1 (hai ống dây) vẽ bằng CeTZ trong `hinh/so-do-vat-li.typ`; P1/3.16, P3/3.3 và P3/3.22 nằm trong các tệp `hinh-03-gauss.typ`, `hinh-p3-tu-truong.typ`.
- `hinh/*.png`: hình cắt nguồn; có cả hình đối chiếu không nhúng vào bản cuối.
- Các hình minh họa được dàn lại, không nhất thiết đúng tỷ lệ. Đồ thị P1/3.9 được tính từ công thức từng miền.

## Các điểm cần lưu ý khi dùng đáp án

Các ghi chú chi tiết nằm ngay trong bài. Những trường hợp đáng chú ý:

- P1/1.7: độ lớn gia tốc không tự cho biết chiều điện trường; ghi giả thiết proton bị đẩy ra.
- P1/1.13–1.14: làm rõ mô hình cung mảnh và vị trí điểm ngoài thanh.
- P1/1.15: nêu hai quy ước sai số tương đối.
- P1/2.10: năng lượng của cả hai hạt bằng hai lần động năng mỗi hạt; câu (c) nguồn không nhất quán ở điểm này. Lược đoạn lịch sử ngoài nội dung tính toán.
- P1/2.21: kết quả quả cầu cô lập yêu cầu bỏ qua cảm ứng tương hỗ.
- P1/4.2: đề thiếu điện môi; giá trị số giả sử chân không/không khí.
- P2/2.7: đèn được mô hình hóa bằng điện trở ở định mức; điện trở đèn thật phụ thuộc nhiệt độ.
- P2/2.10–2.11: điện tích ban đầu ở nút nổi cần được quy ước. Riêng P2/2.10 có cả trường hợp mở khóa sau khi đã nạp.
- P3/3.1: điểm nằm trên đường thẳng chứa dây cho từ trường bằng không; bổ sung đáp án nếu ý định là đường trung trực.
- P3/3.3: ký hiệu dấu cộng trong vòng tròn ở dây 2 không phải ký hiệu chuẩn; lời giải chính hiểu là dòng đi vào mặt phẳng hình (dấu cộng là đuôi mũi tên, thống nhất với hình P3/3.21–3.22), trường hợp ngược lại ghi trong lưu ý của bài.
- P4/4.1: chiều dòng cảm ứng phụ thuộc chiều quấn và cực pin trên hình gốc (đi dọc dây từ trái sang phải thì dây vòng lên ở mặt trước); lời giải nêu rõ giả thiết này.
- P3/3.12: dùng tương đối tính cho electron gia tốc qua 100 kV.
- P3/3.21: chỉ có thể không vượt biên đối diện; hạt vẫn trở lại và ra qua biên ban đầu.
- P3/3.22: nguồn thiếu hình được dẫn chiếu; ghi rõ giả thiết hạt vào vuông góc biên.
- P4/4.6: đề thiếu điện trở suất đồng và tự cảm; giá trị dòng dùng 1,70×10⁻⁸ Ω·m, bỏ qua tự cảm.
- P4/4.8: 5 vòng/giây được đổi thành 10π rad/s; pha ban đầu phải được quy ước.

## Bản bài tập tối thiểu cần làm

Từ mục 3 Định luật Gauss trở đi, 22 bài của bản này có đề ghi đầy đủ theo bản gốc và lời giải trình bày theo từng bước (phân tích, công thức, thay số, kiểm tra, đáp số) kèm hình đề và hình lời giải.

`bai-tap-toi-thieu.typ` chỉ gồm 36 bài được giao: P1 (1.1; 1.4; 1.8; 1.9; 1.10; 1.12; 1.13; 1.15; 1.19; 2.4; 2.6; 2.9; 2.11; 2.12; 3.11; 3.14; 3.16; 4.6; 4.7; 4.8), P2 (2.3; 2.4; 2.5; 2.8; 2.9; 2.11), P3 (3.3; 3.5; 3.6; 3.12; 3.17; 3.22), P4 (4.1; 4.6; 4.8; 4.9). Các tệp trong `toi-thieu/` được **sinh tự động** từ tệp gốc theo dòng `// source-id`; không sửa trực tiếp mà sửa bài gốc rồi chạy lại:

```powershell
python bt-dien-tu/scripts/trich-bai-toi-thieu.py
typst compile bt-dien-tu/bai-tap-toi-thieu.typ bt-dien-tu/bai-tap-toi-thieu-loi-giai.pdf --root .
typst compile bt-dien-tu/bai-tap-toi-thieu.typ bt-dien-tu/bai-tap-toi-thieu-de-bai.pdf --root . --input loi-giai=khong
```

Muốn đổi danh sách bài, sửa biến `CHON` trong script.

## Kiểm tra và tái tạo nguồn

```powershell
python bt-dien-tu/scripts/kiem-tra.py
```

Lệnh trên đối chiếu danh mục với văn bản trích nguồn, kiểm tra các kết quả số chọn lọc, định luật nút, công suất, điện tích nút nổi, giới hạn của công thức và biên dịch cả hai PDF. `scripts/kiem-tra-vietphys.typ` còn kiểm tra trực tiếp kho lời giải của gói: đủ 113 bài tự luận có `sol`, số hiển thị chính xác, lời giải hiện/ẩn đúng ở cả hai chế độ. Kết quả lưu trong `kiem-tra-ket-qua.txt`. Đây không phải chứng nhận độc lập cho mọi lời giải; các bài định tính còn cần đối chiếu hình.

`scripts/trich-nguon.py` dùng PyMuPDF để tái tạo văn bản, ảnh trang và hình cắt. Không cần Python/PyMuPDF khi chỉ biên dịch Typst. Trên máy hiện tại có thể dùng bản PyMuPDF sẵn có:

```powershell
$env:PYTHONPATH = 'E:\Typst document\.pdf-tools'
python bt-dien-tu/scripts/trich-nguon.py
```

`nguon/trang-*.txt` là dữ liệu trích tự động, có lỗi thứ tự công thức; **không dùng làm bản đề đã hiệu đính**. `nguon/trang-*.png` là ảnh trang gốc để đối chiếu. `xuat/` chứa ảnh kiểm tra bố cục trong quá trình biên soạn, không được nhập vào tài liệu.
