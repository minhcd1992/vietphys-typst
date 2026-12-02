#!/bin/bash
# so-typ-doc-lap.sh <tệp .typ> <tên>: dựng tệp gốc bằng Typst kèm app, nhập tệp vào app rồi xuất PDF, so từng trang.
# Kết quả mong đợi với tệp Typst độc lập (không dùng vietphys): "khác điểm ảnh: không".
F="$1"; N="$2"
E2E="$(cd "$(dirname "$0")" && pwd)"; ST="$(cd "$E2E/../.." && pwd)"; OUT="$E2E/out"
mkdir -p "$OUT"
"$ST/resources/typst/typst.exe" compile --package-path "$ST/resources/packages" --font-path "$ST/resources/fonts" "$F" "$OUT/$N-goc.pdf" 2>&1 | grep -m3 "^error"
FILE="$F" OUT="$N-app" node "$E2E/nhap-typ-doc-lap.mjs" real 2>&1 | grep -v "^\s*at " | grep "HỘP\|khối\|lỗi\|pdf" | cut -c1-300
python -W ignore "$E2E/so-pdf.py" "$OUT/$N-goc.pdf" "$OUT/$N-app.pdf"
