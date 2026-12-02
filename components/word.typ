// Công cụ soạn văn bản kiểu Word: bảng nhiều kiểu (gộp ô, lặp tiêu đề), ô đánh dấu, dòng chấm điền,
// chữ hoa đầu đoạn, chia cột, trang ngang, tô nổi, nhãn tròn, khung mục, sơ đồ khối, chữ chìm, chữ ký, quốc hiệu.
#import "../themes/theme_colors.typ": *
#import "@preview/droplet:0.3.1": dropcap as _vp-dropcap

// ---------- Bảng ----------
// vp-table(header: ([Cột 1], [Cột 2]), [a], [b], table.cell(colspan: 2)[gộp hai ô], …)
// style: "theme" (tiêu đề nền màu chủ đạo, hàng xen kẽ) | "grid" (kẻ ô) | "lines" (chỉ kẻ ngang)
//        | "form" (kẻ ô, tiêu đề nền xám nhạt: biểu mẫu) | "plain" (không kẻ).
#let vp-table(
  ..cells, columns: auto, header: none, style: "theme", align: auto, color: auto, zebra: auto,
  repeat-header: true, keep-rows: false, inset: (x: 6pt, y: 5pt), size: auto, header-color: auto,
) = context {
  let c = vp-resolve-color(color)
  let ncol = if columns == auto { if header != none { header.len() } else { 2 } } else { columns }
  let zb = if zebra == auto { style == "theme" } else { zebra }
  let hfill = if header-color != auto { header-color } else if style == "theme" { c } else if style in ("grid", "form") { luma(238) } else { none }
  let hasHead = header != none
  let fill = (x, y) => if hasHead and y == 0 { hfill } else if zb and calc.even(y) { c.lighten(95%) } else { none }
  let stroke = if style == "theme" { 0.4pt + luma(75%) } else if style in ("grid", "form") { 0.5pt + luma(55%) } else if style == "lines" {
    (x, y) => (top: if y == 0 { 0.9pt + luma(30%) } else if hasHead and y == 1 { 0.6pt + luma(30%) } else { none }, bottom: 0.4pt + luma(75%))
  } else { none }
  let al = if align != auto { align } else { (x, y) => if hasHead and y == 0 { center + horizon } else { left + horizon } }
  let headCells = if hasHead { header.map(h => if style == "theme" { text(fill: white, weight: "bold", h) } else { text(weight: "bold", h) }) } else { () }
  set par(justify: false)
  set text(size: size) if size != auto
  set table.cell(breakable: false) if keep-rows
  table(
    columns: ncol, align: al, inset: inset, stroke: stroke, fill: fill,
    ..(if hasHead { (table.header(repeat: repeat-header, ..headCells),) } else { () }),
    ..cells.pos(),
  )
}

// ---------- Ô đánh dấu, nút chọn, dòng điền ----------
// vp-checkbox() ☐, vp-checkbox(checked: true) ☑, vp-checkbox(label: [Đồng ý]).
#let vp-checkbox(checked: false, label: none, color: auto, size: 0.82em) = context {
  let c = vp-resolve-color(color)
  let b = box(width: size, height: size, baseline: 0.12em, radius: 1.5pt,
    stroke: 0.8pt + (if checked { c } else { luma(90) }), fill: if checked { c.lighten(88%) } else { white },
    if checked { align(center + horizon, text(size: size * 0.95, weight: "bold", fill: c.darken(15%), "✓")) })
  if label == none { b } else [#b#h(0.35em)#label]
}
#let vp-radio(selected: false, label: none, color: auto, size: 0.82em) = context {
  let c = vp-resolve-color(color)
  let b = box(baseline: 0.12em, circle(radius: size / 2, stroke: 0.8pt + (if selected { c } else { luma(90) }), fill: white,
    if selected { align(center + horizon, circle(radius: size / 4, fill: c)) }))
  if label == none { b } else [#b#h(0.35em)#label]
}
// Dòng chấm hoặc dòng kẻ để điền: vp-blank(), vp-blank(width: 4cm), vp-blank(width: 1fr) (kéo tới cuối dòng).
#let vp-blank(width: 3cm, style: "dots") = if style == "dots" {
  box(width: width, repeat(text(fill: luma(110))[.]))
} else {
  box(width: width, height: 0.8em, stroke: (bottom: 0.5pt + luma(90)))
}

// ---------- Điểm dừng tab kiểu Word ----------
// vp-tabs([Ngày sinh:], [Nơi sinh:], [], stops: ((pos: 9cm, leader: "dot"), (pos: 16cm, leader: "dot")))
// Mỗi đối số là đoạn chữ giữa hai dấu tab. pos đo từ lề trái vùng chữ; start là chỗ bắt đầu dòng (thụt lề dòng đầu).
// align: "left" | "center" | "right"; leader: none | "dot" | "hyphen" | "line". Không còn điểm dừng thì nhảy tới bội kế tiếp của interval.
// Chỉ khoảng trống của từng dấu tab nằm trong context (đo chữ); các đoạn chữ đứng ngoài để vẫn tự xuống dòng
// như Word khi dài quá ô hay quá lề (nội dung trong context không ngắt dòng được).
#let vp-tabs(..segs, stops: (), start: 0pt, interval: 1.27cm) = {
  let segs = segs.pos()
  if segs.len() == 0 { return }
  let fill(leader, w) = if w <= 0pt { [] } else if leader == "dot" { box(width: w, repeat(gap: 0.5pt)[.]) } else if leader == "hyphen" { box(width: w, repeat[-]) } else if leader == "line" { box(width: w, height: 0.75em, stroke: (bottom: 0.5pt)) } else { h(w) }
  // Khoảng trống trước đoạn chữ thứ i: dàn lại từ đầu dòng tới dấu tab thứ i.
  let gap(i) = context {
    // Kẹp giữa hai hộp rỗng để measure tính cả dấu cách ở đầu, cuối đoạn chữ (như khi đứng trong dòng).
    let wid(s) = measure([#box()#s#box()]).width
    let x = start + wid(segs.at(0))
    let result = []
    for j in range(1, i + 1) {
      let w = wid(segs.at(j))
      let stop = stops.find(t => t.pos > x + 0.5pt)
      let (pos, al, leader) = if stop != none { (stop.pos, stop.at("align", default: "left"), stop.at("leader", default: none)) } else {
        ((calc.floor(x / interval + 0.001) + 1) * interval, "left", none)
      }
      let at = if al == "right" { calc.max(x, pos - w) } else if al == "center" { calc.max(x, pos - w / 2) } else { pos }
      if j == i { result = fill(leader, at - x) }
      x = at + w
    }
    result
  }
  segs.at(0)
  for i in range(1, segs.len()) { gap(i); segs.at(i) }
}

// ---------- Chữ hoa đầu đoạn, chia cột, trang ngang, tô nổi ----------
// vp-dropcap(lines: 3)[Đoạn văn…]: chữ đầu tiên cao bằng `lines` dòng, các dòng bên cạnh lùi vào.
#let vp-dropcap(body, lines: 2, color: auto, font: auto, gap: 4pt) = context {
  let c = vp-resolve-color(color)
  _vp-dropcap(height: lines, gap: gap, justify: true,
    transform: l => text(fill: c, weight: "bold", ..(if font != auto { (font: font) } else { (:) }), l), body)
}
// vp-columns(2)[…]: một đoạn chia nhiều cột (không phải cả trang).
#let vp-columns(count, body, gutter: 1.2em) = block(width: 100%, columns(count, gutter: gutter, body))
// vp-landscape[…]: phần nội dung in trên trang nằm ngang (bảng rộng), xong quay lại trang dọc.
#let vp-landscape(body) = page(flipped: true, body)
// vp-mark[…]: tô nền như bút dạ quang.
#let vp-mark(body, color: rgb("#FFF3A3")) = highlight(fill: color, extent: 1pt, body)

// ---------- Nhãn tròn, khung mục ----------
// vp-pill[Đã duyệt], vp-pill(color: red)[Cần sửa]
#let vp-pill(body, color: auto, size: 0.75em) = context {
  let c = vp-resolve-color(color)
  box(fill: c.lighten(90%), stroke: 0.65pt + c.lighten(25%), inset: (x: 5.5pt, y: 1.8pt), radius: 9pt,
    text(font: ("Segoe UI", "Arial"), fill: c.darken(15%), weight: "bold", size: size, body))
}
// vp-title-box("I", [Tổng quan], subtitle: [...]): khung mục lớn nền nhạt, viền trái nhấn (kiểu đề cương, báo cáo).
#let vp-title-box(num, title, subtitle: none, color: auto, accent: rgb("#CF373D"), upper-case: true) = context {
  let c = vp-resolve-color(color)
  block(width: 100%, breakable: false, sticky: true, above: 1.1em, below: 0.55em, fill: c.lighten(92%),
    stroke: (left: 3.5pt + accent, top: 0.6pt + c.lighten(45%), right: 0.6pt + c.lighten(45%), bottom: 0.6pt + c.lighten(45%)),
    inset: (x: 9pt, y: 6pt), radius: (right: 2.5pt))[
    #set par(justify: false, leading: 0.45em)
    #text(weight: "bold", fill: c.darken(20%))[#if num != none [#num. ]#if upper-case { upper(title) } else { title }]
    #if subtitle != none [\ #text(size: 0.88em, style: "italic", fill: luma(35%), subtitle)]
  ]
}

// ---------- Sơ đồ khối đơn giản ----------
// vp-flow-box[Bước 1], vp-arrow(), vp-flow-box(color: green)[Bước 2]: sơ đồ quy trình không cần CeTZ.
#let vp-flow-box(body, color: auto, fill: auto, dashed: false, width: 100%, radius: 4pt) = context {
  let c = vp-resolve-color(color)
  block(width: width, breakable: false, fill: if fill == auto { c.lighten(93%) } else { fill },
    stroke: (paint: c, thickness: 0.8pt, dash: if dashed { "dashed" } else { none }), inset: (x: 7pt, y: 5pt), radius: radius,
    align(center, body))
}
#let vp-arrow(dir: "down", label: none, color: auto, length: 1.1em) = context {
  let c = vp-resolve-color(color)
  let sym = (down: "↓", up: "↑", right: "→", left: "←", both: "↕").at(dir, default: "↓")
  let a = text(fill: c, size: length * 1.3, weight: "bold", sym)
  if dir in ("down", "up", "both") { align(center, if label == none { a } else [#a #text(size: 0.8em, fill: c, label)]) } else { box(baseline: 0.1em, if label == none { a } else [#text(size: 0.8em, fill: c, label)#a]) }
}

// ---------- Văn bản hành chính, chữ chìm ----------
// Quốc hiệu, tiêu ngữ (có gạch dưới ngắn).
#let vp-national-motto(size: 0.92em) = align(center)[
  #set text(size: size)
  #text(weight: "bold")[CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM] \
  #text(weight: "bold")[Độc lập – Tự do – Hạnh phúc]
  #v(-0.6em)
  #line(length: 4.6cm, stroke: 0.6pt)
]
// Đầu văn bản hai cột: bên trái cơ quan, bên phải quốc hiệu (mặc định) hoặc nội dung tùy ý.
#let vp-doc-header(left, right: auto, columns: (1fr, 1.6fr), size: 0.92em) = {
  set par(justify: false)
  grid(
    columns: columns, column-gutter: 1em,
    align(center, text(size: size, left)), if right == auto { vp-national-motto(size: size) } else { align(center, text(size: size, right)) },
  )
}
// Khung chữ ký: vp-signature(place: [TP. Hồ Chí Minh], role: [Người thực hiện], name: [Nguyễn Văn A]).
#let vp-signature(place: none, date: auto, role: [], name: [], note: [(Ký và ghi rõ họ tên)], width: 62%, space: 2.2cm, side: right) = {
  let d = if date == auto { let t = datetime.today(); [ngày #t.day() tháng #t.month() năm #t.year()] } else { date }
  align(side, block(width: width, breakable: false, align(center)[
    #if place != none or d != none [#emph[#if place != none [#place, ]#d] \ ]
    #text(weight: "bold", role) \
    #if note != none { text(size: 0.88em, style: "italic", note) }
    #v(space)
    #text(weight: "bold", name)
  ]))
}
// Chữ chìm sau trang: #set page(background: vp-watermark[BẢN NHÁP])
#let vp-watermark(body, color: luma(225), angle: -35deg, size: 64pt) = rotate(angle, text(size: size, weight: "bold", fill: color, body))

// ---------- Tài liệu hướng dẫn phần mềm ----------
// Phím bấm: vp-kbd("Ctrl+M") -> [Ctrl] + [M].
#let vp-kbd(keys) = {
  let one(k) = box(fill: luma(97%), stroke: (paint: luma(70%), thickness: 0.5pt), radius: 2.5pt, inset: (x: 3.5pt, y: 0pt), outset: (y: 2.5pt),
    baseline: 0pt, text(font: ("Arial",), size: 0.82em, weight: "bold", fill: luma(25%), k))
  box(keys.split("+").map(k => one(k.trim())).join([#h(1.5pt)+#h(1.5pt)]))
}
// Ảnh chụp màn hình có khung đánh dấu và số thứ tự.
// size: kích thước gốc (đơn vị điểm ảnh) mà các mốc đo theo; marks: mảng (n: 1, x:, y:, w:, h:) cùng đơn vị.
// vp-screenshot(image("hinh/giao-dien.png"), size: (1280, 800), marks: ((n: 1, x: 10, y: 40, w: 60, h: 24),))
#let vp-screenshot(body, size: none, marks: (), color: rgb("#E8590C"), width: 100%, radius: 4pt) = layout(avail => {
  let W = if type(width) == ratio { avail.width * width } else if type(width) == relative { avail.width * width.ratio + width.length } else { width }
  let k = if size == none { 0pt } else { W / size.at(0) }
  let H = if size == none { auto } else { size.at(1) * k }
  block(width: W, height: H, stroke: 0.6pt + luma(78%), radius: radius, clip: true, breakable: false, {
    set image(width: W)
    body
    for m in marks {
      let (x, y, w, h) = (m.x * k, m.y * k, m.at("w", default: 0) * k, m.at("h", default: 0) * k)
      if w > 0pt and h > 0pt { place(top + left, dx: x - 1.5pt, dy: y - 1.5pt, rect(width: w + 3pt, height: h + 3pt, stroke: 1.5pt + color, radius: 3pt)) }
      if "n" in m {
        let r = 6.5pt
        // Tâm số tròn: mặc định ở góc trên trái khung; bx, by (cùng đơn vị với size) dời tâm so với góc đó.
        let (cx, cy) = (x + m.at("bx", default: 0) * k, y + m.at("by", default: 0) * k)
        place(top + left, dx: calc.min(W - 2 * r, calc.max(0pt, cx - r)), dy: calc.max(0pt, cy - r),
          circle(radius: r, fill: color, stroke: 0.8pt + white, align(center + horizon, text(font: ("Arial",), size: 7.5pt, weight: "bold", fill: white, str(m.n)))))
      }
    }
  })
})
// Số tròn dùng trong lời giải thích, cùng màu với vp-screenshot: vp-step-num(3).
#let vp-step-num(n, color: rgb("#E8590C")) = box(baseline: 1.5pt, circle(radius: 5.5pt, fill: color, align(center + horizon, text(font: ("Arial",), size: 6.5pt, weight: "bold", fill: white, str(n)))))
// Chú thích cho các số trên ảnh: vp-legend((1, [Thanh lệnh]), (2, [Nút xuất PDF]), columns: 2).
#let vp-legend(..items, columns: 2, color: rgb("#E8590C"), size: 0.92em) = block(width: 100%, above: 0.7em, below: 1em, {
  set par(justify: false, leading: 0.55em)
  set text(size: size)
  grid(columns: (1fr,) * columns, column-gutter: 1.2em, row-gutter: 0.6em,
    ..items.pos().map(((n, body)) => grid(columns: (auto, 1fr), column-gutter: 0.45em, vp-step-num(n, color: color), body)))
})
