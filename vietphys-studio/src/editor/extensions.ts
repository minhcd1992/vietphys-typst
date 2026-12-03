import { Extension, Node, mergeAttributes, textInputRule, wrappingInputRule } from '@tiptap/core';
import StarterKit from '@tiptap/starter-kit';
import Document from '@tiptap/extension-document';
import Paragraph from '@tiptap/extension-paragraph';
import Bold from '@tiptap/extension-bold';
import Italic from '@tiptap/extension-italic';
import Strike from '@tiptap/extension-strike';
import { BulletList, ListItem, OrderedList } from '@tiptap/extension-list';
import { Table, TableCell, TableHeader, TableRow } from '@tiptap/extension-table';
import TextAlign from '@tiptap/extension-text-align';
import { Color, FontFamily, FontSize, TextStyle } from '@tiptap/extension-text-style';
import Highlight from '@tiptap/extension-highlight';
import Subscript from '@tiptap/extension-subscript';
import Superscript from '@tiptap/extension-superscript';
import { Plugin } from '@tiptap/pm/state';
import { Decoration, DecorationSet } from '@tiptap/pm/view';
import { search } from 'prosemirror-search';
import { realPlugin } from '../real/plugin.ts';
import { MathBlock, MathInline } from './math.ts';
import { WordKeys } from './keys.ts';
import { TabLayout } from './tablayout.ts';
import { TableBorderDrag } from './tableborder.ts';
import { InlineTypst } from './rawtypst.ts';
import { CaretMark } from './caret.ts';
import { FaIcon } from './faicon.ts';
import { Bibliography, Cite, RefAttrs, Xref } from './refs.ts';
import { assets } from '../store.ts';
import { Checkbox, Footnote, Toc, VpColumns, VpLandscape } from './word.tsx';
import { Badge, GroupLead, VpGroup, ExSolution, ExStem, VpExample, Column, Columns, FigureNode, PageBreak, QOption, QSolution, QStatement, QStem, VpBox, VpChapter, VpInstructions, VpKeys, VpLesson, VpQuestion, VpSection, VpSolutions } from './nodes.tsx';

// Ô bảng: màu nền, căn ngang, căn dọc (như Word: Shading, Cell Alignment).
const cellAttrs = {
  fill: { default: null, parseHTML: (el: HTMLElement) => el.getAttribute('data-fill'), renderHTML: (a: any) => (a.fill ? { 'data-fill': a.fill, style: `background-color:${a.fill}` } : {}) },
  halign: { default: null, parseHTML: (el: HTMLElement) => el.getAttribute('data-halign'), renderHTML: (a: any) => (a.halign ? { 'data-halign': a.halign, style: `text-align:${a.halign}` } : {}) },
  valign: { default: null, parseHTML: (el: HTMLElement) => el.getAttribute('data-valign'), renderHTML: (a: any) => (a.valign ? { 'data-valign': a.valign, style: `vertical-align:${a.valign === 'horizon' ? 'middle' : a.valign}` } : {}) },
  // Viền riêng của ô (bảng nhập từ Word, kiểu "cells"): chuỗi các cạnh có kẻ, t r b l; null theo kiểu của bảng.
  borders: { default: null, parseHTML: (el: HTMLElement) => el.getAttribute('data-borders'), renderHTML: (a: any) => (a.borders == null ? {} : { 'data-borders': a.borders }) },
  // Nét riêng của từng cạnh có kẻ: { t: "độ dày pt|màu|kiểu" }; không có thì nét mặc định 0,5 pt đen liền.
  pens: {
    default: null,
    parseHTML: (el: HTMLElement) => { try { return JSON.parse(el.getAttribute('data-pens') || 'null'); } catch { return null; } },
    renderHTML: (a: any) => {
      if (!a.pens || a.borders == null) return {};
      const css = (['t', 'r', 'b', 'l'] as const).filter((k) => a.pens[k] && String(a.borders).includes(k)).map((k) => {
        const [w, c, s] = String(a.pens[k]).split('|');
        const side = { t: 'top', r: 'right', b: 'bottom', l: 'left' }[k];
        return `border-${side}:${Math.max(1, Math.round(Number(w) * 1.333))}px ${s === 'dotted' ? 'dotted' : s === 'solid' ? 'solid' : 'dashed'} ${c}`;
      });
      return { 'data-pens': JSON.stringify(a.pens), ...(css.length ? { style: css.join(';') } : {}) };
    },
  },
};
const num0 = (v: string | null) => (v == null || v === '' ? null : Number(v));
const json = (name: string) => ({
  default: null,
  parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-' + name); try { return v ? JSON.parse(v) : null; } catch { return null; } },
  renderHTML: (a: any) => (a[name] == null ? {} : { ['data-' + name]: JSON.stringify(a[name]) }),
});
// Giãn/co khoảng cách kí tự (Word: Character Spacing), dạng "-0.5pt".
const Tracking = Extension.create({
  name: 'tracking',
  addGlobalAttributes: () => [{ types: ['textStyle'], attributes: { tracking: { default: null, parseHTML: (el: HTMLElement) => el.style.letterSpacing || null, renderHTML: (a: any) => (a.tracking ? { style: `letter-spacing: ${a.tracking}` } : {}) } } }],
});
// Ảnh nằm trong dòng chữ (công thức MathType, kí hiệu nhỏ từ Word): rộng, cao (pt), hạ xuống dưới đường chân chữ (pt).
const InlineImage = Node.create({
  name: 'inlineImage', group: 'inline', inline: true, atom: true, selectable: true, draggable: true,
  addAttributes: () => ({
    asset: { default: null, parseHTML: (el: HTMLElement) => el.getAttribute('data-asset'), renderHTML: (a: any) => ({ 'data-asset': a.asset }) },
    width: { default: 20, parseHTML: (el: HTMLElement) => Number(el.getAttribute('data-w')) || 20, renderHTML: (a: any) => ({ 'data-w': String(a.width) }) },
    height: { default: 12, parseHTML: (el: HTMLElement) => Number(el.getAttribute('data-h')) || 12, renderHTML: (a: any) => ({ 'data-h': String(a.height) }) },
    baseline: { default: 0, parseHTML: (el: HTMLElement) => Number(el.getAttribute('data-baseline')) || 0, renderHTML: (a: any) => ({ 'data-baseline': String(a.baseline || 0) }) },
  }),
  parseHTML: () => [{ tag: 'img[data-inline-image]' }],
  renderHTML: ({ HTMLAttributes }) => ['img', mergeAttributes(HTMLAttributes, { 'data-inline-image': '' })],
  addNodeView: () => ({ node }) => {
    const img = document.createElement('img');
    const a = node.attrs as any;
    const b64 = a.asset ? assets.get(a.asset) : null;
    img.className = 'vp-inline-img';
    if (b64) img.src = `data:${/\.jpe?g$/i.test(a.asset) ? 'image/jpeg' : /\.svg$/i.test(a.asset) ? 'image/svg+xml' : 'image/png'};base64,${b64}`;
    img.style.width = a.width + 'pt'; img.style.height = a.height + 'pt';
    img.style.verticalAlign = `${-(a.baseline || 0)}pt`;
    return { dom: img };
  },
});
// Dấu tab: đặt chữ sau nó tới điểm dừng tab kế tiếp của đoạn (như Word), xuất bằng vp-tabs.
const TabNode = Node.create({
  name: 'tab', group: 'inline', inline: true, atom: true, selectable: false,
  parseHTML: () => [{ tag: 'span[data-tab]' }],
  renderHTML: ({ HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { 'data-tab': '', class: 'vp-tab' })],
  renderText: () => '	',
});

const Real = Extension.create({ name: 'real', addProseMirrorPlugins: () => [realPlugin()] });
const Search = Extension.create({ name: 'search', addProseMirrorPlugins: () => [search()] });

// Chữ gợi ý trong khối trống.
const HINT: Record<string, string> = { qStem: 'Nội dung câu hỏi', qOption: 'Phương án', qStatement: 'Phát biểu', qSolution: 'Lời giải (không bắt buộc)', exStem: 'Đề ví dụ', exSolution: 'Lời giải của ví dụ', groupLead: 'Đoạn dẫn chung: thông tin, hình, bảng dùng cho các câu bên dưới', vpBox: 'Nội dung', doc: 'Gõ nội dung, hoặc gõ / để chèn khối' };
const Hints = Extension.create({
  name: 'hints',
  addProseMirrorPlugins: () => [new Plugin({
    props: {
      decorations(state) {
        const out: Decoration[] = [];
        state.doc.descendants((node, pos, parent) => {
          if (!node.isTextblock) return !node.isAtom;
          if (node.childCount) return false;
          const n = node.type.name;
          const text = n === 'vpSection' ? 'Tên phần' : n === 'vpInstructions' ? 'Hướng dẫn làm bài' : n === 'heading' ? 'Tiêu đề' : n === 'paragraph' && parent && parent.childCount === 1 ? HINT[parent.type.name] || '' : '';
          out.push(Decoration.node(pos, pos + node.nodeSize, { class: 'is-empty', 'data-placeholder': text }));
          return false;
        });
        return DecorationSet.create(state.doc, out);
      },
    },
  })],
});

// Ngoặc kép cong ngay khi gõ, đúng như bản dựng.
const Quotes = Extension.create({
  name: 'quotes',
  addInputRules: () => [
    textInputRule({ find: /(?:^|[\s([{“])(")$/, replace: '“' }),
    textInputRule({ find: /[^\s([{“"](")$/, replace: '”' }),
  ],
});

const TabIndent = Extension.create({
  name: 'tabIndent', priority: 10,
  addKeyboardShortcuts() { return { Tab: () => this.editor.commands.insertContent(' ') }; },
});

export const extensions = [
  StarterKit.configure({
    document: false, paragraph: false, bold: false, italic: false, strike: false, bulletList: false, orderedList: false, listItem: false, codeBlock: false, code: false, blockquote: false,
    heading: { levels: [1, 2, 3, 4] }, link: { openOnClick: false }, dropcursor: { width: 3, color: '#c09153' }, trailingNode: { node: 'paragraph' } as any,
  }),
  Document.extend({ content: 'block+' }),
  // Không tự đổi *chữ*, _chữ_, ~~chữ~~ khi gõ: như Word, dấu gõ ra là dấu.
  Bold.extend({ addInputRules: () => [], addPasteRules: () => [] }), Italic.extend({ addInputRules: () => [], addPasteRules: () => [] }), Strike.extend({ addInputRules: () => [], addPasteRules: () => [] }),
  // Thụt lề đoạn (cm), chỉnh bằng thước: trái, phải, dòng đầu (âm là thụt treo; null theo mặc định của tài liệu).
  Paragraph.extend({
    group: 'block flow',
    addAttributes() {
      const num = (name: string) => ({
        default: null,
        parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-' + name); return v == null || v === '' ? null : Number(v); },
        renderHTML: (a: any) => (a[name] == null ? {} : { ['data-' + name]: String(a[name]) }),
      });
      // Thêm: khoảng cách trước/sau đoạn (pt), giãn dòng (em giữa hai dòng), chữ hoa đầu đoạn (số dòng).
      return { ...(this.parent?.() as any), indentLeft: num('indentLeft'), indentRight: num('indentRight'), indentFirst: num('indentFirst'), spaceBefore: num('spaceBefore'), spaceAfter: num('spaceAfter'), leading: num('leading'), tabs: json('tabs'), dropcap: { ...num('dropcap'), keepOnSplit: false } }; // Enter sang đoạn mới không mang chữ hoa đầu đoạn
    },
    renderHTML({ node, HTMLAttributes }) {
      const a = node.attrs, css: string[] = [];
      // --ind-l, --ind-r: để nền trắng của khối đang gõ (trang thật) vẫn phủ kín từ mép giấy.
      if (a.indentLeft) css.push(`margin-left:${a.indentLeft}cm`, `--ind-l:${a.indentLeft}cm`);
      if (a.indentRight) css.push(`margin-right:${a.indentRight}cm`, `--ind-r:${a.indentRight}cm`);
      if (a.indentFirst != null) css.push(`text-indent:${a.indentFirst}cm`);
      if (a.spaceBefore != null) css.push(`margin-top:${a.spaceBefore}pt`);
      if (a.spaceAfter != null) css.push(`margin-bottom:${a.spaceAfter}pt`);
      // Cùng quy đổi với cả trang (App: 0,72 + leading): khoảng giữa hai dòng của Typst cộng chiều cao chữ hoa.
      if (a.leading != null) css.push(`line-height:${0.72 + Number(a.leading)}`);
      if (a.dropcap) css.push(`--drop:${a.dropcap}`);
      const style = [HTMLAttributes.style, ...css].filter(Boolean).join(';');
      return ['p', { ...HTMLAttributes, ...(style ? { style } : {}) }, 0];
    },
  }),
  BulletList.extend({ group: 'block flow list' }),
  OrderedList.extend({
    addInputRules() { return [wrappingInputRule({ find: /^1[.)]\s$/, type: this.type })]; },
    group: 'block flow list',
    addAttributes() {
      return { ...(this.parent?.() as any), style: { default: '1.', parseHTML: (el: HTMLElement) => el.getAttribute('data-style') || '1.', renderHTML: (a: any) => ({ 'data-style': a.style }) } };
    },
  }),
  ListItem.extend({ content: 'paragraph flow*' }),
  Table.extend({
    group: 'block flow',
    addAttributes() { return { ...(this.parent?.() as any), center: { default: true, parseHTML: () => true, renderHTML: (a: any) => ({ 'data-center': String(a.center) }) }, look: { default: 'grid', parseHTML: (el: HTMLElement) => el.getAttribute('data-look') || 'grid', renderHTML: (a: any) => ({ 'data-look': a.look }) },
      // Lặp hàng tiêu đề khi bảng sang trang; không tách một hàng qua hai trang.
      repeatHeader: { default: true, renderHTML: () => ({}) }, keepRows: { default: false, renderHTML: () => ({}) },
      // Bảng từ Word: độ rộng cột tuyệt đối, lề ô [ngang, dọc] (cm), thụt trái (cm), vị trí (center/right).
      fixed: { default: false, parseHTML: (el: HTMLElement) => el.getAttribute('data-fixed') === 'true', renderHTML: (a: any) => (a.fixed ? { 'data-fixed': 'true' } : {}) },
      pad: json('pad'), place: json('place'),
      // Lề trái của bảng so với vùng chữ (cm, âm: bảng rộng hơn trang chữ lùi ra lề như Word).
      indent: { default: null, parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-indent'); return v ? Number(v) : null; }, renderHTML: (a: any) => (a.indent ? { 'data-indent': String(a.indent), style: `margin-left:${a.indent}cm` } : {}) } }; },
  // cellMinWidth nhỏ: bảng Word có cột lưới rất hẹp (có cột 0,05 cm); ép bề rộng tối thiểu làm bảng phình tràn lề.
  }).configure({ resizable: true, cellMinWidth: 1 }),
  TableRow.extend({ addAttributes() { return { ...(this.parent?.() as any),
    minHeight: { default: null, parseHTML: (el: HTMLElement) => num0(el.getAttribute('data-min-height')), renderHTML: (a: any) => (a.minHeight ? { 'data-min-height': String(a.minHeight), style: `height:${a.minHeight}cm` } : {}) },
    cantSplit: { default: null, parseHTML: (el: HTMLElement) => el.hasAttribute('data-cant-split') ? el.getAttribute('data-cant-split') === 'true' : null, renderHTML: (a: any) => (a.cantSplit == null ? {} : { 'data-cant-split': String(a.cantSplit) }) },
  }; } }),
  TabNode, TabLayout, TableBorderDrag, Tracking, InlineImage, InlineTypst, FaIcon, CaretMark, RefAttrs, Xref, Cite, Bibliography, TableHeader.extend({ content: 'flow+', addAttributes() { return { ...(this.parent?.() as any), ...cellAttrs }; } }), TableCell.extend({ content: 'flow+', addAttributes() { return { ...(this.parent?.() as any), ...cellAttrs }; } }),
  TextAlign.configure({ types: ['paragraph', 'heading'] }),
  TextStyle, Color, FontFamily, FontSize, Highlight.configure({ multicolor: true }), Subscript, Superscript,
  Hints,
  MathInline, MathBlock, VpChapter, VpLesson, VpSection, VpInstructions, VpBox, FigureNode, VpQuestion, QStem, QOption, QStatement, QSolution,
  Checkbox, Footnote, Toc, VpColumns, VpLandscape,
  VpGroup, GroupLead, VpKeys, VpSolutions, PageBreak, Columns, Column, VpExample, ExStem, ExSolution, Badge, Search, TabIndent, Quotes, Real, WordKeys,
];
