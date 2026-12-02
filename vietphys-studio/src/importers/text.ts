// Tách đề dạng văn bản (chép từ Word, PDF, web) thành các câu hỏi vietphys.
import { question, p, inl } from '../templates.ts';
import type { PMNode } from '../types.ts';
import { reflowExamText, extractAnswerKey } from './reflow.ts';

const ANSWER_LINE = /^(?:đáp án|đáp số|chọn|key|ans(?:wer)?)\s*[:.]?\s*(.+)$/i;
const SOLUTION = /^(?:lời giải|hướng dẫn(?: giải)?|giải|solution)\s*[:.]?\s*(.*)$/i;
const STEM = /^(?:câu|bài|question)\s*(\d+)\s*[.:)]?\s*(.*)$/i;
const PART = /^(?:phần|part)\s+([ivx]+|\d+)\b/i;

interface Draft { num: number; stem: string[]; opts: { text: string; correct: boolean }[]; tf: { text: string; value: string }[]; ans: string; sol: string[]; level: string }

function splitOptions(line: string): { text: string; correct: boolean }[] | null {
  if (!/^\s*[*#]?\s*[A-D][.)]\s*/.test(line)) return null;
  const parts = line.split(/(?:^|\s{1,})(?=[*#]?[A-D][.)]\s)|\t+/).filter((s) => s.trim());
  const out: { text: string; correct: boolean }[] = [];
  for (const part of parts) {
    const m = /^\s*([*#]?)\s*[A-D][.)]\s*(.*)$/.exec(part);
    if (m) out.push({ text: m[2].trim(), correct: !!m[1] });
    else if (out.length) out[out.length - 1].text += ' ' + part.trim();
  }
  return out.length ? out : null;
}

export function parseExamText(raw: string): { nodes: PMNode[]; count: number } {
  // Đề dán vào thường dính liền một dòng: dàn lại trước, rồi lấy bảng đáp án cuối đề (1A 2C …) nếu có.
  const { key, text: src } = extractAnswerKey(reflowExamText(raw));
  const nodes: PMNode[] = [];
  let cur: Draft | null = null, mode: 'stem' | 'opts' | 'sol' = 'stem', count = 0;
  const flush = () => {
    if (!cur) return;
    const d = cur; cur = null; count++;
    const stem = d.stem.join('\n');
    const sol = d.sol.join('\n').trim();
    let node: PMNode;
    if (d.tf.length >= 2) {
      const vals = d.ans.match(/[ĐđSs]|đúng|sai/gi) || [];
      d.tf.forEach((t, i) => { if (!t.value && vals[i]) t.value = /^[đ]/i.test(vals[i]) ? 'Đ' : 'S'; });
      node = question('tf', { tf: d.tf.map((t) => [t.text, t.value]), sol, level: d.level });
    } else if (d.opts.length >= 2) {
      const letter = /^[A-D]/i.exec(d.ans.trim())?.[0].toUpperCase() || key.get(d.num);
      if (letter && !d.opts.some((o) => o.correct)) { const o = d.opts[letter.charCodeAt(0) - 65]; if (o) o.correct = true; }
      node = question('mcq', { opts: d.opts.map((o) => o.text), correct: d.opts.findIndex((o) => o.correct), sol, level: d.level });
    } else if (d.ans) node = question('short', { ans: d.ans, sol, level: d.level });
    else node = question('essay', { sol, level: d.level });
    node.content![0] = { type: 'qStem', content: stem.split('\n').filter((x, i) => x.trim() || i === 0).map((x) => p(x.trim())) };
    nodes.push(node);
  };
  for (const raw of src.replace(/\r/g, '').replace(/ /g, ' ').split('\n')) {
    const line = raw.trim();
    if (!line) continue;
    let m: RegExpExecArray | null;
    if (PART.test(line) && !STEM.test(line)) { flush(); nodes.push({ type: 'vpSection', content: inl(line) }); nodes.push({ type: 'vpInstructions', attrs: { reset: true }, content: inl('Thí sinh trả lời các câu hỏi sau.') }); continue; }
    if ((m = STEM.exec(line))) {
      flush();
      let text = m[2], level = '';
      const lv = /^[[(](nhận biết|thông hiểu|vận dụng cao|vận dụng|NB|TH|VDC|VD)[\])]\s*[.:]?\s*/i.exec(text);
      if (lv) { text = text.slice(lv[0].length); level = ({ nb: 'Nhận biết', th: 'Thông hiểu', vd: 'Vận dụng', vdc: 'Vận dụng cao' } as any)[lv[1].toLowerCase()] || lv[1][0].toUpperCase() + lv[1].slice(1).toLowerCase(); }
      cur = { num: Number(m[1]), stem: [text], opts: [], tf: [], ans: '', sol: [], level };
      mode = 'stem';
      continue;
    }
    if (!cur) { nodes.push(p(line)); continue; }
    if ((m = ANSWER_LINE.exec(line)) && (mode !== 'sol' || !cur.ans)) { cur.ans = m[1].trim().replace(/\.$/, ''); continue; }
    if ((m = SOLUTION.exec(line)) && mode !== 'sol') { mode = 'sol'; if (m[1]) cur.sol.push(m[1]); continue; }
    if (mode === 'sol') { cur.sol.push(line); continue; }
    const opts = splitOptions(line);
    if (opts) { cur.opts.push(...opts); mode = 'opts'; continue; }
    if ((m = /^([a-h])\s*[).]\s*(.*?)(?:\s*[[(]?\s*(đúng|sai|Đ|S)\s*[\])]?)?$/.exec(line)) && !cur.opts.length) {
      cur.tf.push({ text: m[2], value: m[3] ? (/^đ/i.test(m[3]) ? 'Đ' : 'S') : '' }); mode = 'opts'; continue;
    }
    if (mode === 'opts') {
      if (cur.opts.length) cur.opts[cur.opts.length - 1].text += ' ' + line;
      else if (cur.tf.length) cur.tf[cur.tf.length - 1].text += ' ' + line;
    } else cur.stem.push(line);
  }
  flush();
  return { nodes, count };
}
