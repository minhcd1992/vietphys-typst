"""Chụp và so ảnh mọi tài liệu trong kho, để biết sửa gói vietphys có làm lệch tài liệu nào không.

Cách dùng (chạy ở gốc kho):
    python scripts/so-anh-tai-lieu.py chup          # trước khi sửa gói: dựng mọi tài liệu, lưu làm mốc
    python scripts/so-anh-tai-lieu.py so            # sau khi sửa: dựng lại, so từng trang với mốc
    python scripts/so-anh-tai-lieu.py so --loc bt-  # chỉ các tài liệu có đường dẫn chứa "bt-"

Tài liệu được tìm tự động: tệp .typ có lệnh dựng khuôn trang (#show: ..., #set page) và không nằm trong
thư mục công cụ hay hình. Tài liệu đọc --input loi-giai=khong được dựng thêm bản học sinh.
Kết quả nằm trong .kiem-tra/so-anh/: mốc ở moc/, bản mới ở moi/, trang khác nhau ghép cạnh nhau ở khac/.
Cần Typst và PyMuPDF (pip install pymupdf).
"""
import argparse
import concurrent.futures as cf
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / ".kiem-tra" / "so-anh"
SKIP_DIRS = {"node_modules", ".git", ".kiem-tra", "out", "release", "dist", "xuat", "__pycache__", ".typst-packages",
             "resources", "vietphys-studio", "preamble-builder", "tests", "components", "layout", "themes"}
TOOL_DIRS = re.compile(r"(^|/)(scripts?|tests?|kiem-thu|kiem-tra|gemini-gem|images?|hinh|assets)(/)", re.I)
TYPST = os.getenv("TYPST_BINARY", "typst")


def documents(loc: str):
    out = []
    for path in sorted(ROOT.rglob("*.typ")):
        rel = path.relative_to(ROOT).as_posix()
        if any(part in SKIP_DIRS or part.startswith(".") for part in path.relative_to(ROOT).parts[:-1]):
            continue
        if TOOL_DIRS.search(rel) or (loc and loc not in rel):
            continue
        code = re.sub(r"//[^\n]*", "", path.read_text(encoding="utf-8", errors="ignore"))
        if not re.search(r"#show\s*:\s*\w|#set\s+page\(", code):
            continue
        out.append((rel, []))
        if 'sys.inputs.at("loi-giai"' in code:
            out.append((rel, ["--input", "loi-giai=khong"]))
    return out


def name_of(rel: str, inputs: list) -> str:
    return rel.replace("/", "__").removesuffix(".typ") + ("__hoc-sinh" if inputs else "") + ".pdf"


def build(target: Path, docs):
    target.mkdir(parents=True, exist_ok=True)

    def one(item):
        rel, inputs = item
        pdf = target / name_of(rel, inputs)
        r = subprocess.run([TYPST, "compile", "--root", str(ROOT), *inputs, str(ROOT / rel), str(pdf)],
                           capture_output=True, text=True, encoding="utf-8", timeout=600)
        return rel, inputs, r.returncode == 0, r.stderr.strip().splitlines()[:3]

    bad = []
    with cf.ThreadPoolExecutor(max_workers=max(2, (os.cpu_count() or 4) // 2)) as pool:
        for rel, inputs, ok, err in pool.map(one, docs):
            print(("  dựng   " if ok else "  LỖI    ") + rel + (" (học sinh)" if inputs else ""), flush=True)
            if not ok:
                bad.append(rel)
                for line in err:
                    print("          " + line)
    return bad


def compare(docs, dpi: int):
    import fitz  # PyMuPDF

    diff_dir = OUT / "khac"
    shutil.rmtree(diff_dir, ignore_errors=True)
    changed = 0
    for rel, inputs in docs:
        name = name_of(rel, inputs)
        a_path, b_path = OUT / "moc" / name, OUT / "moi" / name
        label = rel + (" (học sinh)" if inputs else "")
        if not a_path.exists():
            print("  MỚI    " + label + " (chưa có trong mốc)")
            continue
        if not b_path.exists():
            print("  LỖI    " + label + " (không dựng được)")
            changed += 1
            continue
        a, b = fitz.open(a_path), fitz.open(b_path)
        pages = []
        for i in range(max(len(a), len(b))):
            if i >= len(a) or i >= len(b):
                pages.append(i + 1)
                continue
            pa, pb = a[i].get_pixmap(dpi=dpi), b[i].get_pixmap(dpi=dpi)
            if pa.samples != pb.samples:
                pages.append(i + 1)
                if len(pages) <= 6:  # ghép ảnh trước | sau cho vài trang đầu tiên khác nhau
                    diff_dir.mkdir(parents=True, exist_ok=True)
                    big_a, big_b = a[i].get_pixmap(dpi=70), b[i].get_pixmap(dpi=70)
                    canvas = fitz.Pixmap(fitz.csRGB, fitz.IRect(0, 0, big_a.width + big_b.width + 10, max(big_a.height, big_b.height)), False)
                    canvas.set_rect(canvas.irect, (200, 60, 60))
                    for pix, x in ((big_a, 0), (big_b, big_a.width + 10)):
                        pix.set_origin(x, 0)
                        canvas.copy(pix, pix.irect)
                    canvas.save(diff_dir / f"{name.removesuffix('.pdf')}__trang-{i + 1}.png")
        if pages or len(a) != len(b):
            changed += 1
            more = f", số trang {len(a)} → {len(b)}" if len(a) != len(b) else ""
            print(f"  KHÁC   {label}: trang {', '.join(map(str, pages[:15]))}{' …' if len(pages) > 15 else ''}{more}")
        else:
            print(f"  giống  {label} ({len(a)} trang)")
    return changed


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("viec", choices=["chup", "so"], help="chup: lưu mốc; so: dựng lại và so với mốc")
    ap.add_argument("--loc", default="", help="chỉ lấy tài liệu có đường dẫn chứa chuỗi này")
    ap.add_argument("--dpi", type=int, default=40, help="độ phân giải khi so (mặc định 40)")
    args = ap.parse_args()
    docs = documents(args.loc)
    print(f"{len(docs)} bản dựng từ {len({d[0] for d in docs})} tài liệu")
    if args.viec == "chup":
        if not args.loc:  # có --loc thì chỉ ghi đè mốc của các tài liệu được lọc, giữ mốc còn lại
            shutil.rmtree(OUT / "moc", ignore_errors=True)
        bad = build(OUT / "moc", docs)
        print(f"Đã lưu mốc tại {OUT / 'moc'}" + (f"; {len(bad)} tài liệu lỗi" if bad else ""))
        return 1 if bad else 0
    shutil.rmtree(OUT / "moi", ignore_errors=True)
    build(OUT / "moi", docs)
    changed = compare(docs, args.dpi)
    print(f"\n{changed} tài liệu khác mốc." + (f" Ảnh trước | sau ở {OUT / 'khac'}" if changed else " Gói thay đổi không làm lệch tài liệu nào."))
    return 1 if changed else 0


if __name__ == "__main__":
    sys.exit(main())
