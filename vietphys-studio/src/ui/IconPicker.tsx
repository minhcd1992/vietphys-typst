// Bảng chọn biểu tượng Font Awesome (gần 2.000 biểu tượng có trong font đi kèm): tìm theo tên tiếng Anh hoặc tiếng Việt,
// chọn kiểu đặc/viền, màu, cỡ; xem trước rồi chèn vào chỗ con trỏ (biểu tượng nằm trong dòng chữ).
import { useMemo, useState } from 'react';
import { Modal } from './Dialogs.tsx';
import ICONS from '../data/fa-icons.json';
import { faChar, type FaAttrs } from '../editor/faicon.ts';

type Icon = { names: string[]; cp: string; flags: string };
const ALL: Icon[] = (ICONS as [string, string, string][]).map(([n, cp, f]) => ({ names: n.split('|'), cp, flags: f }));
const bare = (s: string) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/đ/g, 'd').toLowerCase().trim();

// Từ khóa tiếng Việt → tên biểu tượng (tìm "nam châm", "bút", "đúng"…).
const VI: [string, string][] = [
  ['sach', 'book'], ['vo', 'book'], ['but', 'pen pencil'], ['nguyen tu', 'atom'], ['nam cham', 'magnet'], ['dien', 'bolt plug'], ['set', 'bolt'], ['den', 'lightbulb'],
  ['y tuong', 'lightbulb'], ['dung', 'check'], ['sai', 'xmark'], ['canh bao', 'exclamation'], ['luu y', 'exclamation'], ['dong ho', 'clock'], ['thoi gian', 'clock hourglass stopwatch'],
  ['thu', 'envelope'], ['dien thoai', 'phone'], ['nha', 'house'], ['nguoi', 'user person'], ['hoc sinh', 'user-graduate child'], ['giao vien', 'chalkboard-user'], ['nhom', 'users'],
  ['sao', 'star'], ['tim', 'heart'], ['mui ten', 'arrow'], ['truong', 'school'], ['tot nghiep', 'graduation'], ['thi nghiem', 'flask vial'], ['kinh lup', 'magnifying'], ['tim kiem', 'magnifying'],
  ['anh', 'image'], ['hinh', 'image shapes'], ['am thanh', 'volume music'], ['nhiet', 'temperature'], ['lua', 'fire'], ['nuoc', 'droplet water'], ['trai dat', 'earth globe'],
  ['mat troi', 'sun'], ['mat trang', 'moon'], ['gio', 'wind'], ['may tinh', 'calculator computer laptop'], ['chia khoa', 'key'], ['khoa', 'lock'], ['cai dat', 'gear'],
  ['lich', 'calendar'], ['ghi chu', 'note clipboard'], ['tai xuong', 'download'], ['co', 'flag'], ['cup', 'trophy'], ['huy chuong', 'medal award'], ['bong', 'ball'], ['xe', 'car'],
  ['ten lua', 'rocket'], ['thuoc', 'ruler'], ['can', 'scale weight'], ['cau hoi', 'question'], ['thong tin', 'info'], ['nao', 'brain'], ['tay', 'hand'], ['mat', 'eye'],
  ['kinh hien vi', 'microscope'], ['song', 'wave'], ['pin', 'battery'], ['tu', 'magnet'], ['la ban', 'compass'], ['ban do', 'map'], ['vi tri', 'location'], ['lien ket', 'link'],
  ['video', 'video film'], ['nhac', 'music'], ['tro choi', 'gamepad dice puzzle'], ['qua', 'gift'], ['tien', 'money coins dollar'], ['bieu do', 'chart'], ['do thi', 'chart'],
  ['ban', 'table'], ['ve', 'pen-ruler compass-drafting'], ['hoc', 'graduation book school'], ['bai tap', 'clipboard list'], ['danh sach', 'list'], ['muc tieu', 'bullseye'],
  ['tuong', 'quote'], ['loa', 'bullhorn'], ['chuong', 'bell'], ['cay', 'tree leaf seedling'], ['dong vat', 'paw'], ['virus', 'virus'], ['dna', 'dna'], ['hoa hoc', 'flask'],
];

const COMMON = ['lightbulb', 'book', 'book-open', 'pen', 'pencil', 'pen-ruler', 'atom', 'magnet', 'bolt', 'flask', 'vial', 'microscope', 'ruler', 'calculator', 'graduation-cap', 'school',
  'chalkboard-user', 'user', 'users', 'user-graduate', 'star', 'heart', 'circle-check', 'circle-xmark', 'check', 'xmark', 'triangle-exclamation', 'circle-exclamation', 'circle-info',
  'circle-question', 'clock', 'hourglass-half', 'stopwatch', 'calendar', 'envelope', 'phone', 'location-dot', 'house', 'key', 'lock', 'gear', 'magnifying-glass', 'thumbs-up',
  'hand-point-right', 'arrow-right', 'arrow-left', 'arrow-up', 'arrow-down', 'right-long', 'rotate', 'rocket', 'sun', 'moon', 'earth-asia', 'fire', 'droplet', 'wind',
  'temperature-half', 'battery-full', 'plug', 'wave-square', 'satellite', 'globe', 'flag', 'trophy', 'medal', 'award', 'brain', 'eye', 'music', 'image', 'video', 'file-pdf',
  'download', 'link', 'square-check', 'bullseye', 'list-check', 'clipboard-list', 'note-sticky', 'bullhorn', 'bell', 'compass', 'scale-balanced', 'weight-hanging', 'car',
  'bicycle', 'plane', 'ship', 'train', 'seedling', 'dna', 'virus', 'puzzle-piece', 'gift', 'chart-line', 'chart-column', 'facebook', 'youtube', 'github', 'google'];
const COLORS = ['', '#1D3B7A', '#1890FF', '#0891B2', '#10B981', '#5F9E31', '#F59E0B', '#EA580C', '#E53E3E', '#B91C1C', '#8B5CF6', '#737373', '#000000'];
const SIZES = [0, 9, 10, 11, 12, 14, 16, 18, 20, 24, 28, 36, 48];

const byName = new Map<string, Icon>();
ALL.forEach((i) => i.names.forEach((n) => byName.set(n, i)));
const styles = (i: Icon) => (i.flags.includes('b') ? ['b'] : [...(i.flags.includes('s') ? ['s'] : []), ...(i.flags.includes('r') ? ['r'] : [])]) as ('s' | 'r' | 'b')[];

export function IconPicker({ initial, onInsert, onClose }: { initial?: FaAttrs; onInsert: (a: FaAttrs) => void; onClose: () => void }) {
  const [q, setQ] = useState('');
  const [cat, setCat] = useState<'common' | 's' | 'r' | 'b'>(initial ? 's' : 'common');
  const [pick, setPick] = useState<Icon | null>(() => (initial ? byName.get(initial.name) || null : byName.get('lightbulb') || null));
  const [style, setStyle] = useState<'s' | 'r' | 'b'>(initial?.style || 's');
  const [color, setColor] = useState(initial?.color || '');
  const [size, setSize] = useState(initial?.size || 0);
  const list = useMemo(() => {
    const t = bare(q);
    let base = cat === 'common' && !t ? COMMON.map((n) => byName.get(n)).filter(Boolean) as Icon[] : ALL.filter((i) => cat === 'common' || i.flags.includes(cat));
    if (t) {
      const words = [t, ...VI.filter(([k]) => k.includes(t) || t.includes(k)).flatMap(([, v]) => v.split(' '))];
      base = base.filter((i) => i.names.some((n) => words.some((w) => n.includes(w))));
      // Tên khớp đúng lên trước, rồi tên bắt đầu bằng từ khóa, rồi tên ngắn.
      const rank = (i: Icon) => Math.min(...i.names.map((n) => (words.includes(n) ? 0 : words.some((w) => n.startsWith(w)) ? 1 : 2) * 100 + n.length));
      base = [...base].sort((a, b) => rank(a) - rank(b));
    }
    return base;
  }, [q, cat]);
  const choose = (i: Icon) => { setPick(i); const ss = styles(i); if (!ss.includes(style)) setStyle(ss[0]); };
  const attrs = (): FaAttrs | null => (pick ? { name: pick.names[0], cp: pick.cp, style: styles(pick).includes(style) ? style : styles(pick)[0], color: color || null, size: size || null } : null);
  const shown = list.slice(0, 700);
  const cls = (i: Icon) => 'fa-' + (i.flags.includes('b') ? 'b' : cat === 'r' && i.flags.includes('r') ? 'r' : i.flags.includes('s') ? 's' : 'r');
  return <Modal title={initial ? 'Đổi biểu tượng' : 'Chèn biểu tượng'} cls="ip-dialog" onClose={onClose}
    footer={<><span className="note">Biểu tượng nằm trong dòng chữ, cỡ theo chữ nếu không chọn cỡ. Nhấp đúp vào biểu tượng trên trang để đổi.</span><button onClick={onClose}>Hủy</button><button className="primary" disabled={!pick} onClick={() => { const a = attrs(); if (a) onInsert(a); }}>{initial ? 'Đổi' : 'Chèn'}</button></>}>
    <div className="ip-top"><input type="search" autoFocus placeholder="Tìm: nam châm, bút, đúng, atom, arrow…" value={q} onChange={(e) => setQ(e.target.value)} /></div>
    <div className="ip-chips">{([['common', 'Thường dùng'], ['s', 'Đặc'], ['r', 'Viền'], ['b', 'Thương hiệu']] as const).map(([k, l]) => <button key={k} className={cat === k ? 'on' : ''} onClick={() => setCat(k)}>{l}</button>)}<span className="note" style={{ margin: '0 0 0 auto' }}>{list.length} biểu tượng</span></div>
    <div className="ip-main">
      <div className="ip-grid">
        {shown.map((i) => <button key={i.cp + i.flags} className={cls(i) + (pick === i ? ' on' : '')} title={i.names.join(', ')} onClick={() => choose(i)} onDoubleClick={() => { choose(i); const a = { name: i.names[0], cp: i.cp, style: styles(i).includes(style) ? style : styles(i)[0], color: color || null, size: size || null }; onInsert(a); }}>{faChar(i.cp)}</button>)}
        {!list.length && <div className="ip-more">Không thấy biểu tượng nào. Thử từ khóa tiếng Anh (vd: magnet, pen, check).</div>}
        {list.length > shown.length && <div className="ip-more">… còn {list.length - shown.length} biểu tượng — gõ thêm để lọc.</div>}
      </div>
      <div className="ip-side">
        <div className={'ip-preview fa-' + (attrs()?.style || 's')} style={{ color: color || undefined }}>{pick ? faChar(pick.cp) : ''}</div>
        <div className="ip-name">{pick?.names.join(', ')}</div>
        {pick && styles(pick).length > 1 && <label>Kiểu <select value={style} onChange={(e) => setStyle(e.target.value as any)}><option value="s">Đặc</option><option value="r">Viền</option></select></label>}
        <label>Cỡ <select value={size} onChange={(e) => setSize(Number(e.target.value))}>{SIZES.map((s) => <option key={s} value={s}>{s ? s + ' pt' : 'Theo chữ'}</option>)}</select></label>
        <div><div style={{ fontSize: 13, marginBottom: 4 }}>Màu</div><div className="ip-swatches">{COLORS.map((c) => <button key={c || 'auto'} title={c || 'Theo màu chữ'} className={color === c ? 'on' : ''} style={{ background: c || 'linear-gradient(135deg, #fff 45%, #e11 46%, #e11 54%, #fff 55%)' }} onClick={() => setColor(c)} />)}
          <input type="color" value={color || '#1d3b7a'} onChange={(e) => setColor(e.target.value)} title="Màu khác" style={{ width: 28, height: 22, padding: 0, border: '1px solid #cbd5e1' }} /></div></div>
      </div>
    </div>
  </Modal>;
}
