// Trộn đề: đảo thứ tự câu trong từng phần và đảo phương án; trả về tài liệu mới, đáp án và bảng đối chiếu với câu gốc.
// - Nhóm câu dùng chung đoạn dẫn di chuyển như một khối; câu trong nhóm giữ thứ tự (thường phụ thuộc nhau).
// - Câu/nhóm "khóa vị trí" đứng yên; các câu còn lại chỉ đổi chỗ cho nhau.
// - Câu "giữ thứ tự phương án" và phương án kiểu "Cả A và B" không bị đảo.
// Cùng mã đề luôn cho cùng một cách trộn (bộ sinh ngẫu nhiên có hạt giống theo mã), nên xuất lại vẫn ra đúng đề cũ.
import type { PMNode } from './types.ts';

function rng(seed: number) {
  let a = seed >>> 0;
  return () => { a = (a + 0x6D2B79F5) >>> 0; let t = Math.imul(a ^ (a >>> 15), 1 | a); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; };
}
function shuffled<T>(list: T[], rand: () => number): T[] {
  const a = [...list];
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rand() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
  return a;
}
const text = (n: PMNode): string => (n.text || '') + (n.content || []).map(text).join('');
// Phương án kiểu "Cả A và B", "Tất cả đều đúng" phải giữ nguyên vị trí.
const fixed = (o: PMNode) => /(?<!\p{L})(cả|tất cả|đáp án khác|A và B|B và C|A, B|đều (đúng|sai))(?!\p{L})/iu.test(text(o));
const isQ = (n: PMNode) => n.type === 'vpQuestion';
const isUnit = (n: PMNode) => isQ(n) || n.type === 'vpGroup';
// Loại của một khối để xếp chung "phần": câu theo dạng câu; nhóm theo dạng câu đầu tiên trong nhóm.
const unitType = (n: PMNode) => (isQ(n) ? n.attrs?.qtype : (n.content || []).find(isQ)?.attrs?.qtype);

export interface ShuffleOptions { questions: boolean; options: boolean; statements: boolean }
export interface Key { label: string; type: string; ans: string; orig: string }

// Đánh nhãn câu (1, 2… hoặc 1.1, 2.3 khi có nhiều phần) theo thứ tự trong tài liệu, kể cả câu trong nhóm.
function labelQuestions(nodes: PMNode[], fn: (q: PMNode, label: string) => void) {
  let part = 1, num = 0;
  const parts = nodes.some((n, i) => n.type === 'vpInstructions' && n.attrs?.reset && nodes.slice(0, i).some(isUnit));
  for (const n of nodes) {
    if (n.type === 'vpInstructions' && n.attrs?.reset && num) { part++; num = 0; }
    const qs = isQ(n) ? [n] : n.type === 'vpGroup' ? (n.content || []).filter(isQ) : [];
    for (const q of qs) fn(q, parts ? `${part}.${++num}` : String(++num));
  }
}

export function shuffleDoc(doc: PMNode, code: string, o: ShuffleOptions): { doc: PMNode; keys: Key[] } {
  let seed = 2166136261;
  for (const c of code) seed = Math.imul(seed ^ c.charCodeAt(0), 16777619);
  const rand = rng(seed);
  // Ghi số câu gốc vào từng câu (thuộc tính tạm, không ảnh hưởng bản dựng).
  const orig = new Map<PMNode, string>();
  labelQuestions(doc.content || [], (q, l) => orig.set(q, l));
  const mix = (q: PMNode): PMNode => {
    const attrs = { ...q.attrs, _orig: orig.get(q) };
    const kids = q.content || [];
    const type = q.attrs?.qtype === 'tf' ? 'qStatement' : 'qOption';
    const items = kids.filter((k) => k.type === type);
    if (!items.length || q.attrs?.lockOptions || (type === 'qOption' ? !o.options || items.some(fixed) : !o.statements)) return { ...q, attrs };
    const next = shuffled(items, rand);
    let i = 0;
    return { ...q, attrs, content: kids.map((k) => (k.type === type ? next[i++] : k)) };
  };
  const mixUnit = (u: PMNode): PMNode => (isQ(u) ? mix(u) : { ...u, content: (u.content || []).map((k) => (isQ(k) ? mix(k) : k)) });
  const src = doc.content || [], out: PMNode[] = [];
  for (let i = 0; i < src.length;) {
    if (!isUnit(src[i])) { out.push(src[i++]); continue; }
    const run: PMNode[] = [];
    const type = unitType(src[i]);
    while (i < src.length && isUnit(src[i]) && unitType(src[i]) === type) run.push(src[i++]);
    // Khối khóa vị trí đứng yên, các khối còn lại đổi chỗ cho nhau.
    const free = run.filter((u) => !u.attrs?.lockPos);
    const moved = o.questions ? shuffled(free, rand) : free;
    let j = 0;
    out.push(...run.map((u) => (u.attrs?.lockPos ? u : moved[j++])).map(mixUnit));
  }
  const keys: Key[] = [];
  labelQuestions(out, (q, label) => {
    const kids = q.content || [];
    const base = { label, orig: String(q.attrs?._orig ?? '') };
    if (q.attrs?.qtype === 'mcq') { const i = kids.filter((k) => k.type === 'qOption').findIndex((k) => k.attrs?.correct); keys.push({ ...base, type: 'mcq', ans: i < 0 ? '' : String.fromCharCode(65 + i) }); }
    else if (q.attrs?.qtype === 'tf') keys.push({ ...base, type: 'tf', ans: kids.filter((k) => k.type === 'qStatement').map((k) => k.attrs?.value || '-').join('') });
    else keys.push({ ...base, type: q.attrs?.qtype, ans: q.attrs?.ans || '' });
  });
  return { doc: { ...doc, content: out }, keys };
}
