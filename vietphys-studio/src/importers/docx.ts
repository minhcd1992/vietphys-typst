// Nhập tệp Word (.docx): tách câu hỏi, phương án, đáp án như "Nhập từ văn bản", đồng thời giữ
// công thức Word (OMML → LaTeX, sửa lại được), ảnh, bảng và số tự động (Câu 1., A., …).
// Công thức MathType/đối tượng nhúng (ảnh WMF) không đọc được: đánh dấu "CẦN NHẬP LẠI CÔNG THỨC" để giáo viên sửa.
import JSZip from 'jszip';
import { ommlToLatex } from '../math/omml-read.ts';
import { inl } from '../templates.ts';
import type { PMNode } from '../types.ts';
import { parseExamText } from './text.ts';

const TOK = /⟦(IMG|TBL|MT):([^⟧]*)⟧/g;
const kids = (el: Element) => [...el.children];
const attr = (el: Element | null | undefined, name: string) => (el ? el.getAttribute(name) ?? el.getAttribute(name.replace(/^\w+:/, '')) : null);
const find = (el: Element, name: string): Element | null => { for (const c of kids(el)) { if (c.localName === name) return c; const r = find(c, name); if (r) return r; } return null; };

interface Seg { text?: string; math?: string; mark?: boolean; br?: boolean }
interface Cell { span: number; lines: string[]; header: boolean }
interface Table { node: PMNode; lines: string[] }
export interface DocxResult { nodes: PMNode[]; count: number; notes: string[] }

// Bảng chỉ dùng để dàn trang câu hỏi (chính app xuất Word theo cách này, giáo viên cũng hay làm):
// - một hàng có "Câu 1.", "A.", "Lời giải:"… (hình cạnh đề, lưới phương án, khung lời giải) → đọc từng ô như đoạn thường;
// - "Phát biểu | Đ | S" → các dòng "a) … (Đ)";
// - một hàng toàn ô một kí tự (ô ghi đáp số) → "Đáp án: …".
// Trả null khi là bảng dữ liệu thật, cần giữ nguyên.
const EXAM_LINE = /^(?:(?:câu|bài|question)\s*\d+|(?:lời giải|hướng dẫn(?: giải)?|giải|đáp án|đáp số)\s*[:.]|[*#]?\s*[A-D][.)](?:\s|$))/i;
const SOL_BOX = /^(?:lời giải|hướng dẫn(?: giải)?|giải)\s*[:.]/i;
const OPTION_LINE = /^[*#]?\s*[A-D][.)](?:\s|$)/;
function tableAsLines(rows: Cell[][]): string[] | null {
  const plain = (c?: Cell) => (c ? c.lines.join(' ').replace(/\s+/g, ' ').trim() : '');
  const head = rows[0]?.map(plain) || [];
  if (rows.length > 1 && head.length === 3 && /^phát biểu$/i.test(head[0]) && /^đ(úng)?$/i.test(head[1]) && /^s(ai)?$/i.test(head[2])) {
    return rows.slice(1).map((r) => {
      const [t, d, s] = r.map(plain);
      return t + (/[✓✔☑xX]/.test(d || '') ? ' (Đ)' : /[✓✔☑✗✘xX]/.test(s || '') ? ' (S)' : '');
    });
  }
  if (rows.length !== 1) return null;
  const cells = rows[0];
  if (cells.length >= 2 && cells.every((c) => plain(c).length <= 1 && !c.lines.some((l) => l.includes('⟦')))) {
    const ans = cells.map(plain).join('');
    return ans ? ['Đáp án: ' + ans] : [];
  }
  // Một ô: chỉ trải khung lời giải hoặc câu có phương án; khung "Câu 1: …" ở phần hướng dẫn giải cuối tài liệu giữ là bảng.
  const lay = cells.length >= 2 ? cells.some((c) => c.lines.some((l) => EXAM_LINE.test(l))) : SOL_BOX.test(cells[0].lines[0] || '') || cells[0].lines.some((l) => OPTION_LINE.test(l));
  return lay ? cells.flatMap((c) => c.lines) : null;
}

export async function importDocx(b64: string, addImage: (b64: string, ext: string) => Promise<string>): Promise<DocxResult> {
  const zip = await JSZip.loadAsync(b64, { base64: true });
  const xml = async (p: string) => { const f = zip.file(p); return f ? new DOMParser().parseFromString(await f.async('string'), 'application/xml') : null; };
  const doc = await xml('word/document.xml');
  if (!doc) throw new Error('Không thấy word/document.xml: tệp không phải .docx hợp lệ');
  // Quan hệ rId → tệp ảnh trong word/media.
  const rels: Record<string, string> = {};
  const relDoc = await xml('word/_rels/document.xml.rels');
  if (relDoc) for (const r of [...relDoc.getElementsByTagName('Relationship')]) rels[r.getAttribute('Id') || ''] = r.getAttribute('Target') || '';
  // Số tự động: numId → mẫu chữ từng cấp ("Câu %1.", "%1.", "A.").
  const num = await numbering(await xml('word/numbering.xml'));
  const counters = new Map<string, number>();
  const stats = { math: 0, images: 0, tables: 0, ole: 0 };
  const tables: Table[] = [];

  const image = async (rid: string | null): Promise<string | null> => {
    const target = rid ? rels[rid] : null;
    if (!target) return null;
    const path = 'word/' + target.replace(/^\.?\//, '').replace(/^word\//, '');
    const ext = (path.split('.').pop() || '').toLowerCase();
    if (!['png', 'jpg', 'jpeg', 'gif', 'bmp', 'webp', 'svg'].includes(ext)) return '';
    const f = zip.file(path);
    if (!f) return null;
    stats.images++;
    return addImage(await f.async('base64'), ext === 'jpeg' ? 'jpg' : ext);
  };

  // Một đoạn Word → danh sách đoạn chữ (công thức thành $…$; ảnh, bảng thành dấu giữ chỗ).
  async function para(p: Element): Promise<string[]> {
    const segs: Seg[] = [];
    const walk = async (el: Element) => {
      for (const c of kids(el)) {
        const n = c.localName;
        if (n === 'pPr' || n === 'rPr' || n === 'del' || n === 'instrText' || n === 'proofErr' || n === 'bookmarkStart' || n === 'bookmarkEnd') continue;
        if (n === 'oMath' || n === 'oMathPara') { const t = ommlToLatex(c); if (t) { segs.push({ math: t }); stats.math++; } continue; }
        if (n === 'r') {
          const pr = find(c, 'rPr');
          const u = pr && kids(pr).find((x) => x.localName === 'u'), col = pr && kids(pr).find((x) => x.localName === 'color'), hl = pr && kids(pr).find((x) => x.localName === 'highlight');
          // Đáp án đúng thường được đánh dấu bằng gạch chân, màu chữ hoặc tô nền.
          const mark = !!((u && attr(u, 'w:val') !== 'none') || (col && !/^(auto|000000)$/i.test(attr(col, 'w:val') || 'auto')) || (hl && attr(hl, 'w:val') !== 'none'));
          for (const x of kids(c)) {
            const k = x.localName;
            if (k === 't') segs.push({ text: x.textContent || '', mark });
            else if (k === 'tab') segs.push({ text: '\t' });
            else if (k === 'br' || k === 'cr') { if (attr(x, 'w:type') !== 'page') segs.push({ br: true }); }
            else if (k === 'drawing') { const blip = find(x, 'blip'); const name = await image(attr(blip, 'r:embed')); if (name) segs.push({ text: `⟦IMG:${name}⟧` }); }
            else if (k === 'pict' || k === 'object') {
              const im = find(x, 'imagedata');
              const name = await image(attr(im, 'r:id'));
              if (name) segs.push({ text: `⟦IMG:${name}⟧` });
              else { stats.ole++; segs.push({ text: '⟦MT:⟧' }); }
            } else if (k === 'sym') segs.push({ text: String.fromCharCode(parseInt(attr(x, 'w:char') || '20', 16) & 0xff) });
          }
          continue;
        }
        await walk(c); // w:hyperlink, w:ins, w:smartTag, w:sdt…
      }
    };
    await walk(p);
    // Số tự động của đoạn.
    let prefix = '';
    const npr = find(p, 'numPr');
    if (npr) {
      const id = attr(kids(npr).find((x) => x.localName === 'numId'), 'w:val') || '';
      const lvl = Number(attr(kids(npr).find((x) => x.localName === 'ilvl'), 'w:val') || 0);
      const def = num[id]?.[lvl];
      if (def && def.fmt !== 'bullet') {
        const key = id + ':' + lvl;
        const v = (counters.get(key) ?? def.start - 1) + 1;
        counters.set(key, v);
        for (const k of [...counters.keys()]) if (k.startsWith(id + ':') && Number(k.split(':')[1]) > lvl) counters.delete(k);
        prefix = def.text.replace(/%(\d)/g, (_, d) => { const l = Number(d) - 1; const n = l === lvl ? v : counters.get(id + ':' + l) ?? 1; return fmt(n, num[id]?.[l]?.fmt || 'decimal'); }) + ' ';
      }
    }
    const lines: string[] = [];
    let cur = prefix;
    for (const s of segs) {
      if (s.br) { lines.push(cur); cur = ''; continue; }
      if (s.math) { cur += `$${s.math}$`; continue; }
      let t = (s.text || '').replace(/\$/g, '＄');
      if (s.mark) t = t.replace(/(^|\s)([A-D])(?=\s*[.)]|\s*$)/, '$1*$2');
      cur += t;
    }
    lines.push(cur);
    return lines;
  }

  // Đọc bảng một lần (para đếm số tự động và ảnh nên không được đọc lại).
  async function readTable(tbl: Element): Promise<Cell[][]> {
    const rows: Cell[][] = [];
    for (const tr of kids(tbl).filter((x) => x.localName === 'tr')) {
      const cells: Cell[] = [];
      for (const tc of kids(tr).filter((x) => x.localName === 'tc')) {
        const lines: string[] = [];
        for (const p of kids(tc).filter((x) => x.localName === 'p')) for (const line of await para(p)) if (line.trim()) lines.push(line.trim());
        cells.push({ span: Number(attr(find(tc, 'gridSpan'), 'w:val') || 1), lines, header: rows.length === 0 && !!find(tr, 'tblHeader') });
      }
      if (cells.length) rows.push(cells);
    }
    return rows;
  }
  function tableNode(rows: Cell[][]): PMNode {
    stats.tables++;
    return {
      type: 'table', attrs: { center: false, look: 'grid' },
      content: rows.map((r) => ({ type: 'tableRow', content: r.map((c) => ({ type: c.header ? 'tableHeader' : 'tableCell', attrs: { colspan: c.span, rowspan: 1, colwidth: null }, content: c.lines.length ? c.lines.map((l) => ({ type: 'paragraph', content: inl(l) })) : [{ type: 'paragraph' }] })) })),
    };
  }

  const body = find(doc.documentElement, 'body');
  const lines: string[] = [];
  for (const el of body ? kids(body) : []) {
    if (el.localName === 'p') lines.push(...await para(el));
    else if (el.localName === 'tbl') {
      const rows = await readTable(el);
      const flat = tableAsLines(rows);
      if (flat) lines.push(...flat);
      else { tables.push({ node: tableNode(rows), lines: rows.flat().flatMap((c) => c.lines) }); lines.push(`⟦TBL:${tables.length - 1}⟧`); }
    }
    else if (el.localName === 'sdt') { const c = find(el, 'sdtContent'); for (const p of c ? kids(c).filter((x) => x.localName === 'p') : []) lines.push(...await para(p)); }
  }

  const { nodes, count } = parseExamText(lines.join('\n'));
  const out = expand(nodes, true, tables);
  const notes = [
    `${stats.math} công thức Word đã chuyển thành công thức sửa được`,
    ...(stats.images ? [`${stats.images} ảnh`] : []),
    ...(stats.tables ? [`${stats.tables} bảng`] : []),
    ...(stats.ole ? [`${stats.ole} công thức MathType hoặc đối tượng nhúng chưa đọc được: đã đánh dấu “CẦN NHẬP LẠI CÔNG THỨC”, tìm (Ctrl+F) để nhập lại`] : []),
    'Đáp án đúng được nhận khi chữ cái phương án gạch chân, có màu hoặc tô nền; dòng "Đáp án: …", "Lời giải: …" cũng được nhận',
    'Chữ đậm, nghiêng, màu trong đoạn văn chưa được giữ: hãy rà lại các chỗ cần nhấn mạnh',
  ];
  return { nodes: out, count, notes };
}

// Thay dấu giữ chỗ trong các đoạn bằng hình, bảng (nếu khối cha cho phép) hoặc nhãn cần kiểm tra.
const BLOCKS_OK = new Set(['doc', 'qStem', 'qSolution', 'exStem', 'exSolution', 'vpBox', 'tableCell', 'tableHeader', 'groupLead', 'column']);
function expand(nodes: PMNode[], tablesOk: boolean, tables: Table[]): PMNode[] {
  const out: PMNode[] = [];
  for (const n of nodes) {
    if (n.type !== 'paragraph') {
      if (!n.content) { out.push(n); continue; }
      const inner = expand(n.content, BLOCKS_OK.has(n.type), tables);
      // Khối chứa (đề, phương án, lời giải…) phải còn ít nhất một đoạn.
      out.push({ ...n, content: inner.length || !n.content.length ? inner : [{ type: 'paragraph' }] });
      continue;
    }
    if (!(n.content || []).some((c) => c.type === 'text' && (c.text || '').includes('⟦'))) { out.push(n); continue; }
    let inline: PMNode[] = [];
    const flush = () => { if (inline.some((x) => x.type !== 'text' || (x.text || '').trim())) out.push({ ...n, content: inline }); inline = []; };
    for (const c of n.content || []) {
      if (c.type !== 'text' || !c.text || !c.text.includes('⟦')) { inline.push(c); continue; }
      let last = 0;
      for (const m of c.text.matchAll(TOK)) {
        if (m.index! > last) inline.push({ ...c, text: c.text.slice(last, m.index) });
        last = m.index! + m[0].length;
        if (m[1] === 'MT') inline.push({ type: 'text', text: 'CẦN NHẬP LẠI CÔNG THỨC', marks: [{ type: 'badge', attrs: { color: '#B91C1C' } }] });
        else if (m[1] === 'IMG') { flush(); out.push({ type: 'figure', attrs: { kind: 'image', asset: m[2], width: 60, align: 'center' } }); }
        else if (m[1] === 'TBL') {
          const t = tables[Number(m[2])];
          if (!t) continue;
          flush();
          // Ảnh, công thức MathType trong ô bảng cũng phải đổi khỏi dấu giữ chỗ.
          // Chỗ không đặt được bảng (trong phương án…): giữ nội dung các ô thành đoạn, không bỏ mất.
          out.push(...expand(tablesOk ? [t.node] : t.lines.map((l) => ({ type: 'paragraph', content: inl(l) })), tablesOk, tables));
        }
      }
      if (last < c.text.length) inline.push({ ...c, text: c.text.slice(last) });
    }
    flush();
  }
  return out;
}

// numbering.xml → { numId: { cấp: { fmt, text, start } } }
async function numbering(x: Document | null): Promise<Record<string, Record<number, { fmt: string; text: string; start: number }>>> {
  if (!x) return {};
  const abs: Record<string, Record<number, { fmt: string; text: string; start: number }>> = {};
  for (const a of [...x.getElementsByTagName('w:abstractNum')]) {
    const lv: Record<number, { fmt: string; text: string; start: number }> = {};
    for (const l of [...a.getElementsByTagName('w:lvl')]) {
      const g = (t: string) => l.getElementsByTagName(t)[0]?.getAttribute('w:val') || '';
      lv[Number(l.getAttribute('w:ilvl') || 0)] = { fmt: g('w:numFmt') || 'decimal', text: g('w:lvlText'), start: Number(g('w:start') || 1) };
    }
    abs[a.getAttribute('w:abstractNumId') || ''] = lv;
  }
  const out: Record<string, Record<number, { fmt: string; text: string; start: number }>> = {};
  for (const n of [...x.getElementsByTagName('w:num')]) out[n.getAttribute('w:numId') || ''] = abs[n.getElementsByTagName('w:abstractNumId')[0]?.getAttribute('w:val') || ''] || {};
  return out;
}
function fmt(n: number, f: string): string {
  if (f === 'upperLetter') return String.fromCharCode(64 + ((n - 1) % 26) + 1);
  if (f === 'lowerLetter') return String.fromCharCode(96 + ((n - 1) % 26) + 1);
  if (f === 'upperRoman' || f === 'lowerRoman') { const r = ['', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', 'XI', 'XII'][n] || String(n); return f === 'lowerRoman' ? r.toLowerCase() : r; }
  return String(n);
}
