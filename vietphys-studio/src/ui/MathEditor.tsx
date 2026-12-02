// Hộp soạn công thức: gõ trực quan (MathLive), hoặc mã LaTeX / Typst; bảng kí hiệu và công thức Vật lí.
import { useEffect, useLayoutEffect, useRef, useState } from 'react';
import { MathfieldElement } from 'mathlive';
import type { Editor } from '@tiptap/react';
import { TextSelection } from '@tiptap/pm/state';
import { latexToTypst, parseMathInput, typstToLatex, type MathAttrs } from '../math/convert.ts';
import { mathHtml, mathUi, startPending, mathPending, takePending, extendPending } from '../editor/math.ts';

// Công thức gần đây (tự nhớ) và công thức của tôi (bấm ★ để lưu), giữ trong máy để lần sau chèn bằng một cú bấm.
const RECENT = 'math-recent', FAV = 'math-fav';
const loadList = (k: string): string[] => { try { const v = JSON.parse(localStorage.getItem(k) || '[]'); return Array.isArray(v) ? v : []; } catch { return []; } };
const saveList = (k: string, v: string[]) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch { /* không có bộ nhớ cục bộ */ } };
export const rememberMath = (latex: string) => { const t = latex.trim(); if (t) saveList(RECENT, [t, ...loadList(RECENT).filter((x) => x !== t)].slice(0, 30)); };
// Gõ tắt trong ô công thức trực quan.
const SHORTCUTS: Record<string, string> = {
  '->': '\\to', '=>': '\\Rightarrow', '<=>': '\\Leftrightarrow', '>=': '\\ge', '<=': '\\le', '!=': '\\ne', '~~': '\\approx', '+-': '\\pm', '-+': '\\mp',
  deg: '\\degree', vec: '\\vec{#?}', bar: '\\overline{#?}', hat: '\\hat{#?}', abs: '\\left|#?\\right|', sqrt: '\\sqrt{#?}', ohm: '\\Omega',
  xx: '\\times', '**': '\\cdot', para: '\\parallel', perp: '\\perp', grad: '\\nabla', hbar: '\\hbar',
};

MathfieldElement.fontsDirectory = './mathlive-fonts';
MathfieldElement.soundsDirectory = null;
MathfieldElement.decimalSeparator = ',';

const PALETTE: { name: string; items: [string, string][] }[] = [
  { name: 'Cấu trúc', items: [['\\frac{a}{b}', '\\frac{#@}{#?}'], ['x^{n}', '#@^{#?}'], ['x_{n}', '#@_{#?}'], ['x_{a}^{b}', '#@_{#?}^{#?}'], ['\\sqrt{x}', '\\sqrt{#0}'], ['\\sqrt[n]{x}', '\\sqrt[#?]{#0}'], ['\\vec{F}', '\\vec{#0}'], ['\\overline{v}', '\\overline{#0}'], ['\\hat{i}', '\\hat{#0}'], ['\\left|x\\right|', '\\left|#0\\right|'], ['\\left(x\\right)', '\\left(#0\\right)'], ['\\begin{cases}a\\\\b\\end{cases}', '\\begin{cases}#?\\\\#?\\end{cases}'], ['\\begin{pmatrix}a&b\\\\c&d\\end{pmatrix}', '\\begin{pmatrix}#?&#?\\\\#?&#?\\end{pmatrix}'], ['\\boxed{x}', '\\boxed{#0}'], ['{}^{A}_{Z}X', '{}^{#?}_{#?}\\mathrm{#?}']] },
  { name: 'Giải tích', items: ['\\int', '\\int_{a}^{b}', '\\sum', '\\sum_{i=1}^{n}', '\\lim_{x\\to 0}', '\\mathrm{d}', '\\partial', '\\nabla', '\\oint', '\\infty', '\\Delta'].map((s): [string, string] => [s, s.replace('_{a}^{b}', '_{#?}^{#?}').replace('_{i=1}^{n}', '_{#?}^{#?}')]) },
  { name: 'Hi Lạp', items: ['\\alpha', '\\beta', '\\gamma', '\\delta', '\\varepsilon', '\\eta', '\\theta', '\\lambda', '\\mu', '\\nu', '\\pi', '\\rho', '\\sigma', '\\tau', '\\varphi', '\\phi', '\\psi', '\\omega', '\\Gamma', '\\Theta', '\\Lambda', '\\Sigma', '\\Phi', '\\Psi', '\\Omega', '\\hbar', '\\ell'].map((s): [string, string] => [s, s]) },
  { name: 'Quan hệ', items: ['\\times', '\\cdot', '\\pm', '\\mp', '\\approx', '\\neq', '\\le', '\\ge', '\\ll', '\\gg', '\\sim', '\\propto', '\\equiv', '\\perp', '\\parallel', '\\in', '\\to', '\\Rightarrow', '\\Leftrightarrow', '\\rightarrow', '\\uparrow', '\\downarrow', '\\angle', '\\degree', '\\%'].map((s): [string, string] => [s, s]) },
  { name: 'Đơn vị', items: ['m', 'cm', 'km', 'kg', 's', 'm/s', 'm/s^2', 'rad/s', 'N', 'J', 'W', 'Pa', 'Hz', 'K', '°C', 'C', 'V', 'A', 'Ω', 'V/m', 'T', 'Wb', 'H', 'F', 'μF', 'eV', 'mol', 'J/(kg·K)'].map((u): [string, string] => { const t = u.includes('^2') ? `\\,\\text{${u.replace('^2', '')}}^2` : u === '°C' ? '\\degree\\mathrm{C}' : `\\,\\text{${u}}`; return [t, t]; }) },
  { name: 'Vật lí 10', items: ['v=\\frac{s}{t}', 'v=v_0+at', 'd=v_0t+\\frac{1}{2}at^2', 'v^2-v_0^2=2ad', '\\vec{F}=m\\vec{a}', 'F_{\\text{ms}}=\\mu N', 'W_{\\text{đ}}=\\frac{1}{2}mv^2', 'W_{\\text{t}}=mgh', 'A=Fs\\cos\\alpha', '\\vec{p}=m\\vec{v}', 'a_{\\text{ht}}=\\frac{v^2}{r}=\\omega^2r', 'F_{\\text{đh}}=k\\left|\\Delta l\\right|', 'p=\\rho gh'].map((s): [string, string] => [s, s]) },
  { name: 'Vật lí 11', items: ['x=A\\cos\\left(\\omega t+\\varphi\\right)', 'v=-\\omega A\\sin\\left(\\omega t+\\varphi\\right)', 'T=2\\pi\\sqrt{\\frac{m}{k}}', 'T=2\\pi\\sqrt{\\frac{l}{g}}', 'W=\\frac{1}{2}m\\omega^2A^2', '\\lambda=vT=\\frac{v}{f}', 'i=\\frac{\\lambda D}{a}', 'F=k\\frac{\\left|q_1q_2\\right|}{\\varepsilon r^2}', 'E=\\frac{F}{q}', 'U=Ed', 'C=\\frac{Q}{U}', 'I=\\frac{q}{t}', 'I=\\frac{\\mathcal{E}}{R+r}', 'R=\\rho\\frac{l}{S}'].map((s): [string, string] => [s, s]) },
  { name: 'Vật lí 12', items: ['\\Delta U=A+Q', 'Q=mc\\Delta t', 'Q=\\lambda m', 'Q=Lm', 'pV=nRT', '\\frac{p_1V_1}{T_1}=\\frac{p_2V_2}{T_2}', 'p=\\frac{1}{3}\\frac{N}{V}m\\overline{v^2}', 'E_{\\text{đ}}=\\frac{3}{2}kT', 'F=BIl\\sin\\theta', '\\Phi=BS\\cos\\alpha', 'e=-\\frac{\\Delta\\Phi}{\\Delta t}', 'e=E_0\\cos\\left(\\omega t+\\varphi\\right)', 'E=mc^2', 'N=N_0\\,2^{-\\frac{t}{T}}', 'H=\\lambda N', '{}^{A}_{Z}X'].map((s): [string, string] => [s, s]) },
];

type Mode = 'visual' | 'latex' | 'typst';
let lastMode: Mode = 'visual';
try { lastMode = (localStorage.getItem('math-mode') as Mode) || 'visual'; } catch { /* không có bộ nhớ cục bộ */ }

export function MathEditor({ editor, pos, anchor, onClose }: { editor: Editor; pos: number; anchor: HTMLElement; onClose: () => void }) {
  // Vị trí có thể đã hết hiệu lực (công thức bị xóa, tài liệu bị thay): đọc an toàn để không làm sập giao diện.
  const at = (p: number) => (p >= 0 && p < editor.state.doc.content.size ? editor.state.doc.nodeAt(p) : null);
  const node = at(pos);
  const start = (node?.attrs || { latex: '', typst: null }) as MathAttrs;
  const [mode, setMode] = useState<Mode>(() => (start.typst?.includes('#') ? 'typst' : lastMode));
  const [a, setA] = useState<MathAttrs>(start);
  const [tab, setTab] = useState(0);
  const [lists, setLists] = useState(() => ({ recent: loadList(RECENT), fav: loadList(FAV) }));
  const groups = [
    ...(lists.recent.length ? [{ name: 'Gần đây', items: lists.recent.map((s): [string, string] => [s, s]) }] : []),
    ...(lists.fav.length ? [{ name: '★ Của tôi', items: lists.fav.map((s): [string, string] => [s, s]) }] : []),
    ...PALETTE,
  ];
  const g = groups[Math.min(tab, groups.length - 1)];
  const wide = /Gần đây|Của tôi|Vật lí/.test(g.name);
  const isFav = !!a.latex.trim() && lists.fav.includes(a.latex.trim());
  const toggleFav = () => {
    const t = current.current.latex.trim();
    if (!t) return;
    const fav = isFav ? lists.fav.filter((x) => x !== t) : [t, ...lists.fav].slice(0, 80);
    saveList(FAV, fav); setLists({ ...lists, fav });
  };
  const host = useRef<HTMLDivElement>(null);
  const box = useRef<HTMLDivElement>(null);
  const field = useRef<MathfieldElement | null>(null);
  const area = useRef<HTMLTextAreaElement>(null);
  const current = useRef(a);
  current.current = a;
  const [place, setPlace] = useState<{ left: number; top: number } | null>(null);

  // Công thức đang sửa không còn (bị xóa cùng vùng chọn…): đóng hộp.
  useEffect(() => {
    const check = () => { const n = at(pos); if (!n || !/^math/.test(n.type.name)) onClose(); };
    editor.on('transaction', check);
    return () => { editor.off('transaction', check); };
  }, [editor, pos]);

  useLayoutEffect(() => {
    const r = anchor.getBoundingClientRect(), b = box.current!.getBoundingClientRect();
    const below = r.bottom + 8 + b.height < innerHeight - 30;
    setPlace({ left: Math.max(10, Math.min(r.left - 20, innerWidth - b.width - 10)), top: below ? r.bottom + 8 : Math.max(50, r.top - b.height - 8) });
  }, [anchor]);

  const apply = (next: MathAttrs) => {
    setA(next);
    const n = at(pos);
    if (n && /^math/.test(n.type.name)) editor.view.dispatch(editor.state.tr.setNodeMarkup(pos, undefined, { ...n.attrs, ...next }));
  };
  const close = (after = 1) => {
    // Sự kiện input của MathLive đến trễ một khung hình: lấy giá trị cuối trước khi đóng.
    const mf = field.current;
    if (mf && mf.getValue('latex') !== current.current.latex && current.current.typst == null) apply((current.current = { latex: mf.getValue('latex'), typst: null }));
    const n = at(pos);
    const empty = n && /^math/.test(n.type.name) && !current.current.latex.trim() && !(current.current.typst || '').trim();
    if (!empty) rememberMath(current.current.latex);
    if (empty) editor.chain().deleteRange({ from: pos, to: pos + n.nodeSize }).focus(pos).run();
    else if (n?.type.name === 'mathBlock' && after) {
      // Công thức riêng dòng: con trỏ xuống dòng chữ ngay sau (tạo dòng mới nếu chưa có) để gõ tiếp.
      const end = pos + n.nodeSize, next = editor.state.doc.nodeAt(end);
      if (next?.isTextblock) editor.chain().focus().setTextSelection(end + 1).run();
      else {
        const tr = editor.state.tr.insert(end, editor.schema.nodes.paragraph.create());
        editor.view.dispatch(tr.setSelection(TextSelection.create(tr.doc, end + 1)));
        editor.view.focus();
      }
    }
    else editor.chain().focus().setTextSelection(Math.min(editor.state.doc.content.size, pos + (n?.nodeSize || 1) * after)).run();
    onClose();
  };

  // Đổi công thức trong dòng <-> riêng dòng, giữ hộp soạn mở.
  const convert = () => {
    extendPending(); // phím gõ trong lúc hộp mở lại ở công thức mới vẫn được giữ
    const mf = field.current;
    if (mf && current.current.typst == null) current.current = { latex: mf.getValue('latex'), typst: null };
    const n = at(pos);
    if (!n) return;
    const s = editor.schema, attrs = { latex: current.current.latex, typst: current.current.typst };
    let tr = editor.state.tr, target = pos;
    try {
      if (n.type.name === 'mathInline') {
        const $p = editor.state.doc.resolve(pos);
        if ($p.parent.childCount === 1) { const st = $p.before(); tr = tr.replaceWith(st, st + $p.parent.nodeSize, s.nodes.mathBlock.create(attrs)); target = st; }
        else { const after = $p.after(); tr = tr.delete(pos, pos + n.nodeSize); target = tr.mapping.map(after); tr = tr.insert(target, s.nodes.mathBlock.create(attrs)); }
      } else { tr = tr.replaceWith(pos, pos + n.nodeSize, s.nodes.paragraph.create(null, s.nodes.mathInline.create(attrs))); target = pos + 1; }
      editor.view.dispatch(tr);
    } catch { return; }
    onClose();
    setTimeout(() => { const dom = editor.view.nodeDOM(target) as HTMLElement; if (dom) mathUi.open?.(target, dom); }, 0);
  };
  // Chữ gõ trước khi hộp kịp mở: phần trước dấu $ / Enter vào hộp; "$" ở ô trống trong dòng là riêng dòng ($$);
  // còn lại là xong, chữ phía sau trở về tài liệu.
  const feed = (buf: string, type: (s: string) => void, value: () => string) => {
    if (!buf) return;
    const k = buf.search(/[$\n]/);
    if (k < 0) { type(buf); return; }
    if (k > 0) type(buf.slice(0, k));
    const rest = buf.slice(k + 1);
    if (buf[k] === '$' && !value().trim() && at(pos)?.type.name === 'mathInline') { startPending(); mathPending.buf = rest; convert(); return; }
    close();
    if (rest) setTimeout(() => editor.commands.insertContent(rest), 0);
  };
  // Phím $: ô trống trong dòng thì thành riêng dòng (gõ $$), còn lại là xong.
  const dollar = () => {
    const mf = field.current;
    const v = mf ? mf.getValue('latex') : mode === 'typst' ? current.current.typst || '' : current.current.latex;
    if (!v.trim() && at(pos)?.type.name === 'mathInline') convert(); else close();
  };

  useEffect(() => {
    if (mode !== 'visual') {
      if (mode === 'typst' && current.current.typst == null) setA({ ...current.current, typst: latexToTypst(current.current.latex) });
      const pend = takePending();
      setTimeout(() => { area.current?.focus(); feed(pend, (s) => edit((area.current?.value || '') + s), () => area.current?.value || ''); }, 30);
      return;
    }
    const mf = new MathfieldElement();
    mf.mathVirtualKeyboardPolicy = 'manual';
    mf.smartFence = true;
    mf.value = current.current.latex;
    mf.addEventListener('input', () => apply({ latex: mf.getValue('latex'), typst: null }));
    mf.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' || (e.key === 'Enter' && !e.shiftKey)) { e.preventDefault(); e.stopPropagation(); close(); }
      else if (e.key === '$') { e.preventDefault(); e.stopPropagation(); dollar(); }
    }, { capture: true });
    mf.addEventListener('move-out', ((e: CustomEvent) => { e.preventDefault(); close(e.detail.direction === 'backward' ? 0 : 1); }) as any);
    host.current!.replaceChildren(mf);
    try { mf.menuItems = []; mf.inlineShortcuts = { ...mf.inlineShortcuts, ...SHORTCUTS, '*': '\\times' }; } catch { /* chỉ là tùy chỉnh thêm */ }
    field.current = mf;
    // Ô MathLive cần vài chục mili giây khởi tạo mới nhận con trỏ: tiếp tục giữ phím gõ (sau dấu $) tới khi ô thật sự
    // nhận con trỏ, rồi mới đổ các phím đã giữ vào ô — không phím nào rơi ra trang soạn.
    extendPending();
    let alive = true, fed = false;
    const ready = () => {
      if (!alive || fed) return;
      fed = true;
      mf.executeCommand('moveToMathfieldEnd');
      feed(takePending(), (s) => { mf.executeCommand(['typedText', s, { simulateKeystroke: true }] as any); apply({ latex: mf.getValue('latex'), typst: null }); }, () => mf.getValue('latex'));
    };
    mf.addEventListener('focusin', ready, { once: true });
    const tryFocus = (n: number) => {
      if (!alive || fed) return;
      mf.focus();
      if (document.activeElement === mf || mf.contains(document.activeElement)) ready();
      else if (n > 0) { extendPending(); setTimeout(() => tryFocus(n - 1), 15); }
      else ready();
    };
    tryFocus(60);
    return () => { alive = false; field.current = null; mf.remove(); };
  }, [mode]);

  useEffect(() => {
    const down = (e: MouseEvent) => {
      const t = e.target as HTMLElement;
      if (!box.current?.contains(t) && !t.closest?.('.ML__keyboard')) close();
    };
    setTimeout(() => document.addEventListener('mousedown', down), 0);
    return () => document.removeEventListener('mousedown', down);
  }, []);

  const insert = (s: string) => {
    if (mode === 'visual' && field.current) { field.current.insert(s, { focus: true, selectionMode: 'placeholder' }); apply({ latex: field.current.getValue('latex'), typst: null }); return; }
    const el = area.current!;
    const plain = s.replace(/#[@0?]/g, '');
    const text = mode === 'typst' ? latexToTypst(plain) : plain;
    const v = el.value.slice(0, el.selectionStart) + text + el.value.slice(el.selectionEnd);
    edit(v);
    requestAnimationFrame(() => el.focus());
  };
  const edit = (v: string) => apply(mode === 'typst' ? { typst: v, latex: typstToLatex(v) } : /\\|[_^]\{/.test(v) ? { latex: v, typst: null } : { latex: v, typst: null });
  const switchMode = (m: Mode) => {
    lastMode = m;
    try { localStorage.setItem('math-mode', m); } catch { /* bỏ qua */ }
    if (m !== 'typst' && a.typst != null) apply({ latex: a.latex || parseMathInput(a.typst).latex, typst: null });
    setMode(m);
  };

  return (
    <div ref={box} className="math-editor" style={place ? { left: place.left, top: place.top } : { left: -10000, top: 0 }}>
      <div className="me-tabs">
        {([['visual', 'Trực quan'], ['latex', 'LaTeX'], ['typst', 'Typst']] as const).map(([m, l]) => <button key={m} className={mode === m ? 'on' : ''} onMouseDown={(e) => e.preventDefault()} onClick={() => switchMode(m)}>{l}</button>)}
        <button className={'me-star' + (isFav ? ' on' : '')} title={isFav ? 'Bỏ khỏi Của tôi' : 'Lưu công thức này vào Của tôi (chèn lại bằng một cú bấm)'} onMouseDown={(e) => e.preventDefault()} onClick={toggleFav}>{isFav ? '★' : '☆'}</button>
        <button className="me-conv" title="Đổi giữa công thức trong dòng và riêng dòng (gõ $ ở ô trống cũng đổi)" onMouseDown={(e) => e.preventDefault()} onClick={convert}>{at(pos)?.type.name === 'mathBlock' ? '⇄ Trong dòng' : '⇄ Riêng dòng'}</button>
        <span className="me-hint">Enter hoặc $: xong · Esc: đóng</span>
      </div>
      {mode === 'visual' ? <div className="me-field" ref={host} /> : <>
        <textarea ref={area} className="me-code" value={mode === 'typst' ? a.typst ?? '' : a.latex} spellCheck={false} rows={2}
          onChange={(e) => edit(e.target.value)}
          onKeyDown={(e) => { e.stopPropagation(); if (e.key === 'Escape' || (e.key === 'Enter' && !e.shiftKey)) { e.preventDefault(); close(); } else if (e.key === '$') { e.preventDefault(); dollar(); } }} />
        <div className="me-preview" dangerouslySetInnerHTML={{ __html: mathHtml(a.latex, true) }} />
      </>}
      <div className="me-groups">{groups.map((x, i) => <button key={x.name} className={g === x ? 'on' : ''} onMouseDown={(e) => e.preventDefault()} onClick={() => setTab(i)}>{x.name}</button>)}</div>
      <div className={'me-items' + (wide ? ' wide' : '')}>
        {g.items.map(([show, ins]) => <button key={show} onMouseDown={(e) => e.preventDefault()} onClick={() => insert(ins)} title={show} dangerouslySetInnerHTML={{ __html: mathHtml(show) }} />)}
      </div>
    </div>
  );
}
