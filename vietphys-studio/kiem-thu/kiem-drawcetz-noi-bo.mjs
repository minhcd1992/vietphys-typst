// Kiểm: bản dựng app chỉ dùng mã bảng vẽ trong vietphys-studio/drawcetz, không đọc tệp nào từ DrawCetz bên ngoài.
// Chạy: node kiem-thu/kiem-drawcetz-noi-bo.mjs (từ thư mục vietphys-studio)
import path from 'node:path';
import { build } from 'vite';

const seen = new Set();
await build({
  configFile: 'vite.config.mjs', logLevel: 'warn',
  build: { outDir: 'out' },
  plugins: [{ name: 'ghi-tep', load(id) { seen.add(id.split('?')[0].replace(/\\/g, '/')); return null; } }],
});
const inside = path.resolve('drawcetz').replace(/\\/g, '/').toLowerCase();
const all = [...seen];
const ngoai = all.filter((id) => /drawcetz/i.test(id) && !id.toLowerCase().startsWith(inside));
const trong = all.filter((id) => id.toLowerCase().startsWith(inside));
console.log('tệp bảng vẽ lấy từ vietphys-studio/drawcetz:', trong.length);
console.log('tệp lấy từ DrawCetz bên ngoài:', ngoai.length, ngoai.slice(0, 5).join(' | '));
for (const lib of ['polygon-clipping', 'zustand', 'mathjs']) {
  const f = all.find((id) => id.includes('/node_modules/' + lib + '/'));
  console.log(lib.padEnd(17), f ? (f.toLowerCase().startsWith(path.resolve('node_modules').replace(/\\/g, '/').toLowerCase()) ? 'node_modules của app' : 'NGOÀI: ' + f) : 'không dùng');
}
process.exit(ngoai.length ? 1 : 0);
