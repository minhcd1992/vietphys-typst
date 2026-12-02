"""Cắt bảng, hình của bài báo gốc và trích đoạn phụ lục S2, S3 cho slide phương pháp.
Vùng cần chú ý được tô màu (chỉ trên bản sao trong bộ nhớ, không sửa PDF nguồn).

Cần trong nguon/: x7vq-17rq.pdf, Supplementary_Material_S2_Socratic_Questions.pdf,
Supplementary_Material_S3_Analytic_Rubric.pdf
Chạy: python du-an/bai-bao-socrates-ai/cat-bang-phu-luc.py   ->  slide-phuong-phap/hinh/*.png
"""
import sys
from pathlib import Path

import pymupdf as fitz

ROOT = Path(__file__).resolve().parent
SRC = ROOT / 'nguon'
OUT = ROOT / 'slide-phuong-phap' / 'hinh'
PAPER = 'x7vq-17rq.pdf'
S2 = 'Supplementary_Material_S2_Socratic_Questions.pdf'
S3 = 'Supplementary_Material_S3_Analytic_Rubric.pdf'
YELLOW = (1.0, 0.86, 0.25)
RED = (0.85, 0.1, 0.1)

# tên ảnh: (tệp, trang, vùng cắt (pt), [cụm từ tô vàng], [hình chữ nhật viền đỏ])
CROPS = {
    'bang-1.png': (PAPER, 4, (50, 585, 562, 718),
                   ['Same Socratic questions explored with GAI', 'support under teacher supervision'],
                   [(516, 647, 558, 712)]),
    'bang-2.png': (PAPER, 6, (50, 47, 562, 150), [], [(212, 84, 252, 143)]),
    'bang-3.png': (PAPER, 6, (50, 169, 562, 272), [], [(100, 205, 152, 264), (450, 205, 466, 264), (502, 205, 541, 264)]),
    'bang-4.png': (PAPER, 8, (50, 47, 562, 286), [], [(381, 67, 414, 280)]),
    'xl-phi-tham-so.png': (PAPER, 6, (48, 289, 300, 365),
                           ['Given the small sample size', 'nonparametric approach', 'was retained for all problem-level contrasts'], []),
    'hinh-1.png': (PAPER, 5, (52, 43, 560, 243), [], []),
    'hinh-2.png': (PAPER, 7, (52, 43, 560, 613), [], []),
    'hinh-3.png': (PAPER, 9, (52, 43, 560, 326), [], []),
    's3-thang-diem.png': (S3, 1, (30, 170, 812, 234),
                          ['Each criterion is scored from 0 to 3 points. The maximum score per problem is 15 points.'], []),
    's3-rubric.png': (S3, 1, (40, 288, 800, 457), [], []),
    's2-muc-dich.png': (S2, 1, (32, 95, 810, 154),
                        ['explicitly aligned with the five', 'criteria of the analytic rubric',
                         'Gemini did not generate these questions'], []),
    's2-vi-du.png': (S2, 1, (32, 347, 810, 494), [], []),
}


def render(name, fname, pno, clip, phrases, boxes):
    doc = fitz.open(SRC / fname)
    page = doc[pno - 1]
    clip = fitz.Rect(clip)
    for ph in phrases:
        quads = page.search_for(ph, clip=clip, quads=True)
        if not quads:
            sys.exit(f'{name}: không tìm thấy "{ph}"')
        page.add_highlight_annot(quads).set_colors(stroke=YELLOW)
    for b in boxes:
        page.draw_rect(fitz.Rect(b), color=RED, fill=YELLOW, fill_opacity=0.25, width=1.2)
    pix = page.get_pixmap(clip=clip, dpi=250, alpha=False)
    pix.save(OUT / name)
    print(f'{name:22s} {pix.width}x{pix.height}')


def s2_note():
    """Ghi chú cuối S2 (trang 4): cùng cấu trúc câu hỏi cho cả hai điều kiện."""
    doc = fitz.open(SRC / S2)
    page = doc[3]
    hits = page.search_for('The same teacher-provided Socratic question structure')
    if not hits:
        sys.exit('s2-ghi-chu.png: không thấy ghi chú cuối S2')
    y0 = hits[0].y0
    blocks = [fitz.Rect(b[:4]) for b in page.get_text('blocks') if b[1] >= y0 - 1 and 'Authors' not in b[4]]
    clip = fitz.Rect(32, y0 - 4, 810, max(b.y1 for b in blocks) + 4)
    render('s2-ghi-chu.png', S2, 4, clip, ['The same teacher-provided Socratic question structure was used to guide reasoning in both conditions'], [])


def main():
    sys.stdout.reconfigure(encoding='utf-8')
    OUT.mkdir(parents=True, exist_ok=True)
    for name, (fname, pno, clip, phrases, boxes) in CROPS.items():
        render(name, fname, pno, clip, phrases, boxes)
    s2_note()


if __name__ == '__main__':
    main()
