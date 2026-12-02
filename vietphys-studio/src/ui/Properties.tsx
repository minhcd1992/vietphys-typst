// Bảng "Thuộc tính" bên phải: hiện và sửa thuộc tính của đối tượng đang chọn
// (câu hỏi, nhóm câu, hình, bảng, hộp, ví dụ, đoạn văn); không chọn gì thì hiện thông tin tài liệu.
import { useEffect, useState } from 'react';
import type { Editor } from '@tiptap/react';
import { NodeSelection } from '@tiptap/pm/state';
import type { Node as PMN } from '@tiptap/pm/model';
import { Archive, ArchiveRestore, ImagePlus, Pencil, Shuffle, X } from 'lucide-react';
import { bank, useBank } from '../bank.ts';
import { CALLOUTS } from '../export/typst.ts';
import { BOX_KINDS, LEVELS, QTYPES, SHOWS, blockUi, changeQuestionType } from '../editor/nodes.tsx';
import type { GenState } from '../types.ts';
import { bankUi } from './Bank.tsx';
import type { Patch } from './Options.tsx';
import { setBorders } from '../editor/tablecmds.ts';
import { faUi } from '../editor/faicon.ts';

interface Hit { kind: string; pos: number; node: PMN }
// Các đối tượng chứa con trỏ, từ trong ra ngoài.
function targets(editor: Editor): Hit[] {
  const { selection } = editor.state;
  const out: Hit[] = [];
  if (selection instanceof NodeSelection) out.push({ kind: selection.node.type.name, pos: selection.from, node: selection.node });
  const $f = selection.$from;
  for (let d = $f.depth; d > 0; d--) {
    const n = $f.node(d);
    if (['paragraph', 'table', 'vpQuestion', 'vpGroup', 'vpBox', 'vpExample', 'columns'].includes(n.type.name)) out.push({ kind: n.type.name, pos: $f.before(d), node: n });
  }
  return out;
}

const Row = ({ label, children, hint }: { label: string; children: React.ReactNode; hint?: string }) => <label className="pp-row" title={hint}><span>{label}</span>{children}</label>;
function Txt({ value, onChange, placeholder }: { value: string; onChange: (v: string) => void; placeholder?: string }) {
  const [v, setV] = useState(value);
  useEffect(() => setV(value), [value]);
  return <input value={v} placeholder={placeholder} onChange={(e) => setV(e.target.value)} onBlur={() => { if (v !== value) onChange(v); }} onKeyDown={(e) => { if (e.key === 'Enter') (e.target as HTMLInputElement).blur(); }} />;
}
const Check = ({ label, checked, onChange, hint }: { label: string; checked: boolean; onChange: (v: boolean) => void; hint?: string }) =>
  <label className="pp-check" title={hint}><input type="checkbox" checked={checked} onChange={(e) => onChange(e.target.checked)} />{label}</label>;

export function Properties({ editor, state, patch, onClose }: { editor: Editor; state: GenState; patch: Patch; onClose: () => void }) {
  const [, tick] = useState(0);
  useEffect(() => { const f = () => tick((t) => t + 1); editor.on('transaction', f); return () => { editor.off('transaction', f); }; }, [editor]);
  const items = useBank();
  const hits = targets(editor);
  const find = (k: string) => hits.find((h) => h.kind === k);
  // Sửa thuộc tính một nút tại pos (một bước hoàn tác).
  const set = (h: Hit, attrs: Record<string, any>) => { const n = editor.state.doc.nodeAt(h.pos); if (n) editor.view.dispatch(editor.state.tr.setNodeMarkup(h.pos, undefined, { ...n.attrs, ...attrs })); };
  const children = (h: Hit, type: string) => { const out: { pos: number; node: PMN }[] = []; h.node.forEach((c, off) => { if (c.type.name === type) out.push({ pos: h.pos + 1 + off, node: c }); }); return out; };
  const sections: React.ReactNode[] = [];

  const fn = find('footnote');
  if (fn) sections.push(<section key="fn"><h5>Chú thích chân trang</h5>
    <textarea className="pp-area" rows={4} autoFocus defaultValue={fn.node.attrs.text} key={fn.pos} placeholder="Nội dung in ở chân trang" onBlur={(e) => set(fn, { text: e.target.value })} onKeyDown={(e) => { if (e.key === 'Enter' && !e.shiftKey) { e.preventDefault(); (e.target as HTMLTextAreaElement).blur(); } }} />
    <p className="pp-note">Số chú thích tự đánh khi xuất bản. Enter để lưu.</p>
  </section>);
  const fa = find('faIcon');
  if (fa) sections.push(<section key="fa"><h5>Biểu tượng</h5>
    <Row label="Tên"><span className="mono" style={{ fontSize: 12 }}>{fa.node.attrs.name}</span></Row>
    <Row label="Màu"><span className="pp-line"><input type="color" value={fa.node.attrs.color || '#000000'} onChange={(e) => set(fa, { color: e.target.value })} /><button className="pp-btn" onClick={() => set(fa, { color: null })}>Theo chữ</button></span></Row>
    <Row label="Cỡ (pt)"><Txt value={fa.node.attrs.size ? String(fa.node.attrs.size) : ''} placeholder="theo chữ" onChange={(v) => set(fa, { size: Number(v) > 0 ? Number(v) : null })} /></Row>
    <button className="pp-btn" onClick={() => faUi.open?.(fa.pos, { ...(fa.node.attrs as any) })}><Pencil size={13} />Đổi biểu tượng…</button>
  </section>);
  const itp = find('inlineTypst');
  if (itp) sections.push(<section key="itp"><h5>Mã Typst trong dòng</h5>
    <textarea className="pp-area mono" rows={4} autoFocus spellCheck={false} defaultValue={itp.node.attrs.code} key={itp.pos} onBlur={(e) => set(itp, { code: e.target.value })} onKeyDown={(e) => { if (e.key === 'Enter' && !e.shiftKey) { e.preventDefault(); (e.target as HTMLTextAreaElement).blur(); } }} />
    <p className="pp-note">Giữ nguyên từ tệp .typ gốc. Enter để lưu.</p>
  </section>);
  const toc = find('toc');
  if (toc) sections.push(<section key="toc"><h5>Mục lục</h5>
    <Row label="Tiêu đề"><Txt value={toc.node.attrs.title || ''} onChange={(v) => set(toc, { title: v })} placeholder="không có" /></Row>
    {toc.node.attrs.book
      ? <Row label="Dòng phụ" hint="Dòng nhỏ dưới chữ MỤC LỤC của mục lục kiểu sách"><Txt value={toc.node.attrs.subtitle || ''} onChange={(v) => set(toc, { subtitle: v })} /></Row>
      : !toc.node.attrs.target && <Row label="Số cấp"><select value={toc.node.attrs.depth} onChange={(e) => set(toc, { depth: Number(e.target.value) })}>{[1, 2, 3, 4].map((n) => <option key={n} value={n}>{n}</option>)}</select></Row>}
    {!toc.node.attrs.target && <Check label="Kiểu sách (chương, bài)" checked={!!toc.node.attrs.book} onChange={(v) => set(toc, { book: v })} hint="Mục lục trình bày theo chương và bài của gói vietphys" />}
  </section>);
  // Khối chia cột (ví dụ đầu đề: Sở GD bên trái, tên kì thi bên phải).
  const cols = find('columns');
  if (cols) {
    const a: any = cols.node.attrs, count = cols.node.childCount;
    const fr = /^\(?\s*([\d.]+fr\s*,\s*)*[\d.]+fr\s*,?\s*\)?$/.test(String(a.spec || '')) ? String(a.spec).match(/[\d.]+(?=fr)/g)! : null;
    const ratio = a.spec ? (fr ? fr.join(' : ') : String(a.spec)) : Array(count).fill('1').join(' : ');
    const rebuild = (kids: PMN[], attrs: any = a) => editor.view.dispatch(editor.state.tr.replaceWith(cols.pos, cols.pos + cols.node.nodeSize, cols.node.type.create(attrs, kids)));
    const setCount = (n: number) => {
      const kids: PMN[] = [];
      cols.node.forEach((c) => kids.push(c));
      while (kids.length < n) kids.push(editor.schema.nodes.column.create(null, editor.schema.nodes.paragraph.create()));
      while (kids.length > n) { const last = kids.pop()!, prev = kids.pop()!; kids.push(prev.copy(prev.content.append(last.content))); }
      rebuild(kids, { ...a, spec: null });
    };
    const setRatio = (v: string) => {
      const nums = v.split(/[:,;\s]+/).map(Number).filter((x) => x > 0);
      set(cols, { spec: !v.trim() || nums.length !== count || nums.every((x) => x === nums[0]) ? null : `(${nums.map((x) => x + 'fr').join(', ')},)` });
    };
    const unwrap = () => { const kids: PMN[] = []; cols.node.forEach((c) => c.forEach((k) => kids.push(k))); editor.view.dispatch(editor.state.tr.replaceWith(cols.pos, cols.pos + cols.node.nodeSize, kids)); };
    sections.push(<section key="cols"><h5>Chia cột</h5>
      <Row label="Số cột"><span className="pp-seg">{[2, 3, 4].map((n) => <button key={n} className={n === count ? 'on' : ''} onClick={() => setCount(n)}>{n}</button>)}</span></Row>
      <Row label="Tỉ lệ độ rộng" hint="Ví dụ 1 : 1 (bằng nhau), 1 : 2, 2 : 1 : 1"><Txt value={ratio} onChange={setRatio} /></Row>
      <Row label="Khoảng cách (pt)"><Txt value={a.gap ? String(parseFloat(a.gap)) : ''} placeholder="14" onChange={(v) => set(cols, { gap: v.trim() && Number(v) >= 0 ? Number(v) + 'pt' : null })} /></Row>
      <button className="pp-btn" onClick={unwrap}><X size={13} />Bỏ chia cột (giữ nội dung)</button>
    </section>);
  }
  const fig = find('figure');
  if (fig) {
    const a = fig.node.attrs as any;
    sections.push(<section key="fig"><h5>Hình</h5>
      {a.kind === 'image' ? <Row label="Độ rộng"><input type="range" min={10} max={100} step={5} value={a.width} onChange={(e) => set(fig, { width: Number(e.target.value), natural: false })} /><em>{a.width}%</em></Row>
        : a.kind !== 'typst' && <Row label="Cỡ hình"><input type="range" min={0.4} max={2} step={0.05} value={a.scale || 1} onChange={(e) => set(fig, { scale: Number(e.target.value) })} /><em>{Math.round((a.scale || 1) * 100)}%</em></Row>}
      <Row label="Căn"><select value={a.align || 'center'} onChange={(e) => set(fig, { align: e.target.value })}><option value="left">Trái</option><option value="center">Giữa</option><option value="right">Phải</option></select></Row>
      <Row label="Chú thích"><Txt value={a.caption || ''} onChange={(v) => set(fig, { caption: v })} placeholder="Chú thích hình" /></Row>
      <Check label="Đánh số hình tự động" checked={!!a.numbered} onChange={(v) => set(fig, { numbered: v })} />
      <button className="pp-btn" onClick={() => (a.kind === 'draw' ? blockUi.draw : blockUi.editFigure)?.(a, (f: any) => set(fig, f))}><Pencil size={13} />{a.kind === 'draw' ? 'Sửa trên bảng vẽ' : 'Sửa hình'}</button>
    </section>);
  }

  const q = find('vpQuestion');
  if (q) {
    const a = q.node.attrs as any;
    const it = a.bankId ? items.find((x) => x.id === a.bankId) : undefined;
    const opts = children(q, 'qOption'), sts = children(q, 'qStatement');
    // Đổi sang câu khác cùng tiêu chí trong kho (cùng dạng, mức, chủ đề; chưa có trong tài liệu).
    const used = new Set<string>(); editor.state.doc.descendants((n) => { if (n.attrs.bankId) used.add(n.attrs.bankId); return true; });
    const topic = a.topic || it?.meta.topic || '';
    const same = items.filter((x) => x.kind === 'vpQuestion' && x.qtype === a.qtype && !used.has(x.id) && (!a.level || x.meta.level === a.level) && (!topic || x.meta.topic === topic));
    const swap = () => {
      const pick = same[Math.floor(Math.random() * same.length)];
      if (!pick) return;
      const fresh = editor.schema.nodeFromJSON({ ...pick.node, attrs: { ...(pick.node.attrs || {}), bankId: pick.id, bankRev: pick.rev, topic: pick.meta.topic || topic, lockPos: a.lockPos, lockOptions: a.lockOptions } });
      editor.view.dispatch(editor.state.tr.replaceWith(q.pos, q.pos + q.node.nodeSize, fresh));
      bank.used([pick.id], null);
    };
    sections.push(<section key="q"><h5>Câu hỏi</h5>
      <Row label="Dạng câu"><select value={a.qtype} onChange={(e) => changeQuestionType(editor.view, q.pos, e.target.value)}>{QTYPES.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></Row>
      {a.qtype === 'mcq' && <Row label="Đáp án"><span className="pp-seg">{opts.map((o, i) => <button key={i} className={o.node.attrs.correct ? 'on' : ''} onClick={() => { let tr = editor.state.tr; opts.forEach((x, k) => { tr = tr.setNodeMarkup(x.pos, undefined, { ...x.node.attrs, correct: k === i && !o.node.attrs.correct }); }); editor.view.dispatch(tr); }}>{String.fromCharCode(65 + i)}</button>)}</span></Row>}
      {a.qtype === 'tf' && <Row label="Đ/S"><span className="pp-tf">{sts.map((s, i) => <span key={i}>{String.fromCharCode(97 + i)}<button className={s.node.attrs.value === 'Đ' ? 'on' : ''} onClick={() => set({ kind: 'st', pos: s.pos, node: s.node }, { value: s.node.attrs.value === 'Đ' ? '' : 'Đ' })}>Đ</button><button className={s.node.attrs.value === 'S' ? 'on s' : ''} onClick={() => set({ kind: 'st', pos: s.pos, node: s.node }, { value: s.node.attrs.value === 'S' ? '' : 'S' })}>S</button></span>)}</span></Row>}
      {(a.qtype === 'short' || a.qtype === 'essay') && <Row label="Đáp số"><Txt value={a.ans || ''} onChange={(v) => set(q, { ans: v })} /></Row>}
      {a.qtype === 'short' && <Row label="Số ô"><input type="number" min={1} max={8} value={a.boxes || 4} onChange={(e) => set(q, { boxes: Number(e.target.value) || 4 })} /></Row>}
      <Row label="Điểm"><Txt value={a.points || ''} onChange={(v) => set(q, { points: v || null })} placeholder="0,25" /></Row>
      <Row label="Mức độ"><select value={a.level || ''} onChange={(e) => set(q, { level: e.target.value || null })}><option value="">—</option>{LEVELS.map((l) => <option key={l}>{l}</option>)}</select></Row>
      <Row label="Chủ đề" hint="Dùng cho ma trận đề và kho học liệu"><Txt value={a.topic || ''} onChange={(v) => set(q, { topic: v || null })} placeholder={it?.meta.topic || 'Ví dụ: Tụ điện'} /></Row>
      <Row label="Nguồn"><Txt value={a.source || ''} onChange={(v) => set(q, { source: v || null })} /></Row>
      <h6>Khoảng trống và trình bày</h6>
      <Row label="Dòng kẻ" hint="Số dòng kẻ làm bài; để trống là tự động"><input type="number" min={0} max={40} value={a.lines ?? ''} placeholder="tự động" onChange={(e) => set(q, { lines: e.target.value === '' ? null : Number(e.target.value) })} /></Row>
      <Row label="Tiền tố"><Txt value={a.prefix ?? ''} onChange={(v) => set(q, { prefix: v || null })} placeholder="Câu" /></Row>
      <Check label="Giữ câu cùng phương án (không ngắt trang)" checked={!!a.keepTogether} onChange={(v) => set(q, { keepTogether: v })} />
      <h6>Trộn đề</h6>
      <Check label="Khóa vị trí câu" hint="Câu giữ nguyên số thứ tự ở mọi mã đề" checked={!!a.lockPos} onChange={(v) => set(q, { lockPos: v })} />
      {(a.qtype === 'mcq' || a.qtype === 'tf') && <Check label="Giữ thứ tự phương án" checked={!!a.lockOptions} onChange={(v) => set(q, { lockOptions: v })} />}
      <h6>Hình kèm câu</h6>
      {a.fig ? <>
        <Row label="Vị trí"><select value={a.imageSide} onChange={(e) => set(q, { imageSide: e.target.value })}><option value="right">Phải</option><option value="left">Trái</option><option value="bottom">Dưới đề</option></select></Row>
        {a.imageSide !== 'bottom' && <Row label="Cỡ"><input type="range" min={0.2} max={1.2} step={0.05} value={a.imageRatio} onChange={(e) => set(q, { imageRatio: Number(e.target.value) })} /></Row>}
        <span className="pp-line"><button className="pp-btn" onClick={() => blockUi.editFigure?.(a.fig, (f) => set(q, { fig: f }), { forQuestion: true })}><Pencil size={13} />Sửa</button><button className="pp-btn" onClick={() => set(q, { fig: null })}><X size={13} />Bỏ hình</button></span>
      </> : <button className="pp-btn" onClick={() => blockUi.editFigure?.({ kind: 'cetz', code: '' }, (f) => set(q, { fig: f }), { forQuestion: true })}><ImagePlus size={13} />Thêm hình</button>}
      <h6>Kho học liệu</h6>
      <p className="pp-note">{!a.bankId ? 'Câu chưa có trong kho.' : !it ? 'Mục trong kho đã bị xóa.' : it.rev > (a.bankRev || 0) ? `Kho có phiên bản ${it.rev}, câu này đang ở phiên bản ${a.bankRev}.` : `Đang dùng phiên bản ${a.bankRev} của kho.`}</p>
      <span className="pp-line">
        <button className="pp-btn" onClick={() => bankUi.save?.(q.pos)}><Archive size={13} />{a.bankId && it ? 'Cập nhật kho' : 'Lưu vào kho'}</button>
        {it && it.rev > (a.bankRev || 0) && <button className="pp-btn" onClick={() => bankUi.pull?.(q.pos)}><ArchiveRestore size={13} />Lấy bản mới</button>}
      </span>
      <button className="pp-btn" disabled={!same.length} title={`Lấy ngẫu nhiên một câu ${QTYPES.find((x) => x[0] === a.qtype)?.[1].toLowerCase()}${a.level ? ', ' + a.level.toLowerCase() : ''}${topic ? ', chủ đề ' + topic : ''} trong kho`} onClick={swap}><Shuffle size={13} />Đổi câu khác cùng tiêu chí ({same.length})</button>
    </section>);
  }

  const g = find('vpGroup');
  if (g) {
    const a = g.node.attrs as any;
    const qs = children(g, 'vpQuestion');
    sections.push(<section key="g"><h5>Nhóm câu dùng chung đoạn dẫn</h5>
      <p className="pp-note">{qs.length} câu đi cùng đoạn dẫn; khi trộn đề cả nhóm di chuyển cùng nhau.</p>
      <Check label="Tự ghi “Sử dụng các thông tin sau cho câu …”" checked={a.autoLabel !== false} onChange={(v) => set(g, { autoLabel: v })} />
      <Check label="Khóa vị trí nhóm khi trộn đề" checked={!!a.lockPos} onChange={(v) => set(g, { lockPos: v })} />
      <span className="pp-line">
        <button className="pp-btn" onClick={() => blockUi.groupAdd?.(g.pos)}>Thêm câu vào nhóm</button>
        <button className="pp-btn" onClick={() => blockUi.ungroup?.(g.pos)}>Tách nhóm</button>
      </span>
    </section>);
  }

  const t = find('table');
  if (t) {
    const a = t.node.attrs as any;
    const c = () => editor.chain().focus();
    const cellAttr = (k: string) => { const ty = editor.isActive('tableHeader') ? 'tableHeader' : 'tableCell'; return editor.getAttributes(ty)[k] as string | null; };
    sections.push(<section key="t"><h5>Bảng</h5>
      <Row label="Kiểu"><select value={a.look} onChange={(e) => set(t, { look: e.target.value })}><option value="grid">Kẻ ô</option><option value="theme">Bảng màu</option><option value="lines">Chỉ kẻ ngang</option><option value="outer">Chỉ viền ngoài</option><option value="none">Không viền</option><option value="cells">Viền theo từng ô (như Word)</option></select></Row>
      <h6>Ô đang chọn</h6>
      <Row label="Viền" hint="Chọn một ô hoặc kéo chuột chọn nhiều ô rồi bấm"><span className="pp-borders">
        {([['all', '▦', 'Tất cả viền'], ['none', '▢̸', 'Không viền'], ['outer', '□', 'Viền ngoài'], ['inner', '┼', 'Viền trong'], ['top', '▔', 'Viền trên'], ['bottom', '▁', 'Viền dưới'], ['left', '▏', 'Viền trái'], ['right', '▕', 'Viền phải']] as const).map(([m, g, t]) =>
          <button key={m} title={t} onMouseDown={(e) => e.preventDefault()} onClick={() => setBorders(editor, m)}>{g}</button>)}
      </span></Row>
      <Row label="Màu nền" hint="Áp dụng cho các ô đang chọn (kéo chuột để chọn nhiều ô)"><input type="color" value={cellAttr('fill') || '#ffffff'} onChange={(e) => c().setCellAttribute('fill', e.target.value.toUpperCase()).run()} /><button className="pp-btn" onClick={() => c().setCellAttribute('fill', null).run()}>Bỏ</button></Row>
      <Row label="Căn ngang"><select value={cellAttr('halign') || ''} onChange={(e) => c().setCellAttribute('halign', e.target.value || null).run()}><option value="">mặc định</option><option value="left">Trái</option><option value="center">Giữa</option><option value="right">Phải</option></select></Row>
      <Row label="Căn dọc"><select value={cellAttr('valign') || ''} onChange={(e) => c().setCellAttribute('valign', e.target.value || null).run()}><option value="">giữa (mặc định)</option><option value="top">Trên</option><option value="horizon">Giữa</option><option value="bottom">Dưới</option></select></Row>
      <Check label="Căn giữa nội dung ô" checked={!!a.center} onChange={(v) => set(t, { center: v })} />
      <Check label="Lặp hàng tiêu đề khi sang trang" hint="Hàng đầu phải là hàng tiêu đề" checked={a.repeatHeader !== false} onChange={(v) => set(t, { repeatHeader: v })} />
      <Check label="Không tách một hàng qua hai trang" checked={!!a.keepRows} onChange={(v) => set(t, { keepRows: v })} />
      <span className="pp-grid">
        <button onClick={() => c().addRowBefore().run()}>+ Hàng trên</button><button onClick={() => c().addRowAfter().run()}>+ Hàng dưới</button>
        <button onClick={() => c().addColumnBefore().run()}>+ Cột trái</button><button onClick={() => c().addColumnAfter().run()}>+ Cột phải</button>
        <button onClick={() => c().deleteRow().run()}>Xóa hàng</button><button onClick={() => c().deleteColumn().run()}>Xóa cột</button>
        <button onClick={() => c().mergeCells().run()}>Gộp ô</button><button onClick={() => c().splitCell().run()}>Tách ô</button>
        <button onClick={() => c().toggleHeaderRow().run()}>Hàng tiêu đề</button>
      </span>
    </section>);
  }

  const ex = find('vpExample');
  if (ex) {
    const a = ex.node.attrs as any;
    sections.push(<section key="ex"><h5>Ví dụ</h5>
      <Row label="Nhãn"><Txt value={a.label || 'Ví dụ'} onChange={(v) => set(ex, { label: v || 'Ví dụ' })} /></Row>
      <Row label="Số"><Txt value={a.num || ''} onChange={(v) => set(ex, { num: v })} placeholder="tự động" /></Row>
      <Row label="Lời giải ở"><select value={a.show} onChange={(e) => set(ex, { show: e.target.value })}><option value="always">Mọi bản</option><option value="teacher">Chỉ bản giáo viên</option></select></Row>
    </section>);
  }

  const bx = find('vpBox');
  if (bx) {
    const a = bx.node.attrs as any;
    sections.push(<section key="bx"><h5>Hộp nội dung</h5>
      <Row label="Loại"><select value={a.kind} onChange={(e) => { const k = e.target.value; set(bx, { kind: k, color: null, ...(k === 'teacher' ? { show: 'teacher' } : {}), ...(CALLOUTS[k] && (!a.title || a.title === CALLOUTS[a.kind]?.title) ? { title: CALLOUTS[k].title } : {}) }); }}>{BOX_KINDS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></Row>
      <Row label="Tiêu đề"><Txt value={a.title || ''} onChange={(v) => set(bx, { title: v })} /></Row>
      {CALLOUTS[a.kind] && <Row label="Màu"><input type="color" value={a.color || (CALLOUTS[a.kind].color === 'theme' ? '#1D3B7A' : CALLOUTS[a.kind].color)} onChange={(e) => set(bx, { color: e.target.value.toUpperCase() })} /></Row>}
      <Row label="Hiện ở"><select value={a.show || 'always'} onChange={(e) => set(bx, { show: e.target.value })}>{SHOWS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></Row>
    </section>);
  }

  const pa = find('paragraph');
  if (pa && !fig) {
    const a = pa.node.attrs as any;
    const num = (k: string) => (v: string) => { const t2 = v.trim().replace(',', '.'); const n = t2 === '' ? null : Number(t2); if (n == null || !isNaN(n)) set(pa, { [k]: n === 0 && k !== 'indentFirst' ? null : n }); };
    sections.push(<section key="p"><h5>Đoạn văn</h5>
      <Row label="Căn lề"><select value={a.textAlign || 'justify'} onChange={(e) => set(pa, { textAlign: e.target.value })}><option value="justify">Đều hai bên</option><option value="left">Trái</option><option value="center">Giữa</option><option value="right">Phải</option></select></Row>
      <Row label="Thụt trái (cm)"><Txt value={a.indentLeft == null ? '' : String(a.indentLeft).replace('.', ',')} onChange={num('indentLeft')} placeholder="0" /></Row>
      <Row label="Thụt phải (cm)"><Txt value={a.indentRight == null ? '' : String(a.indentRight).replace('.', ',')} onChange={num('indentRight')} placeholder="0" /></Row>
      <Row label="Dòng đầu (cm)" hint="Số âm là thụt treo"><Txt value={a.indentFirst == null ? '' : String(a.indentFirst).replace('.', ',')} onChange={num('indentFirst')} placeholder="mặc định" /></Row>
      <Row label="Trước đoạn (pt)"><Txt value={a.spaceBefore == null ? '' : String(a.spaceBefore)} onChange={num('spaceBefore')} placeholder="mặc định" /></Row>
      <Row label="Sau đoạn (pt)"><Txt value={a.spaceAfter == null ? '' : String(a.spaceAfter)} onChange={num('spaceAfter')} placeholder="mặc định" /></Row>
      <Row label="Giãn dòng"><select value={a.leading == null ? '' : String(a.leading)} onChange={(e) => set(pa, { leading: e.target.value === '' ? null : Number(e.target.value) })}><option value="">mặc định</option><option value="0.5">1,0</option><option value="0.65">1,15</option><option value="1">1,5</option><option value="1.5">2,0</option></select></Row>
      <Row label="Chữ hoa đầu"><select value={a.dropcap || ''} onChange={(e) => set(pa, { dropcap: e.target.value ? Number(e.target.value) : null })}><option value="">Không</option><option value="2">Cao 2 dòng</option><option value="3">Cao 3 dòng</option></select></Row>
    </section>);
  }

  if (!sections.length) {
    let n = 0; const by: Record<string, number> = {}; let pts = 0;
    editor.state.doc.descendants((x) => { if (x.type.name === 'vpQuestion') { n++; by[x.attrs.qtype] = (by[x.attrs.qtype] || 0) + 1; const m = /(\d+(?:[.,]\d+)?)/.exec(String(x.attrs.points || '')); if (m) pts += Number(m[1].replace(',', '.')); return false; } return true; });
    sections.push(<section key="doc"><h5>Tài liệu</h5>
      <Row label="Tiêu đề"><Txt value={state.docTitle || ''} onChange={(v) => patch((s) => { s.docTitle = v; })} /></Row>
      <Row label="Tác giả"><Txt value={state.docAuthor || ''} onChange={(v) => patch((s) => { s.docAuthor = v; })} /></Row>
      <p className="pp-note">{n} câu hỏi{n ? ': ' + QTYPES.filter(([k]) => by[k]).map(([k, l]) => `${by[k]} ${l.toLowerCase()}`).join(', ') : ''}{pts ? `. Tổng điểm đã ghi: ${pts.toLocaleString('vi-VN')}` : ''}.</p>
      <p className="pp-note">Đặt con trỏ vào câu hỏi, bảng, hộp hoặc bấm chọn một hình để xem thuộc tính của nó.</p>
    </section>);
  }
  return (
    <aside className="props">
      <div className="pp-head"><b>Thuộc tính</b><button className="icon" title="Đóng" onClick={onClose}><X size={14} /></button></div>
      <div className="pp-body">{sections}</div>
    </aside>
  );
}
