// Hộp soạn công thức: gõ trực quan (MathLive), hoặc mã LaTeX / Typst; bảng kí hiệu và công thức Vật lí.
import { useEffect, useLayoutEffect, useRef, useState } from 'react';
import { MathfieldElement } from 'mathlive';
import type { Editor } from '@tiptap/react';
import { latexToTypst, parseMathInput, typstToLatex, type MathAttrs } from '../math/convert.ts';
import { mathHtml } from '../editor/math.ts';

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
  const node = editor.state.doc.nodeAt(pos);
  const start = (node?.attrs || { latex: '', typst: null }) as MathAttrs;
  const [mode, setMode] = useState<Mode>(() => (start.typst?.includes('#') ? 'typst' : lastMode));
  const [a, setA] = useState<MathAttrs>(start);
  const [tab, setTab] = useState(0);
  const host = useRef<HTMLDivElement>(null);
  const box = useRef<HTMLDivElement>(null);
  const field = useRef<MathfieldElement | null>(null);
  const area = useRef<HTMLTextAreaElement>(null);
  const current = useRef(a);
  current.current = a;
  const [place, setPlace] = useState<{ left: number; top: number } | null>(null);

  useLayoutEffect(() => {
    const r = anchor.getBoundingClientRect(), b = box.current!.getBoundingClientRect();
    const below = r.bottom + 8 + b.height < innerHeight - 30;
    setPlace({ left: Math.max(10, Math.min(r.left - 20, innerWidth - b.width - 10)), top: below ? r.bottom + 8 : Math.max(50, r.top - b.height - 8) });
  }, [anchor]);

  const apply = (next: MathAttrs) => {
    setA(next);
    const n = editor.state.doc.nodeAt(pos);
    if (n && /^math/.test(n.type.name)) editor.view.dispatch(editor.state.tr.setNodeMarkup(pos, undefined, { ...n.attrs, ...next }));
  };
  const close = (after = 1) => {
    // Sự kiện input của MathLive đến trễ một khung hình: lấy giá trị cuối trước khi đóng.
    const mf = field.current;
    if (mf && mf.getValue('latex') !== current.current.latex && current.current.typst == null) apply((current.current = { latex: mf.getValue('latex'), typst: null }));
    const n = editor.state.doc.nodeAt(pos);
    const empty = n && /^math/.test(n.type.name) && !current.current.latex.trim() && !(current.current.typst || '').trim();
    if (empty) editor.chain().deleteRange({ from: pos, to: pos + n.nodeSize }).focus(pos).run();
    else editor.chain().focus().setTextSelection(Math.min(editor.state.doc.content.size, pos + (n?.nodeSize || 1) * after)).run();
    onClose();
  };

  useEffect(() => {
    if (mode !== 'visual') { if (mode === 'typst' && current.current.typst == null) setA({ ...current.current, typst: latexToTypst(current.current.latex) }); setTimeout(() => area.current?.focus(), 30); return; }
    const mf = new MathfieldElement();
    mf.mathVirtualKeyboardPolicy = 'manual';
    mf.smartFence = true;
    mf.value = current.current.latex;
    mf.addEventListener('input', () => apply({ latex: mf.getValue('latex'), typst: null }));
    mf.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' || (e.key === 'Enter' && !e.shiftKey)) { e.preventDefault(); e.stopPropagation(); close(); }
    }, { capture: true });
    mf.addEventListener('move-out', ((e: CustomEvent) => { e.preventDefault(); close(e.detail.direction === 'backward' ? 0 : 1); }) as any);
    host.current!.replaceChildren(mf);
    try { mf.menuItems = []; mf.inlineShortcuts = { ...mf.inlineShortcuts, '*': '\\times' }; } catch { /* chỉ là tùy chỉnh thêm */ }
    field.current = mf;
    setTimeout(() => { mf.focus(); mf.executeCommand('moveToMathfieldEnd'); }, 30);
    return () => { field.current = null; mf.remove(); };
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
    <div ref={box} className="math-editor" style={place ? { left: place.left, top: place.top } : { left: 0, top: 0, visibility: 'hidden' }}>
      <div className="me-tabs">
        {([['visual', 'Trực quan'], ['latex', 'LaTeX'], ['typst', 'Typst']] as const).map(([m, l]) => <button key={m} className={mode === m ? 'on' : ''} onMouseDown={(e) => e.preventDefault()} onClick={() => switchMode(m)}>{l}</button>)}
        <span className="me-hint">Enter: xong · Esc: đóng</span>
      </div>
      {mode === 'visual' ? <div className="me-field" ref={host} /> : <>
        <textarea ref={area} className="me-code" value={mode === 'typst' ? a.typst ?? '' : a.latex} spellCheck={false} rows={2}
          onChange={(e) => edit(e.target.value)}
          onKeyDown={(e) => { e.stopPropagation(); if (e.key === 'Escape' || (e.key === 'Enter' && !e.shiftKey)) { e.preventDefault(); close(); } }} />
        <div className="me-preview" dangerouslySetInnerHTML={{ __html: mathHtml(a.latex, true) }} />
      </>}
      <div className="me-groups">{PALETTE.map((g, i) => <button key={g.name} className={tab === i ? 'on' : ''} onMouseDown={(e) => e.preventDefault()} onClick={() => setTab(i)}>{g.name}</button>)}</div>
      <div className={'me-items' + (tab >= 5 ? ' wide' : '')}>
        {PALETTE[tab].items.map(([show, ins]) => <button key={show} onMouseDown={(e) => e.preventDefault()} onClick={() => insert(ins)} title={show} dangerouslySetInnerHTML={{ __html: mathHtml(show) }} />)}
      </div>
    </div>
  );
}
