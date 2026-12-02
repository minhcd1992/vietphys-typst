// Khung kiểm thử tự động Vietphys Studio bằng Playwright (_electron).
// Chạy bản đang phát triển (sau `npx vite build`): node kiem-thu/e2e/<kịch bản>.mjs
// Chạy bản đã đóng gói (sau `npm run dist`):       VPS_REL=1 node kiem-thu/e2e/<kịch bản>.mjs
// Cần playwright-core: npm i -D playwright-core (trong thư mục vietphys-studio).
import { createRequire } from 'node:module';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url)).replace(/\\/g, '/');
export const STUDIO = path.resolve(here, '../..').replace(/\\/g, '/');      // .../vietphys-studio
export const ROOT = path.resolve(STUDIO, '..').replace(/\\/g, '/');          // .../vietphys-typst
export const S = here + '/out/';                                              // ảnh chụp, PDF, userdata thử (không commit)
fs.mkdirSync(S, { recursive: true });
// playwright-core: trong node_modules của vietphys-studio, hoặc thư mục chỉ định bằng biến PLAYWRIGHT_DIR.
const require = createRequire(process.env.PLAYWRIGHT_DIR ? process.env.PLAYWRIGHT_DIR.replace(/\/?$/, '/') : STUDIO + '/package.json');
const { _electron } = require('playwright-core');

export const errors = [];
// name: thư mục userdata riêng cho từng kịch bản (chạy song song được).
export async function launch(settings = {}, name = 'userdata') {
  const ud = S + name;
  fs.rmSync(ud, { recursive: true, force: true });
  fs.mkdirSync(ud, { recursive: true });
  fs.writeFileSync(ud + '/settings.json', JSON.stringify({ recent: [], libraryDir: ROOT, viewMode: 'real', ...settings }));
  const rel = process.env.VPS_REL === '1';
  const app = await _electron.launch(rel
    ? { executablePath: STUDIO + '/release/win-unpacked/Vietphys Studio.exe', args: [], env: { ...process.env, VPS_TEST: '1', VPS_USER_DATA: ud } }
    : { executablePath: STUDIO + '/node_modules/electron/dist/electron.exe', args: [STUDIO], env: { ...process.env, VPS_TEST: '1', VPS_USER_DATA: ud } });
  const page = await app.firstWindow();
  await page.setViewportSize({ width: 1500, height: 900 }).catch(() => {});
  page.on('console', (m) => { if (m.type() === 'error') { errors.push(m.text().slice(0, 400)); console.log('[console]', m.text().slice(0, 400)); } });
  page.on('pageerror', (e) => { errors.push(e.message); console.log('[pageerror]', e.message, (e.stack || '').split('\n').slice(0, 4).join(' | ')); });
  await page.waitForSelector('.backstage', { timeout: 30000 });
  return { app, page, shot: (n) => page.screenshot({ path: S + n + '.png' }) };
}
// Giả lập hộp thoại mở/lưu tệp của Electron: trả về đường dẫn x.
export const mockFile = (app, f) => app.evaluate(({ dialog }, x) => {
  dialog.showSaveDialog = async () => ({ canceled: false, filePath: x });
  dialog.showOpenDialog = async () => ({ canceled: false, filePaths: [x] });
  dialog.showMessageBox = async () => ({ response: 1 });
}, f);
export const quit = async (app) => { await app.evaluate(({ app }) => app.exit(0)).catch(() => {}); };
