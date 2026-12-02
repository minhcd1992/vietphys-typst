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

// Phím gõ trong khoảnh khắc hộp công thức đang mở (gõ nhanh "$$F=ma", "$x$"): giữ lại rồi chuyển vào hộp,
// không để rơi ra tài liệu. Tự hết hạn sau 1,5 giây phòng khi hộp không mở.
export const mathPending = { until: 0, buf: '' };
// Bắt phím ngay ở sự kiện keydown (trước bộ tự đổi khi gõ của trình soạn) trong lúc chờ; hộp mở thì phím vào hộp.
const capture = (e: KeyboardEvent) => {
  if (Date.now() >= mathPending.until || e.ctrlKey || e.metaKey || e.altKey || e.isComposing) return;
  // Phím vào trình soạn, hoặc rơi ra ngoài (body) trong lúc hộp công thức đóng/mở lại.
  const t = e.target as HTMLElement;
  if (!(t === document.body || t?.closest?.('.ProseMirror') || (t?.closest?.('.math-editor') && !t.isConnected))) return;
  if (e.key.length === 1) mathPending.buf += e.key;
  else if (e.key === 'Enter') mathPending.buf += '\n';
  else if (e.key === 'Backspace') mathPending.buf = mathPending.buf.slice(0, -1);
  else return;
  e.preventDefault(); e.stopPropagation();
};
let hooked = false;
export const startPending = () => {
  mathPending.until = Date.now() + 1500; mathPending.buf = '';
  if (!hooked) { hooked = true; window.addEventListener('keydown', capture, true); }
};
// Kéo dài thời gian giữ phím mà không xóa phần đã giữ (khi hộp đóng rồi mở lại ở chỗ mới).
export const extendPending = () => { if (Date.now() >= mathPending.until) mathPending.buf = ''; mathPending.until = Date.now() + 1500; if (!hooked) { hooked = true; window.addEventListener('keydown', capture, true); } };
export const takePending =(): string => { const b = Date.now() < mathPending.until ? mathPending.buf : ''; mathPending.until = 0; mathPending.buf = ''; return b; };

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
    const type = this.type;
    return [new InputRule({
      // Gõ một dấu $ (đầu dòng hoặc sau khoảng trắng, ngoặc) là vào ô công thức ngay; gõ $ hoặc Enter để ra.
      find: /(?:^|[\s([{“"'])\$$/,
      handler: ({ state, range }) => {
        // Đặt ô công thức tại con trỏ; tùy đường nhập, dấu $ vừa gõ có thể đã vào tài liệu: thay luôn dấu đó.
        const tr = state.tr;
        const typed = range.to > 0 && tr.doc.textBetween(Math.max(0, range.to - 1), range.to) === '$';
        const at = typed ? range.to - 1 : range.to;
        tr.replaceWith(at, typed ? range.to : at, type.create({ latex: '', typst: null }));
        state.tr.setSelection(NodeSelection.create(state.tr.doc, at));
        startPending();
        setTimeout(() => { const v = (this.editor as any).view; const dom = v.nodeDOM(at); if (dom && v.state.doc.nodeAt(at)?.type === type) mathUi.open?.(at, dom); }, 0);
      },
    })];
    // (Quy tắc cũ "gõ $…$ rồi đổi" đã bỏ: dấu $ đầu tiên mở ô ngay; quy tắc cũ còn đọc nhầm công thức có sẵn
    // trong đoạn — được tính như chữ "$…$" — nên thay sai vùng chữ.)
  },
  addKeyboardShortcuts() {
    return {
      'Mod-m': () => (this.editor.commands as any).insertMath(),
      'Mod-Shift-m': () => (this.editor.commands as any).insertMathBlock(),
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
        // Đang bôi đen chữ trong một đoạn: chữ đó thành công thức (vd "v = s/t", "\\frac{1}{2}mv^2").
        const sel = tr.selection;
        if (!a.latex && !sel.empty && sel.$from.parent === sel.$to.parent && sel.$from.parent.isTextblock) {
          const text = tr.doc.textBetween(sel.from, sel.to, ' ').trim().replace(/^\$+|\$+$/g, '');
          if (text) a = { ...parseMathInput(text), ...{ keepOpen: true } } as any;
        }
        const keep = (a as any).keepOpen; delete (a as any).keepOpen;
        const node = this.type.create({ latex: '', typst: null, ...a });
        const from = tr.selection.from;
        tr.replaceSelectionWith(node, false);
        const at = [from, from + 1, tr.selection.from - 1, from - 1].find((p) => p >= 0 && p < tr.doc.content.size && tr.doc.nodeAt(p)?.type.name === 'mathInline');
        if (at == null) return false;
        tr.setSelection(a.latex && !keep ? TextSelection.create(tr.doc, at + 1) : NodeSelection.create(tr.doc, at));
        if (!a.latex || keep) startPending();
        if (!a.latex || keep) setTimeout(() => { const dom = editor.view.nodeDOM(at) as HTMLElement; if (dom) mathUi.open?.(at, dom); }, 0);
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
        if (ok && !a.latex) startPending();
        if (ok && !a.latex) setTimeout(() => {
          const { from } = editor.state.selection;
          for (const p of [from, from - 1, from - 2]) if (p >= 0 && editor.state.doc.nodeAt(p)?.type.name === 'mathBlock') { mathUi.open?.(p, editor.view.nodeDOM(p)); break; }
        }, 0);
        return ok;
      },
    } as any;
  },
});
