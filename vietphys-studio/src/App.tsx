import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { EditorContent, useEditor, type Editor } from '@tiptap/react';
import { NodeSelection, Selection, TextSelection } from '@tiptap/pm/state';
import { CellSelection } from '@tiptap/pm/tables';
import { ContextMenu, type MenuItem } from './ui/ContextMenu.tsx';
import { buildMenu } from './ui/contextItems.tsx';
import { AlertCircle, Check, ChevronLeft, ChevronRight, FolderOpen, Loader2, Redo2, Save, Undo2 } from 'lucide-react';
import G, { loadGenerator } from './gen.ts';
import { extensions } from './editor/extensions.ts';
import { mathUi } from './editor/math.ts';
import { blockUi, clearSnippets, exampleJSON, setSnippetPrelude, groupAddQuestion, makeGroup, questionJSON, ungroup } from './editor/nodes.tsx';
import { documentSource } from './export/typst.ts';
import { exportDocx } from './export/docx.ts';
import { importTyp } from './importers/typ.ts';
import { shuffleDoc } from './shuffle.ts';
import { activityFrame, exam2025, fromPreset, practiceFrame, reviewChapter, reviewLesson, rubricTable } from './templates.ts';
import { bank, detach, plainText } from './bank.ts';
import { checkDoc } from './check.ts';
import { BankPanel, BankSaveDialog, bankUi } from './ui/Bank.tsx';
import { Properties } from './ui/Properties.tsx';
import { MatrixDialog } from './ui/Matrix.tsx';
import { importDocx } from './importers/docx.ts';
import { docxText, importDocxDocument, looksLikeExam } from './importers/docx-doc.ts';
import { assets } from './store.ts';
import { Layers } from './real/layers.ts';
import { realHooks, realKey, setReal } from './real/plugin.ts';
import type { Diagnostic, DocFile, GenState, PMNode, Project, ProjectFile, Settings } from './types.ts';
import { ProjectPanel } from './ui/Project.tsx';
import { Ruler, toCm } from './ui/Ruler.tsx';
import { Backstage } from './ui/Backstage.tsx';
import { addImageFile, CodeDialog, FigureDialog, FindBar, ImportTextDialog, Modal, pickImages, ShuffleDialog } from './ui/Dialogs.tsx';
import { DrawScreen } from './ui/DrawScreen.tsx';
import { MathEditor } from './ui/MathEditor.tsx';
import { OptionsDialog, themeHex } from './ui/Options.tsx';
import { Preview, type PreviewHandle } from './ui/Preview.tsx';
import { Ribbon, type Actions } from './ui/Ribbon.tsx';
import { SHORTCUTS } from './editor/keys.ts';
import { CaptionDialog, captionTarget, CiteDialog, XrefDialog } from './ui/References.tsx';
import { TypstCatalog } from './ui/TypstCatalog.tsx';
import { PageBand, usePageBands } from './ui/PageBands.tsx';
import { IconPicker } from './ui/IconPicker.tsx';
import { faUi } from './editor/faicon.ts';

const FILTER = [{ name: 'Tài liệu Vietphys', extensions: ['vps'] }];
const base = (p: string | null) => (p ? p.split(/[\\/]/).pop()!.replace(/\.vps$/i, '') : 'Tài liệu mới');
const PAPER_CM: Record<string, number> = { a4: 21, a5: 14.8, a3: 29.7, 'iso-b5': 17.6, 'us-letter': 21.59 };
const toB64 = (s: string) => { const b = new TextEncoder().encode(s); let t = ''; for (let i = 0; i < b.length; i += 8192) t += String.fromCharCode(...b.subarray(i, i + 8192)); return btoa(t); };
const clone = <T,>(x: T): T => JSON.parse(JSON.stringify(x));

// Bổ sung khóa còn thiếu khi mở tệp tạo từ phiên bản cũ.
function mergeState(saved: any): GenState {
  const merge = (b: any, s: any): any => (b && typeof b === 'object' && !Array.isArray(b) ? Object.fromEntries([...new Set([...Object.keys(b), ...Object.keys(s || {})])].map((k) => [k, k in b ? (s && k in s ? merge(b[k], s[k]) : b[k]) : s[k]])) : s === undefined ? b : s);
  return merge(G.baseState(saved?.engine === 'workbook' ? 'workbook' : 'setup'), saved);
}

const labelText = (n: any): string => n.textBetween(0, n.content.size, ' ', (leaf: any) => (leaf.type.name === 'mathInline' ? (leaf.attrs.typst ?? leaf.attrs.latex).replace(/"/g, '') : ' '));
interface NavItem { pos: number; level: number; label: string; kind: string }
function outline(editor: Editor): { items: NavItem[]; questions: number; words: number } {
  const items: NavItem[] = [];
  let q = 0, total = 0, words = 0;
  editor.state.doc.forEach((n, pos) => {
    words += (n.textContent.match(/\S+/g) || []).length;
    if (n.type.name === 'vpChapter') items.push({ pos, level: 0, kind: 'chapter', label: (n.attrs.num ? `Chương ${n.attrs.num}. ` : '') + (n.attrs.title || 'Chương') });
    else if (n.type.name === 'vpLesson') items.push({ pos, level: 1, kind: 'lesson', label: (n.attrs.num ? `Bài ${n.attrs.num}. ` : '') + (n.attrs.title || 'Bài') });
    else if (n.type.name === 'heading') items.push({ pos, level: 1 + n.attrs.level, kind: 'heading', label: labelText(n) || 'Mục' });
    else if (n.type.name === 'vpSection') items.push({ pos, level: 2, kind: 'heading', label: labelText(n) || 'Phần' });
    else if (n.type.name === 'vpInstructions' && n.attrs.reset) q = 0;
    else if (n.type.name === 'vpQuestion' || n.type.name === 'vpGroup') {
      // Câu trong nhóm dùng chung đoạn dẫn được liệt kê như câu thường, thụt vào dưới nhãn nhóm.
      const qs: [any, number][] = [];
      if (n.type.name === 'vpGroup') { items.push({ pos, level: 3, kind: 'group', label: 'Nhóm câu dùng chung đoạn dẫn' }); n.forEach((c, off) => { if (c.type.name === 'vpQuestion') qs.push([c, pos + 1 + off]); }); }
      else qs.push([n, pos]);
      for (const [c, cp] of qs) {
        q++; total++;
        const ok = c.attrs.qtype === 'mcq' ? hasChild(c, (x) => x.attrs.correct) : c.attrs.qtype === 'tf' ? hasChild(c, (x) => x.attrs.value) : c.attrs.qtype === 'short' ? !!c.attrs.ans : true;
        items.push({ pos: cp, level: n.type.name === 'vpGroup' ? 5 : 4, kind: 'q' + (ok ? '' : ' missing'), label: `Câu ${q}. ${c.firstChild ? labelText(c.firstChild).slice(0, 60) : ''}` });
      }
    }
  });
  return { items, questions: total, words };
}
const hasChild = (n: any, f: (c: any) => any) => { let r = false; n.forEach((c: any) => { if (f(c)) r = true; }); return r; };

const SLASH: [string, string, (a: Actions) => void][] = [
  ['Câu trắc nghiệm', 'trac nghiem mcq', (a) => a.insertQuestion('mcq')], ['Câu đúng / sai', 'dung sai tf', (a) => a.insertQuestion('tf')],
  ['Câu trả lời ngắn', 'tra loi ngan', (a) => a.insertQuestion('short')], ['Câu tự luận', 'tu luan', (a) => a.insertQuestion('essay')],
  ['Vẽ', 've bang ve draw hinh', (a) => a.insertFigure('draw')], ['Hình mẫu', 'hinh mau thu vien cetz', (a) => a.insertFigure('cetz')], ['Ảnh', 'anh hinh', (a) => a.insertFigure('image')],
  ['Định nghĩa', 'dinh nghia hop', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'definition' }, content: [{ type: 'paragraph' }] })],
  ['Lưu ý', 'luu y hop', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'warning', title: 'Lưu ý' }, content: [{ type: 'paragraph' }] })],
  ['Giấy nhớ', 'giay nho ghi nho', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'sticky', title: 'Ghi nhớ' }, content: [{ type: 'paragraph' }] })],
  ['Bài học', 'bai hoc', (a) => a.insertBlock({ type: 'vpLesson' })], ['Chương', 'chuong', (a) => a.insertBlock({ type: 'vpChapter' })],
  ['Nhãn phần', 'nhan phan', (a) => a.insertBlock({ type: 'vpSection' })], ['Hướng dẫn làm bài', 'huong dan', (a) => a.insertBlock({ type: 'vpInstructions', attrs: { reset: true } })],
  ['Hai cột', 'hai cot', (a) => a.insertBlock({ type: 'columns', content: [{ type: 'column', content: [{ type: 'paragraph' }] }, { type: 'column', content: [{ type: 'paragraph' }] }] })],
  ['Ngắt trang', 'ngat trang', (a) => a.insertBlock({ type: 'pageBreak' })],
  ['Yêu cầu cần đạt', 'yeu cau can dat', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'require', title: 'Yêu cầu cần đạt.' }, content: [{ type: 'paragraph' }] })],
  ['Ghi nhớ (khung)', 'ghi nho khung', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'remember', title: 'Ghi nhớ.' }, content: [{ type: 'paragraph' }] })],
  ['Lỗi thường gặp', 'loi thuong gap bay', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'mistake', title: 'Lỗi thường gặp.' }, content: [{ type: 'paragraph' }] })],
  ...([['Mẹo', 'meo tip', 'tip', 'MẸO'], ['Bẫy thường gặp', 'bay thuong gap trap', 'trap', 'BẪY THƯỜNG GẶP'], ['Hiểu bản chất', 'hieu ban chat insight', 'insight', 'HIỂU BẢN CHẤT'], ['Chứng minh chi tiết', 'chung minh proof', 'proof', 'CHỨNG MINH CHI TIẾT']] as const)
    .map(([l, k, kind, title]): [string, string, (a: Actions) => void] => [l, k, (a) => a.insertBlock({ type: 'vpBox', attrs: { kind, title }, content: [{ type: 'paragraph' }] })]),
  ['Ví dụ có lời giải', 'vi du loi giai', (a) => a.insertBlock(exampleJSON())],
  ['Phần đề', 'phan de nhan nho', (a) => a.insertBlock({ type: 'vpSection', attrs: { variant: 'part' } })],
  ['Khung bài ôn tập', 'khung bai on tap', (a) => a.reviewLesson()],
  ['Hoạt động', 'hoat dong hoc', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'activity', title: 'Hoạt động.' }, content: [{ type: 'paragraph' }] })],
  ['Khung hoạt động', 'khung hoat dong muc tieu nhiem vu', (a) => a.insertBlock(activityFrame())],
  ['Thí nghiệm, thực hành', 'thi nghiem thuc hanh', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'experiment', title: 'Thí nghiệm.' }, content: [{ type: 'paragraph' }] })],
  ['Khung thực hành', 'khung thuc hanh phieu dung cu so lieu', (a) => a.insertBlock(practiceFrame())],
  ['Gợi ý', 'goi y ho tro', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'hint', title: 'Gợi ý.' }, content: [{ type: 'paragraph' }] })],
  ['Ghi chú giáo viên', 'ghi chu giao vien gv', (a) => a.insertBlock({ type: 'vpBox', attrs: { kind: 'teacher', title: 'Ghi chú cho giáo viên.', show: 'teacher' }, content: [{ type: 'paragraph' }] })],
  ['Tiêu chí đánh giá', 'tieu chi danh gia rubric', (a) => a.insertBlock(rubricTable())],
  ['Biểu tượng (icon)…', 'bieu tuong icon fontawesome hinh nho', (a) => a.insertIcon()],
  ['Lệnh Typst…', 'lenh typst khung luoi grid xoay rect hinh khoi chu dong cham', (a) => a.typstCatalog()],
  ['Tham chiếu chéo', 'tham chieu cheo xem hinh bang muc ref', (a) => a.openRef('xref')],
  ['Trích dẫn', 'trich dan cite tai lieu tham khao nguon', (a) => a.openRef('cite')],
  ['Tài liệu tham khảo', 'tai lieu tham khao danh muc bibliography', (a) => a.insertBlock({ type: 'bibliography' })],
  ['Mục lục', 'muc luc toc', (a) => a.insertBlock({ type: 'toc' })],
  ['Kho học liệu', 'kho hoc lieu ngan hang cau hoi', (a) => a.openBank()],
  ['Kiểm tra tài liệu', 'kiem tra tai lieu', (a) => a.checkDoc()],
  ['Nhóm câu dùng chung đoạn dẫn', 'nhom cau doan dan chung', (a) => a.makeGroup()],
  ['Ma trận đề', 'ma tran de', (a) => a.openMatrix()],
];
const bare = (s: string) => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/gi, 'd').toLowerCase();

export default function App() {
  const [boot, setBoot] = useState<{ version: string; typst: string | null; fonts: string[] } | null>(null);
  const [settings, setSettings] = useState<Settings>({ recent: [], libraryDir: '' });
  const [state, setState] = useState<GenState>(() => G.stateForPreset('toi-gian'));
  const [path, setPath] = useState<string | null>(null);
  const [dirty, setDirty] = useState(false);
  const [hasDoc, setHasDoc] = useState(false);
  const [back, setBack] = useState(true);
  const [tab, setTab] = useState('home');
  const [teacher, setTeacher] = useState(false);
  const [mode, setMode] = useState<'real' | 'split'>('real');
  const [previewOpen, setPreviewOpen] = useState(true);
  const [pageNow, setPageNow] = useState(1);
  const [navOpen, setNavOpen] = useState(true);
  const [previewWidth, setPreviewWidth] = useState(0.4);
  // null: tự co trang vừa khung soạn.
  const [manualZoom, setZoom] = useState<number | null>(null);
  const [areaWidth, setAreaWidth] = useState(0);
  const [pvZoom, setPvZoom] = useState(1);
  const [pdf, setPdf] = useState<Uint8Array | null>(null);
  const [pages, setPages] = useState(0);
  const [busy, setBusy] = useState(false);
  const [problems, setProblems] = useState<{ message: string; index: number | null }[]>([]);
  const [recovery, setRecovery] = useState<any[]>([]);
  const [dialog, setDialog] = useState<any>(null);
  const actionsRef = useRef<Actions | null>(null);
  const [draw, setDraw] = useState<{ initial: any; done: (f: any) => void } | null>(null);
  const drawDirty = useRef(false);
  const [find, setFind] = useState(false);
  const [math, setMath] = useState<{ pos: number; dom: HTMLElement } | null>(null);
  const [slash, setSlash] = useState<{ from: number; query: string; x: number; y: number; i: number } | null>(null);
  const [toast, setToast] = useState<{ text: string; file?: string; bad?: boolean } | null>(null);
  const [working, setWorking] = useState('');
  const [rev, setRev] = useState(0);
  const [nav, setNav] = useState<ReturnType<typeof outline>>({ items: [], questions: 0, words: 0 });
  // Dự án đang mở (thư mục nhiều tệp .typ), tệp .typ vừa nhập, thước kẻ.
  const [project, setProject] = useState<Project | null>(null);
  const [navTab, setNavTab] = useState<'outline' | 'project' | 'bank'>('outline');
  const [currentFile, setCurrentFile] = useState<string | null>(null);
  const [rulerOpen, setRulerOpen] = useState(true);
  const [propsOpen, setPropsOpen] = useState(true);

  const refs = useRef({ state, teacher, path, dirty, hasDoc, mode });
  refs.current = { state, teacher, path, dirty, hasDoc, mode };
  const loading = useRef(false);
  const seq = useRef(0);
  const running = useRef(false);
  const positions = useRef<[number, number, number][]>([]);
  const pv = useRef<PreviewHandle | null>(null);
  const layers = useRef<Layers | null>(null);
  const layerHost = useRef<HTMLDivElement>(null);
  const paper = useRef<HTMLDivElement>(null);
  const canvas = useRef<HTMLDivElement>(null);

  const say = useCallback((text: string, o: { file?: string; bad?: boolean } = {}) => { setToast({ text, ...o }); }, []);
  useEffect(() => { if (!toast) return; const t = setTimeout(() => setToast(null), toast.file || toast.bad ? 9000 : 3500); return () => clearTimeout(t); }, [toast]);

  const editor = useEditor({
    extensions, content: { type: 'doc', content: [{ type: 'paragraph' }] },
    editorProps: {
      attributes: { spellcheck: 'false', class: 'page-body' },
      handlePaste(view, e) {
        const files = [...(e.clipboardData?.files || [])].filter((f) => f.type.startsWith('image/'));
        if (!files.length || e.clipboardData?.getData('text/html')) return false;
        (async () => { for (const f of files) editorRef.current?.commands.insertContent({ type: 'figure', attrs: { kind: 'image', asset: await addImageFile(f) } }); })();
        return true;
      },
      handleDrop(view, e) {
        const files = [...((e as DragEvent).dataTransfer?.files || [])].filter((f) => f.type.startsWith('image/'));
        if (!files.length) return false;
        e.preventDefault();
        const pos = view.posAtCoords({ left: (e as DragEvent).clientX, top: (e as DragEvent).clientY })?.pos;
        (async () => { for (const f of files) editorRef.current?.commands.insertContentAt(pos ?? view.state.selection.from, { type: 'figure', attrs: { kind: 'image', asset: await addImageFile(f) } }); })();
        return true;
      },
      handleKeyDown: (view, e) => {
        if (slashKey.current(e)) return true;
        // Esc: đóng khối đang gõ, xem trang thật.
        if (e.key === 'Escape' && refs.current.mode === 'real' && realKey.getState(view.state)?.editing) { setReal(view, { editing: false }); return true; }
        return false;
      },
    },
    onUpdate({ editor }) { if (!loading.current) setDirty(true); setRev((r) => r + 1); trackSlash(editor as Editor); },
    onSelectionUpdate({ editor }) { trackSlash(editor as Editor); },
  });
  const editorRef = useRef<Editor | null>(null);
  editorRef.current = editor;

  // ---------- Menu "/" ----------
  const trackSlash = (ed: Editor) => {
    const { $from, empty } = ed.state.selection;
    const text = $from.parent.isTextblock ? $from.parent.textBetween(0, $from.parentOffset, undefined, '\ufffc') : '';
    const m = empty && $from.parent.type.name === 'paragraph' && $from.depth <= 2 ? /^\/([\p{L}\d ]{0,20})$/u.exec(text) : null;
    if (!m) { setSlash(null); return; }
    const c = ed.view.coordsAtPos($from.pos);
    setSlash((s) => ({ from: $from.start(), query: m[1], x: c.left, y: c.bottom + 6, i: s && s.query === m[1] ? s.i : 0 }));
  };
  const slashItems = useMemo(() => (slash ? SLASH.filter(([l, k]) => bare(l + ' ' + k).includes(bare(slash.query.trim()))) : []), [slash]);
  const runSlash = (i: number) => {
    const it = slashItems[i];
    if (!it || !slash || !editor) return;
    const { from } = slash;
    setSlash(null);
    editor.chain().focus().deleteRange({ from, to: editor.state.selection.from }).run();
    it[2](actions);
  };
  const slashKey = useRef<(e: KeyboardEvent) => boolean>(() => false);
  slashKey.current = (e) => {
    if (!slash || !slashItems.length) return false;
    if (e.key === 'ArrowDown' || e.key === 'ArrowUp') { setSlash({ ...slash, i: (slash.i + (e.key === 'ArrowDown' ? 1 : slashItems.length - 1)) % slashItems.length }); return true; }
    if (e.key === 'Enter') { runSlash(Math.min(slash.i, slashItems.length - 1)); return true; }
    if (e.key === 'Escape') { setSlash(null); return true; }
    return false;
  };

  // ---------- Đăng ký giao diện cho các khối ----------
  useEffect(() => {
    mathUi.open = (pos, dom) => setMath({ pos, dom });
    faUi.open = (pos, a) => setDialog({ type: 'icons', pos, attrs: a });
    blockUi.draw = (f, done) => setDraw({ initial: f || {}, done });
    blockUi.editFigure = (f, done, o) => setDialog({ type: 'figure', initial: f, done, forQuestion: o?.forQuestion });
  }, []);

  // ---------- Xem trước ----------
  const lastBlock = useRef(-1);
  // Gắn lớp trang thật vào vùng soạn.
  useEffect(() => {
    if (!editor || !layerHost.current || !canvas.current || !paper.current) return;
    const L = new Layers(layerHost.current, canvas.current, paper.current);
    layers.current = L;
    L.onPage = (p) => setPageNow(p);
    realHooks.onUpdate = (v) => L.sync(v);
    const ro = new ResizeObserver(() => L.sync(editor.view));
    ro.observe(editor.view.dom);
    return () => { ro.disconnect(); realHooks.onUpdate = null; L.destroy(); layers.current = null; };
  }, [editor]);
  useEffect(() => {
    if (!editor) return;
    setReal(editor.view, { enabled: mode === 'real' });
  }, [mode, editor]);
  // Bấm vào trang thật: mở đúng khối và đặt con trỏ tại chỗ bấm.
  // Menu chuột phải như Word: đặt con trỏ đúng chỗ bấm (giữ vùng chọn nếu bấm vào trong nó) rồi mở menu theo ngữ cảnh.
  const [ctxMenu, setCtxMenu] = useState<{ x: number; y: number; items: MenuItem[] } | null>(null);
  const openContextMenu = (e: React.MouseEvent) => {
    const ed = editorRef.current;
    if (!ed) return;
    e.preventDefault();
    const x = e.clientX, y = e.clientY, target = e.target as HTMLElement;
    const deps = {
      openProps: () => setPropsOpen(true),
      insertFigure: (k: 'draw' | 'image' | 'cetz') => actionsRef.current?.insertFigure(k),
      insertFootnote: () => actionsRef.current?.insertFootnote(),
      openRef: (k: 'xref' | 'cite' | 'caption') => actionsRef.current?.openRef(k),
      insertIcon: () => actionsRef.current?.insertIcon(),
      typstCatalog: () => actionsRef.current?.typstCatalog(),
      say: (t: string) => say(t),
    };
    const show = () => setCtxMenu({ x, y, items: buildMenu(ed, deps) });
    if (!target.closest('.ProseMirror')) {
      // Trang thật: bấm lên trang đã dựng thì mở khối đó như bấm chuột trái, rồi mới hiện menu.
      if (refs.current.mode === 'real' && target.closest('.paper')) {
        pageMouseDown({ button: 0, clientX: x, clientY: y, target, preventDefault() {}, stopPropagation() {} } as unknown as React.MouseEvent);
        setTimeout(show, 80);
      }
      return;
    }
    const view = ed.view;
    const sel = view.state.selection;
    let keep = false;
    if (sel instanceof CellSelection) {
      const cell = target.closest('td, th');
      sel.forEachCell((_n, pos) => { if (cell && view.nodeDOM(pos) === cell) keep = true; });
    } else if (sel instanceof NodeSelection) keep = !!(view.nodeDOM(sel.from) as HTMLElement | null)?.contains(target);
    else if (!sel.empty) { const hit = view.posAtCoords({ left: x, top: y }); keep = !!hit && hit.pos >= sel.from && hit.pos <= sel.to; }
    if (!keep) {
      const hit = view.posAtCoords({ left: x, top: y });
      if (hit) {
        const node = hit.inside >= 0 ? view.state.doc.nodeAt(hit.inside) : null;
        const tr = view.state.tr.setSelection(node && node.type.name === 'figure' ? NodeSelection.create(view.state.doc, hit.inside) : TextSelection.near(view.state.doc.resolve(hit.pos)));
        view.dispatch(tr);
      }
    }
    view.focus();
    show();
  };
  const pageMouseDown = (e: React.MouseEvent) => {
    const L = layers.current, ed = editorRef.current;
    if (!L || !ed || refs.current.mode !== 'real' || e.button !== 0) return;
    const view = ed.view, t = e.target as HTMLElement;
    if (!paper.current?.contains(t)) { e.preventDefault(); setReal(view, { editing: false }); return; }
    const h = L.hit(e.clientY);
    if (!h || (!h.live && pageZone(e.clientY))) { e.preventDefault(); e.stopPropagation(); setReal(view, { editing: false }); return; }
    if (hoverRing.current) hoverRing.current.style.display = 'none';
    if (!h || h.live) return;
    e.preventDefault(); e.stopPropagation();
    // focus() có thể phát một giao dịch làm đổi tài liệu: đọc trạng thái sau khi focus, không giữ vùng chọn của tài liệu cũ.
    view.focus();
    if (h.index >= view.state.doc.childCount) return;
    let pos = 0;
    view.state.doc.forEach((_, p, i) => { if (i === h.index) pos = p; });
    const node = view.state.doc.child(h.index);
    const sel = node.isAtom ? NodeSelection.create(view.state.doc, pos) : Selection.near(view.state.doc.resolve(pos + 1));
    view.dispatch(view.state.tr.setSelection(sel).setMeta(realKey, { editing: true }));
    if (node.isAtom) return;
    const inside = (x: number, y: number) => { const p = view.posAtCoords({ left: x, top: y }); return p && p.pos > pos && p.pos < pos + node.nodeSize ? p.pos : null; };
    const place = () => {
      const el = L.domAt(view, h.index);
      if (!el) return null;
      const r = el.getBoundingClientRect();
      const y = Math.max(r.top + 3, Math.min(r.bottom - 3, r.top + ((e.clientY - h.top) / Math.max(1, h.height)) * r.height));
      return inside(Math.max(r.left + 3, Math.min(r.right - 3, e.clientX)), y);
    };
    const at = place();
    if (at != null) view.dispatch(view.state.tr.setSelection(Selection.near(view.state.doc.resolve(at))));
    // Kéo ngay để bôi đen.
    const anchor = view.state.selection.from;
    const move = (m: MouseEvent) => {
      const p = view.posAtCoords({ left: m.clientX, top: m.clientY });
      if (!p || Math.hypot(m.clientX - e.clientX, m.clientY - e.clientY) < 5) return;
      view.dispatch(view.state.tr.setSelection(TextSelection.between(view.state.doc.resolve(anchor), view.state.doc.resolve(p.pos))));
    };
    const up = () => { removeEventListener('mousemove', move); removeEventListener('mouseup', up); };
    addEventListener('mousemove', move); addEventListener('mouseup', up);
  };
  const hoverRing = useRef<HTMLDivElement>(null);
  const pageMouseMove = (e: React.MouseEvent) => {
    const ring = hoverRing.current, L = layers.current;
    if (!ring || !L || refs.current.mode !== 'real') return;
    // Vòng sáng theo chuột chỉ khi bật "Hiện công cụ khi rê chuột" (thẻ Xem).
    if (!settingsRef.current.hoverTools) { ring.style.display = 'none'; return; }
    const h = paper.current?.contains(e.target as HTMLElement) ? L.hit(e.clientY) : null;
    if (!h || h.live || h.height < 6) { ring.style.display = 'none'; return; }
    const b = paper.current!.getBoundingClientRect();
    ring.style.display = 'block';
    ring.style.top = (h.top - b.top) / L.zoom + 'px';
    ring.style.height = h.height / L.zoom + 'px';
  };
  // Vùng đầu trang, chân trang của trang đang trỏ; banner chương tràn mép trên không tính là đầu trang.
  const pageZone = (y: number): 'header' | 'footer' | null => {
    const L = layers.current;
    const pg = [...(layerHost.current?.querySelectorAll<HTMLElement>('.rp-page') || [])].map((el) => el.getBoundingClientRect()).find((r) => y >= r.top && y <= r.bottom);
    if (!L || !pg) return null;
    const h = L.hit(y);
    if (h?.live || (h && h.top >= pg.top - 2 && y - pg.top < 60 * L.zoom)) return null;
    return y - pg.top < 60 * L.zoom ? 'header' : pg.bottom - y < 52 * L.zoom ? 'footer' : null;
  };
  const pageDoubleClick = (e: React.MouseEvent) => {
    if (refs.current.mode !== 'real' || !paper.current?.contains(e.target as HTMLElement)) return;
    const z = pageZone(e.clientY);
    if (z) setDialog({ type: 'options', section: z });
  };
  const follow = (afterCompile = false) => {
    const ed = editorRef.current;
    if (!ed || !ed.isFocused) return;
    const i = ed.state.selection.$from.index(0);
    if (!afterCompile && i === lastBlock.current) return;
    lastBlock.current = i;
    const hit = positions.current.find(([k]) => k === i);
    if (hit) setTimeout(() => pv.current?.scrollTo(hit[1], hit[2], afterCompile), afterCompile ? 250 : 0);
  };
  const docJSON = () => clone(editorRef.current!.getJSON()) as PMNode;
  const compile = useCallback(async () => {
    if (!editorRef.current || !refs.current.hasDoc) return;
    if (running.current) { seq.current++; return; }
    running.current = true;
    setBusy(true);
    let mine: number;
    do {
      mine = ++seq.current;
      const nodes: any[] = [];
      editorRef.current!.state.doc.forEach((n) => { nodes.push(n); });
      const json = docJSON(), used = assets.used(json);
      const inputs = { gv: String(refs.current.teacher) };
      const skip = new Map<number, string>();
      const found: { message: string; index: number | null }[] = [];
      for (let round = 0; round < 8; round++) {
        const { source, blockAtLine } = documentSource(refs.current.state, json, { markers: true, skip });
        const r = await window.vps.typst.preview({ source, assets: used, inputs });
        if (r.ok && r.pdf) {
          setPdf(r.pdf);
          if (r.marks) {
            positions.current = r.marks.blocks;
            const L = layers.current, view = editorRef.current!.view;
            if (L) {
              const d = await L.prepare(r.pdf, L.visiblePages());
              // Đang gõ tổ hợp phím (bộ gõ): chờ xong mới thay trang.
              while (view.composing) await new Promise((ok) => setTimeout(ok, 60));
              L.commit(view, d, nodes, r.marks, !!(refs.current.state.end.keys || refs.current.state.end.solutions));
              if (refs.current.mode === 'real') setPages(d.n);
            }
            if (refs.current.mode === 'split') follow(true);
          }
          break;
        }
        // Khối lỗi được thay bằng khung đỏ để phần còn lại vẫn xem được.
        let added = false;
        for (const d of r.diagnostics as Diagnostic[]) {
          if (d.level !== 'error') continue;
          const index = d.lines.map(blockAtLine).find((x) => x != null) ?? null;
          if (!found.some((x) => x.message === d.message && x.index === index)) found.push({ message: d.message + (d.hints[0] ? ' – ' + d.hints[0] : ''), index });
          if (index != null && !skip.has(index)) { skip.set(index, d.message); added = true; }
        }
        if (!added) break;
      }
      setProblems(found);
    } while (mine !== seq.current);
    running.current = false;
    setBusy(false);
  }, []);
  useEffect(() => {
    if (!hasDoc || !editor) return;
    const t = setTimeout(() => setNav(outline(editor)), 250);
    const t2 = mode === 'real' || previewOpen ? setTimeout(compile, mode === 'real' ? 300 : 450) : 0;
    return () => { clearTimeout(t); clearTimeout(t2); };
  }, [rev, state, teacher, hasDoc, previewOpen, mode]);

  const blockPos = (index: number): number | null => {
    let p: number | null = null;
    editorRef.current!.state.doc.forEach((n, pos, i) => { if (i === index) p = pos; });
    return p;
  };
  const goto = (pos: number, sel = true) => {
    const ed = editorRef.current!;
    const node = ed.state.doc.nodeAt(pos);
    if (!node) return;
    if (sel) {
      const s = node.isAtom ? NodeSelection.create(ed.state.doc, pos) : TextSelection.near(ed.state.doc.resolve(pos + 1));
      ed.view.focus();
      ed.view.dispatch(ed.state.tr.setSelection(s));
      lastBlock.current = -1;
      follow();
    }
    const dom = ed.view.nodeDOM(pos) as HTMLElement;
    dom?.scrollIntoView?.({ block: 'center', behavior: 'smooth' });
    dom?.classList?.add('flash');
    setTimeout(() => dom?.classList?.remove('flash'), 1200);
  };
  const pickInPreview = (page: number, y: number) => {
    let hit: number | null = null;
    for (const [i, pg, py] of positions.current) if (pg < page || (pg === page && py <= y + 4)) hit = i;
    if (hit == null) return;
    const p = blockPos(hit);
    if (p != null) goto(p);
  };
  // Con trỏ đổi khối thì khung xem trước cuộn theo.
  useEffect(() => {
    if (!canvas.current) return;
    const ro = new ResizeObserver(() => setAreaWidth(canvas.current?.clientWidth || 0));
    ro.observe(canvas.current);
    return () => ro.disconnect();
  }, [editor]);
  useEffect(() => {
    if (!editor) return;
    const f = () => follow();
    editor.on('selectionUpdate', f);
    return () => { editor.off('selectionUpdate', f); };
  }, [editor]);

  // ---------- Tệp ----------
  const load = useCallback((st: GenState, doc: PMNode, files: Record<string, string>, p: string | null, isDirty = false) => {
    setSnippetPrelude(st?.rawSnippet || ''); // trước khi dựng lại các hình trong khung soạn
    assets.pin(st?.rawPreamble || '');
    const ed = editorRef.current!;
    loading.current = true;
    assets.reset(files);
    positions.current = [];
    lastBlock.current = -1;
    setPdf(null); setProblems([]);
    layers.current?.reset();
    ed.commands.setContent(doc as any);
    // Lịch sử hoàn tác bắt đầu từ tài liệu vừa mở.
    const plugins = ed.state.plugins;
    ed.view.updateState(ed.state.reconfigure({ plugins: plugins.filter((x) => !/history/.test((x as any).key)) }));
    ed.view.updateState(ed.state.reconfigure({ plugins }));
    ed.view.dispatch(ed.state.tr.setSelection(Selection.atStart(ed.state.doc)));
    loading.current = false;
    const blank = ed.state.doc.childCount === 1 && !ed.state.doc.firstChild!.childCount;
    setReal(ed.view, { editing: blank, slices: new Map(), breaks: new Map(), prefix: 96, suffix: 0 });
    setState(mergeState(st)); setPath(p); setDirty(isDirty); setHasDoc(true); setBack(false); setTab('home');
    setRev((r) => r + 1);
    document.querySelector('.canvas')?.scrollTo(0, 0);
    if (blank) setTimeout(() => ed.commands.focus(), 80); // gõ được ngay
  }, []);
  const save = useCallback(async (as = false): Promise<boolean> => {
    let p = refs.current.path;
    if (!p || as) {
      p = await window.vps.saveDialog({ defaultPath: p || (refs.current.state.docTitle || 'Tài liệu mới').replace(/[\\/:*?"<>|]/g, '-') + '.vps', filters: FILTER });
      if (!p) return false;
    }
    const doc = docJSON();
    const file: DocFile = { app: 'vietphys-studio', version: 1, state: refs.current.state, doc, assets: assets.used(doc) };
    const r = await window.vps.writeFile(p, JSON.stringify(file));
    if (!r.ok) { say(r.error || 'Không lưu được', { bad: true }); return false; }
    setPath(p); setDirty(false);
    setSettings({ ...settingsRef.current, recent: await window.vps.addRecent(p) });
    window.vps.recovery.clear();
    say('Đã lưu ' + base(p));
    return true;
  }, []);
  const settingsRef = useRef(settings);
  settingsRef.current = settings;
  const guard = useCallback(async (): Promise<boolean> => {
    if (!refs.current.dirty || !refs.current.hasDoc) return true;
    const r = await window.vps.message({ type: 'question', title: 'Vietphys Studio', message: `Lưu thay đổi của “${base(refs.current.path)}”?`, buttons: ['Lưu', 'Không lưu', 'Hủy'], defaultId: 0, cancelId: 2 });
    if (r === 2) return false;
    if (r === 0) return save();
    window.vps.recovery.clear();
    return true;
  }, []);
  const open = useCallback(async (p?: string) => {
    const file = p || await window.vps.openDialog({ filters: [...FILTER, { name: 'Typst', extensions: ['typ'] }, { name: 'Word', extensions: ['docx'] }] });
    if (!file || !(await guard())) return;
    if (/\.typ$/i.test(file)) return openTyp(file);
    if (/\.docx$/i.test(file)) return openDocx(file);
    try {
      const d = JSON.parse(await window.vps.readFile(file)) as DocFile;
      if (d.app !== 'vietphys-studio' || !d.doc) throw new Error();
      load(d.state, d.doc, d.assets || {}, file);
      setCurrentFile(null);
      setSettings({ ...settingsRef.current, recent: await window.vps.addRecent(file) });
    } catch { say('Không mở được tệp ' + file, { bad: true }); }
  }, []);
  // Nhập một tệp .typ cùng mọi tệp con nó #include (đệ quy, chặn gộp lặp vòng).
  const importFile = async (file: string, seen: Set<string>, mode?: 'raw' | 'vietphys'): Promise<Awaited<ReturnType<typeof importTyp>>> => {
    const dir = file.replace(/[\\/][^\\/]*$/, '');
    const src = await window.vps.readFile(file);
    return importTyp(src, async (rel) => {
      try { return await assets.add(await window.vps.readFile(dir + '/' + rel, 'base64'), rel.split('.').pop()!); } catch { return null; }
    }, async (preamble, codes) => {
      setWorking('Đang dựng hình của ' + file.split(/[\\/]/).pop() + '…');
      const svgs = await window.vps.typst.fragments({ file, preamble, codes }).catch(() => codes.map(() => null));
      setWorking('');
      const out: (string | null)[] = [];
      for (const svg of svgs) {
        const m = svg && /width="([\d.]+)pt" height="([\d.]+)pt"/.exec(svg);
        // Trang trống (mã chỉ thiết lập, không vẽ gì) trả về chuỗi rỗng.
        out.push(!svg ? null : m && (Number(m[1]) < 6 || Number(m[2]) < 6) ? '' : await assets.add(toB64(svg), 'svg'));
      }
      return out;
    }, async (rel, childMode) => {
      const child = await window.vps.resolveTyp(file, rel);
      if (!child) return null;
      const key = child.toLowerCase();
      if (seen.has(key)) return { content: [], notes: ['Bỏ qua tệp gộp lặp vòng: ' + rel], questions: 0 };
      seen.add(key);
      setWorking('Đang nhập ' + rel + '…');
      const sub = await importFile(child, seen, childMode);
      setWorking('');
      return { content: sub.doc.content || [], notes: sub.notes, questions: sub.questions };
    }, mode, {
      read: async (rel) => { try { return await window.vps.readFile(dir + '/' + rel, 'base64'); } catch { return null; } },
      list: (rel) => window.vps.listDir(dir + '/' + rel),
    });
  };
  const openTyp = async (file: string, insert = false) => {
    const src = await window.vps.readFile(file);
    // Chèn vào tài liệu đang soạn thì không mang theo phần đầu của tệp: dùng cách nhập theo vietphys (hình riêng thành ảnh).
    const r = await importFile(file, new Set([file.toLowerCase()]), insert ? 'vietphys' : undefined);
    if (!insert) setCurrentFile(file);
    // Kiểm tra từng khối theo schema: khối không hợp lệ được giữ thành đoạn chữ, không làm hỏng cả tài liệu.
    const ed = editorRef.current!;
    const bad: string[] = [];
    const plainOf = (n: PMNode): string => (n.text || (n.attrs?.typst ?? '')) + (n.content || []).map(plainOf).join(' ');
    const content = (r.doc.content || []).map((n): PMNode => {
      try { ed.schema.nodeFromJSON(n).check(); return n; } catch (e) { bad.push((e as Error).message); return { type: 'paragraph', content: plainOf(n).trim() ? [{ type: 'text', text: plainOf(n).trim() }] : [] }; }
    });
    if (bad.length) r.notes.push(`${bad.length} khối được giữ dưới dạng chữ thường vì cấu trúc lạ`);
    if (insert) actions.insertBlock(content);
    else {
      const st = G.stateForPreset(/vp-workbook|sbt-/.test(src) ? 'sach-bai-tap' : 'toi-gian');
      // Tệp Typst độc lập: giữ phần khai báo của tệp (trang, phông, màu, hàm riêng) thay cho mẫu vietphys.
      if (r.raw) { for (const [k, v] of Object.entries(r.raw.files)) assets.put(k, v); st.rawPreamble = r.raw.preamble; st.rawSnippet = r.raw.snippet; st.docTitle = file.split(/[\\/]/).pop()!.replace(/\.typ$/i, ''); }
      if (r.page.header && !r.raw) { st.header.kind = 'simple'; Object.assign(st.header.vals.simple, r.page.header); }
      if (r.page.color && !r.raw) st.theme = { ...st.theme, mode: 'color', color: r.page.color };
      const files = { ...assets.all() };
      load(st, { type: 'doc', content: content.length ? content : [{ type: 'paragraph' }] }, files, null, true);
    }
    if (r.notes.length) setDialog({ type: 'notes', notes: r.notes, title: `Đã nhập ${r.questions} câu hỏi` });
    else say(`Đã nhập ${r.questions} câu hỏi`);
  };
  // Mở tệp Word giữ nguyên trình bày: khổ giấy, lề, phông, cỡ chữ, giãn dòng, số trang theo bản Word.
  const openDocxDocument = async (file: string, b64: string, insert: boolean) => {
    setWorking('Đang đọc tệp Word…');
    try {
      const r = await importDocxDocument(b64, (data, ext) => assets.add(data, ext), { convertMeta: (items) => window.vps.image.metafiles(items) });
      const ed = editorRef.current!;
      const bad: string[] = [];
      const content = r.nodes.map((n) => { try { ed.schema.nodeFromJSON(n).check(); return n; } catch (e) { bad.push((e as Error).message); const t = plainText(n).replace(/\s+/g, ' ').trim(); return { type: 'paragraph', ...(t ? { content: [{ type: 'text', text: t }] } : {}) }; } });
      if (insert) insertTop(content);
      else {
        const st = G.stateForPreset('toi-gian');
        const pg = r.page;
        st.page = { ...st.page, ...(pg.paper ? { paper: pg.paper } : {}), ...(pg.marginLeft ? { marginX: pg.marginLeft, marginLeft: pg.marginLeft, marginRight: pg.marginRight, marginTop: pg.marginTop, marginBottom: pg.marginBottom } : {}), font: pg.font, fontSize: pg.fontSize, leading: pg.leading };
        if (pg.pageNumbers) { st.footer.kind = 'simple'; st.footer.vals.simple = { ...st.footer.vals.simple, 'left-text': 'empty', 'center-text': 'page', 'right-text': 'empty', 'line-width': '0pt' }; }
        st.docTitle = file.split(/[\\/]/).pop()!.replace(/\.docx$/i, '');
        load(st, { type: 'doc', content: content.length ? content : [{ type: 'paragraph' }] }, { ...assets.all() }, null, true);
        setCurrentFile(null);
      }
      const notes = [...r.notes, ...(bad.length ? [`${bad.length} khối có cấu trúc lạ được giữ thành chữ thường: ${bad[0]}`] : [])];
      if (notes.length) setDialog({ type: 'notes', title: `Đã mở ${file.split(/[\\/]/).pop()} (giữ nguyên trình bày)`, notes });
      else say('Đã mở tệp Word');
    } catch (e) { say('Không đọc được tệp Word: ' + (e as Error).message, { bad: true }); }
    setWorking('');
  };
  // Nhập tệp Word: mở thành tài liệu mới hoặc chèn vào chỗ con trỏ.
  const openDocx = async (file: string, insert = false) => {
    const b64 = await window.vps.readFile(file, 'base64').catch(() => '');
    if (!b64) { say('Không đọc được tệp ' + file, { bad: true }); return; }
    // Đề thi: hỏi có tách câu hỏi không; văn bản thường (biểu mẫu, đề cương…) giữ nguyên trình bày.
    let exam = false;
    try {
      if (looksLikeExam(await docxText(b64))) {
        const r = await window.vps.message({
          type: 'question', title: 'Mở tệp Word', message: 'Tệp này giống một đề thi. Mở theo cách nào?',
          detail: 'Tách câu hỏi: mỗi câu thành khối câu hỏi (trộn đề, bảng đáp án, kho học liệu); trình bày của Word có thể thay đổi.\n\nGiữ nguyên trình bày: giống bản Word (bảng, căn lề, phông, tab…); câu hỏi là đoạn văn thường.',
          buttons: ['Tách câu hỏi', 'Giữ nguyên trình bày', 'Hủy'], defaultId: 0, cancelId: 2,
        });
        if (r === 2) return;
        exam = r === 0;
      }
    } catch { /* không đọc được chữ: mở kiểu giữ nguyên */ }
    if (!exam) return openDocxDocument(file, b64, insert);
    setWorking('Đang đọc tệp Word…');
    try {
      const r = await importDocx(b64, (b64, ext) => assets.add(b64, ext));
      const ed = editorRef.current!;
      const bad: string[] = [];
      const content = r.nodes.map((n) => { try { ed.schema.nodeFromJSON(n).check(); return n; } catch (e) { bad.push((e as Error).message); const t = plainText(n).replace(/\s+/g, ' ').trim(); return { type: 'paragraph', ...(t ? { content: [{ type: 'text', text: t }] } : {}) }; } });
      if (insert) insertTop(content);
      else { load(G.stateForPreset('toi-gian'), { type: 'doc', content: content.length ? content : [{ type: 'paragraph' }] }, { ...assets.all() }, null, true); setCurrentFile(null); }
      setDialog({ type: 'notes', title: `Đã nhập ${r.count} câu hỏi từ ${file.split(/[\\/]/).pop()}`, notes: [...r.notes, ...(bad.length ? [`${bad.length} khối có cấu trúc lạ được giữ thành chữ thường`] : [])] });
    } catch (e) { say('Không đọc được tệp Word: ' + (e as Error).message, { bad: true }); }
    setWorking('');
  };
  const newDoc = async (id: string) => {
    if (!(await guard())) return;
    const d = fromPreset(id);
    if (settingsRef.current.author && !d.state.docAuthor) d.state.docAuthor = settingsRef.current.author;
    load(d.state, d.doc, {}, null);
    setCurrentFile(null);
  };

  // ---------- Dự án ----------
  const openProject = async (dir?: string, quiet = false): Promise<boolean> => {
    const d = dir || await window.vps.openDialog({ dir: true });
    if (!d) return false;
    const p = await window.vps.project.scan(d);
    if (!p) { if (!quiet) say('Không mở được thư mục ' + d, { bad: true }); return false; }
    setProject(p);
    setNavTab('project'); setNavOpen(true);
    setSettings({ ...settingsRef.current, project: d, projects: [d, ...(settingsRef.current.projects || []).filter((x) => x !== d)].slice(0, 10) });
    window.vps.setSettings({ project: d });
    if (!quiet) say(`Dự án ${p.name}: ${p.files.length} tệp .typ, ${p.files.filter((f) => f.main).length} tài liệu chính`);
    return true;
  };
  const refreshProject = async () => { if (project) { const p = await window.vps.project.scan(project.dir); if (p) setProject(p); } };
  const closeProject = () => { setProject(null); setNavTab('outline'); window.vps.setSettings({ project: '' }); };
  const openProjectFile = async (f: ProjectFile) => {
    if (!(await guard())) return;
    if (!f.main && f.includedBy.length) {
      // Tệp con mở riêng sẽ thiếu khuôn trang của tài liệu chính: hỏi trước.
      const r = await window.vps.message({ type: 'question', title: 'Mở tệp con', message: `“${f.rel}” được gộp vào ${f.includedBy.join(', ')}.`, detail: 'Mở tài liệu chính để thấy đầy đủ, hay chỉ mở riêng tệp này?', buttons: ['Mở tài liệu chính', 'Chỉ tệp này', 'Hủy'], defaultId: 0, cancelId: 2 });
      if (r === 2) return;
      if (r === 0) { const top = project?.files.find((x) => x.rel === f.includedBy[0]); if (top) { await openTyp(top.file); return; } }
    }
    await openTyp(f.file);
  };

  // ---------- Kho học liệu ----------
  const BANKABLE = new Set(['vpQuestion', 'vpExample', 'vpBox', 'vpGroup']);
  const openBank = () => { setNavOpen(true); setNavTab('bank'); };
  // Lưu (hoặc cập nhật) khối tại vị trí pos vào kho.
  const saveToBank = (pos: number) => {
    const ed = editorRef.current!;
    const n = ed.state.doc.nodeAt(pos);
    if (!n || !BANKABLE.has(n.type.name)) { say('Đặt con trỏ vào một câu hỏi, ví dụ hoặc khối để lưu vào kho'); return; }
    const node = n.toJSON() as PMNode;
    setDialog({ type: 'bank-save', pos, block: { node, clean: detach(node), assets: assets.used(node) }, item: bank.get(n.attrs.bankId) || null });
  };
  const insertFromBank = (items: import('./types.ts').BankItem[]) => {
    if (!items.length) return;
    for (const it of items) assets.merge(it.assets || {});
    insertTop(items.map((it) => ({ ...it.node, attrs: { ...(it.node.attrs || {}), bankId: it.id, bankRev: it.rev, ...(it.kind === 'vpQuestion' ? { topic: it.node.attrs?.topic || it.meta.topic || null, level: it.node.attrs?.level || it.meta.level || null } : {}) } })));
    bank.used(items.map((it) => it.id), refs.current.path);
    say(`Đã chèn ${items.length} mục từ kho`);
  };
  // Thay khối trong tài liệu bằng bản mới nhất trong kho (chỉ khi giáo viên đồng ý).
  const pullFromBank = async (pos: number) => {
    const ed = editorRef.current!;
    const n = ed.state.doc.nodeAt(pos);
    const it = n && bank.get(n.attrs.bankId);
    if (!n || !it) return;
    const r = await window.vps.message({ type: 'question', title: 'Kho học liệu', message: `Thay khối này bằng phiên bản ${it.rev} trong kho?`, detail: 'Nội dung đang sửa trong tài liệu sẽ được thay. Có thể hoàn tác bằng Ctrl+Z.', buttons: ['Thay bằng bản trong kho', 'Giữ bản trong tài liệu'], defaultId: 0, cancelId: 1 });
    if (r !== 0) return;
    assets.merge(it.assets || {});
    const fresh = ed.schema.nodeFromJSON({ ...it.node, attrs: { ...(it.node.attrs || {}), bankId: it.id, bankRev: it.rev } });
    ed.view.dispatch(ed.state.tr.replaceWith(pos, pos + n.nodeSize, fresh));
    say('Đã lấy bản mới từ kho');
  };
  useEffect(() => { bankUi.save = saveToBank; bankUi.pull = pullFromBank; blockUi.groupAdd = (pos) => groupAddQuestion(editorRef.current!.view, pos); blockUi.ungroup = (pos) => ungroup(editorRef.current!.view, pos); });
  const usedIds = useMemo(() => {
    const out = new Set<string>();
    editor?.state.doc.forEach((n) => { if (n.attrs.bankId) out.add(n.attrs.bankId); });
    return out;
  }, [rev, editor]);
  const runCheck = () => setDialog({ type: 'check', result: checkDoc(docJSON(), refs.current.state, bank.all(), problems) });

  // ---------- Xuất ----------
  const fail = (ds: Diagnostic[], blockAtLine?: (l: number) => number | null) => {
    const errs = ds.filter((d) => d.level === 'error');
    const index = blockAtLine ? errs.flatMap((d) => d.lines.map(blockAtLine)).find((x) => x != null) : null;
    if (index != null) { const p = blockPos(index); if (p != null) goto(p); }
    say('Chưa xuất được: ' + (errs[0]?.message || 'lỗi không rõ'), { bad: true });
  };
  const outName = (suffix: string, ext: string) => (refs.current.path ? refs.current.path.replace(/\.vps$/i, '') : (refs.current.state.docTitle || 'Tài liệu').replace(/[\\/:*?"<>|]/g, '-')) + suffix + '.' + ext;
  const exportPdf = async (who: boolean | 'both') => {
    const out = await window.vps.saveDialog({ defaultPath: outName(who === true ? ' - giáo viên' : '', 'pdf'), filters: [{ name: 'PDF', extensions: ['pdf'] }] });
    if (!out) return;
    setWorking('Đang xuất PDF…');
    const json = docJSON(), used = assets.used(json);
    const { source, blockAtLine } = documentSource(refs.current.state, json);
    const jobs: [boolean, string][] = who === 'both' ? [[false, out.replace(/\.pdf$/i, ' - học sinh.pdf')], [true, out.replace(/\.pdf$/i, ' - giáo viên.pdf')]] : [[who, out]];
    for (const [gv, file] of jobs) {
      const r = await window.vps.typst.exportPdf({ source, assets: used, inputs: { gv: String(gv) }, out: file });
      if (!r.ok) { setWorking(''); return fail(r.diagnostics, blockAtLine); }
    }
    setWorking('');
    say(jobs.length > 1 ? 'Đã xuất hai bản PDF' : 'Đã xuất PDF', { file: jobs[0][1] });
  };
  const exportWord = async (gv: boolean) => {
    const out = await window.vps.saveDialog({ defaultPath: outName(gv ? ' - giáo viên' : '', 'docx'), filters: [{ name: 'Word', extensions: ['docx'] }] });
    if (!out) return;
    setWorking('Đang xuất Word…');
    try {
      const r = await window.vps.writeFile(out, await exportDocx(refs.current.state, docJSON(), assets.all(), gv), 'base64');
      if (r.ok) say('Đã xuất Word', { file: out }); else say(r.error || 'Không ghi được', { bad: true });
    } catch (e) { say('Chưa xuất được Word: ' + (e as Error).message, { bad: true }); }
    setWorking('');
  };
  const exportTyp = async () => {
    const out = await window.vps.saveDialog({ defaultPath: outName('', 'typ'), filters: [{ name: 'Typst', extensions: ['typ'] }] });
    if (!out) return;
    const json = docJSON();
    await window.vps.typst.exportProject({ source: documentSource(refs.current.state, json).source.replace('//@body\n', ''), assets: assets.used(json), out });
    say('Đã lưu mã Typst', { file: out });
  };
  const runShuffle = async (codes: string[], o: any, word: boolean) => {
    const dir = await window.vps.openDialog({ dir: true });
    if (!dir) return;
    const json = docJSON(), used = assets.used(json), keys: { code: string; keys: { label: string; type: string; ans: string; orig: string }[] }[] = [];
    const name = base(refs.current.path).replace(/[\\/:*?"<>|]/g, '-');
    for (const code of codes) {
      const mixed = shuffleDoc(json, code, o);
      keys.push({ code, keys: mixed.keys });
      const st = clone(refs.current.state);
      // Mã đề trong đầu trang và chân trang
      if (st.header.vals.modern) st.header.vals.modern.examCode = 'MÃ ĐỀ ' + code;
      for (const part of [st.header.vals.simple, st.footer.vals.simple]) for (const k of Object.keys(part || {})) if (/__text$/.test(k) && /mã đề/i.test(part[k])) part[k] = part[k].replace(/mã đề\s*\w*/i, 'Mã đề ' + code);
      const { source, blockAtLine } = documentSource(st, mixed.doc);
      const r = await window.vps.typst.exportPdf({ source, assets: used, inputs: { gv: 'false' }, out: `${dir}/${name} - mã ${code}.pdf` });
      if (!r.ok) return fail(r.diagnostics, undefined);
      void blockAtLine;
      if (word) await window.vps.writeFile(`${dir}/${name} - mã ${code}.docx`, await exportDocx(st, mixed.doc, used, false), 'base64');
    }
    const n = Math.max(...keys.map((k) => k.keys.length));
    const csv = '\ufeff' + [(keys.some((k) => k.keys.some((x) => x.label.includes('.'))) ? 'Phần.Câu;' : 'Câu;') + codes.join(';'), ...Array.from({ length: n }, (_, i) => `${keys.find((k) => k.keys[i])?.keys[i].label};` + keys.map((k) => k.keys[i]?.ans || '').join(';'))].join('\r\n');
    await window.vps.writeFile(`${dir}/${name} - đáp án.csv`, csv);
    // Cách trộn: câu nào trong từng mã đề ứng với câu nào của đề gốc (để đối chiếu, chấm và tái tạo).
    const map = '﻿' + ['Mã đề;Câu trong đề;Câu gốc;Đáp án', ...keys.flatMap((k) => k.keys.map((x) => `${k.code};${x.label};${x.orig};${x.ans}`))].join('\r\n');
    await window.vps.writeFile(`${dir}/${name} - cách trộn.csv`, map);
    say(`Đã xuất ${codes.length} mã đề`, { file: `${dir}/${name} - đáp án.csv` });
  };

  // ---------- Thao tác ----------
  // Chèn khối ở cấp tài liệu, ngay sau khối chứa con trỏ (hoặc thay đoạn trống).
  const insertTop = (json: any | any[]) => {
    const ed = editorRef.current!;
    const list = Array.isArray(json) ? json : [json];
    const { $from } = ed.state.selection;
    const depth0 = $from.depth === 0;
    const top = depth0 ? null : $from.node(1);
    const emptyPara = top && top.type.name === 'paragraph' && !top.childCount;
    const from = depth0 ? ed.state.selection.to : emptyPara ? $from.before(1) : $from.after(1);
    const to = emptyPara ? $from.after(1) : from;
    const nodes = list.map((j) => ed.schema.nodeFromJSON(j));
    let tr = ed.state.tr.replaceWith(from, to, nodes);
    const end = from + nodes.reduce((s, n) => s + n.nodeSize, 0);
    if (end >= tr.doc.content.size) tr = tr.insert(end, ed.schema.nodes.paragraph.create());
    const first = nodes[0];
    tr = tr.setSelection(first.isAtom ? TextSelection.near(tr.doc.resolve(end)) : TextSelection.near(tr.doc.resolve(from + 1)));
    ed.view.dispatch(tr);
    ed.view.focus();
    setTimeout(() => (ed.view.nodeDOM(from) as HTMLElement)?.scrollIntoView?.({ block: 'nearest', behavior: 'smooth' }), 30);
    // Ô nhập đầu tiên của banner chương/bài
    if (/^vp(Chapter|Lesson)$/.test(first.type.name)) setTimeout(() => (ed.view.nodeDOM(from) as HTMLElement)?.querySelector<HTMLInputElement>('input.title')?.focus(), 60);
  };
  const actions: Actions = {
    insertBlock: insertTop,
    insertQuestion: (t) => insertTop(questionJSON(t)),
    insertFigure: async (kind) => {
      const put = (f: any) => {
        const ed = editorRef.current!;
        // Trong hộp, đề bài, ô bảng… chèn tại con trỏ; ngoài ra chèn ở cấp tài liệu.
        if (ed.state.selection.$from.depth > 1) ed.chain().focus().insertContent({ type: 'figure', attrs: f }).run(); else insertTop({ type: 'figure', attrs: f });
      };
      if (kind === 'image') { for (const a of await pickImages(true)) put({ kind: 'image', asset: a }); return; }
      if (kind === 'draw') { blockUi.draw?.({}, put); return; }
      setDialog({ type: 'figure', initial: { kind, code: '' }, done: put });
    },
    importText: () => setDialog({ type: 'import' }),
    importTyp: async () => { const f = await window.vps.openDialog({ filters: [{ name: 'Typst', extensions: ['typ'] }] }); if (f) openTyp(f, true); },
    importDocx: async () => { const f = await window.vps.openDialog({ filters: [{ name: 'Word', extensions: ['docx'] }] }); if (f) openDocx(f, true); },
    shuffle: () => setDialog({ type: 'shuffle' }),
    showCode: () => setDialog({ type: 'code', source: documentSource(refs.current.state, docJSON()).source.replace('//@body\n', '') }),
    find: () => setFind(true),
    openOptions: (section) => setDialog({ type: 'options', section }),
    exportPdf, exportWord, exportTyp,
    setTeacher, setMode: (m) => { setMode(m); setZoom(null); window.vps.setSettings({ viewMode: m }); }, togglePreview: () => setPreviewOpen((v) => !v), toggleNav: () => setNavOpen((v) => !v),
    zoom: (d) => setZoom(d ? Math.min(2, Math.max(0.4, Math.round((zoom + d) * 20) / 20)) : null),
    exam2025: () => insertTop(exam2025()),
    reviewLesson: () => { let n = 0; editorRef.current!.state.doc.forEach((x) => { if (x.type.name === 'vpLesson') n = Math.max(n, Number(x.attrs.num) || n + 1); }); insertTop(reviewLesson(n + 1, 'Tên bài', refs.current.state.engine === 'workbook' ? 'workbook' : 'less_modern')); },
    openFile: () => open(),
    openProject: () => { openProject(); },
    // ---- Kiểu Word ----
    insertFootnote: () => {
      const ed = editorRef.current!, at = ed.state.selection.to;
      ed.chain().focus().insertContentAt(at, { type: 'footnote', attrs: { text: '' } }).setNodeSelection(at).run();
      setPropsOpen(true);
      say('Gõ nội dung chú thích ở bảng Thuộc tính bên phải');
    },
    toggleDropcap: () => { const ed = editorRef.current!; const cur = ed.getAttributes('paragraph').dropcap; ed.chain().focus().updateAttributes('paragraph', { dropcap: cur ? null : 2 }).run(); },
    wrapSection: (type) => { const ed = editorRef.current!; if (!ed.chain().focus().wrapIn(type, type === 'vpColumns' ? { count: 2 } : {}).run()) say('Chọn một hoặc nhiều đoạn văn, bảng, câu hỏi ở ngoài khung khác rồi thử lại', { bad: true }); },
    insertSnippet: (id) => {
      const code: Record<string, string> = {
        'quoc-hieu': '#vp-doc-header([TÊN CƠ QUAN CẤP TRÊN \\ *TÊN ĐƠN VỊ*])',
        'chu-ky': '#vp-signature(place: [TP. Hồ Chí Minh], role: [Người thực hiện], name: [Họ và tên])',
        'khung-muc': '#vp-title-box("1", [Tên mục], subtitle: [Mô tả ngắn của mục])',
        'so-do': '#vp-flow-box[Bước 1: Đặt vấn đề]\n#vp-arrow(label: [mô hình hóa])\n#vp-flow-box[Bước 2: Giải quyết]\n#vp-arrow()\n#vp-flow-box(dashed: true)[Bước 3: Đánh giá]',
      };
      insertTop({ type: 'figure', attrs: { kind: 'typst', code: code[id] || '' } });
      say('Bấm đúp vào khối để sửa chữ trong mã');
    },
    openBank,
    saveToBank: () => { const ed = editorRef.current!; const { $from } = ed.state.selection; if ($from.depth < 1 && ed.state.selection instanceof NodeSelection) saveToBank(ed.state.selection.from); else if ($from.depth >= 1) saveToBank($from.before(1)); },
    checkDoc: runCheck,
    makeGroup: () => { makeGroup(editorRef.current!.view); editorRef.current!.view.focus(); },
    openMatrix: () => setDialog({ type: 'matrix' }),
    toggleProps: () => setPropsOpen((v) => { window.vps.setSettings({ propsOpen: !v }); return !v; }),
    activityFrame: () => insertTop(activityFrame()),
    practiceFrame: () => insertTop(practiceFrame()),
    rubric: () => insertTop(rubricTable()),
    toggleRuler: () => setRulerOpen((v) => { window.vps.setSettings({ rulerOpen: !v }); return !v; }),
    reloadLibrary: async () => { const r = await applySettings({ libraryDir: settingsRef.current.libraryDir }); say(r.ok ? 'Đã nạp lại thư viện và mẫu' : r.error || 'Lỗi', { bad: !r.ok }); },
    showKeys: () => setDialog({ type: 'keys' }),
    toggleHoverTools: () => applySettings({ hoverTools: !settingsRef.current.hoverTools }),
    openRef: (kind) => {
      if (kind === 'caption' && !captionTarget(editorRef.current!)) { say('Chọn một hình, bảng hoặc công thức riêng dòng rồi bấm lại', { bad: true }); return; }
      setDialog({ type: 'ref-' + kind });
    },
    typstCatalog: () => setDialog({ type: 'typst-catalog' }),
    insertIcon: () => setDialog({ type: 'icons', pos: null }),
    // Bật/tắt khối Bảng đáp án / Hướng dẫn giải ở cuối tài liệu (lời giải đứng trước bảng đáp án).
    toggleEnd: (kind) => {
      const ed = editorRef.current!, type = kind === 'keys' ? 'vpKeys' : 'vpSolutions';
      const found: number[] = [];
      ed.state.doc.forEach((n, pos) => { if (n.type.name === type) found.push(pos); });
      if (found.length) {
        let tr = ed.state.tr;
        for (const p of found.reverse()) tr = tr.delete(p, p + tr.doc.nodeAt(p)!.nodeSize);
        ed.view.dispatch(tr);
        return;
      }
      let at = 0;
      ed.state.doc.forEach((n, pos) => { if (!(n.type.name === 'paragraph' && !n.content.size)) at = pos + n.nodeSize; });
      if (kind === 'keys') ed.state.doc.forEach((n, pos) => { if (n.type.name === 'vpSolutions') at = Math.max(at, pos + n.nodeSize); });
      if (kind === 'solutions') ed.state.doc.forEach((n, pos) => { if (n.type.name === 'vpKeys' && pos < at) at = pos; });
      ed.view.dispatch(ed.state.tr.insert(at, ed.schema.nodes[type].create()));
      setTimeout(() => (ed.view.nodeDOM(at) as HTMLElement)?.scrollIntoView?.({ block: 'center', behavior: 'smooth' }), 40);
    },
  };
  actionsRef.current = actions;
  const applySettings = async (p: Partial<Settings>): Promise<{ ok: boolean; error?: string }> => {
    setSettings({ ...settingsRef.current, ...p });
    let r = await window.vps.setSettings(p);
    if ('libraryDir' in p) {
      const g = await loadGenerator(r.ok ? p.libraryDir || '' : '');
      if (r.ok && !g.ok) r = g;
      clearSnippets();
      setState((s: GenState) => mergeState(s)); // mẫu mới cần tham số mặc định
      setRev((x) => x + 1);
    }
    return r;
  };
  // Hình mã Typst của tài liệu nhập từ .typ độc lập cần phần khai báo của tệp gốc để xem trước.
  setSnippetPrelude(state?.rawSnippet || '');
  // Phần do tùy chọn sinh ngầm (mục lục sách đầu tài liệu, lời giải và bảng đáp án cuối) thành khối thật trong bài,
  // như Word: thấy, chọn, kéo, xóa được ngay trong khung soạn; kết quả in giữ nguyên.
  useEffect(() => {
    const ed = editorRef.current;
    const e = state?.end || {}, s0 = state?.start || {};
    if (!ed || !hasDoc || (!s0.outline && !e.solutions && !e.keys)) return;
    const scope = e.scope && e.scope !== 'all' ? e.scope : 'all';
    const tail = [
      ...(e.solutions ? [ed.schema.nodes.vpSolutions.create({ scope })] : []),
      ...(e.keys ? [ed.schema.nodes.vpKeys.create({ scope, mcqColumns: String(e.mcqColumns || '5'), shortColumns: String(e.shortColumns || '4') })] : []),
    ];
    let tr = ed.state.tr;
    // Đặt ngay sau nội dung cuối (trước các đoạn trống ở cuối bài, vốn không in) để bản in giữ nguyên.
    let at = 0;
    ed.state.doc.forEach((n, pos) => { if (!(n.type.name === 'paragraph' && !n.content.size)) at = pos + n.nodeSize; });
    if (tail.length) tr = tr.insert(at, tail);
    if (s0.outline) tr = tr.insert(0, ed.schema.nodes.toc.create({ title: 'Mục lục', book: true, subtitle: s0.outlineSubtitle || '' }));
    tr.setMeta('addToHistory', false);
    const was = loading.current;
    loading.current = true; ed.view.dispatch(tr); loading.current = was;
    setState((cur: GenState) => { const n = clone(cur); n.start.outline = false; n.end.solutions = false; n.end.keys = false; return n; });
  }, [state?.start?.outline, state?.end?.solutions, state?.end?.keys, hasDoc]);
  const patch = useCallback((fn: (s: GenState) => void) => { setState((s: GenState) => { const n = clone(s); fn(n); return n; }); setDirty(true); }, []);

  // ---------- Khởi động, phím tắt, đóng app ----------
  useEffect(() => {
    (async () => {
      const i = await window.vps.init();
      if (i.settings.libraryDir) { const g = await loadGenerator(i.settings.libraryDir); if (!g.ok) say(g.error!, { bad: true }); }
      setSettings(i.settings); setBoot(i);
      if (i.settings.previewWidth) setPreviewWidth(i.settings.previewWidth);
      if (i.settings.viewMode) setMode(i.settings.viewMode);
      if (i.settings.rulerOpen === false) setRulerOpen(false);
      if (i.settings.propsOpen === false) setPropsOpen(false);
      if (i.settings.project) openProject(i.settings.project, true);
      setRecovery((await window.vps.recovery.list()).filter((r) => r.doc));
      if (i.openPath) open(i.openPath);
    })();
    window.vps.onCloseRequest(async () => {
      if (drawDirty.current && await window.vps.message({ type: 'question', title: 'Bảng vẽ', message: 'Hình đang vẽ chưa đưa vào tài liệu. Vẫn đóng?', buttons: ['Tiếp tục vẽ', 'Đóng'], defaultId: 0, cancelId: 0 }) !== 1) return;
      if (await guard()) { await window.vps.recovery.clear(); window.vps.close(); } });
  }, []);
  useEffect(() => {
    const k = (e: KeyboardEvent) => {
      const busy = !!document.querySelector('.draw-screen, .modal');
      if (e.key === 'F1' && !e.ctrlKey && !e.altKey) { e.preventDefault(); if (!busy) setDialog({ type: 'keys' }); return; }
      if (e.key === 'F12' && !e.ctrlKey && !e.altKey) { e.preventDefault(); if (refs.current.hasDoc && !busy) save(true); return; }
      if (!(e.ctrlKey || e.metaKey)) return;
      // Ctrl+Alt: vẽ hình mới, chú thích chân trang (như Word Ctrl+Alt+F)
      if (e.altKey && !e.shiftKey && refs.current.hasDoc && !busy) {
        const alt: Record<string, () => void> = { KeyG: () => actionsRef.current?.insertFigure('draw'), KeyF: () => actionsRef.current?.insertFootnote() };
        if (alt[e.code]) { e.preventDefault(); alt[e.code](); return; }
      }
      const key = e.key.toLowerCase();
      const hit: Record<string, () => void> = { s: () => save(e.shiftKey), o: () => open(), n: () => newDoc('toi-gian'), f: () => refs.current.hasDoc && setFind(true), h: () => refs.current.hasDoc && setFind(true), p: () => refs.current.hasDoc && exportPdf(refs.current.teacher) };
      if (hit[key] && !e.altKey && !(key !== 's' && e.shiftKey)) { e.preventDefault(); hit[key](); }
    };
    window.addEventListener('keydown', k);
    return () => window.removeEventListener('keydown', k);
  }, []);
  useEffect(() => {
    const t = setInterval(() => {
      if (!refs.current.dirty || !refs.current.hasDoc) return;
      const doc = docJSON();
      window.vps.recovery.save({ time: Date.now(), path: refs.current.path, state: refs.current.state, doc, assets: assets.used(doc) });
    }, 15000);
    return () => clearInterval(t);
  }, []);
  useEffect(() => { document.title = (dirty ? '● ' : '') + base(path) + ' – Vietphys Studio'; }, [path, dirty]);

  const splitter = (e: React.MouseEvent) => {
    e.preventDefault();
    const move = (m: MouseEvent) => setPreviewWidth(Math.min(0.7, Math.max(0.2, 1 - m.clientX / innerWidth)));
    const up = () => { removeEventListener('mousemove', move); removeEventListener('mouseup', up); document.body.classList.remove('dragging'); setPreviewWidth((w) => { window.vps.setSettings({ previewWidth: w }); return w; }); };
    document.body.classList.add('dragging');
    addEventListener('mousemove', move); addEventListener('mouseup', up);
  };
  const zoom = manualZoom ?? (areaWidth ? Math.max(0.5, Math.min(1.3, (areaWidth - 40) / ((PAPER_CM[state.page.paper] || 21) * 37.8))) : 1);
  useEffect(() => { layers.current?.setZoom(zoom); if (editor) requestAnimationFrame(() => layers.current?.sync(editor.view)); }, [zoom, back, hasDoc, mode, navOpen]);
  // Ctrl+] / Ctrl+[ cần cỡ chữ gốc của tài liệu khi đoạn chưa đặt cỡ riêng.
  useEffect(() => { const k = (editor?.storage as any)?.wordKeys; if (k) k.baseSize = parseFloat(state.page.fontSize) || 12; }, [editor, state.page.fontSize]);
  // Đầu/chân trang hiện mờ trong khung soạn (Song song), cắt từ bản PDF vừa dựng.
  const bandTop = toCm(state?.page?.marginTop, 2.5), bandBottom = toCm(state?.page?.marginBottom, 2.5);
  const bands = usePageBands(pdf, bandTop, bandBottom, mode === 'split' && hasDoc);
  if (!editor) return null;
  const theme = themeHex(state);
  const pageCm = PAPER_CM[state.page.paper] || 21;
  const fontCss = /^\s*\(/.test(state.page.font) ? (state.page.font.match(/"[^"]+"/g) || []).join(', ') : `"${state.page.font}"`;
  const lead = /em$/.test(state.page.leading) ? 0.72 + parseFloat(state.page.leading) : 1.5;
  const marginL = toCm(state.page.marginLeft || state.page.marginX, 2) + 'cm', marginR = toCm(state.page.marginRight || state.page.marginX, 2) + 'cm';
  const paperVars = { '--theme': theme, '--page-w': pageCm + 'cm', '--margin-x': marginL, '--margin-l': marginL, '--margin-r': marginR, '--doc-font': fontCss + ', "Times New Roman"', '--doc-size': /^[\d.]+pt$/.test(state.page.fontSize) ? state.page.fontSize : '12pt', '--doc-indent': state.heading.kind === 'wbdefault' ? '0' : state.heading.vals[state.heading.kind]?.['paragraph-indent'] || '1.5em', '--doc-lead': Math.max(1.25, lead), zoom } as any;
  const heads = state.heading.kind === 'wbdefault' ? 'I.' : state.heading.vals[state.heading.kind]?.numbering || '';
  const numClass = heads === '=none' ? 'num-none' : heads === 'I.' ? 'num-roman' : heads.startsWith('I') ? 'num-I1a' : heads.startsWith('A') ? 'num-A1a' : heads === '1.a.i' ? 'num-1ai' : 'num-dec';

  return (
    <div className="app" style={{ '--accent-doc': theme } as any}>
      <div className="titlebar">
        <img src="./logo.svg" alt="" />
        {hasDoc && <span className="quick">
          <button title="Lưu (Ctrl+S)" onClick={() => save()}><Save size={15} /></button>
          <button title="Hoàn tác" onClick={() => editor.chain().focus().undo().run()}><Undo2 size={15} /></button>
          <button title="Làm lại" onClick={() => editor.chain().focus().redo().run()}><Redo2 size={15} /></button>
        </span>}
        <span className="doc-name">{hasDoc ? base(path) + (dirty ? ' •' : '') : 'Vietphys Studio'}</span>
      </div>
      {(back || !hasDoc) && boot && <Backstage settings={settings} version={boot.version} typst={boot.typst} start={!hasDoc} canBack={hasDoc} recovery={recovery}
        project={project} currentFile={currentFile} onOpenProject={openProject} onOpenProjectFile={async (f) => { await openProjectFile(f); }} onRefreshProject={refreshProject} onCloseProject={closeProject}
        onBack={() => setBack(false)} onNew={newDoc} onReview={async () => { if (!(await guard())) return; const d = reviewChapter(); load(d.state, d.doc, {}, null); }} onNewFrom={async (t) => { if (await guard()) load(t.state, t.doc, t.assets || {}, null); }} onOpen={open} onImportTyp={async () => { const f = await window.vps.openDialog({ filters: [{ name: 'Typst', extensions: ['typ'] }] }); if (f && await guard()) openTyp(f); }}
        onSave={async (as) => { if (await save(as)) setBack(false); }}
        onSaveTemplate={() => setDialog({ type: 'template' })}
        onApplyStyle={(st, name) => { setState((cur: GenState) => { const n = mergeState(clone(st)); n.docTitle = cur.docTitle; n.docAuthor = cur.docAuthor; return n; }); setDirty(true); setBack(false); say('Đã đổi sang định dạng “' + name + '”, nội dung giữ nguyên'); }}
        onPdf={() => { setBack(false); exportPdf(teacher); }} onWord={() => { setBack(false); exportWord(teacher); }} onTyp={() => { setBack(false); exportTyp(); }}
        onRecover={(r) => { load(r.state, r.doc, r.assets || {}, r.path || null, true); window.vps.recovery.clear(r.name); setRecovery(recovery.filter((x) => x.name !== r.name)); }}
        onDropRecovery={(r) => { window.vps.recovery.clear(r.name); setRecovery(recovery.filter((x) => x.name !== r.name)); }}
        onSettings={applySettings} />}
      <div className="workspace" style={{ display: hasDoc && !back ? undefined : 'none' }}>
        <Ribbon editor={editor} state={state} patch={patch} actions={actions} teacher={teacher} mode={mode} previewOpen={previewOpen} navOpen={navOpen} ruler={rulerOpen} props={propsOpen} zoom={zoom} fonts={boot?.fonts || []} tab={tab} setTab={setTab} onFile={() => setBack(true)} library={settings.libraryDir} hoverTools={!!settings.hoverTools} />
        <div className="main">
          {navOpen && <aside className="nav">
            <div className="nav-tabs">
              <button className={navTab === 'outline' || !project ? 'on' : ''} onClick={() => setNavTab('outline')}>Cấu trúc</button>
              <button className={navTab === 'project' && project ? 'on' : ''} title={project ? project.dir : 'Mở một thư mục gồm nhiều tệp .typ'} onClick={() => { if (project) setNavTab('project'); else openProject(); }}>Dự án</button>
              <button className={navTab === 'bank' ? 'on' : ''} title="Kho học liệu: câu hỏi, ví dụ, khối đã lưu để dùng lại" onClick={() => setNavTab('bank')}>Kho</button>
            </div>
            {navTab === 'bank'
              ? <BankPanel usedIds={usedIds} onInsert={insertFromBank} onEdit={(it) => setDialog({ type: 'bank-save', pos: null, block: null, item: it })} />
              : navTab === 'project' && project
              ? <ProjectPanel project={project} current={currentFile} onOpen={openProjectFile} onRefresh={refreshProject} />
              : <div className="nav-list">{nav.items.map((it) => <button key={it.pos} className={'lv' + it.level + ' ' + it.kind} title={it.kind.includes('missing') ? it.label + ' (chưa có đáp án)' : it.label} onClick={() => goto(it.pos)}>{it.label}</button>)}
                {!nav.items.length && <p className="note">Chương, bài, mục và câu hỏi sẽ hiện ở đây.</p>}</div>}
          </aside>}
          <section className="edit-area">
            {find && <FindBar editor={editor} onClose={() => setFind(false)} />}
            {rulerOpen && <Ruler editor={editor} state={state} patch={patch} mode={mode} zoom={zoom} canvas={canvas} paper={paper} pageNow={pageNow} onOptions={() => setDialog({ type: 'options', section: 'page' })} />}
            <div className={'canvas' + (mode === 'real' ? ' real' : '')} ref={canvas} onContextMenu={openContextMenu} onMouseDownCapture={pageMouseDown} onMouseMove={pageMouseMove} onMouseLeave={() => { if (hoverRing.current) hoverRing.current.style.display = 'none'; }} onDoubleClick={pageDoubleClick}
              onMouseDown={(e) => { if (mode === 'split' && (e.target as HTMLElement).classList.contains('canvas')) { e.preventDefault(); editor.commands.focus('end'); } }}>
              <div ref={paper} className={`paper ${mode === 'real' ? 'real ' : 'bands '}${settings.hoverTools ? 'hover-tools ' : ''}${numClass} engine-${state.engine} heading-${state.heading.kind} ${teacher ? 'gv' : 'hs'}`} style={paperVars} data-prefix={state.qs.prefix}>
                <style>{`.paper .q-stem::before{content:"${String(state.qs.prefix || '').replace(/["\\]/g, '')}${state.qs.prefix ? '\\00a0' : ''}" counter(q${state.qs['num-style'] === 'I' ? ', upper-roman' : state.qs['num-style'] === 'i' ? ', lower-roman' : state.qs['num-style'] === 'a' ? ', lower-alpha' : state.qs['num-style'] === 'A' ? ', upper-alpha' : ''}) ". "}`}</style>
                <div ref={layerHost} className="real-layers" />
                <div ref={hoverRing} className="hover-ring" />
                {mode === 'split' && <PageBand img={bands.head} which="header" heightCm={bandTop} onEdit={() => actions.openOptions('header')} />}
                <EditorContent editor={editor} />
                {mode === 'split' && <PageBand img={bands.foot} which="footer" heightCm={bandBottom} onEdit={() => actions.openOptions('footer')} />}
              </div>
            </div>
            {mode === 'real' && problems.length > 0 && <div className="problems">{problems.map((p, i) => <button key={i} onClick={() => { const pos = p.index != null ? blockPos(p.index) : null; if (pos != null) goto(pos); }}><AlertCircle size={14} />{p.message}</button>)}</div>}
          </section>
          {mode === 'split' && previewOpen && <>
            <div className="splitter" onMouseDown={splitter} />
            <aside className="preview" style={{ width: previewWidth * 100 + '%' }}>
              <div className="pv-bar">
                <span>{busy ? <Loader2 size={14} className="spin" /> : problems.length ? <AlertCircle size={14} color="#b91c1c" /> : <Check size={14} color="#15803d" />}{pages ? pages + ' trang' : 'Xem trước'}</span>
                <span className="spacer" />
                <button className="icon" onClick={() => setPvZoom((z) => Math.max(0.5, z - 0.1))}><ChevronLeft size={14} /></button><em>{Math.round(pvZoom * 100)}%</em><button className="icon" onClick={() => setPvZoom((z) => Math.min(3, z + 0.1))}><ChevronRight size={14} /></button>
              </div>
              <Preview pdf={pdf} zoom={pvZoom} busy={busy && !pdf} onPick={pickInPreview} handle={pv} onPages={setPages} />
              {problems.length > 0 && <div className="problems">{problems.map((p, i) => <button key={i} onClick={() => { const pos = p.index != null ? blockPos(p.index) : null; if (pos != null) goto(pos); }}><AlertCircle size={14} />{p.message}</button>)}</div>}
            </aside>
          </>}
          {propsOpen && <Properties editor={editor} state={state} patch={patch} onClose={() => actions.toggleProps()} />}
        </div>
        <div className="status">
          {mode === 'real' && pages > 0 && <span>Trang {pageNow} / {pages}</span>}
          <span>{nav.questions} câu hỏi</span><span>{nav.words} từ</span>
          {nav.items.some((i) => i.kind.includes('missing')) && <span className="warn">{nav.items.filter((i) => i.kind.includes('missing')).length} câu chưa có đáp án</span>}
          <span className="spacer" />{busy && <span className="pv-busy"><Loader2 size={12} className="spin" /> đang dựng</span>}<span>{Math.round(zoom * 100)}%</span><input type="range" min={0.4} max={2} step={0.05} value={zoom} onChange={(e) => setZoom(Number(e.target.value))} />
        </div>
      </div>

      {draw && <DrawScreen initial={draw.initial} onDirty={(v) => { drawDirty.current = v; }}
        onDone={(d) => { draw.done({ kind: 'draw', code: d.code, shapes: d.shapes, config: d.config, scale: draw.initial.scale || 1, asset: null, width: 60, natural: false }); setDraw(null); editor.commands.focus(); }}
        onClose={() => setDraw(null)}
        onLibrary={async (name, d) => { await window.vps.library.save('figures', { name, kind: 'draw', ...d }, !!settings.libraryDir); say('Đã lưu “' + name + '” vào thư viện hình'); }} />}
      {math && <MathEditor key={math.pos} editor={editor} pos={math.pos} anchor={math.dom} onClose={() => setMath(null)} />}
      {slash && slashItems.length > 0 && <div className="slash" style={{ left: slash.x, top: Math.min(slash.y, innerHeight - 320) }}>{slashItems.map(([l], i) => <button key={l} className={i === slash.i ? 'on' : ''} onMouseDown={(e) => { e.preventDefault(); runSlash(i); }}>{l}</button>)}</div>}
      {dialog?.type === 'figure' && <FigureDialog initial={dialog.initial} forQuestion={dialog.forQuestion} onDone={dialog.done} onClose={() => { setDialog(null); editor.commands.focus(); }} />}
      {dialog?.type === 'options' && <OptionsDialog state={state} patch={patch} fonts={boot?.fonts || []} section={dialog.section} onClose={() => setDialog(null)} />}
      {dialog?.type === 'import' && <ImportTextDialog onInsert={(n) => insertTop(n)} onClose={() => setDialog(null)} />}
      {dialog?.type === 'bank-save' && <BankSaveDialog block={dialog.block} item={dialog.item} library={settings.libraryDir} onClose={() => setDialog(null)}
        onSaved={(saved, mode) => {
          setDialog(null);
          if (mode !== 'meta' && dialog.pos != null) {
            const ed = editorRef.current!, n = ed.state.doc.nodeAt(dialog.pos);
            if (n) ed.view.dispatch(ed.state.tr.setNodeMarkup(dialog.pos, undefined, { ...n.attrs, bankId: saved.id, bankRev: saved.rev }));
          }
          say(mode === 'meta' ? 'Đã lưu nhãn' : mode === 'update' ? `Đã cập nhật kho (phiên bản ${saved.rev})` : 'Đã lưu vào kho học liệu');
        }} />}
      {dialog?.type === 'matrix' && <MatrixDialog doc={docJSON()} state={state} patch={patch} onInsert={insertFromBank} onClose={() => setDialog(null)} />}
      {dialog?.type === 'check' && <Modal title="Kiểm tra tài liệu" onClose={() => setDialog(null)} footer={<><button onClick={runCheck}>Kiểm tra lại</button><button className="primary" onClick={() => setDialog(null)}>Đóng</button></>}>
        <ul className="check-sum">{dialog.result.summary.map((t: string) => <li key={t}>{t}</li>)}</ul>
        {(['loi', 'xem'] as const).map((lv) => { const list = dialog.result.issues.filter((i: any) => i.level === lv); return list.length > 0 && <div key={lv} className={'check-group ' + lv}>
          <h4>{lv === 'loi' ? `Cần sửa (${list.length})` : `Nên xem lại (${list.length})`}</h4>
          {list.map((i: any, k: number) => <button key={k} disabled={i.index == null} onClick={() => { const p = i.index != null ? blockPos(i.index) : null; if (p != null) { setDialog(null); goto(p); } }}>{i.text}</button>)}
        </div>; })}
        {!dialog.result.issues.length && <p className="note">Không phát hiện vấn đề nào. Lỗi chắc chắn được kiểm tra tự động; cách trình bày và nội dung vẫn cần giáo viên duyệt.</p>}
      </Modal>}
      {dialog?.type === 'keys' && <Modal title="Phím tắt" cls="keys-dialog" onClose={() => setDialog(null)} footer={<button className="primary" onClick={() => setDialog(null)}>Đóng</button>}>
        <div className="keys-grid">{SHORTCUTS.map(([group, list]) => <section key={group}><h4>{group}</h4><dl>{list.map(([k, v]) => <div key={k}><dt>{k.split(/( \/ | hoặc )/).map((x, i) => i % 2 ? <i key={i}>{x}</i> : /\s/.test(x) && !x.includes('+') ? <span key={i}>{x}</span> : <span key={i}>{x.split(/(?<=\S)\+(?=\S)/).map((p, j) => <span key={j}>{j > 0 && '+'}<kbd>{p}</kbd></span>)}</span>)}</dt><dd>{v}</dd></div>)}</dl></section>)}</div>
      </Modal>}
      {dialog?.type === 'shuffle' && <ShuffleDialog count={nav.questions} onRun={runShuffle} onClose={() => setDialog(null)} />}
      {dialog?.type === 'code' && <CodeDialog source={dialog.source} onClose={() => setDialog(null)} onSave={() => { setDialog(null); exportTyp(); }} />}
      {dialog?.type === 'notes' && <Modal title={dialog.title} onClose={() => setDialog(null)} footer={<button className="primary" onClick={() => setDialog(null)}>Đóng</button>}><ul className="notes">{dialog.notes.map((n: string) => <li key={n}>{n}</li>)}</ul></Modal>}
      {dialog?.type === 'template' && <TemplateDialog initial={state.docTitle || base(path)} library={settings.libraryDir} onClose={() => setDialog(null)} onSave={async (name, shared) => { const doc = docJSON(), used = assets.used(doc); const thumb = await window.vps.typst.thumb({ source: documentSource(state, doc).source, assets: used }); await window.vps.library.save('templates', { name, state, doc, assets: used, thumb }, shared); setDialog(null); setBack(false); say(shared ? 'Đã đưa mẫu vào bộ vietphys' : 'Đã lưu mẫu ' + name); }} />}
      {dialog?.type === 'ref-xref' && <XrefDialog editor={editor} onClose={() => setDialog(null)} />}
      {(dialog?.type === 'ref-cite' || dialog?.type === 'ref-sources') && <CiteDialog editor={editor} manage={dialog.type === 'ref-sources'} onClose={() => setDialog(null)} />}
      {dialog?.type === 'ref-caption' && <CaptionDialog editor={editor} onClose={() => setDialog(null)} />}
      {dialog?.type === 'icons' && <IconPicker initial={dialog.attrs} onClose={() => { setDialog(null); editor.commands.focus(); }} onInsert={(a) => {
        const ed = editorRef.current!, at = dialog.pos;
        setDialog(null);
        if (at != null && ed.state.doc.nodeAt(at)?.type.name === 'faIcon') ed.chain().focus().command(({ tr }) => { tr.setNodeMarkup(at, undefined, a); return true; }).run();
        else ed.chain().focus().insertContent({ type: 'faIcon', attrs: a }).run();
      }} />}
      {dialog?.type === 'typst-catalog' && <TypstCatalog onInsert={(code) => { setDialog(null); const ed = editorRef.current!; if (ed.state.selection.$from.depth > 1) ed.chain().focus().insertContent({ type: 'figure', attrs: { kind: 'typst', code } }).run(); else insertTop({ type: 'figure', attrs: { kind: 'typst', code } }); }} onClose={() => setDialog(null)} />}
      {ctxMenu && <ContextMenu x={ctxMenu.x} y={ctxMenu.y} items={ctxMenu.items} onClose={() => setCtxMenu(null)} />}
      {working && <div className="working"><Loader2 className="spin" />{working}</div>}
      {toast && <div className={'toast' + (toast.bad ? ' bad' : '')}><span>{toast.text}</span>{toast.file && <><button onClick={() => window.vps.openExternal(toast.file!)}>Mở</button><button onClick={() => window.vps.showInFolder(toast.file!)}><FolderOpen size={14} />Thư mục</button></>}</div>}
    </div>
  );
}

function TemplateDialog({ initial, library, onSave, onClose }: { initial: string; library: string; onSave: (n: string, shared: boolean) => void; onClose: () => void }) {
  const [name, setName] = useState(initial);
  const [shared, setShared] = useState(false);
  return <Modal title="Lưu làm mẫu" onClose={onClose} footer={<><button onClick={onClose}>Hủy</button><button className="primary" disabled={!name.trim()} onClick={() => onSave(name.trim(), shared)}>Lưu mẫu</button></>}>
    <div className="field full"><label>Tên mẫu</label><input autoFocus value={name} onChange={(e) => setName(e.target.value)} onKeyDown={(e) => { if (e.key === 'Enter' && name.trim()) onSave(name.trim(), shared); }} /></div>
    {library && <label className="check-row" style={{ marginTop: 12 }}><input type="checkbox" checked={shared} onChange={(e) => setShared(e.target.checked)} />Đưa vào bộ mẫu vietphys (lưu trong repo, đóng gói theo app)</label>}
    <p className="note">Mẫu giữ cả nội dung và toàn bộ tùy chọn hiện tại.</p>
  </Modal>;
}
