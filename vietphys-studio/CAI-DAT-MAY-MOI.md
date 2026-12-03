# Cài Vietphys Studio trên máy mới (Windows)

Có hai cách, tùy bạn cần **dùng** app hay **phát triển** app.

## Cách 1 — Chỉ dùng app

Chép tệp bộ cài từ máy cũ sang máy mới rồi chạy:

- `vietphys-studio\release\Vietphys-Studio-0.2.0-cai-dat.exe` (cài như phần mềm thường), hoặc
- `vietphys-studio\release\Vietphys-Studio-0.2.0-portable.exe` (không cần cài, chạy thẳng).

Bộ cài không nằm trên GitHub (quá lớn), nên phải chép bằng USB/Google Drive… Không cần cài thêm gì khác.

## Cách 2 — Phát triển app (sửa mã, build bộ cài)

### Bước 1. Cài công cụ

Mở **PowerShell** và chạy:

```powershell
# Scoop: trình cài phần mềm dòng lệnh (bỏ qua nếu đã có)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression

scoop install git nodejs-lts typst python
python -m pip install pymupdf        # chỉ cần nếu chạy kiểm thử tự động
```

Kiểm tra: `typst --version` phải ra **0.15.1** (hoặc mới hơn trong dòng 0.15); `node --version` từ 20 trở lên.

### Bước 2. Cài font

App cần hai bộ font (miễn phí, giấy phép mở):

- **Font Awesome 7 Free** (3 tệp `.otf`: Free-Solid, Free-Regular, Brands-Regular) — tải ở https://fontawesome.com/download (bản *Free for Desktop*).
- **M PLUS Rounded 1c** (Regular, Medium, Bold, ExtraBold, Black) — tải ở https://fonts.google.com/specimen/M+PLUS+Rounded+1c.

Cách nhanh hơn: chép thư mục `vietphys-studio\resources\fonts` từ máy cũ sang. Sau đó chọn tất cả tệp font → chuột phải → **Install for all users** (Cài cho mọi người dùng).

### Bước 3. Lấy mã nguồn

```powershell
cd E:\                      # hoặc ổ/thư mục bạn muốn
git clone https://github.com/minhcd1992/vietphys-typst.git
cd vietphys-typst            # mọi thứ nằm trên nhánh main
```

Đã clone từ trước thì chỉ cần `git checkout main` rồi `git pull`. Dự án chỉ dùng nhánh `main` (nhánh `studio-2026-12` cũ đã gộp vào main và xóa; máy nào còn đứng ở nhánh đó thì `git checkout main`, `git pull`, rồi `git branch -D studio-2026-12`).

**Không cần DrawCetz riêng nữa**: mã bảng vẽ đã đóng gói sẵn trong `vietphys-studio\drawcetz\` (xem `drawcetz\README.md`). Nếu máy này từng đặt biến môi trường `DRAWCETZ_DIR` thì xóa nó đi (`[Environment]::SetEnvironmentVariable('DRAWCETZ_DIR', $null, 'User')`, mở lại PowerShell) để app dùng bản đóng gói.

### Bước 4. Tải gói Typst

Máy mới chưa có các gói `@preview` (cetz, fontawesome…) mà app cần. Biên dịch tệp sau một lần để Typst tự tải về (cần Internet):

```powershell
typst compile vietphys-studio\scripts\tai-goi-typst.typ $env:TEMP\tai-goi.pdf
```

### Bước 5. Cài thư viện và build

```powershell
cd vietphys-studio
npm install
npm run prepare-resources   # chép typst, gói vietphys, font, thư viện hình vào resources/
npm run dist                # build bộ cài → release\Vietphys-Studio-0.2.0-cai-dat.exe
```

Khi `prepare-resources` báo `thiếu gói …` thì quay lại Bước 4. Muốn mở nhanh để thử mà không build bộ cài: `npx vite build` rồi `npm start`.

### Bước 6 (tùy chọn). Kiểm thử tự động

```powershell
npm i -D playwright-core
npx vite build
node kiem-thu\e2e\phim-tat.mjs      # phải ra 25 dòng ĐẠT
```

Danh sách đầy đủ các kịch bản kiểm thử và kết quả đúng: xem mục 6 trong `AGENTS.md`.

## Dành cho AI agent: tự thiết lập dự án từ đầu

Agent (Claude, Codex…) mở ở thư mục gốc repo làm lần lượt, dừng lại báo người dùng nếu bước nào lỗi:

1. Kiểm công cụ: `git --version`, `node --version` (≥ 20), `typst --version` (0.15.x), `python --version`. Thiếu thì cài theo Bước 1 (cần người dùng đồng ý cài phần mềm).
2. `git checkout main; git pull` (chỉ dùng nhánh `main`; còn nhánh cục bộ `studio-2026-12` thì xóa: `git branch -D studio-2026-12`).
3. Font: kiểm `vietphys-studio
esourcesonts` hoặc font đã cài trong Windows có *Font Awesome 7 Free* và *M PLUS Rounded 1c*; thiếu thì nhờ người dùng làm Bước 2 (tải font cần trình duyệt).
4. `typst compile vietphys-studio\scripts	ai-goi-typst.typ $env:TEMP	ai-goi.pdf` (tải gói Typst).
5. `cd vietphys-studio; npm install; npm run prepare-resources`.
6. `node kiem-thu\kiem-drawcetz-noi-bo.mjs` — phải in `tệp lấy từ DrawCetz bên ngoài: 0`.
7. `npm run dist` — phải ra `release\Vietphys-Studio-0.2.0-cai-dat.exe`.
8. (Tùy chọn) `npm i -D playwright-core; npx vite build; node kiem-thu\e2ee-hinh.mjs` — phải in `Mẫu của tôi: 1 mẫu` và `lỗi dựng: không | lỗi console: 0`.

Lỗi hay gặp:

- `Không thấy mã bảng vẽ DrawCetz tại …`: biến `DRAWCETZ_DIR` cũ còn trỏ chỗ khác → xóa biến (xem Bước 3), hoặc thư mục `drawcetz\src` chưa có → `git pull`.
- `Cannot find module 'zustand' / 'polygon-clipping' / 'mathjs'`: chưa chạy `npm install` trong `vietphys-studio`.
- `thiếu gói …` khi `prepare-resources`: chưa làm bước 4 (cần Internet).

## Làm việc với AI agent (Codex, Claude…)

Mở agent trong thư mục `vietphys-studio` để nó đọc `AGENTS.md` (bản bàn giao: kiến trúc, quy tắc, các lỗi đã gặp, cách kiểm thử). Nên commit trước mỗi đợt nhờ agent sửa, để dễ quay lại khi cần.

## Đồng bộ giữa các máy

- Trước khi rời máy: `git add -A`, `git commit -m "…"`, `git push`.
- Khi ngồi vào máy khác: `git pull` (và `npm install` nếu `package.json` thay đổi, `npm run prepare-resources` nếu gói vietphys trong `components/`, `layout/`, `themes/` thay đổi).
- Bảng vẽ (DrawCetz) đi cùng repo này trong `vietphys-studio\drawcetz\` nên `git pull` là đủ. Chỉ khi sửa ở repo DrawCetz riêng mới cần chép về: `node scripts\dong-bo-drawcetz.mjs`.
