#import "../../vietphys.typ": *

// Bản đồ chuyên đề bồi dưỡng HSG Vật lý — đối chiếu IPhO, Kevin Zhou, Jaan Kalda, VPhO
// typst compile --root . du-an/tai-lieu-hsg/ban-do-chuyen-de.typ

#let xanh = rgb("#0f4c81")
#let nen-nhom = rgb("#e8f0f8")
#let nen-dau = rgb("#0f4c81")

#show: vp-workbook.with(
  title: "Bản đồ chuyên đề — Bồi dưỡng HSG Vật lý",
  page: (
    paper: "a4",
    font: "Times New Roman",
    font-size: 11pt,
    margin: (x: 16mm, top: 20mm, bottom: 18mm),
    leading: 0.72em,
    header-ascent: 9pt,
    footer-descent: 9pt,
    theme-preset: "ocean",
    hierarchy: "standalone",
    heading-theme: vp-heading-theme-modern.with(
      font: "Arial",
      paragraph-indent: 0pt,
      numbering: none,
    ),
  ),
  header: vp-header(
    left-text: "BỒI DƯỠNG HSG VẬT LÝ",
    center-text: "BẢN ĐỒ CHUYÊN ĐỀ",
    right-text: "IPhO · Zhou · Kalda · VPhO",
    color: xanh,
    line-width: 0.5pt,
  ),
  footer: vp-footer(
    left-text: "Bồi dưỡng HSG Vật lý — Bản đồ chuyên đề",
    right-text: context ("Trang " + counter(page).display("1 / 1", both: true)),
    color: rgb("#52636b"),
    line-width: 0.4pt,
  ),
)

#set document(title: "Bản đồ chuyên đề — Bồi dưỡng HSG Vật lý", author: "Vietphys")

// ---------- Nhãn trạng thái ----------
#let da-co = vp-badge(fill: rgb("#15803d"))[ĐÃ CÓ]
#let mot-phan = vp-badge(fill: rgb("#b45309"))[MỘT PHẦN]
#let chua-co = vp-badge(fill: rgb("#94a3b8"))[CHƯA CÓ]
#let uu-tien(n) = vp-badge(fill: rgb("#c2410c"))[#n]

// ---------- Bảng gọn ----------
#let bang(cols, header, ..rows, size: 9pt) = {
  set text(size: size)
  set par(justify: false, leading: 0.55em)
  table(
    columns: cols,
    inset: (x: 4pt, y: 4pt),
    stroke: (x, y) => (
      bottom: 0.4pt + rgb("#c9d6e2"),
      top: if y == 0 { 0.8pt + nen-dau } else { none },
    ),
    fill: (x, y) => if y == 0 { nen-dau },
    align: (x, y) => horizon + left,
    table.header(..header.map(h => text(fill: white, weight: "bold", font: "Arial", size: 0.92em, h))),
    ..rows,
  )
}
#let nhom(n, body) = table.cell(colspan: n, fill: nen-nhom, inset: (x: 4pt, y: 5pt))[
  #text(font: "Arial", weight: "bold", fill: xanh, size: 0.95em, body)
]
#let ma(s) = text(font: "Arial", weight: "bold", fill: xanh, s)
#let ten(t, nd) = [*#t* \ #text(fill: rgb("#475569"), nd)]

#align(center)[
  #text(font: "Arial", size: 17pt, weight: "bold", fill: xanh)[BẢN ĐỒ CHUYÊN ĐỀ BỒI DƯỠNG HSG VẬT LÝ]
  #v(-4pt)
  #text(size: 10.5pt, fill: rgb("#475569"))[
    Đối chiếu IPhO Syllabus · Kevin Zhou Handouts · Jaan Kalda · Đề thi HSG quốc gia (VPhO) — cập nhật 27/11/2026
  ]
]

#vp-knowledge-box(type: "note", title: "Đọc nhanh", content: [
  - *25 chuyên đề*, chia 6 mảng A–F. Mỗi chuyên đề ghi mã handout Zhou, handout Kalda, mục trong IPhO Syllabus và trạng thái trong thư mục `tai-lieu-hsg`.
  - *Hiện có:* 6 chuyên đề hoàn chỉnh, 4 chuyên đề có một phần. Tổng cộng khoảng *138 trang* bản giáo viên. Phần đã xong là phần móng: cơ chất điểm, tĩnh điện, từ trường.
  - *Độ phủ:* khoảng 1/4 đến 1/3 syllabus IPhO. Với đề VPhO 2024, phủ được 2/10 câu, thêm 2 câu phủ một phần (xem mục 4).
  - *Nên viết tiếp theo thứ tự:* Cơ học vật rắn → Dao động → Nhiệt động lực học → Quang hình & quang sóng → Mạch điện & xoay chiều → Vật lí hiện đại (mục 5).
])

= 1. Bốn khung tham chiếu

#bang(
  (auto, 1fr, 1fr),
  ([Khung], [Phạm vi], [Điểm cần lưu ý khi soạn]),
  ma[IPhO Syllabus \ (Astana 2014, sửa Mumbai 2015)],
  [Lý thuyết gồm 7 mảng (cơ, điện từ, dao động–sóng, tương đối, lượng tử, nhiệt–thống kê, kĩ năng chung). Ngoài ra có kĩ năng thực nghiệm (§3) và toán (§4).],
  [Đề kiểm tra *sáng tạo và hiểu biết vật lí*, không nặng biến đổi toán; lời giải gần đúng vẫn được điểm. Đề có thể dùng khái niệm ngoài syllabus nếu giải thích đủ trong đề.],
  ma[Kevin Zhou \ Handouts + Syllabus],
  [30 handout, mã P (phương pháp), M (cơ), T (nhiệt), E (điện từ), R (tương đối), W (sóng), X (hiện đại). Mỗi handout có khoảng 25–35 bài, gắn sao độ khó.],
  [Thứ tự học khuyến nghị: P1, P2 → M1–4 → E1–4 → M5–7 → T1–3 → E5–7 → R1–2 → W1–2 → X1. Hơn nửa số điểm thi thuộc cơ và điện từ.],
  ma[Jaan Kalda \ Study guides],
  [Viết theo *ý tưởng* (idea) và *sự kiện* (fact): Động học 45 ý, Cơ học 71 ý, Mạch điện 52 ý, Nhiệt 23 ý. Ngoài ra có bộ 175 bài Điện–từ.],
  [Mạnh nhất ở *phương pháp giải*: chọn hệ quy chiếu, đồ thị, mạch tương đương. Nên dùng làm khung cho mục "phương pháp" trong mỗi trụ cột.],
  ma[VPhO \ TT 17/2023/TT-BGDĐT],
  [Thi 2 ngày, mỗi ngày 180 phút, 5 câu × 4 điểm. Nội dung thuộc chương trình GDPT 2018 cùng phần chuyên sâu lớp chuyên. Thi chọn đội tuyển tiếp cận mức IPhO/APhO.],
  [Không còn thi thực hành; thay bằng câu hỏi *kiến thức thí nghiệm* (ví dụ: đo mạch xoay chiều bằng dao động kí, VPhO 2024). Đề thường lấy bối cảnh công nghệ hoặc thiên văn thực tế.],
)

= 2. Hệ thống 25 chuyên đề

#text(size: 9.5pt, fill: rgb("#475569"))[
  Cột Zhou ghi mã handout, kèm mục nếu chỉ dùng một phần. Mã có dấu \* là handout *chưa có trong thư mục tham khảo* (tải tại knzhou.github.io). Cột IPhO ghi số mục trong Syllabus 2015.
]

#bang(
  (auto, 2.3fr, 0.8fr, 1fr, auto, auto),
  ([Mã], [Chuyên đề — nội dung cốt lõi], [Zhou], [Kalda], [IPhO], [Trạng thái]),
  nhom(6)[A. PHƯƠNG PHÁP CHUNG],
  ma[A1], ten[Phương pháp toán–lí][thứ nguyên, gần đúng Taylor, trường hợp giới hạn, đối xứng, vi phân, lặp, tích phân bội], [P1], [rải rác (idea kiểm tra)], [2.1, 4], mot-phan,
  ma[A2], ten[Thực nghiệm & xử lí số liệu][sai số, truyền sai số, tuyến tính hóa, đồ thị & hồi quy, ước lượng bậc độ lớn, kĩ thuật đo], [P2], [—], [3], chua-co,

  nhom(6)[B. CƠ HỌC],
  ma[B1], ten[Động học][giải tích & đồ thị, đổi hệ quy chiếu, hodograph, ném xiên tối ưu, liên kết, tâm quay tức thời, bán kính cong], [M1], [Kinematics (45 ý)], [2.2.1], da-co,
  ma[B2], ten[Động lực học chất điểm][chọn trục, liên kết dây–ròng rọc–nêm, góc ma sát, hệ phi quán tính, lực cản, khối lượng biến thiên], [M3 §1], [Mechanics: Dynamics], [2.2.3], da-co,
  ma[B3], ten[Tĩnh học][mômen, định lí ba lực, khối tâm, nón ma sát, trượt hay lật, các dạng cân bằng, công ảo, dây xích], [M2 §1–4], [Mechanics: Statics], [2.2.2], da-co,
  ma[B4], ten[Các định luật bảo toàn][động lượng, đồ thị thế năng, định lí Koenig, va chạm thẳng & xiên, khối lượng rút gọn, mômen động lượng chất điểm], [M3 §2–5], [Mechanics: Dynamics], [2.2.3], da-co,
  ma[B5], ten[Cơ học vật rắn][mômen quán tính (Steiner, tích phân), phương trình quay, lăn có/không trượt, va chạm có quay, liên kết vật rắn, con quay], [M5, M8\*], [Mechanics: rigid body], [2.2.1, 2.2.3], chua-co,
  ma[B6], ten[Dao động cơ][dao động nhỏ quanh cân bằng, con lắc vật lí, tắt dần, cưỡng bức, cộng hưởng, mode chuẩn, bất biến đoạn nhiệt], [M4], [—], [2.4.1], chua-co,
  ma[B7], ten[Hấp dẫn & thiên văn][trường hấp dẫn, thế hiệu dụng, quỹ đạo conic, năng lượng quỹ đạo elip, tên lửa, lực quán tính, thủy triều], [M6], [—], [2.2.4], mot-phan,
  ma[B8], ten[Chất lưu & hiện tượng bề mặt][thủy tĩnh, Archimedes, liên tục, Bernoulli, căng mặt ngoài, áp suất mao dẫn, năng lượng bề mặt], [M7, M2 §5, T3 §1], [—], [2.2.5], chua-co,

  nhom(6)[C. NHIỆT HỌC],
  ma[C1], ten[Khí lí tưởng & thuyết động học][phương trình trạng thái, thừa số Boltzmann, khí quyển đẳng nhiệt, phân bố Maxwell, bậc tự do, phân bố đều năng lượng], [T1], [Thermo: gases], [2.7.1], chua-co,
  ma[C2], ten[Nhiệt động lực học][nguyên lí I & II, các đẳng quá trình, đoạn nhiệt, Carnot, entropy, máy nhiệt thực, khí chuyển động], [T1, T2], [Thermo: entropy], [2.7.1], chua-co,
  ma[C3], ten[Chuyển pha, truyền nhiệt, bức xạ][ẩn nhiệt, hơi bão hòa, độ ẩm, định luật Dalton, dẫn nhiệt, Stefan–Boltzmann, Wien, khí thực], [T2, T3], [Thermo: heat], [2.7.2–2.7.3], chua-co,

  nhom(6)[D. ĐIỆN TỪ HỌC],
  ma[D1], ten[Tĩnh điện & vật dẫn][Coulomb, Gauss, điện thế, lưỡng cực, năng lượng & áp suất tĩnh điện, vật dẫn, ảnh điện, tụ điện, điện môi], [E1, E2 §1–3], [E&M bài 61–115], [2.3.1–2.3.2], da-co,
  ma[D2], ten[Dòng điện không đổi & mạch][Kirchhoff, đối xứng–đẳng thế, Thevenin/Norton, mạch vô hạn, phần tử phi tuyến, mạch RC, Ohm vi phân], [E2 §4, E3 §1–2], [Electrical Circuits (52 ý), E&M 1–60], [2.3.3–2.3.4], chua-co,
  ma[D3], ten[Từ trường & lực Lorentz][Biot–Savart, Ampère, lưỡng cực từ, chuyển động hạt mang điện, trôi trong trường chéo], [E3 §3, E4], [E&M 116–137, 162–175], [2.3.1–2.3.3], da-co,
  ma[D4], ten[Cảm ứng điện từ & tự cảm][suất điện động động, Faraday, điện trường xoáy, *tự cảm, hỗ cảm, năng lượng từ*, dòng Foucault, siêu dẫn], [E5], [E&M 138–161], [2.3.2–2.3.4], mot-phan,
  ma[D5], ten[Mạch RLC & điện xoay chiều][RL, RC, LC, biên độ phức, trở kháng, giản đồ pha, cộng hưởng, bộ lọc, mode chuẩn mạch, diode], [E6], [Electrical Circuits (AC)], [2.3.4, 2.4.1], chua-co,
  ma[D6], ten[Điện động lực & môi trường][dòng điện dịch, năng lượng–động lượng trường, vectơ Poynting, sóng & bức xạ điện từ, điện môi–từ môi, sắt từ], [E7, E8\*], [—], [2.3.3, 2.4.4], chua-co,

  nhom(6)[E. SÓNG VÀ QUANG HỌC],
  ma[E1], ten[Sóng cơ & âm][phương trình sóng, vận tốc pha–nhóm, sóng dừng, năng lượng sóng, âm, Doppler, nón Mach], [W1\*, W3\*], [—], [2.4.2], chua-co,
  ma[E2], ten[Quang hình][Fermat, Snell, chiết suất biến thiên, gương–thấu kính, hệ đồng trục, dụng cụ quang, trắc quang], [W3\*], [Kinematics (idea Fermat)], [2.4.5–2.4.6], mot-phan,
  ma[E3], ten[Quang sóng][giao thoa, màng mỏng, nhiễu xạ khe–cách tử, Bragg, năng suất phân giải, phân cực, Brewster, Malus], [W2\*], [—], [2.4.3–2.4.4], chua-co,

  nhom(6)[F. VẬT LÍ HIỆN ĐẠI],
  ma[F1], ten[Thuyết tương đối hẹp][phép biến đổi Lorentz, giãn thời gian, co độ dài, tính đồng thời, cộng vận tốc, năng lượng–động lượng, Doppler tương đối tính], [R1\*, R2\*], [—], [2.5], chua-co,
  ma[F2], ten[Lượng tử & nguyên tử][photon, quang điện, Compton, áp suất ánh sáng, de Broglie, hệ thức bất định, mẫu Bohr, phổ, độ rộng vạch], [X1\*], [—], [2.6.1–2.6.2], chua-co,
  ma[F3], ten[Hạt nhân & hạt sơ cấp][năng lượng liên kết, phóng xạ & họ phóng xạ, định tuổi, phản ứng, năng lượng ngưỡng, phân hạch–nhiệt hạch], [X2\*], [—], [2.6.2], chua-co,
)

= 3. Tài liệu tham khảo sẵn có theo chuyên đề

#text(size: 9.5pt, fill: rgb("#475569"))[
  Liệt kê trong thư mục `05_HSG/01_Chuyên_đề/07_Tài_liệu_tham_khảo_chưa_chia_chuyên_đề`. Mỗi handout Zhou và Kalda đều có file lời giải đi kèm.
]

#bang(
  (auto, 1fr),
  ([Chuyên đề], [Tài liệu nổi bật (tên rút gọn)]),
  ma[A1–A2], [Zhou _Mathematical Techniques_, _Experimental Methods_; Phương trình vi phân trong vật lí; Tích phân trong các bài toán vật lí; Cực trị trong vật lí; Thực nghiệm quang hình],
  ma[B5], [*Rất dày (khoảng 60 file):* chuyên đề Liên kết vật rắn của nhiều trường chuyên (Lê Quý Đôn, Quốc Học Huế, Bắc Giang, Lam Sơn, Biên Hòa, Lê Hồng Phong…); HSG Cơ vật rắn PTNK; Phương trình Lagrange loại II (Chu Văn An); Va chạm vật rắn (Tô Giang); Sai sót thường gặp khi giải bài chuyển động liên kết],
  ma[B6], [Bài tập dao động nâng cao; Dao động cơ HSG; Chứng minh dao động điều hòa bằng năng lượng (Nguyễn Anh Văn); 300 câu VDC dao động cơ],
  ma[B7–B8], [Lý thuyết Kepler – bài toán hai vật – trường xuyên tâm; Tên lửa – khối lượng biến đổi; Cơ học chất lưu; Chất lỏng BDHSG quốc gia; Nhiệt – chất lỏng],
  ma[C1–C3], [Kalda _Thermodynamics_; Zhou T1–T3; Động học phân tử Maxwell–Boltzmann; Khí thực; Chuyển pha; Sự chuyển thể; Các bài toán nhiệt học nâng cao (Nguyễn Anh Văn); Nguyên lí I nhiệt động lực học],
  ma[D2, D5], [Kalda _Electrical Circuits_; Các bài toán mạch vòng; Hộp kín điện xoay chiều; Điện xoay chiều; Mạch xoay chiều mắc song song; Điện một chiều (Trần Đại Nguyên); Định luật Kirchhoff],
  ma[D1, D3, D4], [Khai triển đa cực tĩnh điện; Phương pháp ảnh điện; Điện trường tĩnh trong chân không; Từ trường – cảm ứng từ HSG; Hạt mang điện trong điện từ trường (nhiều bản); HSG Điện từ PTNK; Các bài toán điện từ nâng cao (Nguyễn Anh Văn)],
  ma[E1–E3], [HSG Quang học PTNK; Nguyên lí Fermat; Chiết suất biến thiên (Nguyễn Ngọc Tuấn); Hệ quang học đồng trục; Mặt cầu khúc xạ; Giao thoa ánh sáng; Các bài toán quang học nâng cao; 280 bài VDC sóng cơ],
  ma[F1–F3], [HSG Vật lí hiện đại PTNK; khoảng 25 chuyên đề Tương đối hẹp (Duyên hải Bắc Bộ 2024–2025, Hùng Vương, HSGQG…); Compton; Mẫu nguyên tử – phổ tia X – laser; Hạt nhân HSGQG; Photon – áp suất ánh sáng],
  ma[Đề thi], [VPhO 2006, 2024 (đề + đáp án); Chọn đội dự tuyển 2013, 2017, 2019, 2021; Olympic 30/4 (2012–2024); Olympic KHTN (2014–2024); Duyên hải Bắc Bộ; 48 đề Vật lí & Tuổi trẻ; xPhO (25 bài, có lời giải)],
)

= 4. Hiện tại chúng ta đã đạt được gì

== 4.1. Sáu tài liệu chuyên đề hoàn chỉnh

Mỗi tài liệu có cùng một khung: *8 trụ cột lí thuyết* có hình CeTZ và bảng tra nhanh, *10 ví dụ* giải chi tiết, *15 bài vận dụng*. Mỗi tài liệu xuất được 2 bản: giáo viên (có lời giải) và học sinh.

#bang(
  (auto, 1fr, auto, 1.1fr),
  ([Tài liệu], [8 trụ cột], [Trang GV/HS], [Nguồn chính]),
  ma[`dong-hoc`], [giải tích & đồ thị · đổi hệ quy chiếu · ném xiên · dây cung đẳng thời & Fermat · hodograph · liên kết & tâm quay tức thời · tọa độ cực & bán kính cong · đuổi bắt], [23 / 16], [Kalda Kinematics, Zhou M1],
  ma[`dong-luc-hoc`], [chọn trục · liên kết dây–nêm · góc ma sát · phi quán tính · chuyển động tròn · lực cản · khối lượng biến thiên · tọa độ suy rộng], [24 / 18], [Kalda Mechanics, Zhou M3],
  ma[`tinh-hoc`], [điểm lấy mômen · ba lực · khối tâm · nón ma sát · trượt hay lật · dạng cân bằng · công ảo · dây xích], [21 / 16], [Kalda Statics, Zhou M2],
  ma[`bao-toan`], [động lượng · đồ thị thế năng · Koenig · va chạm xuyên tâm · va chạm xiên · khối lượng rút gọn · mômen động lượng · phối hợp], [21 / 16], [Zhou M3, MRev],
  ma[`tinh-dien`], [Coulomb · Gauss · điện thế · lưỡng cực · năng lượng & áp suất · vật dẫn · ảnh điện · tụ & điện môi], [22 / 17], [Zhou E1–E2, Kalda E&M],
  ma[`tu-truong`], [Lorentz · lực từ & lưỡng cực từ · Biot–Savart · Ampère · chồng chất · Faraday–Lenz · thanh ray · điện trường xoáy], [27 / 19], [Zhou E3–E5, Kalda E&M],
  table.cell(colspan: 2)[*Tổng cộng*], [*138 / 102*], [48 trụ cột · 60 ví dụ · 90 bài],
)

Ngoài ra có các dự án ở mức chương trình (nền cho HSG cấp tỉnh): `bt-dien-tu` (4 phần điện–từ, đề trắc nghiệm), `bt-vat-ly-12` (có ôn tập Từ trường lớp 12 theo Bài 14–20), `sbt-vat-li-10`, `bt-co-c1`. Gói `vietphys` có thêm `vp-badge`.

== 4.2. Đối chiếu với đề VPhO 2024

#bang(
  (auto, 1.6fr, auto, auto),
  ([Câu], [Nội dung], [Chuyên đề], [Trạng thái]),
  ma[N1 – I], [Máng rung tuyển quặng: ma sát, ván chuyển động có gia tốc, dao động điều hòa, vận tốc trôi trung bình], [B2 + B6], mot-phan,
  ma[N1 – II], [Hiện tượng bề mặt: mao dẫn, dính ướt, giọt chất lỏng], [B8], chua-co,
  ma[N1 – III], [Vòng dây tích điện: điện thế trên trục, quả cầu kim loại bị phân cực thành lưỡng cực], [D1], da-co,
  ma[N1 – IV], [Thấu kính Luneburg: chiết suất biến thiên theo bán kính], [E2], mot-phan,
  ma[N1 – V], [Họ phóng xạ Urani – Actini, định tuổi thiên thạch], [F3], chua-co,
  ma[N2 – I], [Bán trụ lật trên sàn nhẵn: khối tâm, mômen quán tính, phương trình quay], [B5], chua-co,
  ma[N2 – II], [Bức xạ vật đen: Mặt Trời – Trái Đất, nhiệt độ cân bằng, áp suất bức xạ], [C3 + F2], chua-co,
  ma[N2 – III], [Ống trụ tích điện mặt: lực lên lưỡng cực; ống quay có gia tốc tạo từ trường và điện trường xoáy], [D1 + D4], da-co,
  ma[N2 – IV], [Hệ thấu kính và hai bản mặt song song tạo giao thoa, tìm khoảng vân], [E2 + E3], chua-co,
  ma[N2 – V], [Thí nghiệm: khảo sát mạch xoay chiều bằng dao động kí hai chùm tia], [D5 + A2], chua-co,
)

#vp-knowledge-box(type: "warning", title: "Nhận xét", content: [
  - Tài liệu hiện có phủ trọn *2/10 câu* và phủ một phần *2 câu* nữa. Đề VPhO trải đều *cả 6 mảng*; mỗi ngày có cơ, nhiệt hoặc bề mặt, điện từ, quang, và hiện đại hoặc thí nghiệm.
  - Nhóm chưa có xuất hiện dày nhất: *cơ vật rắn & dao động*, *nhiệt & bức xạ*, *quang (hình + sóng)*, *hạt nhân*, *thí nghiệm xoay chiều*.
  - Lỗ hổng nhỏ trong 6 tài liệu đã có, nên vá khi tái bản:
    - `tinh-dien` chưa có khai triển đa cực;
    - `tu-truong` chưa có tự cảm, hỗ cảm, năng lượng từ (sẽ đưa vào D4);
    - `bao-toan` mới dừng ở mômen động lượng chất điểm (sẽ đưa vào B5);
    - lỗi hiển thị chung: `vp-print-solutions` để lại tiêu đề hộp mồ côi cuối trang.
])

= 5. Lộ trình đề xuất

Thứ tự kết hợp ba tiêu chí: lộ trình Zhou, tần suất xuất hiện trong đề VPhO, và lượng tài liệu sẵn có. Chuyên đề được dựng trên kiến thức của chuyên đề trước được viết sau.

#bang(
  (auto, auto, 1fr, 1.25fr),
  ([Thứ tự], [Mã], [Chuyên đề], [Lí do]),
  uu-tien[1], ma[B5], [Cơ học vật rắn], [Câu VPhO gần như năm nào cũng có (2024: bán trụ). Tài liệu VN dày nhất. Là nền cho B6, B7.],
  uu-tien[2], ma[B6], [Dao động cơ], [Zhou M4. Ghép được với vật rắn (con lắc vật lí) và mạch LC sau này. VPhO 2024 N1-I.],
  uu-tien[3], ma[C1 + C2], [Khí lí tưởng & nhiệt động lực học], [Mảng nhiệt chưa có gì. Kalda Thermo cùng Zhou T1–T2 đầy đủ, có lời giải.],
  uu-tien[4], ma[C3 + B8], [Chuyển pha, bức xạ, hiện tượng bề mặt], [VPhO 2024 có 2 câu thuộc nhóm này. Ghép Zhou T3 §1 với M7 §6.],
  uu-tien[5], ma[E2 + E3], [Quang hình & quang sóng], [Mỗi ngày thi VPhO đều có 1 câu quang. Phải dùng tài liệu VN (PTNK, Fermat, chiết suất biến thiên) vì máy chưa có Zhou W.],
  uu-tien[6], ma[D2 + D5], [Mạch điện một chiều & xoay chiều], [Kalda Circuits (52 ý). Cũng là nền cho câu thí nghiệm dao động kí.],
  uu-tien[7], ma[D4], [Tự cảm & năng lượng từ], [Viết tiếp `tu-truong`. Zhou E5 §3–5.],
  uu-tien[8], ma[F1 → F3], [Tương đối hẹp, lượng tử, hạt nhân], [Tài liệu VN rất nhiều, chỉ cần chọn lọc. Nên tải thêm Zhou R1–R2, X1.],
  uu-tien[9], ma[B7, D6, E1], [Hấp dẫn, điện động lực, sóng cơ], [Bổ sung cho đội tuyển, tiếp cận IPhO.],
  uu-tien[10], ma[A1 + A2], [Phương pháp & thực nghiệm], [Tài liệu mỏng dùng xuyên suốt. Phục vụ dạng câu hỏi kiến thức thí nghiệm của VPhO.],
)

#v(6pt)
#text(size: 9pt, fill: rgb("#64748b"))[
  *Nguồn:*
  IPhO Syllabus 2015 (ipho2024.ir/en/files/2015_Syllabus_IPhO.pdf; ipho2021.lt/en/syllabus) ·
  K. Zhou, _Physics Olympiad Syllabus_ (knzhou.github.io/handouts/Syllabus.pdf) ·
  J. Kalda, _Study guides_ (Kinematics, Mechanics, Electrical Circuits, Thermodynamics, E&M problems) ·
  Thông tư 17/2023/TT-BGDĐT · CV 1447/KTKĐCLGD-KT · CV 7246/BGDĐT-QLCL (2025) ·
  Đề thi chọn HSG quốc gia THPT môn Vật lý năm học 2023–2024.
]
