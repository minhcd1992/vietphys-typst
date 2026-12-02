// Chuyển đổi công thức LaTeX ↔ Typst. Nút công thức lưu { latex, typst }:
// typst khác null nghĩa là người dùng gõ bằng Typst và mã đó được giữ nguyên.
import { tex2typst, typst2tex } from 'tex2typst';
import idents from './idents.json' with { type: 'json' };

// Kí tự riêng giữ chỗ cho dấu phẩy thập phân trong lúc chuyển đổi.
const DEC = '';

export interface MathAttrs { latex: string; typst: string | null }

const KNOWN = new Set<string>([...idents.sym, ...idents.math, 'dif', 'Dif', 'oo', 'RR', 'NN', 'ZZ', 'QQ', 'CC', 'text', 'box', 'rgb', 'red', 'blue', 'green', 'vp-qty', 'vp-unit']);
// Tên theo thói quen LaTeX, đổi sang tên của Typst.
const ALIAS: Record<string, string> = { varphi: 'phi', vartheta: 'theta.alt', varepsilon: 'epsilon', infty: 'oo', cdot: 'dot.c', leq: '<=', geq: '>=', neq: '!=', Leftrightarrow: '<=>', Rightarrow: '=>', rightarrow: '->', vecto: 'arrow', int: 'integral', overrightarrow: 'arrow' };
const DOUBLE_STRUCK = /^([A-Z])\1$/;

// Đọc {…} cân bằng ngoặc, trả về [nội dung, vị trí sau ngoặc].
function group(s: string, i: number): [string, number] | null {
  while (s[i] === ' ') i++;
  if (s[i] !== '{') return null;
  let depth = 0;
  for (let j = i; j < s.length; j++) {
    if (s[j] === '\\') { j++; continue; }
    if (s[j] === '{') depth++;
    if (s[j] === '}' && --depth === 0) return [s.slice(i + 1, j), j + 1];
  }
  return null;
}

function replaceCommand(s: string, cmd: string, argc: number, fn: (...a: string[]) => string): string {
  const re = new RegExp('\\\\' + cmd + '(?![a-zA-Z])');
  for (let guard = 0; guard < 200; guard++) {
    const m = re.exec(s);
    if (!m) break;
    let i = m.index + m[0].length;
    const args: string[] = [];
    for (let k = 0; k < argc; k++) {
      const g = group(s, i);
      if (!g) break;
      args.push(g[0]); i = g[1];
    }
    while (args.length < argc) args.push('');
    s = s.slice(0, m.index) + fn(...args) + s.slice(i);
  }
  return s;
}

// Bỏ các lệnh riêng của MathLive và chuẩn hóa thói quen gõ LaTeX tiếng Việt.
export function normalizeLatex(src: string): string {
  let s = src.trim();
  s = s.replace(/\\placeholder(\[[^\]]*\])?\{[^}]*\}/g, '\\square ');
  s = s.replace(/([_^])\s*(\\text\{[^{}]*\})/g, '$1{$2}').replace(/([_^])\s*(\\[a-zA-Z]+)(?![a-zA-Z{[])/g, '$1{$2}');
  s = s.replace(/\\differentialD/g, '\\mathrm{d}').replace(/\\imaginaryI/g, 'i').replace(/\\imaginaryJ/g, 'j').replace(/\\exponentialE/g, 'e')
    .replace(/\\(dfrac|tfrac|cfrac)(?![a-zA-Z])/g, '\\frac').replace(/\\[lr]vert(?![a-zA-Z])/g, '|').replace(/\\cdotp/g, '\\cdot')
    .replace(/\\displaylines/g, '').replace(/\\(displaystyle|textstyle|limits|nolimits)(?![a-zA-Z])/g, '')
    .replace(/\\vv(?![a-zA-Z])/g, '\\overrightarrow').replace(/\\[lr]Vert(?![a-zA-Z])/g, '\\|')
    // Đơn vị kiểu 300\text{ K}: bỏ dấu cách trong \text, đặt khoảng mảnh chuẩn giữa số và đơn vị.
    .replace(/(\d)\s*(?:\\[,;:!]|~|\\ )?\s*\\(?:text|mathrm)\{\s+/g, '$1\\,\\text{').replace(/\\text\{\s+/g, '\\text{')
    .replace(/\\textdegree/g, '\\degree ').replace(/\^\s*(\{\s*\\circ\s*\}|\\circ(?![a-zA-Z]))/g, '\\degree ').replace(/°/g, '\\degree ');
  return s;
}

export function latexToTypst(src: string): string {
  let s = normalizeLatex(src);
  if (!s) return '';
  s = s.replace(/(\d)\{,\}(?=\d)/g, '$1' + DEC).replace(/(\d),(?=\d)/g, '$1' + DEC);
  s = replaceCommand(s, 'mathrm', 1, (a) => (/^[A-Za-zΩμµ°/.·\s]{2,}$/.test(a.trim()) ? `\\text{${a.trim()}}` : `\\mathup{${a}}`)).replace(/\\mathup/g, '\\mathrm');
  s = s.replace(/\\degree\s*\\text\{([A-Z])\}/g, '\\degree \\mathrm{$1}');
  s = replaceCommand(s, 'boxed', 1, (a) => `\\BOXOPEN ${a} \\BOXCLOSE `);
  s = replaceCommand(s, 'xrightarrow', 1, (a) => `\\overset{${a}}{\\longrightarrow}`);
  let out: string;
  try { out = tex2typst(s, { customTexMacros: {}, nonStrict: true }); } catch { return '"' + src.replace(/["\\]/g, '') + '"'; }
  out = out.replace(new RegExp('\\s*' + DEC + '\\s*', 'g'), '\\,');
  out = out.replace(/BOXOPEN/g, '#box(stroke: 0.6pt, inset: 4pt, baseline: 4pt)[$').replace(/\s*BOXCLOSE/g, '$]');
  out = out.replace('[$ ', '[$').trim().replace(/(^|[\s(,])([_^])/g, '$1""$2');
  return sanitizeTypst(out);
}

// Mã Typst toán hợp lệ hơn: từ lạ được tách chữ (ma → m a), chữ tiếng Việt đưa vào "…".
export function sanitizeTypst(src: string): string {
  let out = '';
  let i = 0;
  const isLetter = (c: string) => /\p{L}/u.test(c);
  while (i < src.length) {
    const c = src[i];
    if (c === '"') {
      const end = src.indexOf('"', i + 1);
      if (end < 0) { out += '\\"'; i++; continue; }
      out += src.slice(i, end + 1); i = end + 1; continue;
    }
    if (c === '\\') { out += src.slice(i, i + 2); i += 2; continue; }
    if (c === '#') {
      // Biểu thức code: giữ nguyên tới hết chuỗi ngoặc.
      let j = i + 1;
      while (j < src.length && /[\w.-]/.test(src[j])) j++;
      while (j < src.length && (src[j] === '(' || src[j] === '[')) {
        const open = src[j], close = open === '(' ? ')' : ']';
        let d = 0, k = j;
        for (; k < src.length; k++) {
          if (src[k] === '"') { const e = src.indexOf('"', k + 1); if (e > 0) k = e; continue; }
          if (src[k] === open) d++;
          if (src[k] === close && --d === 0) break;
        }
        j = Math.min(k + 1, src.length);
      }
      out += src.slice(i, j); i = j; continue;
    }
    if (isLetter(c)) {
      let j = i;
      while (j < src.length && (isLetter(src[j]) || (j > i && /[\p{M}0-9]/u.test(src[j])))) j++;
      // Phần .biến-thể của kí hiệu (dot.c, arrow.r)
      let k = j;
      while (src[k] === '.' && k + 1 < src.length && /[a-z]/.test(src[k + 1])) { k++; while (k < src.length && /[a-z]/.test(src[k])) k++; }
      const word = src.slice(i, j);
      if (word.length === 1 || /^\s*:(?!=)/.test(src.slice(j))) { out += word; i = j; continue; }
      if (ALIAS[word] && !KNOWN.has(word)) { out += ALIAS[word]; i = j; continue; }
      if (KNOWN.has(word) || DOUBLE_STRUCK.test(word)) { out += src.slice(i, k); i = k; continue; }
      if (/[^\x00-\x7FͰ-Ͽ]/.test(word)) {
        // Gộp các từ tiếng Việt liền nhau thành một chuỗi
        let e = j;
        const m = /^(?: +[\p{L}\p{M}]+)+/u.exec(src.slice(j));
        if (m && !/ [a-z]+[._^(]/.test(m[0]) && m[0].trim().split(/ +/).every((w) => !KNOWN.has(w))) e = j + m[0].length;
        out += '"' + src.slice(i, e) + '"'; i = e; continue;
      }
      const parts = word.match(/\d+|./gu) || [];
      out += (out && /[\p{L}\d]$/u.test(out) ? ' ' : '') + parts.join(' ') + (src[j] && /[\p{L}\d]/u.test(src[j]) ? ' ' : '');
      i = j; continue;
    }
    if (c === '$') { out += '\\$'; i++; continue; }
    out += c; i++;
  }
  return balance(out);
}

// Ngoặc lệch làm hỏng cả tài liệu: thoát ngoặc không khớp.
function balance(s: string): string {
  const open: number[] = [];
  const bad = new Set<number>();
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (c === '\\') { i++; continue; }
    if (c === '"') { const e = s.indexOf('"', i + 1); if (e > 0) i = e; continue; }
    if (c === '(') open.push(i);
    else if (c === ')') { if (open.length) open.pop(); else bad.add(i); }
  }
  open.forEach((i) => bad.add(i));
  if (!bad.size) return s;
  return [...s].length === s.length ? [...s].map((c, i) => (bad.has(i) ? '\\' + c : c)).join('') : s;
}

export function typstToLatex(src: string): string {
  let s = sanitizeTypst(src.trim());
  if (!s) return '';
  const wrap = (name: string, l: string, r: string) => {
    for (let g = 0; g < 50; g++) {
      const m = new RegExp('(^|[^\\w.])' + name + '\\(').exec(s);
      if (!m) break;
      const start = m.index + m[0].length;
      let d = 1, j = start;
      for (; j < s.length && d; j++) { if (s[j] === '(') d++; else if (s[j] === ')') d--; }
      s = s.slice(0, m.index) + m[1] + l + ' ' + s.slice(start, j - 1) + ' ' + r + s.slice(j);
    }
  };
  wrap('abs', 'lr(|', '|)'); wrap('norm', 'lr(‖', '‖)');
  s = s.replace(/display\(/g, '(').replace(/~/g, ' tilde.op ');
  s = s.replace(/#vp-qty\(\s*"?([^",)]+)"?\s*,\s*"([^"]+)"\s*\)/g, (_, v, u) => {
    const [m, e] = String(v).split('e');
    return `${m.replace('.', ',')}${e ? ` times 10^(${e})` : ''} thin "${u}"`;
  }).replace(/#vp-unit\(\s*"([^"]+)"\s*\)/g, '"$1"');
  s = s.replace(/"[^"]*"|(\d+)\\?,(\d+)/g, (m, a, b) => (a ? `"§${a}¤${b}§"` : m));
  try {
    let t = typst2tex(s, { blockMathMode: true });
    t = t.replace(/\\text\{§([^}]*?)§\}/g, (_, n) => n.replace('¤', '{,}'));
    t = t.replace(/\\vec\{([^{}]*[A-Za-z][^{}]*[A-Za-z][^{}]*)\}/g, '\\overrightarrow{$1}');
    t = t.replace(/([\w})])( ?)\\text\{/g, (m, c, sp) => (sp ? `${c}\\,\\text{` : m));
    return t.replace(/\\mathrm\{\\text\{([^}]*)\}\}/g, '\\mathrm{$1}').replace(/\^\\degree/g, '\\degree').replace(/\|([^|]*) \|/g, '|$1|').replace(/ +/g, ' ').trim();
  } catch { return '\\text{' + src.replace(/[{}\\]/g, '') + '}'; }
}

// Typst bỏ khoảng trắng giữa số và đơn vị khi đơn vị có mũ: thêm khoảng mảnh.
export const mathTypst = (a: MathAttrs): string =>
  (a.typst != null ? sanitizeTypst(a.typst) : latexToTypst(a.latex)).replace(/(\d) ("[^"]+")(?=[\^_])/g, '$1 thin $2');

// Đoán cú pháp khi gõ nhanh $…$: có lệnh \ hoặc {} là LaTeX, còn lại là Typst.
export function parseMathInput(raw: string): MathAttrs {
  const s = raw.trim();
  if (/\\[a-zA-Z]|[_^]\{|(?<!\d)\\[,;]|\\[,;](?!\d)/.test(s)) return { latex: s, typst: null };
  return { latex: typstToLatex(s), typst: s };
}
