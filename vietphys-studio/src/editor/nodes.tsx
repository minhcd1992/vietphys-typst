// Các khối theo cấu trúc vietphys: chương, bài, hộp kiến thức, câu hỏi, hình…
import { Mark, Node, mergeAttributes } from '@tiptap/core';
import { NodeViewContent, NodeViewWrapper, ReactNodeViewRenderer, type NodeViewProps } from '@tiptap/react';
import { Fragment } from '@tiptap/pm/model';
import { TextSelection } from '@tiptap/pm/state';
import { useEffect, useRef, useState } from 'react';
import { AlignCenter, AlignLeft, AlignRight, ArrowDown, ArrowUp, Copy, ImagePlus, Pencil, Plus, Settings2, Trash2, X } from 'lucide-react';
import G from '../gen.ts';
import { CALLOUTS } from '../export/typst.ts';
import { assets } from '../store.ts';
import { mimeOf } from '../export/docx.ts';
import { Writer } from '../export/typst.ts';
import type { Figure } from '../types.ts';

// Giao diện đăng ký các hộp thoại dùng trong khối.
export const blockUi: {
  editFigure: ((f: Partial<Figure> & Record<string, any>, done: (f: any) => void, opts?: { forQuestion?: boolean }) => void) | null;
  draw: ((f: any, done: (f: any) => void) => void) | null;
} = { editFigure: null, draw: null };

const stop = (e: React.SyntheticEvent) => e.stopPropagation();
const keep = (e: React.MouseEvent) => e.preventDefault();

export function TextInput({ value, onChange, className, placeholder, title }: { value: string; onChange: (v: string) => void; className?: string; placeholder?: string; title?: string }) {
  const [v, setV] = useState(value);
  const typing = useRef(false);
  useEffect(() => { if (!typing.current) setV(value); }, [value]);
  return <input className={className} value={v ?? ''} placeholder={placeholder} title={title} spellCheck={false}
    onFocus={() => { typing.current = true; }} onBlur={() => { typing.current = false; }}
    onKeyDown={(e) => { if (e.key === 'Enter') (e.target as HTMLElement).blur(); e.stopPropagation(); }}
    onChange={(e) => { setV(e.target.value); onChange(e.target.value); }} />;
}

const simpleAttrs = (defs: Record<string, any>) => Object.fromEntries(Object.entries(defs).map(([k, d]) => [k, {
  default: d,
  parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-' + k.toLowerCase()); if (v == null) return d; try { return JSON.parse(v); } catch { return v; } },
  renderHTML: (a: any) => ({ ['data-' + k.toLowerCase()]: JSON.stringify(a[k]) }),
}]));

// ---------- Chương và bài ----------
const styleList = (t: Record<string, string>): [string, string][] => Object.entries(t).filter(([k]) => k !== 'none').map(([k, l]) => [k, l.replace(/\s*\(.*\)/, '')]);

function TitleView({ node, updateAttributes, deleteNode, selected }: NodeViewProps) {
  const chapter = node.type.name === 'vpChapter';
  const a = node.attrs;
  const set = (k: string) => (v: string) => updateAttributes({ [k]: v });
  return (
    <NodeViewWrapper className={(chapter ? 'vp-chapter' : 'vp-lesson') + (selected ? ' selected' : '')} data-drag-handle>
      <div className="vp-title-main" onKeyDown={stop}>
        <div className="vp-title-num">
          <TextInput className="bare label" value={chapter ? 'CHƯƠNG' : a.tabText} onChange={chapter ? () => {} : set('tabText')} title={chapter ? '' : 'Chữ trên tab'} />
          <TextInput className="bare num" value={a.num} onChange={set('num')} placeholder="tự động" title="Số (để trống = tự động)" />
        </div>
        <TextInput className="bare title" value={a.title} onChange={set('title')} placeholder={chapter ? 'Tên chương' : 'Tên bài học'} />
        {!chapter && <TextInput className="bare subtitle" value={a.subtitle} onChange={set('subtitle')} placeholder="Phụ đề (không bắt buộc)" />}
      </div>
      <div className="block-tools" contentEditable={false}>
        <select value={a.style} onChange={(e) => updateAttributes({ style: e.target.value })}>
          {styleList(chapter ? G.CHAPTER_STYLES : G.LESSON_STYLES).map(([v, l]) => <option key={v} value={v}>{l}</option>)}
        </select>
        <button onMouseDown={keep} onClick={() => deleteNode()} title="Xóa"><Trash2 size={14} /></button>
      </div>
    </NodeViewWrapper>
  );
}

export const VpChapter = Node.create({
  name: 'vpChapter', group: 'block', atom: true, draggable: true,
  addAttributes: () => simpleAttrs({ num: '', title: '', style: 'chap_modern' }),
  parseHTML: () => [{ tag: 'div[data-vp-chapter]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-chapter': '' })],
  renderText: ({ node }) => `Chương ${node.attrs.num}. ${node.attrs.title}`,
  addNodeView() { return ReactNodeViewRenderer(TitleView); },
});
export const VpLesson = Node.create({
  name: 'vpLesson', group: 'block', atom: true, draggable: true,
  addAttributes: () => simpleAttrs({ num: '', title: '', subtitle: '', style: 'less_modern', tabText: 'BÀI HỌC' }),
  parseHTML: () => [{ tag: 'div[data-vp-lesson]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-lesson': '' })],
  renderText: ({ node }) => `Bài ${node.attrs.num}. ${node.attrs.title}`,
  addNodeView() { return ReactNodeViewRenderer(TitleView); },
});

// ---------- Nhãn phần và hướng dẫn ----------
export const VpSection = Node.create({
  name: 'vpSection', group: 'block', content: 'inline*', defining: true,
  addAttributes: () => simpleAttrs({ variant: 'big', color: null }),
  parseHTML: () => [{ tag: 'div[data-vp-section]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-section': '', class: 'vp-section ' + node.attrs.variant, style: node.attrs.color ? 'color:' + node.attrs.color : '' }), 0],
});
export const VpInstructions = Node.create({
  name: 'vpInstructions', group: 'block', content: 'inline*', defining: true,
  addAttributes: () => simpleAttrs({ reset: true }),
  parseHTML: () => [{ tag: 'div[data-vp-instructions]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-instructions': '', class: 'vp-instructions' + (node.attrs.reset ? ' reset' : '') }), 0],
});

// ---------- Hộp kiến thức ----------
export const BOX_KINDS: [string, string][] = [['definition', 'Định nghĩa'], ['theorem', 'Định lí'], ['note', 'Ghi chú'], ['warning', 'Lưu ý'], ['sticky', 'Giấy nhớ'], ...Object.entries(CALLOUTS).map(([k, v]): [string, string] => [k, v.label])];
function BoxView({ node, updateAttributes, deleteNode }: NodeViewProps) {
  return (
    <NodeViewWrapper className={'vp-box kind-' + (CALLOUTS[node.attrs.kind] ? 'callout' : node.attrs.kind)} style={CALLOUTS[node.attrs.kind] ? { '--c': (node.attrs.color || CALLOUTS[node.attrs.kind].color) === 'theme' ? 'var(--theme)' : node.attrs.color || CALLOUTS[node.attrs.kind].color } as any : undefined}>
      <div className="vp-box-head" contentEditable={false} onKeyDown={stop}>
        <TextInput className="bare box-title" value={node.attrs.title} onChange={(v) => updateAttributes({ title: v })} placeholder="Tiêu đề hộp" />
        <span className="block-tools">
          {node.attrs.kind === 'callout' && <input type="color" title="Màu khung" value={node.attrs.color || CALLOUTS.callout.color} onChange={(e) => updateAttributes({ color: e.target.value.toUpperCase() })} />}
          <select value={node.attrs.kind} onChange={(e) => { const k = e.target.value, old = CALLOUTS[node.attrs.kind]?.title; updateAttributes({ kind: k, color: null, ...(CALLOUTS[k] && (!node.attrs.title || node.attrs.title === old) ? { title: CALLOUTS[k].title } : {}) }); }}>{BOX_KINDS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select>
          <button onMouseDown={keep} onClick={() => deleteNode()} title="Xóa hộp"><Trash2 size={14} /></button>
        </span>
      </div>
      <NodeViewContent className="vp-box-body" />
    </NodeViewWrapper>
  );
}
export const VpBox = Node.create({
  name: 'vpBox', group: 'block', content: 'flow+', defining: true, isolating: true,
  addAttributes: () => simpleAttrs({ kind: 'definition', title: '', color: null }),
  parseHTML: () => [{ tag: 'div[data-vp-box]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-box': '' }), 0],
  addNodeView() { return ReactNodeViewRenderer(BoxView); },
});

// ---------- Hình ----------
const snippetCache = new Map<string, { svg?: string; error?: string }>();
export const clearSnippets = () => snippetCache.clear();
export function useSnippet(f: Figure | null): { svg?: string; error?: string; loading?: boolean } {
  const key = f && f.kind !== 'image' ? JSON.stringify([f.kind, f.code, f.scale]) : '';
  const [r, setR] = useState<{ svg?: string; error?: string; loading?: boolean }>(() => snippetCache.get(key) || { loading: !!key });
  useEffect(() => {
    if (!key || !f) return;
    const hit = snippetCache.get(key);
    if (hit) { setR(hit); return; }
    setR((old) => ({ ...old, loading: true }));
    let alive = true;
    const t = setTimeout(async () => {
      const code = f.kind !== 'typst' ? '#' + new Writer({}).figureExpr(f) : `#block(width: 480pt)[\n${f.code || ''}\n]`;
      const res = await window.vps.typst.snippet({ code, assets: assets.all() });
      const val = res.ok ? { svg: 'data:image/svg+xml;utf8,' + encodeURIComponent(res.data!) } : { error: res.error };
      snippetCache.set(key, val);
      if (alive) setR(val);
    }, 250);
    return () => { alive = false; clearTimeout(t); };
  }, [key]);
  return r;
}

export function FigurePreview({ fig, fit }: { fig: Figure; fit?: boolean }) {
  const s = useSnippet(fig);
  if (fig.kind === 'image') {
    const b64 = fig.asset ? assets.get(fig.asset) : null;
    if (!b64) return <div className="fig-missing">Chưa có ảnh</div>;
    return <img src={`data:${mimeOf(fig.asset!)};base64,${b64}`} style={fig.natural ? { maxWidth: '100%' } : { width: fit ? '100%' : (fig.width || 60) + '%' }} draggable={false} alt="" />;
  }
  if (s.error) return <div className="fig-error">{s.error}</div>;
  if (!s.svg) return <div className="fig-missing">{s.loading ? 'Đang dựng hình…' : 'Hình trống'}</div>;
  return <img src={s.svg} style={{ maxWidth: '100%', zoom: 1.333 } as any} draggable={false} alt="" />;
}

function FigureView({ node, updateAttributes, deleteNode, selected }: NodeViewProps) {
  const a = node.attrs as any;
  const edit = () => (a.kind === 'draw' ? blockUi.draw : blockUi.editFigure)?.(a, (f: any) => updateAttributes(f));
  return (
    <NodeViewWrapper className={'vp-figure' + (selected ? ' selected' : '')} style={{ textAlign: a.align }} data-drag-handle onDoubleClick={edit}>
      {a.kind === 'typst' && <span className="code-badge" contentEditable={false}>Typst</span>}
      <FigurePreview fig={a} />
      <div className="block-tools" contentEditable={false}>
        {(a.kind === 'draw' || a.kind === 'cetz') && <label className="range" title="Cỡ hình"><input type="range" min={0.4} max={2} step={0.05} value={a.scale || 1} onChange={(e) => updateAttributes({ scale: Number(e.target.value) })} />{Math.round((a.scale || 1) * 100)}%</label>}
        {a.kind === 'image' && <label className="range" title="Độ rộng"><input type="range" min={10} max={100} step={5} value={a.width} onChange={(e) => updateAttributes({ width: Number(e.target.value), natural: false })} />{a.width}%</label>}
        {a.kind !== 'typst' && ([['left', AlignLeft, 'Căn trái'], ['center', AlignCenter, 'Căn giữa'], ['right', AlignRight, 'Căn phải']] as const).map(([v, Icon, t]) => <button key={v} className={a.align === v ? 'on' : ''} onMouseDown={keep} onClick={() => updateAttributes({ align: v })} title={t}><Icon size={14} /></button>)}
        <button onMouseDown={keep} onClick={edit} title="Sửa hình"><Pencil size={14} /></button>
        <button onMouseDown={keep} onClick={() => deleteNode()} title="Xóa"><Trash2 size={14} /></button>
      </div>
      {a.kind !== 'typst' && (selected || a.caption) && <div className="fig-caption" contentEditable={false} onKeyDown={stop}>
        {a.numbered && <b>Hình&nbsp;</b>}
        <TextInput className="bare" value={a.caption} onChange={(v) => updateAttributes({ caption: v })} placeholder="Chú thích hình" />
        {selected && <label title="Đánh số hình tự động"><input type="checkbox" checked={!!a.numbered} onChange={(e) => updateAttributes({ numbered: e.target.checked })} /> đánh số</label>}
      </div>}
    </NodeViewWrapper>
  );
}
export const FigureNode = Node.create({
  name: 'figure', group: 'block flow', atom: true, draggable: true,
  addAttributes: () => simpleAttrs({ kind: 'image', asset: null, code: null, width: 60, scale: 1, caption: '', numbered: false, align: 'center', natural: false, shapes: null, config: null }),
  parseHTML: () => [{ tag: 'div[data-vp-figure]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-figure': '' })],
  addNodeView() { return ReactNodeViewRenderer(FigureView); },
});

// ---------- Câu hỏi ----------
export const QTYPES: [string, string][] = [['mcq', 'Trắc nghiệm'], ['tf', 'Đúng / Sai'], ['short', 'Trả lời ngắn'], ['essay', 'Tự luận']];
export const LEVELS = ['Nhận biết', 'Thông hiểu', 'Vận dụng', 'Vận dụng cao'];

const para = () => ({ type: 'paragraph' });
export function questionJSON(qtype: string, attrs: any = {}) {
  const kids: any[] = [{ type: 'qStem', content: [para()] }];
  if (qtype === 'mcq') for (let i = 0; i < 4; i++) kids.push({ type: 'qOption', content: [para()] });
  if (qtype === 'tf') for (let i = 0; i < 4; i++) kids.push({ type: 'qStatement', content: [para()] });
  kids.push({ type: 'qSolution', content: [para()] });
  return { type: 'vpQuestion', attrs: { qtype, ...attrs }, content: kids };
}

// Đổi dạng câu, giữ lại đề, lời giải và nội dung các ý nếu có.
export function changeQuestionType(view: any, pos: number, qtype: string) {
  const node = view.state.doc.nodeAt(pos);
  if (!node || node.attrs.qtype === qtype) return;
  const s = view.state.schema;
  const stem: any[] = [], items: any[] = [], sol: any[] = [];
  node.forEach((c: any) => (c.type.name === 'qStem' ? stem : c.type.name === 'qSolution' ? sol : items).push(c));
  const out = [...stem];
  if (qtype === 'mcq' || qtype === 'tf') {
    const t = s.nodes[qtype === 'mcq' ? 'qOption' : 'qStatement'];
    const list = items.map((i) => t.create(null, i.content));
    while (list.length < 4) list.push(t.create(null, s.nodes.paragraph.create()));
    out.push(...list);
  }
  out.push(...(sol.length ? sol : [s.nodes.qSolution.create(null, s.nodes.paragraph.create())]));
  view.dispatch(view.state.tr.replaceWith(pos, pos + node.nodeSize, node.type.create({ ...node.attrs, qtype }, out)).scrollIntoView());
}

function QuestionView({ node, updateAttributes, deleteNode, editor, getPos, selected }: NodeViewProps) {
  const a = node.attrs as any;
  const [open, setOpen] = useState(false);
  const pos = () => getPos() as number;
  const move = (dir: -1 | 1) => {
    const p = pos(), { doc, tr } = editor.state;
    const i = doc.resolve(p).index();
    const other = i + dir;
    if (other < 0 || other >= doc.childCount) return;
    const sib = doc.child(other);
    const [from, to, frag] = dir < 0 ? [p - sib.nodeSize, p + node.nodeSize, [node, sib]] : [p, p + node.nodeSize + sib.nodeSize, [sib, node]];
    editor.view.dispatch(tr.replaceWith(from, to, Fragment.fromArray(frag as any)).scrollIntoView());
  };
  const duplicate = () => editor.view.dispatch(editor.state.tr.insert(pos() + node.nodeSize, node.copy(node.content)));
  const addItem = () => {
    const name = a.qtype === 'mcq' ? 'qOption' : 'qStatement';
    let at = pos() + 1;
    node.forEach((c, off) => { if (c.type.name !== 'qSolution') at = pos() + 1 + off + c.nodeSize; });
    const t = editor.schema.nodes[name].create(null, editor.schema.nodes.paragraph.create());
    const tr = editor.state.tr.insert(at, t);
    editor.view.dispatch(tr.setSelection(TextSelection.near(tr.doc.resolve(at + 2))));
    editor.view.focus();
  };
  let longest = 0, count = 0;
  node.forEach((c) => { if (c.type.name === 'qOption') { count++; let n = c.textContent.length; c.descendants((d) => { if (d.type.name === 'mathInline') n += Math.min(14, (d.attrs.latex || '').replace(/\\[a-z]+/gi, 'x').length); if (d.type.name === 'figure') n += 40; }); longest = Math.max(longest, n); } });
  const half = a.fig && a.imageScope === 'full' && a.imageSide !== 'bottom';
  const cols = longest <= (half ? 8 : 16) && count === 4 ? 4 : longest <= (half ? 20 : 40) ? 2 : 1;
  return (
    <NodeViewWrapper className={`vp-question type-${a.qtype} cols-${cols}` + (selected ? ' selected' : '') + (a.fig ? ` has-fig side-${a.imageSide} scope-${a.imageScope}` : '')} data-id={pos()}>
      <div className="q-bar" contentEditable={false} onKeyDown={stop}>
        <span className="q-grip" data-drag-handle title="Kéo để di chuyển">⋮⋮</span>
        <select value={a.qtype} onChange={(e) => changeQuestionType(editor.view, pos(), e.target.value)}>{QTYPES.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select>
        <select value={a.level || ''} onChange={(e) => updateAttributes({ level: e.target.value || null })} className={a.level ? '' : 'dim'}>
          <option value="">Mức độ</option>
          {LEVELS.map((l) => <option key={l}>{l}</option>)}
        </select>
        <TextInput className="q-source" value={a.source || ''} onChange={(v) => updateAttributes({ source: v || null })} placeholder="Nguồn" />
        {(a.qtype === 'short' || a.qtype === 'essay') && <TextInput className="q-ans" value={a.ans || ''} onChange={(v) => updateAttributes({ ans: v })} placeholder="Đáp số" />}
        <span className="spacer" />
        <button onMouseDown={keep} title="Ảnh / hình vẽ kèm câu hỏi" className={a.fig ? 'on' : ''}
          onClick={() => blockUi.editFigure?.(a.fig || { kind: 'cetz', code: '' }, (f) => updateAttributes({ fig: f }), { forQuestion: true })}><ImagePlus size={14} /></button>
        <button onMouseDown={keep} title="Tùy chọn câu" className={open ? 'on' : ''} onClick={() => setOpen(!open)}><Settings2 size={14} /></button>
        <button onMouseDown={keep} title="Lên" onClick={() => move(-1)}><ArrowUp size={14} /></button>
        <button onMouseDown={keep} title="Xuống" onClick={() => move(1)}><ArrowDown size={14} /></button>
        <button onMouseDown={keep} title="Nhân đôi" onClick={duplicate}><Copy size={14} /></button>
        <button onMouseDown={keep} title="Xóa câu" onClick={() => deleteNode()}><Trash2 size={14} /></button>
      </div>
      {open && <div className="q-opts" contentEditable={false} onKeyDown={stop}>
        <label>Dòng kẻ<input type="number" min={0} max={40} value={a.lines ?? ''} placeholder="tự động" onChange={(e) => updateAttributes({ lines: e.target.value === '' ? null : Number(e.target.value) })} /></label>
        {a.qtype === 'short' && <label>Số ô<input type="number" min={1} max={8} value={a.boxes} onChange={(e) => updateAttributes({ boxes: Number(e.target.value) || 4 })} /></label>}
        {a.qtype === 'essay' && <label>Điểm<TextInput value={a.points || ''} onChange={(v) => updateAttributes({ points: v || null })} placeholder="1,0 điểm" /></label>}
        <label>Tiền tố<TextInput value={a.prefix ?? ''} onChange={(v) => updateAttributes({ prefix: v || null })} placeholder="Câu" /></label>
        <label className="check"><input type="checkbox" checked={!!a.keepTogether} onChange={(e) => updateAttributes({ keepTogether: e.target.checked })} />Không ngắt trang</label>
        {a.fig && <>
          <label>Vị trí hình<select value={a.imageSide} onChange={(e) => updateAttributes({ imageSide: e.target.value })}><option value="right">Phải</option><option value="left">Trái</option><option value="bottom">Dưới đề</option></select></label>
          {a.imageSide !== 'bottom' && <>
            <label>Cỡ hình<input type="range" min={0.2} max={1.2} step={0.05} value={a.imageRatio} onChange={(e) => updateAttributes({ imageRatio: Number(e.target.value) })} /></label>
            <label className="check"><input type="checkbox" checked={a.imageScope === 'full'} onChange={(e) => updateAttributes({ imageScope: e.target.checked ? 'full' : 'stem' })} />Hình cạnh cả phương án</label>
          </>}
        </>}
      </div>}
      <div className="q-main">
        {a.fig && <div className="q-fig" contentEditable={false} style={a.imageSide === 'bottom' ? {} : { width: Math.round((a.imageRatio / (1 + a.imageRatio)) * 96) + '%' }}
          onDoubleClick={() => (a.fig.kind === 'draw' ? blockUi.draw?.(a.fig, (f) => updateAttributes({ fig: f })) : blockUi.editFigure?.(a.fig, (f) => updateAttributes({ fig: f }), { forQuestion: true }))}>
          <FigurePreview fig={a.fig} fit={a.imageSide !== 'bottom'} />
          <button className="q-fig-x" title="Bỏ hình" onMouseDown={keep} onClick={() => updateAttributes({ fig: null })}><X size={12} /></button>
        </div>}
        <NodeViewContent className="q-content" />
      </div>
      {a.qtype === 'short' && <div className="q-boxes" contentEditable={false}>{Array.from({ length: a.boxes || 4 }, (_, i) => <i key={i}>{[...String(a.ans || '')][i] || ''}</i>)}</div>}
      {(a.lines ?? (a.qtype === 'essay' ? 5 : 0)) > 0 && <div className="q-lines" contentEditable={false}>{Array.from({ length: a.lines ?? 5 }, (_, i) => <i key={i} />)}</div>}
      {(a.qtype === 'mcq' || a.qtype === 'tf') && <button className="q-add" contentEditable={false} onMouseDown={keep} onClick={addItem}><Plus size={12} /> {a.qtype === 'mcq' ? 'phương án' : 'phát biểu'}</button>}
    </NodeViewWrapper>
  );
}

export const VpQuestion = Node.create({
  name: 'vpQuestion', group: 'block', content: 'qStem (qOption+ | qStatement+)? qSolution', defining: true, isolating: true, draggable: true,
  addAttributes: () => simpleAttrs({ qtype: 'mcq', ans: '', level: null, source: null, points: null, lines: null, boxes: 4, prefix: null, keepTogether: false, fig: null, imageSide: 'right', imageRatio: 0.45, imageScope: 'stem' }),
  parseHTML: () => [{ tag: 'div[data-vp-question]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-question': '' }), 0],
  addNodeView() { return ReactNodeViewRenderer(QuestionView); },
  addKeyboardShortcuts() {
    // Enter trong phương án: sang phương án kế, hết thì thêm mới. Tab: sang ô kế tiếp.
    const step = (dir: 1 | -1, create: boolean) => {
      const { state, view } = this.editor;
      const { $from } = state.selection;
      let d = $from.depth;
      while (d > 0 && !/^q(Option|Statement|Stem|Solution)$/.test($from.node(d).type.name)) d--;
      if (!d) return false;
      const q = $from.node(d - 1), i = $from.index(d - 1), part = $from.node(d);
      const start = $from.start(d - 1);
      let at = start;
      const target = i + dir;
      if (create && dir > 0 && /^q(Option|Statement)$/.test(part.type.name) && q.child(i + 1).type.name === 'qSolution') {
        if (!part.textContent && part.childCount === 1 && part.firstChild!.childCount === 0) return false;
        const end = $from.after(d);
        const tr = state.tr.insert(end, part.type.create(null, state.schema.nodes.paragraph.create()));
        view.dispatch(tr.setSelection(TextSelection.near(tr.doc.resolve(end + 2))).scrollIntoView());
        return true;
      }
      if (target < 0 || target >= q.childCount) return false;
      for (let k = 0; k < target; k++) at += q.child(k).nodeSize;
      const near = TextSelection.near(state.doc.resolve(dir > 0 ? at + 1 : at + q.child(target).nodeSize - 1), dir);
      view.dispatch(state.tr.setSelection(near).scrollIntoView());
      return true;
    };
    const inItem = () => { const { $from } = this.editor.state.selection; for (let d = $from.depth; d > 0; d--) if (/^q(Option|Statement)$/.test($from.node(d).type.name)) return true; return false; };
    return {
      Enter: () => (inItem() ? step(1, true) || true : false),
      Tab: () => { if (this.editor.isActive('table') || this.editor.isActive('listItem')) return false; return step(1, false); },
      'Shift-Tab': () => { if (this.editor.isActive('table') || this.editor.isActive('listItem')) return false; return step(-1, false); },
      Backspace: () => {
        // Xóa phương án rỗng
        const { state, view } = this.editor;
        const { $from, empty } = state.selection;
        if (!empty || $from.parentOffset > 0) return false;
        for (let d = $from.depth; d > 0; d--) {
          const n = $from.node(d);
          if (/^q(Option|Statement)$/.test(n.type.name)) {
            if (n.textContent || n.childCount > 1 || n.firstChild!.childCount) return $from.index(d) === 0;
            const q = $from.node(d - 1);
            let k = 0; q.forEach((c) => { if (c.type === n.type) k++; });
            if (k <= 2) return true;
            const from = $from.before(d);
            const tr = state.tr.delete(from, from + n.nodeSize);
            view.dispatch(tr.setSelection(TextSelection.near(tr.doc.resolve(from), -1)).scrollIntoView());
            return true;
          }
        }
        return false;
      },
    };
  },
});

export const QStem = Node.create({
  name: 'qStem', content: 'flow+', defining: true, isolating: true, selectable: false,
  parseHTML: () => [{ tag: 'div[data-q-stem]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-q-stem': '', class: 'q-stem' }), 0],
});
export const QSolution = Node.create({
  name: 'qSolution', content: 'flow+', defining: true, isolating: true, selectable: false,
  parseHTML: () => [{ tag: 'div[data-q-solution]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-q-solution': '', class: 'q-solution' }), 0],
});
export const QOption = Node.create({
  name: 'qOption', content: '(paragraph | figure | mathBlock)+', defining: true, isolating: true, selectable: false,
  addAttributes: () => simpleAttrs({ correct: false }),
  parseHTML: () => [{ tag: 'div[data-q-option]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-q-option': '' }), 0],
  addNodeView() {
    return ({ node, editor, getPos }: any) => {
      const dom = document.createElement('div'), label = document.createElement('button'), contentDOM = document.createElement('div');
      label.contentEditable = 'false'; label.title = 'Bấm để chọn làm đáp án đúng';
      contentDOM.className = 'q-item-body';
      const paint = (n: any) => { dom.className = 'q-option' + (n.attrs.correct ? ' correct' : ''); };
      paint(node);
      dom.append(label, contentDOM);
      label.addEventListener('mousedown', (e) => {
        e.preventDefault();
        const pos = getPos(), { state } = editor, $p = state.doc.resolve(pos), q = $p.parent, was = state.doc.nodeAt(pos).attrs.correct;
        let tr = state.tr, at = $p.start();
        q.forEach((c: any) => { if (c.type.name === 'qOption') tr = tr.setNodeMarkup(at, undefined, { ...c.attrs, correct: at === pos && !was }); at += c.nodeSize; });
        editor.view.dispatch(tr);
      });
      return { dom, contentDOM, update(n: any) { if (n.type.name !== 'qOption') return false; paint(n); return true; }, ignoreMutation: (m: any) => m.type === 'attributes' || !contentDOM.contains(m.target) };
    };
  },
});
export const QStatement = Node.create({
  name: 'qStatement', content: '(paragraph | figure | mathBlock)+', defining: true, isolating: true, selectable: false,
  addAttributes: () => simpleAttrs({ value: '' }),
  parseHTML: () => [{ tag: 'div[data-q-statement]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-q-statement': '' }), 0],
  addNodeView() {
    return ({ node, editor, getPos }: any) => {
      const dom = document.createElement('div'), contentDOM = document.createElement('div'), box = document.createElement('span');
      contentDOM.className = 'q-item-body'; box.className = 'tf-buttons'; box.contentEditable = 'false';
      const mk = (v: string) => {
        const b = document.createElement('button');
        b.textContent = v; b.dataset.v = v;
        b.addEventListener('mousedown', (e) => {
          e.preventDefault();
          const pos = getPos(), n = editor.state.doc.nodeAt(pos);
          editor.view.dispatch(editor.state.tr.setNodeMarkup(pos, undefined, { ...n.attrs, value: n.attrs.value === v ? '' : v }));
        });
        return b;
      };
      box.append(mk('Đ'), mk('S'));
      const paint = (n: any) => { dom.className = 'q-statement v-' + (n.attrs.value === 'Đ' ? 'd' : n.attrs.value === 'S' ? 's' : 'none'); };
      paint(node);
      dom.append(contentDOM, box);
      return { dom, contentDOM, update(n: any) { if (n.type.name !== 'qStatement') return false; paint(n); return true; }, ignoreMutation: (m: any) => m.type === 'attributes' || !contentDOM.contains(m.target) };
    };
  },
});

// ---------- Đáp án, lời giải, ngắt trang, cột ----------
function AutoView({ node, updateAttributes, deleteNode, selected }: NodeViewProps) {
  const keys = node.type.name === 'vpKeys';
  return (
    <NodeViewWrapper className={'vp-auto' + (selected ? ' selected' : '')} data-drag-handle>
      <span>{keys ? 'Bảng đáp án nhanh' : 'Hướng dẫn giải chi tiết'}</span>
      <select value={node.attrs.scope} onChange={(e) => updateAttributes({ scope: e.target.value })}>
        <option value="all">Toàn tài liệu</option><option value="chapter">Chương hiện tại</option><option value="lesson">Bài hiện tại</option><option value="batch">Từ lần in trước</option>
      </select>
      <button onMouseDown={keep} onClick={() => deleteNode()} title="Xóa"><Trash2 size={14} /></button>
    </NodeViewWrapper>
  );
}
const auto = (name: string) => Node.create({
  name, group: 'block', atom: true, draggable: true,
  addAttributes: () => simpleAttrs({ scope: 'all' }),
  parseHTML: () => [{ tag: `div[data-${name.toLowerCase()}]` }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { ['data-' + name.toLowerCase()]: '' })],
  addNodeView() { return ReactNodeViewRenderer(AutoView); },
});
export const VpKeys = auto('vpKeys');
export const VpSolutions = auto('vpSolutions');

export const PageBreak = Node.create({
  name: 'pageBreak', group: 'block', atom: true,
  parseHTML: () => [{ tag: 'div[data-page-break]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-page-break': '', class: 'page-break' })],
  addKeyboardShortcuts() { return { 'Mod-Enter': () => this.editor.commands.insertContent({ type: 'pageBreak' }) }; },
});
export const Columns = Node.create({
  name: 'columns', group: 'block flow', content: 'column{2,4}', isolating: true,
  addAttributes: () => simpleAttrs({ spec: null }),
  parseHTML: () => [{ tag: 'div[data-columns]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-columns': '', class: 'vp-columns' + (/auto/.test(HTMLAttributes['data-spec'] || '') ? ' uneven' : '') }), 0],
});
export const Column = Node.create({
  name: 'column', content: 'flow+', isolating: true,
  parseHTML: () => [{ tag: 'div[data-column]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-column': '', class: 'vp-column' }), 0],
});

// ---------- Ví dụ có lời giải ----------
function ExampleView({ node, updateAttributes, deleteNode }: NodeViewProps) {
  const a = node.attrs as any;
  return (
    <NodeViewWrapper className="vp-example">
      <div className="ex-bar" contentEditable={false} onKeyDown={stop}>
        <TextInput className="bare ex-label" value={a.label} onChange={(v) => updateAttributes({ label: v || 'Ví dụ' })} title="Chữ đứng trước số" />
        <TextInput className="bare ex-num" value={a.num} onChange={(v) => updateAttributes({ num: v })} placeholder="tự động" title="Số ví dụ, để trống thì tự đánh số" />
        <span className="block-tools">
          <select value={a.show} onChange={(e) => updateAttributes({ show: e.target.value })} title="Lời giải hiện ở bản nào">
            <option value="always">Lời giải: mọi bản</option><option value="teacher">Lời giải: chỉ bản giáo viên</option>
          </select>
          <button onMouseDown={keep} onClick={() => deleteNode()} title="Xóa ví dụ"><Trash2 size={14} /></button>
        </span>
      </div>
      <NodeViewContent className="ex-content" />
    </NodeViewWrapper>
  );
}
export const VpExample = Node.create({
  name: 'vpExample', group: 'block', content: 'exStem exSolution', defining: true, isolating: true, draggable: true,
  addAttributes: () => simpleAttrs({ num: '', label: 'Ví dụ', show: 'always' }),
  parseHTML: () => [{ tag: 'div[data-vp-example]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-example': '' }), 0],
  addNodeView() { return ReactNodeViewRenderer(ExampleView); },
});
export const ExStem = Node.create({
  name: 'exStem', content: 'flow+', defining: true, isolating: true, selectable: false,
  parseHTML: () => [{ tag: 'div[data-ex-stem]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-ex-stem': '', class: 'ex-stem' }), 0],
});
export const ExSolution = Node.create({
  name: 'exSolution', content: 'flow+', defining: true, isolating: true, selectable: false,
  parseHTML: () => [{ tag: 'div[data-ex-solution]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-ex-solution': '', class: 'ex-solution' }), 0],
});
export const exampleJSON = (num = '') => ({ type: 'vpExample', attrs: { num, label: 'Ví dụ', show: 'always' }, content: [{ type: 'exStem', content: [{ type: 'paragraph' }] }, { type: 'exSolution', content: [{ type: 'paragraph' }] }] });

// ---------- Nhãn trong dòng (vp-badge) ----------
export const BADGES: [string, string][] = [['NÂNG CAO', '#C2410C'], ['QUAN TRỌNG', '#CF373D'], ['MỚI', '#1F7A4D'], ['CƠ BẢN', '#124874'], ['HSG', '#7C3AED'], ['ĐỌC THÊM', '#52636B']];
export const Badge = Mark.create({
  name: 'badge', inclusive: false, excludes: 'highlight',
  addAttributes: () => ({ color: { default: '#C2410C', parseHTML: (el: HTMLElement) => el.getAttribute('data-badge') || '#C2410C', renderHTML: (a: any) => ({ 'data-badge': a.color, style: `--b:${a.color}` }) } }),
  parseHTML: () => [{ tag: 'span[data-badge]' }],
  renderHTML: ({ HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { class: 'vp-badge' }), 0],
});
