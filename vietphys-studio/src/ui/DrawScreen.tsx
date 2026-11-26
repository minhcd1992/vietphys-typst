// Cửa sổ vẽ phủ toàn app; bảng vẽ chạy trong iframe riêng nên kiểu dáng hai bên không lẫn nhau.
import { useEffect, useRef, useState } from 'react';
import { drawExpr } from '../export/typst.ts';
import { Modal } from './Dialogs.tsx';

export interface Drawing { shapes: any[]; config?: any; code: string }

export function DrawScreen({ initial, onDone, onClose, onDirty, onLibrary }: {
  initial: { shapes?: any[] | null; config?: any }; onDone: (d: Drawing) => void; onClose: () => void; onDirty: (v: boolean) => void; onLibrary: (name: string, d: Drawing) => void;
}) {
  const frame = useRef<HTMLIFrameElement>(null);
  const dirty = useRef(false);
  const [saving, setSaving] = useState<Drawing | null>(null);
  const [name, setName] = useState('');
  useEffect(() => {
    const post = (m: any) => frame.current?.contentWindow?.postMessage(m, '*');
    const on = async (e: MessageEvent) => {
      if (e.source !== frame.current?.contentWindow) return;
      const m = e.data;
      if (m.type === 'ready') post({ type: 'load', shapes: initial.shapes || [], config: initial.config });
      else if (m.type === 'dirty') { dirty.current = m.dirty; onDirty(m.dirty); }
      else if (m.type === 'preview') {
        const r = await window.vps.typst.snippet({ code: '#' + drawExpr(m.code) });
        post(r.ok ? { type: 'preview', id: m.id, svg: r.data } : { type: 'preview', id: m.id, error: r.error });
      } else if (m.type === 'done') { onDirty(false); onDone({ shapes: m.shapes, config: m.config, code: m.code }); }
      else if (m.type === 'library') { setName(''); setSaving({ shapes: m.shapes, config: m.config, code: m.code }); }
      else if (m.type === 'cancel') {
        if (dirty.current) {
          const r = await window.vps.message({ type: 'question', title: 'Bảng vẽ', message: 'Bỏ các thay đổi của hình này?', buttons: ['Tiếp tục vẽ', 'Bỏ thay đổi'], defaultId: 0, cancelId: 0 });
          if (r !== 1) return;
        }
        onDirty(false);
        onClose();
      }
    };
    addEventListener('message', on);
    return () => removeEventListener('message', on);
  }, []);
  return (
    <div className="draw-screen">
      <iframe ref={frame} src="./draw.html" title="Bảng vẽ" />
      {saving && <Modal title="Lưu vào thư viện hình" onClose={() => setSaving(null)} footer={<><button onClick={() => setSaving(null)}>Hủy</button><button className="primary" disabled={!name.trim()} onClick={() => { onLibrary(name.trim(), saving); setSaving(null); }}>Lưu</button></>}>
        <div className="field full"><label>Tên hình</label><input autoFocus value={name} onChange={(e) => setName(e.target.value)} onKeyDown={(e) => { if (e.key === 'Enter' && name.trim()) { onLibrary(name.trim(), saving); setSaving(null); } }} /></div>
      </Modal>}
    </div>
  );
}
