// Khối dạy học dùng chung: hộp nhấn có kiểu mẫu, ví dụ có lời giải, tự luyện có đáp số,
// nội dung chỉ dành cho bản giáo viên/học sinh, nhãn cấp độ. Thay cho các hàm tự viết trong từng tài liệu.
#import "../themes/theme_colors.typ": *
#import "boxes.typ": vp-badge

// ---------- Bản giáo viên / học sinh ----------
// Mặc định đọc từ tham số biên dịch: --input gv=true|false hoặc --input loi-giai=co|khong.
// Không có tham số thì coi là bản giáo viên. Đổi trong tài liệu bằng vp-set-teacher(true|false).
#let _vp-teacher-default = {
  let i = sys.inputs
  if "gv" in i { i.at("gv") == "true" } else if "loi-giai" in i { i.at("loi-giai") != "khong" } else { true }
}
#let vp-teacher = state("vp-teacher", _vp-teacher-default)
#let vp-set-teacher(value) = vp-teacher.update(value)
// Nội dung chỉ in ở một bản.
#let vp-teacher-only(body) = context if vp-teacher.get() { body }
#let vp-student-only(body) = context if not vp-teacher.get() { body }

// ---------- Hộp nhấn có tiêu đề ----------
// Kiểu mẫu: tiêu đề, màu, cách hiện (bar: tiêu đề nhỏ trên thân hộp; inline: tiêu đề đậm cùng dòng), bản hiện.
#let vp-callout-kinds = (
  tip: (title: "MẸO", color: rgb("#047857"), style: "bar"),
  trap: (title: "BẪY THƯỜNG GẶP", color: rgb("#B91C1C"), style: "bar"),
  insight: (title: "HIỂU BẢN CHẤT", color: rgb("#1D4ED8"), style: "bar"),
  proof: (title: "CHỨNG MINH CHI TIẾT", color: rgb("#6D28D9"), style: "bar"),
  require: (title: "Yêu cầu cần đạt.", color: rgb("#1F7A4D"), style: "inline"),
  remember: (title: "Ghi nhớ.", color: auto, style: "inline"),
  mistake: (title: "Lỗi thường gặp.", color: rgb("#CF373D"), style: "inline"),
  callout: (title: "Chú ý.", color: rgb("#C2410C"), style: "inline"),
  activity: (title: "Hoạt động.", color: rgb("#1D4ED8"), style: "inline"),
  experiment: (title: "Thí nghiệm.", color: rgb("#0F766E"), style: "inline"),
  hint: (title: "Gợi ý.", color: rgb("#B45309"), style: "inline"),
  teacher: (title: "Ghi chú cho giáo viên.", color: rgb("#7C3AED"), style: "inline", visible: "teacher"),
  note: (title: none, color: auto, style: "inline"),
)

// vp-callout(kind: "tip")[...]; vp-callout(kind: "tip", title: [Bảng đổi nhanh])[...]
// title: tiêu đề phụ, ghép sau tiêu đề của kiểu (MẸO — ...). Đặt full-title để thay hẳn tiêu đề.
#let vp-callout(
  body, kind: "note", title: none, full-title: auto, color: auto, style: auto,
  visible: auto, breakable: auto, fill: auto, above: 1em, below: 1em,
) = {
  // Hộp kiểu "bar" (tiêu đề riêng dòng) mặc định không tách trang để tiêu đề không đứng lẻ cuối trang.
  let breakable = if breakable == auto { (if style == auto { vp-callout-kinds.at(kind, default: vp-callout-kinds.note).style } else { style }) != "bar" } else { breakable }
  let k = vp-callout-kinds.at(kind, default: vp-callout-kinds.note)
  let st = if style == auto { k.style } else { style }
  let when = if visible == auto { k.at("visible", default: "always") } else { visible }
  let head = if full-title != auto { full-title } else if title == none { k.title } else if k.title == none { title } else if st == "bar" [#k.title — #title] else { title }
  let draw = context {
    let c = vp-resolve-color(if color != auto { color } else { k.color })
    let bg = if fill == auto { c.lighten(if st == "bar" { 92% } else { 93% }) } else { fill }
    if st == "bar" {
      block(width: 100%, fill: bg, stroke: (left: 3pt + c), radius: (right: 3pt), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 9pt),
        above: above, below: below, breakable: breakable)[
        #if head != none { block(below: 0.55em, text(font: ("Arial",), weight: "bold", size: 0.8em, fill: c, tracking: 0.05em, head)) }
        #body
      ]
    } else {
      block(width: 100%, fill: bg, stroke: (left: 3pt + c), inset: (x: 10pt, y: 7pt), above: above, below: below, breakable: breakable)[
        #if head != none [#text(fill: c, weight: "bold", head) #h(3pt)]#body
      ]
    }
  }
  if when == "teacher" { vp-teacher-only(draw) } else if when == "student" { vp-student-only(draw) } else { draw }
}

// ---------- Ví dụ có lời giải ----------
#let vp-example-counter = counter("vp-example")
// vp-example([Đề], [Lời giải]); num: auto (tự đánh số) hoặc chuỗi "A3.1";
// show-solution: "always" | "teacher" (chỉ bản giáo viên) | "none".
#let vp-example(
  stem, solution, num: auto, label: "Ví dụ", color: auto, show-solution: "always",
  style: "card", solution-label: "LỜI GIẢI",
) = {
  vp-example-counter.step()
  context {
    let c = vp-resolve-color(color)
    let n = if num == auto { vp-example-counter.display() } else { num }
    let show-sol = show-solution == "always" or (show-solution == "teacher" and vp-teacher.get())
    if style == "card" {
      block(width: 100%, stroke: 0.6pt + luma(80%), radius: 4pt, inset: 0pt, above: 1.1em, below: 1.1em)[
        #block(width: 100%, fill: luma(96%), inset: (x: 11pt, y: 8pt), radius: (top-left: 4pt, top-right: 4pt), below: 0pt)[
          #text(font: ("Arial",), weight: "bold", fill: c)[#label #n.] #stem
        ]
        #if show-sol {
          block(width: 100%, inset: (x: 11pt, top: 8pt, bottom: 10pt), above: 0pt)[
            #block(below: 0.6em, text(font: ("Arial",), weight: "bold", size: 0.8em, fill: luma(45%), tracking: 0.05em, solution-label))
            #solution
          ]
        }
      ]
    } else {
      // Kiểu gọn: nhãn đậm cùng dòng, lời giải trong khung nền nhạt.
      block(width: 100%, breakable: true, above: 11pt, below: 5pt)[#text(fill: c, weight: "bold")[#label #n.] #stem]
      if show-sol {
        block(width: 100%, breakable: true, fill: c.lighten(94%), stroke: (left: 2.5pt + c.lighten(35%)), inset: (x: 10pt, y: 7pt), below: 10pt)[
          #text(fill: c, weight: "bold")[Lời giải.] #solution
        ]
      }
    }
  }
}

// ---------- Tự luyện có đáp số ----------
// vp-practice(([Đề 1], [Đáp số 1]), ([Đề 2], [Đáp số 2]))
// answers: "always" | "teacher" | "none"; answer-label: chữ trước đáp số.
#let vp-practice(
  ..items, title: "TỰ LUYỆN", answers: "always", answer-label: [_Đáp số:_], color: auto, numbering: "1.",
) = context {
  let c = vp-resolve-color(color)
  let show-ans = answers == "always" or (answers == "teacher" and vp-teacher.get())
  block(width: 100%, above: 1.1em, below: 1.3em)[
    #if title != none { block(below: 0.7em, text(font: ("Arial",), weight: "bold", fill: c, title)) }
    #enum(numbering: numbering, spacing: 0.85em, ..items.pos().map(it => {
      if type(it) == array {
        let (q, a) = (it.at(0), it.at(1, default: none))
        if show-ans and a != none [#q \ #text(fill: c.darken(10%), size: 0.93em)[#answer-label #a]] else { q }
      } else { it }
    }))
  ]
}

// ---------- Nhãn cấp độ ----------
#let vp-levels = (
  (label: "CƠ BẢN", color: rgb("#15803D")),
  (label: "NÂNG CAO", color: rgb("#C2410C")),
  (label: "HSG QUỐC GIA", color: rgb("#B91C1C")),
)
// vp-level(1) → nhãn CƠ BẢN; vp-level(2) → NÂNG CAO; vp-level(3) → HSG QUỐC GIA.
#let vp-level(n) = {
  let l = vp-levels.at(calc.clamp(n, 1, vp-levels.len()) - 1)
  vp-badge(fill: l.color)[#l.label]
}
