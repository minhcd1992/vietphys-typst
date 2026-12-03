// Biên dịch từ gốc kho: typst compile --root . du-an/bt-vat-ly-11/giao-thoa-song-dung.typ
#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "hinh-song.typ": *
#show: dinh-dang

= GIAO THOA & SÓNG DỪNG
#text(size: 24pt, weight: "bold", fill: muc)[Nhìn được hình.\ Nhớ được ý.\ Làm được bài.]
#v(5pt)
*Vật lí 11 · Chương trình GDPT 2018*\
Lý thuyết • Công thức • Ví dụ mẫu • Ba kiểu câu hỏi

#hinh(hinh-song-dung(n: 3, dai: [$ell=3lambda/2$]), caption: [Ba bụng, bốn nút. Mỗi bụng chiếm nửa bước sóng. Hai đường là hai thời điểm cách nhau nửa chu kì.])

#nho[Không cần học liền một mạch. Mỗi lượt làm xong *một trang hoặc một nhóm 3 câu*, rồi tự nói lại một điều vừa hiểu.]

#bang(columns: (1.5fr, 3fr, 0.8fr), header: ([Chặng], [Em sẽ làm được], [Trang]),
  [Khởi động], [Đọc đồ thị, đổi đơn vị, dùng $v=lambda f$], [2],
  [Giao thoa sóng cơ], [Nhận cực đại–cực tiểu, đếm điểm, tìm bước sóng], [3–8],
  [Giao thoa ánh sáng], [Tính khoảng vân, vị trí, số vân và xử lí số liệu], [9–14],
  [Sóng dừng], [Đọc nút–bụng, chọn điều kiện hai đầu, đo tốc độ], [15–21],
  [Ôn xen kẽ], [Chọn đúng công thức khi các chủ đề trộn lẫn], [22–24],
  [Tự kiểm tra], [Đáp án có giải thích và kế hoạch ôn lại], [25–29],
)

== Cách dùng trong một lượt 8–12 phút
1. *Nhìn:* đọc tiêu đề và hình, xác định các kí hiệu.
2. *Nhớ:* che khung “Chốt 1 ý”, nói hoặc viết lại công thức.
3. *Làm:* tự giải trước khi xem lời giải; sai thì ghi đúng *một lỗi cụ thể*.

Họ tên: #vp-blank(width: 7cm) #h(8pt) Lớp: #vp-blank(width: 2cm)

= 00 · Ba công cụ mang theo
== 1. Một hệ thức nối cả ba chủ đề
$ v=lambda f=lambda/T quad ; quad f=1/T $
#bang(columns:(1fr,2fr,1fr),header:([Kí hiệu],[Ý nghĩa],[Đơn vị SI]),
  [$v$],[Tốc độ truyền sóng],[$"m/s"$],
  [$lambda$],[Bước sóng: quãng đường sóng truyền trong một chu kì],[$"m"$],
  [$f$],[Số dao động trong một giây],[$"Hz"$],
  [$T$],[Thời gian một dao động],[$"s"$],
)

== 2. Nhìn trục trước khi đọc đồ thị
#hinh(hinh-song-co-ban(), caption: [Hai đỉnh liền nhau: trục ngang là vị trí thì đọc λ; trục ngang là thời gian thì đọc T.])
#bay[Biên độ $A$ là độ lệch lớn nhất khỏi vị trí cân bằng; khoảng từ đỉnh đến đáy là $2A$. Tốc độ truyền sóng khác tốc độ dao động của một phần tử.]

== 3. Đổi đơn vị trước, bấm máy sau
$ 1 "cm"=10^(-2) "m"; quad 1 "mm"=10^(-3) "m" $
$ 1 "μm"=10^(-6) "m"; quad 1 "nm"=10^(-9) "m" $
#vd(num: "0", [Một sóng có $f=25 "Hz"$, $lambda=8 "cm"$. Tính $v$ và $T$.], [Đổi $8 "cm"=0,08 "m"$. Khi đó $v=0,08 times 25=2 "m/s"$; $T=1/25=0,04 "s"$.])

#dung[Điền không nhìn mẫu: $600 "nm"=$ #vp-blank(width: 2cm) $"μm"$; $1,2 "mm"=$ #vp-blank(width: 2cm) $"m"$. Đáp án tự kiểm ở trang 29.]

#include "01-song-co.typ"
#include "02-anh-sang.typ"
#include "03-song-dung.typ"
#include "04-on-tap.typ"
#include "05-dap-an.typ"
