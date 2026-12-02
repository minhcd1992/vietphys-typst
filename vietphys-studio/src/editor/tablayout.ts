// Dàn dấu tab trong khung soạn như Word (và như vp-tabs khi dựng): mỗi dấu tab giãn tới điểm dừng kế tiếp của đoạn.
// Đoạn có thuộc tính tabs = { stops: [{ pos (cm, tính từ lề trái vùng chữ), align, leader }], start, interval }.
// Chỉ đổi bề rộng của thẻ span dấu tab (nút lá, ProseMirror bỏ qua thay đổi thuộc tính của nó).
import { Extension } from '@tiptap/core';
import { Plugin } from '@tiptap/pm/state';
import type { EditorView } from '@tiptap/pm/view';

const CM = 37.795; // px CSS mỗi cm

function layoutParagraph(p: HTMLElement) {
  const tabs = [...p.querySelectorAll<HTMLElement>(':scope > .vp-tab, :scope > * > .vp-tab')].filter((t) => t.closest('p') === p);
  if (!tabs.length) return;
  let cfg: any = {};
  try { cfg = JSON.parse(p.getAttribute('data-tabs') || '{}') || {}; } catch { /* không có điểm dừng riêng */ }
  const stops: { pos: number; align?: string; leader?: string | null }[] = Array.isArray(cfg.stops) ? cfg.stops : [];
  const interval = Number(cfg.interval) || 1.27;
  const box = p.getBoundingClientRect();
  const k = p.offsetWidth ? box.width / p.offsetWidth : 1; // hệ số thu phóng (CSS zoom của trang)
  if (!k || !isFinite(k)) return;
  const indentLeft = Number(p.getAttribute('data-indentLeft')) || 0;
  const colLeft = box.left - indentLeft * CM * k; // mép trái vùng chữ (điểm dừng đo từ đây)
  for (const t of tabs) t.style.width = '0px';
  tabs.forEach((t, i) => {
    const x = (t.getBoundingClientRect().left - colLeft) / (CM * k);
    const stop = stops.find((s) => s.pos > x + 0.01);
    const pos = stop ? stop.pos : (Math.floor(x / interval + 0.001) + 1) * interval;
    const align = stop?.align || 'left';
    let w = 0;
    if (align === 'right' || align === 'center') {
      // Bề rộng đoạn chữ sau dấu tab (tới dấu tab kế tiếp hoặc hết đoạn).
      const r = document.createRange();
      r.setStartAfter(t);
      const next = tabs[i + 1];
      if (next) r.setEndBefore(next); else r.setEnd(p, p.childNodes.length);
      w = r.getBoundingClientRect().width / (CM * k);
    }
    const at = align === 'right' ? Math.max(x, pos - w) : align === 'center' ? Math.max(x, pos - w / 2) : pos;
    t.style.width = Math.max(0, (at - x) * CM) + 'px';
    if (stop?.leader) t.dataset.leader = stop.leader; else delete t.dataset.leader;
  });
}

export const TabLayout = Extension.create({
  name: 'tabLayout',
  addProseMirrorPlugins: () => [new Plugin({
    view(view: EditorView) {
      let raf = 0;
      const run = () => {
        cancelAnimationFrame(raf);
        raf = requestAnimationFrame(() => {
          const ps = new Set<HTMLElement>();
          view.dom.querySelectorAll<HTMLElement>('.vp-tab').forEach((t) => { const p = t.closest('p'); if (p) ps.add(p as HTMLElement); });
          ps.forEach(layoutParagraph);
        });
      };
      run();
      // Phông nạp xong, khung đổi cỡ: dàn lại.
      document.fonts?.ready.then(run).catch(() => {});
      const ro = typeof ResizeObserver !== 'undefined' ? new ResizeObserver(run) : null;
      ro?.observe(view.dom);
      return { update: run, destroy: () => { cancelAnimationFrame(raf); ro?.disconnect(); } };
    },
  })],
});
