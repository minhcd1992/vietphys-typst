// Gom hình mẫu của DrawCetz (kéo sửa được trên bảng vẽ) thành thư viện: dữ liệu JSON và ảnh xem trước.
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { pathToFileURL } from 'node:url';
import { rolldown } from 'rolldown';

const SETS = [
  ['vi-du-co-hoc/30-hinh-co-hoc.json', 'Cơ học'],
  ['vi-du-nhiet-dien-tu/16-hinh-nhiet-dien-tu.json', 'Nhiệt – điện – từ'],
  ['duong-suc/10-hinh-duong-suc.json', 'Đường sức'],
  ['vi-du-quang-hinh/12-hinh-quang-hinh.json', 'Quang hình'],
  ['vi-du-song-hien-dai/16-hinh-song-hien-dai.json', 'Sóng – hiện đại'],
  ['vi-du-mien-theo-bien/4-vi-du-mien-theo-bien.json', 'Miền và mặt cong'],
];

export async function drawFigures({ drawDir, outJson, outDir, typst, packages, fonts }) {
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'vps-draw-'));
  const bundle = await rolldown({ input: path.join(drawDir, 'src/lib/transpiler.ts') });
  await bundle.write({ file: path.join(tmp, 'transpiler.mjs'), format: 'esm' });
  const { transpileToCeTZ } = await import(pathToFileURL(path.join(tmp, 'transpiler.mjs')).href);
  const config = { length: 1, gridStep: 0.5 };
  const expr = (code) => '{\n' + code.split('\n').filter((l) => !/^#set page\(/.test(l)).map((l) => l.replace(/^#/, '')).join('\n') + '\n}';
  const items = [];
  for (const [file, group] of SETS) {
    const src = path.join(drawDir, 'audit', file);
    if (!fs.existsSync(src)) { console.warn('thiếu', file); continue; }
    JSON.parse(fs.readFileSync(src, 'utf8')).forEach((s, i) => {
      const shapes = s.shapes.filter((x) => x.kind !== 'image');
      items.push({ id: path.basename(file, '.json').replace(/^\d+-/, '') + '-' + (i + 1), group, name: s.title, kind: 'draw', shapes, config, code: transpileToCeTZ(shapes, config) });
    });
  }
  fs.rmSync(outDir, { recursive: true, force: true });
  fs.mkdirSync(outDir, { recursive: true });
  const ok = [];
  for (const it of items) {
    fs.writeFileSync(path.join(tmp, 'f.typ'), '#set page(width: auto, height: auto, margin: 6pt, fill: white)\n#set text(font: "Times New Roman", size: 12pt)\n#' + expr(it.code));
    try { execFileSync(typst, ['compile', path.join(tmp, 'f.typ'), path.join(outDir, it.id + '.png'), '--ppi', '72', '--package-path', packages, '--font-path', fonts], { stdio: 'pipe' }); ok.push(it); }
    catch (e) { console.warn('bỏ', it.name, String(e.stderr).split('\n')[0]); }
  }
  // Dữ liệu nặng tách riêng từng hình; danh mục chỉ giữ tên.
  fs.writeFileSync(outJson, JSON.stringify(ok));
  fs.rmSync(tmp, { recursive: true, force: true });
  return ok.length;
}
