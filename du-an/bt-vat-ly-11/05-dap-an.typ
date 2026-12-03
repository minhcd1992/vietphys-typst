#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "cau-hoi.typ": *

#set text(size:10.5pt)
= 23 · Đáp án C — Giao thoa sóng cơ
#bang(columns:6,header:([C1],[C2],[C3],[C4],[C5],[C6]),..co-tn.map(q=>q.ans))
== Trắc nghiệm: vì sao chọn đáp án này?
#for (j,q) in co-tn.enumerate() {
  block(above:5pt,below:5pt,breakable:false)[*C#(j+1) · #q.ans.* #q.sol]
}
== Đúng/sai: đọc theo thứ tự a – b – c – d
#for (j,q) in co-ds.enumerate() {
  block(above:7pt,below:7pt,breakable:false)[*C#(j+7) · #q.ans-tf.join(" – ").*\ #q.sol]
}
== Trả lời ngắn
#for (j,q) in co-ngan.enumerate() {
  block(above:7pt,below:7pt,breakable:false)[*C#(j+9) · Đáp số: #q.ans.*\ #q.sol]
}
#nho[Chữa C2/C7: kiểm tra tỉ số $abs(delta)/lambda$. Chữa C4/C10: liệt kê hẳn các $k$ nguyên. Chữa C5/C11: nhìn xem đo dọc đường nào.]

= 24 · Đáp án A — Giao thoa ánh sáng
#bang(columns:6,header:([A1],[A2],[A3],[A4],[A5],[A6]),..sang-tn.map(q=>q.ans))
== Trắc nghiệm: vì sao chọn đáp án này?
#for (j,q) in sang-tn.enumerate() {
  block(above:5pt,below:5pt,breakable:false)[*A#(j+1) · #q.ans.* #q.sol]
}
== Đúng/sai: đọc theo thứ tự a – b – c – d
#for (j,q) in sang-ds.enumerate() {
  block(above:7pt,below:7pt,breakable:false)[*A#(j+7) · #q.ans-tf.join(" – ").*\ #q.sol]
}
== Trả lời ngắn
#for (j,q) in sang-ngan.enumerate() {
  block(above:7pt,below:7pt,breakable:false)[*A#(j+9) · Đáp số: #q.ans.*\ #q.sol]
}
#nho[Chữa A2/A3: viết vị trí lên một trục có O. Chữa A6/A8: đếm khoảng thay vì đếm vân. Chữa A7/A10: đưa về bất đẳng thức và kiểm tra hai mép.]

= 25 · Đáp án D — Sóng dừng
#bang(columns:6,header:([D1],[D2],[D3],[D4],[D5],[D6]),..dung-tn.map(q=>q.ans))
== Trắc nghiệm: vì sao chọn đáp án này?
#for (j,q) in dung-tn.enumerate() {
  block(above:5pt,below:5pt,breakable:false)[*D#(j+1) · #q.ans.* #q.sol]
}
== Đúng/sai: đọc theo thứ tự a – b – c – d
#for (j,q) in dung-ds.enumerate() {
  block(above:7pt,below:7pt,breakable:false)[*D#(j+7) · #q.ans-tf.join(" – ").*\ #q.sol]
}
== Trả lời ngắn
#for (j,q) in dung-ngan.enumerate() {
  block(above:7pt,below:7pt,breakable:false)[*D#(j+9) · Đáp số: #q.ans.*\ #q.sol]
}
#nho[Chữa D3/D4/D7: ghi số bụng bên cạnh số nút. Chữa D5/D8: phác hai đầu nút–bụng. Chữa D11: lấy hiệu hai chiều dài cộng hưởng trước.]

= 26 · Đáp án T — Ôn xen kẽ
#bang(columns:6,header:([T1],[T2],[T3],[T4],[T5],[T6]),..tron-tn.map(q=>q.ans))
== Trắc nghiệm: vì sao chọn đáp án này?
#for (j,q) in tron-tn.enumerate() {
  block(above:6pt,below:6pt,breakable:false)[*T#(j+1) · #q.ans.* #q.sol]
}
== Đúng/sai
#for q in tron-ds {
  block(above:8pt,below:8pt,breakable:false)[*T7 · #q.ans-tf.join(" – ").*\ #q.sol]
}
== Trả lời ngắn
#for (j,q) in tron-ngan.enumerate() {
  block(above:8pt,below:8pt,breakable:false)[*T#(j+8) · Đáp số: #q.ans.*\ #q.sol]
}

== Đừng chỉ cộng số câu đúng
#bang(columns:(1fr,2fr,2fr),header:([Mã câu sai],[Lỗi cụ thể],[Câu nhắc cho lần sau]),
 [Ví dụ: T4],[Lấy 7,2 chia 7 vân.],[7 vân chỉ tạo 6 khoảng.],
 [#vp-blank(width:1.5cm)],[#vp-blank(width:4cm)],[#vp-blank(width:4cm)],
 [#vp-blank(width:1.5cm)],[#vp-blank(width:4cm)],[#vp-blank(width:4cm)],
)

= 27 · Nhớ lại sau khi gấp tài liệu
== Đáp án những điểm dừng
#bang(columns:(0.7fr,4fr),header:([Trang],[Tự kiểm nhanh]),
 [2],[$600 "nm"=0,6 "μm"$; $1,2 "mm"=0,0012 "m"$.],
 [4],[0 → cực đại; 2,5 → cực tiểu; 1,2 → trung gian. Ở trung trực, hai nguồn cùng pha cho cực đại với mọi $lambda$.],
 [5],[$lambda/2$. Vì $delta=ell-2x$, khi $x$ tăng $Delta x$ thì $delta$ giảm $2Delta x$.],
 [6],[Tìm $lambda$ → xét $delta$ hoặc tỉ số $abs(delta)/lambda$.],
 [9],[$a$ thường ở mm; $D$ thường ở m. Che một khe thì mất hệ vân giao thoa hai khe (vẫn có thể có nhiễu xạ của một khe).],
 [11],[Hai mép đều là vân tối; giữa hai mép có 7 sáng, 6 tối, cộng thêm 2 tối ở mép.],
 [13],[Sáng bậc 3: $3i$; tối thứ 3: $2,5i$.],
 [16],[Không: khi bụng qua vị trí cân bằng thì li độ bằng 0, biên độ vẫn là 4 mm.],
 [18],[Nút–nút: $40 "Hz"$; nút–bụng: $60 "Hz"$.],
 [22],[Cực tiểu; 7 khoảng; 4 bụng; $36 "Hz"$.],
)

== Lịch ôn gợi ý: ngắn nhưng có quay lại
- *Ngay sau buổi học:* tự vẽ một hình và viết một công thức, không nhìn mẫu.
- *Sau 1 ngày:* làm lại 2 câu từng sai, giải thích bằng một câu vì sao chọn công thức.
- *Sau 3 ngày:* trộn 1 câu sóng cơ, 1 câu ánh sáng, 1 câu sóng dừng.
- *Sau 7 ngày:* làm lại trang 23–24, rồi so sánh lỗi với lần trước.

#vp-callout(kind:"tip",full-title:[KHI VỪA MẤT TẬP TRUNG],above:7pt,below:7pt)[Đặt bút vào tiêu đề gần nhất. Chỉ đọc “Chốt 1 ý”, chỉ tên các kí hiệu trên hình, rồi làm một bước nhỏ. Không cần đọc lại từ đầu cả chương.]

== Phạm vi và nguồn đối chiếu
Tài liệu gồm *24 câu chọn đáp án, 7 câu đúng/sai (28 ý) và 12 câu trả lời ngắn*. Các ví dụ, số liệu luyện tập và hình vector được biên soạn riêng. Bài tập tập trung nhận biết, thông hiểu và vận dụng vừa phải; không đưa các bài đếm quỹ tích phức tạp, bản mỏng hay giao thoa nhiều bức xạ vào phần luyện chính.

Nguồn đối chiếu: *Bộ GD&ĐT, Chương trình GDPT môn Vật lí*, ban hành kèm Thông tư 32/2018/TT-BGDĐT, mục Sóng lớp 11, trang 18–19: giao thoa, thí nghiệm Young, sóng dừng và đo tốc độ truyền âm. #link("https://filethpt.hcm.edu.vn/data/hcmedu/thptnguyenvancu/2022_5/12-ctvat-li_105202263749.pdf")[Bản PDF chương trình trên hệ thống giáo dục TP.HCM].

*Gợi ý cho giáo viên:* mỗi lượt giao 3 câu; yêu cầu học sinh chỉ hình và nói điều kiện áp dụng trước khi thay số. Chấp nhận cách giải tương đương và đơn vị đúng, không buộc học thuộc nguyên văn lời giải.
