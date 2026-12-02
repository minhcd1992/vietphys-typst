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
cd vietphys-typst
git checkout studio-2026-12  # nhánh có toàn bộ thay đổi mới nhất của Vietphys Studio

# Bảng vẽ của app dùng mã nguồn DrawCetz — phải nằm đúng ở Documents\DrawCetz
git clone https://github.com/minhcd1992/DrawCetz.git "$HOME\Documents\DrawCetz"
```

(Nếu để DrawCetz ở chỗ khác: đặt biến môi trường `DRAWCETZ_DIR` trỏ tới thư mục đó.)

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

## Làm việc với AI agent (Codex, Claude…)

Mở agent trong thư mục `vietphys-studio` để nó đọc `AGENTS.md` (bản bàn giao: kiến trúc, quy tắc, các lỗi đã gặp, cách kiểm thử). Nên commit trước mỗi đợt nhờ agent sửa, để dễ quay lại khi cần.

## Đồng bộ giữa các máy

- Trước khi rời máy: `git add -A`, `git commit -m "…"`, `git push`.
- Khi ngồi vào máy khác: `git pull` (và `npm install` nếu `package.json` thay đổi, `npm run prepare-resources` nếu gói vietphys trong `components/`, `layout/`, `themes/` thay đổi).
- DrawCetz là repo riêng: nhớ `git pull` cả trong `Documents\DrawCetz`.
