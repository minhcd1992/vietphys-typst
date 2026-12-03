// (Tùy chọn) Chép bản mới của repo DrawCetz riêng vào vietphys-studio/drawcetz.
// App KHÔNG cần repo DrawCetz để build — chỉ dùng lệnh này khi đã sửa DrawCetz ở repo riêng và muốn đưa vào app.
// Chạy: node scripts/dong-bo-drawcetz.mjs [thư mục DrawCetz]   (mặc định: $DRAWCETZ_DIR hoặc ~/Documents/DrawCetz)
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const app = path.join(path.dirname(fileURLToPath(import.meta.url)), '..');
const src = path.resolve(process.argv[2] || process.env.DRAWCETZ_DIR || path.join(os.homedir(), 'Documents', 'DrawCetz'));
const dst = path.join(app, 'drawcetz');
if (!fs.existsSync(path.join(src, 'src', 'store', 'useStore.ts'))) {
  console.error('Không thấy repo DrawCetz tại', src);
  process.exit(1);
}
// Bộ hình mẫu mà scripts/draw-figures.mjs dựng thành thư viện "Hình mẫu" của app.
const SETS = [
  'vi-du-co-hoc/30-hinh-co-hoc.json',
  'vi-du-nhiet-dien-tu/16-hinh-nhiet-dien-tu.json',
  'duong-suc/10-hinh-duong-suc.json',
  'vi-du-quang-hinh/12-hinh-quang-hinh.json',
  'vi-du-song-hien-dai/16-hinh-song-hien-dai.json',
  'vi-du-mien-theo-bien/4-vi-du-mien-theo-bien.json',
];
fs.rmSync(path.join(dst, 'src'), { recursive: true, force: true });
fs.cpSync(path.join(src, 'src'), path.join(dst, 'src'), { recursive: true });
for (const f of SETS) {
  const from = path.join(src, 'audit', f);
  if (!fs.existsSync(from)) { console.warn('thiếu', f); continue; }
  fs.mkdirSync(path.dirname(path.join(dst, 'audit', f)), { recursive: true });
  fs.copyFileSync(from, path.join(dst, 'audit', f));
}
// Thư viện npm DrawCetz dùng phải có trong package.json của app.
const need = Object.keys(JSON.parse(fs.readFileSync(path.join(src, 'package.json'), 'utf8')).dependencies || {});
const pkg = JSON.parse(fs.readFileSync(path.join(app, 'package.json'), 'utf8'));
const have = { ...pkg.dependencies, ...pkg.devDependencies };
const missing = need.filter((d) => !have[d]);
console.log('Đã chép DrawCetz từ', src);
if (missing.length) console.log('CẦN CÀI THÊM vào app: npm install -D ' + missing.join(' '));
