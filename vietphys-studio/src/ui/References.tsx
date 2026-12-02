// Hộp thoại của thẻ Tham chiếu (như References của Word): tham chiếu chéo, trích dẫn + quản lý nguồn, chú thích hình/bảng.
import { useMemo, useState } from 'react';
import type { Editor } from '@tiptap/react';
import { NodeSelection } from '@tiptap/pm/state';
import { Modal } from './Dialogs.tsx';
import { assets } from '../store.ts';
import { collectTargets, kindName, parseBib, slug, STYLES, type BibEntry, type Target } from '../editor/refs.ts';

const PREFIX: Record<Target['kind'], string> = { heading: 'muc', figure: 'hinh', table: 'bang', equation: 'ct' };
const utf8 = (b64: string) => { try { return decodeURIComponent(escape(atob(b64))); } catch { return ''; } };
const b64 = (s: string) => btoa(unescape(encodeURIComponent(s)));

// Khối tài liệu tham khảo đầu tiên trong bài (nơi giữ tệp .bib và kiểu trích dẫn).
export function findBib(editor: Editor): { pos: number; attrs: any } | null {
  let r: { pos: number; attrs: any } | null = null;
  editor.state.doc.descendants((n, pos) => { if (!r && n.type.name === 'bibliography') r = { pos, attrs: n.attrs }; return !r; });
  return r;
}
export const bibEntries = (editor: Editor): BibEntry[] => { const b = findBib(editor); return b?.attrs.asset ? parseBib(utf8(assets.get(b.attrs.asset) || '')) : []; };

// Đặt tệp .bib cho tài liệu: sửa khối tài liệu tham khảo đang có, chưa có thì thêm ở cuối bài.
export async function setBibText(editor: Editor, text: string): Promise<string> {
  const name = await assets.add(b64(text), 'bib');
  const b = findBib(editor);
  if (b) editor.view.dispatch(editor.state.tr.setNodeMarkup(b.pos, undefined, { ...b.attrs, asset: name }));
  else {
    const end = editor.state.doc.content.size;
    editor.view.dispatch(editor.state.tr.insert(end, editor.schema.nodes.bibliography.create({ asset: name })));
  }
  return name;
}
export async function loadBibFile(editor: Editor): Promise<boolean> {
  const f = await window.vps.openDialog({ filters: [{ name: 'BibTeX', extensions: ['bib'] }] });
  if (!f) return false;
  // Gộp với nguồn đã có (gõ tay hoặc nạp trước); mục trùng khoá thì lấy bản trong tệp mới.
  const add = await window.vps.readFile(f, 'utf8');
  const b = findBib(editor);
  const old = b?.attrs.asset ? utf8(assets.get(b.attrs.asset) || '') : '';
  const keys = new Set(parseBib(add).map((e) => e.key));
  const kept = old.split(/(?=@\w+\s*\{)/).filter((chunk) => { const m = /^@(\w+)\s*\{\s*([^,\s]+)/.exec(chunk.trim()); return chunk.trim() && !(m && keys.has(m[2])); }).join('');
  await setBibText(editor, (kept.trim() ? kept.trimEnd() + '\n\n' : '') + add);
  return true;
}
export function setBibStyle(editor: Editor, style: string) {
  let tr = editor.state.tr;
  editor.state.doc.descendants((n, pos) => { if (n.type.name === 'bibliography') tr = tr.setNodeMarkup(pos, undefined, { ...n.attrs, style }); });
  if (tr.docChanged) editor.view.dispatch(tr);
}

// Gắn nhãn cho khối được tham chiếu (nếu chưa có), không trùng với nhãn khác.
function ensureLabel(editor: Editor, t: Target): string {
  if (t.label) return t.label;
  const used = new Set(collectTargets(editor.state.doc).map((x) => x.label));
  let base = slug(PREFIX[t.kind], t.text), lb = base, i = 2;
  while (used.has(lb)) lb = base + '-' + i++;
  const n = editor.state.doc.nodeAt(t.pos)!;
  editor.view.dispatch(editor.state.tr.setNodeMarkup(t.pos, undefined, { ...n.attrs, label: lb }));
  return lb;
}

// ---------- Tham chiếu chéo ----------
export function XrefDialog({ editor, onClose }: { editor: Editor; onClose: () => void }) {
  const all = useMemo(() => collectTargets(editor.state.doc), []);
  const kinds = (['heading', 'figure', 'table', 'equation'] as const).filter((k) => all.some((t) => t.kind === k));
  const [kind, setKind] = useState<Target['kind']>(kinds[0] || 'heading');
  const [form, setForm] = useState<'normal' | 'page'>('normal');
  const list = all.filter((t) => t.kind === kind);
  const [pick, setPick] = useState(0);
  const insert = () => {
    const t = list[pick];
    if (!t) return;
    const target = ensureLabel(editor, t);
    const text = t.kind === 'heading' ? t.text : t.kind === 'equation' ? '(' + (pick + 1) + ')' : kindName(t.kind) + ' ' + (pick + 1);
    editor.chain().focus().insertContent({ type: 'xref', attrs: { target, text, form, kind: t.kind } }).insertContent(' ').run();
    onClose();
  };
  return <Modal title="Tham chiếu chéo" cls="xref-dialog" onClose={onClose} footer={<><span className="note">Số thứ tự tự cập nhật khi thêm, bớt, đổi chỗ hình, bảng, mục.</span><button onClick={onClose}>Hủy</button><button className="primary" disabled={!list[pick]} onClick={insert}>Chèn</button></>}>
    {!all.length ? <p className="note">Chưa có gì để tham chiếu. Tham chiếu được tới: tiêu đề mục, hình có chú thích, bảng có chú thích (Tham chiếu → Thêm chú thích), công thức riêng dòng.</p> : <>
      <div className="fields">
        <div className="field"><label>Loại</label><select value={kind} onChange={(e) => { setKind(e.target.value as any); setPick(0); }}>{kinds.map((k) => <option key={k} value={k}>{kindName(k)}</option>)}</select></div>
        <div className="field"><label>Chèn dạng</label><select value={form} onChange={(e) => setForm(e.target.value as any)}><option value="normal">{kind === 'heading' ? 'Số mục (hoặc tên mục)' : 'Nhãn và số, ví dụ "' + kindName(kind) + ' 2"'}</option><option value="page">Số trang</option></select></div>
      </div>
      <div className="xref-list">{list.map((t, i) => <button key={t.pos} className={i === pick ? 'on' : ''} onClick={() => setPick(i)} onDoubleClick={() => { setPick(i); setTimeout(insert); }} style={{ paddingLeft: 10 + ((t.level || 1) - 1) * 16 }}>
        <b>{t.kind === 'heading' ? '' : kindName(t.kind) + ' ' + (i + 1) + ': '}</b>{t.text}{t.label && <small>{t.label}</small>}</button>)}</div>
    </>}
  </Modal>;
}

// ---------- Trích dẫn + quản lý nguồn ----------
const SOURCE_TYPES: [string, string, string[]][] = [
  ['book', 'Sách', ['publisher', 'address', 'edition']],
  ['article', 'Bài báo tạp chí', ['journal', 'volume', 'number', 'pages', 'doi']],
  ['inproceedings', 'Bài hội thảo', ['booktitle', 'pages', 'publisher']],
  ['thesis', 'Luận văn, luận án', ['school', 'type']],
  ['online', 'Trang web', ['url', 'urldate']],
  ['misc', 'Khác', ['howpublished', 'note']],
];
const FIELD_VI: Record<string, string> = { publisher: 'Nhà xuất bản', address: 'Nơi xuất bản', edition: 'Lần tái bản', journal: 'Tạp chí', volume: 'Tập', number: 'Số', pages: 'Trang (vd 12--20)', doi: 'DOI', booktitle: 'Tên kỉ yếu', school: 'Trường', type: 'Loại (Luận văn thạc sĩ…)', url: 'Địa chỉ web', urldate: 'Ngày truy cập (2026-11-30)', howpublished: 'Hình thức', note: 'Ghi chú' };

export function CiteDialog({ editor, onClose, manage }: { editor: Editor; onClose: () => void; manage?: boolean }) {
  const [rev, setRev] = useState(0);
  const entries = useMemo(() => bibEntries(editor), [rev]);
  const [sel, setSel] = useState<string[]>([]);
  const [sup, setSup] = useState('');
  const [q, setQ] = useState('');
  const [adding, setAdding] = useState(!!manage);
  const [src, setSrc] = useState<Record<string, string>>({ type: 'book' });
  const shown = entries.filter((e) => !q || (e.key + e.author + e.title + e.year).toLowerCase().includes(q.toLowerCase()));
  const toggle = (k: string) => setSel((s) => (s.includes(k) ? s.filter((x) => x !== k) : [...s, k]));
  const insert = () => { editor.chain().focus().insertContent({ type: 'cite', attrs: { keys: sel, supplement: sup.trim() } }).insertContent(' ').run(); onClose(); };
  const addSource = async () => {
    // Tên người Việt giữ nguyên thứ tự: bọc từng tên trong {…} để BibTeX không đảo họ/tên.
    const authors = (src.author || '').split(/;|\n/).map((x) => x.trim()).filter(Boolean);
    const first = authors[0] ? slug('', authors[0].split(/\s+/).pop() || '').slice(1) : 'nguon';
    const used = new Set(entries.map((e) => e.key));
    let key = first + (src.year || ''), i = 1;
    while (used.has(key)) key = first + (src.year || '') + String.fromCharCode(97 + i++);
    const t = SOURCE_TYPES.find((x) => x[0] === src.type)!;
    const lines = [['author', authors.map((a) => (/,/.test(a) ? a : `{${a}}`)).join(' and ')], ['title', src.title], ['year', src.year], ...t[2].map((f) => [f, src[f]])]
      .filter(([, v]) => v && String(v).trim()).map(([k, v]) => `  ${k} = {${String(v).trim()}},`);
    const old = (() => { const b = findBib(editor); return b?.attrs.asset ? utf8(assets.get(b.attrs.asset) || '') : ''; })();
    await setBibText(editor, (old.trim() ? old.trimEnd() + '\n\n' : '') + `@${src.type}{${key},\n${lines.join('\n')}\n}\n`);
    setSrc({ type: src.type }); setAdding(false); setSel((s) => [...s, key]); setRev((r) => r + 1);
  };
  const ty = SOURCE_TYPES.find((x) => x[0] === src.type)!;
  return <Modal title={adding ? 'Thêm nguồn tài liệu' : 'Chèn trích dẫn'} cls="cite-dialog" onClose={onClose}
    footer={adding
      ? <><button onClick={() => (entries.length ? setAdding(false) : onClose())}>Hủy</button><button className="primary" disabled={!src.title?.trim()} onClick={addSource}>Thêm nguồn</button></>
      : <><button onClick={async () => { if (await loadBibFile(editor)) setRev((r) => r + 1); }}>Nạp tệp .bib…</button><button onClick={() => setAdding(true)}>Thêm nguồn…</button><span className="spacer" style={{ flex: 1 }} /><button onClick={onClose}>Hủy</button><button className="primary" disabled={!sel.length} onClick={insert}>Chèn</button></>}>
    {adding ? <div className="fields">
      <div className="field"><label>Loại nguồn</label><select value={src.type} onChange={(e) => setSrc({ ...src, type: e.target.value })}>{SOURCE_TYPES.map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select></div>
      <div className="field"><label>Năm</label><input value={src.year || ''} onChange={(e) => setSrc({ ...src, year: e.target.value })} /></div>
      <div className="field full"><label>Tác giả (nhiều người cách nhau bằng dấu ;)</label><input autoFocus placeholder="Nguyễn Văn An; Trần Thị Bình" value={src.author || ''} onChange={(e) => setSrc({ ...src, author: e.target.value })} /></div>
      <div className="field full"><label>Tên tài liệu</label><input value={src.title || ''} onChange={(e) => setSrc({ ...src, title: e.target.value })} /></div>
      {ty[2].map((f) => <div key={f} className="field"><label>{FIELD_VI[f]}</label><input value={src[f] || ''} onChange={(e) => setSrc({ ...src, [f]: e.target.value })} /></div>)}
      <p className="note full" style={{ gridColumn: '1 / -1' }}>Nguồn được lưu vào tệp .bib của tài liệu; danh mục tài liệu tham khảo tự trình bày theo kiểu đã chọn (APA, IEEE…).</p>
    </div> : !entries.length ? <p className="note">Tài liệu chưa có nguồn nào. Bấm <b>Nạp tệp .bib…</b> (xuất từ Zotero, Mendeley, Google Scholar) hoặc <b>Thêm nguồn…</b> để gõ tay.</p> : <>
      <input className="cite-search" placeholder="Tìm theo tác giả, tên, năm…" value={q} onChange={(e) => setQ(e.target.value)} />
      <div className="cite-list">{shown.map((e) => <label key={e.key} className={sel.includes(e.key) ? 'on' : ''}><input type="checkbox" checked={sel.includes(e.key)} onChange={() => toggle(e.key)} />
        <span><b>{e.author || '(không rõ tác giả)'}</b>{e.year && ' (' + e.year + ')'}<br /><i>{e.title}</i></span><small>{e.key}</small></label>)}</div>
      <div className="field" style={{ marginTop: 10 }}><label>Kèm vị trí (không bắt buộc)</label><input placeholder="tr. 12" value={sup} onChange={(e) => setSup(e.target.value)} /></div>
    </>}
  </Modal>;
}

// ---------- Thêm chú thích cho hình / bảng / công thức đang chọn ----------
export function captionTarget(editor: Editor): { pos: number; kind: 'figure' | 'table' | 'equation'; node: any } | null {
  const s = editor.state.selection;
  if (s instanceof NodeSelection && /^(figure|mathBlock|table)$/.test(s.node.type.name)) return { pos: s.from, kind: s.node.type.name === 'mathBlock' ? 'equation' : (s.node.type.name as any), node: s.node };
  const $f = s.$from;
  for (let d = $f.depth; d > 0; d--) if ($f.node(d).type.name === 'table') return { pos: $f.before(d), kind: 'table', node: $f.node(d) };
  return null;
}
export function CaptionDialog({ editor, onClose }: { editor: Editor; onClose: () => void }) {
  const t = captionTarget(editor)!;
  const [text, setText] = useState(t.node.attrs.caption || '');
  const done = () => {
    const n = editor.state.doc.nodeAt(t.pos)!;
    const label = n.attrs.label || (() => { const used = new Set(collectTargets(editor.state.doc).map((x) => x.label)); let b = slug(PREFIX[t.kind], text || 'cong-thuc'), l = b, i = 2; while (used.has(l)) l = b + '-' + i++; return l; })();
    editor.view.dispatch(editor.state.tr.setNodeMarkup(t.pos, undefined, { ...n.attrs, ...(t.kind === 'equation' ? {} : { caption: text.trim() || null }), label, ...(t.kind === 'figure' ? { numbered: true } : {}) }));
    editor.commands.focus();
    onClose();
  };
  const vi = { figure: 'Hình', table: 'Bảng', equation: 'Công thức' }[t.kind];
  return <Modal title="Thêm chú thích" onClose={onClose} footer={<><button onClick={onClose}>Hủy</button><button className="primary" onClick={done}>Đồng ý</button></>}>
    {t.kind === 'equation'
      ? <p className="note">Công thức sẽ được đánh số (1), (2)… ở lề phải và có thể tham chiếu chéo tới.</p>
      : <div className="field full"><label>Chú thích (Typst tự ghi “{vi} N:” phía trước{t.kind === 'table' ? ', đặt trên bảng' : ', đặt dưới hình'})</label><input autoFocus value={text} onChange={(e) => setText(e.target.value)} onKeyDown={(e) => { if (e.key === 'Enter') done(); }} /></div>}
  </Modal>;
}

export { STYLES };
