// Bảng tùy chọn đầy đủ, dựng từ chính schema của preamble-builder/generator.js.
import { useEffect, useState } from 'react';
import { X } from 'lucide-react';
import G, { imgUrl } from '../gen.ts';
import type { GenState } from '../types.ts';

export type Patch = (fn: (s: GenState) => void) => void;

export function Gallery({ items, value, onPick, cls }: { items: [string, string, string | null, string?][]; value: string; onPick: (v: string) => void; cls?: string }) {
  return <div className={'gallery ' + (cls || '')}>{items.map(([v, label, img, hint]) => (
    <button key={v} title={hint || label} className={String(v) === String(value) ? 'on' : ''} onClick={() => onPick(v)}>
      {img ? <img src={imgUrl(img)} alt="" loading="lazy" /> : <span className="blank">—</span>}
      <em>{label}</em>
    </button>))}</div>;
}

function Field({ f, vals, set, theme }: { f: any; vals: any; set: (k: string, v: any) => void; theme: string }) {
  const v = vals[f.k];
  const changed = !f.sub && String(v) !== String(f.d);
  let ctl: React.ReactNode;
  if (f.t === 'bool') ctl = <label className="switch"><input type="checkbox" checked={!!v} onChange={(e) => set(f.k, e.target.checked)} /><i /></label>;
  else if (f.t === 'sel') ctl = f.gallery
    ? <Gallery cls="mini" items={f.opts.map(([ov, ol]: any) => [ov, ol, f.gallery[ov] || null])} value={v} onPick={(x) => set(f.k, x)} />
    : <select value={v} onChange={(e) => set(f.k, e.target.value)}>{f.opts.map(([ov, ol]: any) => <option key={ov} value={ov}>{ol}</option>)}</select>;
  else if (f.t === 'color') {
    const auto = v === 'auto' || v === '';
    ctl = <span className="color-field"><input type="color" value={auto ? theme : v} onChange={(e) => set(f.k, e.target.value.toUpperCase())} />
      <button className={auto ? 'on' : ''} onClick={() => set(f.k, f.d === '' ? '' : f.d === 'auto' || f.allowAuto ? 'auto' : f.d)}>{f.d === 'auto' || f.d === '' || f.allowAuto ? 'theo theme' : 'mặc định'}</button></span>;
  } else ctl = <input value={v} placeholder={f.ph || ''} className={f.t === 'raw' ? 'mono' : ''} spellCheck={false} onChange={(e) => set(f.k, e.target.value)} />;
  return <div className={'field' + (f.gallery ? ' full' : '') + (changed ? ' changed' : '')}><label>{f.label}</label>{ctl}{f.hint && <small>{f.hint}</small>}</div>;
}

export function Fields({ fields, vals, onChange, theme }: { fields: any[]; vals: any; onChange: (k: string, v: any) => void; theme: string }) {
  const shown = fields.filter((f) => G.visible(f, vals));
  const main = shown.filter((f) => !f.adv), adv = shown.filter((f) => f.adv);
  return <>
    <div className="fields">{main.map((f) => <Field key={f.k} f={f} vals={vals} set={onChange} theme={theme} />)}</div>
    {adv.length > 0 && <details><summary>Nâng cao ({adv.length})</summary><div className="fields">{adv.map((f) => <Field key={f.k} f={f} vals={vals} set={onChange} theme={theme} />)}</div></details>}
  </>;
}

function Part({ table, part, state, patch, name }: { table: any; part: any; state: GenState; patch: Patch; name: 'header' | 'footer' | 'heading' }) {
  const theme = themeHex(state);
  const items = Object.entries<any>(table).filter(([, t]) => !t.workbookOnly || state.engine === 'workbook').map(([id, t]): [string, string, string | null, string] => [id, t.label, t.img ? t.img(part.vals[id] || {}) : null, t.desc]);
  const t = table[part.kind];
  return <>
    <Gallery cls="wide" items={items} value={part.kind} onPick={(v) => patch((s) => { s[name].kind = v; })} />
    {t?.fields?.length > 0 && <><h4>{t.label}</h4><Fields fields={t.fields} vals={part.vals[part.kind]} theme={theme} onChange={(k, v) => patch((s) => { s[name].vals[part.kind][k] = v; })} /></>}
  </>;
}

export const themeHex = (s: GenState): string => (s.theme.mode === 'color' ? s.theme.color : (G.THEME_PRESETS[s.theme.preset] || G.THEME_PRESETS.ocean)[0]);

const EX_FIELDS: [string, string, string][] = [['showLevels', 'Hiện mức độ', 'bool'], ['showSources', 'Hiện nguồn câu', 'bool'], ['keepFirstLine', 'Giữ dòng kẻ đầu với đề', 'bool'], ['qSpacing', 'Khoảng giữa các câu', 'raw'], ['stemSpacing', 'Khoảng đề – phương án', 'raw'], ['lineSpacing', 'Giãn dòng kẻ viết', 'raw'], ['linesAbove', 'Khoảng trên dòng kẻ', 'raw'], ['instructionGap', 'Khoảng dưới hướng dẫn', 'raw'], ['tfInset', 'Đệm ô bảng Đúng/Sai', 'raw']];

const SECTIONS: [string, string][] = [['page', 'Trang và chữ'], ['theme', 'Màu chủ đạo'], ['header', 'Đầu trang'], ['footer', 'Chân trang'], ['heading', 'Tiêu đề mục'], ['question', 'Câu hỏi'], ['qstyle', 'Kiểu câu hỏi'], ['labels', 'Nhãn chữ'], ['end', 'Mở đầu và cuối']];

export function OptionsDialog({ state, patch, fonts, section, onClose }: { state: GenState; patch: Patch; fonts: string[]; section: string; onClose: () => void }) {
  const [sec, setSec] = useState(section);
  useEffect(() => {
    const k = (e: KeyboardEvent) => { if (e.key === 'Escape') onClose(); };
    window.addEventListener('keydown', k);
    return () => window.removeEventListener('keydown', k);
  }, []);
  const theme = themeHex(state);
  const raw = (path: string, k: string, label: string, ph = '') => <div className="field" key={k}><label>{label}</label><input className="mono" value={state[path][k]} placeholder={ph} spellCheck={false} onChange={(e) => patch((s) => { s[path][k] = e.target.value; })} /></div>;
  const body: Record<string, () => React.ReactNode> = {
    page: () => <div className="fields">
      <div className="field"><label>Khổ giấy</label><select value={state.page.paper} onChange={(e) => patch((s) => { s.page.paper = e.target.value; })}>{['a4', 'a5', 'a3', 'iso-b5', 'us-letter'].map((p) => <option key={p} value={p}>{p.toUpperCase()}</option>)}</select></div>
      {raw('page', 'marginX', 'Lề trái – phải')}{raw('page', 'marginTop', 'Lề trên')}{raw('page', 'marginBottom', 'Lề dưới')}
      <div className="field"><label>Font nội dung</label><select value={state.page.font} onChange={(e) => patch((s) => { s.page.font = e.target.value; })}>{[...new Set([state.page.font, 'Times New Roman', 'Arial', ...fonts])].map((f) => <option key={f}>{f}</option>)}</select></div>
      {raw('page', 'fontSize', 'Cỡ chữ')}{raw('page', 'leading', 'Giãn dòng')}{raw('page', 'headerAscent', 'Khoảng đầu trang – nội dung', 'tự động')}{raw('page', 'footerDescent', 'Khoảng nội dung – chân trang', 'tự động')}
      <div className="field"><label>Cách đánh số</label><select value={state.hierarchy} onChange={(e) => patch((s) => { s.hierarchy = e.target.value; })}>{[['auto', 'Tự động'], ['book', 'Sách (chương – bài – mục)'], ['lesson', 'Một bài học'], ['standalone', 'Độc lập']].map(([v, l]) => <option key={v} value={v}>{l}</option>)}</select></div>
      <div className="field"><label>Tiêu đề tài liệu</label><input value={state.docTitle} onChange={(e) => patch((s) => { s.docTitle = e.target.value; })} /></div>
      <div className="field"><label>Tác giả</label><input value={state.docAuthor} onChange={(e) => patch((s) => { s.docAuthor = e.target.value; })} /></div>
      {state.engine === 'workbook' && <>
        <div className="field"><label>Tên sách</label><input value={state.wbTitle} onChange={(e) => patch((s) => { s.wbTitle = e.target.value; })} /></div>
        <div className="field"><label>Dòng phụ</label><input value={state.wbSubtitle} onChange={(e) => patch((s) => { s.wbSubtitle = e.target.value; })} /></div></>}
    </div>,
    theme: () => <>
      <Gallery cls="theme" items={Object.entries<any>(G.THEME_PRESETS).map(([id, [, l]]) => [id, l, 'theme-' + id])} value={state.theme.mode === 'preset' ? state.theme.preset : ''} onPick={(v) => patch((s) => { s.theme.mode = 'preset'; s.theme.preset = v; })} />
      <div className="fields"><div className="field"><label>Màu tự chọn</label><span className="color-field"><input type="color" value={theme} onChange={(e) => patch((s) => { s.theme.mode = 'color'; s.theme.color = e.target.value.toUpperCase(); })} /></span></div></div>
    </>,
    header: () => <Part table={G.HEADERS} part={state.header} state={state} patch={patch} name="header" />,
    footer: () => <Part table={G.FOOTERS} part={state.footer} state={state} patch={patch} name="footer" />,
    heading: () => <Part table={G.HEADINGS} part={state.heading} state={state} patch={patch} name="heading" />,
    question: () => <div className="fields">
      {EX_FIELDS.map(([k, label, t]) => t === 'bool'
        ? <div className="field" key={k}><label>{label}</label><label className="switch"><input type="checkbox" checked={!!state.ex[k]} onChange={(e) => patch((s) => { s.ex[k] = e.target.checked; })} /><i /></label></div>
        : raw('ex', k, label, 'tự động'))}
      <div className="field full"><label>Không ngắt trang giữa câu</label><span className="checks">{[['mcq', 'Trắc nghiệm'], ['tf', 'Đúng/Sai'], ['short', 'Trả lời ngắn'], ['essay', 'Tự luận']].map(([v, l]) => <label key={v}><input type="checkbox" checked={state.ex.keepTogether.includes(v)} onChange={(e) => patch((s) => { s.ex.keepTogether = e.target.checked ? [...s.ex.keepTogether, v] : s.ex.keepTogether.filter((x: string) => x !== v); })} />{l}</label>)}</span></div>
    </div>,
    qstyle: () => <>
      <h4>Nhãn câu</h4>
      <Gallery cls="mini" items={Object.entries<any>(G.LABEL_PRESETS).map(([id, t]) => [id, t.label, t.img])} value={Object.entries<any>(G.LABEL_PRESETS).find(([, t]) => Object.entries(t.set).every(([k, v]) => state.qs[k] === v))?.[0] || ''} onPick={(v) => patch((s) => { Object.assign(s.qs, G.LABEL_PRESETS[v].set); })} />
      <h4>Khung câu</h4>
      <Gallery cls="mini" items={Object.entries<any>(G.CARD_PRESETS).map(([id, t]) => [id, t.label, t.img])} value={Object.entries<any>(G.CARD_PRESETS).find(([, t]) => Object.entries(t.set).every(([k, v]) => state.qs[k] === v))?.[0] || ''} onPick={(v) => patch((s) => { Object.assign(s.qs, G.CARD_PRESETS[v].set); })} />
      <Fields fields={G.QSTYLE} vals={state.qs} theme={theme} onChange={(k, v) => patch((s) => { s.qs[k] = v; })} />
    </>,
    labels: () => <Fields fields={G.LABELS} vals={state.labels} theme={theme} onChange={(k, v) => patch((s) => { s.labels[k] = v; })} />,
    end: () => <div className="fields">
      {([['start', 'outline', 'Mục lục đầu tài liệu'], ['end', 'solutions', 'Gom lời giải ở cuối'], ['end', 'keys', 'Bảng đáp án ở cuối']] as const).map(([o, k, l]) => <div className="field" key={k}><label>{l}</label><label className="switch"><input type="checkbox" checked={!!state[o][k]} onChange={(e) => patch((s) => { s[o][k] = e.target.checked; })} /><i /></label></div>)}
      <div className="field"><label>Dòng phụ của mục lục</label><input value={state.start.outlineSubtitle} onChange={(e) => patch((s) => { s.start.outlineSubtitle = e.target.value; })} /></div>
      {raw('end', 'mcqColumns', 'Số cột đáp án trắc nghiệm')}{raw('end', 'shortColumns', 'Số cột đáp án ngắn')}
    </div>,
  };
  return (
    <div className="modal-back" onMouseDown={(e) => e.target === e.currentTarget && onClose()}>
      <div className="modal options">
        <header><h3>Tùy chọn tài liệu</h3><button className="icon" onClick={onClose}><X size={18} /></button></header>
        <div className="options-body">
          <nav>{SECTIONS.map(([id, l]) => <button key={id} className={sec === id ? 'on' : ''} onClick={() => setSec(id)}>{l}</button>)}</nav>
          <div className="options-main">{body[sec]?.()}</div>
        </div>
      </div>
    </div>
  );
}
