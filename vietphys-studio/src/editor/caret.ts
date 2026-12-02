// Đánh dấu các khối đang chứa con trỏ (class "has-caret") để thanh công cụ của khối chỉ hiện khi đang soạn khối đó,
// không bật lên mỗi lần rê chuột ngang qua (rê chuột mới hiện là tùy chọn ở thẻ Xem).
import { Extension } from '@tiptap/core';
import { NodeSelection, Plugin, PluginKey } from '@tiptap/pm/state';
import type { EditorView } from '@tiptap/pm/view';

function targets(view: EditorView): HTMLElement[] {
  const out: HTMLElement[] = [];
  const { selection } = view.state;
  const add = (pos: number) => {
    const dom = view.nodeDOM(pos) as HTMLElement | null;
    // Chỉ khối dựng bằng React (câu hỏi, hộp, hình, ví dụ…): đổi class phần tử bên trong lớp .react-renderer không làm
    // ProseMirror đọc lại DOM; đổi class trên phần tử ProseMirror tự vẽ sẽ khiến nó vẽ lại không dứt.
    if (!dom || dom.nodeType !== 1 || !dom.classList.contains('react-renderer') || !dom.firstElementChild) return;
    out.push(dom.firstElementChild as HTMLElement);
  };
  if (selection instanceof NodeSelection) add(selection.from);
  const $f = selection.$from;
  for (let d = $f.depth; d > 0; d--) { try { add($f.before(d)); } catch { /* ngoài tài liệu */ } }
  return out;
}

export const CaretMark = Extension.create({
  name: 'caretMark',
  addProseMirrorPlugins: () => [new Plugin({
    key: new PluginKey('caretMark'),
    view: () => {
      let marked: HTMLElement[] = [];
      const run = (view: EditorView) => {
        const next = view.hasFocus() || view.state.selection instanceof NodeSelection ? targets(view) : [];
        for (const el of marked) if (!next.includes(el)) el.classList.remove('has-caret');
        for (const el of next) el.classList.add('has-caret');
        marked = next;
      };
      return {
        update: (view) => run(view),
        destroy: () => { for (const el of marked) el.classList.remove('has-caret'); marked = []; },
      };
    },
    props: {
      handleDOMEvents: {
        focus: (view) => { setTimeout(() => view.dispatch(view.state.tr.setMeta('caretMark', 1)), 0); return false; },
        blur: (view) => { setTimeout(() => { if (!view.isDestroyed) view.dispatch(view.state.tr.setMeta('caretMark', 1)); }, 0); return false; },
      },
    },
  })],
});
