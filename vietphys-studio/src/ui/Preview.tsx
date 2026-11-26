// Khung xem trước: chính là PDF do Typst dựng. Chỉ vẽ những trang đang nhìn thấy.
import { useEffect, useRef, useState } from 'react';
import { pdfjs } from '../pdf.ts';

export interface PreviewHandle { scrollTo(page: number, y: number, onlyIfHidden?: boolean): void }

export function Preview({ pdf, zoom, busy, onPick, handle, onPages }: {
  pdf: Uint8Array | null; zoom: number; busy: boolean; onPick: (page: number, y: number) => void;
  handle: React.MutableRefObject<PreviewHandle | null>; onPages: (n: number) => void;
}) {
  const host = useRef<HTMLDivElement>(null);
  const [width, setWidth] = useState(0);
  const docRef = useRef<any>(null);

  useEffect(() => {
    const ro = new ResizeObserver(() => setWidth(host.current?.clientWidth || 0));
    if (host.current) ro.observe(host.current);
    return () => ro.disconnect();
  }, []);

  handle.current = {
    scrollTo(page, y, onlyIfHidden) {
      const el = host.current?.querySelector<HTMLElement>(`[data-page="${page}"]`);
      if (!el || !host.current) return;
      const s = Number(el.dataset.scale || 1);
      const top = el.offsetTop + y * s;
      if (onlyIfHidden && top > host.current.scrollTop && top < host.current.scrollTop + host.current.clientHeight * 0.85) return;
      host.current.scrollTo({ top: top - host.current.clientHeight / 4, behavior: 'smooth' });
    },
  };

  useEffect(() => {
    if (!pdf || !host.current || !width) return;
    let cancelled = false;
    let cleanup = () => {};
    const el = host.current;
    const task = pdfjs.getDocument({ data: pdf.slice(), isEvalSupported: false } as any);
    (async () => {
      const doc = await task.promise;
      if (cancelled) { task.destroy(); return; }
      const old = docRef.current;
      docRef.current = task;
      onPages(doc.numPages);
      const scroll = el.scrollTop;
      const first = await doc.getPage(1);
      if (cancelled) return;
      const base = first.getViewport({ scale: 1 });
      const scale = Math.max(0.2, ((width - 36) / base.width) * zoom);
      const rendered = new Set<number>();
      const render = async (n: number, box: HTMLElement) => {
        if (rendered.has(n)) return;
        rendered.add(n);
        try {
          const page = await doc.getPage(n);
          // Đúng một điểm ảnh canvas cho một điểm ảnh màn hình: co giãn thêm sẽ làm mất nét mảnh của chữ.
          const vp = page.getViewport({ scale: scale * devicePixelRatio });
          const canvas = document.createElement('canvas');
          canvas.width = Math.round(vp.width); canvas.height = Math.round(vp.height);
          canvas.style.width = canvas.width / devicePixelRatio + 'px'; canvas.style.height = canvas.height / devicePixelRatio + 'px';
          await page.render({ canvas, canvasContext: canvas.getContext('2d')!, viewport: vp } as any).promise;
          if (!cancelled) box.replaceChildren(canvas);
        } catch { /* trang bị hủy giữa chừng */ }
      };
      // Giữ nguyên khung cũ để không nháy; chỉ thay canvas khi đã vẽ xong.
      const io = new IntersectionObserver((es) => es.forEach((x) => x.isIntersecting && render(Number((x.target as HTMLElement).dataset.page), x.target as HTMLElement)), { root: el, rootMargin: '600px' });
      const keep = [...el.querySelectorAll<HTMLElement>('.pv-page')];
      for (let n = 1; n <= doc.numPages; n++) {
        const box = keep[n - 1] || document.createElement('div');
        box.className = 'pv-page';
        box.dataset.page = String(n);
        box.dataset.scale = String(scale);
        box.style.width = base.width * scale + 'px';
        box.style.height = base.height * scale + 'px';
        box.onclick = (e) => onPick(n, (e.clientY - box.getBoundingClientRect().top) / scale);
        if (!keep[n - 1]) el.appendChild(box);
        io.observe(box);
      }
      keep.slice(doc.numPages).forEach((b) => b.remove());
      el.scrollTop = scroll;
      if (old) setTimeout(() => old.destroy(), 3000);
      cleanup = () => io.disconnect();
    })().catch(() => {});
    return () => { cancelled = true; cleanup(); };
  }, [pdf, width, zoom]);

  return <div className={'preview-scroll' + (busy ? ' busy' : '')} ref={host} />;
}
