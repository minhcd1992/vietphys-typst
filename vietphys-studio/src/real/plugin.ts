// Soạn trên trang thật. Mỗi khối gốc có một "lát" dọc của bản dựng Typst. Khối đang gõ, hoặc vừa sửa mà chưa dựng lại,
// hiện dạng soạn thảo; mọi khối khác chỉ giữ chỗ đúng chiều cao lát để ảnh trang thật hiện ra phía dưới.
import { Plugin, PluginKey, type EditorState, type Transaction } from '@tiptap/pm/state';
import { Decoration, DecorationSet, type EditorView } from '@tiptap/pm/view';
import type { Node } from '@tiptap/pm/model';

export interface Slice { y0: number; y1: number }
export interface RealState { enabled: boolean; editing: boolean; slices: Map<Node, Slice>; prefix: number; suffix: number; breaks: Map<Node, number>; version: number }

export const realKey = new PluginKey<RealState>('real');
export const realHooks: { onUpdate: ((view: EditorView) => void) | null; beforeUpdate: ((view: EditorView) => void) | null } = { onUpdate: null, beforeUpdate: null };

export function activeRange(state: EditorState): [number, number] | null {
  const { $from, $to } = state.selection;
  const a = $from.index(0);
  let b = $to.depth === 0 ? $to.index(0) - 1 : $to.index(0);
  if (b < a) b = a;
  return a < state.doc.childCount ? [a, Math.min(b, state.doc.childCount - 1)] : null;
}
export const isLive = (s: RealState, state: EditorState, node: Node, index: number): boolean => {
  if (!s.slices.has(node)) return true;
  if (!s.editing) return false;
  const r = activeRange(state);
  return !!r && index >= r[0] && index <= r[1];
};

function decorate(s: RealState, state: EditorState): DecorationSet {
  const out: Decoration[] = [];
  let first = true;
  state.doc.forEach((node, pos, index) => {
    if (s.enabled) {
      const slice = s.slices.get(node);
      if (slice && !isLive(s, state, node, index)) out.push(Decoration.node(pos, pos + node.nodeSize, { class: 'ph', style: `height:${(slice.y1 - slice.y0).toFixed(3)}px` }));
      else out.push(Decoration.node(pos, pos + node.nodeSize, { class: 'live' }));
    } else {
      const page = s.breaks.get(node);
      if (page && !first) out.push(Decoration.widget(pos, () => { const d = document.createElement('div'); d.className = 'page-mark'; d.contentEditable = 'false'; d.dataset.page = 'Trang ' + page; return d; }, { side: -1, key: 'pg' + page }));
    }
    first = false;
  });
  return DecorationSet.create(state.doc, out);
}

export function realPlugin() {
  return new Plugin<RealState>({
    key: realKey,
    state: {
      init: () => ({ enabled: true, editing: false, slices: new Map(), prefix: 0, suffix: 0, breaks: new Map(), version: 0 }),
      apply(tr: Transaction, s) {
        const meta = tr.getMeta(realKey);
        if (meta) return { ...s, ...meta };
        // Gõ hay di chuyển con trỏ là bắt đầu soạn.
        if (!s.editing && (tr.docChanged || tr.selectionSet) && !tr.getMeta('keepReal')) return { ...s, editing: true };
        return s;
      },
    },
    props: {
      decorations(state) { return decorate(realKey.getState(state)!, state); },
      attributes(state): Record<string, string> {
        const s = realKey.getState(state)!;
        return s.enabled ? { class: 'real-mode', style: `padding-top:${s.prefix.toFixed(3)}px;padding-bottom:${s.suffix.toFixed(3)}px` } : { class: '' };
      },
    },
    view(view) {
      realHooks.onUpdate?.(view);
      return { update: (v) => realHooks.onUpdate?.(v) };
    },
  });
}

export const setReal = (view: EditorView, patch: Partial<RealState>) => view.dispatch(view.state.tr.setMeta(realKey, patch).setMeta('addToHistory', false));
