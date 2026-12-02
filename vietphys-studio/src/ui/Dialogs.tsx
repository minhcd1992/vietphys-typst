// Các hộp thoại: hình, nhập đề, trộn đề, mã Typst, tìm và thay.
import { useEffect, useMemo, useRef, useState } from 'react';
import { ChevronDown, ChevronUp, Code2, Image as ImageIcon, PenTool, X } from 'lucide-react';
import type { Editor } from '@tiptap/react';
import { SearchQuery, findNext, findPrev, replaceAll, replaceNext, setSearchState } from 'prosemirror-search';
import { FIGURES } from '../figures.ts';
import { blockUi, FigurePreview } from '../editor/nodes.tsx';
import { assets } from '../store.ts';
import { parseExamText } from '../importers/text.ts';
import type { PMNode } from '../types.ts';

export function Modal({ title, onClose, children, cls, footer }: { title: string; onClose: () => void; children: React.ReactNode; cls?: string; footer?: React.ReactNode }) {
  useEffect(() => {
    const k = (e: KeyboardEvent) => { if (e.key === 'Escape') { e.stopPropagation(); onClose(); } };
    window.addEventListener('keydown', k, true);
    return () => window.removeEventListener('keydown', k, true);
  }, []);
  return (
    <div className="modal-back" onMouseDown={(e) => e.target === e.currentTarget && onClose()}>
      <div className={'modal ' + (cls || '')}>
        <header><h3>{title}</h3><button className="icon" onClick={onClose}><X size={18} /></button></header>
        <div className="modal-body">{children}</div>
        {footer && <footer>{footer}</footer>}
      </div>
    </div>
  );
}

export async function pickImages(multi = false): Promise<string[]> {
  const r = await window.vps.openDialog({ filters: [{ name: 'Ảnh', extensions: ['png', 'jpg', 'jpeg', 'svg', 'webp', 'gif'] }], multi });
  const files: string[] = !r ? [] : Array.isArray(r) ? r : [r];
  return Promise.all(files.map(async (f) => assets.add(await window.vps.readFile(f, 'base64'), f.split('.').pop()!)));
}
export async function addImageFile(file: File): Promise<string> {
  const b64 = await new Promise<string>((res) => { const r = new FileReader(); r.onload = () => res(String(r.result).split(',')[1]); r.readAsDataURL(file); });
  return assets.add(b64, (file.type.split('/')[1] || 'png').replace('svg+xml', 'svg'));
}

// ---------- Hình ----------
interface FigItem { id: string; group: string; name: string; kind: 'draw' | 'cetz'; code: string; thumb?: string; shapes?: any[]; config?: any; origin?: string }
let drawItems: FigItem[] | null = null; // hình mẫu DrawCetz, chỉ nạp khi mở hộp hình
const VP: FigItem[] = FIGURES.map((f) => ({ ...f, group: 'vp-draw (sửa bằng mã)', kind: 'cetz', thumb: `./figs/${f.id}.svg` }));
const plain = (t: string) => t.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/gi, 'd').toLowerCase();

export function FigureDialog({ initial, forQuestion, onDone, onClose }: { initial: any; forQuestion?: boolean; onDone: (f: any) => void; onClose: () => void }) {
  const editing = !!(initial.asset || initial.code);
  const [f, setF] = useState<any>(editing || initial.kind === 'typst' ? { scale: 1, width: 60, ...initial } : null);
  const [items, setItems] = useState<FigItem[]>(drawItems || []);
  const [mine, setMine] = useState<FigItem[]>([]);
  const [group, setGroup] = useState('Tất cả'), [find, setFind] = useState('');
  useEffect(() => {
    window.vps.library.list('figures').then((l) => setMine(l.map((x) => ({ ...x, group: 'Của tôi' }))));
    if (!drawItems) import('../drawfigs.generated.json').then((m) => { drawItems = (m.default as any[]).map((x) => ({ ...x, thumb: `./drawfigs/${x.id}.png` })); setItems(drawItems); });
  }, []);
  const all = [...mine, ...items, ...VP];
  const groups = ['Tất cả', ...new Set(all.map((x) => x.group))];
  const shown = all.filter((x) => (group === 'Tất cả' || x.group === group) && plain(x.name).includes(plain(find.trim())));
  const pick = (x: FigItem) => setF({ kind: x.kind, code: x.code, shapes: x.shapes || null, config: x.config || null, scale: 1, width: 60, asset: null, natural: false });
  const finish = (d: any) => { onDone(d); onClose(); };
  const draw = (from: any) => blockUi.draw?.(from, finish);
  const ready = f && (f.kind === 'image' ? !!f.asset : !!f.code?.trim());
  const done = () => finish({ kind: f.kind, asset: f.asset || null, code: f.code || null, scale: f.scale || 1, width: f.width || 60, natural: !!f.natural && f.asset === initial.asset, shapes: f.kind === 'draw' ? f.shapes || null : null, config: f.kind === 'draw' ? f.config || null : null });
  const fromFile = async (file: File) => setF({ kind: 'image', asset: await addImageFile(file), width: 60, scale: 1 });
  return (
    <Modal title={forQuestion ? 'Hình kèm câu hỏi' : 'Hình'} cls="figure-dialog" onClose={onClose}
      footer={<><button onClick={onClose}>Hủy</button><button className="primary" disabled={!ready} onClick={done}>{editing ? 'Dùng hình này' : 'Chèn'}</button></>}>
      <div className="fd-top">
        <button className="big" onClick={() => draw({})}><PenTool size={18} />Vẽ mới</button>
        <button className="big" onClick={async () => { const [a] = await pickImages(); if (a) setF({ kind: 'image', asset: a, width: 60, scale: 1 }); }}
          onDragOver={(e) => e.preventDefault()} onDrop={(e) => { e.preventDefault(); if (e.dataTransfer.files[0]) fromFile(e.dataTransfer.files[0]); }}><ImageIcon size={18} />Ảnh từ máy</button>
        <button className="big" onClick={() => setF({ kind: 'typst', code: f?.kind === 'typst' ? f.code : '', scale: 1, width: 60 })}><Code2 size={18} />Mã Typst</button>
        <input value={find} placeholder="Tìm hình mẫu" onChange={(e) => setFind(e.target.value)} onKeyDown={(e) => e.stopPropagation()} />
      </div>
      <div className="fd-main">
        <div className="fd-lib">
          <div className="fd-groups">{groups.map((g) => <button key={g} className={g === group ? 'on' : ''} onClick={() => setGroup(g)}>{g}</button>)}</div>
          <div className="fd-grid">{shown.map((x) => <div key={x.group + x.id} className="fd-item"><button className={f && f.code === x.code ? 'on' : ''} title={x.name} onClick={() => pick(x)} onDoubleClick={() => finish({ kind: x.kind, code: x.code, shapes: x.shapes || null, config: x.config || null, scale: 1, width: 60, asset: null, natural: false })}>
            {x.thumb ? <img src={x.thumb} alt="" loading="lazy" /> : <span className="fd-live"><FigurePreview fig={x as any} /></span>}<em>{x.name}</em><small className={x.kind}>{x.kind === 'draw' ? 'kéo sửa' : 'sửa bằng mã'}</small></button>
            {x.origin && x.origin !== 'bundled' && <button className="icon del" title="Xóa khỏi thư viện" onClick={async () => { await window.vps.library.remove('figures', x.id); setMine(mine.filter((y) => y.id !== x.id)); }}><X size={13} /></button>}</div>)}</div>
        </div>
        <div className="fd-edit">
          {!f ? <div className="fd-preview hint"><span>Chọn một hình mẫu bên trái, hoặc bấm “Vẽ mới”.</span></div> : <>
            {(f.kind === 'cetz' || f.kind === 'typst') && <textarea value={f.code || ''} spellCheck={false} onKeyDown={(e) => e.stopPropagation()} onChange={(e) => setF({ ...f, code: e.target.value })} placeholder={f.kind === 'typst' ? '#align(center)[Mã Typst bất kì]' : ''} />}
            <div className="fd-preview">{ready ? <FigurePreview fig={f.kind === 'image' ? { ...f, width: 100 } : f} /> : null}</div>
            {(f.kind === 'cetz' || f.kind === 'draw') && <label className="range">Cỡ hình <input type="range" min={0.4} max={2} step={0.05} value={f.scale || 1} onChange={(e) => setF({ ...f, scale: Number(e.target.value) })} /> {Math.round((f.scale || 1) * 100)}%</label>}
            {f.kind === 'draw' && <button className="edit" onClick={() => draw(f)}><PenTool size={15} />Sửa trên bảng vẽ</button>}
          </>}
        </div>
      </div>
    </Modal>
  );
}

// ---------- Nhập đề từ văn bản ----------
const SAMPLE = `Câu 1. [NB] Đơn vị của tần số góc là
A. rad/s.  B. Hz.  C. s.  *D. rad.
Lời giải: ...

Câu 2. Cho các phát biểu sau:
a) Li độ biến thiên điều hòa. (Đ)
b) Gia tốc không đổi. (S)`;
export function ImportTextDialog({ onInsert, onClose }: { onInsert: (nodes: PMNode[]) => void; onClose: () => void }) {
  const [text, setText] = useState('');
  const r = useMemo(() => parseExamText(text), [text]);
  const kinds = r.nodes.filter((n) => n.type === 'vpQuestion').reduce<Record<string, number>>((a, n) => { const k = n.attrs!.qtype; a[k] = (a[k] || 0) + 1; return a; }, {});
  return (
    <Modal title="Nhập đề từ văn bản" cls="import-dialog" onClose={onClose}
      footer={<><span className="note">{r.count ? `${r.count} câu: ${[['mcq', 'trắc nghiệm'], ['tf', 'đúng/sai'], ['short', 'trả lời ngắn'], ['essay', 'tự luận']].filter(([k]) => kinds[k]).map(([k, l]) => kinds[k] + ' ' + l).join(', ')}` : 'Chưa nhận ra câu nào'}</span><button onClick={onClose}>Hủy</button><button className="primary" disabled={!r.count} onClick={() => { onInsert(r.nodes); onClose(); }}>Chèn vào tài liệu</button></>}>
      <p className="note">Dán đề chép từ Word, PDF hoặc web. App tự nhận “Câu 1.”, phương án A–D, ý a)–d), “Đáp án:”, “Lời giải:”. Phương án đúng có thể đánh dấu * phía trước, hoặc dán bảng “Đáp án: 1A 2C …” ở cuối; công thức LaTeX/Typst đặt trong $…$. Đề dính liền một dòng cũng tách được.</p>
      <textarea className="big" autoFocus value={text} onChange={(e) => setText(e.target.value)} placeholder={SAMPLE} spellCheck={false} />
    </Modal>
  );
}

// ---------- Trộn đề ----------
export function ShuffleDialog({ count, onRun, onClose }: { count: number; onRun: (codes: string[], o: { questions: boolean; options: boolean; statements: boolean }, withWord: boolean) => Promise<void>; onClose: () => void }) {
  const [codes, setCodes] = useState('101, 102, 103, 104');
  const [o, setO] = useState({ questions: true, options: true, statements: false });
  const [word, setWord] = useState(false);
  const [busy, setBusy] = useState(false);
  const list = codes.split(/[\s,;]+/).filter(Boolean);
  return (
    <Modal title="Trộn đề" cls="shuffle-dialog" onClose={onClose}
      footer={<><span className="note">{count} câu hỏi</span><button onClick={onClose}>Hủy</button><button className="primary" disabled={!list.length || !count || busy} onClick={async () => { setBusy(true); await onRun(list, o, word); setBusy(false); onClose(); }}>{busy ? 'Đang xuất…' : `Xuất ${list.length} mã đề`}</button></>}>
      <div className="fields">
        <div className="field full"><label>Các mã đề</label><input value={codes} onChange={(e) => setCodes(e.target.value)} autoFocus /></div>
        {([['questions', 'Đảo thứ tự câu trong từng phần'], ['options', 'Đảo phương án A – D'], ['statements', 'Đảo ý a – d của câu Đúng/Sai']] as const).map(([k, l]) => <label className="check-row" key={k}><input type="checkbox" checked={o[k]} onChange={(e) => setO({ ...o, [k]: e.target.checked })} />{l}</label>)}
        <label className="check-row"><input type="checkbox" checked={word} onChange={(e) => setWord(e.target.checked)} />Xuất kèm bản Word</label>
      </div>
      <p className="note">Mỗi mã đề ra một PDF, cùng bảng đáp án tổng hợp (CSV, mở được bằng Excel). Câu có phương án kiểu “Cả A và B” được giữ nguyên thứ tự phương án. Cùng một mã luôn cho cùng một bản trộn.</p>
    </Modal>
  );
}

// ---------- Mã Typst ----------
export function CodeDialog({ source, onClose, onSave }: { source: string; onClose: () => void; onSave: () => void }) {
  const [copied, setCopied] = useState(false);
  return (
    <Modal title="Mã Typst của tài liệu" cls="code-dialog" onClose={onClose}
      footer={<><button onClick={() => { navigator.clipboard.writeText(source); setCopied(true); }}>{copied ? 'Đã chép' : 'Chép'}</button><button className="primary" onClick={onSave}>Lưu tệp .typ</button></>}>
      <pre>{source}</pre>
    </Modal>
  );
}

// ---------- Tìm và thay ----------
export function FindBar({ editor, onClose }: { editor: Editor; onClose: () => void }) {
  const [find, setFind] = useState(''), [rep, setRep] = useState(''), [cs, setCs] = useState(false);
  const ref = useRef<HTMLInputElement>(null);
  useEffect(() => { ref.current?.focus(); ref.current?.select(); }, []);
  useEffect(() => {
    editor.view.dispatch(setSearchState(editor.state.tr, new SearchQuery({ search: find, replace: rep, caseSensitive: cs })));
  }, [find, rep, cs]);
  const close = () => { editor.view.dispatch(setSearchState(editor.state.tr, new SearchQuery({ search: '' }))); editor.commands.focus(); onClose(); };
  const run = (cmd: any) => { cmd(editor.state, editor.view.dispatch); setTimeout(() => document.querySelector('.ProseMirror-active-search-match')?.scrollIntoView({ block: 'center' }), 0); };
  return (
    <div className="find-bar" onKeyDown={(e) => { e.stopPropagation(); if (e.key === 'Escape') close(); }}>
      <input ref={ref} value={find} placeholder="Tìm" onChange={(e) => setFind(e.target.value)} onKeyDown={(e) => { if (e.key === 'Enter') run(e.shiftKey ? findPrev : findNext); }} />
      <button className="icon" onClick={() => run(findPrev)} title="Trước"><ChevronUp size={16} /></button>
      <button className="icon" onClick={() => run(findNext)} title="Sau"><ChevronDown size={16} /></button>
      <button className={'icon' + (cs ? ' on' : '')} title="Phân biệt hoa thường" onClick={() => setCs(!cs)}>Aa</button>
      <input value={rep} placeholder="Thay bằng" onChange={(e) => setRep(e.target.value)} onKeyDown={(e) => { if (e.key === 'Enter') run(replaceNext); }} />
      <button onClick={() => run(replaceNext)}>Thay</button>
      <button onClick={() => run(replaceAll)}>Thay hết</button>
      <button className="icon" onClick={close}><X size={16} /></button>
    </div>
  );
}
