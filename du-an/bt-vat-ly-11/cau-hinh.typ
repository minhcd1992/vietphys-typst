#import "../../vietphys.typ": *
#let muc = rgb("175E79")
#let nho = vp-callout.with(kind: "remember", full-title: [CHỐT 1 Ý], color: muc, above: 7pt, below: 7pt)
#let bay = vp-callout.with(kind: "mistake", full-title: [DỄ NHẦM], above: 7pt, below: 7pt)
#let dung = vp-callout.with(kind: "activity", full-title: [DỪNG 20 GIÂY], above: 7pt, below: 7pt)
#let vd = vp-example.with(style: "compact", color: muc)
#let bang = vp-table.with(color: muc, size: 10.5pt, inset: (x: 6pt,y: 5pt), keep-rows: true)
#let hinh = vp-figure.with()

#let dinh-dang(body) = {
  show: vp-workbook.with(
    title: "Giao thoa & sóng dừng — Vật lí 11",
    page: (
      font: "Arial", font-size: 11pt, leading: 0.55em,
      margin: (left: 18mm, right: 18mm, top: 19mm, bottom: 18mm),
      theme-color: muc, hierarchy: "standalone", frac-size: "normal",
      heading-theme: vp-heading-theme-native.with(paragraph-indent: 0pt, numbering: none),
      header-ascent: 7pt, footer-descent: 8pt,
    ),
    questions: (q-spacing: 9pt, stem-spacing: 5pt, option-gap: 5pt,
      keep-together: ("mcq","tf","short"), tf-inset: (x: 5pt,y: 4pt),
      show-answers: false, show-solutions: false, show-levels: false, show-sources: false),
    header: vp-header(left-text: "VẬT LÍ 11 • CT GDPT 2018", right-text: "GIAO THOA & SÓNG DỪNG", color: muc, line-width: 0.4pt),
    footer: vp-footer(left-text: "Nhìn hình • Nhớ ý • Tự làm", center-text: context counter(page).display("1 / 1"), color: muc, line-width: 0.4pt),
  )
  set text(lang: "vi")
  set par(justify: false, first-line-indent: 0pt, spacing: 0.7em)
  set list(indent: 12pt, body-indent: 6pt, spacing: 5pt)
  set enum(indent: 12pt, body-indent: 6pt, spacing: 5pt)
  set heading(numbering: none)
  show math.equation.where(block: true): set block(above: 7pt, below: 7pt)
  show figure: set block(above: 8pt, below: 8pt, breakable: false)
  show figure.caption: set text(size: 9pt, fill: luma(35%))
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, fill: muc, inset: (x: 10pt,y: 9pt), radius: 3pt, above: 0pt, below: 11pt,
      text(size: 16pt, weight: "bold", fill: white, it.body))
  }
  show heading.where(level: 2): it => block(above: 11pt, below: 6pt, sticky: true,
    text(size: 12pt, weight: "bold", fill: muc, it.body))
  body
}
