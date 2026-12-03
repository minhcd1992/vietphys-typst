// Gom tài nguyên chạy app: Typst, gói vietphys và phụ thuộc, font, ảnh mẫu, ảnh thư viện hình, biểu tượng.
// Chạy: node scripts/prepare.mjs
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const app = path.join(here, '..');
const repo = path.join(app, '..');
const res = path.join(app, 'resources');
const pub = path.join(app, 'public');
const win = process.platform === 'win32';

function fresh(dir) { fs.rmSync(dir, { recursive: true, force: true }); fs.mkdirSync(dir, { recursive: true }); return dir; }

// 1. Typst: lấy tệp thật (không lấy shim của scoop).
function findTypst() {
  const fromEnv = process.env.TYPST_BINARY;
  if (fromEnv) return fromEnv;
  const scoop = path.join(os.homedir(), 'scoop/apps/typst/current/typst.exe');
  if (fs.existsSync(scoop)) return scoop;
  return execFileSync(win ? 'where' : 'which', ['typst'], { encoding: 'utf8' }).split(/\r?\n/)[0].trim();
}
const typstSource = findTypst();
const typst = path.join(fresh(path.join(res, 'typst')), win ? 'typst.exe' : 'typst');
fs.copyFileSync(typstSource, typst);
for (const f of ['LICENSE', 'NOTICE']) if (fs.existsSync(path.join(path.dirname(typstSource), f))) fs.copyFileSync(path.join(path.dirname(typstSource), f), path.join(res, 'typst', f));
console.log('typst   ', execFileSync(typst, ['--version'], { encoding: 'utf8' }).trim());

// 2. Gói vietphys của repo và các gói @preview nó cần.
const packages = fresh(path.join(res, 'packages'));
const manifest = fs.readFileSync(path.join(repo, 'typst.toml'), 'utf8');
const version = /version = "([^"]+)"/.exec(manifest)[1];
const lib = path.join(packages, 'local', 'vietphys', version);
for (const item of ['typst.toml', 'vietphys.typ', 'components', 'layout', 'themes', 'LICENSE']) {
  fs.cpSync(path.join(repo, item), path.join(lib, item), { recursive: true });
}
const cache = [path.join(process.env.LOCALAPPDATA || '', 'typst/packages/preview'), path.join(os.homedir(), '.cache/typst/packages/preview'), path.join(os.homedir(), 'Library/Caches/typst/packages/preview')].find((d) => fs.existsSync(d));
const need = new Set(['cetz:0.3.3', 'cetz:0.5.1']); // 0.3.3: hình trong các tài liệu cũ; 0.5.1: bảng vẽ DrawCetz
const scan = (dir) => {
  for (const f of fs.readdirSync(dir, { recursive: true })) {
    if (!String(f).endsWith('.typ')) continue;
    for (const m of fs.readFileSync(path.join(dir, String(f)), 'utf8').matchAll(/@preview\/([\w-]+):([\d.]+)/g)) need.add(m[1] + ':' + m[2]);
  }
};
scan(lib);
for (const item of need) { // Set duyệt cả phần tử thêm trong lúc lặp: lấy được phụ thuộc bắc cầu
  const [name, ver] = item.split(':');
  const from = path.join(cache || '', name, ver);
  if (!fs.existsSync(from)) { console.warn('thiếu gói', item, '- biên dịch thử một tài liệu để Typst tải về'); continue; }
  fs.cpSync(from, path.join(packages, 'preview', name, ver), { recursive: true });
  scan(fs.existsSync(path.join(from, 'src')) ? path.join(from, 'src') : from);
}
console.log('packages', [...need].join(', '), '| vietphys', version);

// 3. Font mở (OFL) mà giao diện vietphys dùng.
const fonts = fresh(path.join(res, 'fonts'));
const fontDirs = ['C:/Windows/Fonts', path.join(process.env.LOCALAPPDATA || '', 'Microsoft/Windows/Fonts')].filter((d) => fs.existsSync(d));
for (const d of fontDirs) for (const f of fs.readdirSync(d)) {
  if (/^Font Awesome 7.*\.otf$|^MPLUSRounded1c-(Regular|Medium|Bold|ExtraBold|Black)\.ttf$/i.test(f)) fs.copyFileSync(path.join(d, f), path.join(fonts, f));
}
const ofl = path.join(repo, 'dist/reference-fonts/OFL.txt');
if (fs.existsSync(ofl)) fs.copyFileSync(ofl, path.join(fonts, 'OFL.txt'));
console.log('fonts   ', fs.readdirSync(fonts).length, 'tệp');

// 4. Ảnh xem trước của trình tạo preamble; font toán của MathLive.
fs.mkdirSync(pub, { recursive: true });
fs.cpSync(path.join(repo, 'preamble-builder/img'), fresh(path.join(pub, 'img')), { recursive: true });
fs.cpSync(path.join(app, 'node_modules/mathlive/fonts'), fresh(path.join(pub, 'mathlive-fonts')), { recursive: true });

// Mẫu và hình dùng lại do app lưu vào repo.
fresh(path.join(res, 'library'));
if (fs.existsSync(path.join(app, 'library'))) fs.cpSync(path.join(app, 'library'), path.join(res, 'library'), { recursive: true });

// 5. Ảnh thư viện hình.
const { FIGURES } = await import('../src/figures.ts');
const tmp = fresh(path.join(os.tmpdir(), 'vps-figures-' + process.pid));
const body = FIGURES.map((f) => `#page[#vp-canvas({\n  import vp-draw.draw: *\n  import vp-draw: *\n${f.code}\n})]`).join('\n');
fs.writeFileSync(path.join(tmp, 'main.typ'), `#import "@local/vietphys:${version}": *\n#set page(width: auto, height: auto, margin: 6pt, fill: white)\n#set text(font: "Times New Roman", size: 12pt)\n${body}`);
fresh(path.join(pub, 'figs'));
execFileSync(typst, ['compile', path.join(tmp, 'main.typ'), path.join(tmp, '{p}.svg'), '--package-path', packages, '--font-path', fonts], { stdio: 'inherit' });
FIGURES.forEach((f, i) => fs.copyFileSync(path.join(tmp, `${i + 1}.svg`), path.join(pub, 'figs', f.id + '.svg')));
console.log('figures ', FIGURES.length);

// Hình mẫu của DrawCetz (bản đóng gói sẵn trong vietphys-studio/drawcetz; DRAWCETZ_DIR để dùng bản khác).
const { drawFigures } = await import('./draw-figures.mjs');
const drawDir = process.env.DRAWCETZ_DIR || path.join(app, 'drawcetz');
console.log('drawcetz', await drawFigures({ drawDir, outJson: path.join(app, 'src/drawfigs.generated.json'), outDir: path.join(pub, 'drawfigs'), typst, packages, fonts }), 'hình');

// Ảnh mẫu do app tự có (không thuộc preamble-builder).
for (const f of ['on-tap-chuong.png']) if (fs.existsSync(path.join(app, 'assets', f))) fs.copyFileSync(path.join(app, 'assets', f), path.join(pub, f));

// 6. Biểu tượng app.
const mark = (bg) => `#set page(width: 256pt, height: 256pt, margin: 0pt, fill: none)
${bg ? '#place(center + horizon, rect(width: 248pt, height: 248pt, radius: 56pt, fill: gradient.linear(rgb("#2F5DB8"), rgb("#152B5C"), angle: 60deg)))' : ''}
#for a in (30deg, -30deg) { place(center + horizon, rotate(a, ellipse(width: 214pt, height: 76pt, stroke: 7pt + rgb("#E0B36A")))) }
#place(center + horizon, dy: 4pt, text(font: "Rounded Mplus 1c", weight: "black", size: 150pt, fill: white, stroke: 0pt)[V])
#place(center + horizon, dx: 92pt, dy: -54pt, circle(radius: 11pt, fill: rgb("#E0B36A")))`;
fs.mkdirSync(path.join(app, 'assets'), { recursive: true });
fs.writeFileSync(path.join(tmp, 'icon.typ'), mark(true));
execFileSync(typst, ['compile', path.join(tmp, 'icon.typ'), path.join(app, 'assets/icon.png'), '--ppi', '144', '--font-path', fonts]);
fs.writeFileSync(path.join(tmp, 'logo.typ'), mark(false));
execFileSync(typst, ['compile', path.join(tmp, 'logo.typ'), path.join(pub, 'logo.svg'), '--font-path', fonts]);
fs.rmSync(tmp, { recursive: true, force: true });
