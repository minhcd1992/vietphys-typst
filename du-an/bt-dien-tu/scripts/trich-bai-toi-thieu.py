"""Trích các bài trong danh sách "Bài tập tối thiểu cần làm" sang thư mục toi-thieu/.

Tệp gốc (phan-*/...) vẫn là nguồn duy nhất của đề và lời giải. Mỗi khi sửa bài gốc,
chạy lại script này rồi biên dịch bai-tap-toi-thieu.typ:

    python du-an/bt-dien-tu/scripts/trich-bai-toi-thieu.py

Mỗi bài được nhận diện bằng dòng `// source-id: Pn/x.y; ...` đứng ngay trước `#vp-question`.
Thư mục toi-thieu/ cùng độ sâu với phan-*/ nên các đường dẫn tương đối giữ nguyên.
"""
from pathlib import Path
import re
import sys

GOC = Path(__file__).resolve().parent.parent
DICH = GOC / "toi-thieu"

# (tệp nguồn, tệp đích, phần, danh sách bài) — đúng theo danh sách được giao.
CHON = [
    ("phan-1-tinh-dien/01-dien-truong.typ", "p1-01-dien-truong.typ", "P1",
     ["1.1", "1.4", "1.8", "1.9", "1.10", "1.12", "1.13", "1.15", "1.19"]),
    ("phan-1-tinh-dien/02-dien-the.typ", "p1-02-dien-the.typ", "P1",
     ["2.4", "2.6", "2.9", "2.11", "2.12"]),
    ("phan-1-tinh-dien/03-gauss.typ", "p1-03-gauss.typ", "P1",
     ["3.11", "3.14", "3.16"]),
    ("phan-1-tinh-dien/04-tu-dien.typ", "p1-04-tu-dien.typ", "P1",
     ["4.6", "4.7", "4.8"]),
    ("phan-2-dong-dien/bai-tap.typ", "p2-dong-dien.typ", "P2",
     ["2.3", "2.4", "2.5", "2.8", "2.9", "2.11"]),
    ("phan-3-tu-truong/bai-tap.typ", "p3-tu-truong.typ", "P3",
     ["3.3", "3.5", "3.6", "3.12", "3.17", "3.22"]),
    ("phan-4-cam-ung/bai-tap.typ", "p4-cam-ung.typ", "P4",
     ["4.1", "4.6", "4.8", "4.9"]),
]

MA = re.compile(r"^// source-id: (P\d)/([\d.]+);")


def tach(van_ban: str):
    """Trả về (phần đầu tệp, các dòng import, {số bài: khối mã})."""
    dong = van_ban.splitlines()
    vi_tri = [i for i, d in enumerate(dong) if MA.match(d)]
    if not vi_tri:
        raise ValueError("không thấy dòng source-id")
    dau = dong[: vi_tri[0]]
    nhap = [d for d in dong[vi_tri[0]:] if d.startswith("#import ")]
    khoi = {}
    for k, i in enumerate(vi_tri):
        j = vi_tri[k + 1] if k + 1 < len(vi_tri) else len(dong)
        than = [d for d in dong[i:j] if not d.startswith("#import ")]
        while than and not than[-1].strip():
            than.pop()
        m = MA.match(dong[i])
        khoi[(m.group(1), m.group(2))] = "\n".join(than)
    return dau, nhap, khoi


def main() -> int:
    # Bảng mã mặc định của cửa sổ lệnh Windows (cp1252) không in được tiếng Việt.
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    DICH.mkdir(exist_ok=True)
    tong = 0
    for nguon, dich, phan, bai in CHON:
        dau, nhap, khoi = tach((GOC / nguon).read_text(encoding="utf-8-sig"))
        thieu = [b for b in bai if (phan, b) not in khoi]
        if thieu:
            print(f"LỖI {nguon}: không tìm thấy bài {', '.join(thieu)}")
            return 1
        # Gộp các dòng trống liên tiếp, giữ ngắt đoạn sau phần quy ước.
        dau = [d for k, d in enumerate(dau) if d.strip() or (k > 0 and dau[k - 1].strip())]
        them = [d for d in nhap if d not in dau]
        n_import = sum(1 for d in dau if d.startswith("#import "))
        dau = dau[:n_import] + them + dau[n_import:]
        phan_than = "\n\n".join(khoi[(phan, b)] for b in bai)
        noi_dung = (
            f"// TỆP SINH TỰ ĐỘNG bởi scripts/trich-bai-toi-thieu.py từ {nguon}.\n"
            f"// Không sửa trực tiếp; sửa bài ở tệp gốc rồi chạy lại script.\n"
            + "\n".join(dau) + "\n\n" + phan_than + "\n"
        )
        # Luôn ghi kết thúc dòng LF như các tệp nguồn, kể cả trên Windows.
        (DICH / dich).write_text(noi_dung, encoding="utf-8", newline="\n")
        tong += len(bai)
        print(f"{dich}: {len(bai)} bài ({', '.join(phan + '/' + b for b in bai)})")
    print(f"Tổng cộng {tong} bài.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
