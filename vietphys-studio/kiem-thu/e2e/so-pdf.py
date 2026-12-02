"""So hai PDF từng trang theo điểm ảnh (50 dpi): python kiem-thu/e2e/so-pdf.py truoc.pdf sau.pdf
In số trang mỗi bên và danh sách trang khác nhau; trang khác thì in vài dòng chữ lệch."""
import sys, difflib
import pymupdf as fitz

a, b = fitz.open(sys.argv[1]), fitz.open(sys.argv[2])
diff = [i + 1 for i in range(max(len(a), len(b)))
        if i >= len(a) or i >= len(b) or a[i].get_pixmap(dpi=50).samples != b[i].get_pixmap(dpi=50).samples]
print(f'trang: {len(a)} | {len(b)} | khác điểm ảnh: {diff or "không"}')
for p in diff[:3]:
    if p <= len(a) and p <= len(b):
        lines = list(difflib.unified_diff(a[p - 1].get_text().split('\n'), b[p - 1].get_text().split('\n'), lineterm='', n=0))[2:8]
        if lines:
            print(f'  trang {p}:', ' / '.join(lines))
