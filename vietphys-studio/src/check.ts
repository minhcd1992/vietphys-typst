// Kiểm tra tài liệu trước khi in: lỗi chắc chắn (thiếu đáp án, phương án trùng…) tách riêng với mục nên xem lại.
import { fold, plainText } from './bank.ts';
import { docQuestions, matrixMessages } from './matrix.ts';
import type { BankItem, GenState, PMNode } from './types.ts';

export interface Issue { level: 'loi' | 'xem'; text: string; index: number | null }
export interface CheckResult { issues: Issue[]; summary: string[] }

const parsePoints = (s?: string | null): number | null => {
  const m = /(\d+(?:[.,]\d+)?)/.exec(String(s || ''));
  return m ? Number(m[1].replace(',', '.')) : null;
};
const blank = (n?: PMNode) => !n || !plainText(n).trim() && !JSON.stringify(n).includes('"figure"') && !JSON.stringify(n).includes('"mathBlock"');

export function checkDoc(doc: PMNode, state: GenState, bankItems: BankItem[], compileErrors: { message: string; index: number | null }[]): CheckResult {
  const issues: Issue[] = [];
  const nodes = doc.content || [];
  let q = 0, part = 1;
  const count: Record<string, number> = {};
  let points = 0, withPoints = 0, essays = 0, noSol = 0, firstNoSol: number | null = null, teacherOnly = 0;
  const label = () => (part > 1 ? `Câu ${part}.${q}` : `Câu ${q}`);
  nodes.forEach((n, index) => {
    const a: any = n.attrs || {};
    if (n.type === 'vpInstructions' && a.reset && q) { part++; q = 0; }
    if (n.type === 'vpBox' && a.show === 'teacher') teacherOnly++;
    if (n.type === 'figure' && a.kind === 'image' && !a.asset) issues.push({ level: 'loi', text: 'Hình chưa có ảnh', index });
    if (a.bankId) {
      const it = bankItems.find((x) => x.id === a.bankId);
      if (it && it.rev > (a.bankRev || 0)) issues.push({ level: 'xem', text: `Kho học liệu có bản mới hơn của khối này (phiên bản ${it.rev})`, index });
    }
    if (n.type === 'vpExample') {
      const sol = (n.content || []).find((c) => c.type === 'exSolution');
      if (blank(sol)) issues.push({ level: 'xem', text: `Ví dụ ${a.num || ''} chưa có lời giải`.replace('  ', ' '), index });
      return;
    }
    if (n.type === 'vpGroup') {
      const lead = (n.content || []).find((c) => c.type === 'groupLead');
      if (blank(lead)) issues.push({ level: 'loi', text: 'Nhóm câu chưa có đoạn dẫn chung', index });
      (n.content || []).filter((c) => c.type === 'vpQuestion').forEach((c) => checkQ(c, index));
      return;
    }
    if (n.type === 'vpQuestion') checkQ(n, index);
  });
  function checkQ(n: PMNode, index: number) {
    const a: any = n.attrs || {};
    q++;
    count[a.qtype] = (count[a.qtype] || 0) + 1;
    const kids = n.content || [];
    const stem = kids.find((c) => c.type === 'qStem');
    if (blank(stem)) issues.push({ level: 'loi', text: `${label()}: đề bài trống`, index });
    if (a.qtype === 'mcq') {
      const opts = kids.filter((c) => c.type === 'qOption');
      if (!opts.some((o) => o.attrs?.correct)) issues.push({ level: 'loi', text: `${label()}: chưa chọn đáp án đúng`, index });
      const empty = opts.filter((o) => blank(o)).length;
      if (empty) issues.push({ level: 'loi', text: `${label()}: ${empty} phương án trống`, index });
      const seen = new Map<string, number>();
      opts.forEach((o, i) => {
        const t = fold(plainText(o)).replace(/\s+/g, ' ').trim();
        if (!t) return;
        if (seen.has(t)) issues.push({ level: 'loi', text: `${label()}: phương án ${String.fromCharCode(65 + seen.get(t)!)} và ${String.fromCharCode(65 + i)} trùng nhau`, index });
        else seen.set(t, i);
      });
      if (opts.length < 2) issues.push({ level: 'loi', text: `${label()}: cần ít nhất hai phương án`, index });
    }
    if (a.qtype === 'tf') {
      const st = kids.filter((c) => c.type === 'qStatement');
      const miss = st.filter((s) => !s.attrs?.value).length;
      if (miss) issues.push({ level: 'loi', text: `${label()}: ${miss} phát biểu chưa chọn Đ/S`, index });
    }
    if (a.qtype === 'short') {
      if (!String(a.ans || '').trim()) issues.push({ level: 'loi', text: `${label()}: chưa có đáp số`, index });
      else if ([...String(a.ans)].length > (a.boxes || 4)) issues.push({ level: 'xem', text: `${label()}: đáp số dài hơn số ô (${a.boxes || 4})`, index });
    }
    if (a.qtype === 'essay') {
      essays++;
      const p = parsePoints(a.points);
      if (p != null) { points += p; withPoints++; }
    }
    if (blank(kids.find((c) => c.type === 'qSolution'))) { noSol++; if (firstNoSol == null) firstNoSol = index; }
  }
  if (essays && withPoints && withPoints < essays) issues.push({ level: 'xem', text: `${essays - withPoints}/${essays} câu tự luận chưa ghi điểm`, index: null });
  if (noSol) issues.push({ level: 'xem', text: `${noSol} câu chưa có lời giải (bản giáo viên sẽ thiếu)`, index: firstNoSol });
  for (const e of compileErrors) issues.push({ level: 'loi', text: 'Lỗi dựng trang: ' + e.message, index: e.index });
  for (const m of matrixMessages(state.matrix || [], docQuestions(doc, bankItems))) issues.push({ level: 'xem', text: 'Ma trận đề: ' + m, index: null });
  if (!String(state.docTitle || '').trim()) issues.push({ level: 'xem', text: 'Tài liệu chưa có tiêu đề (Bố cục → Tùy chọn → Trang và chữ)', index: null });

  const QT: Record<string, string> = { mcq: 'trắc nghiệm', tf: 'đúng/sai', short: 'trả lời ngắn', essay: 'tự luận' };
  const summary = [
    `${Object.keys(count).length ? Object.entries(count).map(([k, v]) => `${v} ${QT[k] || k}`).join(', ') : 'Chưa có câu hỏi'}`,
    ...(withPoints ? [`Tổng điểm tự luận đã ghi: ${points.toLocaleString('vi-VN')}`] : []),
    ...(teacherOnly ? [`${teacherOnly} khối chỉ hiện ở bản giáo viên (không có trong bản học sinh)`] : []),
  ];
  return { issues, summary };
}
