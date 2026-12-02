"""Đánh dấu bài báo gốc Socrates-AI theo 4 câu hỏi về phương pháp:
  1. Công cụ đo; tác giả thể hiện độ tin cậy và tính giá trị thế nào   (CC, TC, GT)
  2. Tác giả làm gì để có được độ tin cậy                             (QT)
  3. Công cụ/phần mềm xử lí dữ liệu                                   (XL, PM)
  4. Phần nghiên cứu định tính và lí do tác giả chọn                  (DT)
Không sửa PDF nguồn.

Kết quả:
  bai-bao-goc-danh-dau-phuong-phap.pdf   bài gốc có tô màu, nhãn lề, ghi chú khi rê chuột
  slide-phuong-phap/hinh/*.png           ảnh cắt các đoạn đã đánh dấu (dùng cho slide)

Chạy:
  python du-an/bai-bao-socrates-ai/danh-dau-phuong-phap.py [đường-dẫn-pdf-gốc]   (cần PyMuPDF)
  python du-an/bai-bao-socrates-ai/danh-dau-phuong-phap.py --kiem-tra
      chỉ kiểm tra các cụm mở đầu/kết thúc trên nguon/trang-XX.txt, không cần PDF
"""
import importlib.util
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SRC = ROOT / 'nguon' / 'x7vq-17rq.pdf'
OUT = ROOT / 'bai-bao-goc-danh-dau-phuong-phap.pdf'
IMG = ROOT / 'slide-phuong-phap' / 'hinh'
FONTS = Path(r'C:\Windows\Fonts')
PAD = 58  # lề thêm mỗi bên (pt) để đặt nhãn

# nhóm: (tên nhãn, màu tô, màu viền/chữ)
CATS = {
    'CC': (['Công cụ đo'], (0.80, 0.70, 1.00), (0.38, 0.16, 0.66)),
    'GT': (['Tính giá trị'], (0.66, 0.92, 0.60), (0.10, 0.45, 0.10)),
    'TC': (['Độ tin cậy'], (0.60, 0.78, 1.00), (0.08, 0.28, 0.62)),
    'QT': (['Cách làm để', 'có độ tin cậy'], (1.00, 0.85, 0.55), (0.62, 0.36, 0.00)),
    'XL': (['Xử lí', 'dữ liệu'], (0.55, 0.88, 0.84), (0.00, 0.40, 0.38)),
    'PM': (['Phần mềm'], (1.00, 0.66, 0.62), (0.72, 0.10, 0.08)),
    'DT': (['Định tính'], (0.97, 0.68, 0.93), (0.58, 0.08, 0.52)),
}


def mk(code, pg, start, end, note, names=None):
    cat = re.match(r'[A-Z]+', code).group()
    return dict(code=code, cat=cat, pg=pg, start=start, end=end, note=note, names=names)


MARKS = [
    # ---------- Câu 1: công cụ đo, bằng chứng tin cậy và giá trị
    mk('CC1', 3, 'The dependent variable was the level of critical', 'organization of the written response [18].',
       'Công cụ đo TDPB: một rubric phân tích duy nhất, áp dụng nhất quán ở cả hai giai đoạn; 5 tiêu chí (hiểu vấn đề và nguyên lí; lập luận và cấu trúc lập luận; phản ví dụ; nhận diện và sửa lỗi khái niệm; rõ ràng, tổ chức bài viết) dựa trên Ennis, Halpern, Paul-Elder, Facione [16-19].'),
    mk('CC2', 3, 'As a complementary measure, a perception survey', 'associated with AI-supported problem solving.',
       'Công cụ đo cảm nhận: phiếu khảo sát cuối mỗi giai đoạn. A1: KSE, CL, IM, SI, TDPB cảm nhận + 1 câu hỏi mở. A2: KSE, CL, IM, PU-GAI, TE-AI, RI + 1 câu hỏi mở.'),
    mk('TC1', 3, 'Because the process produced a single consensus score', 'not be calculated.',
       'Độ tin cậy chấm điểm: chấm theo đồng thuận nên chỉ có một điểm cho mỗi sản phẩm, không tính được hệ số tương quan nội lớp ICC.'),
    mk('GT1', 3, 'Regarding the content validity index', 'produced a global CVI of 1.00.',
       'Tính giá trị nội dung (CVI) qua 2 vòng: vòng 1 rubric đạt 0.944, bộ bài toán - câu hỏi Socrates đạt 0.886; sau chỉnh sửa, vòng 2 đạt CVI = 1.00.'),
    mk('GT2', 5, 'All instruments achieved', 'according to established methodological standards.',
       'Kết luận về tính giá trị: mọi công cụ đạt CVI = 1.00, chuyên gia đồng ý hoàn toàn về độ rõ ràng, phù hợp, đại diện của các mục -> mức giá trị nội dung "xuất sắc".'),
    mk('TC2', 11, 'For a high editorial standard, it also remains', 'as transparent as its statistical support.',
       'Tác giả tự nhận: cần báo cáo rõ hơn độ tin cậy của quá trình chấm điểm (độ nhất quán giữa người chấm), kèm cỡ hiệu ứng và khoảng tin cậy.',
       names=['Độ tin cậy', '(tự nhận thiếu)']),
    # ---------- Câu 2: tác giả làm thế nào để có độ tin cậy
    mk('QT1', 4, 'To ensure the methodological quality of the instruments,', 'the research team designed the problem',
       'Quy trình thẩm định hai bước. Bước 1: nhóm nghiên cứu tự thiết kế phiếu bài toán, bộ câu hỏi Socrates, rubric phân tích và hai phiếu khảo sát.'),
    mk('QT2', 5, 'worksheets, Socratic question sets, analytic rubric', 'assessed using the CVI.',
       'Bước 2: lấy ý kiến chuyên gia. 3 chuyên gia giáo dục Vật lí và sư phạm thẩm định bài toán, câu hỏi Socrates, rubric; 3 chuyên gia thống kê thẩm định phiếu khảo sát; tính CVI.'),
    mk('QT3', 4, 'As shown in Table I, in both Stage 2 and Stage 3,', 'under controlled procedural conditions.',
       'Giữ điều kiện so sánh: hai giai đoạn cùng chuỗi hoạt động, chỉ khác có/không có GAI -> so sánh trong điều kiện thủ tục được kiểm soát.'),
    mk('QT6', 4, 'This structure allows the evolution of students', 'problem-solving sequence constant.',
       'Mô hình SOCRATIC-IA giữ nguyên nội dung môn học và trình tự giải bài, chỉ thay đổi mức trung gian (có/không GAI) -> hai giai đoạn so sánh được.'),
    mk('QT4', 3, 'Because not all dimensions were common across stages,', 'repeated-measures scales [20,22].',
       'Bảo đảm tính so sánh được của phép đo: chỉ kiểm định suy luận trên các cấu trúc chung (KSE, CL, IM); cấu trúc riêng của từng giai đoạn chỉ mô tả và diễn giải định tính.'),
    mk('QT5', 5, 'justified by the a priori directional hypothesis', 'bias [27–29].',
       'Chống thiên lệch suy luận: hướng kiểm định một phía được khai báo trước khi xem dữ liệu để tránh suy luận hậu nghiệm (post hoc).'),
    mk('GT3', 3, 'However, because the phases followed a fixed order,', 'inference limitations in uncontrolled designs.',
       'Giá trị bên trong: tác giả thừa nhận hiệu ứng luyện tập và hiệu ứng mang sang do trình tự cố định -> chỉ diễn giải là liên hệ, không phải nhân quả.',
       names=['Tính giá trị', '(bên trong)']),
    mk('GT4', 11, 'Nevertheless, the methodological limitations identified', 'the scope of inference.',
       'Hạn chế về giá trị: thiết kế tiền thực nghiệm, trình tự cố định, dùng lại cùng bài toán, mẫu nhỏ, trộn đơn vị phân tích (nhóm và cá nhân).',
       names=['Tính giá trị', '(hạn chế)']),
    # ---------- Câu 3: công cụ và phần mềm xử lí dữ liệu
    mk('XL1', 3, 'The quantitative component analyzed score variations', 'designs [20,21].',
       'Kế hoạch xử lí định lượng: thống kê mô tả + kiểm định cho mẫu liên quan, chọn theo phân phối của hiệu điểm, kèm ước lượng cỡ hiệu ứng.'),
    mk('XL2', 5, 'Before conducting inferential comparisons,', 'one-tailed Wilcoxon signed-rank test,',
       'Kiểm định Shapiro-Wilk cho hiệu điểm (W = 0.736, p = 0.0148) -> không chuẩn; rubric là thang thứ bậc -> dùng phi tham số: Wilcoxon dấu-hạng một phía cho điểm tổng.'),
    mk('XL3', 6, 'Subsequently, Wilcoxon signed-rank tests with two-tailed', 'the same direction of improvement.',
       'Wilcoxon dấu-hạng hai phía cho từng bài toán; báo cáo trung vị A1, A2 và trung vị hiệu (A2 - A1).'),
    mk('XL4', 6, 'Figure 2 presents a heatmap visualization', 'across rows and columns [30].',
       'Trực quan hóa: biểu đồ nhiệt (heatmap) điểm TDPB của 6 nhóm x 5 bài toán ở A1 và A2.'),
    mk('XL5', 8, 'For KSE, a clear increase was observed.', 'category disappeared,',
       'Xử lí khảo sát: tỉ lệ phần trăm đồng ý theo các mức Likert (thống kê mô tả), không có kiểm định suy luận.'),
    mk('XL6', 10, 'To integrate evidence from performance outcomes', 'result reporting [37,38].',
       'Tích hợp dữ liệu: ma trận hội tụ định tính - định lượng (Bảng IV), xếp mức hội tụ Agree / Partial / Silence.'),
    mk('PM1', 12, 'There are no publicly available research data or software', 'sent to the authors.',
       'Bài báo không công bố dữ liệu và không nêu tên phần mềm xử lí dữ liệu.',
       names=['Phần mềm', '(không nêu)']),
    mk('PM2', 13, 'Field, Discovering Statistics Using IBM SPSS', 'London, UK, 2018),',
       'Dấu vết duy nhất liên quan đến phần mềm: sách hướng dẫn thống kê bằng IBM SPSS [20], được trích làm căn cứ chọn kiểm định -> chỉ có thể suy đoán, không khẳng định tác giả dùng SPSS.',
       names=['Phần mềm', '(gián tiếp)']),
    # ---------- Câu 4: phần định tính và lí do chọn
    mk('DT1', 2, 'The present study was conducted using a mixed-methods approach', 'teacher-guided dialogue supported by GAI.',
       'Tiếp cận hỗn hợp nhấn mạnh định tính, định hướng diễn giải; mục đích là tìm hiểu TDPB phát triển NHƯ THẾ NÀO -> câu hỏi về quá trình cần dữ liệu định tính.'),
    mk('DT2', 2, 'This qualitative focus was complemented by a descriptive', 'in the methodological literature [14,15].',
       'Định lượng chỉ bổ sung (ước lượng độ lớn và hướng thay đổi); thiết kế tích hợp đồng thời theo Creswell [14,15].'),
    mk('DT3', 2, 'The research adopts a comparative and', 'fully controlled experimental designs.',
       'Lí do: so sánh và giải thích thay đổi trong cùng một nhóm bằng cả bằng chứng định tính và định lượng, không đưa ra khẳng định nhân quả mạnh như thực nghiệm ngẫu nhiên.'),
    mk('DT4', 3, 'Finally, the qualitative component examined the nature', 'principles for mixed-methods integration [14].',
       'Phần định tính: phân tích câu trả lời mở, đối thoại, bài giải để tìm mẫu biện minh, theo dõi lỗi, dùng phép tương tự/phản ví dụ, tổ chức lập luận. Số liệu cho hướng và độ lớn; định tính cho hình thức và điều kiện của thay đổi.'),
    mk('DT5', 3, 'Given the small number of participants', 'the mixed-methods convergence analysis.',
       'Lí do: mẫu nhỏ, đơn vị phân tích là 6 nhóm -> định lượng chỉ mang tính thăm dò, không ước lượng cho tổng thể, không xác lập nhân quả.'),
    mk('DT9', 3, 'The study was conducted within an initial physics', 'collaborative writing processes.',
       'Mẫu nghiên cứu: 97 SV tiềm năng, chỉ 18 SV hoàn thành (18.6%), chia 6 nhóm x 3; điểm TDPB tính theo nhóm -> mẫu nhỏ, là lí do phần định lượng chỉ mang tính thăm dò.',
       names=['Mẫu nghiên cứu']),
    mk('DT6', 10, 'A thematic analysis suitable for small samples', 'revealed three dominant themes.',
       'Phương pháp định tính: phân tích chủ đề theo Braun và Clarke [36] (phù hợp mẫu nhỏ). A1 hỏi: "Bạn học được gì từ câu hỏi Socrates của giảng viên?"; 18 câu trả lời, 3 chủ đề.'),
    mk('DT7', 10, 'In Activity 2 (A2), students responded to the question,', 'useful or confusing?',
       'A2 hỏi: "GAI hữu ích hay gây rối ở những khía cạnh nào?"'),
    mk('DT8', 11, 'In addition, deeper qualitative analyses of the dialogues', 'which to accumulated practice.',
       'Tác giả tự nhận: cần phân tích định tính sâu hơn chính các đoạn đối thoại để tách phần thay đổi do chiến lược Socrates, do GAI hay do luyện tập.',
       names=['Định tính', '(hướng tới)']),
]

# ảnh cắt cho slide: tên tệp -> các mã cần nằm trong ảnh
CROPS = {
    'cc-rubric.png': ['CC1'],
    'cc-khao-sat.png': ['CC2'],
    'tc-gt-cvi.png': ['TC1', 'GT1'],
    'gt-cvi-ket-luan.png': ['QT2', 'GT2'],
    'tc-han-che.png': ['GT4', 'TC2'],
    'qt-buoc-1.png': ['QT1'],
    'qt-trinh-tu.png': ['QT3'],
    'qt-so-sanh-duoc.png': ['QT4'],
    'gt-ben-trong.png': ['GT3'],
    'xl-ke-hoach.png': ['XL1'],
    'xl-shapiro-wilcoxon.png': ['XL2', 'QT5'],
    'xl-wilcoxon-bai.png': ['XL3'],
    'xl-heatmap.png': ['XL4'],
    'xl-phan-tram.png': ['XL5'],
    'xl-ma-tran.png': ['XL6'],
    'pm-du-lieu.png': ['PM1'],
    'pm-spss.png': ['PM2'],
    'dt-thiet-ke.png': ['DT1', 'DT2', 'DT3'],
    'dt-tich-hop.png': ['DT4', 'DT5'],
    'dt-vai-tro.png': ['DT4'],
    'dt-mau-nho.png': ['DT5'],
    'dt-mau.png': ['DT9'],
    'qt-mo-hinh.png': ['QT6'],
    'dt-chu-de.png': ['DT6', 'DT7'],
    'dt-han-che.png': ['DT8'],
}


def load_helpers():
    """Dùng lại các hàm tách từ/tìm cụm/gộp dòng của danh-dau-bai-bao.py."""
    spec = importlib.util.spec_from_file_location('danh_dau_bai_bao', ROOT / 'danh-dau-bai-bao.py')
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def text_tokens(pg):
    """Dòng từ của nguon/trang-XX.txt theo cùng quy tắc nối gạch nối cuối dòng như bản PDF."""
    from_norm = lambda s: re.sub(r'[^0-9a-z]', '', s.lower())
    lines = (ROOT / 'nguon' / f'trang-{pg:02d}.txt').read_text(encoding='utf-8').splitlines()
    words = [(w, li) for li, line in enumerate(lines) for w in line.split()]
    toks, i = [], 0
    while i < len(words):
        text, last = words[i]
        while text.endswith('-') and i + 1 < len(words) and words[i + 1][1] != last:
            i += 1
            text, last = text[:-1] + words[i][0], words[i][1]
        n = from_norm(text)
        if n:
            toks.append((n, [i]))
        i += 1
    return toks


def check_text(h):
    errors = 0
    for m in MARKS:
        toks = text_tokens(m['pg'])
        hs, _ = h.find(toks, m['start'])
        he = h.find(toks, m['end'], hs[0])[0] if len(hs) == 1 else []
        ok = len(hs) == 1 and he
        errors += not ok
        print(f"{'OK ' if ok else 'LỖI'} {m['code']:4s} tr.{m['pg']:<2d} mở đầu: {len(hs)} | kết thúc: {'có' if he else 'không'}")
    print('Tất cả cụm khớp duy nhất.' if not errors else f'{errors} cụm lỗi.')
    return errors


def crop_segments(fitz, marked, regs, gap=10):
    """Cắt vùng đánh dấu theo từng cột (kèm nhãn lề ở cột chứa dòng đầu), gộp mảnh liền nhau
    cùng cột, rồi xếp các mảnh dọc thành một ảnh; giữa hai mảnh có vạch đứt nối tiếp."""
    segs = []  # [pno, col, rect]
    for r in regs:
        for col, box in r['cols'].items():
            if col == r['side']:
                box = box | r['label']
            for s in segs:
                if s[0] == r['pno'] and s[1] == col and box.y0 - s[2].y1 < 20 and s[2].y0 - box.y1 < 20:
                    s[2] = s[2] | box
                    break
            else:
                segs.append([r['pno'], col, fitz.Rect(box)])
    clips = [(p, (b + (-6, -1.5, 6, 1.5)) & marked[p].rect) for p, _, b in segs]
    if len(clips) == 1:
        p, c = clips[0]
        return marked[p].get_pixmap(clip=c, dpi=220, alpha=False)
    W = max(c.width for _, c in clips)
    H = sum(c.height for _, c in clips) + gap * (len(clips) - 1)
    out = fitz.open()
    page = out.new_page(width=W, height=H)
    y = 0
    for k, (p, c) in enumerate(clips):
        if k:
            page.draw_line((6, y - gap / 2), (W - 6, y - gap / 2), color=(0.55, 0.55, 0.55), width=0.6, dashes='[3 2] 0')
        # chèn ảnh raster vì show_pdf_page không vẽ annotation (vùng tô màu)
        page.insert_image(fitz.Rect(0, y, c.width, y + c.height),
                          pixmap=marked[p].get_pixmap(clip=c, dpi=220, alpha=False))
        y += c.height + gap
    return page.get_pixmap(dpi=220, alpha=False)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    h = load_helpers()
    if '--kiem-tra' in sys.argv:
        sys.exit(1 if check_text(h) else 0)

    import pymupdf as fitz
    src = Path(sys.argv[1]) if len(sys.argv) > 1 else SRC
    if not src.exists():
        sys.exit(f'Không thấy PDF gốc: {src}\nĐặt bài báo vào {SRC} hoặc truyền đường dẫn làm tham số.')
    doc = fitz.open(src)
    labels, regions, errors = {}, {}, []

    for page in doc:
        r = page.rect
        page.set_mediabox(fitz.Rect(r.x0 - PAD, r.y0, r.x1 + PAD, r.y1))

    for m in MARKS:
        pg, cat, code = m['pg'], m['cat'], m['code']
        page = doc[pg - 1]
        mid = page.rect.width / 2
        words, toks = h.token_stream(page)
        hs, _ = h.find(toks, m['start'])
        if len(hs) != 1:
            errors.append(f'{code} tr.{pg} mở đầu "{m["start"]}": {len(hs)} kết quả')
            continue
        he, ne = h.find(toks, m['end'], hs[0])
        if not he:
            errors.append(f'{code} tr.{pg} kết thúc "{m["end"]}": không thấy')
            continue
        i0, i1 = toks[hs[0]][1][0], toks[he[0] + ne - 1][1][-1]
        rects = h.line_rects(words, i0, i1, mid)
        names = m['names'] or CATS[cat][0]
        light, dark = CATS[cat][1], CATS[cat][2]
        annot = page.add_highlight_annot(rects)
        annot.set_colors(stroke=light)
        annot.set_info(title=f'{code} – {" ".join(names)}', content=m['note'])
        annot.update()

        first = rects[0]
        side = 'R' if (first.x0 >= mid - 10 and first.x1 > mid + 5) else 'L'
        labels.setdefault((pg, side), []).append((first.y0, code, cat, names))
        cols = {}  # vùng tô theo từng cột, giữ thứ tự đọc
        for q in rects:
            col = 'L' if q.x0 < mid - 10 else 'R'
            cols[col] = q if col not in cols else cols[col] | q
        regions[code] = dict(pno=pg - 1, cols=cols, side=side)
        text = ' '.join(w[4] for w in words[i0:i1 + 1])
        print(f'{code:4s} tr.{pg:<2d} {side} {len(rects):2d} dòng | {text[:50]} … {text[-36:]}')

    for (pg, side), items in labels.items():
        page = doc[pg - 1]
        page.insert_font(fontname='VNB', fontfile=str(FONTS / 'arialbd.ttf'))
        W, bw = page.rect.width, 74
        x0 = 14 if side == 'L' else W - 14 - bw
        last = -1e9
        for y, code, cat, names in sorted(items, key=lambda t: t[0]):
            dark = CATS[cat][2]
            y0 = max(y - 1, last + 3)
            box = fitz.Rect(x0, y0, x0 + bw, y0 + 13 + 8 * len(names))
            page.draw_rect(box, color=dark, fill=(1, 1, 1), width=0.9, radius=0.18)
            page.insert_textbox(fitz.Rect(box.x0, box.y0 + 1.5, box.x1, box.y0 + 16),
                                code, fontname='VNB', fontsize=8.5, color=dark, align=1)
            for k, nm in enumerate(names):
                yy = box.y0 + 12 + 8 * k
                page.insert_textbox(fitz.Rect(box.x0, yy, box.x1, yy + 9),
                                    nm, fontname='VNB', fontsize=6.6, color=dark, align=1)
            regions[code]['label'] = box
            last = box.y1

    doc.set_metadata({**doc.metadata, 'title': 'Bài báo gốc đánh dấu: công cụ đo, độ tin cậy, xử lí dữ liệu, định tính'})
    doc.save(OUT, garbage=3, deflate=True)
    print(f'Đã lưu {OUT.name} ({doc.page_count} trang).')

    IMG.mkdir(parents=True, exist_ok=True)
    marked = fitz.open(OUT)
    for name, codes in CROPS.items():
        miss = [c for c in codes if c not in regions]
        if miss:
            errors.append(f'Ảnh {name}: thiếu {miss}')
            continue
        crop_segments(fitz, marked, [regions[c] for c in codes]).save(IMG / name)
    print(f'Đã cắt {len(CROPS)} ảnh vào {IMG.relative_to(ROOT)}')

    if errors:
        print('LỖI:', *errors, sep='\n  ')
        sys.exit(1)


if __name__ == '__main__':
    main()
