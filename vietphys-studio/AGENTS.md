# Bàn giao: Vietphys Studio

Tài liệu cho AI agent (Codex, Claude…) tiếp tục phát triển `vietphys-studio/`. Đọc hết trước khi sửa.
Quy tắc chung của cả repo nằm ở `../GEMINI.md` — vẫn áp dụng (bảo toàn thay đổi của người dùng, không tạo file thừa, báo cáo trung thực).

## 1. Sản phẩm và người dùng

- Ứng dụng desktop **soạn tài liệu Vật lí kiểu Microsoft Word**, dựng trang bằng **Typst** và gói **vietphys** của repo này. Xuất PDF (bản học sinh / giáo viên), Word (.docx), mã .typ.
- Người dùng: giáo viên Vật lí, không phải lập trình viên. Tiêu chuẩn họ dùng để đánh giá: **"giống Word"**, thao tác nhanh, thứ gì in ra cũng phải thấy được trong khung soạn.
- Giao tiếp: **tiếng Việt, ngắn gọn**. Khi báo kết quả: nói đã làm gì, kiểm bằng cách nào, phần nào chưa xác minh. Không nói "đã xong" nếu chưa chạy thử thật.

## 2. Quy tắc bắt buộc

1. **Không commit/push** khi chưa được yêu cầu. Hiện có nhiều thay đổi chưa commit (cả của người dùng): đọc `git status --short` trước, không `reset`/`checkout` đè.
2. **Đọc lại file ngay trước khi sửa** — người dùng có thể sửa file trong lúc agent làm việc.
3. **Không làm hỏng tài liệu cũ**: mọi thay đổi ở bộ xuất Typst (`src/export/typst.ts`), gói vietphys (`../components`, `../layout`…) hay cách nhập phải giữ nguyên bản in của tài liệu đã có. Kiểm bằng so điểm ảnh trước/sau (mục 6).
4. **Xem kết quả thật** (ảnh chụp app, PDF) trước khi báo xong. Kiểm cả bản Song song và Trang thật nếu thay đổi chạm tới khung soạn.
5. **Build lại bộ cài sau mỗi đợt thay đổi**: `npm run dist` (người dùng cài từ `release/`). Sau đó chạy lại vài kịch bản với `VPS_REL=1` để chắc bản đóng gói chạy đúng.
6. Sửa gói vietphys ở gốc repo (`../components/*.typ`…) thì app chỉ thấy sau khi chép sang `resources/packages/local/vietphys/0.1.0/` — `npm run dist` (scripts/prepare.mjs) tự chép; khi thử nhanh thì chép tay đúng tệp đã sửa.
7. Cập nhật **hướng dẫn sử dụng** `huong-dan/huong-dan-su-dung.typ` khi thêm/đổi tính năng người dùng nhìn thấy (có mục "Có gì mới trong bản này" ở chương 1 — thêm một dòng). Biên dịch: `resources/typst/typst.exe compile --root .. --font-path resources/fonts huong-dan/huong-dan-su-dung.typ huong-dan/huong-dan-su-dung.pdf` (chạy trong `vietphys-studio`). Nhớ: trong chữ Typst, dấu `$` mở công thức — viết `\$`.

## 3. Chạy, build

Cài trên máy mới (công cụ, font, gói Typst; có mục các bước cho agent tự thiết lập): xem `CAI-DAT-MAY-MOI.md`.

```bash
npm install                 # lần đầu
npm run prepare-resources   # chép typst.exe, gói vietphys, font, thư viện vào resources/ (thư mục này không commit)
npx vite build              # build giao diện vào out/ — Electron nạp out/, nên PHẢI build trước khi chạy/kiểm thử
npm start                   # mở app (electron .)
npx tsc --noEmit            # kiểm kiểu — luôn chạy trước khi build
npm run dist                # prepare + tsc + vite build + electron-builder → release/Vietphys-Studio-0.2.0-{cai-dat,portable}.exe
```

- Typst 0.15.1 đi kèm (`resources/typst/typst.exe`); gói `@local/vietphys:0.1.0`, `@preview/cetz`, `@preview/fontawesome:0.6.2` trong `resources/packages`; font trong `resources/fonts`.
- Bảng vẽ dùng mã nguồn **DrawCetz** đóng gói sẵn trong `vietphys-studio/drawcetz/` (`src/` + 6 bộ hình mẫu `audit/`; xem `drawcetz/README.md`), nạp qua alias `@drawcetz` trong `vite.config.mjs`; `DRAWCETZ_DIR` chỉ để thử một bản DrawCetz khác. Thư viện npm của nó (zustand, mathjs, polygon-clipping, lucide-react) nằm trong `package.json` của app. Sửa bảng vẽ thì sửa thẳng trong `drawcetz/src` (repo DrawCetz riêng `github.com/minhcd1992/DrawCetz` có bộ kiểm thử đầy đủ; chép về bằng `node scripts/dong-bo-drawcetz.mjs`). Quy tắc: `shapePrims` (vẽ canvas) và `transpileToCeTZ` (xuất CeTZ) phải cho cùng hình. Kiểm: `node kiem-thu/e2e/ve-hinh.mjs`, `node kiem-thu/kiem-drawcetz-noi-bo.mjs` (bản dựng không được đọc DrawCetz bên ngoài). Bảng vẽ đã có: khung biến đổi + Shift/Alt, Alt+bấm chọn vật chồng, menu chuột phải, nhóm (`group` trên hình), ghép hình (`compound`, `lib/boolean.ts`), lật/xoay/căn (`lib/transform.ts`), *Mẫu của tôi* (`lib/myObjects.ts`, localStorage), ~145 mẫu trong `lib/physicsCatalog.ts`. Không dùng `window.prompt` (Electron không có) — dùng `lib/askText.ts`.
- `preamble-builder/generator.js` (ở gốc repo, dùng chung với trang web) sinh phần đầu tài liệu từ tùy chọn; app nạp qua `src/gen.ts` (`G`).

## 4. Kiến trúc

**Electron** (`electron/`): `main.cjs` (cửa sổ, IPC, cài đặt), `preload.cjs` (cầu `window.vps`, kiểu trong `src/types.ts`), `typst.cjs` (gọi Typst: preview, export, snippet, fragments, thumb).
IPC: `app:*`, `settings:set`, `file:{open-dialog,save-dialog,read,list,write,recent,show,open-external}`, `edit:do` (cắt/dán), `image:metafiles` (WMF/EMF→PNG qua PowerShell), `dialog:message`, `project:scan`, `typst:{resolve,preview,export,export-project,thumb,fragments,snippet}`, `bank:*`, `library:*`, `recovery:*`.

**Giao diện** React 19 + **TipTap 3 / ProseMirror**. Luồng chính: trình soạn → JSON tài liệu → `documentSource(state, doc)` (`src/export/typst.ts`) → mã Typst → `typst.cjs` → PDF.

| Tệp | Vai trò |
|---|---|
| `src/App.tsx` | Khung app: trạng thái, hành động (`actions`), hộp thoại, menu chuột phải, tải/lưu, đồng bộ preview |
| `src/ui/Ribbon.tsx` | Dải lệnh các thẻ; `Group` tự co (nút nhỏ 3 hàng → nút "tên nhóm ▾") qua context `Fold` |
| `src/ui/Properties.tsx` | Bảng Thuộc tính bên phải (đoạn, bảng, hình, câu hỏi, cột, biểu tượng, chú thích…) |
| `src/editor/extensions.ts` | Danh sách extension/node của TipTap |
| `src/editor/nodes.tsx` | Khối vietphys: câu hỏi, hộp, ví dụ, hình (`figure`), cột, bảng đáp án/lời giải (`vpKeys`, `vpSolutions`), xem trước hình (`useSnippet`) |
| `src/editor/math.ts`, `src/ui/MathEditor.tsx`, `src/math/*` | Công thức (MathLive), chuyển LaTeX↔Typst, OMML cho Word |
| `src/editor/word.tsx` | Kiểu Word: ô đánh dấu, chú thích chân trang, mục lục (`toc` + `TocView`), chia cột văn bản, trang ngang |
| `src/editor/refs.ts`, `src/ui/References.tsx` | Thẻ Tham chiếu: nhãn, `xref`, `cite`, `bibliography`, chú thích bảng |
| `src/editor/tablecmds.ts`, `tableborder.ts`, `tablayout.ts` | Bảng kiểu Word (viền từng ô, kéo đường kẻ), tab |
| `src/editor/faicon.ts`, `src/ui/IconPicker.tsx`, `src/data/fa-icons.json` | Biểu tượng Font Awesome trong dòng |
| `src/editor/rawtypst.ts` | Mã Typst trong dòng (`inlineTypst`) giữ nguyên từ tệp .typ |
| `src/editor/caret.ts` | Class `has-caret` cho khối đang soạn (thanh công cụ chỉ hiện khi bấm vào khối) |
| `src/editor/keys.ts` | Phím tắt kiểu Word + bảng `SHORTCUTS` (F1) |
| `src/export/typst.ts` | Sinh mã Typst (`Writer`, `documentSource`) |
| `src/export/docx.ts` | Xuất Word (thư viện `docx`) |
| `src/importers/typ.ts` | Nhập .typ (vietphys → khối soạn được; .typ độc lập → giữ nguyên trình bày) |
| `src/importers/docx-doc.ts` | Mở Word giữ nguyên trình bày; `docx.ts`: mở Word kiểu tách câu hỏi |
| `src/real/*` | Chế độ **Trang thật**: cắt PDF theo marker `#metadata(i) <vps>` của từng khối, khối đang soạn hiện dạng HTML |
| `src/ui/PageBands.tsx` | Đầu/chân trang hiện mờ trong khung soạn (chế độ Song song) |
| `src/ui/TypstCatalog.tsx` | Bảng "Lệnh Typst" (≈50 lệnh có biểu mẫu) |
| `src/store.ts` | Kho tệp của tài liệu (ảnh… tên = mã băm; `tree/<đường dẫn>` = tệp giữ đường dẫn gốc) |
| `src/templates.ts` | Nội dung các mẫu dựng sẵn (Đề kiểm tra, Đề cương…) |
| `src/style.css` | Toàn bộ CSS |

**Trạng thái tài liệu** (`state`, kiểu `GenState` của generator.js) lưu trong `.vps` cùng `doc` và `assets`. Khóa riêng của app: `rawPreamble`/`rawSnippet` (tài liệu nhập từ .typ độc lập — thay mẫu vietphys), `eqNumbering`, `watermark`. Các cờ `start.outline`, `end.keys`, `end.solutions` được App tự **chuyển thành khối thật** (`toc{book}`, `vpKeys`, `vpSolutions`) rồi tắt cờ — đừng để phần in sinh ngầm không thấy trong khung soạn.

## 5. Tính năng đã có (tóm tắt)

Soạn kiểu Word (ribbon, thước, Thuộc tính, menu chuột phải, phím tắt Word); câu hỏi TN/ĐS/TLN/tự luận, bản HS/GV, trộn đề, ma trận, kho học liệu; hình vẽ (bảng vẽ DrawCetz, hình mẫu, ảnh), công thức; bảng kiểu Word đầy đủ; mở Word giữ trình bày (kể cả WMF/MathType → ảnh); nhập .typ (vietphys và độc lập); thẻ Tham chiếu (mục lục, danh mục, chú thích, tham chiếu chéo, trích dẫn + .bib, kiểu APA/IEEE…); Lệnh Typst; biểu tượng Font Awesome; gõ công thức nhanh (`$` vào/ra, `$$` riêng dòng, bôi đen + Ctrl+M, thẻ Gần đây/Của tôi); ribbon tự co; đầu/chân trang trong khung soạn; bảng đáp án/mục lục là khối thật; thanh công cụ khối chỉ hiện khi bấm (tùy chọn "Hiện khi rê chuột" ở thẻ Xem).

## 6. Kiểm thử

Kịch bản Playwright điều khiển app thật: `kiem-thu/e2e/` (ảnh, PDF, userdata thử ghi vào `kiem-thu/e2e/out/`, không commit).
Cần `playwright-core`: `npm i -D playwright-core` (chưa có trong package.json — hỏi người dùng trước khi thêm), hoặc trỏ biến `PLAYWRIGHT_DIR` tới thư mục đã cài sẵn. Cần Python có `pymupdf` để so PDF.

```bash
npx vite build && node kiem-thu/e2e/phim-tat.mjs        # bản phát triển
VPS_REL=1 node kiem-thu/e2e/phim-tat.mjs                 # bản đã đóng gói (release/win-unpacked)
python kiem-thu/e2e/so-pdf.py truoc.pdf sau.pdf          # so PDF từng trang theo điểm ảnh
```

| Kịch bản | Kiểm gì | Kết quả đúng |
|---|---|---|
| `phim-tat.mjs` | 25 phím tắt kiểu Word | 25 dòng `ĐẠT`, 0 lỗi console |
| `mau-day-du.mjs` | Mở `kiem-thu/mau-day-du.vps`, xuất PDF GV/HS, Word, .typ | 10 trang mỗi bản, 0 lỗi; **so điểm ảnh** `out/mau-{gv,hs}.pdf` với bản trước khi sửa (chép thành `*-truoc.pdf` trước khi bắt đầu) |
| `mau-dung-san.mjs <hậu tố>` | Tạo tài liệu từ 6 mẫu dựng sẵn, xuất GV/HS → `out/mx-<i>-<gv|hs>-<hậu tố>.pdf` | Chạy `truoc` trước khi sửa, `sau` sau khi sửa → so từng cặp: không trang nào khác |
| `nhap-typ-hang-loat.mjs [lọc]` | Nhập mọi .typ có câu hỏi trong `../du-an` | 75 tệp `OK` (số câu khớp). Một phiên app dễ hết bộ nhớ: chạy theo đoạn `FROM=0 TO=30`… |
| `so-typ-doc-lap.sh <tệp> <tên>` | Tệp .typ không dùng vietphys: dựng gốc, nhập vào app, xuất, so | `khác điểm ảnh: không` (đã đạt: `../Chuyên đề Cơ học Hệ dây.typ`, `../du-an/bt-xstk/bt-xstk.typ`, các tệp trong `../du-an/bai-bao-socrates-ai/`) |
| `mo-word.mjs <docx> <tên> [pdf gốc]` | Mở Word giữ trình bày, xuất PDF, ghép cạnh bản Word | `../du-an/bai-bao-socrates-ai/HD16_Template_DCNC.docx` ra **4 trang** |
| `cong-thuc.mjs [split|real]`, `cong-thuc-toc-do.mjs` | Gõ công thức nhanh ở nhiều tốc độ (80→25 ms/phím) | Mọi dòng đúng công thức, không phím rơi ra ngoài |
| `tham-chieu.mjs`, `lenh-typst.mjs` | Tham chiếu chéo/trích dẫn/xuất; bảng Lệnh Typst | `lỗi dựng: không`, PDF/Word có đủ |
| `chia-cot.mjs`, `re-chuot.mjs`, `ribbon.mjs`, `mau-de-kiem-tra.mjs`, `luu-mo-lai-typ.mjs` | Thuộc tính chia cột; thanh công cụ khi rê/bấm; ribbon tự co + biểu tượng; ảnh mẫu đề; lưu .vps rồi mở lại | Xem lời ghi đầu mỗi tệp |

## 7. Bẫy đã gặp (đọc kỹ)

**TipTap / ProseMirror**
- TipTap 3 `InputRule`: ký tự vừa gõ **đã được chèn vào tài liệu trước khi handler chạy** (`range.to` tính cả nó).
- `getTextContentFromNodes` dùng `renderText` của node: công thức có sẵn bị tính thành chữ `$…$` → quy tắc nhập theo regex dễ thay sai vùng. Đã bỏ quy tắc "gõ `$…$` rồi đổi"; `$` mở ô công thức ngay.
- **Không đổi class/thuộc tính trên phần tử do ProseMirror tự vẽ** (paragraph, qStem…): MutationObserver đọc lại DOM → vẽ lại vô hạn, treo click. Chỉ đổi trên phần tử bên trong `.react-renderer` của node view React (xem `caret.ts`).
- Node view React: `view.nodeDOM(pos)` trả lớp ngoài `.react-renderer`; phần tử của khối là `firstElementChild`.
- Gõ khi một node đang được chọn (NodeSelection) sẽ **thay node đó** bằng chữ.
- Đoạn trống ở giữa bài xuất thành `~` (một dòng trống thật); đoạn trống ở cuối bài thì không. Chèn khối vào cuối bài: đặt **trước** các đoạn trống cuối.
- MathLive cần vài chục ms khởi tạo, `focus()` sớm không ăn; hộp nổi không được `visibility: hidden` khi cần nhận focus. Phím gõ trong lúc chờ được giữ ở `mathPending` (`math.ts`).

**Typst / gói vietphys**
- Typst 0.13+: chữ đứng một mình trong `block`/`pad` không phải đoạn văn → muốn thụt dòng đầu/treo phải dùng `par(...)`.
- Gói đặt sẵn `first-line-indent: 1.5em` → khối mã chữ thường (dòng chấm, đẩy hai bên…) phải bọc `#par(first-line-indent: 0pt)`.
- Khoảng trước/sau đoạn phải cộng `par.leading`, không thì dòng đè nhau. `measure()` cắt khoảng trắng → `measure([#box()#s#box()])`.
- Nhãn của hình phải nằm trong `align`: `#align(center)[#vp-figure(...) <nhan>]`. `#ref` tới tiêu đề không đánh số báo lỗi → dùng `query` + `link`. `ref(form: "page")` cần đánh số trang → dùng `counter(page).at(<nhan>)`.
- `columns()` trong khối cao `auto` không chia cột (chữ dồn hết cột 1).
- Trong mã Typst `2 pi / 3` sai nghĩa; số thập phân trong công thức để trong ngoặc kép; đơn vị có mũ cần `thin`.

**Nhập/xuất**
- `.typ` độc lập được nhận khi KHÔNG có: `@local/vietphys`, `vietphys.typ"`, `vp-…`, `#import "x.typ"` cục bộ, `#include`. Tệp chính của sách nạp vietphys qua `cau-hinh.typ` — đừng nhận nhầm.
- Word export: tham chiếu chéo ghi chữ chụp sẵn ("Bảng 1"), trích dẫn thành `[n]`, danh mục hình/bảng là danh sách tĩnh, biểu tượng cần font Font Awesome 7 trên máy mở tệp.
- Mở Word: không ép bề rộng tối thiểu cho cột lưới (có cột 0,05 cm); theme font có script "Viet" thì dùng nó.

**Môi trường (Windows)**
- Shell bash trên máy này có thể **nuốt dấu `\`** trong heredoc → sửa mã có regex/chuỗi thoát bằng công cụ ghi file, không qua heredoc.
- `page.click` vào phần tử không tồn tại chờ 30 s dù có `.catch` — kiểm `count()` trước.
- Đổi tệp `electron/*.cjs` có hiệu lực ngay (không qua vite); đổi `src/` phải `npx vite build`.

## 8. Việc còn mở / gợi ý tiếp

- Tài liệu nhập từ .typ độc lập: nội dung bên trong khung tự định nghĩa (`#example-box(...)[…]`) đang sửa dưới dạng mã Typst — chưa gõ trực tiếp như văn bản được (người dùng có thể sẽ hỏi).
- Đầu/chân trang trong khung soạn chỉ là ảnh cắt từ trang 1 (hoặc 2) của PDF; sửa qua Tùy chọn (nhấp đúp).
- Word: tham chiếu chéo dạng số trang chưa có; danh mục hình/bảng chưa dùng trường SEQ.
- Chưa có: lịch sử phiên bản có tên, OCR, trợ lý AI trong app.
- Ribbon tự co đo bằng `scrollWidth`; nếu thêm nhóm mới, kiểm lại `ribbon.mjs` ở 1700/1366/1100 px.
