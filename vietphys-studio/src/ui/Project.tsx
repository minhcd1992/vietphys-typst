// Bảng "Dự án": cây thư mục các tệp .typ của một thư mục dự án.
// Tài liệu chính (biên dịch độc lập, không bị tệp khác #include) đứng đầu; mở tệp nào thì app nhập cả các tệp con của nó.
import { useMemo, useState } from 'react';
import { ChevronDown, ChevronRight, FileCode2, FileText, Folder, RefreshCw, Search } from 'lucide-react';
import type { Project, ProjectFile } from '../types.ts';

interface Tree { name: string; path: string; dirs: Map<string, Tree>; files: ProjectFile[] }
function buildTree(files: ProjectFile[]): Tree {
  const root: Tree = { name: '', path: '', dirs: new Map(), files: [] };
  for (const f of files) {
    const parts = f.rel.split('/');
    let t = root;
    for (const d of parts.slice(0, -1)) {
      if (!t.dirs.has(d)) t.dirs.set(d, { name: d, path: t.path ? t.path + '/' + d : d, dirs: new Map(), files: [] });
      t = t.dirs.get(d)!;
    }
    t.files.push(f);
  }
  return root;
}
const fold = (s: string) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/đ/gi, 'd').toLowerCase();

export function ProjectPanel({ project, current, onOpen, onRefresh, big = false }: {
  project: Project; current: string | null; onOpen: (f: ProjectFile) => void; onRefresh: () => void; big?: boolean;
}) {
  const [q, setQ] = useState('');
  const [closed, setClosed] = useState<Set<string>>(() => new Set());
  const mains = project.files.filter((f) => f.main);
  const shown = useMemo(() => (q.trim() ? project.files.filter((f) => fold(f.rel + ' ' + f.title).includes(fold(q.trim()))) : project.files), [q, project]);
  const tree = useMemo(() => buildTree(shown), [shown]);
  const tip = (f: ProjectFile) => [f.title, f.rel, f.main ? 'Tài liệu chính' : f.includedBy.length ? 'Được gộp vào: ' + f.includedBy.join(', ') : f.standalone ? 'Biên dịch độc lập' : 'Tệp phụ (hình, cấu hình…)', f.includes.length ? 'Gộp ' + f.includes.length + ' tệp con' : ''].filter(Boolean).join('\n');
  const row = (f: ProjectFile, depth: number, label?: string) => (
    <button key={f.rel + (label ? ':m' : '')} className={'pj-file' + (f.main ? ' main' : f.includedBy.length ? ' part' : f.standalone ? '' : ' aux') + (current === f.file ? ' on' : '')} style={{ paddingLeft: 8 + depth * 14 }} title={tip(f)} onClick={() => onOpen(f)}>
      {f.main ? <FileText size={14} /> : <FileCode2 size={14} />}
      <span className="nm">{label || f.rel.split('/').pop()}{label && <small>{f.rel}</small>}</span>
      {f.includes.length > 0 && <em>+{f.includes.length}</em>}
    </button>
  );
  const walk = (t: Tree, depth: number): React.ReactNode[] => [
    ...[...t.dirs.values()].map((d) => {
      const open = q.trim() !== '' || !closed.has(d.path);
      return <div key={'d:' + d.path}>
        <button className="pj-dir" style={{ paddingLeft: 6 + depth * 14 }} onClick={() => setClosed((s) => { const n = new Set(s); if (n.has(d.path)) n.delete(d.path); else n.add(d.path); return n; })}>
          {open ? <ChevronDown size={13} /> : <ChevronRight size={13} />}<Folder size={14} /><span className="nm">{d.name}</span>
        </button>
        {open && walk(d, depth + 1)}
      </div>;
    }),
    ...t.files.map((f) => row(f, depth)),
  ];
  return (
    <div className={'project' + (big ? ' big' : '')}>
      <div className="pj-head">
        <b title={project.dir}>{project.name}</b>
        <button className="icon" title="Quét lại thư mục" onClick={onRefresh}><RefreshCw size={13} /></button>
      </div>
      <label className="pj-search"><Search size={13} /><input placeholder="Tìm tệp…" value={q} onChange={(e) => setQ(e.target.value)} /></label>
      <div className="pj-list">
        {!q.trim() && mains.length > 0 && <>
          <h6>Tài liệu chính</h6>
          {mains.map((f) => row(f, 0, f.title || f.rel.split('/').pop()))}
          <h6>Tất cả tệp</h6>
        </>}
        {walk(tree, 0)}
        {!shown.length && <p className="note">Không có tệp .typ nào.</p>}
      </div>
      <p className="pj-legend"><span className="lg-main">Tài liệu chính</span> · <span>tệp con (được #include)</span> · <span className="lg-aux">tệp phụ</span></p>
    </div>
  );
}
