import React from 'react';
import { Undo2, Redo2, Trash2, Grid, Magnet } from 'lucide-react';
import { useStore } from '../store/useStore';
import { DrawingToolbar } from './DrawingToolbar';
import { PhysicsLibrary } from './PhysicsLibrary';

export const TopBar: React.FC = () => {
  const {
    setActiveTool,
    undo,
    redo,
    canUndo,
    canRedo,
    deleteSelected,
    clearAll,
    selectedIds,
    shapes,
    selectAll,
    canvasConfig,
    setCanvasConfig,
  } = useStore();

  // Global hotkeys for tools
  React.useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.target instanceof HTMLInputElement || e.target instanceof HTMLTextAreaElement || e.target instanceof HTMLSelectElement) return;
      if (e.ctrlKey || e.metaKey || e.altKey) return;

      const k = e.key.toLowerCase();
      if (k === 'v') setActiveTool('select');
      else if (k === 't') setActiveTool('text');
      else if (k === 'p') setActiveTool('point');
      else if (k === 'l') setActiveTool('polyline');
      else if (k === 'b') setActiveTool('bezier');
      else if (k === 'c') setActiveTool('catmull');
      else if (k === 'o') setActiveTool('circle');
      else if (k === 'a') setActiveTool('arc');
      else if (k === 'r') setActiveTool('rect');
      else if (k === 'f') setActiveTool('plot');
      else if (k === 'w') setActiveTool('wave');
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [setActiveTool]);

  return (
    <header className={"flex flex-col border-b select-none z-30 transition-colors border-slate-200 bg-white text-slate-900 shadow-xs"}>
      {/* Top Utility Header */}
      <div className={"flex items-center justify-between px-4 py-2 border-b transition-colors border-slate-200 bg-slate-50/90"}>
        <div className="flex items-center gap-3">
          <div className="flex items-center gap-2">
            <div className="w-7 h-7 rounded-lg bg-linear-to-tr from-sky-600 to-indigo-500 flex items-center justify-center font-bold text-white shadow-md text-sm">
              C
            </div>
            <span className="font-semibold text-sm tracking-wide bg-linear-to-r from-sky-400 to-indigo-400 bg-clip-text text-transparent">
              CeTZ Studio
            </span>
            <span className={"text-[10px] font-mono px-1.5 py-0.5 rounded border bg-sky-100 text-sky-700 border-sky-300"}>
              CeTZ 0.5.1
            </span>
          </div>

          <div className={"h-4 w-px mx-1 bg-slate-300"} />

          {/* Undo / Redo */}
          <div className="flex items-center gap-1">
            <button
              onClick={undo}
              disabled={!canUndo()}
              className={"p-1.5 rounded disabled:opacity-30 disabled:hover:bg-transparent transition cursor-pointer hover:bg-slate-200 text-slate-700"}
              title="Undo (Ctrl+Z)"
            >
              <Undo2 className="w-4 h-4" />
            </button>
            <button
              onClick={redo}
              disabled={!canRedo()}
              className={"p-1.5 rounded disabled:opacity-30 disabled:hover:bg-transparent transition cursor-pointer hover:bg-slate-200 text-slate-700"}
              title="Redo (Ctrl+Y)"
            >
              <Redo2 className="w-4 h-4" />
            </button>
            {selectedIds.length > 0 && (
              <button
                onClick={deleteSelected}
                className={"p-1.5 rounded transition cursor-pointer hover:bg-red-100 text-red-600"}
                title="Xóa đối tượng đang chọn (Delete)"
              >
                <Trash2 className="w-4 h-4" />
              </button>
            )}
            {shapes.length > 0 && (
              <button
                onClick={() => {
                  setActiveTool('select');
                  selectAll();
                }}
                className={`px-2 py-1 text-[11px] rounded transition cursor-pointer ${
                  selectedIds.length === shapes.length && shapes.length > 0
                    ? 'bg-sky-600 text-white font-medium shadow-2xs'
                    : 'hover:bg-slate-200 text-slate-600 hover:text-slate-900'
                }`}
                title="Chọn tất cả đối tượng (Ctrl+A)"
              >
                Chọn tất cả {selectedIds.length > 0 ? `(${selectedIds.length}/${shapes.length})` : ''}
              </button>
            )}
            <button
              onClick={() => {
                if (confirm('Xóa sạch toàn bộ bản vẽ?')) clearAll();
              }}
              className={"px-2 py-1 text-[11px] rounded transition cursor-pointer hover:bg-slate-200 text-slate-600 hover:text-slate-900"}
              title="Làm mới Canvas"
            >
              Làm mới
            </button>
          </div>
        </div>

        {/* Center: Grid & Snap Settings */}
        <div className="flex items-center gap-2 text-xs">
          <PhysicsLibrary />
          {/* Snap toggle */}
          <button
            onClick={() => setCanvasConfig({ snap: !canvasConfig.snap })}
            className={`flex items-center gap-1.5 px-2.5 py-1 rounded-md transition border cursor-pointer ${
              canvasConfig.snap
                ? 'bg-amber-50 border-amber-400 text-amber-800 font-medium'
                : 'bg-white border-slate-300 text-slate-600'
            }`}
            title="Bật/Tắt Bắt điểm từ tính (Magnetic Snapping)"
          >
            <Magnet className="w-3.5 h-3.5" />
            <span>Snap</span>
          </button>

          {/* Grid step selector */}
          <div className={"flex items-center gap-1 px-2 py-1 rounded-md border bg-white border-slate-300 text-slate-800"}>
            <Grid className={"w-3.5 h-3.5 text-slate-500"} />
            <select
              value={String(canvasConfig.gridStep)}
              onChange={(e) => setCanvasConfig({ gridStep: parseFloat(e.target.value) })}
              className="bg-transparent text-xs border-0 focus:outline-hidden cursor-pointer"
              title="Bước lưới (Grid Step)"
            >
              <option value="0.1" className={'bg-white text-slate-900'}>0.1</option>
              <option value="0.2" className={'bg-white text-slate-900'}>0.2</option>
              <option value="0.5" className={'bg-white text-slate-900'}>0.5</option>
              <option value="1" className={'bg-white text-slate-900'}>1.0</option>
            </select>
          </div>

          {/* CeTZ canvas length */}
          <div className={"flex items-center gap-1 px-2 py-1 rounded-md border bg-white border-slate-300 text-slate-800"}>
            <span className={"text-[11px] text-slate-500"}>Length:</span>
            <select
              value={String(canvasConfig.length)}
              onChange={(e) => setCanvasConfig({ length: parseFloat(e.target.value) })}
              className="bg-transparent text-xs border-0 focus:outline-hidden cursor-pointer"
              title="Tỉ lệ length của cetz.canvas"
            >
              <option value="0.85" className={'bg-white text-slate-900'}>0.85cm</option>
              <option value="0.9" className={'bg-white text-slate-900'}>0.9cm</option>
              <option value="1" className={'bg-white text-slate-900'}>1.0cm</option>
              <option value="1.2" className={'bg-white text-slate-900'}>1.2cm</option>
              <option value="1.5" className={'bg-white text-slate-900'}>1.5cm</option>
            </select>
          </div>
        </div>

      </div>

      <DrawingToolbar />
    </header>
  );
};
