import { useEditorState, type Editor } from '@tiptap/react';
import { createContext, useContext, useEffect, useLayoutEffect, useRef, useState } from 'react';
import {
  AlignCenter, AlignJustify, AlignLeft, AlignRight, AlertTriangle, Bold, BookOpen, BookMarked, CheckSquare, ClipboardPaste, Code2, Columns2, Eraser, FileCode2, FileDown, FileText, FlaskConical,
  Highlighter, IndentDecrease, IndentIncrease, Italic, KeyRound, Lightbulb, List, ListChecks, ListOrdered, MessageSquareText, Minus, PanelLeft, PanelRight, PencilLine, RefreshCw, PencilRuler, PenTool, Keyboard,
  Redo2, RotateCcw, Tag, LayoutTemplate, BookCheck, Ruler, CircleAlert, Megaphone, Scissors, Search, Settings2, Shuffle, Sigma, SquareCheckBig, SquareFunction, StickyNote, Strikethrough, Subscript, Superscript, Table as TableIcon, TextCursorInput, Type, Underline, Undo2, ZoomIn, ZoomOut, NotebookPen, Baseline, GraduationCap, Users, SeparatorHorizontal, ScrollText,
  Quote, Library, Link2, Captions, Hash, ListTree, Image as ImageIcon, BookText, Braces, Sheet, LayoutGrid, Smile,
} from 'lucide-react';
import G from '../gen.ts';
import { setSideMargins, toCm } from './Ruler.tsx';
import { BADGES, exampleJSON } from '../editor/nodes.tsx';
import { CALLOUTS } from '../export/typst.ts';
import type { GenState } from '../types.ts';
import { Gallery, themeHex, type Patch } from './Options.tsx';
import { findBib, loadBibFile, setBibStyle, STYLES } from './References.tsx';
import { alignCells, currentSizes, distributeColumns, distributeRows, duplicateColumn, duplicateRow, getPen, onPen, selectCells, setBorders, setColumnWidth, setPen, setRowHeight, type Pen } from '../editor/tablecmds.ts';

// ---------- Bảng: nét viền, căn ô, kích thước ----------
const FILLS = ['#FFFFFF', '#F2F2F2', '#D9D9D9', '#FFF3A3', '#FFE0B2', '#FFCCD5', '#D0F4DE', '#CFE8FF', '#E4D9FF', '#1D3B7A', '#C00000', '#000000'];
const PEN_COLORS = ['#000000', '#404040', '#808080', '#1D3B7A', '#1890FF', '#10B981', '#F59E0B', '#C00000', '#8B5CF6'];
export function PenPicker() {
  const [p, setP] = useState<Pen>(getPen());
  useEffect(() => onPen(() => setP(getPen())), []);
  return <div className="pen-picker">
    <select value={p.s} title="Kiểu nét" onChange={(e) => setPen({ s: e.target.value as Pen['s'] })}><option value="solid">━━ Liền</option><option value="dashed">╍╍ Gạch</option><option value="dotted">┅┅ Chấm</option><option value="dash-dotted">─·─ Gạch chấm</option></select>
    <select value={String(p.w)} title="Độ dày nét" onChange={(e) => setPen({ w: Number(e.target.value) })}>{[0.25, 0.5, 0.75, 1, 1.5, 2.25, 3].map((w) => <option key={w} value={w}>{String(w).replace('.', ',')} pt</option>)}</select>
    <span className="pen-row"><ColorMenu icon={<span className="t">✎</span>} colors={PEN_COLORS} bar={p.c} title="Màu nét" onPick={(x) => setPen({ c: x || '#000000' })} />
      <i className="pen-preview" style={{ borderTop: `${Math.max(1, Math.round(p.w * 1.333))}px ${p.s === 'dotted' ? 'dotted' : p.s === 'solid' ? 'solid' : 'dashed'} ${p.c}` }} title="Nét đang chọn: bấm các nút Viền ô để kẻ" /></span>
  </div>;
}
export function AlignGrid({ editor }: { editor: Editor }) {
  const cur = useEditorState({ editor, selector: ({ editor: e }) => { const ty = e.isActive('tableHeader') ? 'tableHeader' : 'tableCell'; const a = e.getAttributes(ty); return (a.halign || '') + '|' + (a.valign || ''); } });
  const V = [['top', 'Trên'], ['horizon', 'Giữa'], ['bottom', 'Dưới']] as const, H = [['left', 'trái'], ['center', 'giữa'], ['right', 'phải']] as const;
  return <div className="align-grid">{V.flatMap(([v, vl]) => H.map(([h, hl]) => <button key={v + h} className={cur === h + '|' + v ? 'on' : ''} title={`Căn ${vl.toLowerCase()} – ${hl}`} onMouseDown={noBlur} onClick={() => alignCells(editor, h, v)}><i style={{ justifyContent: { left: 'flex-start', center: 'center', right: 'flex-end' }[h], alignItems: { top: 'flex-start', horizon: 'center', bottom: 'flex-end' }[v] }}><b /></i></button>))}</div>;
}
function SizeBox({ editor }: { editor: Editor }) {
  const sz = useEditorState({ editor, selector: ({ editor: e }) => JSON.stringify(currentSizes(e)) });
  const cur = JSON.parse(sz || 'null') as { rowCm: number | null; colCm: number | null } | null;
  const num = (v: string) => Number(v.replace(',', '.'));
  const field = (label: string, val: number | null, set: (v: number) => void, title: string) => <label className="size-field" title={title}>{label}
    <input key={String(val)} defaultValue={val == null ? '' : String(val).replace('.', ',')} placeholder="tự động" onKeyDown={(e) => { e.stopPropagation(); if (e.key === 'Enter') { set(num((e.target as HTMLInputElement).value)); (e.target as HTMLInputElement).blur(); } }} onBlur={(e) => { const v = num(e.target.value); if (e.target.value.trim() && v > 0 && v !== val) set(v); }} /> cm</label>;
  return <Col>
    {field('Cao', cur?.rowCm ?? null, (v) => setRowHeight(editor, v), 'Chiều cao tối thiểu của hàng đang chọn (Enter để áp)')}
    {field('Rộng', cur?.colCm ?? null, (v) => setColumnWidth(editor, v), 'Bề rộng cột đang chọn (Enter để áp)')}
    <Row><Btn icon={<span className="t">⇹</span>} label="Đều cột" title="Phân bố đều bề rộng các cột đang chọn (hoặc cả bảng)" onClick={() => distributeColumns(editor)} /><Btn icon={<span className="t">⇳</span>} label="Đều hàng" title="Phân bố đều chiều cao các hàng đang chọn (hoặc cả bảng)" onClick={() => distributeRows(editor)} /></Row>
  </Col>;
}

export interface Actions {
  insertBlock(json: any | any[]): void; reviewLesson(): void; insertQuestion(type: string): void; insertFigure(kind: 'cetz' | 'image' | 'typst' | 'draw'): void; reloadLibrary(): void; showKeys(): void;
  importText(): void; importTyp(): void; shuffle(): void; showCode(): void; find(): void; openOptions(section: string): void;
  exportPdf(teacher: boolean | 'both'): void; exportWord(teacher: boolean): void; exportTyp(): void;
  setTeacher(v: boolean): void; setMode(m: 'real' | 'split'): void; togglePreview(): void; toggleNav(): void; zoom(d: number): void; exam2025(): void; openFile(): void;
  openProject(): void; toggleRuler(): void;
  insertFootnote(): void; toggleDropcap(): void; wrapSection(type: 'vpColumns' | 'vpLandscape'): void; insertSnippet(id: string): void;
  openRef(kind: 'xref' | 'cite' | 'sources' | 'caption'): void; typstCatalog(): void; toggleEnd(kind: 'keys' | 'solutions'): void; toggleHoverTools(): void; insertIcon(): void;
  openBank(): void; saveToBank(): void; checkDoc(): void; makeGroup(): void; openMatrix(): void; toggleProps(): void; importDocx(): void; activityFrame(): void; practiceFrame(): void; rubric(): void;
}
export interface RibbonProps { editor: Editor; state: GenState; patch: Patch; actions: Actions; teacher: boolean; mode: 'real' | 'split'; previewOpen: boolean; navOpen: boolean; ruler: boolean; props: boolean; zoom: number; fonts: string[]; tab: string; setTab: (t: string) => void; onFile: () => void; library: string; hoverTools?: boolean }

const noBlur = (e: React.MouseEvent) => { if (!(e.target as HTMLElement).closest('input,select')) e.preventDefault(); };
export function Btn({ icon, label, onClick, on, big, title, disabled }: { icon: React.ReactNode; label?: string; onClick: () => void; on?: boolean; big?: boolean; title?: string; disabled?: boolean }) {
  return <button className={'rb' + (big ? ' big' : '') + (on ? ' on' : '')} title={title || label} disabled={disabled} onMouseDown={noBlur} onClick={onClick}>{icon}{label && <span>{label}</span>}</button>;
}
// Ribbon tự co như Word: thiếu chỗ thì các nhóm bên phải lần lượt thu thành một nút "tên nhóm ▾", bấm để xổ ra.
// Hai bước như Word: (1) nhóm bên phải chuyển nút lớn thành nút nhỏ xếp 3 hàng; (2) vẫn thiếu chỗ thì thu thành nút ▾.
const Fold = createContext<{ take: () => number; small: number; cut: number }>({ take: () => 0, small: 999, cut: 999 });
function Group({ name, children }: { name: string; children: React.ReactNode }) {
  const f = useContext(Fold);
  const [idx] = useState(() => ({ v: -1 }));
  idx.v = f.take();
  if (idx.v < f.cut) return <div className={'rg' + (idx.v >= f.small ? ' compact' : '')}><div className="rg-in">{children}</div><div className="rg-name">{name}</div></div>;
  return <div className="rg folded"><div className="rg-in"><FoldButton name={name}>{children}</FoldButton></div><div className="rg-name">{name}</div></div>;
}
function FoldButton({ name, children }: { name: string; children: React.ReactNode }) {
  const [at, setAt] = useState<{ left: number; top: number } | null>(null);
  const btn = useRef<HTMLButtonElement>(null), pop = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (!at) return;
    const down = (e: MouseEvent) => { const t = e.target as Node; if (!pop.current?.contains(t) && !btn.current?.contains(t) && !(t as HTMLElement).closest?.('.color-menu, .table-menu, .badge-menu, .menu-pop')) setAt(null); };
    const key = (e: KeyboardEvent) => { if (e.key === 'Escape') setAt(null); };
    document.addEventListener('mousedown', down); document.addEventListener('keydown', key);
    return () => { document.removeEventListener('mousedown', down); document.removeEventListener('keydown', key); };
  }, [at]);
  const open = () => { if (at) { setAt(null); return; } const r = btn.current!.getBoundingClientRect(); setAt({ left: Math.min(r.left, innerWidth - 40), top: r.bottom + 4 }); };
  return <>
    <button ref={btn} className={'rb big fold' + (at ? ' on' : '')} title={'Mở nhóm ' + name} onMouseDown={noBlur} onClick={open}><LayoutGrid /><span>{name} ▾</span></button>
    {at && <div ref={pop} className="rg-pop" style={{ left: at.left, top: at.top }}
      onClick={(e) => { if ((e.target as HTMLElement).closest('button.rb') && !(e.target as HTMLElement).closest('.menu-wrap')) setTimeout(() => setAt(null), 0); }}>
      <div className="rg-in">{children}</div>
    </div>}
  </>;
}
const Col = ({ children }: { children: React.ReactNode }) => <div className="rcol">{children}</div>;
const Row = ({ children }: { children: React.ReactNode }) => <div className="rrow">{children}</div>;

const COLORS = ['#333333', '#1D3B7A', '#1890FF', '#0EA5E9', '#10B981', '#5F9E31', '#F59E0B', '#EA580C', '#E53E3E', '#B91C1C', '#8B5CF6', '#737373'];
const MARKS = ['#FFF3A3', '#FFD6A5', '#FFCCD5', '#D0F4DE', '#CFE8FF', '#E4D9FF'];
function ColorMenu({ icon, colors, onPick, title, bar }: { icon: React.ReactNode; colors: string[]; onPick: (c: string | null) => void; title: string; bar: string }) {
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLSpanElement>(null);
  useEffect(() => {
    if (!open) return;
    const d = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    document.addEventListener('mousedown', d);
    return () => document.removeEventListener('mousedown', d);
  }, [open]);
  return <span className="menu-wrap" ref={ref}>
    <button className="rb" title={title} onMouseDown={noBlur} onClick={() => setOpen(!open)}>{icon}<i className="bar" style={{ background: bar }} /></button>
    {open && <div className="color-menu">{colors.map((c) => <button key={c} style={{ background: c }} onMouseDown={noBlur} onClick={() => { onPick(c); setOpen(false); }} />)}
      <button className="none" onMouseDown={noBlur} onClick={() => { onPick(null); setOpen(false); }}>Bỏ màu</button></div>}
  </span>;
}
// Nhãn trong dòng: bôi đen chữ rồi chọn màu, hoặc chọn mẫu để chèn sẵn chữ.
function BadgeMenu({ editor }: { editor: Editor }) {
  const [open, setOpen] = useState(false);
  const [text, setText] = useState('');
  const ref = useRef<HTMLSpanElement>(null);
  useEffect(() => {
    if (!open) return;
    const d = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    document.addEventListener('mousedown', d);
    return () => document.removeEventListener('mousedown', d);
  }, [open]);
  const put = (label: string, color: string) => {
    const { empty } = editor.state.selection;
    const c = editor.chain().focus();
    if (!empty) c.setMark('badge', { color }).run();
    else c.insertContent([{ type: 'text', text: label, marks: [{ type: 'badge', attrs: { color } }] }, { type: 'text', text: ' ' }]).run();
    setOpen(false);
  };
  return <span className="menu-wrap" ref={ref}>
    <Btn big icon={<Tag />} label="Nhãn" title="Nhãn trong dòng (vp-badge): NÂNG CAO, MỚI…" onClick={() => setOpen(!open)} />
    {open && <div className="badge-menu" onMouseDown={(e) => { if (!(e.target as HTMLElement).closest('input')) e.preventDefault(); }}>
      {BADGES.map(([l, col]) => <button key={l} onClick={() => put(text.trim() || l, col)}><span className="vp-badge" style={{ '--b': col } as any}>{text.trim() || l}</span></button>)}
      <input value={text} placeholder="Chữ tự gõ (để trống: dùng chữ mẫu)" onChange={(e) => setText(e.target.value)} onKeyDown={(e) => e.stopPropagation()} />
      <button className="none" onClick={() => { editor.chain().focus().extendMarkRange('badge').unsetMark('badge').run(); setOpen(false); }}>Bỏ nhãn</button>
    </div>}
  </span>;
}
function TablePicker({ onPick }: { onPick: (r: number, c: number) => void }) {
  const [open, setOpen] = useState(false), [hover, setHover] = useState<[number, number]>([0, 0]);
  const ref = useRef<HTMLSpanElement>(null);
  useEffect(() => {
    if (!open) return;
    const d = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) setOpen(false); };
    document.addEventListener('mousedown', d);
    return () => document.removeEventListener('mousedown', d);
  }, [open]);
  return <span className="menu-wrap" ref={ref}>
    <Btn big icon={<TableIcon />} label="Bảng" onClick={() => setOpen(!open)} />
    {open && <div className="table-menu"><div>{Array.from({ length: 6 }, (_, r) => <p key={r}>{Array.from({ length: 8 }, (_, c) => <i key={c} className={r <= hover[0] && c <= hover[1] ? 'on' : ''} onMouseEnter={() => setHover([r, c])} onMouseDown={noBlur} onClick={() => { onPick(r + 1, c + 1); setOpen(false); }} />)}</p>)}</div><em>{hover[0] + 1} × {hover[1] + 1}</em></div>}
  </span>;
}

export const TABS: [string, string][] = [['home', 'Trang chủ'], ['insert', 'Chèn'], ['question', 'Câu hỏi'], ['teach', 'Dạy học'], ['design', 'Thiết kế'], ['layout', 'Bố cục'], ['refs', 'Tham chiếu'], ['export', 'Xuất bản'], ['view', 'Xem']];

export function Ribbon(props: RibbonProps) {
  const { editor, state, patch, actions: A, teacher, tab, setTab } = props;
  const st = useEditorState({ editor, selector: ({ editor: e }) => ({
    bold: e.isActive('bold'), italic: e.isActive('italic'), underline: e.isActive('underline'), strike: e.isActive('strike'), sub: e.isActive('subscript'), sup: e.isActive('superscript'),
    bullet: e.isActive('bulletList'), ordered: e.isActive('orderedList'), listStyle: e.getAttributes('orderedList').style || '1.',
    align: ['center', 'right', 'justify', 'left'].find((a) => e.isActive({ textAlign: a })) || 'justify',
    block: e.isActive('heading') ? 'h' + e.getAttributes('heading').level : e.isActive('vpSection') ? (e.getAttributes('vpSection').variant === 'part' ? 'part' : 'section') : e.isActive('vpInstructions') ? 'instr' : 'p',
    reset: e.getAttributes('vpInstructions').reset, font: e.getAttributes('textStyle').fontFamily || '', size: e.getAttributes('textStyle').fontSize || '',
    paraKey: ['indentLeft', 'indentRight', 'indentFirst'].map((k) => e.getAttributes('paragraph')[k] ?? '').join('|'),
    hasKeys: (() => { let f = false; e.state.doc.forEach((n) => { if (n.type.name === 'vpKeys') f = true; }); return f; })(),
    hasSols: (() => { let f = false; e.state.doc.forEach((n) => { if (n.type.name === 'vpSolutions') f = true; }); return f; })(),
    bibStyle: (() => { let s = ''; e.state.doc.forEach((n) => { if (!s && n.type.name === 'bibliography') s = n.attrs.style || 'ieee'; }); return s; })(),
    table: e.isActive('table'), undo: e.can().undo(), redo: e.can().redo(), center: e.getAttributes('table').center, look: e.getAttributes('table').look === 'theme', bare: e.getAttributes('table').look === 'none',
  }) });
  const c = () => editor.chain().focus();
  const setBlock = (v: string) => {
    if (v === 'p') c().setParagraph().run();
    else if (v === 'section') c().setNode('vpSection', { variant: 'big' }).run();
    else if (v === 'part') c().setNode('vpSection', { variant: 'part' }).run();
    else if (v === 'instr') c().setNode('vpInstructions', { reset: true }).run();
    else c().setHeading({ level: Number(v[1]) as any }).run();
  };
  const list = (s: string) => { const x = c(); if (!st.ordered) x.toggleOrderedList(); x.updateAttributes('orderedList', { style: s }).run(); };

  const home = () => <>
    <Group name="Hoàn tác"><Col><Btn icon={<Undo2 />} title="Hoàn tác (Ctrl+Z)" disabled={!st.undo} onClick={() => c().undo().run()} /><Btn icon={<Redo2 />} title="Làm lại (Ctrl+Y)" disabled={!st.redo} onClick={() => c().redo().run()} /></Col></Group>
    <Group name="Chữ"><Col>
      <Row>
        <select className="w-font" value={st.font} onChange={(e) => (e.target.value ? c().setFontFamily(e.target.value).run() : c().unsetFontFamily().run())}><option value="">{/^\(/.test(state.page.font) ? 'Font tài liệu' : state.page.font}</option>{props.fonts.map((f) => <option key={f} value={f}>{f}</option>)}</select>
        <select className="w-size" value={st.size} onChange={(e) => (e.target.value ? c().setFontSize(e.target.value).run() : c().unsetFontSize().run())}><option value="">{parseFloat(state.page.fontSize)}</option>{[8, 9, 10, 11, 12, 13, 14, 16, 18, 20, 24, 28, 36, 48].map((s) => <option key={s} value={s + 'pt'}>{s}</option>)}</select>
        <Btn icon={<Eraser />} title="Xóa định dạng (Ctrl+Space)" onClick={() => c().unsetAllMarks().run()} />
      </Row>
      <Row>
        <Btn icon={<Bold />} title="Đậm (Ctrl+B)" on={st.bold} onClick={() => c().toggleBold().run()} />
        <Btn icon={<Italic />} title="Nghiêng (Ctrl+I)" on={st.italic} onClick={() => c().toggleItalic().run()} />
        <Btn icon={<Underline />} title="Gạch chân (Ctrl+U)" on={st.underline} onClick={() => c().toggleUnderline().run()} />
        <Btn icon={<Strikethrough />} title="Gạch ngang (Ctrl+Shift+X)" on={st.strike} onClick={() => c().toggleStrike().run()} />
        <Btn icon={<Subscript />} title="Chỉ số dưới (Ctrl+= hoặc Ctrl+,)" on={st.sub} onClick={() => c().toggleSubscript().run()} />
        <Btn icon={<Superscript />} title="Chỉ số trên (Ctrl+Shift+= hoặc Ctrl+.)" on={st.sup} onClick={() => c().toggleSuperscript().run()} />
        <ColorMenu icon={<Highlighter />} colors={MARKS} bar="#FFE066" title="Tô nền chữ (Ctrl+Shift+H)" onPick={(x) => (x ? c().setHighlight({ color: x }).run() : c().unsetHighlight().run())} />
        <ColorMenu icon={<Baseline />} colors={COLORS} bar="#E53E3E" title="Màu chữ" onPick={(x) => (x ? c().setColor(x).run() : c().unsetColor().run())} />
      </Row></Col></Group>
    <Group name="Đoạn văn"><Col>
      <Row>
        <Btn icon={<List />} title="Danh sách chấm (Ctrl+Shift+L)" on={st.bullet} onClick={() => c().toggleBulletList().run()} />
        <Btn icon={<ListOrdered />} title="Danh sách đánh số (Ctrl+Shift+7)" on={st.ordered} onClick={() => c().toggleOrderedList().run()} />
        <select className="w-list" value={st.listStyle} title="Kiểu đánh số" onChange={(e) => list(e.target.value)}>{['1.', '1)', 'a)', 'a.', 'A.', 'i)', 'I.'].map((s) => <option key={s}>{s}</option>)}</select>
        <Btn icon={<IndentDecrease />} title="Giảm cấp" onClick={() => c().liftListItem('listItem').run()} />
        <Btn icon={<IndentIncrease />} title="Tăng cấp" onClick={() => c().sinkListItem('listItem').run()} />
      </Row>
      <Row>{([['left', <AlignLeft />], ['center', <AlignCenter />], ['right', <AlignRight />], ['justify', <AlignJustify />]] as const).map(([a, i]) => <Btn key={a} icon={i} title={{ left: 'Căn trái (Ctrl+L)', center: 'Căn giữa (Ctrl+E)', right: 'Căn phải (Ctrl+R)', justify: 'Căn đều (Ctrl+J)' }[a]} on={st.align === a} onClick={() => c().setTextAlign(a).run()} />)}</Row></Col></Group>
    <Group name="Kiểu"><div className="styles">
      {([['p', 'Nội dung'], ['h1', 'Mục 1'], ['h2', 'Mục 2'], ['h3', 'Mục 3'], ['section', 'Nhãn phần'], ['part', 'Phần đề'], ['instr', 'Hướng dẫn']] as const).map(([v, l]) => <button key={v} className={'style-' + v + (st.block === v ? ' on' : '')} onMouseDown={noBlur} onClick={() => setBlock(v)}>{l}</button>)}
    </div></Group>
    <Group name="Nhãn"><BadgeMenu editor={editor} /></Group>
    <Group name="Công thức"><Btn big icon={<Sigma />} label="Công thức" title="Chèn công thức (Ctrl+M hoặc Alt+=)" onClick={() => (editor.commands as any).insertMath()} /></Group>
    <Group name="Hình"><Btn big icon={<PenTool />} label="Vẽ hình" title="Vẽ hình mới trên bảng vẽ lớn, đặt tại con trỏ (Ctrl+Alt+G). Nhấp đúp vào hình đã vẽ để sửa lại." onClick={() => A.insertFigure('draw')} /><Btn big icon={<PencilRuler />} label="Hình mẫu" title="Thư viện hình mẫu, ảnh từ máy, mã Typst" onClick={() => A.insertFigure('cetz')} /></Group>
    <Group name="Câu hỏi"><Btn big icon={<CheckSquare />} label="Trắc nghiệm" onClick={() => A.insertQuestion('mcq')} /><Btn big icon={<ListChecks />} label="Đúng/Sai" onClick={() => A.insertQuestion('tf')} /></Group>
    <Group name="Tìm"><Btn big icon={<Search />} label="Tìm, thay" title="Ctrl+F" onClick={A.find} /></Group>
  </>;

  const insert = () => <>
    <Group name="Cấu trúc">
      <Btn big icon={<BookMarked />} label="Chương" onClick={() => A.insertBlock({ type: 'vpChapter', attrs: { title: '', num: '', style: state.engine === 'workbook' ? 'workbook' : 'chap_modern' } })} />
      <Btn big icon={<BookOpen />} label="Bài học" onClick={() => A.insertBlock({ type: 'vpLesson', attrs: { title: '', num: '', style: state.engine === 'workbook' ? 'workbook' : 'less_modern', tabText: state.engine === 'workbook' ? 'BÀI' : 'BÀI HỌC' } })} />
      <Btn big icon={<TextCursorInput />} label="Nhãn phần" onClick={() => A.insertBlock({ type: 'vpSection' })} />
      <Btn big icon={<MessageSquareText />} label="Hướng dẫn" onClick={() => A.insertBlock({ type: 'vpInstructions', attrs: { reset: true } })} />
    </Group>
    <Group name="Công thức">
      <Btn big icon={<Sigma />} label="Trong dòng" title="Công thức trong dòng (Ctrl+M hoặc Alt+=)" onClick={() => (editor.commands as any).insertMath()} />
      <Btn big icon={<SquareFunction />} label="Riêng dòng" onClick={() => (editor.commands as any).insertMathBlock()} />
    </Group>
    <Group name="Hình">
      <Btn big icon={<PenTool />} label="Vẽ hình" title="Vẽ hình mới trên bảng vẽ lớn, đặt tại con trỏ (Ctrl+Alt+G). Nhấp đúp vào hình đã vẽ để sửa lại." onClick={() => A.insertFigure('draw')} />
      <Btn big icon={<PencilRuler />} label="Hình mẫu" title="Thư viện hình mẫu, ảnh từ máy, mã Typst" onClick={() => A.insertFigure('cetz')} />
      <Btn big icon={<Smile />} label="Biểu tượng" title="Biểu tượng Font Awesome trong dòng chữ: bút, sách, nguyên tử, đúng/sai, mũi tên… (gần 2.000 biểu tượng)" onClick={A.insertIcon} />
    </Group>
    <Group name="Hộp kiến thức">
      {([['definition', 'Định nghĩa', <NotebookPen />], ['theorem', 'Định lí', <ScrollText />], ['note', 'Ghi chú', <Lightbulb />], ['warning', 'Lưu ý', <AlertTriangle />], ['sticky', 'Giấy nhớ', <StickyNote />]] as const).map(([k, l, i]) =>
        <Btn key={k} big icon={i} label={l} onClick={() => A.insertBlock({ type: 'vpBox', attrs: { kind: k, title: k === 'sticky' ? 'Ghi nhớ' : '' }, content: [{ type: 'paragraph' }] })} />)}
    </Group>
    <Group name="Ôn tập">
      {([['require', <BookCheck />], ['remember', <Lightbulb />], ['mistake', <CircleAlert />], ['callout', <Megaphone />]] as const).map(([k, i]) =>
        <Btn key={k} big icon={i} label={CALLOUTS[k].label.replace(' (khung)', '')} onClick={() => A.insertBlock({ type: 'vpBox', attrs: { kind: k, title: CALLOUTS[k].title, color: null }, content: [{ type: 'paragraph' }] })} />)}
      <Btn big icon={<Ruler />} label="Ví dụ" title="Ví dụ có lời giải" onClick={() => A.insertBlock(exampleJSON())} />
      <Btn big icon={<LayoutTemplate />} label="Khung bài" title="Chèn nguyên một bài ôn tập: yêu cầu, kiến thức, nâng cao, ghi nhớ, lỗi thường gặp, ví dụ, luyện tập" onClick={A.reviewLesson} />
    </Group>
    <Group name="Bảng và cột">
      <TablePicker onPick={(r, cc) => c().insertTable({ rows: r, cols: cc, withHeaderRow: true }).run()} />
      <Btn big icon={<Columns2 />} label="Hai cột" onClick={() => A.insertBlock({ type: 'columns', content: [{ type: 'column', content: [{ type: 'paragraph' }] }, { type: 'column', content: [{ type: 'paragraph' }] }] })} />
    </Group>
    <Group name="Kiểu Word">
      <Btn big icon={<CheckSquare />} label="Ô đánh dấu" title="Ô ☐ trong dòng; bấm vào ô để đánh dấu ☑" onClick={() => c().insertContent({ type: 'checkbox' }).run()} />
      <Btn big icon={<Superscript />} label="Chú thích" title="Chú thích chân trang (Ctrl+Alt+F); nội dung sửa ở bảng Thuộc tính" onClick={A.insertFootnote} />
      <Btn big icon={<Type />} label="Chữ hoa đầu" title="Chữ cái đầu đoạn cao 2 dòng (Drop Cap); bấm lại để bỏ" onClick={A.toggleDropcap} />
      <Btn big icon={<List />} label="Mục lục" title="Mục lục tự cập nhật theo tiêu đề" onClick={() => A.insertBlock({ type: 'toc' })} />
      <Col>
        <Btn icon={<Columns2 />} label="Chia cột" title="Chia các đoạn đang chọn thành 2 cột văn bản" onClick={() => A.wrapSection('vpColumns')} />
        <Btn icon={<RotateCcw />} label="Trang ngang" title="Đặt các khối đang chọn trên trang nằm ngang (bảng rộng)" onClick={() => A.wrapSection('vpLandscape')} />
      </Col>
    </Group>
    <Group name="Văn bản">
      <Col>
        <Btn icon={<ScrollText />} label="Quốc hiệu" title="Đầu văn bản: cơ quan bên trái, quốc hiệu bên phải" onClick={() => A.insertSnippet('quoc-hieu')} />
        <Btn icon={<PencilLine />} label="Chữ ký" title="Khung ngày tháng, chức danh, chữ ký" onClick={() => A.insertSnippet('chu-ky')} />
      </Col>
      <Col>
        <Btn icon={<LayoutTemplate />} label="Khung mục" title="Khung mục lớn kiểu đề cương, báo cáo" onClick={() => A.insertSnippet('khung-muc')} />
        <Btn icon={<ListChecks />} label="Sơ đồ khối" title="Sơ đồ quy trình: các bước nối bằng mũi tên" onClick={() => A.insertSnippet('so-do')} />
      </Col>
    </Group>
    <Group name="Khác"><Col>
      <Btn icon={<SeparatorHorizontal />} label="Ngắt trang" title="Ctrl+Enter" onClick={() => A.insertBlock({ type: 'pageBreak' })} />
      <Btn icon={<Minus />} label="Đường kẻ" onClick={() => c().setHorizontalRule().run()} />
      </Col><Btn big icon={<Braces />} label="Lệnh Typst" title="Mọi lệnh Typst thường dùng: khung, lưới, xoay, hình khối, dòng chấm, ma trận… điền bằng biểu mẫu, xem trước ngay" onClick={A.typstCatalog} /><Btn big icon={<Code2 />} label="Mã Typst" onClick={() => A.insertFigure('typst')} /></Group>
  </>;

  const question = () => <>
    <Group name="Chèn câu hỏi">
      <Btn big icon={<CheckSquare />} label="Trắc nghiệm" onClick={() => A.insertQuestion('mcq')} />
      <Btn big icon={<ListChecks />} label="Đúng/Sai" onClick={() => A.insertQuestion('tf')} />
      <Btn big icon={<SquareCheckBig />} label="Trả lời ngắn" onClick={() => A.insertQuestion('short')} />
      <Btn big icon={<PencilLine />} label="Tự luận" onClick={() => A.insertQuestion('essay')} />
    </Group>
    <Group name="Soạn nhanh">
      <Btn big icon={<ClipboardPaste />} label="Nhập từ văn bản" onClick={A.importText} />
      <Btn big icon={<FileCode2 />} label="Nhập tệp .typ" onClick={A.importTyp} />
      <Btn big icon={<FileText />} label="Nhập Word" title="Nhập tệp .docx: tách câu hỏi, phương án, đáp án; giữ công thức, ảnh, bảng" onClick={A.importDocx} />
      <Btn big icon={<LayoutTemplate />} label="Khung bài ôn tập" title="Yêu cầu cần đạt, kiến thức, nâng cao, ghi nhớ, lỗi thường gặp, ví dụ, luyện tập" onClick={A.reviewLesson} />
      <Btn big icon={<GraduationCap />} label="Khung đề 2025" title="18 trắc nghiệm, 4 đúng/sai, 6 trả lời ngắn" onClick={A.exam2025} />
    </Group>
    <Group name="Đề">
      <Btn big icon={<Shuffle />} label="Trộn đề" onClick={A.shuffle} />
    </Group>
    <Group name="Đáp án, lời giải">
      <Btn big icon={<KeyRound />} label="Bảng đáp án" title="Chèn bảng đáp án tại con trỏ" onClick={() => A.insertBlock({ type: 'vpKeys' })} />
      <Btn big icon={<FlaskConical />} label="Lời giải gom" title="Chèn phần hướng dẫn giải tại con trỏ" onClick={() => A.insertBlock({ type: 'vpSolutions' })} />
      <Col>
        <label className="rcheck" title="Thêm/bỏ khối Bảng đáp án ở cuối tài liệu (thấy và kéo được trong bài)"><input type="checkbox" checked={st.hasKeys} onChange={() => A.toggleEnd('keys')} />Đáp án ở cuối tài liệu</label>
        <label className="rcheck" title="Thêm/bỏ khối Hướng dẫn giải ở cuối tài liệu"><input type="checkbox" checked={st.hasSols} onChange={() => A.toggleEnd('solutions')} />Lời giải ở cuối (bản HS)</label>
      </Col>
    </Group>
    <Group name="Hiển thị"><Col>
      <label className="rcheck"><input type="checkbox" checked={state.ex.showLevels} onChange={(e) => patch((s) => { s.ex.showLevels = e.target.checked; })} />Mức độ</label>
      <label className="rcheck"><input type="checkbox" checked={state.ex.showSources} onChange={(e) => patch((s) => { s.ex.showSources = e.target.checked; })} />Nguồn câu</label></Col>
      <Col><label className="rcheck">Tiền tố <input className="w-prefix" value={state.qs.prefix} onChange={(e) => patch((s) => { s.qs.prefix = e.target.value; })} /></label>
        {st.block === 'instr' && <label className="rcheck"><input type="checkbox" checked={!!st.reset} onChange={(e) => c().updateAttributes('vpInstructions', { reset: e.target.checked }).run()} />Đánh số câu lại từ 1</label>}</Col>
    </Group>
    <Group name="Kiểu"><Btn big icon={<Settings2 />} label="Kiểu câu hỏi" onClick={() => A.openOptions('qstyle')} /></Group>
  </>;

  const avail = (table: any) => Object.entries<any>(table).filter(([, t]) => !t.workbookOnly || state.engine === 'workbook');
  const design = () => <>
    <Group name="Màu chủ đạo"><div className="swatches">
      {Object.entries<any>(G.THEME_PRESETS).map(([id, [col, l]]) => <button key={id} title={l} className={state.theme.mode === 'preset' && state.theme.preset === id ? 'on' : ''} style={{ background: col }} onClick={() => patch((s) => { s.theme.mode = 'preset'; s.theme.preset = id; })} />)}
      <label title="Màu tự chọn" className={state.theme.mode === 'color' ? 'on' : ''}><input type="color" value={themeHex(state)} onChange={(e) => patch((s) => { s.theme.mode = 'color'; s.theme.color = e.target.value.toUpperCase(); })} /></label>
    </div></Group>
    {([['header', 'Đầu trang', G.HEADERS], ['footer', 'Chân trang', G.FOOTERS], ['heading', 'Tiêu đề mục', G.HEADINGS]] as const).map(([k, l, t]) => <Group key={k} name={l}>
      <Gallery cls="strip" items={avail(t).map(([id, x]) => [id, x.label, x.img ? x.img(state[k].vals[id] || {}) : null, x.desc])} value={state[k].kind} onPick={(v) => patch((s) => { s[k].kind = v; })} />
      <Btn icon={<Settings2 />} title={'Tùy chỉnh ' + l.toLowerCase()} onClick={() => A.openOptions(k)} />
    </Group>)}
    <Group name="Tất cả"><Btn big icon={<Settings2 />} label="Tùy chọn" onClick={() => A.openOptions('theme')} />{props.library && <Btn big icon={<RefreshCw />} label="Nạp lại mẫu" title={'Nạp lại thư viện và mẫu từ ' + props.library} onClick={A.reloadLibrary} />}</Group>
  </>;

  // Lề trái, phải riêng (đồng bộ với thước kẻ).
  const side = (k: 'left' | 'right', label: string) => {
    const v = k === 'left' ? state.page.marginLeft || state.page.marginX : state.page.marginRight || state.page.marginX;
    return <label className="rcheck">{label} <input key={v} className="w-dim" defaultValue={v} onBlur={(e) => { const c = toCm(e.target.value, NaN); if (!isNaN(c) && c >= 0) patch((s) => { const l = toCm(s.page.marginLeft || s.page.marginX, 2), r = toCm(s.page.marginRight || s.page.marginX, 2); setSideMargins(s, k === 'left' ? c : l, k === 'right' ? c : r); }); }} onKeyDown={(e) => { if (e.key === 'Enter') (e.target as HTMLInputElement).blur(); }} /></label>;
  };
  // Thụt lề của các đoạn đang chọn (giống hộp Paragraph của Word).
  const paras = () => { const out: { pos: number; attrs: any }[] = []; const { from, to, $from } = editor.state.selection; if (from === to) { for (let d = $from.depth; d > 0; d--) if ($from.node(d).type.name === 'paragraph') { out.push({ pos: $from.before(d), attrs: $from.node(d).attrs }); break; } } else editor.state.doc.nodesBetween(from, to, (n, pos) => { if (n.type.name === 'paragraph') { out.push({ pos, attrs: n.attrs }); return false; } return true; }); return out; };
  const indent = (k: 'indentLeft' | 'indentRight' | 'indentFirst', label: string) => {
    const cur = paras()[0]?.attrs?.[k];
    const v = cur == null ? '' : String(cur).replace('.', ',');
    return <label className="rcheck">{label} <input key={v + ':' + st.paraKey} className="w-dim" placeholder={k === 'indentFirst' ? 'mặc định' : '0'} defaultValue={v} onBlur={(e) => {
      const t = e.target.value.trim().replace(',', '.'), n = t === '' ? null : Number(t);
      if (n != null && isNaN(n)) return;
      const list = paras();
      if (!list.length) return;
      editor.chain().command(({ tr }) => { for (const p of list) { const node = tr.doc.nodeAt(p.pos); if (node) tr.setNodeMarkup(p.pos, undefined, { ...node.attrs, [k]: n === 0 && k !== 'indentFirst' ? null : n }); } return true; }).run();
    }} onKeyDown={(e) => { if (e.key === 'Enter') (e.target as HTMLInputElement).blur(); }} /></label>;
  };
  const pageIn = (k: string, label: string) => <label className="rcheck">{label} <input className="w-dim" value={state.page[k]} onChange={(e) => patch((s) => { s.page[k] = e.target.value; })} /></label>;
  const layout = () => <>
    <Group name="Giấy"><Col>
      <label className="rcheck">Khổ <select value={state.page.paper} onChange={(e) => patch((s) => { s.page.paper = e.target.value; })}>{['a4', 'a5', 'a3', 'iso-b5', 'us-letter'].map((p) => <option key={p} value={p}>{p.toUpperCase()}</option>)}</select></label>
      <label className="rcheck">Lề mẫu <select value="" onChange={(e) => { const m = e.target.value.split(' '); if (m.length === 3) patch((s) => { [s.page.marginX, s.page.marginTop, s.page.marginBottom] = m; delete s.page.marginLeft; delete s.page.marginRight; }); }}><option value="">chọn…</option><option value="2cm 2.5cm 2.5cm">Chuẩn</option><option value="1.5cm 1.8cm 1.6cm">Hẹp</option><option value="2.5cm 3cm 3cm">Rộng</option><option value="1.8cm 2.4cm 2cm">Đề kiểm tra</option></select></label></Col></Group>
    <Group name="Lề"><Col>{pageIn('marginTop', 'Trên')}{pageIn('marginBottom', 'Dưới')}</Col><Col>{side('left', 'Trái')}{side('right', 'Phải')}</Col></Group>
    <Group name="Thụt lề đoạn (cm)"><Col>{indent('indentLeft', 'Trái')}{indent('indentRight', 'Phải')}</Col><Col>{indent('indentFirst', 'Dòng đầu')}<span className="rnote">âm: thụt treo</span></Col></Group>
    <Group name="Chữ"><Col>
      <label className="rcheck">Font <select className="w-font" value={state.page.font} onChange={(e) => patch((s) => { s.page.font = e.target.value; })}>{[...new Set([state.page.font, 'Times New Roman', 'Arial', ...props.fonts])].map((f) => <option key={f}>{f}</option>)}</select></label>
      <Row>{pageIn('fontSize', 'Cỡ')}{pageIn('leading', 'Giãn dòng')}</Row></Col></Group>
    <Group name="Đánh số"><Col>
      <label className="rcheck">Cấu trúc <select value={state.hierarchy} onChange={(e) => patch((s) => { s.hierarchy = e.target.value; })}>{[['auto', 'Tự động'], ['book', 'Sách'], ['lesson', 'Bài học'], ['standalone', 'Độc lập']].map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></label>
      <label className="rcheck"><input type="checkbox" checked={state.start.outline} onChange={(e) => patch((s) => { s.start.outline = e.target.checked; })} />Mục lục đầu tài liệu</label></Col></Group>
    <Group name="Khoảng cách câu hỏi"><Col>{([['qSpacing', 'Giữa các câu'], ['stemSpacing', 'Đề – phương án']] as const).map(([k, l]) => <label key={k} className="rcheck">{l} <input className="w-dim" placeholder="tự động" value={state.ex[k]} onChange={(e) => patch((s) => { s.ex[k] = e.target.value; })} /></label>)}</Col>
      <Col>{([['lineSpacing', 'Dòng kẻ'], ['linesAbove', 'Trên dòng kẻ']] as const).map(([k, l]) => <label key={k} className="rcheck">{l} <input className="w-dim" value={state.ex[k]} onChange={(e) => patch((s) => { s.ex[k] = e.target.value; })} /></label>)}</Col>
      <Col><label className="rcheck" title="Khoảng cách giữa các hàng phương án A–D">Giữa phương án <select value={state.ex.optionGap ?? ''} onChange={(e) => patch((s) => { s.ex.optionGap = e.target.value; })}><option value="leading">đều như dòng chữ</option><option value="3pt">sát</option><option value="">thoáng</option></select></label>
        <label className="rcheck" title="Phân số nằm trong dòng chữ: cỡ vừa như LaTeX, hoặc to như phân số riêng dòng">Phân số trong dòng <select value={state.page.fracSize ?? 'large'} onChange={(e) => patch((s) => { s.page.fracSize = e.target.value; })}><option value="normal">vừa dòng</option><option value="large">to</option></select></label></Col></Group>
    <Group name="Trang"><Col>
      <label className="rcheck" title="Chữ mờ nằm chéo sau mọi trang, ví dụ BẢN NHÁP, LƯU HÀNH NỘI BỘ">Chữ chìm <input key={state.watermark || ''} className="w-dim" style={{ width: 110 }} placeholder="không có" defaultValue={state.watermark || ''} onBlur={(e) => patch((s) => { s.watermark = e.target.value.trim(); })} onKeyDown={(e) => { if (e.key === 'Enter') (e.target as HTMLInputElement).blur(); }} /></label>
      <label className="rcheck">Đoạn đang chọn: giãn dòng <select value={String(editor.getAttributes('paragraph').leading ?? '')} onChange={(e) => c().updateAttributes('paragraph', { leading: e.target.value === '' ? null : Number(e.target.value) }).run()}><option value="">mặc định</option><option value="0.5">1,0</option><option value="0.65">1,15</option><option value="1">1,5</option><option value="1.5">2,0</option></select></label>
    </Col></Group>
    <Group name="Tất cả"><Btn big icon={<Settings2 />} label="Tùy chọn" onClick={() => A.openOptions('page')} /></Group>
  </>;

  // Thẻ Tham chiếu như References của Word, dựng bằng nhãn/ref/cite/bibliography của Typst.
  const refs = () => <>
    <Group name="Mục lục">
      <Btn big icon={<ListTree />} label="Mục lục" title="Mục lục tự cập nhật theo tiêu đề" onClick={() => A.insertBlock({ type: 'toc' })} />
      <Col>
        <Btn icon={<ImageIcon />} label="Danh mục hình" title="Danh sách các hình có chú thích, kèm số trang" onClick={() => A.insertBlock({ type: 'toc', attrs: { title: 'Danh mục hình', target: 'image' } })} />
        <Btn icon={<Sheet />} label="Danh mục bảng" title="Danh sách các bảng có chú thích, kèm số trang" onClick={() => A.insertBlock({ type: 'toc', attrs: { title: 'Danh mục bảng', target: 'table' } })} />
        <Btn icon={<Sigma />} label="Danh mục công thức" onClick={() => A.insertBlock({ type: 'toc', attrs: { title: 'Danh mục công thức', target: 'equation' } })} />
      </Col>
    </Group>
    <Group name="Chú thích chân trang"><Btn big icon={<Superscript />} label="Chèn chú thích" title="Chú thích chân trang (Ctrl+Alt+F)" onClick={A.insertFootnote} /></Group>
    <Group name="Chú thích hình, bảng">
      <Btn big icon={<Captions />} label="Thêm chú thích" title="Đặt chú thích “Hình N: …”, “Bảng N: …” (tự đánh số) cho hình, bảng hoặc công thức đang chọn" onClick={() => A.openRef('caption')} />
      <Btn big icon={<Link2 />} label="Tham chiếu chéo" title="Chèn “xem Hình 2”, “Bảng 1”, “Mục 1.3”, “trang 5”… tự cập nhật số" onClick={() => A.openRef('xref')} />
      <Col><label className="rcheck" title="Đánh số (1), (2)… cho mọi công thức riêng dòng"><input type="checkbox" checked={!!state.eqNumbering} onChange={(e) => patch((s) => { s.eqNumbering = e.target.checked; })} />Đánh số công thức</label></Col>
    </Group>
    <Group name="Trích dẫn và tài liệu tham khảo">
      <Btn big icon={<Quote />} label="Chèn trích dẫn" title="Trích dẫn nguồn tại con trỏ: [1] hoặc (Tác giả, năm) tùy kiểu" onClick={() => A.openRef('cite')} />
      <Col>
        <Btn icon={<Library />} label="Thêm nguồn" title="Gõ thông tin một sách, bài báo, trang web…" onClick={() => A.openRef('sources')} />
        <Btn icon={<FileText />} label="Nạp tệp .bib" title="Dùng tệp BibTeX xuất từ Zotero, Mendeley, Google Scholar" onClick={() => loadBibFile(editor)} />
        <label className="rcheck">Kiểu <select value={st.bibStyle || 'ieee'} disabled={!st.bibStyle} title={st.bibStyle ? 'Kiểu trình bày trích dẫn và danh mục' : 'Chèn danh mục tài liệu tham khảo trước'} onChange={(e) => setBibStyle(editor, e.target.value)}>{STYLES.map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select></label>
      </Col>
      <Btn big icon={<BookText />} label="Tài liệu tham khảo" title="Danh mục tự sinh từ các nguồn đã trích dẫn" onClick={() => { const b = findBib(editor); if (b) { editor.commands.setNodeSelection(b.pos); editor.commands.scrollIntoView(); } else A.insertBlock({ type: 'bibliography' }); }} />
    </Group>
    <Group name="Lệnh Typst"><Btn big icon={<Braces />} label="Lệnh Typst" title="Mọi lệnh Typst thường dùng, điền tham số bằng biểu mẫu, xem trước ngay" onClick={A.typstCatalog} /></Group>
  </>;

  const exportTab = () => <>
    <Group name="PDF">
      <Btn big icon={<Users />} label="PDF học sinh" onClick={() => A.exportPdf(false)} />
      <Btn big icon={<GraduationCap />} label="PDF giáo viên" onClick={() => A.exportPdf(true)} />
      <Btn big icon={<FileDown />} label="Cả hai bản" onClick={() => A.exportPdf('both')} />
    </Group>
    <Group name="Word">
      <Btn big icon={<FileText />} label="Word học sinh" onClick={() => A.exportWord(false)} />
      <Btn big icon={<FileText />} label="Word giáo viên" onClick={() => A.exportWord(true)} />
    </Group>
    <Group name="Nhiều mã đề"><Btn big icon={<Shuffle />} label="Trộn đề" onClick={A.shuffle} /></Group>
    <Group name="Typst"><Btn big icon={<FileCode2 />} label="Xem mã" onClick={A.showCode} /><Btn big icon={<FileDown />} label="Lưu .typ" onClick={A.exportTyp} /></Group>
  </>;

  const view = () => <>
    <Group name="Kiểu soạn"><Btn big icon={<FileText />} label="Trang thật" title="Soạn ngay trên trang do Typst dựng" on={props.mode === 'real'} onClick={() => A.setMode('real')} /><Btn big icon={<Columns2 />} label="Song song" title="Trang gõ bên trái, PDF bên phải" on={props.mode === 'split'} onClick={() => A.setMode('split')} /></Group>
    <Group name="Khung"><Btn big icon={<PanelLeft />} label="Cấu trúc" on={props.navOpen} onClick={A.toggleNav} /><Btn big icon={<Ruler />} label="Thước" title="Thước kẻ: kéo để chỉnh lề trang và thụt lề đoạn" on={props.ruler} onClick={A.toggleRuler} /><Btn big icon={<Settings2 />} label="Thuộc tính" title="Bảng thuộc tính của đối tượng đang chọn (bên phải)" on={props.props} onClick={A.toggleProps} />{props.mode === 'split' && <Btn big icon={<PanelRight />} label="Xem trước" on={props.previewOpen} onClick={A.togglePreview} />}</Group>
    <Group name="Công cụ khối"><Col><label className="rcheck" title="Tắt: thanh công cụ của câu hỏi, hộp, hình… chỉ hiện khi đang soạn khối đó (bấm vào). Bật: hiện ngay khi rê chuột qua."><input type="checkbox" checked={!!props.hoverTools} onChange={A.toggleHoverTools} />Hiện khi rê chuột</label></Col></Group>
    <Group name="Bản xem trước"><Btn big icon={<Users />} label="Học sinh" on={!teacher} onClick={() => A.setTeacher(false)} /><Btn big icon={<GraduationCap />} label="Giáo viên" on={teacher} onClick={() => A.setTeacher(true)} /></Group>
    <Group name="Thu phóng"><Btn big icon={<ZoomOut />} label="Nhỏ" onClick={() => A.zoom(-0.1)} /><Btn big icon={<ZoomIn />} label="To" onClick={() => A.zoom(0.1)} /><Btn big icon={<RotateCcw />} label="Vừa khung" onClick={() => A.zoom(0)} /></Group>
    <Group name="Mã"><Btn big icon={<FileCode2 />} label="Mã Typst" onClick={A.showCode} /></Group>
    <Group name="Trợ giúp"><Btn big icon={<Keyboard />} label="Phím tắt" title="Bảng phím tắt (F1)" onClick={A.showKeys} /></Group>
  </>;

  const table = () => <>
    <Group name="Hàng"><Col><Btn icon={<span className="t">+↑</span>} label="Chèn trên" onClick={() => c().addRowBefore().run()} /><Btn icon={<span className="t">+↓</span>} label="Chèn dưới" onClick={() => c().addRowAfter().run()} /><Btn icon={<span className="t">⧉</span>} label="Nhân đôi" title="Nhân đôi hàng (chép cả nội dung)" onClick={() => duplicateRow(editor)} /></Col><Btn big icon={<Scissors />} label="Xóa hàng" onClick={() => c().deleteRow().run()} /></Group>
    <Group name="Cột"><Col><Btn icon={<span className="t">+←</span>} label="Chèn trái" onClick={() => c().addColumnBefore().run()} /><Btn icon={<span className="t">+→</span>} label="Chèn phải" onClick={() => c().addColumnAfter().run()} /><Btn icon={<span className="t">⧉</span>} label="Nhân đôi" title="Nhân đôi cột (chép cả nội dung)" onClick={() => duplicateColumn(editor)} /></Col><Btn big icon={<Scissors />} label="Xóa cột" onClick={() => c().deleteColumn().run()} /></Group>
    <Group name="Chọn"><Col><Btn icon={<span className="t">▭</span>} label="Hàng" onClick={() => selectCells(editor, 'row')} /><Btn icon={<span className="t">▯</span>} label="Cột" onClick={() => selectCells(editor, 'column')} /><Btn icon={<span className="t">▦</span>} label="Bảng" onClick={() => selectCells(editor, 'table')} /></Col></Group>
    <Group name="Nét viền"><PenPicker /></Group>
    <Group name="Viền ô"><div className="border-grid">
      {([['all', '▦', 'Tất cả viền', 'Tất cả'], ['outer', '□', 'Viền ngoài', 'Ngoài'], ['inner', '┼', 'Viền trong', 'Trong'], ['none', '▢̸', 'Không viền', 'Không'], ['top', '▔', 'Viền trên', 'Trên'], ['bottom', '▁', 'Viền dưới', 'Dưới'], ['left', '▏', 'Viền trái', 'Trái'], ['right', '▕', 'Viền phải', 'Phải']] as const).map(([m, g, t, l]) =>
        <button key={m} title={t + ' bằng nét đang chọn, cho các ô đang chọn (kéo chuột để chọn nhiều ô)'} onMouseDown={noBlur} onClick={() => setBorders(editor, m)}><span>{g}</span>{l}</button>)}
    </div></Group>
    <Group name="Tô nền"><ColorMenu icon={<span className="t big">▩</span>} colors={FILLS} bar="#FFF3A3" title="Màu nền các ô đang chọn" onPick={(x) => c().setCellAttribute('fill', x).run()} /></Group>
    <Group name="Căn ô"><AlignGrid editor={editor} /></Group>
    <Group name="Kích thước"><SizeBox editor={editor} /></Group>
    <Group name="Ô"><Btn big icon={<TableIcon />} label="Gộp ô" onClick={() => c().mergeCells().run()} /><Btn big icon={<Columns2 />} label="Tách ô" onClick={() => c().splitCell().run()} /><Btn big icon={<Type />} label="Hàng tiêu đề" onClick={() => c().toggleHeaderRow().run()} /></Group>
    <Group name="Bảng"><Btn big icon={<Baseline />} label="Bảng màu" title="Hàng tiêu đề nền màu chủ đạo, hàng chẵn nền nhạt" on={!!st.look} onClick={() => c().updateAttributes('table', { look: st.look ? 'grid' : 'theme' }).run()} /><Btn big icon={<Eraser />} label="Không viền" on={st.bare} onClick={() => c().updateAttributes('table', { look: st.bare ? 'grid' : 'none' }).run()} /><Btn big icon={<AlignCenter />} label="Căn giữa ô" on={!!st.center} onClick={() => c().updateAttributes('table', { center: !st.center }).run()} /><Btn big icon={<Eraser />} label="Xóa bảng" onClick={() => c().deleteTable().run()} /></Group>
  </>;

  // Thẻ Dạy học: các khối và thao tác theo công việc của giáo viên.
  const box = (kind: string, title: string, show = 'always') => A.insertBlock({ type: 'vpBox', attrs: { kind, title, show }, content: [{ type: 'paragraph' }] });
  const teach = () => <>
    <Group name="Khối dạy học">
      <Btn big icon={<BookOpen />} label="Ví dụ" title="Ví dụ có lời giải" onClick={() => A.insertBlock(exampleJSON())} />
      <Btn big icon={<Users />} label="Hoạt động" title="Khối hoạt động học" onClick={() => box('activity', 'Hoạt động.')} />
      <Btn big icon={<FlaskConical />} label="Thí nghiệm" title="Khối thí nghiệm, thực hành" onClick={() => box('experiment', 'Thí nghiệm.')} />
      <Btn big icon={<Lightbulb />} label="Gợi ý" title="Gợi ý cho học sinh" onClick={() => box('hint', 'Gợi ý.')} />
      <Btn big icon={<NotebookPen />} label="Ghi chú GV" title="Chỉ hiện ở bản giáo viên" onClick={() => box('teacher', 'Ghi chú cho giáo viên.', 'teacher')} />
    </Group>
    <Group name="Hộp nhấn">
      {([['tip', 'Mẹo', <Lightbulb />], ['trap', 'Bẫy', <AlertTriangle />], ['insight', 'Bản chất', <Search />], ['proof', 'Chứng minh', <ScrollText />]] as const).map(([k, l, i]) =>
        <Btn key={k} big icon={i} label={l} title={CALLOUTS[k].label + ' (hộp có thanh màu bên trái)'} onClick={() => box(k, CALLOUTS[k].title)} />)}
    </Group>
    <Group name="Khung mẫu">
      <Btn big icon={<LayoutTemplate />} label="Khung hoạt động" title="Mục tiêu, nhiệm vụ, tổ chức, thời lượng, sản phẩm, đánh giá" onClick={A.activityFrame} />
      <Btn big icon={<FlaskConical />} label="Khung thực hành" title="Mục đích, dụng cụ, bố trí, dự đoán, tiến hành, bảng số liệu, xử lý, kết luận" onClick={A.practiceFrame} />
      <Btn big icon={<TableIcon />} label="Tiêu chí đánh giá" title="Bảng tiêu chí và mức đạt (rubric)" onClick={A.rubric} />
      <Btn big icon={<BookCheck />} label="Khung bài ôn tập" onClick={A.reviewLesson} />
    </Group>
    <Group name="Đề kiểm tra">
      <Btn big icon={<Columns2 />} label="Nhóm câu" title="Gộp các câu đang chọn thành nhóm dùng chung đoạn dẫn (không chọn câu nào: tạo nhóm mới)" onClick={A.makeGroup} />
      <Btn big icon={<TableIcon />} label="Ma trận đề" title="Thống kê đề theo chủ đề, mức độ; đặt yêu cầu và lấy câu từ kho" onClick={A.openMatrix} />
    </Group>
    <Group name="Kho học liệu">
      <Btn big icon={<BookMarked />} label="Mở kho" title="Tìm và chèn câu hỏi, ví dụ đã lưu" onClick={A.openBank} />
      <Btn big icon={<KeyRound />} label="Lưu vào kho" title="Lưu câu hỏi, ví dụ hoặc khối đang chọn vào kho" onClick={A.saveToBank} />
    </Group>
    <Group name="Trước khi in"><Btn big icon={<CircleAlert />} label="Kiểm tra" title="Tìm câu thiếu đáp án, phương án trùng, lỗi dựng trang…" onClick={A.checkDoc} /></Group>
    <Group name="Bản xem"><Btn big icon={<Users />} label="Học sinh" on={!teacher} onClick={() => A.setTeacher(false)} /><Btn big icon={<GraduationCap />} label="Giáo viên" on={teacher} onClick={() => A.setTeacher(true)} /></Group>
  </>;

  const bodies: Record<string, () => React.ReactNode> = { home, insert, question, teach, design, layout, refs, export: exportTab, view, table };
  const active = tab === 'table' && !st.table ? 'home' : tab;
  // Số nhóm hiện đầy đủ (tính từ trái); nhóm từ vị trí cut trở đi thu gọn. Đo lại khi đổi thẻ hoặc đổi bề rộng.
  const body = useRef<HTMLDivElement>(null);
  const [k, setK] = useState(0); // số bước thu gọn đã áp dụng
  const count = useRef(0), total = useRef(0);
  count.current = 0;
  const take = () => count.current++;
  const N = total.current || 99;
  const small = Math.max(0, N - k), cut = k > N ? Math.max(0, 2 * N - k) : 999;
  useEffect(() => { setK(0); }, [active]);
  useEffect(() => {
    const el = body.current;
    if (!el) return;
    let w = el.clientWidth;
    const ro = new ResizeObserver(() => { if (el.clientWidth > w + 4) setK(0); else if (el.scrollWidth > el.clientWidth + 2) setK((x) => x + 1); w = el.clientWidth; });
    ro.observe(el);
    return () => ro.disconnect();
  }, []);
  useLayoutEffect(() => {
    const el = body.current;
    total.current = count.current;
    if (el && el.scrollWidth > el.clientWidth + 2 && k < 2 * count.current) setK(k + 1);
  });
  return (
    <div className="ribbon">
      <div className="tabs">
        <button className="file" onClick={props.onFile}>Tệp</button>
        {TABS.map(([id, l]) => <button key={id} className={active === id ? 'on' : ''} onMouseDown={noBlur} onClick={() => setTab(id)}>{l}</button>)}
        {st.table && <button className={'ctx' + (active === 'table' ? ' on' : '')} onMouseDown={noBlur} onClick={() => setTab('table')}>Bảng</button>}
        <span className="spacer" />
        <div className="seg" title="Bản đang xem trước"><button className={!teacher ? 'on' : ''} onMouseDown={noBlur} onClick={() => A.setTeacher(false)}>Học sinh</button><button className={teacher ? 'on' : ''} onMouseDown={noBlur} onClick={() => A.setTeacher(true)}>Giáo viên</button></div>
        <button className="primary" onMouseDown={noBlur} onClick={() => A.exportPdf(teacher)}><FileDown size={15} />Xuất PDF</button>
      </div>
      <div className="rbody" ref={body}><Fold.Provider value={{ take, small, cut }}>{bodies[active]?.()}</Fold.Provider></div>
    </div>
  );
}
