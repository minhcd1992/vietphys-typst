// Trang "Tệp": tạo mới từ mẫu, mở, tệp gần đây, xuất, cài đặt.
import { useEffect, useState } from 'react';
import { ArrowLeft, FileCode2, FileDown, FilePlus2, FileText, Folder, FolderGit2, FolderOpen, History, Save, SaveAll, Settings as Cog, Star, Trash2, X } from 'lucide-react';
import G, { imgUrl } from '../gen.ts';
import { fromPreset } from '../templates.ts';
import type { Project, ProjectFile, Settings } from '../types.ts';
import { ProjectPanel } from './Project.tsx';

export interface BackstageProps {
  settings: Settings; version: string; typst: string | null; start: boolean; canBack: boolean; recovery: any[];
  project: Project | null; currentFile: string | null; onOpenProject: (dir?: string) => Promise<boolean>; onOpenProjectFile: (f: ProjectFile) => Promise<void>; onRefreshProject: () => void; onCloseProject: () => void;
  onBack: () => void; onNew: (preset: string) => void; onReview: () => void; onNewFrom: (tpl: any) => void; onOpen: (path?: string) => void; onImportTyp: () => void; onSave: (as: boolean) => void;
  onSaveTemplate: () => void; onApplyStyle: (state: any, name: string) => void; onPdf: () => void; onWord: () => void; onTyp: () => void; onRecover: (r: any) => void; onDropRecovery: (r: any) => void; onSettings: (p: Partial<Settings>) => Promise<{ ok: boolean; error?: string }>;
}

export function Backstage(p: BackstageProps) {
  const [page, setPage] = useState<'new' | 'recent' | 'settings' | 'project'>(p.project && p.start ? 'project' : 'new');
  const openProject = async (dir?: string) => { if (await p.onOpenProject(dir)) setPage('project'); };
  const [mine, setMine] = useState<any[]>([]);
  const [msg, setMsg] = useState('');
  useEffect(() => { window.vps.library.list('templates').then(setMine); }, []);
  const item = (icon: React.ReactNode, label: string, fn: () => void, on = false) => <button className={on ? 'on' : ''} onClick={fn}>{icon}{label}</button>;
  return (
    <div className="backstage">
      <nav>
        {p.canBack ? <button className="back" onClick={p.onBack}><ArrowLeft size={20} /></button> : <div className="brand"><img src="./logo.svg" alt="" /><b>Vietphys</b><span>Studio</span></div>}
        {item(<FilePlus2 size={17} />, 'Tạo mới', () => setPage('new'), page === 'new')}
        {item(<FolderOpen size={17} />, 'Mở…', () => p.onOpen())}
        {item(<History size={17} />, 'Gần đây', () => setPage('recent'), page === 'recent')}
        {item(<FolderGit2 size={17} />, 'Mở dự án…', () => openProject())}
        {p.project && item(<Folder size={17} />, 'Dự án ' + p.project.name, () => setPage('project'), page === 'project')}
        {item(<FileCode2 size={17} />, 'Nhập tệp .typ', p.onImportTyp)}
        {item(<FileText size={17} />, 'Nhập tệp Word', () => p.onOpen())}
        {p.canBack && <><hr />
          {item(<Save size={17} />, 'Lưu', () => p.onSave(false))}
          {item(<SaveAll size={17} />, 'Lưu thành…', () => p.onSave(true))}
          {item(<Star size={17} />, 'Lưu làm mẫu', p.onSaveTemplate)}
          <hr />
          {item(<FileDown size={17} />, 'Xuất PDF', p.onPdf)}
          {item(<FileText size={17} />, 'Xuất Word', p.onWord)}
          {item(<FileCode2 size={17} />, 'Xuất .typ', p.onTyp)}</>}
        <span className="spacer" />
        {item(<Cog size={17} />, 'Cài đặt', () => setPage('settings'), page === 'settings')}
      </nav>
      <main>
        {page === 'new' && <>
          {p.recovery.length > 0 && <div className="recover">{p.recovery.map((r) => <div key={r.name}><span>Bản chưa lưu lúc {new Date(r.time).toLocaleString('vi-VN')}{r.path ? ' – ' + r.path.split(/[\\/]/).pop() : ''}</span><button className="primary" onClick={() => p.onRecover(r)}>Khôi phục</button><button className="icon" title="Bỏ" onClick={() => p.onDropRecovery(r)}><X size={15} /></button></div>)}</div>}
          <h2>Chọn mẫu tài liệu</h2>
          <div className="tpl-grid">
            <button className="tpl" title="Trang trắng, dùng mặc định của gói vietphys (Ctrl+N)" onClick={() => p.onNew('toi-gian')}><div className="pic blank" /><b>Tài liệu trống</b></button>
            <button className="tpl" title="Ôn tập theo bài: yêu cầu cần đạt, kiến thức cơ bản và nâng cao, ghi nhớ, lỗi thường gặp, ví dụ có lời giải, luyện tập ba phần" onClick={p.onReview}><div className="pic"><img src="./on-tap-chuong.png" alt="" onError={(e) => { e.currentTarget.style.visibility = 'hidden'; }} /></div><b>Ôn tập chương</b></button>
            {Object.entries<any>(G.PRESETS).filter(([id]) => id !== 'toi-gian').map(([id, t]) => <div key={id} className="tpl-wrap"><button className="tpl" title={t.desc} onClick={() => p.onNew(id)}><div className="pic"><img src={imgUrl('doc-' + id)} alt="" onError={(e) => { e.currentTarget.style.visibility = 'hidden'; }} /></div><b>{t.label}</b></button>
              {p.canBack && <button className="tpl-style" title="Giữ nguyên nội dung tài liệu đang mở, chỉ đổi sang định dạng của mẫu này" onClick={() => p.onApplyStyle(fromPreset(id).state, t.label)}>Chỉ lấy định dạng</button>}</div>)}
          </div>
          {([['Mẫu vietphys', mine.filter((t) => t.origin !== 'user')], ['Mẫu của tôi', mine.filter((t) => t.origin === 'user')]] as [string, any[]][]).filter(([, l]) => l.length).map(([title, l]) => <div key={title}><h2>{title}</h2><div className="tpl-grid">{l.map((t) => <div key={t.id} className="tpl mine"><button onClick={() => p.onNewFrom(t)}><div className="pic"><img src={t.thumb ? 'data:image/png;base64,' + t.thumb : imgUrl('doc-' + (t.state?.docType || 'toi-gian'))} alt="" /></div><b>{t.name}</b></button>
            {p.canBack && t.state && <button className="tpl-style" title="Giữ nguyên nội dung tài liệu đang mở, chỉ đổi sang định dạng của mẫu này" onClick={() => p.onApplyStyle(t.state, t.name)}>Chỉ lấy định dạng</button>}
            {t.origin !== 'bundled' && <button className="icon del" title="Xóa mẫu" onClick={async () => { const r = await window.vps.message({ type: 'question', message: `Xóa mẫu “${t.name}”?`, buttons: ['Giữ lại', 'Xóa'], defaultId: 0, cancelId: 0 }); if (r !== 1) return; await window.vps.library.remove('templates', t.id); setMine(mine.filter((x) => x.id !== t.id)); }}><Trash2 size={14} /></button>}</div>)}</div></div>)}
          {p.start && p.settings.recent.length > 0 && <><h2>Gần đây</h2><Recent files={p.settings.recent.slice(0, 5)} onOpen={p.onOpen} /></>}
        </>}
        {page === 'recent' && <><h2>Gần đây</h2>{p.settings.recent.length ? <Recent files={p.settings.recent} onOpen={p.onOpen} /> : <p className="note">Chưa có tệp nào.</p>}
          {(p.settings.projects || []).length > 0 && <><h2>Dự án gần đây</h2><div className="recent">{(p.settings.projects || []).map((d) => <button key={d} onClick={() => openProject(d)}><FolderGit2 size={18} /><b>{d.split(/[\\/]/).pop()}</b><span>{d}</span></button>)}</div></>}</>}
        {page === 'project' && <>
          {p.project ? <>
            <h2>Dự án {p.project.name}</h2>
            <p className="note">Bấm một tài liệu để mở. Tài liệu chính được nhập cùng mọi tệp con (#include) của nó; tệp con mở riêng sẽ được hỏi trước.</p>
            <ProjectPanel big project={p.project} current={p.currentFile} onOpen={(f) => { p.onOpenProjectFile(f); }} onRefresh={p.onRefreshProject} />
            <div className="row" style={{ marginTop: 12, gap: 8, display: 'flex' }}><button onClick={() => openProject()}>Mở dự án khác…</button><button onClick={() => { p.onCloseProject(); setPage('new'); }}>Đóng dự án</button></div>
          </> : <p className="note">Chưa mở dự án nào.</p>}
        </>}
        {page === 'settings' && <div className="settings">
          <h2>Cài đặt</h2>
          <div className="field"><label>Thư viện vietphys</label>
            <div className="row"><input readOnly value={p.settings.libraryDir || 'Bản đi kèm app'} />
              <button onClick={async () => { const d = await window.vps.openDialog({ dir: true }); if (!d) return; const r = await p.onSettings({ libraryDir: d }); setMsg(r.ok ? 'Đã dùng thư viện tại ' + d : r.error || 'Lỗi'); }}>Chọn thư mục…</button>
              {p.settings.libraryDir && <><button onClick={async () => { const r = await p.onSettings({ libraryDir: p.settings.libraryDir }); setMsg(r.ok ? 'Đã nạp lại thư viện' : r.error || 'Lỗi'); }}>Nạp lại</button><button onClick={async () => { await p.onSettings({ libraryDir: '' }); setMsg('Dùng bản đi kèm app'); }}>Dùng bản đi kèm</button></>}</div>
            <small>Trỏ tới repo vietphys-typst để app dùng ngay thư viện, tùy chọn (preamble-builder) và mẫu trong repo. Sửa xong bấm Nạp lại, không cần cài lại app. App chỉ ghi vào repo khi bạn chọn “Đưa vào bộ mẫu vietphys” hoặc lưu hình vào thư viện.</small></div>
          <div className="field"><label>Tác giả mặc định</label><input value={p.settings.author || ''} onChange={(e) => p.onSettings({ author: e.target.value })} /></div>
          {msg && <p className="note">{msg}</p>}
          <p className="note">Vietphys Studio {p.version} · {p.typst || 'không tìm thấy Typst'}</p>
        </div>}
      </main>
    </div>
  );
}

const Recent = ({ files, onOpen }: { files: string[]; onOpen: (p: string) => void }) => <div className="recent">{files.map((f) => <button key={f} onClick={() => onOpen(f)}><FileText size={18} /><b>{f.split(/[\\/]/).pop()}</b><span>{f}</span></button>)}</div>;
