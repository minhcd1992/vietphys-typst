#import "@preview/cetz:0.3.3": canvas, draw
#import "hinh-ve.typ": vong-tron, col-primary, col-blue, col-red, col-orange, col-green, col-gray, dash-line

// Hình vẽ cho file 30-cau-d-s-mo-hinh-klt-01.typ (tiền tố hinh-mh-)

#let ink = rgb("#1e293b")
#let col-water = rgb("#e0f2fe")
#let col-water-stroke = rgb("#38bdf8")
#let col-gas = rgb("#f8fafc")
#let col-alum = rgb("#fed7aa")
#let col-alum-dark = rgb("#ea580c")
#let col-metal = rgb("#cbd5e1")
#let col-metal-dark = rgb("#475569")

#let mui(c) = (end: "stealth", fill: c, length: 0.16cm, width: 0.11cm)

#let kich-thuoc-doc(x, y1, y2, nhan, offset-x: -0.45, c: ink, cap: 0.14) = {
  let c-dim = rgb("#64748b")
  draw.line((x - cap, y1), (x + cap, y1), stroke: 0.5pt + c-dim)
  draw.line((x - cap, y2), (x + cap, y2), stroke: 0.5pt + c-dim)
  draw.line((x, y1), (x, y2), stroke: 0.6pt + c-dim, mark: (start: "stealth", end: "stealth", fill: c-dim, length: 0.12cm, width: 0.08cm))
  draw.content((x + offset-x, (y1 + y2) / 2), text(fill: c)[#nhan])
}

#let kich-thuoc-ngang(x1, x2, y, nhan, offset-y: 0.3, c: ink, cap: 0.14) = {
  let c-dim = rgb("#64748b")
  draw.line((x1, y - cap), (x1, y + cap), stroke: 0.5pt + c-dim)
  draw.line((x2, y - cap), (x2, y + cap), stroke: 0.5pt + c-dim)
  draw.line((x1, y), (x2, y), stroke: 0.6pt + c-dim, mark: (start: "stealth", end: "stealth", fill: c-dim, length: 0.12cm, width: 0.08cm))
  draw.content(((x1 + x2) / 2, y + offset-y), text(fill: c)[#nhan])
}

// Ký hiệu van (hai tam giác đối đỉnh) nằm ngang tại tâm (cx, cy)
#let ve-van(cx, cy, r: 0.16, mau: col-gray) = {
  draw.line((cx - r, cy - r * 0.7), (cx, cy), (cx - r, cy + r * 0.7), close: true, fill: mau.lighten(40%), stroke: 0.7pt + ink)
  draw.line((cx + r, cy - r * 0.7), (cx, cy), (cx + r, cy + r * 0.7), close: true, fill: mau.lighten(40%), stroke: 0.7pt + ink)
}

// ============================================================
// Câu 1: Chuông lặn
// ============================================================
#let hinh-mh-01() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Vùng nước biển
    rect((0, 0), (8.2, 3.5), fill: col-water.transparentize(35%), stroke: none)
    line((0, 3.5), (8.2, 3.5), stroke: 1.2pt + col-blue)
    content((0.7, 3.8), text(fill: col-primary)[mặt biển])
    content((6.8, 2.2), text(fill: col-primary)[nước biển])

    // Dây cáp treo chuông
    line((4.1, 4.0), (4.1, 1.3), stroke: 0.8pt + col-gray)

    // Chuông lặn (chiều cao 1.0 cm đại diện 2,0 m)
    // Đỉnh chuông y = 1.3, miệng chuông y = 0.3, mực nước trong chuông y = 0.8 (x = 1,0 m)
    rect((3.45, 0.8), (4.75, 1.3), fill: white, stroke: none)
    rect((3.45, 0.3), (4.75, 0.8), fill: col-water, stroke: none)
    line((3.45, 0.8), (4.75, 0.8), stroke: 0.8pt + col-blue)
    // Thành chuông úp ngược
    line((3.45, 0.3), (3.45, 1.3), (4.75, 1.3), (4.75, 0.3), stroke: 1.4pt + ink)
    content((4.1, 1.05), [khí])

    // Kích thước độ sâu 11 m
    kich-thuoc-doc(1.5, 0.3, 3.5, [11 m], offset-x: -0.5)

    // Kích thước chiều cao chuông 2,0 m
    kich-thuoc-doc(2.95, 0.3, 1.3, [2,0 m], offset-x: -0.55)

    // Kích thước cột nước dâng x
    kich-thuoc-doc(5.15, 0.3, 0.8, [$x$], offset-x: 0.3)
  })
]

// ============================================================
// Câu 2: Tàu ngầm
// ============================================================
#let hinh-mh-02() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Mặt biển và vùng nước nhạt
    rect((0, 0), (8.6, 3.3), fill: col-water.transparentize(60%), stroke: none)
    line((0, 3.3), (8.6, 3.3), stroke: 1.2pt + col-blue)
    content((7.4, 3.6), text(fill: col-primary)[mặt biển])

    // Kích thước độ sâu 150 m
    kich-thuoc-doc(0.8, 1.4, 3.3, [150 m], offset-x: 0.55)

    // Thân tàu ngầm
    vong-tron((4.8, 1.4), (3.0, 0.9), n: 64, fill: white, stroke: 1.3pt + ink)

    // Khoang dằn bên trái
    rect((2.65, 0.95), (4.25, 1.85), fill: col-water, stroke: 0.8pt + ink, radius: 0.05)
    content((3.45, 1.55), [khoang dằn])
    content((3.45, 1.18), [$30 thin "m"^3$])

    // Ống thoát nước xuống đáy
    line((3.45, 0.95), (3.45, 0.25), stroke: 1pt + ink, mark: mui(ink))
    content((4.25, 0.28), [nước ra])

    // Ống nối và van
    line((4.25, 1.4), (5.35, 1.4), stroke: 0.9pt + col-gray)
    ve-van(4.8, 1.4)
    content((4.8, 1.8), [van])

    // Bình khí nén bên phải
    rect((5.35, 1.0), (6.95, 1.8), fill: rgb("#f8fafc"), stroke: 0.8pt + ink, radius: 0.22)
    content((6.15, 1.53), [bình khí nén])
    content((6.15, 1.18), [$"3,0" thin "m"^3$])
  })
]

// ============================================================
// Câu 5: Ống úp ngược đo độ sâu
// ============================================================
#let hinh-mh-05() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Vùng nước
    rect((0, 0), (8.0, 3.3), fill: col-water.transparentize(40%), stroke: none)
    line((0, 3.3), (8.0, 3.3), stroke: 1.2pt + col-blue)
    content((0.8, 3.6), text(fill: col-primary)[mặt nước])

    // Ống thủy tinh úp ngược: x từ 3.55 đến 4.25, đỉnh y = 2.6, đáy y = 0.6
    // Mực nước trong ống ở y = 1.8 (tượng trưng cột khí l)
    rect((3.55, 1.8), (4.25, 2.6), fill: white, stroke: none)
    rect((3.55, 0.6), (4.25, 1.8), fill: col-water, stroke: none)
    line((3.55, 1.8), (4.25, 1.8), stroke: 0.8pt + col-blue)
    line((3.55, 0.6), (3.55, 2.6), (4.25, 2.6), (4.25, 0.6), stroke: 1.3pt + ink)
    content((3.9, 2.2), [khí])

    // Kích thước h (từ mặt nước đến mực nước trong ống)
    kich-thuoc-doc(2.6, 1.8, 3.3, [$h$], offset-x: -0.35)

    // Kích thước l (chiều dài cột khí)
    kich-thuoc-doc(4.65, 1.8, 2.6, [$l$], offset-x: 0.28)

    // Kích thước tổng 50 cm
    kich-thuoc-doc(5.6, 0.6, 2.6, [50 cm], offset-x: 0.6)
  })
]

// ============================================================
// Câu 10: Thiết bị báo động độ cao
// ============================================================
#let hinh-mh-10() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Xi lanh đứng kín đáy
    rect((2.2, 0.4), (4.2, 2.2), fill: col-gas, stroke: none)
    line((2.2, 3.3), (2.2, 0.4), (4.2, 0.4), (4.2, 3.3), stroke: 1.2pt + ink)
    content((3.2, 3.55), text(fill: col-gray)[thông với khí quyển])

    // Pít-tông ở 20 cm (y = 2.2)
    rect((2.22, 2.2), (4.18, 2.38), fill: rgb("#dbeafe"), stroke: 0.8pt + col-blue)
    content((3.2, 1.3), [khí: $p_0$, $300 thin "K"$])

    // Chốt tiếp điểm ở 25 cm (y = 2.75)
    line((1.9, 2.75), (2.45, 2.75), stroke: 1.3pt + ink)
    content((1.42, 2.75), [*chốt*])
    // Đường nối sang chuông
    line((2.45, 2.75), (5.2, 2.75), stroke: (paint: col-gray, thickness: 0.6pt, dash: "dashed"))
    rect((5.2, 2.48), (6.35, 3.02), fill: rgb("#f8fafc"), stroke: 0.7pt + col-gray, radius: 0.12)
    content((5.78, 2.75), [chuông])

    // Kích thước 20 cm và 25 cm
    kich-thuoc-doc(1.75, 0.4, 2.2, [20 cm], offset-x: -0.6)
    kich-thuoc-doc(4.65, 0.4, 2.75, [25 cm], offset-x: 0.55)
  })
]

// ============================================================
// Câu 12: Tên lửa nước
// ============================================================
#let hinh-mh-12() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Thân chai nhựa 2,0 L úp ngược
    // Phần không khí trên (trắng) và nước dưới (xanh nhạt)
    line((2.6, 2.0), (2.6, 3.45), (2.95, 3.8), (3.65, 3.8), (4.0, 3.45), (4.0, 2.0), close: true, fill: white, stroke: none)
    line((2.6, 2.0), (4.0, 2.0), (4.0, 1.4), (3.5, 1.05), (3.1, 1.05), (2.6, 1.4), close: true, fill: col-water, stroke: none)
    line((2.6, 2.0), (4.0, 2.0), stroke: 0.8pt + col-blue)
    // Đường viền chai
    line((3.1, 0.8), (3.1, 1.05), (2.6, 1.4), (2.6, 3.45), (2.95, 3.8), (3.65, 3.8), (4.0, 3.45), (4.0, 1.4), (3.5, 1.05), (3.5, 0.8), stroke: 1.2pt + ink)

    // Nút ở cổ chai
    rect((3.04, 0.68), (3.56, 0.92), fill: rgb("#d6cfc7"), stroke: 0.7pt + col-gray)
    content((3.95, 0.8), [nút])

    // Ống nối và bơm
    line((3.3, 0.68), (3.3, 0.4), (1.9, 0.4), stroke: 0.8pt + col-gray)
    rect((0.65, 0.15), (1.9, 0.65), fill: white, stroke: 0.8pt + col-gray, radius: 0.1)
    content((1.28, 0.4), [bơm])
    content((1.28, -0.15), [$0,25 thin "L"$ mỗi lần])

    // Chú thích
    line((3.7, 2.8), (4.5, 2.8), stroke: 0.6pt + col-gray)
    content((5.7, 2.8), [không khí $"1,5 L"$, $p_0$])
    line((3.7, 1.5), (4.5, 1.5), stroke: 0.6pt + col-gray)
    content((5.4, 1.5), [nước $"0,50 L"$])
  })
]

// ============================================================
// Câu 17: Bộ trợ lực phanh chân không
// ============================================================
#let hinh-mh-17() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Buồng chân không hình chữ nhật (trái x = 2.0, phải x = 5.4, y từ 0.7 đến 2.4)
    rect((2.0, 0.7), (5.4, 2.4), fill: white, stroke: 0.9pt + col-gray)

    // Màng trợ lực ở x = 3.55
    line((3.55, 0.7), (3.55, 2.4), stroke: 2pt + col-blue)
    content((3.1, 2.68), [màng $250 thin "cm"^2$])

    // Khí quyển bên trái màng
    content((1.1, 1.32), [khí quyển $p_0$])

    // Mũi tên lực trợ
    line((2.5, 1.32), (5.8, 1.32), stroke: 1.4pt + ink, mark: mui(ink))
    content((6.48, 1.32), [*lực trợ*])

    // Buồng chân không 2,0 L
    content((3.7, 0.35), [buồng chân không $"2,0 L"$])

    // Bơm hút nối ở góc trên phải
    line((5.4, 2.25), (6.05, 2.25), stroke: 0.8pt + col-gray)
    rect((6.05, 2.0), (7.45, 2.5), fill: white, stroke: 0.8pt + col-gray, radius: 0.1)
    content((6.75, 2.25), [bơm hút])
    content((6.75, 2.75), [$"0,50 L"$])
  })
]

// ============================================================
// Câu 22: Bình xịt
// ============================================================
#let hinh-mh-22() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Thân bình 1,0 L: x từ 2.4 đến 4.5, y từ 0.5 đến 3.1
    rect((2.4, 0.5), (4.5, 1.75), fill: col-water, stroke: none)
    line((2.4, 1.75), (4.5, 1.75), stroke: 0.8pt + col-blue)
    rect((2.4, 0.5), (4.5, 3.1), stroke: 1.1pt + col-gray, radius: 0.25)
    content((3.45, 0.15), [bình $"1,0 L"$])

    // Bơm tay bên trái
    rect((2.75, 3.1), (2.98, 3.55), fill: white, stroke: 0.7pt + col-gray)
    line((2.865, 3.15), (2.865, 3.8), stroke: 1pt + col-gray)
    line((2.58, 3.8), (3.15, 3.8), stroke: 1.5pt + col-gray)
    content((1.7, 3.75), [bơm tay])

    // Ống hút từ gần đáy lên ra vòi phun
    line((3.6, 0.65), (3.6, 3.65), (4.85, 3.65), stroke: 1.1pt + ink)
    // Đầu vòi phun loe
    line((4.85, 3.65), (5.2, 3.82), (5.2, 3.48), close: true, fill: col-metal.lighten(40%), stroke: 0.8pt + ink)
    content((6.0, 3.65), [vòi phun])

    // Chú thích khí nén và dung dịch
    line((4.25, 2.55), (5.05, 2.55), stroke: 0.6pt + col-gray)
    content((6.1, 2.55), [không khí nén])
    line((4.25, 1.15), (5.05, 1.15), stroke: 0.6pt + col-gray)
    content((6.1, 1.15), [dung dịch $"0,60 L"$])
  })
]

// ============================================================
// Câu 23: Nồi áp suất
// ============================================================
#let hinh-mh-23() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Thân nồi
    rect((2.2, 0.4), (5.6, 2.0), fill: white, stroke: 1pt + col-gray, radius: 0.2)
    // Tay cầm 2 bên
    rect((1.75, 1.5), (2.2, 1.72), fill: col-metal, stroke: none)
    rect((5.6, 1.5), (6.05, 1.72), fill: col-metal, stroke: none)
    // Nắp nồi
    line((2.2, 2.0), (5.6, 2.0), stroke: 2pt + col-gray)
    content((1.2, 2.05), [nắp $300 thin "cm"^2$])

    // Lỗ thoát và quả nặng trên nắp
    rect((3.78, 2.0), (4.02, 2.38), fill: white, stroke: 0.8pt + col-gray)
    rect((3.5, 2.38), (4.3, 2.72), fill: col-metal, stroke: 0.8pt + col-gray, radius: 0.06)
    line((4.35, 2.55), (4.7, 2.58), stroke: 0.5pt + col-gray)
    content((5.55, 2.58), [quả nặng 80 g])
    line((4.06, 2.18), (4.65, 2.18), stroke: 0.5pt + col-gray)
    content((5.68, 2.18), [lỗ thoát $"8,0 mm"^2$])

    // Nhãn bên trong nồi
    content((3.9, 1.45), [không khí khô])
    content((3.9, 1.08), [$27 thin degree"C"$, $p_0$])
    content((3.9, 0.72), [dung tích $"6,0 L"$])
  })
]

// ============================================================
// Câu 27: Đúc áp lực thấp
// ============================================================
#let hinh-mh-27() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Lò kín phía dưới: x từ 1.6 đến 5.8, y từ 0.3 đến 2.2
    // Phần nhôm lỏng ở đáy (y đến 1.15), phần khí ở trên
    rect((1.6, 0.3), (5.8, 1.15), fill: col-alum, stroke: none)
    line((1.6, 1.15), (5.8, 1.15), stroke: 0.9pt + col-alum-dark)
    rect((1.6, 0.3), (5.8, 2.2), stroke: 1pt + col-gray)

    // Khuôn phía trên: x từ 2.8 đến 4.6, y từ 2.95 đến 4.15
    rect((2.8, 2.95), (4.6, 4.15), fill: white, stroke: 1pt + col-gray, radius: 0.06)
    content((3.7, 3.65), [khuôn])
    // Lỗ thoát khí
    line((3.7, 4.15), (3.7, 4.4), stroke: 0.9pt + col-gray)
    content((4.65, 4.35), [lỗ thoát khí])

    // Ống thẳng đứng nối nhôm lỏng lên khuôn
    rect((3.62, 0.7), (3.78, 2.95), fill: white, stroke: 0.7pt + col-gray)
    // Cột nhôm dâng trong ống đến y = 2.65
    rect((3.63, 0.7), (3.77, 2.65), fill: col-alum.darken(15%), stroke: none)
    line((3.63, 2.65), (3.77, 2.65), stroke: 0.8pt + col-alum-dark)

    // Khí nén thổi vào
    line((0.25, 1.68), (1.55, 1.68), stroke: 1.2pt + ink, mark: mui(ink))
    content((0.88, 1.95), [khí nén])

    // Nhãn bên trong lò
    content((2.58, 1.68), [$"0,20 m"^3$])
    content((4.85, 1.68), [khí, $900 thin "K"$])
    content((2.58, 0.72), [nhôm lỏng])

    // Độ cao h của cột nhôm dâng
    line((3.78, 2.65), (6.15, 2.65), stroke: dash-line)
    kich-thuoc-doc(6.3, 1.15, 2.65, [$h$], offset-x: 0.3)
  })
]

// ============================================================
// Câu 28: Pít-tông lửa
// ============================================================
#let hinh-mh-28() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Ống trụ đứng: x từ 2.8 đến 3.6, y từ 0.4 đến 3.4
    rect((2.8, 0.4), (3.6, 3.0), fill: col-gas, stroke: none)
    line((2.8, 3.5), (2.8, 0.4), (3.6, 0.4), (3.6, 3.5), stroke: 1.2pt + col-metal)

    // Pít-tông ở đỉnh cột khí 15 cm (y = 3.0)
    rect((2.82, 3.0), (3.58, 3.22), fill: rgb("#dbeafe"), stroke: 0.9pt + col-blue)
    rect((3.14, 3.22), (3.26, 3.7), fill: col-metal, stroke: 0.6pt + col-gray)

    // Mũi tên đập mạnh
    line((4.1, 3.6), (4.1, 2.8), stroke: 1.2pt + ink, mark: mui(ink))
    content((4.9, 3.3), [*đập mạnh*])

    // Nhãn cột khí
    content((4.95, 1.95), [không khí: $p_0$, $300 thin "K"$])

    // Vị trí cuối: cột khí còn 1,0 cm (y = 0.72)
    line((2.8, 0.72), (3.6, 0.72), stroke: (paint: col-gray, thickness: 0.8pt, dash: "dashed"))
    line((3.62, 0.72), (3.95, 0.94), stroke: 0.5pt + col-gray)
    content((5.65, 0.96), text(fill: col-gray)[vị trí cuối: cột khí còn $"1,0 cm"$])

    // Mẩu bùi nhùi ở đáy
    rect((2.98, 0.42), (3.42, 0.56), fill: col-alum-dark, stroke: none, radius: 0.04)
    content((4.3, 0.44), [bùi nhùi])

    // Kích thước 15 cm
    kich-thuoc-doc(2.2, 0.4, 3.0, [15 cm], offset-x: -0.6)
  })
]

// ============================================================
// Câu 29: Đo thể tích vật rắn bằng khí
// ============================================================
#let hinh-mh-29() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Bình kín 500 cm^3 bên trái: x từ 0.8 đến 3.8, y từ 0.5 đến 2.4
    rect((0.8, 0.5), (3.8, 2.4), fill: white, stroke: 1pt + col-gray, radius: 0.15)
    content((2.3, 1.9), [bình $500 thin "cm"^3$])

    // Vật rắn bên trong
    line((1.4, 0.62), (2.2, 0.62), (2.35, 1.05), (1.9, 1.3), (1.55, 1.1), close: true, fill: col-metal, stroke: 0.8pt + col-gray)
    content((1.88, 0.9), [vật])

    // Áp kế phía trên
    line((2.3, 2.4), (2.3, 2.75), stroke: 0.8pt + col-gray)
    vong-tron((2.3, 3.15), 0.4, fill: white, stroke: 0.9pt + col-gray)
    line((2.3, 3.15), (2.52, 3.37), stroke: 1pt + ink)
    content((3.25, 3.15), [áp kế])

    // Ống nối sang xi lanh
    rect((3.8, 1.32), (4.3, 1.58), fill: white, stroke: 0.9pt + col-gray)

    // Xi lanh nằm ngang: x từ 4.3 đến 7.6, y từ 1.1 đến 1.8
    rect((4.3, 1.1), (7.6, 1.8), fill: white, stroke: 1pt + col-gray)
    // Pít-tông ở vạch 100 cm^3 (x = 6.2)
    rect((6.18, 1.12), (6.36, 1.78), fill: rgb("#dbeafe"), stroke: 0.9pt + col-blue)
    line((6.36, 1.45), (7.85, 1.45), stroke: 1pt + col-gray)
    line((7.85, 1.25), (7.85, 1.65), stroke: 1pt + col-gray)

    // Mũi tên đẩy chậm
    line((7.5, 2.12), (6.5, 2.12), stroke: 1.1pt + ink, mark: mui(ink))
    content((7.0, 2.4), [*đẩy chậm*])

    // Vạch 0 và 100 cm^3
    line((4.3, 0.98), (4.3, 0.8), stroke: 0.6pt + col-gray)
    content((4.3, 0.58), [0])
    line((6.27, 0.98), (6.27, 0.8), stroke: 0.6pt + col-gray)
    content((6.27, 0.58), [$100 thin "cm"^3$])
  })
]

// ============================================================
// Câu 30: Hai bình nối qua van chênh áp
// ============================================================
#let hinh-mh-30() = scale(85%, reflow: true)[
  #set text(font: "Times New Roman", size: 9pt)
  #canvas(length: 1cm, {
    import draw: *

    // Bình A bên trái
    rect((0.6, 0.7), (3.7, 2.4), fill: white, stroke: 1pt + col-gray, radius: 0.15)
    content((2.15, 2.0), [*A: $"4,0 L"$*])
    content((2.15, 1.55), [$"1,2" dot 10^5 thin "Pa"$])
    content((2.15, 1.1), text(fill: col-gray)[được nung nóng])

    // Ống nối và van chênh áp
    line((3.7, 1.55), (5.5, 1.55), stroke: 1pt + col-gray)
    ve-van(4.6, 1.55)
    content((4.6, 2.25), [van chênh áp])
    line((4.15, 1.92), (5.05, 1.92), stroke: 1pt + ink, mark: mui(ink))

    // Bình B bên phải
    rect((5.5, 0.7), (7.6, 2.4), fill: white, stroke: 1pt + col-gray, radius: 0.15)
    content((6.55, 2.0), [*B: $"2,0 L"$*])
    content((6.55, 1.55), [$"1,0" dot 10^5 thin "Pa"$])
    content((6.55, 1.1), text(fill: col-gray)[giữ ở $300 thin "K"$])

    // Chú thích bên dưới
    content((4.1, 0.25), [van mở khi áp suất ở A lớn hơn ở B quá $"0,50" dot 10^5 thin "Pa"$])
  })
]
