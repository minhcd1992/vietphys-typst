/* Lightweight preview of Typst markup/math labels on the canvas
 * ($alpha_0^2$ → α₀² style segments). Typst itself does the real typesetting. */

export interface Seg {
  text: string;
  kind: 'normal' | 'sub' | 'sup';
  math: boolean;
  vector?: boolean;
  bold?: boolean;
}

const SYM: Record<string, string> = {
  alpha: 'α', beta: 'β', gamma: 'γ', delta: 'δ', epsilon: 'ε', zeta: 'ζ', eta: 'η', theta: 'θ',
  iota: 'ι', kappa: 'κ', lambda: 'λ', mu: 'μ', nu: 'ν', xi: 'ξ', omicron: 'ο', pi: 'π', rho: 'ρ',
  sigma: 'σ', tau: 'τ', upsilon: 'υ', phi: 'φ', chi: 'χ', psi: 'ψ', omega: 'ω',
  Gamma: 'Γ', Delta: 'Δ', Theta: 'Θ', Lambda: 'Λ', Xi: 'Ξ', Pi: 'Π', Sigma: 'Σ', Phi: 'Φ',
  Psi: 'Ψ', Omega: 'Ω', 'phi.alt': 'ϕ', 'epsilon.alt': 'ϵ', 'theta.alt': 'ϑ',
  'dot.o': '⊙', 'dot.circle': '⊙', 'times.o': '⊗', 'times.circle': '⊗', 'plus.o': '⊕',
  'plus.minus': '±', 'minus.plus': '∓', times: '×', 'dot.op': '·', dot: '·', degree: '°',
  infinity: '∞', oo: '∞', 'arrow.r': '→', 'arrow.l': '←', 'arrow.t': '↑', 'arrow.b': '↓',
  'arrow.r.double': '⇒', approx: '≈', 'eq.not': '≠', 'lt.eq': '≤', 'gt.eq': '≥', 'perp': '⊥',
  parallel: '∥', angle: '∠', triangle: '△', 'in': '∈', sum: 'Σ', integral: '∫', 'partial': '∂',
  nabla: '∇', ell: 'ℓ', hbar: 'ℏ', 'quote.angle.l': '‹',
};

const SUP: Record<string, string> = {
  '0': '⁰', '1': '¹', '2': '²', '3': '³', '4': '⁴', '5': '⁵', '6': '⁶', '7': '⁷', '8': '⁸', '9': '⁹',
  '+': '⁺', '-': '⁻', n: 'ⁿ', i: 'ⁱ',
};

function convertMath(src: string): Seg[] {
  // strings "..." → upright text
  let s = src.replace(/"([^"]*)"/g, (_, t: string) => `\u0001${t}\u0002`);
  s = s.replace(/sqrt\(([^()]*)\)/g, '√($1)');
  // symbols (longest names first)
  const names = Object.keys(SYM).sort((a, b) => b.length - a.length);
  for (const n of names) {
    const re = new RegExp(`(?<![A-Za-z.])${n.replace(/\./g, '\\.')}(?![A-Za-z])`, 'g');
    s = s.replace(re, SYM[n]);
  }
  // Vector accents in physics labels, e.g. arrow(v)_0 and arrow(Delta r).
  s = s.replace(/arrow\(([^()]*)\)/g, (_, body: string) => `\ue000${body}\ue001`);
  s = s.replace(/\u0001|\u0002/g, '');
  s = s.replace(/\s+/g, ' ').replace(/ ?([_^]) ?/g, '$1').trim();

  const segs: Seg[] = [];
  let buf = '';
  let vector = false;
  const flush = () => {
    if (buf) segs.push({ text: buf, kind: 'normal', math: true, ...(vector ? { vector: true } : {}) });
    buf = '';
  };
  for (let i = 0; i < s.length; i++) {
    const ch = s[i];
    if (ch === '\ue000' || ch === '\ue001') { flush(); vector = ch === '\ue000'; continue; }
    if ((ch === '_' || ch === '^') && i + 1 < s.length) {
      let tok = '';
      let j = i + 1;
      if (s[j] === '(') {
        let depth = 0;
        for (; j < s.length; j++) {
          if (s[j] === '(') depth++;
          else if (s[j] === ')') {
            depth--;
            if (depth === 0) break;
          }
          tok += s[j];
        }
        tok = tok.slice(1);
      } else {
        const m = /^[A-Za-z0-9]+|^./u.exec(s.slice(j));
        tok = m ? m[0] : '';
        j += tok.length - 1;
      }
      flush();
      if (ch === '^' && [...tok].every((c) => SUP[c])) buf = [...tok].map((c) => SUP[c]).join('');
      else segs.push({ text: tok, kind: ch === '_' ? 'sub' : 'sup', math: true });
      if (buf) flush();
      i = j;
      continue;
    }
    buf += ch;
  }
  flush();
  return segs;
}

/** Preview Typst strong markup without changing the source used for export. */
export function labelSegments(text: string): Seg[] {
  const out: Seg[] = [];
  const word = (s: string) => /[\p{L}\p{N}]/u.test(s);
  const closing = (src: string, from: number, mark: string): number => {
    for (let i = from; i < src.length; i++) {
      if (src[i] === '\\') { i++; continue; }
      if (mark === '*' && src[i] === '$') {
        const end = closing(src, i + 1, '$');
        if (end >= 0) { i = end; continue; }
      }
      if (src[i] === mark && (mark !== '*' || (!/\s/.test(src[i - 1]) && !(word(src[i - 1]) && word(src[i + 1] || ''))))) return i;
    }
    return -1;
  };
  const parse = (src: string, bold = false) => {
    let buf = '';
    const add = (segs: Seg[]) => out.push(...segs.map(s => bold ? { ...s, bold: true } : s));
    const flush = () => { if (buf) add([{ text: buf, kind: 'normal', math: false }]); buf = ''; };
    for (let i = 0; i < src.length; i++) {
      if (src[i] === '\\' && /[*$\\]/.test(src[i + 1] || '')) { buf += src[++i]; continue; }
      if (src[i] === '$') {
        const end = closing(src, i + 1, '$');
        if (end >= 0) { flush(); add(convertMath(src.slice(i + 1, end))); i = end; continue; }
      }
      if (!bold && src[i] === '*' && src[i + 1] && !/\s/.test(src[i + 1]) && !(word(src[i - 1] || '') && word(src[i + 1]))) {
        const end = closing(src, i + 1, '*');
        if (end > i + 1) { flush(); parse(src.slice(i + 1, end), true); i = end; continue; }
      }
      buf += src[i];
    }
    flush();
  };
  parse(text);
  return out;
}

/** Approximate rendered width in em. */
export function labelWidthEm(text: string): number {
  const segs = labelSegments(text);
  let w = 0;
  for (const s of segs) w += [...s.text].length * (s.kind === 'normal' ? 0.55 : 0.4);
  return Math.max(w, 0.4);
}
