// Nội dung menu chuột phải theo chỗ bấm: chữ thường, trong bảng, trên hình. Giống thứ tự của Word:
// thanh định dạng nhanh → cắt/sao chép/dán → lệnh của đối tượng → chèn → đoạn văn.
import type { Editor } from '@tiptap/react';
import { CellSelection } from '@tiptap/pm/tables';
import { NodeSelection } from '@tiptap/pm/state';
import type { MenuItem } from './ContextMenu.tsx';
import { AlignGrid, PenPicker } from './Ribbon.tsx';
import { blockUi } from '../editor/nodes.tsx';
import { distributeColumns, distributeRows, duplicateColumn, duplicateRow, getPen, selectCells, setBorders, type BorderMode } from '../editor/tablecmds.ts';

export interface MenuDeps {
  openProps(): void;
  insertFigure(kind: 'draw' | 'image' | 'cetz'): void;
  insertFootnote(): void;
  openRef(kind: 'xref' | 'cite' | 'caption'): void;
  typstCatalog(): void;
  insertIcon(): void;
  say(text: string): void;
}

const FILLS = ['#FFFFFF', '#F2F2F2', '#D9D9D9', '#BFBFBF', '#FFF3A3', '#FFE0B2', '#FFCCD5', '#D0F4DE', '#CFE8FF', '#E4D9FF', '#1D3B7A', '#C00000'];

export function buildMenu(editor: Editor, d: MenuDeps): MenuItem[] {
  const c = () => editor.chain().focus();
  const sel = editor.state.selection;
  const inTable = editor.isActive('table');
  const fig = sel instanceof NodeSelection && sel.node.type.name === 'figure' ? sel : null;
  const hasSel = !sel.empty;
  const edit = (a: 'cut' | 'copy' | 'paste' | 'pasteAndMatchStyle') => () => { editor.view.focus(); window.vps.edit(a); };
  const mark = (name: string, label: string, run: () => void) => <button className={editor.isActive(name) ? 'on' : ''} title={label} onMouseDown={(e) => e.preventDefault()} onClick={run}>{label === 'Đậm' ? <b>B</b> : label === 'Nghiêng' ? <i>I</i> : label === 'Gạch chân' ? <u>U</u> : label === 'Gạch ngang' ? <s>S</s> : label === 'Chỉ số dưới' ? 'x₂' : 'x²'}</button>;
  const align = (a: string, g: string, t: string) => <button className={editor.isActive({ textAlign: a }) ? 'on' : ''} title={t} onMouseDown={(e) => e.preventDefault()} onClick={() => c().setTextAlign(a).run()}>{g}</button>;
  const items: MenuItem[] = [];
  // Thanh định dạng nhanh (như thanh nổi của Word)
  if (!fig) items.push({ custom: <div className="ctx-mini">
    {mark('bold', 'Đậm', () => c().toggleBold().run())}{mark('italic', 'Nghiêng', () => c().toggleItalic().run())}{mark('underline', 'Gạch chân', () => c().toggleUnderline().run())}{mark('strike', 'Gạch ngang', () => c().toggleStrike().run())}
    {mark('subscript', 'Chỉ số dưới', () => c().toggleSubscript().run())}{mark('superscript', 'Chỉ số trên', () => c().toggleSuperscript().run())}
    {align('left', '⯇', 'Căn trái')}{align('center', '≡', 'Căn giữa')}{align('right', '⯈', 'Căn phải')}{align('justify', '☰', 'Căn đều')}
  </div> });
  items.push(
    { label: 'Cắt', icon: '✂', keys: 'Ctrl+X', disabled: !hasSel, onClick: edit('cut') },
    { label: 'Sao chép', icon: '⧉', keys: 'Ctrl+C', disabled: !hasSel, onClick: edit('copy') },
    { label: 'Dán', icon: '📋', keys: 'Ctrl+V', onClick: edit('paste') },
    { label: 'Dán chỉ chữ', icon: 'A', onClick: edit('pasteAndMatchStyle') },
    { sep: true },
  );
  if (fig) {
    const a: any = fig.node.attrs;
    const setA = (p: any) => editor.view.dispatch(editor.state.tr.setNodeMarkup(fig.from, undefined, { ...a, ...p }));
    items.push(
      { label: a.kind === 'draw' ? 'Sửa trên bảng vẽ' : 'Sửa hình', icon: '✎', keys: 'Nhấp đúp', onClick: () => (a.kind === 'draw' ? blockUi.draw : blockUi.editFigure)?.(a, (f: any) => setA(f)) },
      { label: 'Căn hình', icon: '⇔', sub: [
        { label: 'Trái', icon: '⯇', onClick: () => setA({ align: 'left' }) }, { label: 'Giữa', icon: '≡', onClick: () => setA({ align: 'center' }) }, { label: 'Phải', icon: '⯈', onClick: () => setA({ align: 'right' }) },
      ] },
      { label: a.numbered ? 'Bỏ đánh số hình' : 'Đánh số hình', icon: '#', onClick: () => setA({ numbered: !a.numbered }) },
      { label: 'Thêm chú thích…', icon: '❝', onClick: () => d.openRef('caption') },
      { label: 'Xóa hình', icon: '🗑', keys: 'Delete', onClick: () => c().deleteSelection().run() },
      { sep: true },
    );
  }
  if (inTable) {
    const cellSel = sel instanceof CellSelection;
    const cellAttrs = editor.getAttributes(editor.isActive('tableHeader') ? 'tableHeader' : 'tableCell');
    const merged = (cellAttrs.colspan || 1) > 1 || (cellAttrs.rowspan || 1) > 1;
    const p = getPen();
    const border = (m: BorderMode, label: string, icon: string): MenuItem => ({ label, icon, onClick: () => setBorders(editor, m) });
    items.push(
      { label: 'Chèn hàng, cột', icon: '+', sub: [
        { label: 'Hàng phía trên', icon: '↑', onClick: () => c().addRowBefore().run() },
        { label: 'Hàng phía dưới', icon: '↓', onClick: () => c().addRowAfter().run() },
        { label: 'Cột bên trái', icon: '←', onClick: () => c().addColumnBefore().run() },
        { label: 'Cột bên phải', icon: '→', onClick: () => c().addColumnAfter().run() },
      ] },
      { label: 'Xóa hàng, cột, bảng', icon: '−', sub: [
        { label: 'Hàng', onClick: () => c().deleteRow().run() },
        { label: 'Cột', onClick: () => c().deleteColumn().run() },
        { label: 'Cả bảng', onClick: () => c().deleteTable().run() },
      ] },
      { label: 'Nhân đôi hàng', icon: '⧉', onClick: () => { if (duplicateRow(editor) === 'empty') d.say('Hàng có ô gộp dọc: đã chèn một hàng trống bên dưới'); } },
      { label: 'Nhân đôi cột', icon: '⧉', onClick: () => { if (duplicateColumn(editor) === 'empty') d.say('Cột có ô gộp ngang: đã chèn một cột trống bên phải'); } },
      { label: 'Chọn', icon: '▦', sub: [
        { label: 'Hàng', onClick: () => selectCells(editor, 'row') },
        { label: 'Cột', onClick: () => selectCells(editor, 'column') },
        { label: 'Cả bảng', onClick: () => selectCells(editor, 'table') },
      ] },
      { sep: true },
      { label: 'Gộp ô', icon: '⊞', disabled: !cellSel, onClick: () => c().mergeCells().run() },
      { label: 'Tách ô', icon: '⊟', disabled: !merged, onClick: () => c().splitCell().run() },
      { label: 'Viền ô', icon: '▢', sub: [
        { custom: <div className="ctx-custom"><PenPicker /></div> },
        { sep: true },
        border('all', 'Tất cả viền', '▦'), border('outer', 'Viền ngoài', '□'), border('inner', 'Viền trong', '┼'), border('none', 'Không viền', '▢̸'),
        border('top', 'Viền trên', '▔'), border('bottom', 'Viền dưới', '▁'), border('left', 'Viền trái', '▏'), border('right', 'Viền phải', '▕'),
      ] },
      { label: 'Tô nền ô', icon: '▩', sub: [
        { custom: <div className="ctx-swatches">{FILLS.map((f) => <button key={f} style={{ background: f }} title={f} onMouseDown={(e) => e.preventDefault()} onClick={() => c().setCellAttribute('fill', f).run()} />)}</div> },
        { label: 'Bỏ màu nền', icon: '✕', onClick: () => c().setCellAttribute('fill', null).run() },
      ] },
      { label: 'Căn ô', icon: '⊡', sub: [{ custom: <div className="ctx-custom"><AlignGrid editor={editor} /></div> }] },
      { label: 'Phân bố đều cột', icon: '⇹', onClick: () => distributeColumns(editor) },
      { label: 'Phân bố đều hàng', icon: '⇳', onClick: () => distributeRows(editor) },
      { label: 'Thêm chú thích bảng…', icon: '❝', onClick: () => d.openRef('caption') },
      { label: 'Thuộc tính bảng…', icon: '⚙', onClick: () => d.openProps() },
      { sep: true },
    );
    void p;
  }
  items.push(
    { label: 'Chèn đối tượng', icon: '＋', sub: [
      { label: 'Công thức', icon: 'Σ', keys: 'Ctrl+M', onClick: () => (editor.commands as any).insertMath() },
      { label: 'Vẽ hình mới', icon: '✎', keys: 'Ctrl+Alt+G', onClick: () => d.insertFigure('draw') },
      { label: 'Ảnh từ máy…', icon: '🖼', onClick: () => d.insertFigure('image') },
      { label: 'Hình mẫu…', icon: '◇', onClick: () => d.insertFigure('cetz') },
      { label: 'Bảng 3 × 3', icon: '▦', disabled: inTable, onClick: () => c().insertTable({ rows: 3, cols: 3, withHeaderRow: false }).run() },
      { label: 'Chú thích chân trang', icon: '¹', keys: 'Ctrl+Alt+F', onClick: () => d.insertFootnote() },
      { label: 'Tham chiếu chéo…', icon: '↗', onClick: () => d.openRef('xref') },
      { label: 'Trích dẫn…', icon: '❞', onClick: () => d.openRef('cite') },
      { label: 'Biểu tượng…', icon: '☺', onClick: () => d.insertIcon() },
      { label: 'Lệnh Typst…', icon: '{}', onClick: () => d.typstCatalog() },
      { label: 'Ngắt trang', icon: '⤓', keys: 'Ctrl+Enter', disabled: inTable, onClick: () => c().insertContent({ type: 'pageBreak' }).run() },
    ] },
    { label: 'Xóa định dạng', icon: '⌫', keys: 'Ctrl+Space', onClick: () => c().unsetAllMarks().run() },
    { label: 'Đoạn văn…', icon: '¶', onClick: () => d.openProps() },
  );
  return items;
}
