import { useEditorState, type Editor } from '@tiptap/react';
import { useEffect, useRef, useState } from 'react';
import {
  AlignCenter, AlignJustify, AlignLeft, AlignRight, AlertTriangle, Bold, BookOpen, BookMarked, CheckSquare, ClipboardPaste, Code2, Columns2, Eraser, FileCode2, FileDown, FileText, FlaskConical,
  Highlighter, IndentDecrease, IndentIncrease, Italic, KeyRound, Lightbulb, List, ListChecks, ListOrdered, MessageSquareText, Minus, PanelLeft, PanelRight, PencilLine, RefreshCw, PencilRuler,
  Redo2, RotateCcw, Tag, LayoutTemplate, BookCheck, Ruler, CircleAlert, Megaphone, Scissors, Search, Settings2, Shuffle, Sigma, SquareCheckBig, SquareFunction, StickyNote, Strikethrough, Subscript, Superscript, Table as TableIcon, TextCursorInput, Type, Underline, Undo2, ZoomIn, ZoomOut, NotebookPen, Baseline, GraduationCap, Users, SeparatorHorizontal, ScrollText,
} from 'lucide-react';
import G from '../gen.ts';
import { BADGES, exampleJSON } from '../editor/nodes.tsx';
import { CALLOUTS } from '../export/typst.ts';
import type { GenState } from '../types.ts';
import { Gallery, themeHex, type Patch } from './Options.tsx';

export interface Actions {
  insertBlock(json: any | any[]): void; reviewLesson(): void; insertQuestion(type: string): void; insertFigure(kind: 'cetz' | 'image' | 'typst' | 'draw'): void; reloadLibrary(): void;
  importText(): void; importTyp(): void; shuffle(): void; showCode(): void; find(): void; openOptions(section: string): void;
  exportPdf(teacher: boolean | 'both'): void; exportWord(teacher: boolean): void; exportTyp(): void;
  setTeacher(v: boolean): void; setMode(m: 'real' | 'split'): void; togglePreview(): void; toggleNav(): void; zoom(d: number): void; exam2025(): void; openFile(): void;
}
export interface RibbonProps { editor: Editor; state: GenState; patch: Patch; actions: Actions; teacher: boolean; mode: 'real' | 'split'; previewOpen: boolean; navOpen: boolean; zoom: number; fonts: string[]; tab: string; setTab: (t: string) => void; onFile: () => void; library: string }

const noBlur = (e: React.MouseEvent) => { if (!(e.target as HTMLElement).closest('input,select')) e.preventDefault(); };
export function Btn({ icon, label, onClick, on, big, title, disabled }: { icon: React.ReactNode; label?: string; onClick: () => void; on?: boolean; big?: boolean; title?: string; disabled?: boolean }) {
  return <button className={'rb' + (big ? ' big' : '') + (on ? ' on' : '')} title={title || label} disabled={disabled} onMouseDown={noBlur} onClick={onClick}>{icon}{label && <span>{label}</span>}</button>;
}
const Group = ({ name, children }: { name: string; children: React.ReactNode }) => <div className="rg"><div className="rg-in">{children}</div><div className="rg-name">{name}</div></div>;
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

export const TABS: [string, string][] = [['home', 'Trang chủ'], ['insert', 'Chèn'], ['question', 'Câu hỏi'], ['design', 'Thiết kế'], ['layout', 'Bố cục'], ['export', 'Xuất bản'], ['view', 'Xem']];

export function Ribbon(props: RibbonProps) {
  const { editor, state, patch, actions: A, teacher, tab, setTab } = props;
  const st = useEditorState({ editor, selector: ({ editor: e }) => ({
    bold: e.isActive('bold'), italic: e.isActive('italic'), underline: e.isActive('underline'), strike: e.isActive('strike'), sub: e.isActive('subscript'), sup: e.isActive('superscript'),
    bullet: e.isActive('bulletList'), ordered: e.isActive('orderedList'), listStyle: e.getAttributes('orderedList').style || '1.',
    align: ['center', 'right', 'justify', 'left'].find((a) => e.isActive({ textAlign: a })) || 'justify',
    block: e.isActive('heading') ? 'h' + e.getAttributes('heading').level : e.isActive('vpSection') ? (e.getAttributes('vpSection').variant === 'part' ? 'part' : 'section') : e.isActive('vpInstructions') ? 'instr' : 'p',
    reset: e.getAttributes('vpInstructions').reset, font: e.getAttributes('textStyle').fontFamily || '', size: e.getAttributes('textStyle').fontSize || '',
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
        <Btn icon={<Eraser />} title="Xóa định dạng" onClick={() => c().unsetAllMarks().run()} />
      </Row>
      <Row>
        <Btn icon={<Bold />} title="Đậm (Ctrl+B)" on={st.bold} onClick={() => c().toggleBold().run()} />
        <Btn icon={<Italic />} title="Nghiêng (Ctrl+I)" on={st.italic} onClick={() => c().toggleItalic().run()} />
        <Btn icon={<Underline />} title="Gạch chân (Ctrl+U)" on={st.underline} onClick={() => c().toggleUnderline().run()} />
        <Btn icon={<Strikethrough />} title="Gạch ngang" on={st.strike} onClick={() => c().toggleStrike().run()} />
        <Btn icon={<Subscript />} title="Chỉ số dưới (Ctrl+,)" on={st.sub} onClick={() => c().toggleSubscript().run()} />
        <Btn icon={<Superscript />} title="Chỉ số trên (Ctrl+.)" on={st.sup} onClick={() => c().toggleSuperscript().run()} />
        <ColorMenu icon={<Highlighter />} colors={MARKS} bar="#FFE066" title="Tô nền chữ" onPick={(x) => (x ? c().setHighlight({ color: x }).run() : c().unsetHighlight().run())} />
        <ColorMenu icon={<Baseline />} colors={COLORS} bar="#E53E3E" title="Màu chữ" onPick={(x) => (x ? c().setColor(x).run() : c().unsetColor().run())} />
      </Row></Col></Group>
    <Group name="Đoạn văn"><Col>
      <Row>
        <Btn icon={<List />} title="Danh sách chấm" on={st.bullet} onClick={() => c().toggleBulletList().run()} />
        <Btn icon={<ListOrdered />} title="Danh sách đánh số" on={st.ordered} onClick={() => c().toggleOrderedList().run()} />
        <select className="w-list" value={st.listStyle} title="Kiểu đánh số" onChange={(e) => list(e.target.value)}>{['1.', '1)', 'a)', 'a.', 'A.', 'i)', 'I.'].map((s) => <option key={s}>{s}</option>)}</select>
        <Btn icon={<IndentDecrease />} title="Giảm cấp" onClick={() => c().liftListItem('listItem').run()} />
        <Btn icon={<IndentIncrease />} title="Tăng cấp" onClick={() => c().sinkListItem('listItem').run()} />
      </Row>
      <Row>{([['left', <AlignLeft />], ['center', <AlignCenter />], ['right', <AlignRight />], ['justify', <AlignJustify />]] as const).map(([a, i]) => <Btn key={a} icon={i} title={{ left: 'Căn trái', center: 'Căn giữa', right: 'Căn phải', justify: 'Căn đều' }[a]} on={st.align === a} onClick={() => c().setTextAlign(a).run()} />)}</Row></Col></Group>
    <Group name="Kiểu"><div className="styles">
      {([['p', 'Nội dung'], ['h1', 'Mục 1'], ['h2', 'Mục 2'], ['h3', 'Mục 3'], ['section', 'Nhãn phần'], ['part', 'Phần đề'], ['instr', 'Hướng dẫn']] as const).map(([v, l]) => <button key={v} className={'style-' + v + (st.block === v ? ' on' : '')} onMouseDown={noBlur} onClick={() => setBlock(v)}>{l}</button>)}
    </div></Group>
    <Group name="Nhãn"><BadgeMenu editor={editor} /></Group>
    <Group name="Công thức"><Btn big icon={<Sigma />} label="Công thức" title="Chèn công thức (Ctrl+M)" onClick={() => (editor.commands as any).insertMath()} /></Group>
    <Group name="Hình"><Btn big icon={<PencilRuler />} label="Hình" title="Vẽ mới, hình mẫu, ảnh từ máy" onClick={() => A.insertFigure('cetz')} /></Group>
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
      <Btn big icon={<Sigma />} label="Trong dòng" onClick={() => (editor.commands as any).insertMath()} />
      <Btn big icon={<SquareFunction />} label="Riêng dòng" onClick={() => (editor.commands as any).insertMathBlock()} />
    </Group>
    <Group name="Hình">
      <Btn big icon={<PencilRuler />} label="Hình" title="Vẽ mới, hình mẫu, ảnh từ máy" onClick={() => A.insertFigure('cetz')} />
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
    <Group name="Khác"><Col>
      <Btn icon={<SeparatorHorizontal />} label="Ngắt trang" title="Ctrl+Enter" onClick={() => A.insertBlock({ type: 'pageBreak' })} />
      <Btn icon={<Minus />} label="Đường kẻ" onClick={() => c().setHorizontalRule().run()} />
      </Col><Btn big icon={<Code2 />} label="Mã Typst" onClick={() => A.insertFigure('typst')} /></Group>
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
        <label className="rcheck"><input type="checkbox" checked={state.end.keys} onChange={(e) => patch((s) => { s.end.keys = e.target.checked; })} />Đáp án ở cuối tài liệu</label>
        <label className="rcheck"><input type="checkbox" checked={state.end.solutions} onChange={(e) => patch((s) => { s.end.solutions = e.target.checked; })} />Lời giải ở cuối (bản HS)</label>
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

  const pageIn = (k: string, label: string) => <label className="rcheck">{label} <input className="w-dim" value={state.page[k]} onChange={(e) => patch((s) => { s.page[k] = e.target.value; })} /></label>;
  const layout = () => <>
    <Group name="Giấy"><Col>
      <label className="rcheck">Khổ <select value={state.page.paper} onChange={(e) => patch((s) => { s.page.paper = e.target.value; })}>{['a4', 'a5', 'a3', 'iso-b5', 'us-letter'].map((p) => <option key={p} value={p}>{p.toUpperCase()}</option>)}</select></label>
      <label className="rcheck">Lề mẫu <select value="" onChange={(e) => { const m = e.target.value.split(' '); if (m.length === 3) patch((s) => { [s.page.marginX, s.page.marginTop, s.page.marginBottom] = m; }); }}><option value="">chọn…</option><option value="2cm 2.5cm 2.5cm">Chuẩn</option><option value="1.5cm 1.8cm 1.6cm">Hẹp</option><option value="2.5cm 3cm 3cm">Rộng</option><option value="1.8cm 2.4cm 2cm">Đề kiểm tra</option></select></label></Col></Group>
    <Group name="Lề"><Col>{pageIn('marginTop', 'Trên')}{pageIn('marginBottom', 'Dưới')}</Col><Col>{pageIn('marginX', 'Trái – phải')}</Col></Group>
    <Group name="Chữ"><Col>
      <label className="rcheck">Font <select className="w-font" value={state.page.font} onChange={(e) => patch((s) => { s.page.font = e.target.value; })}>{[...new Set([state.page.font, 'Times New Roman', 'Arial', ...props.fonts])].map((f) => <option key={f}>{f}</option>)}</select></label>
      <Row>{pageIn('fontSize', 'Cỡ')}{pageIn('leading', 'Giãn dòng')}</Row></Col></Group>
    <Group name="Đánh số"><Col>
      <label className="rcheck">Cấu trúc <select value={state.hierarchy} onChange={(e) => patch((s) => { s.hierarchy = e.target.value; })}>{[['auto', 'Tự động'], ['book', 'Sách'], ['lesson', 'Bài học'], ['standalone', 'Độc lập']].map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></label>
      <label className="rcheck"><input type="checkbox" checked={state.start.outline} onChange={(e) => patch((s) => { s.start.outline = e.target.checked; })} />Mục lục đầu tài liệu</label></Col></Group>
    <Group name="Khoảng cách câu hỏi"><Col>{([['qSpacing', 'Giữa các câu'], ['stemSpacing', 'Đề – phương án']] as const).map(([k, l]) => <label key={k} className="rcheck">{l} <input className="w-dim" placeholder="tự động" value={state.ex[k]} onChange={(e) => patch((s) => { s.ex[k] = e.target.value; })} /></label>)}</Col>
      <Col>{([['lineSpacing', 'Dòng kẻ'], ['linesAbove', 'Trên dòng kẻ']] as const).map(([k, l]) => <label key={k} className="rcheck">{l} <input className="w-dim" value={state.ex[k]} onChange={(e) => patch((s) => { s.ex[k] = e.target.value; })} /></label>)}</Col></Group>
    <Group name="Tất cả"><Btn big icon={<Settings2 />} label="Tùy chọn" onClick={() => A.openOptions('page')} /></Group>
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
    <Group name="Khung"><Btn big icon={<PanelLeft />} label="Cấu trúc" on={props.navOpen} onClick={A.toggleNav} />{props.mode === 'split' && <Btn big icon={<PanelRight />} label="Xem trước" on={props.previewOpen} onClick={A.togglePreview} />}</Group>
    <Group name="Bản xem trước"><Btn big icon={<Users />} label="Học sinh" on={!teacher} onClick={() => A.setTeacher(false)} /><Btn big icon={<GraduationCap />} label="Giáo viên" on={teacher} onClick={() => A.setTeacher(true)} /></Group>
    <Group name="Thu phóng"><Btn big icon={<ZoomOut />} label="Nhỏ" onClick={() => A.zoom(-0.1)} /><Btn big icon={<ZoomIn />} label="To" onClick={() => A.zoom(0.1)} /><Btn big icon={<RotateCcw />} label="Vừa khung" onClick={() => A.zoom(0)} /></Group>
    <Group name="Mã"><Btn big icon={<FileCode2 />} label="Mã Typst" onClick={A.showCode} /></Group>
  </>;

  const table = () => <>
    <Group name="Hàng"><Col><Btn icon={<span className="t">+↑</span>} label="Chèn trên" onClick={() => c().addRowBefore().run()} /><Btn icon={<span className="t">+↓</span>} label="Chèn dưới" onClick={() => c().addRowAfter().run()} /></Col><Btn big icon={<Scissors />} label="Xóa hàng" onClick={() => c().deleteRow().run()} /></Group>
    <Group name="Cột"><Col><Btn icon={<span className="t">+←</span>} label="Chèn trái" onClick={() => c().addColumnBefore().run()} /><Btn icon={<span className="t">+→</span>} label="Chèn phải" onClick={() => c().addColumnAfter().run()} /></Col><Btn big icon={<Scissors />} label="Xóa cột" onClick={() => c().deleteColumn().run()} /></Group>
    <Group name="Ô"><Btn big icon={<TableIcon />} label="Gộp ô" onClick={() => c().mergeCells().run()} /><Btn big icon={<Columns2 />} label="Tách ô" onClick={() => c().splitCell().run()} /><Btn big icon={<Type />} label="Hàng tiêu đề" onClick={() => c().toggleHeaderRow().run()} /></Group>
    <Group name="Bảng"><Btn big icon={<Baseline />} label="Bảng màu" title="Hàng tiêu đề nền màu chủ đạo, hàng chẵn nền nhạt" on={!!st.look} onClick={() => c().updateAttributes('table', { look: st.look ? 'grid' : 'theme' }).run()} /><Btn big icon={<Eraser />} label="Không viền" on={st.bare} onClick={() => c().updateAttributes('table', { look: st.bare ? 'grid' : 'none' }).run()} /><Btn big icon={<AlignCenter />} label="Căn giữa ô" on={!!st.center} onClick={() => c().updateAttributes('table', { center: !st.center }).run()} /><Btn big icon={<Eraser />} label="Xóa bảng" onClick={() => c().deleteTable().run()} /></Group>
  </>;

  const bodies: Record<string, () => React.ReactNode> = { home, insert, question, design, layout, export: exportTab, view, table };
  const active = tab === 'table' && !st.table ? 'home' : tab;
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
      <div className="rbody">{bodies[active]?.()}</div>
    </div>
  );
}
