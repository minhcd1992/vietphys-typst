// Trộn đề: đảo thứ tự câu trong từng phần và đảo phương án; trả về tài liệu mới và đáp án.
import type { PMNode } from './types.ts';

// Bộ sinh ngẫu nhiên có hạt giống: cùng mã đề luôn cho cùng một bản trộn.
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

export interface ShuffleOptions { questions: boolean; options: boolean; statements: boolean }

export function shuffleDoc(doc: PMNode, code: string, o: ShuffleOptions): { doc: PMNode; keys: { label: string; type: string; ans: string }[] } {
  let seed = 2166136261;
  for (const c of code) seed = Math.imul(seed ^ c.charCodeAt(0), 16777619);
  const rand = rng(seed);
  const mix = (q: PMNode): PMNode => {
    const kids = q.content || [];
    const type = q.attrs?.qtype === 'tf' ? 'qStatement' : 'qOption';
    const items = kids.filter((k) => k.type === type);
    if (!items.length || (type === 'qOption' ? !o.options || items.some(fixed) : !o.statements)) return q;
    const next = shuffled(items, rand);
    let i = 0;
    return { ...q, content: kids.map((k) => (k.type === type ? next[i++] : k)) };
  };
  const src = doc.content || [], out: PMNode[] = [];
  for (let i = 0; i < src.length;) {
    if (src[i].type !== 'vpQuestion') { out.push(src[i++]); continue; }
    const run: PMNode[] = [];
    const type = src[i].attrs?.qtype;
    while (i < src.length && src[i].type === 'vpQuestion' && src[i].attrs?.qtype === type) run.push(src[i++]);
    out.push(...(o.questions ? shuffled(run, rand) : run).map(mix));
  }
  // Nhãn câu theo phần (số câu đếm lại sau mỗi hướng dẫn có đặt lại số).
  let part = 1, num = 0;
  const labels: string[] = [];
  for (const n of out) {
    if (n.type === 'vpInstructions' && n.attrs?.reset && num) { part++; num = 0; }
    if (n.type === 'vpQuestion') labels.push(`${part}.${++num}`);
  }
  const keys = out.filter((n) => n.type === 'vpQuestion').map((q, qi) => {
    const label = part > 1 ? labels[qi] : String(qi + 1);
    const kids = q.content || [];
    if (q.attrs?.qtype === 'mcq') { const i = kids.filter((k) => k.type === 'qOption').findIndex((k) => k.attrs?.correct); return { label, type: 'mcq', ans: i < 0 ? '' : String.fromCharCode(65 + i) }; }
    if (q.attrs?.qtype === 'tf') return { label, type: 'tf', ans: kids.filter((k) => k.type === 'qStatement').map((k) => k.attrs?.value || '-').join('') };
    return { label, type: q.attrs?.qtype, ans: q.attrs?.ans || '' };
  });
  return { doc: { ...doc, content: out }, keys };
}
