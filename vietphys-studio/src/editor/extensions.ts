import { Extension, textInputRule, wrappingInputRule } from '@tiptap/core';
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
import { Badge, ExSolution, ExStem, VpExample, Column, Columns, FigureNode, PageBreak, QOption, QSolution, QStatement, QStem, VpBox, VpChapter, VpInstructions, VpKeys, VpLesson, VpQuestion, VpSection, VpSolutions } from './nodes.tsx';

const Real = Extension.create({ name: 'real', addProseMirrorPlugins: () => [realPlugin()] });
const Search = Extension.create({ name: 'search', addProseMirrorPlugins: () => [search()] });

// Chữ gợi ý trong khối trống.
const HINT: Record<string, string> = { qStem: 'Nội dung câu hỏi', qOption: 'Phương án', qStatement: 'Phát biểu', qSolution: 'Lời giải (không bắt buộc)', exStem: 'Đề ví dụ', exSolution: 'Lời giải của ví dụ', vpBox: 'Nội dung', doc: 'Gõ nội dung, hoặc gõ / để chèn khối' };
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
  Paragraph.extend({ group: 'block flow' }),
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
    addAttributes() { return { ...(this.parent?.() as any), center: { default: true, parseHTML: () => true, renderHTML: (a: any) => ({ 'data-center': String(a.center) }) }, look: { default: 'grid', parseHTML: (el: HTMLElement) => el.getAttribute('data-look') || 'grid', renderHTML: (a: any) => ({ 'data-look': a.look }) } }; },
  }).configure({ resizable: true }),
  TableRow, TableHeader.extend({ content: 'flow+' }), TableCell.extend({ content: 'flow+' }),
  TextAlign.configure({ types: ['paragraph', 'heading'] }),
  TextStyle, Color, FontFamily, FontSize, Highlight.configure({ multicolor: true }), Subscript, Superscript,
  Hints,
  MathInline, MathBlock, VpChapter, VpLesson, VpSection, VpInstructions, VpBox, FigureNode, VpQuestion, QStem, QOption, QStatement, QSolution,
  VpKeys, VpSolutions, PageBreak, Columns, Column, VpExample, ExStem, ExSolution, Badge, Search, TabIndent, Quotes, Real,
];
