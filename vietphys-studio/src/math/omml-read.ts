// Đọc công thức Word (OMML, thẻ m:oMath) thành LaTeX. Phủ các cấu trúc thường gặp trong tài liệu Vật lí:
// phân số, chỉ số trên/dưới, căn, ngoặc, tổng/tích phân, hàm, dấu mũ (vectơ, gạch trên), giới hạn, ma trận, hệ phương trình.

const SYM: Record<string, string> = {
  '−': '-', '×': '\\times ', '·': '\\cdot ', '⋅': '\\cdot ', '÷': '\\div ', '±': '\\pm ', '∓': '\\mp ', '≤': '\\le ', '≥': '\\ge ', '≠': '\\ne ', '≈': '\\approx ', '≡': '\\equiv ',
  '∝': '\\propto ', '∞': '\\infty ', '→': '\\to ', '←': '\\leftarrow ', '⇒': '\\Rightarrow ', '⇔': '\\Leftrightarrow ', '∂': '\\partial ', '∇': '\\nabla ', '°': '^{\\circ}', '∠': '\\angle ',
  'α': '\\alpha ', 'β': '\\beta ', 'γ': '\\gamma ', 'δ': '\\delta ', 'ε': '\\varepsilon ', 'ϵ': '\\epsilon ', 'ζ': '\\zeta ', 'η': '\\eta ', 'θ': '\\theta ', 'ϑ': '\\vartheta ', 'ι': '\\iota ', 'κ': '\\kappa ',
  'λ': '\\lambda ', 'μ': '\\mu ', 'ν': '\\nu ', 'ξ': '\\xi ', 'π': '\\pi ', 'ρ': '\\rho ', 'σ': '\\sigma ', 'τ': '\\tau ', 'υ': '\\upsilon ', 'φ': '\\varphi ', 'ϕ': '\\phi ', 'χ': '\\chi ', 'ψ': '\\psi ', 'ω': '\\omega ',
  'Γ': '\\Gamma ', 'Δ': '\\Delta ', 'Θ': '\\Theta ', 'Λ': '\\Lambda ', 'Ξ': '\\Xi ', 'Π': '\\Pi ', 'Σ': '\\Sigma ', 'Φ': '\\Phi ', 'Ψ': '\\Psi ', 'Ω': '\\Omega ',
  '{': '\\{', '}': '\\}', '%': '\\%', '#': '\\#', '&': '\\&', '…': '\\dots ', '⋯': '\\cdots ',
};
const FUNCS = new Set(['sin', 'cos', 'tan', 'cot', 'arcsin', 'arccos', 'arctan', 'sinh', 'cosh', 'tanh', 'ln', 'log', 'exp', 'lim', 'max', 'min', 'det']);
const NARY: Record<string, string> = { '∑': '\\sum', '∏': '\\prod', '∫': '\\int', '∬': '\\iint', '∭': '\\iiint', '∮': '\\oint', '⋃': '\\bigcup', '⋂': '\\bigcap' };
const ACC: Record<string, string> = { '⃗': '\\vec', '→': '\\vec', '̂': '\\hat', '̄': '\\bar', '̅': '\\bar', '̇': '\\dot', '̈': '\\ddot', '̃': '\\tilde', '˙': '\\dot', '¯': '\\bar' };
const LEFT: Record<string, string> = { '(': '(', '[': '[', '{': '\\{', '|': '|', '‖': '\\|', '⟨': '\\langle ', '⌊': '\\lfloor ', '⌈': '\\lceil ', '': '.' };
const RIGHT: Record<string, string> = { ')': ')', ']': ']', '}': '\\}', '|': '|', '‖': '\\|', '⟩': '\\rangle ', '⌋': '\\rfloor ', '⌉': '\\rceil ', '': '.' };

const kids = (el: Element) => [...el.children];
const child = (el: Element, name: string) => kids(el).find((c) => c.localName === name) || null;
const prop = (el: Element, pr: string, name: string): string | null => {
  const p = child(el, pr);
  const c = p && child(p, name);
  if (!c) return null;
  return c.getAttribute('m:val') ?? c.getAttributeNS('*', 'val') ?? c.getAttribute('val') ?? '';
};
const sub = (el: Element, name: string) => { const c = child(el, name); return c ? conv(c) : ''; };
const grp = (s: string) => (s.length === 1 ? s : `{${s}}`);

function text(t: string): string {
  let out = '';
  for (const ch of t) out += SYM[ch] ?? ch;
  // Tên hàm viết liền (sin, cos…) đổi thành lệnh LaTeX.
  return out.replace(/\b(arcsin|arccos|arctan|sinh|cosh|tanh|sin|cos|tan|cot|ln|log|exp|lim|max|min)\b/g, '\\$1 ');
}

export function conv(el: Element): string {
  switch (el.localName) {
    case 'oMathPara': return kids(el).filter((c) => c.localName === 'oMath').map(conv).join(' \\\\ ');
    case 'r': { const t = kids(el).filter((c) => c.localName === 't').map((c) => c.textContent || '').join(''); return text(t); }
    case 'f': {
      const type = prop(el, 'fPr', 'type');
      const n = sub(el, 'num'), d = sub(el, 'den');
      return type === 'lin' ? `${grp(n)}/${grp(d)}` : type === 'noBar' ? `\\genfrac{}{}{0pt}{}{${n}}{${d}}` : `\\frac{${n}}{${d}}`;
    }
    case 'sSup': return `${grp(sub(el, 'e'))}^{${sub(el, 'sup')}}`;
    case 'sSub': return `${grp(sub(el, 'e'))}_{${sub(el, 'sub')}}`;
    case 'sSubSup': return `${grp(sub(el, 'e'))}_{${sub(el, 'sub')}}^{${sub(el, 'sup')}}`;
    case 'sPre': return `{}_{${sub(el, 'sub')}}^{${sub(el, 'sup')}}${grp(sub(el, 'e'))}`;
    case 'rad': {
      const deg = sub(el, 'deg').trim();
      return deg && prop(el, 'radPr', 'degHide') !== '1' && prop(el, 'radPr', 'degHide') !== 'on' ? `\\sqrt[${deg}]{${sub(el, 'e')}}` : `\\sqrt{${sub(el, 'e')}}`;
    }
    case 'd': {
      const beg = prop(el, 'dPr', 'begChr') ?? '(', end = prop(el, 'dPr', 'endChr') ?? ')', sep = prop(el, 'dPr', 'sepChr') ?? '|';
      const body = kids(el).filter((c) => c.localName === 'e').map(conv).join(sep === '|' ? ' \\mid ' : ` ${text(sep)} `);
      return `\\left${LEFT[beg] ?? beg}${body}\\right${RIGHT[end] ?? end}`;
    }
    case 'nary': {
      const chr = prop(el, 'naryPr', 'chr') ?? '∫';
      const op = NARY[chr] || text(chr);
      const lo = sub(el, 'sub'), hi = sub(el, 'sup');
      return `${op}${lo ? `_{${lo}}` : ''}${hi ? `^{${hi}}` : ''} ${sub(el, 'e')}`;
    }
    case 'func': {
      const name = sub(el, 'fName').trim();
      const fn = FUNCS.has(name) ? `\\${name}` : name;
      return `${fn} ${grp(sub(el, 'e'))}`;
    }
    case 'acc': {
      const chr = prop(el, 'accPr', 'chr') ?? '̂';
      return `${ACC[chr] || '\\hat'}{${sub(el, 'e')}}`;
    }
    case 'bar': return prop(el, 'barPr', 'pos') === 'bot' ? `\\underline{${sub(el, 'e')}}` : `\\overline{${sub(el, 'e')}}`;
    case 'groupChr': {
      const chr = prop(el, 'groupChrPr', 'chr') ?? '⏟';
      const e = sub(el, 'e');
      return chr === '⏞' ? `\\overbrace{${e}}` : chr === '⏟' ? `\\underbrace{${e}}` : chr === '→' ? `\\xrightarrow{${e}}` : e;
    }
    case 'limLow': {
      const e = sub(el, 'e').trim(), lim = sub(el, 'lim');
      return /^\\?lim\s*$/.test(e) ? `\\lim_{${lim}}` : `\\underset{${lim}}{${e}}`;
    }
    case 'limUpp': return `\\overset{${sub(el, 'lim')}}{${sub(el, 'e')}}`;
    case 'm': return `\\begin{matrix}${kids(el).filter((c) => c.localName === 'mr').map((r) => kids(r).filter((c) => c.localName === 'e').map(conv).join(' & ')).join(' \\\\ ')}\\end{matrix}`;
    case 'eqArr': return `\\begin{aligned}${kids(el).filter((c) => c.localName === 'e').map(conv).join(' \\\\ ')}\\end{aligned}`;
    case 'rPr': case 'ctrlPr': case 'fPr': case 'sSupPr': case 'sSubPr': case 'sSubSupPr': case 'radPr': case 'dPr': case 'naryPr': case 'funcPr': case 'accPr': case 'barPr': case 'groupChrPr': case 'limLowPr': case 'limUppPr': case 'mPr': case 'eqArrPr': case 'boxPr': case 'borderBoxPr': case 'sPrePr': case 'oMathParaPr':
      return '';
    default: return kids(el).map(conv).join('');
  }
}

export const ommlToLatex = (el: Element) => conv(el).replace(/\s+/g, ' ').trim();
