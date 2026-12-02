// Đầu trang, chân trang trong khung soạn (kiểu Song song), như vùng mờ của Word: cắt đúng phần lề trên/dưới
// của trang PDF vừa dựng nên luôn giống bản in; nhấp đúp để mở tùy chọn đầu/chân trang.
import { useEffect, useState } from 'react';
import { pdfjs } from '../pdf.ts';

const CM = 72 / 2.54; // pt mỗi cm
const SCALE = 2;

// Vùng [y0, y1) (pt) của một trang thành ảnh; null nếu vùng trắng hoàn toàn.
function crop(canvas: HTMLCanvasElement, y0: number, y1: number): string | null {
  const a = Math.max(0, Math.round(y0 * SCALE)), b = Math.min(canvas.height, Math.round(y1 * SCALE));
  if (b - a < 4) return null;
  const ctx = canvas.getContext('2d')!;
  const data = ctx.getImageData(0, a, canvas.width, b - a).data;
  let ink = false;
  for (let i = 0; i < data.length; i += 16) if (data[i] < 245 || data[i + 1] < 245 || data[i + 2] < 245) { ink = true; break; }
  if (!ink) return null;
  const out = document.createElement('canvas');
  out.width = canvas.width; out.height = b - a;
  out.getContext('2d')!.drawImage(canvas, 0, a, canvas.width, b - a, 0, 0, canvas.width, b - a);
  return out.toDataURL('image/png');
}

export function usePageBands(pdf: Uint8Array | null, topCm: number, bottomCm: number, on: boolean): { head: string | null; foot: string | null } {
  const [bands, setBands] = useState<{ head: string | null; foot: string | null }>({ head: null, foot: null });
  useEffect(() => {
    if (!on || !pdf) return;
    let alive = true;
    (async () => {
      try {
        const doc = await pdfjs.getDocument({ data: pdf.slice(), isEvalSupported: false } as any).promise;
        let head: string | null = null, foot: string | null = null;
        // Trang 1 trước; trang bìa không có đầu/chân trang thì lấy trang 2.
        for (let p = 1; p <= Math.min(2, doc.numPages) && (!head || !foot); p++) {
          const page = await doc.getPage(p);
          const vp = page.getViewport({ scale: SCALE });
          const c = document.createElement('canvas');
          c.width = Math.round(vp.width); c.height = Math.round(vp.height);
          await page.render({ canvas: c, canvasContext: c.getContext('2d')!, viewport: vp } as any).promise;
          const h = vp.height / SCALE;
          head = head || crop(c, 0, topCm * CM);
          foot = foot || crop(c, h - bottomCm * CM, h);
        }
        (doc as any).destroy?.();
        if (alive) setBands({ head, foot });
      } catch { /* PDF đang dựng dở */ }
    })();
    return () => { alive = false; };
  }, [pdf, topCm, bottomCm, on]);
  return on ? bands : { head: null, foot: null };
}

export function PageBand({ img, which, heightCm, onEdit }: { img: string | null; which: 'header' | 'footer'; heightCm: number; onEdit: () => void }) {
  return (
    <div className={'page-band ' + which + (img ? '' : ' empty')} style={{ height: heightCm + 'cm' }} contentEditable={false}
      onDoubleClick={onEdit} title={`Nhấp đúp để sửa ${which === 'header' ? 'đầu trang' : 'chân trang'}`}>
      {img && <img src={img} alt="" draggable={false} />}
      <span className="page-band-tag">{which === 'header' ? 'Đầu trang' : 'Chân trang'}{!img && ' (trống)'}</span>
    </div>
  );
}
