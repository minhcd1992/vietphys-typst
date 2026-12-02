// Dàn lại đề dán vào: đề chép từ PDF, web, AI thường dính liền một dòng ("Câu 1.Nội dung?A. …B. …Câu 2.…").
// Hàm này chèn xuống dòng trước "Câu N.", trước từng phương án A–D, ý a)–d), "Lời giải:", "Đáp án:" để bộ tách theo dòng đọc đúng.
// Mọi vị trí tìm trên bản che: phần trong $…$ (công thức) và ⟦…⟧ (mốc ảnh, bảng của bộ nhập Word) bị che để không nhận nhầm.

const UPPER = /\p{Lu}/u;
const LETTER_OR_DIGIT = /[\p{L}\p{N}]/u;

function mask(s: string): string {
  const out = s.split('');
  const hide = (re: RegExp) => { for (const m of s.matchAll(re)) for (let i = m.index! + 1; i < m.index! + m[0].length - 1; i++) out[i] = '\u0001'; };
  hide(/\$[^$]*\$/g);
  hide(/⟦[^⟧]*⟧/g);
  return out.join('');
}

// Vị trí các mốc "X." / "X)" của một chữ cái, kèm dấu * (đáp án đúng) đứng trước nếu có.
function markers(m: string, from: number, to: number, letter: string, upper: boolean): number[] {
  const out: number[] = [];
  for (let i = from; i < to - 1; i++) {
    if (m[i] !== letter) continue;
    const next = m[i + 1];
    if (upper ? next !== '.' && next !== ')' : next !== ')') continue;
    const prev = m[i - 1] ?? ' ';
    // Chữ hoa đứng trước (AB., NaCl.), chữ số (5A.), dấu độ (°C.) thì không phải phương án.
    if (upper ? UPPER.test(prev) || /[\d°]/.test(prev) : LETTER_OR_DIGIT.test(prev)) continue;
    out.push(prev === '*' || prev === '#' ? i - 1 : i);
  }
  return out;
}

// Chọn chuỗi mốc theo thứ tự lùi (D rồi C, B, A): mỗi mốc là mốc cuối cùng trước mốc sau nó mà phía sau còn chữ.
// Nhờ vậy chữ "A." trong đề (điểm A., dòng điện 5 A.) không bị nhận nhầm thành phương án.
function chain(m: string, from: number, to: number, letters: string[], upper: boolean): number[] | null {
  for (let top = letters.length; top >= 2; top--) {
    const picked: number[] = [];
    let limit = to;
    for (let k = top - 1; k >= 0; k--) {
      const c = markers(m, from, limit, letters[k], upper).filter((p) => {
        const body = m.slice(p + (m[p] === '*' || m[p] === '#' ? 3 : 2), limit).replace(/\u0001/g, 'x');
        return body.trim().length > 0;
      });
      if (!c.length) break;
      limit = c[c.length - 1];
      picked.unshift(limit);
    }
    if (picked.length === top) return picked;
  }
  return null;
}

export function reflowExamText(src: string): string {
  const s = src.replace(/\r/g, '').replace(/ /g, ' ');
  const m = mask(s);
  const breaks = new Set<number>();
  // Câu mới: "Câu 12." "Câu 12:" "Bài 3)" (viết hoa, có dấu sau số để không bắt "cho câu 3 và câu 4").
  const starts: number[] = [];
  for (const x of m.matchAll(/(?:Câu|Bài|Question)\s*\d+\s*[.:)]/gu)) { starts.push(x.index!); breaks.add(x.index!); }
  // Lời giải, đáp án dính liền.
  const solAt: number[] = [];
  for (const x of m.matchAll(/(?:Lời giải|Hướng dẫn giải|Đáp án|Đáp số)\s*[:.]/gu)) { solAt.push(x.index!); breaks.add(x.index!); }
  const bounds = [...starts, s.length];
  for (let k = 0; k < starts.length; k++) {
    const from = starts[k], end = bounds[k + 1];
    const stop = Math.min(end, ...solAt.filter((p) => p > from && p < end));
    const head = m.slice(from).match(/^(?:Câu|Bài|Question)\s*\d+\s*[.:)]/u)![0].length;
    const opts = chain(m, from + head, stop, ['A', 'B', 'C', 'D'], true);
    if (opts) { opts.forEach((p) => breaks.add(p)); continue; }
    const stm = chain(m, from + head, stop, ['a', 'b', 'c', 'd'], false);
    if (stm && stm.length >= 2) stm.forEach((p) => breaks.add(p));
  }
  let out = '', last = 0;
  for (const p of [...breaks].sort((a, b) => a - b)) {
    if (p <= 0) continue;
    out += s.slice(last, p).replace(/[ \t]+$/, '') + (s[p - 1] === '\n' ? '' : '\n');
    last = p;
  }
  out += s.slice(last);
  return out.split('\n').map((l) => l.replace(/[ \t]{2,}/g, ' ').trim()).join('\n');
}

// Bảng đáp án dán cuối đề: "1A 2C 3B", "1.A, 2.B", "Đáp án: 1-A 2-D". Trả về số câu → chữ cái, và văn bản đã bỏ các dòng đó.
export function extractAnswerKey(src: string): { key: Map<number, string>; text: string } {
  const key = new Map<number, string>();
  const keep: string[] = [];
  for (const line of src.split('\n')) {
    const body = line.replace(/^\s*(?:bảng\s+)?đáp\s+án\s*[:.]?\s*/i, '');
    const pairs = [...body.matchAll(/(\d{1,3})\s*[.\-:)]?\s*([A-D])(?![\p{L}\d])/gu)];
    const rest = body.replace(/(\d{1,3})\s*[.\-:)]?\s*([A-D])(?![\p{L}\d])/gu, '').replace(/[\s,;|]/g, '');
    if (pairs.length >= 3 && rest.length === 0) { for (const p of pairs) key.set(Number(p[1]), p[2]); continue; }
    keep.push(line);
  }
  return { key, text: keep.join('\n') };
}
