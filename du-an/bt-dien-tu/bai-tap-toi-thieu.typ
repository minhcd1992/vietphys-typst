// Bản trích các bài "Bài tập tối thiểu cần làm" (đề + lời giải).
// Nội dung trong toi-thieu/ được sinh từ tệp gốc bằng scripts/trich-bai-toi-thieu.py.
#import "../../vietphys.typ": *
#import "cau-hinh.typ": *
#import "bia.typ": trang-bia

// Tên phần hiện tại cho đầu trang: ưu tiên tiêu đề cấp 1 trên trang, nếu không lấy phần gần nhất phía trước.
#let phan-hien-tai = context {
  let p = here().page()
  let tren-trang = query(heading.where(level: 1, outlined: true)).filter(h => h.location().page() == p)
  let truoc = query(heading.where(level: 1, outlined: true).before(here()))
  let h = if tren-trang.len() > 0 { tren-trang.first() } else if truoc.len() > 0 { truoc.last() } else { none }
  if h != none { h.body }
}

#show: vp-workbook.with(
  title: "Bài tập Điện từ học",
  page: dien-tu-page,
  questions: dien-tu-questions,
  header: vp-header(
    left-text: "Bài tập",
    center-text: "ĐIỆN TỪ HỌC",
    right-text: phan-hien-tai,
    color: rgb("52636b"),
    line-width: 0.4pt,
  ),
  footer: vp-footer(
    left-text: "Chung Diệu Minh",
    center-text: context counter(page).display("1"),
    right-text: "51.01.102.011-K51 SPLY",
    color: rgb("52636b"),
    line-width: 0.4pt,
  ),
)
#set document(author: "Biên soạn từ tài liệu của thầy Phạm Nguyễn Thành Vinh và cô Trương Đặng Hoài Thu")
#vp-set-question-style(prefix: "Bài", lines: 0)

#trang-bia(loi-giai: co-loi-giai)
#counter(page).update(1)

#outline(title: [Mục lục], depth: 2)
#pagebreak()

= Phần 1. Tĩnh điện học
== 1. Định luật Coulomb — Điện trường
#include "toi-thieu/p1-01-dien-truong.typ"
== 2. Điện thế
#include "toi-thieu/p1-02-dien-the.typ"
== 3. Định luật Gauss
#include "toi-thieu/p1-03-gauss.typ"
== 4. Tụ điện — Điện môi
#include "toi-thieu/p1-04-tu-dien.typ"
#pagebreak()
= Phần 2. Dòng điện không đổi
#include "toi-thieu/p2-dong-dien.typ"
#pagebreak()
= Phần 3. Từ trường
#include "toi-thieu/p3-tu-truong.typ"
#pagebreak()
= Phần 4. Cảm ứng điện từ
#include "toi-thieu/p4-cam-ung.typ"
