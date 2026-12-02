// Tham chiếu như thẻ References của Word, dựng bằng tính năng của Typst:
// nhãn (label) trên tiêu đề, hình, bảng, công thức → tham chiếu chéo #ref(<nhãn>) tự đánh số "Hình 2", "Mục 1.3";
// trích dẫn #cite(<khoá>) + tài liệu tham khảo #bibliography("x.bib", style: …) theo APA, IEEE, Chicago…
import { Extension, Node, mergeAttributes } from '@tiptap/core';
import type { Node as PMNode } from '@tiptap/pm/model';
import { Plugin, PluginKey } from '@tiptap/pm/state';
import { Decoration, DecorationSet } from '@tiptap/pm/view';
import { assets } from '../store.ts';

const plain = (a: Record<string, any>, keys: string[]) => Object.fromEntries(keys.map((k) => [k, { default: a[k] ?? null, parseHTML: (el: HTMLElement) => { const v = el.getAttribute('data-' + k); try { return v == null ? a[k] ?? null : JSON.parse(v); } catch { return v; } }, renderHTML: (x: any) => (x[k] == null ? {} : { ['data-' + k]: typeof x[k] === 'string' ? x[k] : JSON.stringify(x[k]) }) }]));

// Nhãn cho các khối được tham chiếu; bảng có thêm chú thích (thành "Bảng N: …").
export const RefAttrs = Extension.create({
  name: 'refAttrs',
  // Chú thích bảng hiện ngay trên bảng trong khung soạn (bảng dùng node view riêng nên vẽ bằng widget).
  addProseMirrorPlugins: () => [new Plugin({
    key: new PluginKey('tableCaption'),
    props: {
      decorations: (state) => {
        const ds: Decoration[] = [];
        state.doc.descendants((n, pos) => {
          if (n.type.name !== 'table') return true;
          if (n.attrs.caption) ds.push(Decoration.widget(pos, () => { const d = document.createElement('div'); d.className = 'vp-tcap'; d.textContent = 'Bảng: ' + n.attrs.caption; return d; }, { side: -1, key: 'cap' + pos + n.attrs.caption }));
          return false;
        });
        return DecorationSet.create(state.doc, ds);
      },
    },
  })],
  addGlobalAttributes: () => [
    { types: ['heading', 'figure', 'table', 'mathBlock'], attributes: plain({}, ['label']) },
    { types: ['table'], attributes: plain({}, ['caption']) },
    { types: ['toc'], attributes: plain({}, ['target']) },
  ],
});

// Tham chiếu chéo trong dòng: hiện chữ chụp lúc chèn ("Hình: Lò xo"), khi dựng Typst tự đánh số.
export const Xref = Node.create({
  name: 'xref', group: 'inline', inline: true, atom: true, selectable: true,
  addAttributes: () => plain({ target: '', text: '', form: 'normal', kind: '' }, ['target', 'text', 'form', 'kind']),
  parseHTML: () => [{ tag: 'span[data-xref]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { 'data-xref': '', class: 'vp-xref', title: 'Tham chiếu tới ' + node.attrs.target }), (node.attrs.form === 'page' ? 'trang của ' : '') + (node.attrs.text || node.attrs.target)],
});

// Trích dẫn trong dòng: một hay nhiều khoá trong tệp .bib, có thể kèm trang ("tr. 12").
export const Cite = Node.create({
  name: 'cite', group: 'inline', inline: true, atom: true, selectable: true,
  addAttributes: () => plain({ keys: [], supplement: '' }, ['keys', 'supplement']),
  parseHTML: () => [{ tag: 'span[data-cite]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['span', mergeAttributes(HTMLAttributes, { 'data-cite': '', class: 'vp-cite', title: 'Trích dẫn' }), '[' + (node.attrs.keys || []).join('; ') + (node.attrs.supplement ? ', ' + node.attrs.supplement : '') + ']'],
});

// Danh mục tài liệu tham khảo (tự sinh từ tệp .bib và các trích dẫn trong bài).
export const Bibliography = Node.create({
  name: 'bibliography', group: 'block', atom: true, draggable: true,
  addAttributes: () => plain({ asset: null, style: 'ieee', title: 'Tài liệu tham khảo', full: false }, ['asset', 'style', 'title', 'full']),
  parseHTML: () => [{ tag: 'div[data-bibliography]' }],
  renderHTML: ({ node, HTMLAttributes }) => ['div', mergeAttributes(HTMLAttributes, { 'data-bibliography': '', class: 'vp-toc', 'data-head': 'TÀI LIỆU THAM KHẢO' }), (() => {
    const b64 = node.attrs.asset ? assets.get(node.attrs.asset) : null;
    let n = 0; try { n = b64 ? parseBib(decodeURIComponent(escape(atob(b64)))).length : 0; } catch { /* tệp hỏng */ }
    return b64 ? `${n} nguồn; liệt kê ${node.attrs.full ? 'tất cả' : 'các nguồn được trích dẫn'} theo kiểu ${STYLES.find((s) => s[0] === node.attrs.style)?.[1] || node.attrs.style}` : 'chưa có nguồn: Tham chiếu → Thêm nguồn hoặc Nạp tệp .bib';
  })()],
});

export const STYLES: [string, string][] = [
  ['ieee', 'IEEE [1]'], ['apa', 'APA (Tác giả, năm)'], ['chicago-author-date', 'Chicago tác giả – năm'], ['chicago-notes', 'Chicago chú thích'],
  ['mla', 'MLA'], ['harvard-cite-them-right', 'Harvard'], ['vancouver', 'Vancouver'], ['american-physics-society', 'APS (Vật lí)'], ['nature', 'Nature'],
];

// Nhãn từ chữ tiếng Việt: "Lò xo nén" → "hinh-lo-xo-nen".
export function slug(prefix: string, text: string): string {
  const s = text.normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/đ/g, 'd').replace(/Đ/g, 'D').toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '').slice(0, 32);
  return prefix + '-' + (s || 'muc');
}

export interface Target { pos: number; kind: 'heading' | 'figure' | 'table' | 'equation'; label: string | null; text: string; level?: number }
const KIND_VI: Record<Target['kind'], string> = { heading: 'Mục', figure: 'Hình', table: 'Bảng', equation: 'Công thức' };
export const kindName = (k: Target['kind']) => KIND_VI[k];

// Các khối có thể tham chiếu: tiêu đề, hình có chú thích, bảng có chú thích, công thức riêng dòng.
export function collectTargets(doc: PMNode): Target[] {
  const out: Target[] = [];
  doc.descendants((n, pos) => {
    const a: any = n.attrs || {};
    if (n.type.name === 'heading') out.push({ pos, kind: 'heading', label: a.label, text: n.textContent, level: a.level });
    else if (n.type.name === 'figure' && a.caption) out.push({ pos, kind: 'figure', label: a.label, text: a.caption });
    else if (n.type.name === 'table' && a.caption) { out.push({ pos, kind: 'table', label: a.label, text: a.caption }); return false; }
    else if (n.type.name === 'mathBlock') out.push({ pos, kind: 'equation', label: a.label, text: a.latex || a.typst || 'công thức' });
    return true;
  });
  return out;
}

// Đọc nhanh tệp .bib: khoá, tác giả, năm, tên (để chọn khi chèn trích dẫn).
export interface BibEntry { key: string; type: string; author: string; year: string; title: string }
export function parseBib(text: string): BibEntry[] {
  const out: BibEntry[] = [];
  const field = (body: string, name: string) => {
    const m = new RegExp(name + '\\s*=\\s*[{"]((?:[^{}"]|\\{[^{}]*\\})*)[}"]', 'i').exec(body);
    return m ? m[1].replace(/[{}]/g, '').replace(/\s+/g, ' ').trim() : '';
  };
  // Tách theo từng mục "@loai{khoa, …" (mỗi mục kéo tới mục sau), không phụ thuộc cách xuống dòng.
  const heads = [...text.matchAll(/@(\w+)\s*\{\s*([^,\s]+)\s*,/g)];
  heads.forEach((m, i) => {
    if (/^(comment|string|preamble)$/i.test(m[1])) return;
    const body = text.slice(m.index! + m[0].length, i + 1 < heads.length ? heads[i + 1].index : text.length);
    out.push({ key: m[2], type: m[1].toLowerCase(), author: field(body, 'author').split(/\s+and\s+/).join('; '), year: field(body, 'year') || field(body, 'date').slice(0, 4), title: field(body, 'title') });
  });
  return out;
}
