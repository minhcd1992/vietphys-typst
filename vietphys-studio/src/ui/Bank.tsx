// Kho học liệu: bảng tìm và chèn câu (khung trái), hộp thoại lưu vào kho, nhãn liên kết kho trên từng khối.
import { useMemo, useState } from 'react';
import { Archive, ArchiveRestore, Check, Plus, Search, Trash2 } from 'lucide-react';
import { bank, emptyMeta, fold, KIND_LABEL, QTYPE_LABEL, similarity, STATUS, stemText, useBank } from '../bank.ts';
import { LEVELS } from '../editor/nodes.tsx';
import type { BankItem, BankMeta, PMNode } from '../types.ts';
import { Modal } from './Dialogs.tsx';

const ago = (t: number) => new Date(t).toLocaleDateString('vi-VN');

// ---------- Bảng kho ở khung trái ----------
export function BankPanel({ usedIds, onInsert, onEdit }: { usedIds: Set<string>; onInsert: (items: BankItem[]) => void; onEdit: (item: BankItem) => void }) {
  const all = useBank();
  const [q, setQ] = useState('');
  const [f, setF] = useState({ qtype: '', level: '', status: '', grade: '', unused: false });
  const [sel, setSel] = useState<Set<string>>(new Set());
  const [open, setOpen] = useState<string | null>(null);
  const grades = useMemo(() => [...new Set(all.map((x) => x.meta.grade).filter(Boolean))].sort(), [all]);
  const list = useMemo(() => {
    const words = fold(q).split(/\s+/).filter(Boolean);
    return all.filter((it) => {
      if (f.qtype && (it.qtype || it.kind) !== f.qtype) return false;
      if (f.level && it.meta.level !== f.level) return false;
      if (f.status && it.meta.status !== f.status) return false;
      if (f.grade && it.meta.grade !== f.grade) return false;
      if (f.unused && usedIds.has(it.id)) return false;
      const hay = fold([it.text, it.meta.topic, it.meta.lesson, it.meta.source, it.meta.note].join(' '));
      return words.every((w) => hay.includes(w));
    }).sort((a, b) => b.updated - a.updated);
  }, [all, q, f, usedIds]);
  const toggle = (id: string) => setSel((s) => { const n = new Set(s); if (n.has(id)) n.delete(id); else n.add(id); return n; });
  const set = (k: keyof typeof f, v: any) => setF({ ...f, [k]: v });
  return (
    <div className="bank">
      <label className="pj-search"><Search size={13} /><input placeholder="Tìm (gõ không dấu cũng được)…" value={q} onChange={(e) => setQ(e.target.value)} /></label>
      <div className="bank-filters">
        <select value={f.qtype} onChange={(e) => set('qtype', e.target.value)}><option value="">Mọi loại</option>{Object.entries(QTYPE_LABEL).map(([v, l]) => <option key={v} value={v}>{l}</option>)}<option value="vpExample">Ví dụ</option><option value="vpBox">Khối nội dung</option></select>
        <select value={f.level} onChange={(e) => set('level', e.target.value)}><option value="">Mọi mức</option>{LEVELS.map((l) => <option key={l}>{l}</option>)}</select>
        <select value={f.status} onChange={(e) => set('status', e.target.value)}><option value="">Mọi trạng thái</option>{Object.entries(STATUS).map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select>
        {grades.length > 0 && <select value={f.grade} onChange={(e) => set('grade', e.target.value)}><option value="">Mọi lớp</option>{grades.map((g) => <option key={g}>{g}</option>)}</select>}
        <label className="check-row"><input type="checkbox" checked={f.unused} onChange={(e) => set('unused', e.target.checked)} />Chưa dùng ở tài liệu này</label>
      </div>
      <div className="bank-list">
        {list.map((it) => <div key={it.id} className={'bank-item' + (sel.has(it.id) ? ' on' : '') + (usedIds.has(it.id) ? ' used' : '')}>
          <input type="checkbox" checked={sel.has(it.id)} onChange={() => toggle(it.id)} />
          <button className="bi-main" onClick={() => setOpen(open === it.id ? null : it.id)} onDoubleClick={() => onInsert([it])} title="Bấm để xem; bấm đúp để chèn">
            <span className="bi-text">{it.text.slice(0, open === it.id ? 600 : 110) || '(trống)'}</span>
            <span className="bi-tags">
              <em>{it.qtype ? QTYPE_LABEL[it.qtype] : KIND_LABEL[it.kind] || it.kind}</em>
              {it.meta.level && <em>{it.meta.level}</em>}
              <em className={'st-' + it.meta.status}>{STATUS[it.meta.status]}</em>
              {it.meta.topic && <em>{it.meta.topic}</em>}
              {it.meta.grade && <em>Lớp {it.meta.grade}</em>}
              {usedIds.has(it.id) && <em className="in-doc">đã có trong tài liệu</em>}
            </span>
            {open === it.id && <span className="bi-more">
              {it.meta.lesson && <>Bài: {it.meta.lesson} · </>}{it.meta.source && <>Nguồn: {it.meta.source} · </>}Phiên bản {it.rev} · sửa {ago(it.updated)}{it.origin === 'repo' ? ' · kho chung' : ''}
              {it.meta.note && <><br />Ghi chú: {it.meta.note}</>}
              {it.uses.length > 0 && <><br />Đã dùng ở: {it.uses.slice(0, 4).map((u) => u.doc.split(/[\\/]/).pop()).join(', ')}{it.uses.length > 4 ? '…' : ''}</>}
            </span>}
          </button>
          {open === it.id && <span className="bi-tools">
            <button onClick={() => onInsert([it])}><Plus size={13} />Chèn</button>
            <button onClick={() => onEdit(it)}>Sửa nhãn</button>
            <button className="icon" title="Xóa khỏi kho" onClick={async () => { if (await window.vps.message({ type: 'question', message: 'Xóa câu này khỏi kho học liệu?', detail: 'Các tài liệu đã chèn câu vẫn giữ bản của chúng.', buttons: ['Giữ lại', 'Xóa'], defaultId: 0, cancelId: 0 }) === 1) bank.remove(it.id); }}><Trash2 size={13} /></button>
          </span>}
        </div>)}
        {!list.length && <p className="note" style={{ padding: '0 10px' }}>{all.length ? 'Không có mục nào khớp.' : 'Kho đang trống. Bấm nút kho trên thanh của một câu hỏi để lưu câu vào kho.'}</p>}
      </div>
      <div className="bank-foot">
        <span>{list.length}/{all.length} mục</span>
        <button className="primary" disabled={!sel.size} onClick={() => { onInsert(all.filter((x) => sel.has(x.id))); setSel(new Set()); }}><Plus size={13} />Chèn {sel.size || ''} mục</button>
      </div>
    </div>
  );
}

// ---------- Hộp thoại lưu vào kho / sửa nhãn ----------
export function BankSaveDialog({ block, item, library, onClose, onSaved }: {
  block: { node: PMNode; clean: PMNode; assets: Record<string, string> } | null; item: BankItem | null; library: string; onClose: () => void;
  onSaved: (saved: BankItem, mode: 'new' | 'update' | 'meta') => void;
}) {
  const node = block?.node || null;
  const a: any = node?.attrs || {};
  const linked = item && node; // khối đã gắn với một mục trong kho
  const [meta, setMeta] = useState<BankMeta>(() => ({ ...emptyMeta(), ...(item?.meta || {}), ...(!item ? { level: a.level || null, source: a.source || '', points: a.points || '' } : {}) }));
  const [mode, setMode] = useState<'new' | 'update'>(linked ? 'update' : 'new');
  const [shared, setShared] = useState(false);
  const all = useBank();
  const text = node ? stemText(node) : item?.text || '';
  // Câu gần trùng trong kho (trừ chính nó).
  const dups = useMemo(() => (node ? all.filter((x) => x.id !== item?.id && similarity(x.text, text) >= 0.75).slice(0, 3) : []), [all, text]);
  const up = (k: keyof BankMeta) => (e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement | HTMLTextAreaElement>) => setMeta({ ...meta, [k]: e.target.value || (k === 'level' ? null : '') });
  const save = async () => {
    if (!node) { const s = await bank.save({ ...item!, meta, bumpRev: false }); onSaved(s, 'meta'); return; }
    const base = { kind: node.type, qtype: node.type === 'vpQuestion' ? a.qtype : null, meta, text };
    const s = mode === 'update' && item ? await bank.save({ ...item, ...base, node: block!.clean, assets: block!.assets }) : await bank.save({ ...base, node: block!.clean, assets: block!.assets, uses: [] }, shared);
    onSaved(s, mode === 'update' ? 'update' : 'new');
  };
  return (
    <Modal title={node ? (linked ? 'Cập nhật kho học liệu' : 'Lưu vào kho học liệu') : 'Sửa nhãn trong kho'} onClose={onClose}
      footer={<><button onClick={onClose}>Hủy</button><button className="primary" onClick={save}><Check size={14} />{node ? (mode === 'update' ? 'Cập nhật kho' : 'Lưu vào kho') : 'Lưu nhãn'}</button></>}>
      {text && <p className="bank-preview">{text.slice(0, 260)}{text.length > 260 ? '…' : ''}</p>}
      {linked && <div className="field full">
        <label className="check-row"><input type="radio" checked={mode === 'update'} onChange={() => setMode('update')} />Cập nhật mục đã có trong kho (phiên bản {item!.rev} → {item!.rev + 1}). Tài liệu khác đang dùng mục này sẽ được báo "có bản mới".</label>
        <label className="check-row"><input type="radio" checked={mode === 'new'} onChange={() => setMode('new')} />Lưu thành một mục mới</label>
      </div>}
      {dups.length > 0 && mode === 'new' && <div className="bank-dup"><b>Kho đã có câu gần giống:</b>{dups.map((d) => <div key={d.id}>• {d.text.slice(0, 120)}… ({STATUS[d.meta.status]}, sửa {ago(d.updated)})</div>)}</div>}
      <div className="bank-form">
        <div className="field"><label>Chủ đề</label><input autoFocus value={meta.topic} onChange={up('topic')} placeholder="Ví dụ: Tụ điện" /></div>
        <div className="field"><label>Lớp</label><input value={meta.grade} onChange={up('grade')} placeholder="11" /></div>
        <div className="field"><label>Bài học</label><input value={meta.lesson} onChange={up('lesson')} /></div>
        <div className="field"><label>Mức độ</label><select value={meta.level || ''} onChange={up('level')}><option value="">—</option>{LEVELS.map((l) => <option key={l}>{l}</option>)}</select></div>
        <div className="field"><label>Trạng thái</label><select value={meta.status} onChange={up('status')}>{Object.entries(STATUS).map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></div>
        <div className="field"><label>Điểm</label><input value={meta.points} onChange={up('points')} placeholder="0,25" /></div>
        <div className="field"><label>Nguồn</label><input value={meta.source} onChange={up('source')} /></div>
        <div className="field full"><label>Ghi chú sau khi dùng</label><textarea rows={2} value={meta.note} onChange={up('note')} placeholder="Ví dụ: lớp 11A nhiều em nhầm dấu điện tích" /></div>
      </div>
      {node && !linked && library && <label className="check-row" style={{ marginTop: 8 }}><input type="checkbox" checked={shared} onChange={(e) => setShared(e.target.checked)} />Lưu vào kho chung (trong repo, dùng chung cho tổ)</label>}
    </Modal>
  );
}

// ---------- Nhãn kho trên thanh của câu hỏi, ví dụ, khối ----------
export const bankUi: { save: ((pos: number) => void) | null; pull: ((pos: number) => void) | null } = { save: null, pull: null };
export function BankBadge({ id, rev, getPos }: { id: string | null; rev: number | null; getPos: () => number | undefined }) {
  const all = useBank();
  const it = id ? all.find((x) => x.id === id) : undefined;
  const keep = (e: React.MouseEvent) => e.preventDefault();
  if (!id) return <button onMouseDown={keep} title="Lưu vào kho học liệu" onClick={() => bankUi.save?.(getPos()!)}><Archive size={14} /></button>;
  if (!it) return <span className="bank-badge gone" title="Mục này không còn trong kho">kho: đã xóa</span>;
  const newer = it.rev > (rev || 0);
  return <span className={'bank-badge' + (newer ? ' newer' : '')} title={newer ? `Kho có phiên bản ${it.rev}, tài liệu đang dùng phiên bản ${rev}` : `Đang dùng phiên bản ${rev} của kho`}>
    <button onMouseDown={keep} onClick={() => bankUi.save?.(getPos()!)}>{newer ? 'kho có bản mới' : 'kho'}</button>
    {newer && <button onMouseDown={keep} title="Lấy bản trong kho thay cho bản trong tài liệu" onClick={() => bankUi.pull?.(getPos()!)}><ArchiveRestore size={13} /></button>}
  </span>;
}
