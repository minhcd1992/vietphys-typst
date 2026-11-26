// Nút công thức (trong dòng, riêng dòng) và thao tác nhập nhanh $…$.
import { Node, mergeAttributes, InputRule } from '@tiptap/core';
import { NodeSelection, Plugin, TextSelection } from '@tiptap/pm/state';
import { convertLatexToMarkup } from 'mathlive';
import { normalizeLatex, parseMathInput, type MathAttrs } from '../math/convert.ts';

const cache = new Map<string, string>();
export function mathHtml(latex: string, display = false): string {
  const key = (display ? 'd' : 'i') + latex;
  let html = cache.get(key);
  if (html == null) {
    try { html = convertLatexToMarkup(normalizeLatex(latex), { defaultMode: display ? 'math' : 'inline-math' }); } catch { html = ''; }
    cache.set(key, html);
  }
  return html;
}

export function renderMath(el: HTMLElement, a: MathAttrs, display: boolean) {
  const latex = a.latex || '';
  if (!latex.trim()) { el.innerHTML = '<span class="math-empty">công thức</span>'; return; }
  const html = mathHtml(latex, display);
  if (html) el.innerHTML = html; else el.textContent = a.typst ?? latex;
  el.classList.toggle('math-error', /ML__error/.test(html));
}

// Nơi giao diện đăng ký hộp soạn công thức.
export const mathUi: { open: ((pos: number, dom: HTMLElement) => void) | null } = { open: null };

function mathView(display: boolean) {
  return ({ node, getPos, editor }: any) => {
    const dom = document.createElement(display ? 'div' : 'span');
    dom.className = display ? 'math-block' : 'math-inline';
    renderMath(dom, node.attrs, display);
    dom.addEventListener('mousedown', ((e: MouseEvent) => {
      if (e.button !== 0) return;
      e.preventDefault();
      const pos = getPos();
      editor.view.dispatch(editor.state.tr.setSelection(NodeSelection.create(editor.state.doc, pos)));
      editor.view.focus();
      mathUi.open?.(pos, dom);
    }) as EventListener);
    return {
      dom,
      update(next: any) { if (next.type !== node.type) return false; node = next; renderMath(dom, next.attrs, display); return true; },
      selectNode() { dom.classList.add('selected'); },
      deselectNode() { dom.classList.remove('selected'); },
      ignoreMutation: () => true,
      stopEvent: (e: Event) => e.type === 'mousedown',
    };
  };
}

const attrs = () => ({
  latex: { default: '', parseHTML: (el: HTMLElement) => el.getAttribute('data-latex') || '', renderHTML: (a: any) => ({ 'data-latex': a.latex }) },
  typst: { default: null, parseHTML: (el: HTMLElement) => el.getAttribute('data-typst'), renderHTML: (a: any) => (a.typst == null ? {} : { 'data-typst': a.typst }) },
});

export const MathInline = Node.create({
  name: 'mathInline', group: 'inline', inline: true, atom: true, selectable: true,
  addAttributes: attrs,
  parseHTML: () => [{ tag: 'span[data-math]' }],
  renderHTML: ({ HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { 'data-math': '' })],
  renderText: ({ node }) => '$' + (node.attrs.typst ?? node.attrs.latex) + '$',
  addNodeView() { return mathView(false); },
  addInputRules() {
    return [new InputRule({
      find: /(?:^|[^\\$])\$([^$\n]+)\$$/,
      handler: ({ state, range, match }) => {
        const a = parseMathInput(match[1]);
        const from = range.from + (match[0].length - match[1].length - 2);
        state.tr.replaceWith(from, range.to, this.type.create(a));
      },
    })];
  },
  addKeyboardShortcuts() {
    return {
      'Mod-m': () => (this.editor.commands as any).insertMath(),
      'Alt-=': () => (this.editor.commands as any).insertMath(),
      Enter: () => {
        const sel = this.editor.state.selection;
        if (sel instanceof NodeSelection && /^math/.test(sel.node.type.name)) {
          const dom = this.editor.view.nodeDOM(sel.from) as HTMLElement;
          mathUi.open?.(sel.from, dom);
          return true;
        }
        return false;
      },
    };
  },
  addCommands() {
    return {
      insertMath: (a: Partial<MathAttrs> = {}) => ({ tr, dispatch, editor }: any) => {
        if (!dispatch) return true;
        const node = this.type.create({ latex: '', typst: null, ...a });
        const from = tr.selection.from;
        tr.replaceSelectionWith(node, false);
        const at = [from, from + 1, tr.selection.from - 1, from - 1].find((p) => p >= 0 && p < tr.doc.content.size && tr.doc.nodeAt(p)?.type.name === 'mathInline');
        if (at == null) return false;
        tr.setSelection(a.latex ? TextSelection.create(tr.doc, at + 1) : NodeSelection.create(tr.doc, at));
        if (!a.latex) setTimeout(() => { const dom = editor.view.nodeDOM(at) as HTMLElement; if (dom) mathUi.open?.(at, dom); }, 0);
        return true;
      },
    } as any;
  },
  // Dán văn bản có $…$ hoặc \(…\): chuyển ngay thành công thức.
  addProseMirrorPlugins() {
    const type = this.type;
    return [new Plugin({
      props: {
        transformPasted(slice) {
          const walk = (frag: any): any => {
            const out: any[] = [];
            frag.forEach((n: any) => {
              if (n.isText && /\$[^$]+\$|\\\(.+?\\\)/.test(n.text)) {
                let last = 0;
                const re = /\$\$?([^$]+)\$\$?|\\\((.+?)\\\)/g;
                let m: RegExpExecArray | null;
                while ((m = re.exec(n.text))) {
                  if (m.index > last) out.push(n.cut(last, m.index));
                  out.push(type.create(parseMathInput(m[1] ?? m[2])));
                  last = m.index + m[0].length;
                }
                if (last < n.text.length) out.push(n.cut(last));
              } else out.push(n.isText || n.isAtom ? n : n.copy(walk(n.content)));
            });
            return frag.constructor.fromArray(out);
          };
          return new (slice.constructor as any)(walk(slice.content), slice.openStart, slice.openEnd);
        },
      },
    })];
  },
});

export const MathBlock = Node.create({
  name: 'mathBlock', group: 'block flow', atom: true, selectable: true, draggable: true,
  addAttributes: attrs,
  parseHTML: () => [{ tag: 'div[data-math]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-math': '' })],
  renderText: ({ node }) => '$$' + (node.attrs.typst ?? node.attrs.latex) + '$$',
  addNodeView() { return mathView(true); },
  addInputRules() {
    return [new InputRule({
      find: /^\$\$([^$\n]+)\$\$$/,
      handler: ({ state, range, match }) => {
        const $from = state.doc.resolve(range.from);
        state.tr.replaceWith($from.before(), $from.after(), this.type.create(parseMathInput(match[1])));
      },
    })];
  },
  addCommands() {
    return {
      insertMathBlock: (a: Partial<MathAttrs> = {}) => ({ commands, editor }: any) => {
        const ok = commands.insertContent({ type: 'mathBlock', attrs: { latex: '', typst: null, ...a } });
        if (ok && !a.latex) setTimeout(() => {
          const { from } = editor.state.selection;
          for (const p of [from, from - 1, from - 2]) if (p >= 0 && editor.state.doc.nodeAt(p)?.type.name === 'mathBlock') { mathUi.open?.(p, editor.view.nodeDOM(p)); break; }
        }, 0);
        return ok;
      },
    } as any;
  },
});
