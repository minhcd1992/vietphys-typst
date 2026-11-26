// Schema template/tùy chọn: mặc định là bản đóng gói; nếu chọn thư mục thư viện thì nạp generator.js
// và ảnh mẫu ngay từ thư mục đó, nên thêm mẫu mới chỉ cần bấm "Nạp lại".
import bundled from '../../preamble-builder/generator.js';

const G: any = { ...(bundled as any) };
export default G;

let imageBase = './img/';
export const imgUrl = (id: string) => imageBase + id + '.png';

export async function loadGenerator(dir: string): Promise<{ ok: boolean; error?: string }> {
  const reset = () => { Object.assign(G, bundled as any); imageBase = './img/'; };
  if (!dir) { reset(); return { ok: true }; }
  try {
    const base = dir.replace(/\\/g, '/').replace(/\/$/, '') + '/preamble-builder/';
    const code = await window.vps.readFile(base + 'generator.js');
    const url = URL.createObjectURL(new Blob(['const module = { exports: {} };\n' + code + '\nexport default module.exports;\n'], { type: 'text/javascript' }));
    const next = (await import(/* @vite-ignore */ url)).default;
    URL.revokeObjectURL(url);
    for (const k of ['HEADERS', 'FOOTERS', 'HEADINGS', 'PRESETS', 'THEME_PRESETS', 'QSTYLE', 'LABELS', 'generate', 'baseState', 'stateForPreset']) if (!next[k]) throw new Error('thiếu ' + k);
    Object.assign(G, next);
    imageBase = encodeURI('file:///' + base.replace(/^\/+/, '') + 'img/');
    return { ok: true };
  } catch (e) {
    reset();
    return { ok: false, error: 'Không nạp được preamble-builder/generator.js: ' + (e as Error).message };
  }
}
