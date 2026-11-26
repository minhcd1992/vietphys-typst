"""Render ảnh xem trước cho Vietphys Preamble Builder bằng chính gói vietphys.

Chạy từ gốc repo:  python preamble-builder/build_previews.py [--only PREFIX] [--check]

- Mỗi ảnh là một tài liệu Typst nhỏ, biên dịch thật với vietphys.typ của repo.
- Ảnh thu nhỏ của từng loại tài liệu dùng đúng preamble do generator.js sinh ra
  (gọi qua Node), nên đồng thời kiểm tra preamble của mọi preset biên dịch được.
- --check: chỉ biên dịch preamble của các preset (và một cấu hình đầy đủ), không ghi ảnh.
"""
from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
OUT = HERE / "img"

PRE = '#import "/vietphys.typ": *\n'
BARS = ('#let _bars(n) = for i in range(n) { block(width: (94%, 100%, 72%, 88%).at(calc.rem(i, 4)),'
        ' height: 5pt, fill: luma(90%), radius: 2pt, above: 8pt, below: 0pt) }\n')
# Ngữ cảnh giả: header tự hiện "CHƯƠNG 3" và tên bài như trong tài liệu thật.
CTX = '#metadata((num: "3", title: "Dao động cơ")) <vp-chapter-info>\n#metadata([Bài 2: Con lắc lò xo]) <vp-lesson-title>\n'

MCQ = ('#vp-question([Một vật dao động điều hòa với phương trình $x = 5 cos(4 pi t + pi / 3)$ cm. '
       'Chu kì dao động của vật là],\n  options: ([$0,5$ s], [$1$ s], [$2$ s], [$4$ s]), ans: "A",\n'
       '  sol: [$T = (2 pi) / omega = (2 pi) / (4 pi) = 0,5$ s.], level: "Thông hiểu", source: "SGK KNTT")\n')
TF = ('#vp-question([Một con lắc lò xo nằm ngang dao động điều hòa, bỏ qua ma sát.], type: "tf",\n'
      '  statements: ([Cơ năng của con lắc được bảo toàn.], [Động năng cực đại khi vật ở biên.],\n'
      '    [Chu kì phụ thuộc biên độ dao động.], [Lực kéo về luôn hướng về vị trí cân bằng.]),\n'
      '  ans-tf: ("Đ", "S", "S", "Đ"))\n')
SHORT = ('#vp-question([Một con lắc đơn dài $1$ m dao động tại nơi có $g = 9,8$ m/s². '
         'Chu kì dao động bằng bao nhiêu giây (làm tròn đến hàng phần trăm)?], type: "short", ans: "2,01")\n')
ESSAY = ('#vp-question([Thiết lập phương trình động lực học của con lắc lò xo nằm ngang.], '
         'type: "essay", lines: 3, points: "1 điểm")\n')

# Câu ngắn cho ảnh kiểu câu hỏi (khổ hẹp để nhìn rõ trong thẻ).
QS = ('#vp-question([Chu kì dao động của con lắc lò xo là],\n'
      '  options: ([$2 pi sqrt(m / k)$], [$2 pi sqrt(k / m)$], [$sqrt(m / k)$], [$1 / (2 pi) sqrt(k / m)$]),\n'
      '  ans: "A", sol: [Áp dụng $T = 2 pi sqrt(m / k)$; $T$ không phụ thuộc biên độ.])\n')
QL = QS.replace('ans: "A",', 'ans: "A", level: "Nhận biết", source: "SGK KNTT",')


def qb(content: str) -> str:
    return body(content, width="118mm", margin="(x: 2mm, y: 3mm)")


def header_strip(decl: str) -> str:
    return (PRE + BARS + f'#show: vp-page-setup.with(margin: (x: 20mm, top: 25mm, bottom: 2mm), font-size: 11pt,\n'
            f'  header: {decl})\n#set page(width: 210mm, height: 31mm)\n' + CTX + '#_bars(1)\n')


def footer_strip(decl: str) -> str:
    return (PRE + BARS + f'#show: vp-page-setup.with(margin: (x: 20mm, top: 3mm, bottom: 23mm), font-size: 11pt,\n'
            f'  footer: {decl})\n#set page(width: 210mm, height: 31mm)\n#_bars(1)\n')


def body(content: str, setup: str = "", width: str = "170mm", margin: str = "(x: 0mm, y: 3mm)",
         size: str = "12pt") -> str:
    return (PRE + BARS + f'#show: vp-page-setup.with(margin: {margin}, font-size: {size}{setup})\n'
            f'#set page(width: {width}, height: auto)\n' + content)


HEADINGS_BODY = ('= Dao động điều hòa\nDao động điều hòa là dao động trong đó li độ của vật là một hàm côsin của thời gian.\n'
                 '== Phương trình dao động\nPhương trình có dạng $x = A cos(omega t + phi)$.\n'
                 '=== Pha ban đầu\nĐại lượng $phi$ xác định trạng thái tại thời điểm $t = 0$.\n')


def static_previews() -> dict[str, tuple[str, int]]:
    p: dict[str, tuple[str, int]] = {}

    # --- Màu chủ đạo ------------------------------------------------------------
    for name in ("ocean", "konoha", "minato", "uchiha", "wind", "shadow", "violet", "emerald"):
        p[f"theme-{name}"] = (body('= Dao động điều hòa\n#vp-knowledge-box(title: "Ghi nhớ", '
                                   'content: [Tần số góc $omega = sqrt(k / m)$.])\n',
                                   setup=f', theme-preset: "{name}"', width="110mm", margin="5mm", size="11pt"), 110)

    # --- Đầu trang ----------------------------------------------------------------
    H = {
        "hdr-modern-line": 'vp-header-modern(title: "VẬT LÍ 12", subtitle: "Ôn thi tốt nghiệp")',
        "hdr-modern-card": 'vp-header-modern(title: "VẬT LÍ 12", subtitle: "Ôn thi tốt nghiệp", style: "card")',
        "hdr-modern-mono": 'vp-header-modern(title: "Vật lí 11", subtitle: "Đề cương", icon: none, style: "card")',
        "hdr-modern-exam": ('vp-header-modern(title: "ĐỀ KIỂM TRA", subtitle: "Học kì I", icon: "pen-ruler", '
                            'color: rgb("#B91C1C"), info: vp-widget-exam(code: "ĐỀ 101", time: "50 phút"))'),
        "hdr-simple": 'vp-header(left-text: "VẬT LÍ 12", center-text: "Dao động cơ", right-text: "Đề 01")',
        "hdr-fancy": 'vp-manual-header-fancy(title: "VẬT LÍ 12", subtitle: "ÔN THI TỐT NGHIỆP")',
        "hdr-fancy-compact": 'vp-manual-header-fancy(title: "VẬT LÍ 12", subtitle: "ÔN THI TỐT NGHIỆP", icon: "atom", compact: true)',
        "hdr-logo": 'vp-manual-header-logo(title: "VẬT LÍ 12")',
        "hdr-standard": 'vp-manual-header-standard()',
        "hdr-workbook": 'vp-manual-header-fancy(title: "SÁCH BÀI TẬP", subtitle: "LUYỆN TẬP THEO CHỦ ĐỀ", icon: "atom", compact: true)',
    }
    for k, v in H.items():
        p[k] = (header_strip(v), 110)
    # Các widget cho vùng info của header hiện đại.
    W = {
        "wid-auto": 'auto',
        "wid-exam": 'vp-widget-exam(code: "MÃ ĐỀ 101", time: "50 phút")',
        "wid-date": 'vp-widget-date(date: "24/07/2026")',
        "wid-author": 'vp-widget-author(name: "Thầy Minh", role: "GV")',
        "wid-school": 'vp-widget-school(school: "THPT Chuyên", class-name: "Lớp 12")',
        "wid-target": 'vp-widget-target(target: "9+", slogan: "Chinh phục điểm 10")',
        "wid-pill": 'vp-widget-pill("Chuyên đề 3", icon: "star")',
    }
    for k, v in W.items():
        p[k] = (body(f'{CTX}#vp-header-modern(title: "VẬT LÍ 12", subtitle: "Ôn thi", info: {v})',
                     width="170mm", margin="(x: 0mm, y: 4mm)", size="11pt"), 110)

    # --- Chân trang ---------------------------------------------------------------
    F = {
        "ftr-simple": 'vp-footer(left-text: "VẬT LÍ 12", center-text: context counter(page).display(), right-text: "Vietphys")',
        "ftr-kage": 'vp-footer-kage()',
        "ftr-shuriken": 'vp-footer-shuriken(title: "VẬT LÍ 12")',
        "ftr-shuriken-brush": 'vp-footer-shuriken(title: "VẬT LÍ 12", icon: "shuriken", divider: "brush", page-format: "1 / total")',
        "ftr-shuriken-compact": 'vp-footer-shuriken(title: "Học Kage", slogan: "Level up your knowledge", compact: true)',
        "ftr-enso-zen": 'vp-footer-kage-enso(title: "VẬT LÍ 12")',
        "ftr-enso-grunge": 'vp-footer-kage-enso(title: "VẬT LÍ 12", enso-style: "grunge")',
        "ftr-enso-ring-01": 'vp-footer-kage-enso(title: "VẬT LÍ 12", enso-style: "ring-01")',
        "ftr-enso-ring-09": 'vp-footer-kage-enso(title: "VẬT LÍ 12", enso-style: "ring-09")',
        "ftr-enso-ring-10": 'vp-footer-kage-enso(title: "VẬT LÍ 12", enso-style: "ring-10")',
        "ftr-manual-standard": 'vp-manual-footer-standard()',
        "ftr-manual-fancy": 'vp-manual-footer-fancy(slogan: "Vật lí 12")',
    }
    for k, v in F.items():
        p[k] = (footer_strip(v), 110)
    for icon in ("kunai", "shuriken", "logo"):
        p[f"ficon-{icon}"] = (footer_strip(f'vp-footer-shuriken(title: "VẬT LÍ 12", icon: "{icon}")'), 110)
    for div in ("line", "brush", "none"):
        p[f"fdiv-{div}"] = (footer_strip(f'vp-footer-kage-enso(title: "VẬT LÍ 12", divider: "{div}")'), 110)

    # --- Kiểu heading -------------------------------------------------------------
    HT = {
        "ht-modern": "vp-heading-theme-modern",
        "ht-01": "vp-heading-theme-01",
        "ht-native": "none",
        "ht-academic-paper": 'vp-heading-theme-academic.with(variant: "paper")',
        "ht-academic-thesis": 'vp-heading-theme-academic.with(variant: "thesis")',
    }
    for k, v in HT.items():
        p[k] = (body(HEADINGS_BODY, setup=f', heading-theme: {v}', width="170mm", margin="(x: 0mm, y: 4mm)"), 110)

    # --- Chương và bài ------------------------------------------------------------
    CHAP_H = {"chap_modern": "auto", "chap_hexagon": "31mm", "default": "31mm"}
    for s in ("chap_modern", "chap_hexagon", "default"):
        p[f"chap-{s}"] = (PRE + '#show: vp-page-setup.with(margin: (x: 20mm, top: 14mm, bottom: 6mm))\n'
                          f'#set page(width: 210mm, height: {CHAP_H[s]})\n'
                          f'#vp-chapter(num: 3, title: "DAO ĐỘNG CƠ", style: "{s}")\n', 90)
    for s in ("less_modern", "less_ribbon", "less_default", "less_star"):
        p[f"less-{s}"] = (PRE + '#show: vp-page-setup.with(margin: (x: 20mm, top: 10mm, bottom: 4mm))\n'
                          '#set page(width: 210mm, height: auto)\n'
                          f'#vp-lesson(num: 2, title: "CON LẮC LÒ XO", subtitle: "Động lực học và năng lượng", '
                          f'style: "{s}", new-page: false)\n', 90)
    p["outline-book"] = (PRE + '#show: vp-page-setup.with(margin: (x: 20mm, y: 12mm), hierarchy: "book")\n'
                         '#set page(width: 210mm, height: auto)\n'
                         '#vp-book-outline(subtitle: [VẬT LÍ 12])\n'
                         '#vp-chapter(num: 1, title: "VẬT LÍ NHIỆT")\n#vp-lesson(num: 1, title: "Cấu trúc chất")\n'
                         '#vp-lesson(num: 2, title: "Nhiệt độ. Thang nhiệt độ")\n'
                         '#vp-chapter(num: 2, title: "KHÍ LÍ TƯỞNG")\n#vp-lesson(num: 3, title: "Mô hình động học phân tử")\n',
                         70)

    # --- Câu hỏi ------------------------------------------------------------------
    p["q-student"] = (qb(QS), 110)
    p["q-teacher"] = (qb('#show: vp-exercise-layout.with(show-answers: true)\n' + QS), 110)
    p["q-solutions"] = (qb('#show: vp-exercise-layout.with(show-answers: true, show-solutions: true)\n' + QS), 110)
    p["q-levels"] = (qb('#show: vp-exercise-layout.with(show-levels: true, show-sources: true)\n' + QL), 110)
    for shape in ("circle", "square", "rounded"):
        p[f"q-shape-{shape}"] = (qb('#show: vp-exercise-layout.with(show-answers: true)\n'
                                      f'#vp-set-question-style(ans-shape: "{shape}")\n' + QS), 110)
    p["q-tf-table"] = (qb('#show: vp-exercise-layout.with(show-answers: true)\n' + TF), 110)
    p["q-tf-list"] = (qb('#show: vp-exercise-layout.with(show-answers: true)\n' + TF.replace('type: "tf",', 'type: "tf", tf-style: "list",')), 110)
    p["q-short"] = (qb(SHORT), 110)
    p["q-essay"] = (qb(ESSAY), 110)
    LBL = {
        "plain": '',
        "filled": '#vp-set-question-style(lbl-bg: rgb("#1890FF"), lbl-color: white, lbl-radius: 3pt)\n',
        "outline": '#vp-set-question-style(lbl-border: 1pt + rgb("#1890FF"), lbl-radius: 3pt)\n',
        "pill": '#vp-set-question-style(lbl-bg: rgb("#E6F4FF"), lbl-color: rgb("#0958D9"), lbl-radius: 10pt)\n',
    }
    for k, v in LBL.items():
        p[f"q-lbl-{k}"] = (qb(v + QS), 110)
    p["q-card"] = (qb('#vp-set-question-style(q-bg: rgb("#F5F9FF"), q-border: 0.8pt + rgb("#BAD8FF"), q-radius: 6pt)\n' + QS), 110)
    p["q-keys"] = (body(MCQ + MCQ.replace('ans: "A"', 'ans: "C"') + TF + SHORT
                        + '#set page(height: auto)\n#vp-print-keys()\n'
                        ).replace("#show: vp-page-setup", "#show: vp-page-setup"), 110)
    return p


# Ảnh chỉ lấy trang đầu (mục lục tự ngắt trang trước chương).
MULTI_PAGE = {"outline-book": "1", "q-keys": "2", "chap-chap_hexagon": "1", "chap-default": "1"}  # vp-print-keys tự sang trang mới

# Trang dùng làm ảnh thu nhỏ của loại tài liệu (sách: trang 1 là mục lục, lấy trang chương).
THUMB_PAGE = {"chuyen-de": "2", "sach-bai-tap": "2"}

# ---------------------------------------------------------------------------------
SAMPLE_BODY = '''
= Kiến thức trọng tâm
#vp-knowledge-box(title: "Phương trình dao động điều hòa", content: [$x = A cos(omega t + phi)$, với $omega = sqrt(k / m)$.])
Dao động điều hòa là dao động trong đó li độ của vật là một hàm côsin (hay sin) của thời gian. Vật dao động qua lại quanh vị trí cân bằng giữa hai biên.
= Bài tập vận dụng
#vp-instructions(reset: true)[*Phần I.* Thí sinh chọn một phương án đúng.]
''' + MCQ + MCQ.replace('ans: "A"', 'ans: "C"') + TF + SHORT + ESSAY


def node_presets(extra: list[str] | None = None) -> dict[str, str]:
    """Gọi generator.js qua Node, trả về {preset-id: mã preamble} với import trỏ về /vietphys.typ."""
    script = (
        "const g = require(process.argv[1]);"
        "const out = {};"
        "for (const id of Object.keys(g.PRESETS)) {"
        "  const s = g.stateForPreset(id); s.importMode = 'path'; s.importPath = '/vietphys.typ';"
        "  out[id] = g.generate(s, {body: '__BODY__'});"
        "}"
        "const full = g.kitchenSinkState(); full.importMode = 'path'; full.importPath = '/vietphys.typ';"
        "out['__full__'] = g.generate(full, {body: '__BODY__'});"
        "const wb = g.kitchenSinkState('workbook'); wb.importMode = 'path'; wb.importPath = '/vietphys.typ';"
        "out['__full_wb__'] = g.generate(wb, {body: '__BODY__'});"
        "console.log(JSON.stringify(out));"
    )
    res = subprocess.run(["node", "-e", script, str(HERE / "generator.js")],
                         capture_output=True, text=True, encoding="utf-8", check=True)
    return json.loads(res.stdout)


def compile_one(tmp: Path, key: str, src: str, ppi: int, out: Path | None, pages: str | None = None) -> str | None:
    f = tmp / f"{key}.typ"
    f.write_text(src, encoding="utf-8")
    target = out if out is not None else tmp / f"{key}.pdf"
    cmd = ["typst", "compile", "--root", str(ROOT), str(f), str(target)]
    if out is not None:
        cmd[2:2] = ["--ppi", str(ppi)]
    if pages:
        cmd[2:2] = ["--pages", pages]
    res = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8")
    if res.returncode != 0:
        return f"[{key}]\n{res.stderr.strip()}"
    return None


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", help="chỉ render ảnh có id bắt đầu bằng tiền tố này")
    ap.add_argument("--check", action="store_true", help="chỉ kiểm tra preamble của các preset biên dịch được")
    args = ap.parse_args()
    if shutil.which("typst") is None:
        print("Không tìm thấy typst trong PATH.")
        return 1

    jobs: list[tuple[str, str, int, Path | None, str | None]] = []
    presets = node_presets() if shutil.which("node") and (HERE / "generator.js").exists() else {}
    if not presets:
        print("Cảnh báo: không có Node, bỏ qua ảnh loại tài liệu.")
    for pid, code in presets.items():
        src = code.replace("__BODY__", SAMPLE_BODY)
        if args.check:
            jobs.append((f"check-{pid.strip('_')}", src, 0, None, None))
        else:
            if pid.startswith("__"):
                continue
            jobs.append((f"doc-{pid}", src, 40, OUT / f"doc-{pid}.png", THUMB_PAGE.get(pid, "1")))
    if not args.check:
        for k, (src, ppi) in static_previews().items():
            jobs.append((k, src, ppi, OUT / f"{k}.png", MULTI_PAGE.get(k)))
    if args.only:
        jobs = [j for j in jobs if j[0].startswith(args.only)]

    OUT.mkdir(exist_ok=True)
    errors: list[str] = []
    with tempfile.TemporaryDirectory(dir=ROOT, prefix=".pb-") as t:
        tmp = Path(t)
        with ThreadPoolExecutor(max_workers=8) as ex:
            for err in ex.map(lambda j: compile_one(tmp, *j), jobs):
                if err:
                    errors.append(err)
    for e in errors:
        print(e, "\n")
    print(f"{len(jobs) - len(errors)}/{len(jobs)} thành công.")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
