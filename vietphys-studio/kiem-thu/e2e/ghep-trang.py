"""Ghép trang PDF của app (trái) với trang PDF gốc của Word (phải) thành ảnh so sánh."""
import sys
import fitz

app_pdf, goc_pdf, prefix = sys.argv[1], sys.argv[2], sys.argv[3]
a = fitz.open(app_pdf)
g = fitz.open(goc_pdf) if goc_pdf else None
n = max(len(a), len(g) if g else 0)
print('trang app:', len(a), '| trang gốc:', len(g) if g else '-')
for i in range(n):
    pa = a[i].get_pixmap(dpi=62) if i < len(a) else None
    pg = g[i].get_pixmap(dpi=62) if g and i < len(g) else None
    w = (pa.width if pa else 0) + (pg.width if pg else 0) + 10
    h = max(pa.height if pa else 0, pg.height if pg else 0)
    out = fitz.Pixmap(fitz.csRGB, fitz.IRect(0, 0, w, h), False)
    out.clear_with(200)
    x = 0
    for p in (pa, pg):
        if p:
            q = fitz.Pixmap(fitz.csRGB, p) if p.n != 3 else p
            q.set_origin(x, 0)
            out.copy(q, q.irect)
            x += p.width + 10
    out.save(f'{prefix}-{i}.png')
