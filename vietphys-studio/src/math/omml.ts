// LaTeX → OMML (công thức gốc của Word, sửa được trong Word) qua MathML của Temml.
import temml from 'temml';
import { normalizeLatex } from './convert.ts';

const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const NARY = /^[∑∏∐∫∬∭∮∯⋃⋂]$/;
const ACCENTS: Record<string, string> = { '→': '⃗', '⃗': '⃗', '^': '̂', 'ˆ': '̂', '‾': '̅', '¯': '̅', '―': '̅', '˙': '̇', '.': '̇', '¨': '̈', '~': '̃', '˜': '̃', '˘': '̆', 'ˇ': '̌' };
const OPEN = new Set(['(', '[', '{', '|', '⟨', '‖', '∥', '⌈', '⌊', '∣']);

function run(text: string, opts: { plain?: boolean; bold?: boolean; normal?: boolean } = {}): string {
  if (!text) return '';
  const pr = opts.normal ? '<m:nor/>' : opts.plain ? '<m:sty m:val="p"/>' : opts.bold ? '<m:sty m:val="bi"/>' : '';
  return `<m:r>${pr ? `<m:rPr>${pr}</m:rPr>` : ''}<w:rPr><w:rFonts w:ascii="Cambria Math" w:hAnsi="Cambria Math"/></w:rPr><m:t xml:space="preserve">${esc(text)}</m:t></m:r>`;
}
const e = (x: string) => `<m:e>${x}</m:e>`;
const kids = (n: Element) => [...n.children];
const txt = (n: Element) => (n.textContent || '').replace(/[⁡-⁤]/g, '');

function unwrap(n: Element): Element {
  while (n && /^(mrow|mstyle|mpadded|semantics)$/.test(n.localName) && n.children.length === 1) n = n.children[0];
  return n;
}
const isNary = (n: Element) => { const u = unwrap(n); return u && u.localName === 'mo' && NARY.test(txt(u).trim()); };

function nary(chr: string, sub: string, sup: string, body: string): string {
  const lim = /[∫∬∭∮∯]/.test(chr) ? 'subSup' : 'undOvr';
  return `<m:nary><m:naryPr><m:chr m:val="${chr}"/><m:limLoc m:val="${lim}"/>${sub ? '' : '<m:subHide m:val="1"/>'}${sup ? '' : '<m:supHide m:val="1"/>'}</m:naryPr><m:sub>${sub}</m:sub><m:sup>${sup}</m:sup>${e(body)}</m:nary>`;
}

// Dãy phần tử: ghép dấu ngoặc co giãn và toán tử có cận với phần sau nó.
function row(nodes: Element[]): string {
  let out = '';
  for (let i = 0; i < nodes.length; i++) {
    const n = nodes[i];
    if (n.localName === 'mo' && n.getAttribute('fence') === 'true' && OPEN.has(txt(n).trim()) && n.getAttribute('form') !== 'postfix') {
      let depth = 0, j = i;
      for (; j < nodes.length; j++) {
        const m = nodes[j];
        if (m.localName !== 'mo' || m.getAttribute('fence') !== 'true') continue;
        if (m.getAttribute('form') === 'postfix' || (j > i && !OPEN.has(txt(m).trim()))) { if (--depth === 0) break; } else depth++;
      }
      if (j < nodes.length && j > i) {
        out += fence(txt(n).trim(), txt(nodes[j]).trim(), row(nodes.slice(i + 1, j)));
        i = j; continue;
      }
    }
    const u = unwrap(n);
    if (/^(msub|msup|msubsup|munder|mover|munderover)$/.test(u.localName) && isNary(u.children[0])) {
      const c = kids(u);
      const chr = txt(unwrap(c[0])).trim();
      const hasSub = /sub|under/.test(u.localName), hasSup = /sup|over/.test(u.localName.replace('munder', u.localName === 'munderover' ? 'munderover' : 'munder'));
      const sub = hasSub ? conv(c[1]) : '';
      const sup = hasSup ? conv(c[hasSub ? 2 : 1]) : '';
      out += nary(chr, sub, sup, row(nodes.slice(i + 1)));
      return out;
    }
    if (isNary(n)) { out += nary(txt(unwrap(n)).trim(), '', '', row(nodes.slice(i + 1))); return out; }
    out += conv(n);
  }
  return out;
}

const fence = (l: string, r: string, body: string) =>
  `<m:d><m:dPr><m:begChr m:val="${esc(l === '.' ? '' : l)}"/><m:endChr m:val="${esc(r === '.' ? '' : r)}"/></m:dPr>${e(body)}</m:d>`;

function conv(n: Element | undefined): string {
  if (!n) return '';
  const c = kids(n);
  switch (n.localName) {
    case 'math': case 'mrow': case 'mstyle': case 'mpadded': case 'merror': case 'mtd': return row(c);
    case 'semantics': return conv(c[0]);
    case 'annotation': return '';
    case 'mi': {
      const t = txt(n);
      const plain = n.getAttribute('mathvariant') === 'normal' || t.length > 1 || /[Α-Ω∞°℃Ω]/.test(t);
      return run(t, { plain });
    }
    case 'mn': return run(txt(n), { plain: true });
    case 'mo': return run(txt(n).trim() || ' ', { plain: true });
    case 'mtext': return run(txt(n).replace(/ /g, ' '), { normal: true });
    case 'mspace': { const w = parseFloat(n.getAttribute('width') || '0'); return w > 0 ? run(w > 0.9 ? ' ' : w > 0.25 ? ' ' : ' ', { plain: true }) : ''; }
    case 'mfrac': {
      const bar = n.getAttribute('linethickness');
      return `<m:f>${bar && /^0/.test(bar) ? '<m:fPr><m:type m:val="noBar"/></m:fPr>' : ''}<m:num>${conv(c[0])}</m:num><m:den>${conv(c[1])}</m:den></m:f>`;
    }
    case 'msqrt': return `<m:rad><m:radPr><m:degHide m:val="1"/></m:radPr><m:deg/>${e(row(c))}</m:rad>`;
    case 'mroot': return `<m:rad><m:deg>${conv(c[1])}</m:deg>${e(conv(c[0]))}</m:rad>`;
    case 'msub': return `<m:sSub>${e(conv(c[0]))}<m:sub>${conv(c[1])}</m:sub></m:sSub>`;
    case 'msup': return `<m:sSup>${e(conv(c[0]))}<m:sup>${conv(c[1])}</m:sup></m:sSup>`;
    case 'msubsup': return `<m:sSubSup>${e(conv(c[0]))}<m:sub>${conv(c[1])}</m:sub><m:sup>${conv(c[2])}</m:sup></m:sSubSup>`;
    case 'mover': {
      const mark = txt(c[1]).trim();
      if (mark === '⏞') return `<m:groupChr><m:groupChrPr><m:chr m:val="⏞"/><m:pos m:val="top"/><m:vertJc m:val="bot"/></m:groupChrPr>${e(conv(c[0]))}</m:groupChr>`;
      if (/^[‾¯―_]$/.test(mark)) return `<m:bar><m:barPr><m:pos m:val="top"/></m:barPr>${e(conv(c[0]))}</m:bar>`;
      if (ACCENTS[mark]) return `<m:acc><m:accPr><m:chr m:val="${ACCENTS[mark]}"/></m:accPr>${e(conv(c[0]))}</m:acc>`;
      return `<m:limUpp>${e(conv(c[0]))}<m:lim>${conv(c[1])}</m:lim></m:limUpp>`;
    }
    case 'munder': {
      const mark = txt(c[1]).trim();
      if (mark === '⏟') return `<m:groupChr>${e(conv(c[0]))}</m:groupChr>`;
      if (/^[_‾¯]$/.test(mark)) return `<m:bar><m:barPr><m:pos m:val="bot"/></m:barPr>${e(conv(c[0]))}</m:bar>`;
      return `<m:limLow>${e(conv(c[0]))}<m:lim>${conv(c[1])}</m:lim></m:limLow>`;
    }
    case 'munderover': return `<m:limUpp>${e(`<m:limLow>${e(conv(c[0]))}<m:lim>${conv(c[1])}</m:lim></m:limLow>`)}<m:lim>${conv(c[2])}</m:lim></m:limUpp>`;
    case 'mmultiscripts': {
      const i = c.findIndex((x) => x.localName === 'mprescripts');
      const post = i < 0 ? c.slice(1) : c.slice(1, i);
      let base = conv(c[0]);
      if (post.length >= 2) base = `<m:sSubSup>${e(base)}<m:sub>${conv(post[0])}</m:sub><m:sup>${conv(post[1])}</m:sup></m:sSubSup>`;
      if (i < 0) return base;
      return `<m:sPre><m:sub>${conv(c[i + 1])}</m:sub><m:sup>${conv(c[i + 2])}</m:sup>${e(base)}</m:sPre>`;
    }
    case 'mtable': {
      const rows = c.filter((r) => r.localName === 'mtr');
      const cols = Math.max(1, ...rows.map((r) => r.children.length));
      const left = n.getAttribute('columnalign')?.includes('left') || /cases|aligned/.test(n.getAttribute('class') || '') || n.parentElement?.querySelector(':scope > mo')?.textContent?.trim() === '{';
      return `<m:m><m:mPr><m:mcs><m:mc><m:mcPr><m:count m:val="${cols}"/><m:mcJc m:val="${left ? 'left' : 'center'}"/></m:mcPr></m:mc></m:mcs></m:mPr>${rows.map((r) => `<m:mr>${kids(r).map((d) => e(row(kids(d)))).join('')}</m:mr>`).join('')}</m:m>`;
    }
    case 'menclose': return `<m:borderBox>${e(row(c))}</m:borderBox>`;
    case 'mphantom': return '';
    case 'none': case 'mprescripts': return '';
    default: return c.length ? row(c) : run(txt(n));
  }
}

export function latexToOmml(latex: string, display = false): string {
  let inner: string;
  try {
    const src = normalizeLatex(latex).replace(/\\degree(?![a-zA-Z])/g, '{\\text{°}}');
    const mathml = temml.renderToString(src, { displayMode: display, xml: true, throwOnError: true, strict: false });
    const doc = new DOMParser().parseFromString(mathml, 'application/xml');
    if (doc.querySelector('parsererror')) throw new Error('mathml');
    inner = conv(doc.documentElement);
  } catch { inner = run(latex, { normal: true }); }
  return `<m:oMath>${inner}</m:oMath>`;
}
