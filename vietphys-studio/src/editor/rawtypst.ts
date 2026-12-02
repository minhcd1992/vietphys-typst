// Mã Typst trong dòng giữ nguyên từ tệp .typ gốc (hàm tự định nghĩa, #text(fill: màu-riêng)[…], @tham-chiếu…):
// xuất lại đúng từng chữ để bản dựng giống tệp gốc; khung soạn hiện phần chữ bên trong, sửa mã ở bảng Thuộc tính.
import { Node, mergeAttributes } from '@tiptap/core';

// Chữ hiển thị: nội dung trong [...] cuối cùng, hoặc chuỗi "…", hoặc chính đoạn mã.
export function inlineTypstText(code: string): string {
  const c = String(code || '').trim();
  if (/^#h\(/.test(c)) return ' ';
  if (/^@/.test(c)) return c.slice(1);
  const br = c.lastIndexOf(']'), open = br > 0 ? c.lastIndexOf('[', br) : -1;
  if (open >= 0) return c.slice(open + 1, br).replace(/\\(.)/g, '$1').replace(/[*_]/g, '').replace(/#\w[\w.-]*(\([^)]*\))?/g, '').replace(/\$/g, '').trim() || c;
  const s = /"([^"]*)"/.exec(c);
  return s ? s[1] : c;
}

export const InlineTypst = Node.create({
  name: 'inlineTypst', group: 'inline', inline: true, atom: true, selectable: true,
  addAttributes: () => ({ code: { default: '', parseHTML: (el: HTMLElement) => el.getAttribute('data-code') || '', renderHTML: (a: any) => ({ 'data-code': a.code }) } }),
  parseHTML: () => [{ tag: 'span[data-itypst]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { 'data-itypst': '', class: 'vp-itypst', title: 'Mã Typst: ' + node.attrs.code + '\n(chọn rồi sửa ở bảng Thuộc tính)' }), inlineTypstText(node.attrs.code)],
});
