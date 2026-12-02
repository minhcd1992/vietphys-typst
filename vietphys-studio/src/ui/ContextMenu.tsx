// Menu chuột phải kiểu Word: mục thường, mục có phím tắt, mục con (rê chuột để mở), đường kẻ ngăn, và khối tuỳ biến
// (thanh định dạng nhanh, bảng màu, lưới căn ô). Đóng khi bấm ra ngoài, Esc, cuộn trang hoặc đổi cửa sổ.
import { useEffect, useLayoutEffect, useRef, useState } from 'react';

export interface MenuItem {
  label?: string; icon?: string; keys?: string; onClick?: () => void; disabled?: boolean;
  sub?: MenuItem[]; sep?: boolean; custom?: React.ReactNode;
}

function Panel({ items, onClose, style, cls }: { items: MenuItem[]; onClose: () => void; style: React.CSSProperties; cls?: string }) {
  const [open, setOpen] = useState<number | null>(null);
  const ref = useRef<HTMLDivElement>(null);
  const [flip, setFlip] = useState(false);
  const [lift, setLift] = useState(0);
  // Mục con sát mép phải màn hình thì mở sang trái; thò quá đáy màn hình thì đẩy lên.
  useLayoutEffect(() => {
    const r = ref.current?.getBoundingClientRect();
    if (!r) return;
    setFlip(r.right + 240 > innerWidth);
    if (cls?.includes('ctx-sub') && r.bottom > innerHeight - 6) setLift(Math.min(r.top - 6, r.bottom - innerHeight + 6));
  }, []);
  return (
    <div className={'ctx-menu ' + (cls || '')} style={lift ? { ...style, top: -5 - lift } : style} ref={ref} onMouseDown={(e) => e.preventDefault()} onContextMenu={(e) => e.preventDefault()}>
      {items.map((it, i) => {
        if (it.sep) return <div key={i} className="ctx-sep" />;
        if (it.custom) return <div key={i} className="ctx-custom-wrap" onMouseEnter={() => setOpen(null)}>{it.custom}</div>;
        return (
          <div key={i} className={'ctx-item' + (it.disabled ? ' disabled' : '') + (open === i ? ' open' : '')}
            onMouseEnter={() => setOpen(it.sub ? i : null)}
            onClick={() => { if (it.disabled || it.sub) return; onClose(); it.onClick?.(); }}>
            <span className="ctx-ic">{it.icon || ''}</span><span>{it.label}</span>
            {it.keys && <span className="ctx-key">{it.keys}</span>}
            {it.sub && <span className="ctx-arrow">›</span>}
            {it.sub && open === i && <Panel items={it.sub} onClose={onClose} style={{}} cls={'ctx-sub' + (flip ? ' left' : '')} />}
          </div>
        );
      })}
    </div>
  );
}

export function ContextMenu({ x, y, items, onClose }: { x: number; y: number; items: MenuItem[]; onClose: () => void }) {
  const ref = useRef<HTMLDivElement>(null);
  const [pos, setPos] = useState({ left: x, top: y });
  // Giữ menu trong màn hình.
  useLayoutEffect(() => {
    const el = ref.current?.firstElementChild as HTMLElement | null;
    if (!el) return;
    const r = el.getBoundingClientRect();
    setPos({ left: Math.max(4, Math.min(x, innerWidth - r.width - 6)), top: Math.max(4, Math.min(y, innerHeight - r.height - 6)) });
  }, [x, y]);
  useEffect(() => {
    const down = (e: MouseEvent) => { if (!ref.current?.contains(e.target as Node)) onClose(); };
    const key = (e: KeyboardEvent) => { if (e.key === 'Escape') { e.preventDefault(); onClose(); } };
    const away = () => onClose();
    addEventListener('mousedown', down, true); addEventListener('keydown', key, true); addEventListener('blur', away); addEventListener('wheel', away, { passive: true });
    return () => { removeEventListener('mousedown', down, true); removeEventListener('keydown', key, true); removeEventListener('blur', away); removeEventListener('wheel', away); };
  }, []);
  return <div ref={ref}><Panel items={items} onClose={onClose} style={{ left: pos.left, top: pos.top }} /></div>;
}
