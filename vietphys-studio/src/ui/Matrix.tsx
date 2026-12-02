// Hộp thoại ma trận đề: thống kê đề hiện tại và đối chiếu với yêu cầu; thiếu câu thì gợi ý từ kho học liệu.
import { Fragment, useMemo, useState } from 'react';
import { Plus, Trash2 } from 'lucide-react';
import { QTYPE_LABEL, STATUS, useBank } from '../bank.ts';
import { LEVELS } from '../editor/nodes.tsx';
import { docQuestions, rowName, rowStatus, suggestions, type MatrixRow } from '../matrix.ts';
import type { BankItem, GenState, PMNode } from '../types.ts';
import { Modal } from './Dialogs.tsx';
import type { Patch } from './Options.tsx';

export function MatrixDialog({ doc, state, patch, onInsert, onClose }: { doc: PMNode; state: GenState; patch: Patch; onInsert: (items: BankItem[]) => void; onClose: () => void }) {
  const items = useBank();
  const qs = useMemo(() => docQuestions(doc, items), [doc, items]);
  const used = useMemo(() => new Set(qs.map((q) => q.bankId).filter(Boolean) as string[]), [qs]);
  const rows: MatrixRow[] = state.matrix || [];
  const setRows = (fn: (r: MatrixRow[]) => MatrixRow[]) => patch((s) => { s.matrix = fn([...(s.matrix || [])]); });
  const [open, setOpen] = useState<number | null>(null);
  const [pick, setPick] = useState<Set<string>>(new Set());

  // Bảng thống kê: chủ đề × mức độ.
  const topics = [...new Set(qs.map((q) => q.topic || '(chưa gắn chủ đề)'))].sort();
  const levels = [...LEVELS, ''];
  const cell = (t: string, l: string) => qs.filter((q) => (q.topic || '(chưa gắn chủ đề)') === t && q.level === l).length;
  const points = qs.reduce((s, q) => s + (q.points || 0), 0);
  const topicList = [...new Set([...qs.map((q) => q.topic), ...items.map((x) => x.meta.topic)].filter(Boolean))].sort();
  const upd = (i: number, k: keyof MatrixRow, v: any) => setRows((r) => { r[i] = { ...r[i], [k]: k === 'count' ? Math.max(0, Number(v) || 0) : v }; return r; });

  return (
    <Modal title="Ma trận đề" onClose={onClose} footer={<button className="primary" onClick={onClose}>Đóng</button>}>
      <div className="matrix">
        <h4>Đề hiện tại: {qs.length} câu{points ? `, tổng điểm đã ghi ${points.toLocaleString('vi-VN')}` : ''}</h4>
        {qs.length > 0 ? <table className="mx-stat">
          <thead><tr><th>Chủ đề</th>{levels.map((l) => <th key={l}>{l || 'Chưa có mức'}</th>)}<th>Tổng</th></tr></thead>
          <tbody>{topics.map((t) => <tr key={t}><td>{t}</td>{levels.map((l) => <td key={l} className={cell(t, l) ? '' : 'zero'}>{cell(t, l) || '·'}</td>)}<td><b>{qs.filter((q) => (q.topic || '(chưa gắn chủ đề)') === t).length}</b></td></tr>)}
            <tr className="sum"><td>Tổng</td>{levels.map((l) => <td key={l}>{qs.filter((q) => q.level === l).length}</td>)}<td>{qs.length}</td></tr></tbody>
        </table> : <p className="note">Tài liệu chưa có câu hỏi.</p>}
        <p className="note">Chủ đề và mức độ của câu lấy từ bảng Thuộc tính (bên phải) hoặc từ nhãn trong kho học liệu.</p>

        <h4>Yêu cầu của ma trận</h4>
        <table className="mx-req">
          <thead><tr><th>Chủ đề</th><th>Dạng câu</th><th>Mức độ</th><th>Số câu</th><th>Điểm/câu</th><th>Hiện có</th><th /></tr></thead>
          <tbody>{rows.map((r, i) => {
            const st = rowStatus(r, qs);
            const sug = suggestions(r, items, used);
            return <Fragment key={i}>
              <tr>
                <td><input list="mx-topics" value={r.topic} onChange={(e) => upd(i, 'topic', e.target.value)} placeholder="mọi chủ đề" /></td>
                <td><select value={r.qtype} onChange={(e) => upd(i, 'qtype', e.target.value)}><option value="">Mọi dạng</option>{Object.entries(QTYPE_LABEL).map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></td>
                <td><select value={r.level} onChange={(e) => upd(i, 'level', e.target.value)}><option value="">Mọi mức</option>{LEVELS.map((l) => <option key={l}>{l}</option>)}</select></td>
                <td><input type="number" min={0} value={r.count} onChange={(e) => upd(i, 'count', e.target.value)} /></td>
                <td><input value={r.points} onChange={(e) => upd(i, 'points', e.target.value)} placeholder="0,25" /></td>
                <td className={st.diff < 0 ? 'miss' : st.diff > 0 ? 'over' : 'ok'}>{st.have}/{r.count} {st.diff < 0 ? `thiếu ${-st.diff}` : st.diff > 0 ? `thừa ${st.diff}` : 'đủ'}</td>
                <td><button className="icon" title="Gợi ý câu từ kho" disabled={!sug.length} onClick={() => { setOpen(open === i ? null : i); setPick(new Set(sug.slice(0, Math.max(0, -st.diff)).map((x) => x.id))); }}>Kho ({sug.length})</button>
                  <button className="icon" title="Xóa dòng" onClick={() => setRows((x) => x.filter((_, k) => k !== i))}><Trash2 size={13} /></button></td>
              </tr>
              {open === i && <tr className="mx-sug"><td colSpan={7}>
                <div>{sug.map((x) => <label key={x.id} className="check-row"><input type="checkbox" checked={pick.has(x.id)} onChange={() => setPick((p) => { const n = new Set(p); if (n.has(x.id)) n.delete(x.id); else n.add(x.id); return n; })} />{x.text.slice(0, 110)} <em>({STATUS[x.meta.status]})</em></label>)}</div>
                <button className="primary" disabled={!pick.size} onClick={() => { onInsert(items.filter((x) => pick.has(x.id))); setOpen(null); setPick(new Set()); }}>Chèn {pick.size} câu tại vị trí con trỏ</button>
              </td></tr>}
            </Fragment>;
          })}</tbody>
        </table>
        <datalist id="mx-topics">{topicList.map((t) => <option key={t} value={t} />)}</datalist>
        <button onClick={() => setRows((r) => [...r, { topic: '', qtype: '', level: '', count: 1, points: '' }])}><Plus size={13} />Thêm dòng yêu cầu</button>
        {rows.length > 0 && <p className="note">Tổng theo yêu cầu: {rows.reduce((s, r) => s + (r.count || 0), 0)} câu. {rows.map((r) => { const st = rowStatus(r, qs); return st.diff < 0 ? `${rowName(r)} còn thiếu ${-st.diff} câu.` : ''; }).filter(Boolean).join(' ') || 'Đề đã đủ theo yêu cầu.'}</p>}
      </div>
    </Modal>
  );
}
