# drawcetz/ — mã bảng vẽ đóng gói sẵn trong app

Đây là bản sao mã nguồn **DrawCetz** (trình vẽ hình xuất CeTZ, repo gốc `github.com/minhcd1992/DrawCetz`) mà bảng vẽ của Vietphys Studio dùng. Nhờ nằm sẵn ở đây, clone repo vietphys-typst về là build được ngay — **không cần** clone DrawCetz hay đặt đường dẫn nào.

- `src/` — mã React/TypeScript của DrawCetz (cửa sổ `draw.html` của app nạp qua alias `@drawcetz`, xem `vite.config.mjs`).
- `audit/…/*.json` — 6 bộ hình mẫu; `npm run prepare-resources` dựng chúng thành thư viện *Hình mẫu* (`scripts/draw-figures.mjs`).
- Thư viện npm của DrawCetz (zustand, mathjs, polygon-clipping, lucide-react, react) nằm trong `package.json` của app.

Sửa bảng vẽ: sửa thẳng trong `drawcetz/src`. Quy tắc: `shapePrims` (vẽ trên canvas, `lib/geometry.ts`) và `transpileToCeTZ` (xuất CeTZ, `lib/transpiler.ts`) phải cho ra cùng một hình. Kiểm bằng `node kiem-thu/e2e/ve-hinh.mjs` (và `node kiem-thu/kiem-drawcetz-noi-bo.mjs`).

Khi sửa ở repo DrawCetz riêng (có bộ kiểm thử đầy đủ `npm run test:tools`, `test:tools:browser`) thì chép về đây bằng `node scripts/dong-bo-drawcetz.mjs`. Bản hiện tại lấy từ DrawCetz commit `5657386`.
