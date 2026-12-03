# Vật lí 11 — Giao thoa và sóng dừng

Tài liệu A4 **29 trang**, dành cho học sinh cần học theo các lượt ngắn, mức độ từ cơ bản đến vận dụng vừa phải, đối chiếu mạch Sóng của Chương trình GDPT 2018.

- Bản đọc/in: [giao-thoa-song-dung.pdf](giao-thoa-song-dung.pdf).
- Tệp chính: [giao-thoa-song-dung.typ](giao-thoa-song-dung.typ).
- 22 hình vector có chú thích, bao gồm các hình nhiều ô và hình dùng lại trong bài tập.
- 43 câu chính: 24 câu chọn một đáp án, 7 câu đúng/sai (28 ý), 12 câu trả lời ngắn; lời giải ở cuối.
- Mỗi phần có kiến thức, điều kiện dùng công thức, ví dụ, lỗi thường gặp và điểm dừng để tự nhớ lại.

## Biên dịch

Từ **gốc kho** `vietphys-typst`, dùng Typst 0.15.1 trở lên:

```powershell
typst compile --root . du-an/bt-vat-ly-11/giao-thoa-song-dung.typ du-an/bt-vat-ly-11/giao-thoa-song-dung.pdf
```

Tài liệu dùng thư viện `../../vietphys.typ`, font Arial và hình CeTZ. Các phụ thuộc được nạp qua thư viện của kho. PDF là bản xuất, bị Git bỏ qua theo quy ước chung nhưng vẫn lưu tại thư mục này.

## Nội dung

| Trang | Nội dung |
|---|---|
| 1–2 | Hướng dẫn học và công cụ nền |
| 3–8 | Giao thoa sóng cơ |
| 9–14 | Giao thoa ánh sáng |
| 15–21 | Sóng dừng và thí nghiệm |
| 22 | Bảng công thức và bài tự nhớ |
| 23–24 | Bài ôn xen kẽ |
| 25–28 | Đáp án và giải thích |
| 29 | Đáp án điểm dừng, lịch ôn, nguồn đối chiếu |

`cau-hoi.typ` chứa cả đề và đáp án để các trang luyện và lời giải luôn dùng chung dữ liệu. `hinh-song.typ` chứa hình vector chỉnh sửa được. Khi sửa độ dài nội dung, cần biên dịch, kiểm tra số trang và cập nhật các tham chiếu trang nếu có thay đổi.

Nguồn đối chiếu chương trình: Bộ GD&ĐT, *Chương trình GDPT môn Vật lí*, ban hành kèm Thông tư 32/2018/TT-BGDĐT, trang 18–19; [bản PDF trên hệ thống giáo dục TP.HCM](https://filethpt.hcm.edu.vn/data/hcmedu/thptnguyenvancu/2022_5/12-ctvat-li_105202263749.pdf). Các câu hỏi và hình minh họa được biên soạn riêng.
