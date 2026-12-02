// Tính năng kiểu Word: ô đánh dấu, chú thích chân trang, mục lục, chia cột văn bản, trang ngang.
// Mỗi khối xuất ra đúng một hàm của gói vietphys (vp-checkbox, vp-columns, vp-landscape…) hoặc của Typst (footnote, outline).
import { Node, mergeAttributes } from '@tiptap/core';
import { NodeViewContent, NodeViewWrapper, ReactNodeViewRenderer, type NodeViewProps } from '@tiptap/react';

const attr = (defs: Record<string, any>) => Object.fromEntries(Object.entries(defs).map(([k, d]) => [k, {
  default: d,
  parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-' + k.toLowerCase()); if (v == null) return d; try { return JSON.parse(v); } catch { return v; } },
  renderHTML: (a: any) => ({ ['data-' + k.toLowerCase()]: JSON.stringify(a[k]) }),
}]));

// ---------- Ô đánh dấu trong dòng (☐ / ☑), bấm để đổi ----------
export const Checkbox = Node.create({
  name: 'checkbox', group: 'inline', inline: true, atom: true, selectable: false,
  addAttributes: () => attr({ checked: false }),
  parseHTML: () => [{ tag: 'span[data-checkbox]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { 'data-checkbox': '', class: 'vp-check' + (node.attrs.checked ? ' on' : '') })],
  renderText: ({ node }) => (node.attrs.checked ? '☑' : '☐'),
  addNodeView() {
    return ({ node, getPos, editor }: any) => {
      const dom = document.createElement('span');
      dom.contentEditable = 'false';
      const paint = (n: any) => { dom.className = 'vp-check' + (n.attrs.checked ? ' on' : ''); dom.textContent = n.attrs.checked ? '✓' : ''; dom.title = 'Bấm để đánh dấu / bỏ đánh dấu'; };
      paint(node);
      dom.addEventListener('mousedown', (e) => {
        e.preventDefault();
        const pos = getPos(), n = editor.state.doc.nodeAt(pos);
        if (n) editor.view.dispatch(editor.state.tr.setNodeMarkup(pos, undefined, { ...n.attrs, checked: !n.attrs.checked }));
      });
      return { dom, update(n: any) { if (n.type.name !== 'checkbox') return false; paint(n); return true; } };
    };
  },
});

// ---------- Chú thích chân trang: số chỉ trên dòng, nội dung sửa ở bảng Thuộc tính ----------
export const Footnote = Node.create({
  name: 'footnote', group: 'inline', inline: true, atom: true, selectable: true,
  addAttributes: () => attr({ text: '' }),
  parseHTML: () => [{ tag: 'sup[data-footnote]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['sup', mergeAttributes(HTMLAttributes, { 'data-footnote': '', class: 'vp-fn', title: node.attrs.text || 'Chú thích chân trang (sửa ở bảng Thuộc tính)' })],
  renderText: ({ node }) => ` [${node.attrs.text}]`,
});

// ---------- Mục lục ----------
export const Toc = Node.create({
  name: 'toc', group: 'block', atom: true, draggable: true,
  // book: mục lục kiểu sách của gói (vp-book-outline: chương, bài), subtitle: dòng phụ dưới tiêu đề.
  addAttributes: () => attr({ title: 'Mục lục', depth: 3, book: false, subtitle: '' }),
  parseHTML: () => [{ tag: 'div[data-toc]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-toc': '', class: 'vp-toc', 'data-head': node.attrs.target ? 'DANH MỤC' : 'MỤC LỤC' }),
    (node.attrs.title || 'Mục lục') + ': tự cập nhật theo ' + (({ image: 'các hình có chú thích', table: 'các bảng có chú thích', equation: 'các công thức riêng dòng' } as Record<string, string>)[node.attrs.target || ''] || 'các tiêu đề') + ' khi xuất bản'],
  addNodeView() { return ReactNodeViewRenderer(TocView); },
});

// Mục lục hiện ngay các mục sẽ có (như Word); số trang chỉ có khi dựng nên ghi "…".
function TocView({ node, editor, selected }: NodeViewProps) {
  const a: any = node.attrs;
  const items: { level: number; text: string }[] = [];
  let fig = 0, tab = 0, eq = 0;
  editor.state.doc.descendants((n) => {
    const t = n.type.name, x: any = n.attrs;
    if (!a.target) {
      if (t === 'vpChapter') items.push({ level: 1, text: `CHƯƠNG ${x.num || ''}. ${x.title || ''}` });
      else if (t === 'vpLesson') items.push({ level: a.book ? 2 : 1, text: `${x.tabText || 'BÀI'} ${x.num || ''}. ${x.title || ''}` });
      else if (t === 'heading' && !a.book && x.level <= (Number(a.depth) || 3)) items.push({ level: x.level, text: n.textContent });
    } else if (a.target === 'image' && t === 'figure' && x.caption) items.push({ level: 1, text: `Hình ${++fig}: ${x.caption}` });
    else if (a.target === 'table' && t === 'table' && x.caption) items.push({ level: 1, text: `Bảng ${++tab}: ${x.caption}` });
    else if (a.target === 'equation' && t === 'mathBlock') items.push({ level: 1, text: `(${++eq}) ${x.latex || x.typst || ''}` });
    return t !== 'table';
  });
  return (
    <NodeViewWrapper className={'vp-toc-view' + (selected ? ' selected' : '')} data-drag-handle title="Tự cập nhật khi xuất bản; chọn khối để chỉnh ở bảng Thuộc tính">
      <div className="vp-toc-title">{a.title || (a.target ? 'Danh mục' : 'Mục lục')}{a.book && a.subtitle ? <small>{a.subtitle}</small> : null}</div>
      {items.length ? items.slice(0, 60).map((it, i) => <div key={i} className={'vp-toc-row lv' + it.level}><span>{it.text}</span><i /><em>…</em></div>)
        : <div className="vp-toc-empty">{a.target ? 'Chưa có mục nào (cần hình/bảng có chú thích).' : 'Chưa có tiêu đề nào — thêm Mục 1, Mục 2… hoặc chương, bài.'}</div>}
      {items.length > 60 && <div className="vp-toc-empty">… và {items.length - 60} mục nữa</div>}
    </NodeViewWrapper>
  );
}

// ---------- Chia cột văn bản, trang ngang (chứa các khối khác) ----------
function SectionView({ node, updateAttributes, editor, getPos }: NodeViewProps) {
  const cols = node.type.name === 'vpColumns';
  const unwrap = () => {
    const pos = getPos() as number;
    editor.view.dispatch(editor.state.tr.replaceWith(pos, pos + node.nodeSize, node.content));
  };
  return (
    <NodeViewWrapper className={cols ? 'vp-cols' : 'vp-landscape'} style={cols ? { '--cols': node.attrs.count } as any : undefined}>
      <div className="sec-bar" contentEditable={false}>
        <b>{cols ? 'Chia cột' : 'Trang nằm ngang'}</b>
        {cols && <select value={node.attrs.count} onChange={(e) => updateAttributes({ count: Number(e.target.value) })}>{[2, 3, 4].map((n) => <option key={n} value={n}>{n} cột</option>)}</select>}
        <span className="spacer" />
        <button onMouseDown={(e) => e.preventDefault()} onClick={unwrap} title="Bỏ khung, giữ nội dung">Bỏ {cols ? 'chia cột' : 'trang ngang'}</button>
      </div>
      <NodeViewContent className="sec-body" />
    </NodeViewWrapper>
  );
}
export const VpColumns = Node.create({
  name: 'vpColumns', group: 'block', content: 'block+', defining: true, isolating: true,
  addAttributes: () => attr({ count: 2 }),
  parseHTML: () => [{ tag: 'div[data-vp-columns]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-columns': '' }), 0],
  addNodeView() { return ReactNodeViewRenderer(SectionView); },
});
export const VpLandscape = Node.create({
  name: 'vpLandscape', group: 'block', content: 'block+', defining: true, isolating: true,
  parseHTML: () => [{ tag: 'div[data-vp-landscape]' }],
  renderHTML: ({ HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-vp-landscape': '' }), 0],
  addNodeView() { return ReactNodeViewRenderer(SectionView); },
});
