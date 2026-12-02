// Ma trận đề: thống kê câu hỏi theo chủ đề, dạng câu, mức độ; so với yêu cầu do giáo viên đặt.
import { fold } from './bank.ts';
import type { BankItem, PMNode } from './types.ts';

export interface MatrixRow { topic: string; qtype: string; level: string; count: number; points: string }
export interface DocQ { topic: string; qtype: string; level: string; points: number | null; bankId: string | null; index: number }

const num = (s?: string | null) => { const m = /(\d+(?:[.,]\d+)?)/.exec(String(s || '')); return m ? Number(m[1].replace(',', '.')) : null; };

// Mọi câu hỏi của tài liệu (cả câu trong nhóm), chủ đề lấy từ câu hoặc từ nhãn trong kho.
export function docQuestions(doc: PMNode, items: BankItem[]): DocQ[] {
  const out: DocQ[] = [];
  (doc.content || []).forEach((n, index) => {
    const qs = n.type === 'vpQuestion' ? [n] : n.type === 'vpGroup' ? (n.content || []).filter((c) => c.type === 'vpQuestion') : [];
    for (const q of qs) {
      const a: any = q.attrs || {};
      const it = a.bankId ? items.find((x) => x.id === a.bankId) : undefined;
      out.push({ topic: a.topic || it?.meta.topic || '', qtype: a.qtype, level: a.level || it?.meta.level || '', points: num(a.points || it?.meta.points), bankId: a.bankId || null, index });
    }
  });
  return out;
}

export const matches = (r: MatrixRow, q: { topic: string; qtype: string; level: string }) =>
  (!r.topic || fold(r.topic).trim() === fold(q.topic).trim()) && (!r.qtype || r.qtype === q.qtype) && (!r.level || r.level === q.level);

export function rowStatus(r: MatrixRow, qs: DocQ[]) {
  const have = qs.filter((q) => matches(r, q)).length;
  return { have, diff: have - (r.count || 0) };
}

const QT: Record<string, string> = { mcq: 'trắc nghiệm', tf: 'đúng/sai', short: 'trả lời ngắn', essay: 'tự luận' };
export const rowName = (r: MatrixRow) => [r.topic || 'Mọi chủ đề', r.qtype ? QT[r.qtype] : '', r.level ? r.level.toLowerCase() : ''].filter(Boolean).join(', ');

// Câu nhắc thiếu/thừa, ví dụ "Tụ điện, tự luận, vận dụng: còn thiếu 1 câu".
export function matrixMessages(rows: MatrixRow[], qs: DocQ[]): string[] {
  return rows.filter((r) => r.count > 0).map((r) => {
    const { have, diff } = rowStatus(r, qs);
    return diff < 0 ? `${rowName(r)}: còn thiếu ${-diff} câu (có ${have}/${r.count})` : diff > 0 ? `${rowName(r)}: thừa ${diff} câu (có ${have}/${r.count})` : '';
  }).filter(Boolean);
}

// Câu trong kho hợp yêu cầu, chưa có trong tài liệu; ưu tiên đã duyệt rồi mới sửa gần đây.
export function suggestions(r: MatrixRow, items: BankItem[], used: Set<string>): BankItem[] {
  const rank = (x: BankItem) => (x.meta.status === 'duyet' ? 0 : x.meta.status === 'nhap' ? 1 : 2);
  return items.filter((x) => x.kind === 'vpQuestion' && !used.has(x.id) && matches(r, { topic: x.meta.topic, qtype: x.qtype || '', level: x.meta.level || '' }))
    .sort((a, b) => rank(a) - rank(b) || b.updated - a.updated);
}
