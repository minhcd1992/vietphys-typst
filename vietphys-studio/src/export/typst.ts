// Sinh mã Typst theo cấu trúc vietphys từ tài liệu trong trình soạn thảo.
import G from '../gen.ts';
import { faTypst } from '../editor/faicon.ts';
import { mathTypst, sanitizeTypst } from '../math/convert.ts';
import type { PMNode, GenState, Figure } from '../types.ts';

const q = (s: string) => '"' + String(s).replace(/\\/g, '\\\\').replace(/"/g, '\\"').replace(/\n/g, ' ') + '"';

// Kết thúc lời gọi hàm trong văn bản; đổi thành ";" khi kí tự sau có thể bị hiểu là đối số.
const END = '';
const settle = (s: string) => s.replace(/(?=[([.;])/g, ';').replace(//g, '');

// Chú thích là chữ thường, riêng phần $…$ được giữ làm công thức.
export const captionMarkup = (t: string) => t.split(/(\$[^$]+\$)/).map((x) => (x.length > 2 && x[0] === '$' && x.endsWith('$') ? '$' + sanitizeTypst(x.slice(1, -1)) + '$' : escapeText(x))).join('');

export function escapeText(text: string): string {
  return text
    .replace(/[\\#$*_`<>@~[\]]/g, '\\$&')
    .replace(/\/(?=[/*])/g, '\\/')
    .replace(/\.{3,}/g, (m) => m.replace(/\./g, '\\.'))
    .replace(/-{2,}/g, (m) => m.replace(/-/g, '\\-'))
    .replace(/ /g, '~')
    .replace(/ {2,}/g, (m) => ' ' + '~'.repeat(m.length - 1));
}
// Kí tự đầu dòng có nghĩa đặc biệt trong Typst: = - + / 1.
const guardLineStart = (s: string) => s.replace(/^(\s*)([=+\-/])/, '$1\\$2').replace(/^(\s*\d+)\./, '$1\\.');

// Màu dán từ Word/web có thể là tên (red), rgb() hay rgba(): đưa hết về #RRGGBB.
let colorCtx: CanvasRenderingContext2D | null = null;
export function hexColor(c: string): string {
  if (/^#[0-9a-f]{6}$/i.test(c)) return c.toUpperCase();
  const m = /^rgba?\((\d+)[,\s]+(\d+)[,\s]+(\d+)/.exec(c);
  if (m) return '#' + [m[1], m[2], m[3]].map((x) => Number(x).toString(16).padStart(2, '0')).join('').toUpperCase();
  colorCtx = colorCtx || document.createElement('canvas').getContext('2d');
  colorCtx!.fillStyle = '#333333';
  colorCtx!.fillStyle = c;
  return String(colorCtx!.fillStyle).slice(0, 7).toUpperCase();
}
const color = (c: string) => `rgb(${q(hexColor(c))})`;
const pt = (size: string) => {
  const m = /^([\d.]+)(pt|px)?$/.exec(size);
  return m ? (m[2] === 'px' ? Number(m[1]) * 0.75 : Number(m[1])) + 'pt' : '12pt';
};

// Mã CeTZ của bảng vẽ là một tệp Typst riêng; đổi thành biểu thức { … } để hàm và cỡ chữ của hình không lọt ra tài liệu.
export function drawExpr(code: string, scale = 1): string {
  const body = code.split('\n').filter((l) => !/^#set page\(/.test(l)).map((l) => l.replace(/^#/, '')).join('\n').replace(/\n{2,}/g, '\n').trim();
  return scale && scale !== 1 ? `scale(${Math.round(scale * 100)}%, reflow: true, {\n${body}\n})` : `{\n${body}\n}`;
}
// Hình trong cột hẹp được thu vừa cột.
const fitted = (expr: string) => `layout(size => {\n  let fig = ${expr}\n  let w = measure(fig).width\n  if w > size.width { scale(size.width / w * 100%, reflow: true, fig) } else { fig }\n})`;

// Khung nhấn và ví dụ có lời giải: mẫu của tài liệu ôn tập (thanh màu bên trái, tiêu đề in đậm cùng dòng).
export const CALLOUTS: Record<string, { label: string; title: string; color: string }> = {
  require: { label: 'Yêu cầu cần đạt', title: 'Yêu cầu cần đạt.', color: '#1F7A4D' },
  remember: { label: 'Ghi nhớ (khung)', title: 'Ghi nhớ.', color: 'theme' },
  mistake: { label: 'Lỗi thường gặp', title: 'Lỗi thường gặp.', color: '#CF373D' },
  callout: { label: 'Khung nhấn', title: 'Chú ý.', color: '#C2410C' },
  tip: { label: 'Mẹo', title: 'MẸO', color: '#047857' },
  trap: { label: 'Bẫy thường gặp', title: 'BẪY THƯỜNG GẶP', color: '#B91C1C' },
  insight: { label: 'Hiểu bản chất', title: 'HIỂU BẢN CHẤT', color: '#1D4ED8' },
  proof: { label: 'Chứng minh chi tiết', title: 'CHỨNG MINH CHI TIẾT', color: '#6D28D9' },
  activity: { label: 'Hoạt động', title: 'Hoạt động.', color: '#1D4ED8' },
  experiment: { label: 'Thí nghiệm, thực hành', title: 'Thí nghiệm.', color: '#0F766E' },
  hint: { label: 'Gợi ý', title: 'Gợi ý.', color: '#B45309' },
  teacher: { label: 'Ghi chú giáo viên', title: 'Ghi chú cho giáo viên.', color: '#7C3AED' },
};
const calloutColor = (a: any) => { const c = a.color || CALLOUTS[a.kind]?.color || 'theme'; return c === 'theme' ? 'auto' : color(c); };

// Nhãn Typst chỉ gồm chữ, số, - _ . : (nhãn do app tạo đã ở dạng này; nhãn lạ thì thay kí tự sai bằng -).
const lbl = (x: string) => '<' + String(x).replace(/[^A-Za-z0-9_.:-]/g, '-') + '>';

export interface TypstOptions { assetPath?: (id: string) => string; markers?: boolean; skip?: Map<number, string> }

class Writer {
  constructor(private opts: TypstOptions) {}

  inline(nodes: PMNode[] = []): string {
    let out = '';
    for (const n of nodes) {
      if (n.type === 'text') out += this.marked(escapeText(n.text || ''), n.marks || []);
      else if (n.type === 'mathInline') { const m = mathTypst(n.attrs as any); if (m) out += '$' + m + '$'; }
      else if (n.type === 'hardBreak') out += ' \\ ';
      else if (n.type === 'checkbox') out += `#vp-checkbox(${n.attrs?.checked ? 'checked: true' : ''})${END}`;
      else if (n.type === 'inlineTypst') out += String(n.attrs?.code || '');
      else if (n.type === 'faIcon') out += faTypst(n.attrs as any) + END;
      else if (n.type === 'footnote') out += `#footnote[${escapeText(n.attrs?.text || '')}]${END}`;
      else if (n.type === 'tab') out += `#h(1.27cm)${END}`;
      // Tham chiếu chéo: Typst tự ghi "Hình 2", "Mục 1.3"…; dạng "trang" lấy số trang nơi đặt nhãn.
      else if (n.type === 'xref' && n.attrs?.target) {
        const t = lbl(n.attrs.target);
        // Tiêu đề không đánh số thì #ref báo lỗi: khi đó ghi tên mục (có liên kết).
        out += n.attrs.form === 'page' ? `#context counter(page).at(${t}).first()${END}`
          : n.attrs.kind === 'equation' ? `#context link(${t}, numbering("(1)", ..counter(math.equation).at(${t})))${END}`
          : n.attrs.kind === 'heading' ?`#context { let h = query(${t}).first(); if h.numbering == none { link(${t}, h.body) } else { ref(${t}) } }${END}`
          : `#ref(${t})${END}`;
      }
      else if (n.type === 'cite' && (n.attrs?.keys || []).length) {
        const ks: string[] = n.attrs!.keys;
        out += ks.map((k, i) => `#cite(${lbl(k)}${i === ks.length - 1 && n.attrs!.supplement ? `, supplement: [${escapeText(n.attrs!.supplement)}]` : ''})`).join('') + END;
      }
      // Ảnh trong dòng (công thức MathType…): đúng cỡ, hạ xuống dưới đường chân chữ như trong Word.
      else if (n.type === 'inlineImage' && n.attrs?.asset) out += `#box(baseline: ${Number(n.attrs.baseline) || 0}pt, image(${this.asset(n.attrs.asset)}, width: ${Number(n.attrs.width) || 20}pt))${END}`;
    }
    return out;
  }

  private marked(text: string, marks: NonNullable<PMNode['marks']>): string {
    // Khoảng trắng ở rìa đặt ngoài dấu nhấn để Typst ngắt dòng bình thường.
    const lead = /^\s*/.exec(text)![0];
    const trail = text.length > lead.length ? /\s*$/.exec(text)![0] : '';
    let body = text.slice(lead.length, text.length - trail.length);
    if (!body) return text;
    if (marks.length) body = guardLineStart(body);
    for (const m of marks) {
      const a: any = m.attrs || {};
      switch (m.type) {
        case 'bold': body = `#strong[${body}]${END}`; break;
        case 'italic': body = `#emph[${body}]${END}`; break;
        case 'underline': body = `#underline[${body}]${END}`; break;
        case 'strike': body = `#strike[${body}]${END}`; break;
        case 'superscript': body = `#super[${body}]${END}`; break;
        case 'subscript': body = `#sub[${body}]${END}`; break;
        case 'badge': body = `#vp-badge(fill: ${color(a.color || '#c2410c')})[${body}]${END}`; break;
        case 'highlight': body = `#highlight(fill: ${color(a.color || '#FFF3A3')})[${body}]${END}`; break;
        case 'link': body = `#link(${q(a.href || '')})[${body}]${END}`; break;
        case 'textStyle': {
          const args = [a.color && 'fill: ' + color(a.color), a.fontSize && 'size: ' + pt(a.fontSize), a.fontFamily && 'font: ' + q(a.fontFamily), a.tracking && /^-?[\d.]+pt$/.test(a.tracking) && 'tracking: ' + a.tracking].filter(Boolean);
          if (args.length) body = `#text(${args.join(', ')})[${body}]${END}`;
          break;
        }
      }
    }
    return lead + body + trail;
  }

  asset(id: string): string { return q(this.opts.assetPath ? this.opts.assetPath(id) : 'assets/' + id); }

  // Biểu thức (chế độ code) cho một hình.
  figureExpr(f: Figure, full = false): string {
    if (f.kind === 'image') return f.asset ? (f.natural ? `image(${this.asset(f.asset)})` : `image(${this.asset(f.asset)}, width: ${full ? 100 : f.width || 60}%)`) : 'box()';
    if (f.kind === 'draw') { const e = drawExpr(f.code || '', f.scale); return full ? fitted(e) : e; }
    if (f.kind === 'cetz') return (full ? fitted : (x: string) => x)(`vp-canvas(length: ${f.scale || 1}cm, {\n  import vp-draw.draw: *\n  import vp-draw: *\n${f.code || ''}\n})`);
    return `[\n${f.code || ''}\n]`;
  }

  figure(a: any): string {
    if (a.kind === 'typst') {
      if (!a.caption || !a.code) return a.code || '';
      if (a.label) return `#align(${a.align || 'center'})[#vp-figure([\n${a.code}\n], caption: [${captionMarkup(a.caption)}], numbering: "1") ${lbl(a.label)}]`;
      return `#align(${a.align || 'center'}, vp-figure([${a.code}], caption: [${captionMarkup(a.caption)}]${a.numbered ? ', numbering: "1"' : ''}))`;
    }
    const expr = this.figureExpr(a);
    if (a.kind === 'image' && !a.asset) return '';
    const caption = a.caption ? `, caption: [${captionMarkup(a.caption)}]` : '';
    if (!caption) return `#align(${a.align || 'center'}, ${expr})`;
    if (a.label) return `#align(${a.align || 'center'})[#vp-figure(${expr}${caption}, numbering: "1") ${lbl(a.label)}]`;
    return `#align(${a.align || 'center'}, vp-figure(${expr}${caption}${a.numbered ? ', numbering: "1"' : ''}))`;
  }

  list(n: PMNode): string {
    const ordered = n.type === 'orderedList';
    const items = (n.content || []).map((li) => `[${this.blocks(li.content || [])}]`);
    const args: string[] = [];
    if (ordered) {
      if (n.attrs?.style && n.attrs.style !== '1.') args.push('numbering: ' + q(n.attrs.style));
      if ((n.attrs?.start ?? 1) > 1) args.push('start: ' + n.attrs!.start);
    }
    return `#${ordered ? 'enum' : 'list'}(\n  ${[...args, ...items].join(',\n  ')},\n)`;
  }

  table(n: PMNode): string {
    const t = this.tableBody(n);
    const a: any = n.attrs || {};
    if (!t || !a.caption) return t;
    // Chú thích bảng đặt phía trên như quy ước tài liệu Việt Nam.
    return `#[\n#show figure.where(kind: table): set figure.caption(position: top)\n#figure(kind: table, caption: [${captionMarkup(a.caption)}])[\n${t}\n]${a.label ? ' ' + lbl(a.label) : ''}\n]`;
  }

  tableBody(n: PMNode): string {
    const rows = n.content || [];
    if (!rows.length) return '';
    if (n.attrs?.look === 'cells') return this.wordTable(n);
    const first = rows[0].content || [];
    const cols: (number | null)[] = [];
    for (const c of first) {
      const w: number[] | null = c.attrs?.colwidth || null;
      for (let i = 0; i < (c.attrs?.colspan || 1); i++) cols.push(w && w[i] ? w[i] : null);
    }
    const known = cols.filter((x): x is number => !!x);
    const avg = known.length ? known.reduce((a, b) => a + b, 0) / known.length : 100;
    const widths = cols.map((c) => `${Math.round(((c || avg) / avg) * 100) / 100}fr`);
    const look = n.attrs?.look || 'grid';
    const theme = look === 'theme';
    const hasHead = (rows[0].content || []).every((c) => c.type === 'tableHeader');
    const cells: string[] = [];
    rows.forEach((r, ri) => (r.content || []).forEach((c) => {
      const a: string[] = [];
      if (r.attrs?.cantSplit) a.push('breakable: false');
      if ((c.attrs?.colspan ?? 1) > 1) a.push('colspan: ' + c.attrs!.colspan);
      if ((c.attrs?.rowspan ?? 1) > 1) a.push('rowspan: ' + c.attrs!.rowspan);
      const header = c.type === 'tableHeader';
      // Màu nền và căn lề riêng của ô (như Shading, Cell Alignment của Word).
      if (c.attrs?.fill) a.push('fill: ' + color(c.attrs.fill));
      else if (header && !theme && look !== 'lines' && look !== 'none') a.push('fill: luma(240)');
      const al = [c.attrs?.halign, c.attrs?.valign].filter(Boolean);
      if (al.length) a.push('align: ' + al.join(' + '));
      // Chiều cao tối thiểu của hàng (kéo đường kẻ ngang): cột trụ vô hình, nội dung cao hơn thì hàng giãn ra.
      const minH = Number(r.attrs?.minHeight) || 0;
      const raw = this.blocks(c.content || []);
      const body = minH > 0.6 && (c.attrs?.rowspan ?? 1) === 1 ? `#grid(columns: (0pt, 1fr), box(width: 0pt, height: ${cmLen(minH)} - ${look === 'none' ? 6 : 14}pt), block(width: 100%)[${raw}])` : raw;
      const style = header ? (theme ? '#set text(weight: "bold", fill: white)\n' : '#set text(weight: "bold")\n') : '';
      const cell = a.length ? `table.cell(${a.join(', ')})[${style}${body}]` : `[${style}${body}]`;
      cells.push(theme && hasHead && ri === 0 ? '\u0000' + cell : cell);
    }));
    // Lặp hàng tiêu đề khi sang trang (mặc định có) và giữ trọn từng hàng trong một trang.
    const repeat = n.attrs?.repeatHeader !== false;
    const keep = n.attrs?.keepRows ? '#set table.cell(breakable: false)\n' : '';
    if (theme) {
      // Bảng màu: hàng tiêu đề nền màu chủ đạo, các hàng chẵn nền nhạt.
      const head = cells.filter((x) => x[0] === '\u0000').map((x) => x.slice(1)), rest = cells.filter((x) => x[0] !== '\u0000');
      return `#context {\n  let c = vp-theme-color.get()\n  set par(justify: false)\n  ${keep ? 'set table.cell(breakable: false)\n  ' : ''}table(\n  columns: (${widths.join(', ')},),\n  align: horizon${n.attrs?.center ? ' + center' : ''},\n  inset: (x: 6pt, y: 5pt),\n  stroke: 0.4pt + luma(75%),\n  fill: (x, y) => if y == 0 and ${head.length > 0} { c } else if calc.even(y) { c.lighten(95%) },\n  ${head.length ? `table.header(${head.join(', ')}${repeat ? '' : ', repeat: false'}),\n  ` : ''}${rest.join(',\n  ')},\n)\n}`;
    }
    // Bảng thường: hàng đầu toàn ô tiêu đề thì đưa vào table.header để lặp lại khi sang trang.
    const nHead = hasHead && repeat ? (rows[0].content || []).length : 0;
    const body = nHead ? [`table.header(${cells.slice(0, nHead).join(', ')})`, ...cells.slice(nHead)] : cells;
    // Kiểu viền: grid (kẻ ô), lines (chỉ kẻ ngang, kiểu báo cáo), outer (chỉ viền ngoài), none (không kẻ).
    const stroke = look === 'none' ? 'none' : look === 'lines' ? `(x, y) => (top: if y == 0 { 0.9pt + luma(40) } else { none }, bottom: 0.4pt + luma(170))` : look === 'outer' ? `(x, y) => (left: if x == 0 { 0.7pt + luma(90) }, right: if x == ${cols.length - 1} { 0.7pt + luma(90) }, top: if y == 0 { 0.7pt + luma(90) }, bottom: if y == ${rows.length - 1} { 0.7pt + luma(90) })` : '0.5pt + luma(150)';
    const tbl = `#table(\n  columns: (${widths.join(', ')},),\n  align: horizon${n.attrs?.center ? ' + center' : ''},\n  inset: ${look === 'none' ? '(x: 0pt, y: 3pt)' : '7pt'},\n  stroke: ${stroke},\n  column-gutter: ${look === 'none' ? '8pt' : '0pt'},\n  ${body.join(',\n  ')},\n)`;
    return keep ? `#[\n${keep}${tbl}\n]` : tbl;
  }

  // Bảng mở từ Word: cột đúng bề rộng, viền riêng từng ô (t r b l), lề ô như Word, hàng có chiều cao tối thiểu.
  wordTable(n: PMNode): string {
    const rows = n.content || [];
    const a: any = n.attrs || {};
    const cols: number[] = [];
    const place = (r: number, c: number, cell: PMNode) => { const w: number[] = cell.attrs?.colwidth || []; for (let i = 0; i < (cell.attrs?.colspan || 1); i++) if (cols[c + i] == null && w[i]) cols[c + i] = w[i]; };
    // Độ rộng cột lấy từ ô đầu tiên phủ cột đó (hàng đầu có thể gộp ô).
    const taken: boolean[][] = rows.map(() => []);
    rows.forEach((r, ri) => {
      let c = 0;
      for (const cell of r.content || []) {
        while (taken[ri][c]) c++;
        place(ri, c, cell);
        for (let dr = 0; dr < (cell.attrs?.rowspan || 1); dr++) for (let dc = 0; dc < (cell.attrs?.colspan || 1); dc++) if (taken[ri + dr]) taken[ri + dr][c + dc] = true;
        c += cell.attrs?.colspan || 1;
      }
    });
    const n0 = Math.max(cols.length, ...taken.map((t) => t.length));
    const known = cols.filter(Boolean);
    const avg = known.length ? known.reduce((x, y) => x + y, 0) / known.length : 100;
    const widths = Array.from({ length: n0 }, (_, i) => (a.fixed ? cmLen(((cols[i] || avg) * 15) / 567) : `${Math.round(((cols[i] || avg) / avg) * 100) / 100}fr`));
    const [px, py] = Array.isArray(a.pad) ? a.pad : [0.19, 0.03];
    const line = '0.5pt + black';
    const cells: string[] = [];
    rows.forEach((r) => {
      const minH = Number(r.attrs?.minHeight) || 0;
      for (const c of r.content || []) {
        const ca: any = c.attrs || {};
        const args: string[] = [];
        if (a.keepRows || r.attrs?.cantSplit) args.push('breakable: false');
        if ((ca.colspan ?? 1) > 1) args.push('colspan: ' + ca.colspan);
        if ((ca.rowspan ?? 1) > 1) args.push('rowspan: ' + ca.rowspan);
        if (ca.fill) args.push('fill: ' + color(ca.fill));
        // Bảng từ Word: mặc định trái + trên như Word; bảng của app đổi sang viền từng ô giữ kiểu căn cũ (giữa dòng, giữa ô nếu bật).
        const al = [ca.halign || (a.center && !a.fixed ? 'center' : 'left'), ca.valign || (a.fixed ? 'top' : 'horizon')];
        args.push('align: ' + al.join(' + '));
        const b = String(ca.borders ?? 'trbl');
        // Nét riêng của cạnh (độ dày|màu|kiểu) nếu có, không thì nét mặc định 0,5 pt đen liền.
        const stroke = (k: string) => {
          const pk = ca.pens?.[k];
          if (!pk) return line;
          const [w, c, st] = String(pk).split('|');
          return `(paint: ${color(c || '#000000')}, thickness: ${Number(w) || 0.5}pt${st && st !== 'solid' ? `, dash: ${q(st)}` : ''})`;
        };
        const sides = ([['t', 'top'], ['r', 'right'], ['b', 'bottom'], ['l', 'left']] as const).filter(([k]) => b.includes(k)).map(([k, s]) => `${s}: ${stroke(k)}`);
        if (sides.length) args.push(`stroke: (${sides.join(', ')})`);
        // Word tính cả khoảng trước đoạn đầu và sau đoạn cuối trong ô; Typst bỏ khoảng ở mép khối, nên cộng vào lề ô.
        const kids = c.content || [];
        const t0 = kids[0]?.type === 'paragraph' ? Number(kids[0].attrs?.spaceBefore) || 0 : 0;
        const b0 = kids[kids.length - 1]?.type === 'paragraph' ? Number(kids[kids.length - 1].attrs?.spaceAfter) || 0 : 0;
        if (t0 || b0) args.push(`inset: (x: ${cmLen(px)}, top: ${cmLen(py)} + 0.25em + ${t0}pt, bottom: ${cmLen(py)} + 0.22em + ${b0}pt)`);
        let body = (c.type === 'tableHeader' ? '#set text(weight: "bold")\n' : '') + this.blocks(c.content || []);
        // Như Word: từ dài hơn sức chứa của ô (ô bị kéo hẹp) được bẻ giữa từ thay vì tràn sang ô bên.
        // Sức chứa ước theo bề rộng ô và chữ ~0,17 cm (chỉ bẻ từ dài hơn ô); từ ngắn hơn giữ nguyên.
        if (a.fixed && Array.isArray(ca.colwidth) && ca.colwidth.length) {
          const inner = (ca.colwidth.reduce((x: number, y: number) => x + y, 0) * 15) / 567 - 2 * px;
          const n = Math.max(1, Math.floor(inner / 0.17));
          if (n < 30) body = `#show regex("\\S{${n + 1},}"): it => it.text.clusters().join("\\u{200B}")\n${body}`;
        }
        // Grid theo dõi đủ các mảnh qua trang; stack ngang chỉ giữ chiều cao mảnh đầu, gây đè hàng sau.
        if (minH > 2 * py + 0.5 && (ca.rowspan ?? 1) === 1) body = `#grid(columns: (0pt, 1fr), box(width: 0pt, height: ${cmLen(minH - 2 * py)} - 0.47em), block(width: 100%)[${body}])`;
        cells.push(`table.cell(${args.join(', ')})[${body}]`);
      }
    });
    const tbl = `#table(\n  columns: (${widths.join(', ')},),\n  inset: (x: ${cmLen(px)}, top: ${cmLen(py)} + 0.25em, bottom: ${cmLen(py)} + 0.22em),\n  stroke: none,\n  ${cells.join(',\n  ')},\n)`;
    let out = `#[\n#set par(justify: false)\n${tbl}\n]`;
    // indent: lề trái của bảng so với vùng chữ (âm: bảng thò ra lề như Word khi bảng rộng hơn trang chữ).
    if (a.indent) out = `#pad(left: ${cmLen(Number(a.indent))})[${out}]`;
    return out;
  }

  question(n: PMNode): string {
    const a: any = n.attrs || {};
    const kids = n.content || [];
    const part = (t: string) => kids.filter((k) => k.type === t);
    const body = (k?: PMNode) => (k ? this.blocks(k.content || []).trim() : '');
    // Phương án nằm trong một dòng của vp-question: hình phải là hộp trong dòng, không căn giữa theo khối.
    const item = (k: PMNode) => settle((k.content || []).filter((c) => !isEmpty(c)).map((c) => (c.type === 'figure' && c.attrs?.kind !== 'typst' ? `#box(baseline: 100% - 1em, ${this.figureExpr(c.attrs as any)})${END}` : this.block(c))).join(' ')).trim();
    const args: string[] = [`[${body(part('qStem')[0])}]`, `type: ${q(a.qtype)}`];
    const arr = (items: string[]) => `(\n    ${items.join(',\n    ')},\n  )`;
    if (a.qtype === 'mcq') {
      const opts = part('qOption');
      args.push('options: ' + arr(opts.map((o) => `[${item(o)}]`)));
      const i = opts.findIndex((o) => o.attrs?.correct);
      if (i >= 0) args.push(`ans: "${String.fromCharCode(65 + i)}"`);
    } else if (a.qtype === 'tf') {
      const st = part('qStatement');
      args.push('statements: ' + arr(st.map((s) => `[${item(s)}]`)));
      if (st.some((s) => s.attrs?.value)) args.push(`ans-tf: (${st.map((s) => q(s.attrs?.value || '')).join(', ')},)`);
    } else if (a.ans) {
      args.push(a.qtype === 'short' ? `ans: ${q(a.ans)}` : `ans: [${escapeText(a.ans)}]`);
    }
    if (a.qtype === 'short' && a.boxes && a.boxes !== 4) args.push('short-boxes: ' + a.boxes);
    if (a.level) args.push(`level: ${q(a.level)}`);
    if (a.source) args.push(`source: [${escapeText(a.source)}]`);
    if (a.points) args.push(`points: [${escapeText(a.points)}]`);
    if (a.prefix != null && a.prefix !== '') args.push(`prefix: ${q(a.prefix)}`);
    if (a.lines != null && a.lines !== '') args.push('lines: ' + Number(a.lines));
    if (a.keepTogether) args.push('breakable: false');
    if (a.fig) {
      args.push('image: ' + this.figureExpr(a.fig, true));
      if (a.imageSide && a.imageSide !== 'right') args.push(`image-side: ${q(a.imageSide)}`);
      if (a.imageSide === 'bottom') args[args.findIndex((x) => x.startsWith('image: '))] = 'image: ' + this.figureExpr(a.fig);
      else if (a.imageRatio) args.push('image-ratio: ' + a.imageRatio);
      if (a.imageScope === 'full') args.push('image-scope: "full"');
    }
    const sol = part('qSolution')[0];
    const solBody = body(sol);
    if (solBody) args.push(`sol: [\n${solBody}\n  ]`);
    return `#vp-question(\n  ${args.join(',\n  ')},\n)`;
  }

  // Nhóm câu: đoạn dẫn dính với câu đầu tiên (sticky), câu dẫn lấy số câu từ bộ đếm của vietphys.
  group(n: PMNode): string {
    const kids = n.content || [];
    const lead = kids.find((k) => k.type === 'groupLead');
    const qs = kids.filter((k) => k.type === 'vpQuestion');
    const k = qs.length;
    const range = k === 2 ? ' và câu #(s + 2)' : k > 2 ? ` đến câu #(s + ${k})` : '';
    const label = n.attrs?.autoLabel !== false && k ? `#context { let s = vp-q-counter.get().first(); [*Sử dụng các thông tin sau cho câu #(s + 1)${range}.*] }\n\n` : '';
    const body = this.blocks(lead?.content || []);
    return [`#block(sticky: true, width: 100%)[\n${label}${body}\n]`, ...qs.map((q) => this.question(q))].join('\n\n');
  }

  box(n: PMNode): string {
    const a: any = n.attrs || {};
    const body = this.blocks(n.content || []);
    if (a.kind === 'sticky') return `#vp-note(title: ${q(a.title || 'Ghi nhớ')})[\n${body}\n]`;
    // Hộp nhấn dùng vp-callout của gói (kiểu, màu mặc định theo từng loại); màu do người dùng chọn thì ghi rõ.
    if (CALLOUTS[a.kind]) return `#vp-callout(kind: ${q(a.kind)}, full-title: ${a.title ? `[${escapeText(a.title)}]` : 'none'}${a.color ? ', color: ' + calloutColor(a) : ''}, visible: ${q(a.show || 'always')})[\n${body}\n]`;
    return `#vp-knowledge-box(\n  type: ${q(a.kind)},\n  title: ${q(a.title || '')},\n  content: [\n${body}\n  ],\n)`;
  }

  block(n: PMNode): string {
    const a: any = n.attrs || {};
    switch (n.type) {
      case 'paragraph': {
        const kids = n.content || [];
        let body: string;
        if (kids.some((k) => k.type === 'tab')) {
          // Tab kiểu Word: các đoạn chữ giữa hai dấu tab đặt tới điểm dừng kế tiếp (vp-tabs đo chữ khi dựng).
          const segs: PMNode[][] = [[]];
          for (const k of kids) if (k.type === 'tab') segs.push([]); else segs[segs.length - 1].push(k);
          const t = a.tabs || {};
          const stops = (t.stops || []).map((x: any) => `(pos: ${cmLen(Number(x.pos))}${x.align && x.align !== 'left' ? `, align: ${q(x.align)}` : ''}${x.leader ? `, leader: ${q(x.leader)}` : ''})`);
          const start = t.start ?? (Number(a.indentLeft) || 0) + (Number(a.indentFirst) || 0);
          const args = [...segs.map((g) => `[${this.inline(g)}]`), ...(stops.length ? [`stops: (${stops.join(', ')},)`] : []), ...(start ? ['start: ' + cmLen(Number(start))] : []), ...(t.interval && t.interval !== 1.27 ? ['interval: ' + cmLen(Number(t.interval))] : [])];
          body = `#vp-tabs(${args.join(', ')})${END}`;
        } else body = guardLineStart(this.inline(kids).replace(/^ +/, (m) => '~'.repeat(m.length)));
        if (!body.trim()) return '';
        // Căn trái chọn rõ (nút Căn trái, tài liệu Word) thì không giãn đều hai bên như mặc định của trang.
        return indented(a, body, a.textAlign === 'left' || body.startsWith('#vp-tabs('));
      }
      case 'heading': {
        const body = this.inline(n.content);
        if (!body.trim()) return '';
        const h = '='.repeat(a.level || 1) + ' ' + body.replace(/ \\ /g, ' ') + (a.label ? ' ' + lbl(a.label) : '');
        return a.textAlign === 'center' ? `#align(center)[\n${h}\n]` : h;
      }
      case 'bulletList': case 'orderedList': return this.list(n);
      // Công thức có nhãn luôn được đánh số (để tham chiếu được), kể cả khi tài liệu không bật đánh số công thức.
      case 'mathBlock': { const m = mathTypst(a); return !m ? '' : a.label ? `#[#set math.equation(numbering: "(1)")\n$ ${m} $ ${lbl(a.label)}\n]` : `$ ${m} $`; }
      // Tài liệu tham khảo: Typst đọc tệp .bib, chỉ liệt kê mục đã trích dẫn (full: liệt kê tất cả).
      case 'bibliography': return a.asset ? `#bibliography(${this.asset(a.asset)}, style: ${q(a.style || 'ieee')}, title: ${a.title ? `[${escapeText(a.title)}]` : 'none'}${a.full ? ', full: true' : ''})` : '';
      case 'figure': return this.figure(a);
      case 'table': return this.table(n);
      case 'horizontalRule': return '#line(length: 100%, stroke: 0.6pt + luma(150))';
      // Mục lục theo tiêu đề; danh mục hình/bảng/công thức theo loại figure.
      case 'toc': {
        if (a.book) return `#vp-book-outline(subtitle: ${q(a.subtitle || '')})`;
        const tg = a.target === 'image' || a.target === 'table' ? `, target: figure.where(kind: ${a.target})` : a.target === 'equation' ? ', target: math.equation.where(block: true)' : '';
        return `#outline(title: ${a.title ? `[${escapeText(a.title)}]` : 'none'}${tg ? tg : `, depth: ${Number(a.depth) || 3}`}, indent: auto)`;
      }
      case 'vpColumns': return `#vp-columns(${Number(a.count) || 2})[\n${this.blocks(n.content || [])}\n]`;
      case 'vpLandscape': return `#vp-landscape[\n${this.blocks(n.content || [])}\n]`;
      case 'pageBreak': return '#pagebreak(weak: true)';
      case 'columns': {
        const cols = n.content || [];
        return `#grid(\n  columns: ${a.spec || `(${cols.map(() => '1fr').join(', ')},)`},\n  column-gutter: ${a.gap || '14pt'},\n  ${cols.map((c) => `[${this.blocks(c.content || [])}]`).join(',\n  ')},\n)`;
      }
      case 'vpChapter': {
        const num = a.num === '' || a.num == null ? [] : [/^\d+$/.test(a.num) ? 'num: ' + a.num : 'num: ' + q(a.num)];
        const args = [...num, 'title: ' + q(a.title || '')];
        if (a.style === 'workbook') return `#vp-workbook-chapter(${args.join(', ')})`;
        if (a.style && a.style !== 'chap_modern') args.push('style: ' + q(a.style));
        return `#vp-chapter(${args.join(', ')})`;
      }
      case 'vpLesson': {
        const num = a.num === '' || a.num == null ? [] : [/^\d+$/.test(a.num) ? 'num: ' + a.num : 'num: ' + q(a.num)];
        const args = [...num, 'title: ' + q(a.title || '')];
        if (a.subtitle) args.push('subtitle: ' + q(a.subtitle));
        if (a.style === 'workbook') { if (a.tabText && a.tabText !== 'BÀI') args.push('tab-text: ' + q(a.tabText)); return `#vp-workbook-lesson(${args.join(', ')})`; }
        if (a.style && a.style !== 'less_modern') args.push('style: ' + q(a.style));
        if (a.tabText && a.tabText !== 'BÀI HỌC') args.push('tab-text: ' + q(a.tabText));
        return `#vp-lesson(${args.join(', ')})`;
      }
      case 'vpSection': return a.variant === 'part' ? `#vp-section([${this.inline(n.content)}], size: 10.5pt, color: ${color(a.color || '#c2410c')}, before: 10pt, after: 6pt)` : `#vp-section([${this.inline(n.content)}]${a.color ? ', color: ' + color(a.color) : ''})`;
      case 'vpInstructions': return `#vp-instructions(${a.reset ? 'reset: true' : ''})[${this.inline(n.content)}]`;
      case 'vpBox': {
        // Khối chỉ hiện ở một bản: bọc trong điều kiện theo cờ la-gv của bản dựng.
        const inner = this.box(n);
        return a.show === 'teacher' ? `#if la-gv [\n${inner}\n]` : a.show === 'student' ? `#if not la-gv [\n${inner}\n]` : inner;
      }
      case 'vpQuestion': return this.question(n);
      case 'vpGroup': return this.group(n);
      case 'vpExample': {
        const part = (t: string) => this.blocks((n.content || []).find((k) => k.type === t)?.content || []).trim();
        const args = [`[${part('exStem')}]`, `[\n${part('exSolution')}\n]`, 'style: "inline"'];
        if (a.num) args.push(`num: [${escapeText(a.num)}]`);
        if (a.label && a.label !== 'Ví dụ') args.push('label: ' + q(a.label));
        if (a.show === 'teacher') args.push('show-solution: "teacher"');
        return `#vp-example(\n  ${args.join(',\n  ')},\n)`;
      }
      case 'vpKeys': return `#vp-print-keys(${[a.scope && a.scope !== 'all' ? 'scope: ' + q(a.scope) : '', a.mcqColumns && a.mcqColumns !== '5' ? 'mcq-columns: ' + a.mcqColumns : '', a.shortColumns && a.shortColumns !== '4' ? 'short-columns: ' + a.shortColumns : ''].filter(Boolean).join(', ')})`;
      case 'vpSolutions': return `#vp-print-solutions(${a.scope && a.scope !== 'all' ? 'scope: ' + q(a.scope) : ''})`;
      default: return n.content ? this.blocks(n.content) : '';
    }
  }

  // Mỗi dòng trống người dùng gõ là một dòng thật; chỉ bỏ các dòng trống ở cuối.
  blocks(nodes: PMNode[]): string {
    let last = nodes.length;
    while (last > 0 && isEmpty(nodes[last - 1])) last--;
    const out = nodes.slice(0, last).map((n) => (isEmpty(n) ? '~' : this.block(n))).filter(Boolean);
    return settle(out.join('\n\n'));
  }
}
// Thụt lề đoạn đặt bằng thước (cm). Dòng đầu âm là thụt treo: dòng đầu lùi ra, các dòng sau ở vị trí thụt trái.
const cmLen = (v: number) => Math.round(v * 100) / 100 + 'cm';
// Thêm: chữ hoa đầu đoạn (vp-dropcap), giãn dòng (leading, em) và khoảng cách trước/sau đoạn (pt).
// Chữ nằm một mình trong pad/block không còn là đoạn văn (Typst 0.13+), nên thụt dòng đầu, thụt treo, giãn dòng,
// căn đều phải đặt bằng par(...) tường minh; căn giữa/phải bọc bên ngoài đoạn.
function indented(a: any, raw: string, noJustify = false): string {
  const L = Number(a.indentLeft) || 0, R = Number(a.indentRight) || 0;
  const F = a.indentFirst == null || a.indentFirst === '' ? null : Number(a.indentFirst);
  const args = [
    noJustify ? 'justify: false' : '',
    F == null ? '' : F < 0 ? `first-line-indent: 0pt, hanging-indent: ${cmLen(-F)}` : `first-line-indent: (amount: ${cmLen(F)}, all: true)`,
    a.leading != null ? `leading: ${Number(a.leading)}em` : '',
  ].filter(Boolean);
  let out = raw;
  if (a.dropcap) out = `${args.length ? `#set par(${args.join(', ')})\n` : ''}#vp-dropcap(lines: ${Number(a.dropcap)})[${raw}]`;
  else if (args.length) out = `#par(${args.join(', ')})[${raw}]`;
  if (a.textAlign === 'center' || a.textAlign === 'right') out = `#align(${a.textAlign})[${out}]`;
  else if (a.dropcap && args.length) out = `#[${out}]`;
  const left = L + (F != null && F < 0 ? F : 0);
  const pad = [left ? 'left: ' + cmLen(left) : '', R ? 'right: ' + cmLen(R) : ''].filter(Boolean);
  if (pad.length) out = `#pad(${pad.join(', ')})[${out}]`;
  // Khoảng trước/sau đoạn tính như Word: cộng thêm khoảng giãn dòng, để đặt 0pt thì hai đoạn vẫn cách nhau một dòng
  // bình thường chứ không đè lên nhau. Khối rộng hết dòng để căn phải, căn giữa bên trong vẫn đúng.
  const lead = a.leading != null ? `${Number(a.leading)}em` : 'par.leading';
  const space = [a.spaceBefore != null ? `above: ${Number(a.spaceBefore)}pt + ${lead}` : '', a.spaceAfter != null ? `below: ${Number(a.spaceAfter)}pt + ${lead}` : ''].filter(Boolean);
  if (space.length) out = `#${a.leading != null ? '' : 'context '}block(width: 100%, ${space.join(', ')})[${out}]`;
  return out;
}
const isEmpty = (n?: PMNode) => !!n && n.type === 'paragraph' && !(n.content || []).length;

export interface BodyResult { body: string; ranges: { index: number; from: number; to: number }[] }

// Sinh phần thân; ghi lại dòng của từng khối gốc để dò lỗi biên dịch về đúng khối.
export function documentBody(doc: PMNode, opts: TypstOptions = {}): BodyResult {
  const w = new Writer(opts);
  const lines: string[] = [];
  const ranges: BodyResult['ranges'] = [];
  const nodes = doc.content || [];
  let last = nodes.length;
  while (last > 0 && isEmpty(nodes[last - 1])) last--;
  nodes.slice(0, last).forEach((n, index) => {
    const skipped = opts.skip?.get(index);
    const s = skipped != null
      ? `#block(width: 100%, inset: 8pt, radius: 4pt, stroke: 1pt + rgb("#DC2626"), fill: rgb("#FEF2F2"))[#text(fill: rgb("#B91C1C"), size: 10pt)[Khối bị lỗi: ${escapeText(skipped)}]]`
      : isEmpty(n) ? '~' : settle(w.block(n));
    if (!s) return;
    if (opts.markers) lines.push(`#metadata(${index}) <vps>`, '');
    const from = lines.length + 1;
    lines.push(...s.split('\n'));
    ranges.push({ index, from, to: lines.length });
    lines.push('');
  });
  if (opts.markers) lines.push('#metadata(-1) <vps>', '');
  return { body: lines.join('\n'), ranges };
}

export interface SourceResult { source: string; blockAtLine: (line: number) => number | null }

export function documentSource(state: GenState, doc: PMNode, opts: TypstOptions = {}): SourceResult {
  // Bản học sinh/giáo viên luôn điều khiển bằng --input gv=true|false.
  const s = G.clone(state);
  s.teacher = true; s.teacherKey = 'gv'; s.importMode = 'local';
  s.start.chapter.style = 'none'; s.start.lesson.style = 'none';
  const { body, ranges } = documentBody(doc, opts);
  // Mọi khối đều là hàm của gói vietphys: không chèn hàm tự viết vào phần đầu tài liệu.
  // Chữ chìm (nếu có) đặt cho mọi trang.
  const wm = (state.watermark ? `#set page(background: vp-watermark[${escapeText(state.watermark)}])\n` : '')
    + (state.eqNumbering ? '#set math.equation(numbering: "(1)")\n' : '');
  // Tệp nhập từ .typ độc lập: chỉ nạp gói (cho các khối của app) rồi đến đúng phần khai báo của tệp gốc, không áp mẫu vietphys.
  const source: string = state.rawPreamble
    ? [(G.generate(s, { body: '' }) as string).split('\n').find((l) => l.startsWith('#import')) || '#import "@local/vietphys:0.1.0": *',
      '#let la-gv = sys.inputs.at("gv", default: "false") == "true"', '', String(state.rawPreamble).trimEnd(), '', wm + '//@body', body].join('\n')
    : G.generate(s, { body: wm + '//@body\n' + body });
  const offset = source.split('\n').indexOf('//@body') + 1;
  return {
    source: source.replace('//@body\n', '//@body\n'),
    blockAtLine: (line) => {
      const l = line - offset;
      return ranges.find((r) => l >= r.from && l <= r.to)?.index ?? null;
    },
  };
}

export { Writer };
