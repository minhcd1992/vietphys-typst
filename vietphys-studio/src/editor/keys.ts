// Phím tắt kiểu Microsoft Word trong vùng soạn thảo, và bảng tra phím tắt (Xem → Phím tắt, F1).
import { Extension } from '@tiptap/core';
import type { Mark } from '@tiptap/pm/model';
import type { Editor } from '@tiptap/core';

// Cỡ chữ Word dùng khi tăng/giảm theo bậc (Ctrl+Shift+> / <).
const STEPS = [8, 9, 10, 11, 12, 14, 16, 18, 20, 22, 24, 26, 28, 36, 48, 72];

const sizeAt = (ed: Editor): number => {
  const s = parseFloat(String(ed.getAttributes('textStyle').fontSize || ''));
  return Number.isFinite(s) ? s : (ed.storage as any).wordKeys.baseSize;
};
const setSize = (ed: Editor, pt: number) => ed.chain().focus().setFontSize(Math.max(1, Math.min(400, pt)) + 'pt').run();

// Đoạn văn bản đang chọn: đổi chữ thường → CHỮ HOA → Chữ Hoa Đầu Từ (Shift+F3 của Word).
function changeCase(ed: Editor): boolean {
  const { state, view } = ed;
  const { from, to, empty } = state.selection;
  if (empty) return false;
  const text = state.doc.textBetween(from, to, '\n', '\n');
  const lower = text.toLocaleLowerCase('vi'), upper = text.toLocaleUpperCase('vi');
  const mode = text === lower ? 'upper' : text === upper ? 'title' : 'lower';
  const conv = (s: string, start: boolean) => mode === 'upper' ? s.toLocaleUpperCase('vi') : mode === 'lower' ? s.toLocaleLowerCase('vi')
    : s.toLocaleLowerCase('vi').replace(/(^|[\s(“"'-])(\p{L})/gu, (_, a, b) => a + b.toLocaleUpperCase('vi')).replace(/^(\p{L})/u, (m) => (start ? m.toLocaleUpperCase('vi') : m));
  const tr = state.tr;
  state.doc.nodesBetween(from, to, (node, pos) => {
    if (!node.isText) return;
    const a = Math.max(from, pos), b = Math.min(to, pos + node.nodeSize);
    const piece = node.text!.slice(a - pos, b - pos);
    const prev = a > pos ? node.text![a - pos - 1] : ' ';
    const out = conv(piece, /\s|^$/.test(prev));
    if (out !== piece && out.length === piece.length) tr.replaceWith(tr.mapping.map(a), tr.mapping.map(b), state.schema.text(out, node.marks));
  });
  if (!tr.docChanged) return true;
  view.dispatch(tr.setSelection(state.selection.map(tr.doc, tr.mapping)));
  return true;
}

// Sao chép định dạng (Ctrl+Shift+C) rồi dán định dạng (Ctrl+Shift+V) như chổi định dạng của Word.
let copied: { marks: readonly Mark[]; para: Record<string, unknown> } | null = null;
const PARA_KEYS = ['textAlign', 'indentLeft', 'indentRight', 'indentFirst', 'spaceBefore', 'spaceAfter', 'leading'];

export const WordKeys = Extension.create({
  name: 'wordKeys',
  priority: 1000,
  addStorage: () => ({ baseSize: 12 }),
  addKeyboardShortcuts() {
    const ed = this.editor;
    const c = () => ed.chain().focus();
    const leading = (v: number) => () => c().updateAttributes('paragraph', { leading: v }).run();
    return {
      // Căn lề
      'Mod-l': () => c().setTextAlign('left').run(),
      'Mod-e': () => c().setTextAlign('center').run(),
      'Mod-r': () => c().setTextAlign('right').run(),
      'Mod-j': () => c().setTextAlign('justify').run(),
      // Chỉ số dưới/trên kiểu Word (giữ cả Ctrl+, và Ctrl+. sẵn có)
      'Mod-=': () => c().toggleSubscript().run(),
      'Mod-+': () => c().toggleSuperscript().run(),
      'Mod-Shift-=': () => c().toggleSuperscript().run(),
      // Cỡ chữ
      'Mod-]': () => setSize(ed, sizeAt(ed) + 1),
      'Mod-[': () => setSize(ed, sizeAt(ed) - 1),
      'Mod->': () => { const s = sizeAt(ed); return setSize(ed, STEPS.find((x) => x > s) ?? s + 10); },
      'Mod-<': () => { const s = sizeAt(ed); return setSize(ed, [...STEPS].reverse().find((x) => x < s) ?? Math.max(1, s - 1)); },
      // Danh sách, kiểu đoạn
      'Mod-Shift-l': () => c().toggleBulletList().run(),
      'Mod-Shift-n': () => c().setParagraph().run(),
      // Xóa định dạng chữ / định dạng đoạn
      'Mod-Space': () => c().unsetAllMarks().run(),
      'Mod-q': () => c().updateAttributes('paragraph', Object.fromEntries(PARA_KEYS.map((k) => [k, null]))).run(),
      // Giãn dòng 1,0 / 1,5 / 2,0
      'Mod-1': leading(0.5),
      'Mod-5': leading(1),
      'Mod-2': leading(1.5),
      // Chổi định dạng
      'Mod-Shift-c': () => {
        // Lấy định dạng của chữ đầu vùng chọn ($from.marks() ở mép trái trả về định dạng của chữ đứng trước).
        const { $from, from, empty } = ed.state.selection;
        const marks = empty ? ed.state.storedMarks || $from.marks() : ed.state.doc.nodeAt(from)?.marks || $from.marks();
        copied = { marks, para: { ...ed.getAttributes('paragraph') } };
        return true;
      },
      'Mod-Shift-v': () => {
        if (!copied) return false;
        const { from, to, empty } = ed.state.selection;
        const tr = ed.state.tr;
        if (empty) tr.setStoredMarks(copied.marks);
        else { tr.removeMark(from, to); for (const m of copied.marks) tr.addMark(from, to, m); }
        ed.view.dispatch(tr);
        const para = Object.fromEntries(PARA_KEYS.filter((k) => k in copied!.para).map((k) => [k, copied!.para[k] ?? null]));
        if (Object.keys(para).length) c().updateAttributes('paragraph', para).run();
        return true;
      },
      'Shift-F3': () => changeCase(ed),
      // Công thức kiểu Word (Alt+=), ngoài Ctrl+M
      'Alt-=': () => (ed.commands as any).insertMath(),
      // Ctrl+Shift+S là "Lưu thành": không để gạch ngang chữ ăn mất phím này.
      // (true: chặn Strike, sự kiện vẫn tới bộ nghe phím của app để mở hộp Lưu thành)
      'Mod-Shift-s': () => true,
      'Mod-Shift-x': () => c().toggleStrike().run(),
    };
  },
});

// Bảng tra: [nhóm, [phím, việc][]]
export const SHORTCUTS: [string, [string, string][]][] = [
  ['Tệp', [['Ctrl+N', 'Tài liệu mới'], ['Ctrl+O', 'Mở'], ['Ctrl+S', 'Lưu'], ['Ctrl+Shift+S / F12', 'Lưu thành'], ['Ctrl+P', 'Xuất PDF'], ['Ctrl+F / Ctrl+H', 'Tìm, thay'], ['F1', 'Bảng phím tắt này']]],
  ['Chữ', [['Ctrl+B / I / U', 'Đậm / nghiêng / gạch chân'], ['Ctrl+Shift+X', 'Gạch ngang'], ['Ctrl+= hoặc Ctrl+,', 'Chỉ số dưới'], ['Ctrl+Shift+= hoặc Ctrl+.', 'Chỉ số trên'],
    ['Ctrl+] / Ctrl+[', 'Tăng / giảm cỡ chữ 1 pt'], ['Ctrl+Shift+> / <', 'Tăng / giảm cỡ chữ theo bậc'], ['Ctrl+Shift+H', 'Tô nền chữ'], ['Shift+F3', 'Đổi chữ thường / HOA / Hoa Đầu Từ'],
    ['Ctrl+Space', 'Xóa định dạng chữ'], ['Ctrl+Shift+C / V', 'Sao chép / dán định dạng']]],
  ['Đoạn', [['Ctrl+L / E / R / J', 'Căn trái / giữa / phải / đều'], ['Ctrl+1 / 5 / 2', 'Giãn dòng 1,0 / 1,5 / 2,0'], ['Ctrl+Q', 'Xóa định dạng đoạn'], ['Ctrl+Shift+L', 'Danh sách chấm'],
    ['Ctrl+Shift+7 / 8', 'Danh sách số / chấm'], ['Tab / Shift+Tab', 'Lùi vào / ra một cấp danh sách'], ['Ctrl+Alt+1 / 2 / 3', 'Mục 1 / 2 / 3'], ['Ctrl+Shift+N', 'Đoạn nội dung thường'],
    ['Shift+Enter', 'Xuống dòng trong đoạn'], ['Ctrl+Enter', 'Ngắt trang']]],
  ['Chèn', [['Ctrl+M hoặc Alt+=', 'Công thức (bôi đen chữ trước: chữ thành công thức)'], ['$', 'Vào công thức ngay; gõ $ hoặc Enter để ra'], ['$ $', 'Công thức riêng dòng'], ['Ctrl+Shift+M', 'Công thức riêng dòng'], ['Ctrl+Alt+G', 'Vẽ hình mới (mở bảng vẽ)'], ['Nhấp đúp vào hình', 'Sửa hình trên bảng vẽ'], ['Ctrl+Alt+F', 'Chú thích chân trang'], ['/', 'Lệnh nhanh (gõ ở đầu dòng trống)']]],
  ['Sửa', [['Ctrl+Z', 'Hoàn tác'], ['Ctrl+Y / Ctrl+Shift+Z', 'Làm lại'], ['Ctrl+A', 'Chọn tất cả'], ['Esc', 'Thoát khối đang soạn (Trang thật)']]],
  ['Bảng vẽ', [['N', 'Bút vẽ tay'], ['E', 'Tẩy'], ['Esc', 'Cất bút'], ['Chuột giữa / Alt+kéo', 'Kéo khung nhìn'], ['Cuộn chuột', 'Thu phóng']]],
];
