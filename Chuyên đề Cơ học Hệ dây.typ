// =========================================================================
// CHUYÊN ĐỀ CƠ HỌC VẬT RẮN & HỆ DÂY: BIẾN CỐ ĐỘT NGỘT (t = 0^- -> 0^+)
// Biên dịch với Typst >= 0.14 | Gói vẽ hình: @preview/cetz:0.5.2
// =========================================================================

#import "@preview/cetz:0.5.2"

// --- 1. BẢNG MÀU & THIẾT LẬP TRANG ---
#let c-ink    = rgb("#0f172a")   // Đen mực chính
#let c-muted  = rgb("#475569")   // Xám chú thích
#let c-cyan   = rgb("#0891b2")   // Xanh cyan nhấn chính
#let c-cyan-d = rgb("#0e7490")   // Xanh cyan đậm (tiêu đề / viền)
#let c-cyan-l = rgb("#ecfeff")   // Nền xanh cyan rất nhạt
#let c-bg     = rgb("#f8fafc")   // Nền xám rất nhạt
#let c-border = rgb("#cbd5e1")   // Viền khung mảnh
#let c-alert  = rgb("#be123c")   // Đỏ đậm nhấn bẫy hiện tượng / vết cắt

#set page(
  paper: "a4",
  margin: (top: 2.1cm, bottom: 2.1cm, left: 2.0cm, right: 2.0cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: c-muted)
      Chuyên đề Cơ học Olympiad — Hệ dây & Biến cố đột ngột
      #h(1fr)
      Trang #counter(page).display()
      #v(-0.4em)
      #line(length: 100%, stroke: 0.4pt + c-border)
    ]
  },
)

#set text(
  font: ("Libertinus Serif", "New Computer Modern", "Times New Roman"),
  size: 10.8pt,
  fill: c-ink,
  lang: "vi",
)

// Dãn dòng & dãn đoạn thoáng, dễ đọc
#set par(
  leading: 0.9em,
  spacing: 1.35em,
  justify: true,
)

#set list(indent: 1.1em, body-indent: 0.6em, spacing: 0.85em)
#set enum(indent: 1.1em, body-indent: 0.6em, spacing: 0.95em)

// Dãn khoảng trống quanh công thức toán hiển thị
#show math.equation.where(block: true): it => {
  v(0.35em)
  it
  v(0.35em)
}

// --- 2. CÁC COMPONENT ĐỊNH DẠNG (KHUNG, HUY HIỆU, MỤC) ---

#let section-heading(num, title) = {
  v(1.1em)
  block(breakable: false, width: 100%)[
    #box(
      fill: c-ink,
      inset: (x: 8pt, y: 4pt),
      radius: 4pt,
      text(fill: white, weight: "bold", size: 9.5pt)[PHẦN #num],
    )
    #h(0.6em)
    #text(size: 13pt, weight: "bold", fill: c-ink)[#title]
    #v(-0.35em)
    #line(length: 100%, stroke: 1.2pt + c-cyan)
  ]
  v(0.4em)
}

#let note-box(title: "Ghi nhớ bản chất", accent: c-cyan, bg: c-cyan-l, body) = {
  v(0.4em)
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3pt + accent, rest: 0.6pt + c-border),
    radius: (right: 5pt),
    inset: (x: 13pt, y: 11pt),
    breakable: true,
  )[
    #text(weight: "bold", fill: accent, size: 10.5pt)[#title]
    #v(0.35em)
    #body
  ]
  v(0.5em)
}

#let example-box(num, title, source, statement, body) = {
  v(0.9em)
  block(
    width: 100%,
    stroke: 1pt + c-ink,
    radius: 6pt,
    breakable: true,
    clip: false,
  )[
    // Thanh tiêu đề đóng khung
    #block(
      width: 100%,
      fill: c-ink,
      inset: (x: 14pt, y: 9pt),
      radius: (top: 5pt),
    )[
      #box(
        fill: c-cyan,
        inset: (x: 7pt, y: 3pt),
        radius: 3.5pt,
        text(fill: white, weight: "bold", size: 9pt)[VÍ DỤ #num],
      )
      #h(0.6em)
      #text(fill: white, weight: "bold", size: 11pt)[#title]
      #h(1fr)
      #text(fill: rgb("#bae6fd"), size: 8.8pt, style: "italic")[#source]
    ]

    // Khung đề bài
    #block(
      width: 100%,
      fill: c-cyan-l,
      inset: (x: 14pt, y: 11pt),
      stroke: (bottom: 0.7pt + c-border),
    )[
      #text(weight: "bold", fill: c-cyan-d)[Đề bài: ]
      #statement
    ]

    // Phần lời giải chi tiết
    #block(
      width: 100%,
      fill: white,
      inset: (x: 14pt, y: 13pt),
      radius: (bottom: 5pt),
    )[
      #body
    ]
  ]
  v(0.8em)
}

#let step-tag(label) = {
  v(0.35em)
  box(
    fill: c-cyan-l,
    stroke: 0.7pt + c-cyan,
    inset: (x: 7pt, y: 2.5pt),
    radius: 3.5pt,
    text(fill: c-cyan-d, weight: "bold", size: 9.5pt)[#label],
  )
  h(0.5em)
}

// Hàm phụ trợ vẽ cung góc an toàn mọi phiên bản CeTZ
#let draw-angle(center, r, start, stop, stroke-style: 0.7pt + c-ink) = {
  let sx = center.at(0) + r * calc.cos(start)
  let sy = center.at(1) + r * calc.sin(start)
  cetz.draw.arc((sx, sy), start: start, stop: stop, radius: r, stroke: stroke-style)
}

// Hàm phụ trợ vẽ trần treo có gạch chéo
#let draw-ceiling(x1, x2, y, step: 0.28) = {
  cetz.draw.line((x1, y), (x2, y), stroke: 1.2pt + c-ink)
  let n = int((x2 - x1) / step)
  for i in range(n + 1) {
    let x = x1 + i * step
    if x + 0.14 <= x2 + 0.05 {
      cetz.draw.line((x, y), (x + 0.14, y + 0.18), stroke: 0.6pt + c-muted)
    }
  }
}

// =========================================================================
// TIÊU ĐỀ TÀI LIỆU
// =========================================================================

#block(
  width: 100%,
  fill: c-bg,
  stroke: (top: 3pt + c-ink, bottom: 1.2pt + c-cyan, left: 0.5pt + c-border, right: 0.5pt + c-border),
  radius: 4pt,
  inset: (x: 16pt, y: 14pt),
)[
  #align(center)[
    #text(size: 9pt, weight: "bold", fill: c-cyan-d, tracking: 1.2pt)[
      PHƯƠNG PHÁP GIẢI CƠ HỌC VẬT RẮN & HỆ LIÊN KẾT DÂY
    ]
    #v(0.25em)
    #text(size: 16.5pt, weight: "bold", fill: c-ink)[
      XỬ LÍ BIẾN CỐ ĐỘT NGỘT: CẮT DÂY, VA CHẠM & XUNG LỰC
    ]
    #v(0.2em)
    #text(size: 9.8pt, fill: c-muted, style: "italic")[
      Phân tách bản chất liên tục – nhảy bậc • Liên kết động học cấp hai • Minh họa từ các bài toán Olympiad
    ]
  ]
]

// =========================================================================
// PHẦN 1: KHÁI QUÁT HÓA PHƯƠNG PHÁP GIẢI
// =========================================================================

#section-heading("1", "Khung tư duy tổng quát qua mốc biến cố t = 0⁻ → 0⁺")

Mọi lúng túng về "hiệu ứng quán tính" trong hệ có dây không dãn đều xuất phát từ một điểm cốt lõi: *dây không dãn là liên kết cứng một chiều theo phương dọc dây* ($T >= 0$). Do đó, lực căng $T$ là phản lực liên kết, *có thể nhảy bậc tức thời hoặc bùng lên thành xung lực vô hạn* ngay khi bài toán có biến cố.

Để không bao giờ mượn nhầm giá trị cũ hay bỏ sót số hạng hướng tâm, hãy đi qua *2 bảng lọc* trước khi đặt bút viết phương trình.

=== 1.1. Bảng phân loại đại lượng: Cái gì liên tục, cái gì nhảy bậc?

#v(0.2em)
#table(
  columns: (1.35fr, 1.55fr, 1.75fr),
  inset: (x: 9pt, y: 8pt),
  stroke: 0.6pt + c-border,
  fill: (_, row) => if row == 0 { c-ink } else if calc.odd(row) { white } else { c-bg },
  align: (left, left, left),

  text(fill: white, weight: "bold")[Đại lượng vật lí],
  text(fill: white, weight: "bold")[Cắt dây / Buông vật (không xung lực)],
  text(fill: white, weight: "bold")[Bắn đạn / Va chạm (có xung lực $Delta t -> 0$)],

  [*Tọa độ, góc nghiêng* $x, y, theta$],
  [Liên tục ($q(0^+) = q(0^-)$)],
  [Liên tục ($q(0^+) = q(0^-)$)],

  [*Lực đàn hồi lò xo* $F_"đh"$],
  [*Liên tục* ($F_"đh"(0^+) = F_"đh"(0^-)$)],
  [*Liên tục* ($F_"đh"(0^+) = F_"đh"(0^-)$)],

  [*Vận tốc* $arrow(v)_G, omega$],
  [Liên tục (đang đứng yên thì vẫn $= 0$)],
  [*Nhảy bậc* (tìm ở Chặng 1 qua xung lượng)],

  [*Lực căng dây* $T$, *phản lực* $N$, *gia tốc* $arrow(a), beta$],
  [*Nhảy bậc tức thời* — bỏ hoàn toàn giá trị cũ],
  [*Nhảy bậc* — chỉ tìm ở Chặng 2 sau khi có $v(0^+), omega(0^+)$],
)
#v(0.4em)

=== 1.2. Sơ đồ quyết định 3 cấp độ động lực học

#align(center)[
  #cetz.canvas(length: 0.92cm, {
    import cetz.draw: *

    // Hộp gốc
    rect((-3.6, 5.1), (3.6, 6.1), fill: c-ink, stroke: none, radius: 0.16)
    content((0, 5.6), text(fill: white, weight: "bold", size: 9.5pt)[BIẾN CỐ ĐỘT NGỘT ($t = 0^- -> 0^+$)])

    // Mũi tên rẽ nhánh
    line((-1.8, 5.1), (-3.8, 4.3), stroke: 1pt + c-ink, mark: (end: "stealth", fill: c-ink, scale: 0.65))
    line((1.8, 5.1), (3.8, 4.3), stroke: 1pt + c-cyan-d, mark: (end: "stealth", fill: c-cyan-d, scale: 0.65))

    // Nhánh trái: Cắt dây / buông vật
    rect((-7.4, 2.7), (-0.4, 4.3), fill: c-bg, stroke: 0.9pt + c-ink, radius: 0.15)
    content((-3.9, 3.85), text(weight: "bold", size: 9pt, fill: c-ink)[Không xung lực (Cắt dây, buông vật)])
    content((-3.9, 3.2), align(center, text(size: 8.4pt, fill: c-muted)[
      Chỉ lấy $F_"đh"(0^-)$ nếu có lò xo.\
      $v(0^+) = v(0^-), quad omega(0^+) = omega(0^-)$.
    ]))

    // Nhánh phải: Bắn đạn / va chạm (Cấp độ 1)
    rect((0.4, 2.7), (7.4, 4.3), fill: c-cyan-l, stroke: 1pt + c-cyan, radius: 0.15)
    content((3.9, 3.85), text(weight: "bold", size: 9pt, fill: c-cyan-d)[CẤP ĐỘ 1: Chặng va chạm ($Delta t -> 0$)])
    content((3.9, 3.18), align(center, text(size: 8.4pt, fill: c-ink)[
      Viết xung lực $J_T = integral T dif t$ dọc dây (nếu có).\
      Tìm $arrow(v)_G(0^+), omega(0^+)$ bằng bảo toàn $arrow(p), arrow(L)$.
    ]))

    // Gom về Cấp độ 2
    line((-3.9, 2.7), (-2.0, 1.9), stroke: 1pt + c-ink, mark: (end: "stealth", fill: c-ink, scale: 0.65))
    line((3.9, 2.7), (2.0, 1.9), stroke: 1pt + c-cyan-d, mark: (end: "stealth", fill: c-cyan-d, scale: 0.65))

    // Hộp Cấp độ 2
    rect((-6.9, 0.2), (6.9, 1.9), fill: white, stroke: 1.2pt + c-ink, radius: 0.15)
    content((0, 1.5), text(weight: "bold", size: 9.5pt, fill: c-ink)[CẤP ĐỘ 2: Hệ phương trình tức thời tại $t = 0^+$ (Bộ 3 chuẩn)])
    content((0, 0.78), align(center, text(size: 8.7pt, fill: c-ink)[
      *(1)* Tịnh tiến khối tâm: $sum arrow(F) = M arrow(a)_G$ #h(1.2em) *(2)* Quay quanh khối tâm: $sum M_G = I_G beta$\
      *(3)* *Liên kết gia tốc:* Đạo hàm cấp 2 điều kiện dây không dãn (tự sinh đủ số hạng $v^2/l, omega^2 d$).
    ]))

    // Mũi tên xuống Cấp độ 3
    line((0, 0.2), (0, -0.5), stroke: 1pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.65))

    // Hộp Cấp độ 3
    rect((-6.2, -1.6), (6.2, -0.5), fill: rgb("#fff1f2"), stroke: 0.9pt + c-alert, radius: 0.15)
    content((0, -1.05), align(center, text(size: 8.7pt, fill: c-alert)[
      *CẤP ĐỘ 3 — Kiểm tra bẫy dây chùng:* Nếu giải ra $T < 0$ (hoặc $J_T < 0$), dây đã chùng tức thời!\
      Lập tức đặt $T = 0$ (hoặc $J_T = 0$), *bỏ phương trình liên kết của dây đó* và giải lại hệ tự do.
    ]))
  })
]

#note-box(title: "Quy tắc vàng chống sập bẫy Olympiad")[
  1. *Luôn viết phương trình quay quanh khối tâm $G$:* Chỉ được viết tắt $M_A = I_A beta$ quanh đầu dây $A$ khi chứng minh chắc chắn $arrow(a)_A = arrow(0)$ (hoặc $arrow(a)_A$ song song với $arrow(r)_(A G)$). Nếu dây nghiêng góc $alpha != 0$, đầu dây $A$ trượt ngang nên $arrow(a)_A != arrow(0)$ — viết quanh $A$ sẽ sai hoàn toàn!
  2. *Không bao giờ "đoán thêm" lực quán tính bằng cảm tính:* Đạo hàm cấp 2 phương trình hình học của dây (và công thức phân bố gia tốc vật rắn $arrow(a)_A = arrow(a)_G + arrow(beta) times arrow(r)_(G A) - omega^2 arrow(r)_(G A)$) đã chứa trọn vẹn mọi hiệu ứng quán tính.
]

// =========================================================================
// PHẦN 2: 3 VÍ DỤ OLYMPIAD MINH HỌA CHI TIẾT
// =========================================================================

#section-heading("2", "Ba ví dụ minh họa chuẩn Olympiad (Giải chậm từng bước)")

// -------------------------------------------------------------------------
// VÍ DỤ 1: CẮT DÂY — DÂY NGHIÊNG & BẪY BẢN LỀ CỐ ĐỊNH
// -------------------------------------------------------------------------

#example-box(
  "1",
  "Thanh đồng chất treo bởi hai dây nghiêng — Bẫy trục quay tức thời",
  "Olympic Vật lí Toàn Nga / Tuyển tập Kalda",
  [
    Một thanh thẳng đồng chất $A B$ khối lượng $m$, chiều dài $L$ được treo nằm ngang ở trạng thái cân bằng nhờ hai sợi dây nhẹ, không dãn, dài bằng nhau buộc vào hai đầu $A$ và $B$. Mỗi dây hợp với phương thẳng đứng một góc $alpha$ và mở rộng lên trên (Hình 1a). Người ta cắt đột ngột sợi dây tại đầu $B$.

    Tìm lực căng $T$ của sợi dây còn lại tại đầu $A$, gia tốc góc $beta$ của thanh và các thành phần gia tốc của khối tâm $G$ ngay sau khi cắt.
  ],
  [
    // Hình minh họa đề bài & lúc giải
    #align(center)[
      #cetz.canvas(length: 0.95cm, {
        import cetz.draw: *

        // --- HÌNH 1a: TRƯỚC KHI CẮT ---
        draw-ceiling(0.1, 5.1, 3.0)
        // Hai dây
        line((0.5, 3.0), (1.3, 1.0), stroke: 0.9pt + c-ink)
        line((4.7, 3.0), (3.9, 1.0), stroke: 0.9pt + c-ink)
        // Đường thẳng đứng nét đứt để chỉ góc alpha
        line((1.3, 1.0), (1.3, 2.7), stroke: (paint: c-muted, thickness: 0.6pt, dash: "dashed"))
        line((3.9, 1.0), (3.9, 2.7), stroke: (paint: c-muted, thickness: 0.6pt, dash: "dashed"))
        // Góc alpha
        draw-angle((1.3, 1.0), 0.72, 90deg, 111.8deg, stroke-style: 0.8pt + c-cyan-d)
        content((1.08, 1.98), text(size: 8.5pt, fill: c-cyan-d)[$alpha$])
        draw-angle((3.9, 1.0), 0.72, 68.2deg, 90deg, stroke-style: 0.8pt + c-cyan-d)
        content((4.12, 1.98), text(size: 8.5pt, fill: c-cyan-d)[$alpha$])
        // Thanh AB
        line((1.3, 1.0), (3.9, 1.0), stroke: 2.8pt + c-ink)
        circle((2.6, 1.0), radius: 0.06, fill: c-cyan, stroke: none)
        content((1.12, 0.72), text(size: 9pt)[$A$])
        content((2.6, 0.68), text(size: 9pt)[$G$])
        content((4.08, 0.72), text(size: 9pt)[$B$])
        // Dấu cắt dây B
        line((4.12, 2.15), (4.48, 1.85), stroke: 1.4pt + c-alert)
        line((4.12, 1.85), (4.48, 2.15), stroke: 1.4pt + c-alert)
        content((4.85, 2.0), text(size: 8.2pt, fill: c-alert, weight: "bold")[Cắt])
        content((2.6, -0.15), text(size: 8.8pt, fill: c-muted, style: "italic")[Hình 1a. Trạng thái trước khi cắt])

        // --- HÌNH 1b: PHÂN TÍCH TẠI t = 0^+ ---
        // Đường dây nét đứt (phương liên kết)
        line((7.3, 3.0), (8.1, 1.0), stroke: (paint: c-muted, thickness: 0.7pt, dash: "dashed"))
        line((8.1, 1.0), (8.1, 2.7), stroke: (paint: c-muted, thickness: 0.6pt, dash: "dashed"))
        draw-angle((8.1, 1.0), 0.68, 90deg, 111.8deg, stroke-style: 0.8pt + c-cyan-d)
        content((7.88, 1.95), text(size: 8.5pt, fill: c-cyan-d)[$alpha$])

        // Thanh AB
        line((8.1, 1.0), (11.7, 1.0), stroke: 2.8pt + c-ink)
        circle((9.9, 1.0), radius: 0.065, fill: c-cyan, stroke: none)
        content((7.95, 0.72), text(size: 9pt)[$A$])
        content((10.18, 1.25), text(size: 9pt)[$G$])
        content((11.88, 0.72), text(size: 9pt)[$B$])

        // Lực căng T_A dọc dây
        line((8.1, 1.0), (7.52, 2.45), stroke: 1.5pt + c-cyan, mark: (end: "stealth", fill: c-cyan, scale: 0.75))
        content((7.15, 2.35), text(size: 9.2pt, fill: c-cyan-d, weight: "bold")[$arrow(T)$])

        // Trọng lực mg
        line((9.9, 1.0), (9.9, -0.15), stroke: 1.4pt + c-ink, mark: (end: "stealth", fill: c-ink, scale: 0.75))
        content((10.32, 0.15), text(size: 9pt)[$m arrow(g)$])

        // Gia tốc góc beta
        draw-angle((10.9, 1.0), 0.55, 20deg, -55deg, stroke-style: 1.1pt + c-alert)
        line((11.21, 0.55), (11.12, 0.48), stroke: 1.1pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.55))
        content((11.65, 1.38), text(size: 9pt, fill: c-alert, weight: "bold")[$beta$])

        // Thành phần a_Gx hướng trái (do T có thành phần sang trái)
        line((9.9, 1.0), (8.95, 1.0), stroke: 1.2pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.6))
        content((9.2, 1.32), text(size: 8.5pt, fill: c-alert)[$a_(G x)$])

        // Hệ trục tọa độ Ox (phải), Oy (xuống)
        line((12.3, 2.7), (13.1, 2.7), stroke: 0.8pt + c-muted, mark: (end: "stealth", fill: c-muted, scale: 0.55))
        line((12.3, 2.7), (12.3, 1.9), stroke: 0.8pt + c-muted, mark: (end: "stealth", fill: c-muted, scale: 0.55))
        content((13.25, 2.7), text(size: 8.5pt, fill: c-muted)[$x$])
        content((12.3, 1.68), text(size: 8.5pt, fill: c-muted)[$y$])

        content((10.0, -0.55), text(size: 8.8pt, fill: c-muted, style: "italic")[Hình 1b. Phân tích lực & gia tốc ngay tại $t = 0^+$])
      })
    ]

    #step-tag("Phân loại biến cố")
    Cắt dây không tạo xung lực và hệ không có lò xo $==>$ bỏ qua hoàn toàn giá trị lực căng tĩnh trước cắt, nhảy thẳng vào *Cấp độ 2* tại $t = 0^+$ với điều kiện đầu $omega(0^+) = 0$ và vận tốc góc của dây $dot(phi)(0^+) = 0$.

    #step-tag("Bước 1 — Phương trình Newton lực & quay quanh khối tâm G")
    Chọn hệ trục $O x$ hướng sang phải, $O y$ hướng thẳng đứng xuống dưới; chiều dương quay là chiều kim đồng hồ (đầu $B$ rơi xuống). Lực căng $arrow(T)$ hướng lên trên – sang trái dọc theo dây $A$:
    $
      m a_(G x) &= - T sin alpha &&quad (1) \
      m a_(G y) &= m g - T cos alpha &&quad (2) \
      I_G beta  &= T cos alpha dot L / 2 quad ("với" I_G = (m L^2) / 12) &&quad (3)
    $
    Từ (3) suy ra ngay mối liên hệ ngắn gọn giữa $beta$ và $T$:
    $
      beta = (6 T cos alpha) / (m L) quad ==> quad beta L / 2 = (3 T cos alpha) / m.
    $

    #step-tag("Bước 2 — Phương trình liên kết gia tốc của dây nghiêng")
    Vì $omega(0^+) = 0$, công thức phân bố gia tốc vật rắn từ $G$ tới đầu $A$ (với $arrow(r)_(G A)$ hướng sang trái, độ dài $L / 2$) cho:
    $
      a_(A x) = a_(G x), quad a_(A y) = a_(G y) - beta L / 2.
    $
    Dây $A$ không dãn và chưa quay ($dot(phi) = 0$) nên *hình chiếu gia tốc của đầu $A$ lên phương sợi dây phải bằng $0$* (vectơ đơn vị dọc dây hướng lên trên – sang trái là $arrow(u) = (- sin alpha, - cos alpha)$):
    $
      arrow(a)_A dot arrow(u) = 0 quad <==> quad a_(A x) sin alpha + a_(A y) cos alpha = 0
    $
    $
      <==> quad a_(G x) sin alpha + (a_(G y) - beta L / 2) cos alpha = 0. quad (4)
    $

    #step-tag("Bước 3 — Giải hệ & Kiểm tra Cấp độ 3")
    Thay $a_(G x) = - (T / m) sin alpha$, $a_(G y) = g - (T / m) cos alpha$ và $beta L / 2 = (3 T / m) cos alpha$ vào phương trình liên kết (4):
    $
      - T / m sin^2 alpha + (g - T / m cos alpha - (3 T) / m cos alpha) cos alpha = 0
    $
    $
      <==> quad g cos alpha = T / m (sin^2 alpha + 4 cos^2 alpha) = T / m (1 + 3 cos^2 alpha).
    $
    Từ đó thu được nghiệm trọn bộ ngay sau khi cắt dây:
    $
      T = (m g cos alpha) / (1 + 3 cos^2 alpha), quad beta = (6 g cos^2 alpha) / (L (1 + 3 cos^2 alpha)),
    $
    $
      a_(G x) = - (g sin alpha cos alpha) / (1 + 3 cos^2 alpha), quad a_(G y) = (g (1 + 2 cos^2 alpha)) / (1 + 3 cos^2 alpha).
    $
    *Kiểm tra Cấp độ 3:* Với mọi $alpha in [0, pi / 2)$, ta luôn có $T > 0$ nên dây $A$ luôn căng ngay sau cắt.

    #note-box(title: "Kiểm tra giới hạn & Bẫy Olympiad", accent: c-alert, bg: rgb("#fff1f2"))[
      - Khi $alpha = 0$ (hai dây thẳng đứng): $T = m g / 4$, $beta = 3 g / (2 L)$, $a_(G x) = 0$ — trùng khớp bài toán kinh điển.
      - *Cái bẫy chí mạng:* Nếu nhầm tưởng đầu $A$ là bản lề cố định và viết $I_A beta = m g L / 2$, ta sẽ ra $beta_"sai" = 3 g / (2 L)$ không phụ thuộc $alpha$! Nguyên nhân sai là khi $alpha != 0$, thành phần ngang $-T sin alpha$ kéo đầu $A$ giật sang trái với gia tốc $a_(A x) = a_(G x) != 0$.
    ]
  ]
)

// -------------------------------------------------------------------------
// VÍ DỤ 2: BẮN ĐẠN VÀO THANH TREO DÂY — 2 CHẶNG & LIÊN KẾT 2 TẦNG
// -------------------------------------------------------------------------

#example-box(
  "2",
  "Đạn bắn ngang vào đầu thanh treo dây — Liên kết gia tốc hai tầng",
  "Mở rộng kinh điển SPhO / VPhO / Irodov",
  [
    Một thanh đồng chất $A B$ khối lượng $M$, chiều dài $L$ được treo thẳng đứng nhờ một sợi dây nhẹ, không dãn chiều dài $l$ buộc vào đầu trên $A$ (đầu trên của dây gắn cố định tại $O$). Một viên đạn khối lượng $m$ bay theo phương ngang với vận tốc $v_0$ bắn vào đầu dưới $B$ và găm chặt vào thanh (Hình 2a). Coi thời gian va chạm rất nhỏ.

    Tìm vận tốc góc $omega$, vận tốc đầu dây $v_A$ và *lực căng dây $T(0^+)$* ngay sau va chạm.
  ],
  [
    // Hình minh họa đề bài & phân tích 2 chặng
    #align(center)[
      #cetz.canvas(length: 0.92cm, {
        import cetz.draw: *

        // --- HÌNH 2a: CHẶNG 1 (VA CHẠM) ---
        draw-ceiling(1.3, 4.1, 3.6)
        circle((2.7, 3.6), radius: 0.06, fill: c-ink)
        content((2.98, 3.38), text(size: 8.8pt)[$O$])
        // Dây dài l
        line((2.7, 3.6), (2.7, 2.0), stroke: 0.9pt + c-ink)
        content((2.95, 2.8), text(size: 8.8pt)[$l$])
        // Thanh AB dài L
        line((2.7, 2.0), (2.7, -0.4), stroke: 2.8pt + c-ink)
        circle((2.7, 2.0), radius: 0.06, fill: c-cyan)
        circle((2.7, 0.8), radius: 0.055, fill: c-muted)
        content((2.98, 2.0), text(size: 8.8pt)[$A$])
        content((3.0, 0.8), text(size: 8.8pt, fill: c-muted)[$G$])
        content((2.98, -0.4), text(size: 8.8pt)[$B$])
        // Kích thước L
        line((3.55, 2.0), (3.55, -0.4), stroke: 0.6pt + c-muted, mark: (start: "stealth", end: "stealth", fill: c-muted, scale: 0.5))
        content((3.82, 0.8), text(size: 8.5pt, fill: c-muted)[$L$])
        // Viên đạn bắn ngang vào B
        circle((0.8, -0.4), radius: 0.1, fill: c-alert, stroke: none)
        line((0.95, -0.4), (2.25, -0.4), stroke: 1.3pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.7))
        content((1.5, -0.05), text(size: 9pt, fill: c-alert)[$m, arrow(v)_0$])

        content((2.5, -1.15), text(size: 8.8pt, fill: c-muted, style: "italic")[Hình 2a. Chặng 1: Va chạm ($Delta t -> 0$)])

        // --- HÌNH 2b: CHẶNG 2 (TẠI t = 0^+) ---
        draw-ceiling(7.6, 10.4, 3.6)
        circle((9.0, 3.6), radius: 0.06, fill: c-ink)
        content((9.28, 3.38), text(size: 8.8pt)[$O$])
        // Cung tròn bán kính l quanh O đi qua A
        draw-angle((9.0, 3.6), 1.6, 245deg, 295deg, stroke-style: (paint: c-muted, thickness: 0.6pt, dash: "dashed"))
        // Dây
        line((9.0, 3.6), (9.0, 2.0), stroke: 0.9pt + c-ink)
        // Thanh AB + đạn găm vào B
        line((9.0, 2.0), (9.0, -0.4), stroke: 2.8pt + c-ink)
        circle((9.0, -0.4), radius: 0.1, fill: c-alert, stroke: none)
        // Điểm A và khối tâm mới G'
        circle((9.0, 2.0), radius: 0.06, fill: c-cyan)
        circle((9.0, 0.55), radius: 0.07, fill: c-cyan)
        content((9.28, 2.05), text(size: 8.8pt)[$A$])
        content((9.32, 0.55), text(size: 8.8pt, fill: c-cyan-d, weight: "bold")[$G'$])
        content((9.32, -0.45), text(size: 8.8pt)[$B$])

        // Kích thước d từ A đến G'
        line((9.95, 2.0), (9.95, 0.55), stroke: 0.6pt + c-cyan-d, mark: (start: "stealth", end: "stealth", fill: c-cyan-d, scale: 0.5))
        content((10.22, 1.28), text(size: 8.8pt, fill: c-cyan-d)[$d$])

        // Lực căng T hướng lên tại A
        line((9.0, 2.0), (9.0, 3.1), stroke: 1.6pt + c-cyan, mark: (end: "stealth", fill: c-cyan, scale: 0.75))
        content((8.68, 2.7), text(size: 9.2pt, fill: c-cyan-d, weight: "bold")[$arrow(T)$])

        // Trọng lực (M+m)g hướng xuống tại G'
        line((9.0, 0.55), (9.0, -0.85), stroke: 1.2pt + c-ink, mark: (end: "stealth", fill: c-ink, scale: 0.7))
        content((10.1, -0.75), text(size: 8.6pt)[$(M + m) arrow(g)$])

        // Vận tốc v_A giật ngược sang TRÁI, v_G' sang PHẢI
        line((9.0, 2.0), (7.95, 2.0), stroke: 1.3pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.65))
        content((7.55, 2.02), text(size: 8.8pt, fill: c-alert, weight: "bold")[$arrow(v)_A$])
        line((9.0, 0.55), (9.75, 0.55), stroke: 1.2pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.6))
        content((10.35, 0.52), text(size: 8.6pt, fill: c-alert)[$arrow(v)_(G')$])

        // Mũi tên quay omega ngược chiều kim đồng hồ quanh G'
        draw-angle((9.0, 0.55), 0.45, -140deg, -40deg, stroke-style: 1pt + c-cyan-d)
        line((9.30, 0.22), (9.37, 0.29), stroke: 1pt + c-cyan-d, mark: (end: "stealth", fill: c-cyan-d, scale: 0.5))
        content((8.32, 0.22), text(size: 8.8pt, fill: c-cyan-d, weight: "bold")[$omega$])

        // Trục Oy hướng lên
        line((11.5, 1.0), (11.5, 2.3), stroke: 0.8pt + c-muted, mark: (end: "stealth", fill: c-muted, scale: 0.55))
        content((11.5, 2.52), text(size: 8.5pt, fill: c-muted)[$y$])

        content((9.3, -1.35), text(size: 8.8pt, fill: c-muted, style: "italic")[Hình 2b. Chặng 2: Phân tích tại $t = 0^+$])
      })
    ]

    #step-tag("Phân loại biến cố")
    Va chạm đạn bắn diễn ra tức thời ($Delta t -> 0$) $==>$ phải giải tách bạch *2 chặng độc lập*: Chặng 1 tìm trạng thái vận tốc $(v_(G'), omega)$ rồi mới đem sang Chặng 2 tính lực căng $T(0^+)$.

    #step-tag("Chặng 1 (Cấp độ 1) — Xung lực va chạm & Kiểm chứng J_T = 0")
    - *Kiểm tra xung lực dây:* Dây treo thẳng đứng, đạn bay ngang. Ngay sau va chạm, đầu $A$ không thể dịch chuyển dọc dây ($v_(A y) = 0$); vì thanh đang thẳng đứng nên thành phần thẳng đứng của vận tốc khối tâm $v_(G' y) = v_(A y) = 0$. Do đó $Delta p_y = 0 ==> J_T = 0$ (không có xung lực giật dây).
    - *Các đặc trưng hình học của hệ (thanh + đạn tại $B$):*
      Khoảng cách từ đầu $A$ xuống khối tâm mới $G'$ và mômen quán tính quanh $G'$:
      $
        d = (M dot L / 2 + m L) / (M + m) = ((M + 2 m) L) / (2 (M + m)),
      $
      $
        I_(G') = I_A - (M + m) d^2 = (1 / 3 M + m) L^2 - (M + m) d^2 = (M (M + 4 m)) / (12 (M + m)) L^2.
      $
    - *Bảo toàn động lượng ngang & mômen động lượng quanh $G'$:*
      Chọn chiều dương sang phải và quay ngược chiều kim đồng hồ:
      $
        v_(G') = (m v_0) / (M + m), quad
        omega = (m v_0 (L - d)) / I_(G') = (6 m v_0) / ((M + 4 m) L).
      $
    - *Vận tốc ngang của đầu dây $A$:*
      $
        v_A = v_(G') - omega d = (m v_0) / (M + m) - (6 m v_0) / ((M + 4 m) L) dot ((M + 2 m) L) / (2 (M + m)) = - (2 m v_0) / (M + 4 m).
      $
      *(Dấu trừ chứng tỏ khi đạn bắn sang phải ở đầu dưới $B$, đầu trên $A$ bị giật ngược sang trái!)*

    #step-tag("Chặng 2 (Cấp độ 2) — Lực căng dây T(0^+) với liên kết gia tốc 2 tầng")
    Ngay tại $t = 0^+$, dây và thanh đều đang thẳng đứng. Chọn trục $O y$ hướng *thẳng đứng lên trên*:
    - *Định luật II Newton theo phương thẳng đứng:*
      $
        T - (M + m) g = (M + m) a_(G' y). quad (1)
      $
      *(Lưu ý: cả $arrow(T)$ và $(M + m) arrow(g)$ cùng nằm trên một đường thẳng đứng đi qua $G'$ nên tại $t = 0^+$ ta có $a_(G' x) = 0$ và $beta = 0$.)*
    - *Liên kết động học 2 tầng cho gia tốc hướng lên $a_(G' y)$:*
      1. *Tầng 1 (Đầu $A$ trượt trên cung tròn bán kính $l$):* Vì $A$ có vận tốc ngang $v_A$, nó lập tức có gia tốc hướng tâm hướng lên tâm $O$:
         $
           a_(A y) = v_A^2 / l.
         $
      2. *Tầng 2 (Quan hệ vật rắn giữa $A$ và $G'$):* Với vectơ $arrow(r)_(G' A)$ hướng thẳng đứng lên trên (độ dài $d$) và $beta = 0$:
         $
           arrow(a)_A = arrow(a)_(G') - omega^2 arrow(r)_(G' A) quad ==> quad a_(A y) = a_(G' y) - omega^2 d.
         $
      Gộp hai tầng liên kết, ta nhận được gia tốc hướng lên của khối tâm $G'$:
      $
        a_(G' y) = a_(A y) + omega^2 d = v_A^2 / l + omega^2 d. quad (2)
      $
    - *Thay (2) vào (1) — Kết quả lực căng dây ngay sau va chạm:*
      $
        T(0^+) = (M + m) (g + v_A^2 / l + omega^2 d)
        = (M + m) g + (2 m^2 v_0^2) / ((M + 4 m)^2) [ (2 (M + m)) / l + (9 (M + 2 m)) / L ].
      $

    #note-box(title: "Bản chất hiện tượng & Liên hệ với con lắc thử đạn", accent: c-cyan-d, bg: c-cyan-l)[
      - Công thức $T = (M + m)(g + v_A^2 / l + omega^2 d)$ bóc trần hoàn toàn "hiệu ứng quán tính": lực căng dây phải gánh *đồng thời* hai gia tốc hướng tâm — một do đầu dây $A$ đi theo cung tròn bán kính $l$ ($v_A^2 / l$), một do thanh tự quay quanh đầu dây với vận tốc góc $omega$ ($omega^2 d$).
      - Nếu con lắc chuyển động tịnh tiến không quay ($omega = 0$, như khối gỗ treo 2 dây song song trong bài con lắc thử đạn), số hạng $omega^2 d$ biến mất, $v_A = v_G$, và công thức thu gọn đúng về $T = (M + m)(g + v_G^2 / l)$.
    ]
  ]
)

// -------------------------------------------------------------------------
// VÍ DỤ 3: XUNG LỰC XIÊN VÀO HỆ NỐI DÂY — FULL COMBO CẤP ĐỘ 1 -> 3 -> 2
// -------------------------------------------------------------------------

#example-box(
  "3",
  "Xung lực xiên lên hệ hai vật nối dây — Full Combo 3 cấp độ",
  "Olympic Vật lí Toàn Nga / Tuyển tập Krotov – Savchenko",
  [
    Hai chất điểm $A$ (khối lượng $m_1$) và $B$ (khối lượng $m_2$) nối với nhau bằng một sợi dây nhẹ, không dãn chiều dài $L$, đặt yên trên mặt phẳng ngang nhẵn sao cho sợi dây vừa căng thẳng. Tại thời điểm $t = 0$, người ta truyền đột ngột cho vật $A$ một xung lực $arrow(J)$ nằm trong mặt phẳng ngang, hợp với đường thẳng kéo dài từ $B$ qua $A$ một góc $alpha$ ($0 <= alpha < pi$, Hình 3a).

    1) Tìm xung lực căng dây $J_T$ xuất hiện trong quá trình kích thích và vận tốc của mỗi vật ngay sau đó.
    2) Tìm lực căng dây $T(0^+)$ ngay sau khi kết thúc xung lực kích thích.
  ],
  [
    // Hình minh họa Chặng 1 & Chặng 2
    #align(center)[
      #cetz.canvas(length: 0.94cm, {
        import cetz.draw: *

        // --- HÌNH 3a: CHẶNG 1 (XUNG LỰC GIẬT DÂY J_T) ---
        // Đường dây BA
        line((0.8, 1.3), (4.2, 1.3), stroke: 1.2pt + c-ink)
        // Đường kéo dài nét đứt để chỉ góc alpha
        line((4.2, 1.3), (5.5, 1.3), stroke: (paint: c-muted, thickness: 0.6pt, dash: "dashed"))
        // Hai vật B và A
        circle((0.8, 1.3), radius: 0.14, fill: c-ink)
        circle((4.2, 1.3), radius: 0.14, fill: c-ink)
        content((0.8, 0.88), text(size: 8.8pt)[$B (m_2)$])
        content((4.2, 0.88), text(size: 8.8pt)[$A (m_1)$])
        content((2.5, 1.02), text(size: 8.5pt, fill: c-muted)[$L$])

        // Xung lực J tại A
        line((4.2, 1.3), (5.35, 2.15), stroke: 1.6pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.75))
        content((5.35, 2.42), text(size: 9.2pt, fill: c-alert, weight: "bold")[$arrow(J)$])
        draw-angle((4.2, 1.3), 0.65, 0deg, 36.5deg, stroke-style: 0.8pt + c-alert)
        content((5.08, 1.54), text(size: 8.5pt, fill: c-alert)[$alpha$])

        // Cặp xung lực căng dây J_T (nội lực)
        line((0.94, 1.3), (1.95, 1.3), stroke: 1.5pt + c-cyan, mark: (end: "stealth", fill: c-cyan, scale: 0.7))
        content((1.65, 1.68), text(size: 9pt, fill: c-cyan-d, weight: "bold")[$arrow(J)_T$])
        line((4.06, 1.3), (3.05, 1.3), stroke: 1.5pt + c-cyan, mark: (end: "stealth", fill: c-cyan, scale: 0.7))
        content((3.45, 1.68), text(size: 9pt, fill: c-cyan-d, weight: "bold")[$arrow(J)_T$])

        content((3.0, 0.12), text(size: 8.8pt, fill: c-muted, style: "italic")[Hình 3a. Chặng 1: Xung lực ($Delta t -> 0$)])

        // --- HÌNH 3b: CHẶNG 2 (VẬN TỐC & LỰC CĂNG T(0^+)) ---
        line((7.3, 1.3), (10.9, 1.3), stroke: 1.2pt + c-ink)
        circle((7.3, 1.3), radius: 0.14, fill: c-ink)
        circle((10.9, 1.3), radius: 0.14, fill: c-ink)
        content((7.3, 0.88), text(size: 8.8pt)[$B$])
        content((10.9, 0.88), text(size: 8.8pt)[$A$])

        // Lực căng T tại t = 0^+
        line((7.44, 1.3), (8.45, 1.3), stroke: 1.5pt + c-cyan, mark: (end: "stealth", fill: c-cyan, scale: 0.7))
        content((8.15, 0.95), text(size: 9pt, fill: c-cyan-d, weight: "bold")[$arrow(T)$])
        line((10.76, 1.3), (9.75, 1.3), stroke: 1.5pt + c-cyan, mark: (end: "stealth", fill: c-cyan, scale: 0.7))
        content((10.05, 0.95), text(size: 9pt, fill: c-cyan-d, weight: "bold")[$arrow(T)$])

        // Vận tốc tại B (chỉ có v_parallel)
        line((7.3, 1.55), (8.25, 1.55), stroke: 1.2pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.6))
        content((7.8, 1.88), text(size: 8.6pt, fill: c-alert)[$v_parallel$])

        // Vận tốc tại A (v_parallel và v_{A,perp})
        line((10.9, 1.3), (11.85, 1.3), stroke: 1.1pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.6))
        content((11.75, 1.0), text(size: 8.5pt, fill: c-alert)[$v_parallel$])
        line((10.9, 1.3), (10.9, 2.45), stroke: 1.3pt + c-alert, mark: (end: "stealth", fill: c-alert, scale: 0.65))
        content((11.45, 2.3), text(size: 8.6pt, fill: c-alert)[$v_(A perp)$])

        // Mũi tên vận tốc góc sợi dây omega_s
        draw-angle((9.1, 1.3), 0.75, 20deg, 75deg, stroke-style: 0.9pt + c-cyan-d)
        line((9.36, 2.00), (9.26, 2.04), stroke: 0.9pt + c-cyan-d, mark: (end: "stealth", fill: c-cyan-d, scale: 0.5))
        content((9.7, 2.15), text(size: 8.8pt, fill: c-cyan-d, weight: "bold")[$omega_s$])

        content((9.5, 0.12), text(size: 8.8pt, fill: c-muted, style: "italic")[Hình 3b. Chặng 2: Lực căng $T(0^+)$])
      })
    ]

    #step-tag("Chặng 1 (Cấp độ 1 + Cấp độ 3) — Xung lực căng dây J_T và bẫy dây chùng")
    Phân tích xung lực $arrow(J)$ thành hai thành phần: *dọc dây* $J_parallel = J cos alpha$ (hướng từ $B$ tới $A$) và *vuông góc dây* $J_perp = J sin alpha$.
    - *Xét theo phương vuông góc dây:* Lực căng dây không có thành phần vuông góc dây nên:
      $
        v_(A perp) = (J sin alpha) / m_1, quad v_(B perp) = 0.
      $
    - *Xét theo phương dọc dây (giả sử dây căng, $J_T >= 0$):*
      Điều kiện dây không dãn ép vận tốc dọc dây của hai vật bằng nhau ($v_(A parallel) = v_(B parallel) = v_parallel$). Áp dụng định lí biến thiên động lượng cho từng vật dọc dây:
      $
        J cos alpha - J_T = m_1 v_parallel, quad J_T = m_2 v_parallel.
      $
      Giải hệ hai phương trình trên thu được:
      $
        v_parallel = (J cos alpha) / (m_1 + m_2), quad J_T = (m_2 J cos alpha) / (m_1 + m_2).
      $
    - *Kiểm tra Cấp độ 3 (Bẫy dây chùng):*
      - *Trường hợp 1 ($0 <= alpha <= pi / 2$):* $cos alpha >= 0 ==> J_T >= 0$. Dây thực sự bị giật căng đột ngột với xung lực $J_T = (m_2 J cos alpha) / (m_1 + m_2)$.
      - *Trường hợp 2 ($pi / 2 < alpha < pi$):* Biểu thức trên cho $J_T < 0$ (vô lí vì dây không chịu nén!). Do đó dây *chùng tức thời*: đặt $J_T = 0$, bỏ liên kết dây, ta được $arrow(v)_A = arrow(J) / m_1$ và $arrow(v)_B = arrow(0)$.

    #step-tag("Chặng 2 (Cấp độ 2) — Tìm lực căng dây T(0^+) ngay sau xung lực")
    - *Nếu $pi / 2 < alpha < pi$:* Vì vật $A$ đang lao về phía vật $B$ ($v_(A parallel) < 0$), khoảng cách $A B$ co lại ngay lập tức nên dây bị chùng trong một khoảng thời gian hữu hạn $==> T(0^+) = 0$.
    - *Nếu $0 <= alpha <= pi / 2$:* Lúc này hai vật đã có cùng vận tốc dọc dây ($v_(A parallel) = v_(B parallel)$), nhưng có *vận tốc tương đối vuông góc dây* khác $0$:
      $
        v_("rel", perp) = v_(A perp) - v_(B perp) = (J sin alpha) / m_1.
      $
      Viết bộ phương trình Cấp độ 2 tại $t = 0^+$ theo phương dọc dây (chiều dương từ $B$ tới $A$):
      1. *Định luật II Newton dọc dây:*
         $
           a_(A parallel) = - T / m_1, quad a_(B parallel) = + T / m_2.
         $
      2. *Đạo hàm cấp 2 phương trình liên kết dây* $|arrow(r)_A - arrow(r)_B|^2 = L^2$:
         - Đạo hàm cấp 1: $(arrow(r)_A - arrow(r)_B) dot (arrow(v)_A - arrow(v)_B) = 0$.
         - Đạo hàm cấp 2:
           $
             (arrow(r)_A - arrow(r)_B) dot (arrow(a)_A - arrow(a)_B) + |arrow(v)_A - arrow(v)_B|^2 = 0
           $
           $
             <==> quad L (a_(A parallel) - a_(B parallel)) + v_("rel", perp)^2 = 0.
           $
      Thay $a_(A parallel), a_(B parallel)$ và $v_("rel", perp)$ vào phương trình liên kết cấp 2:
      $
        L (- T / m_1 - T / m_2) + ((J sin alpha) / m_1)^2 = 0
        quad ==> quad T (1 / m_1 + 1 / m_2) = (J^2 sin^2 alpha) / (m_1^2 L).
      $
      Rút gọn theo khối lượng rút gọn $mu = (m_1 m_2) / (m_1 + m_2)$, ta thu được lực căng dây ngay sau va chạm:
      $
        T(0^+) = (m_2 J^2 sin^2 alpha) / (m_1 (m_1 + m_2) L) = mu omega_s^2 L quad ("với" omega_s = (v_(A perp)) / L).
      $

    #note-box(title: "Điểm sáng hiện tượng ở góc α = π/2", accent: c-cyan-d, bg: c-cyan-l)[
      Khi xung lực vuông góc hoàn toàn với dây ($alpha = pi / 2$):
      - Ở Chặng 1: $J_T = 0$ (không có xung lực giật dây, vật $B$ vẫn đứng yên tại $t = 0^+$).
      - Ở Chặng 2: Dây *vẫn căng ngay lập tức* với lực căng cực đại $T(0^+) = (m_2 J^2) / (m_1 (m_1 + m_2) L) > 0$, vì vận tốc ngang của $A$ khiến dây lập tức quay với tốc độ góc $omega_s = J / (m_1 L)$ và kéo gia tốc vật $B$ dọc theo dây!
    ]
  ]
)