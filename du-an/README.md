# Các dự án tài liệu

Mọi tài liệu soạn bằng gói vietphys nằm ở đây, mỗi dự án một thư mục. Tài liệu nạp gói qua `../../vietphys.typ`
(tệp ở thư mục con sâu hơn thì thêm `../`) và biên dịch từ **gốc kho** với `--root .`, ví dụ:

```powershell
typst compile --root . du-an/tai-lieu-hsg/dong-hoc.typ
```

Cấu trúc chung của kho xem ở [README gốc](../README.md#cấu-trúc-kho).

| Dự án | Đối tượng | Tài liệu chính | Ghi chú |
|---|---|---|---|
| `bt-vat-ly-11/` | Lớp 11, CT GDPT 2018 | `giao-thoa-song-dung.typ` | 29 trang; giao thoa cơ, ánh sáng, sóng dừng; 22 hình vector và 43 câu có lời giải |
| `bt-vat-ly-12/` | Lớp 12, thi tốt nghiệp THPT | `30-cau-*.typ`, `bt-ds-thanh-cd.typ`, `on-tap-tu-truong.typ` | Đúng/sai theo chủ đề; hình ở `hinh-ve*.typ` |
| `sbt-vat-li-10/` | Lớp 10 | `main.typ` (gộp chương → bài) | Sách bài tập; quy trình nhập bài ở `README.md` và `GEMINI.md` (gốc kho) |
| `bt-co-c1/` | Bài tập cơ học | `main.typ` (gộp ví dụ và bài tập) | Chương 1 động học chất điểm; hình gốc cắt từ bản scan ở `reference/` |
| `bt-dien-tu/` | Đại học, học phần Điện từ học | `main.typ`, `bai-tap-toi-thieu.typ`, `de-trac-nghiem.typ`… | 113 bài tự luận; xem `README.md` |
| `tai-lieu-hsg/` | HSG THPT, từ nền tảng đến quốc gia | mỗi chuyên đề một tệp | `ban-do-chuyen-de.typ` là lộ trình chuyên đề |
| `bt-xstk/` | Đại học | `bt-xstk.typ` | Xác suất thống kê trong vật lí |
| `web-dao-dong/` | Lớp 11 | `ly-thuyet-dao-dong-co-hoc.typ` | Kèm trang web tĩnh |
| `bai-bao-socrates-ai/` | Nghiên cứu | `main.typ` | Bài báo, slide, đề cương NCKH |

## Quy ước trong mỗi dự án

- `nguon/`: tài liệu gốc (PDF đề, văn bản trích). PDF trong `nguon/` **được git sao lưu**; mọi PDF khác là bản xuất, tạo lại được nên git bỏ qua.
- `hinh/` hoặc `images/`: hình CeTZ và ảnh của dự án.
- Bản xuất đặt cạnh tệp nguồn: `<ten>-giao-vien.pdf`, `<ten>-hoc-sinh.pdf`. Bản học sinh dựng bằng `--input loi-giai=khong`.
- Tệp kiểm tra tạm đặt trong `.kiem-tra/<ten-viec>/` ở gốc kho (không theo dõi bằng git).
- Dự án không import tệp của dự án khác; chỉ dùng chung gói vietphys.
- Dùng hàm của gói (`vp-callout`, `vp-example`, `vp-table`…) thay vì tự viết hàm ở đầu tài liệu; thiếu gì thì bổ sung vào gói.

## Mở bằng Vietphys Studio

Tệp → Mở dự án… → chọn một thư mục trong `du-an/`. App liệt kê các tệp `.typ`, đánh dấu tài liệu chính và khi mở
một tài liệu thì nhập luôn các tệp con nó `#include`.

## Trước và sau khi sửa gói vietphys

```powershell
python scripts/so-anh-tai-lieu.py chup   # trước khi sửa: dựng mọi tài liệu làm mốc
python scripts/so-anh-tai-lieu.py so     # sau khi sửa: báo tài liệu và trang nào bị lệch
```

Ảnh trang trước | sau của các trang lệch nằm ở `.kiem-tra/so-anh/khac/`.
