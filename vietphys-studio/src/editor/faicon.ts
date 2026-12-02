// Biểu tượng Font Awesome trong dòng (gói fontawesome đi kèm vietphys): khung soạn vẽ bằng chính font Font Awesome 7,
// xuất Typst #fa-icon("tên", solid: …, fill: …, size: …). Nhấp đúp để đổi biểu tượng.
import { Node, mergeAttributes } from '@tiptap/core';

export interface FaAttrs { name: string; cp: string; style: 's' | 'r' | 'b'; color: string | null; size: number | null }
export const faChar = (cp: string) => { try { return String.fromCodePoint(parseInt(cp, 16)); } catch { return '?'; } };
export const faUi: { open: ((pos: number | null, a?: FaAttrs) => void) | null } = { open: null };

const plain = (keys: Record<string, any>) => Object.fromEntries(Object.entries(keys).map(([k, d]) => [k, {
  default: d,
  parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-' + k); return v == null ? d : k === 'size' ? Number(v) || null : v; },
  renderHTML: (a: any) => (a[k] == null ? {} : { ['data-' + k]: String(a[k]) }),
}]));

export const FaIcon = Node.create({
  name: 'faIcon', group: 'inline', inline: true, atom: true, selectable: true,
  addAttributes: () => plain({ name: 'star', cp: 'f005', style: 's', color: null, size: null }),
  parseHTML: () => [{ tag: 'i[data-fa]' }],
  renderHTML: ({ HTMLAttributes }) => ['i', mergeAttributes(HTMLAttributes, { 'data-fa': '' })],
  renderText: ({ node }) => faChar(node.attrs.cp),
  addNodeView() {
    return ({ node, getPos }: any) => {
      const dom = document.createElement('i');
      const paint = (n: any) => {
        const a = n.attrs as FaAttrs;
        dom.className = 'vp-fa fa-' + a.style;
        dom.textContent = faChar(a.cp);
        dom.title = a.name + ' (nhấp đúp để đổi)';
        dom.style.color = a.color || '';
        dom.style.fontSize = a.size ? a.size + 'pt' : '';
      };
      paint(node);
      dom.addEventListener('dblclick', (e) => { e.preventDefault(); faUi.open?.(getPos(), { ...(node.attrs as FaAttrs) }); });
      return {
        dom,
        update(next: any) { if (next.type !== node.type) return false; node = next; paint(next); return true; },
        selectNode() { dom.classList.add('ProseMirror-selectednode'); },
        deselectNode() { dom.classList.remove('ProseMirror-selectednode'); },
        ignoreMutation: () => true,
      };
    };
  },
});

export const faTypst = (a: FaAttrs) => `#fa-icon(${JSON.stringify(a.name)}${a.style === 's' ? ', solid: true' : ''}${a.color ? `, fill: rgb(${JSON.stringify(a.color)})` : ''}${a.size ? `, size: ${a.size}pt` : ''})`;
