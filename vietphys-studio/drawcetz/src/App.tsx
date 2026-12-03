import React, { useEffect, useState } from 'react';
import { TopBar } from './components/TopBar';
import { PropertyBar } from './components/PropertyBar';
import { InteractiveCanvas } from './components/InteractiveCanvas';
import { CodePanel } from './components/CodePanel';
import { ToolInspector } from './components/ToolInspector';
import { PanelRightClose, PanelRightOpen } from 'lucide-react';

export function App() {
  const [showCodePanel, setShowCodePanel] = useState(true);
  const [panelWidth, setPanelWidth] = useState(440); // px
  const [isResizing, setIsResizing] = useState(false);

  // Split-pane resizing logic
  const handlePointerDownResize = (e: React.PointerEvent) => {
    e.preventDefault();
    setIsResizing(true);
  };

  useEffect(() => {
    const handlePointerMove = (e: PointerEvent) => {
      if (!isResizing) return;
      const newWidth = Math.max(300, Math.min(800, window.innerWidth - e.clientX));
      setPanelWidth(newWidth);
    };

    const handlePointerUp = () => {
      if (isResizing) setIsResizing(false);
    };

    if (isResizing) {
      window.addEventListener('pointermove', handlePointerMove);
      window.addEventListener('pointerup', handlePointerUp);
    }
    return () => {
      window.removeEventListener('pointermove', handlePointerMove);
      window.removeEventListener('pointerup', handlePointerUp);
    };
  }, [isResizing]);

  return (
    <div className={"w-screen h-screen flex flex-col overflow-hidden transition-colors duration-150 bg-slate-50 text-slate-900"}>
      {/* 1. Global Navigation & Tool Groups */}
      <TopBar />

      {/* 2. Contextual Property Bar */}
      <PropertyBar />

      {/* 3. Main Workspace Area (Split Canvas & Realtime Typst CeTZ Code Panel) */}
      <main className="flex-1 flex overflow-hidden relative">
        <ToolInspector />
        {/* Left: Interactive Canvas */}
        <section className="flex-1 h-full relative overflow-hidden" aria-label="Interactive Canvas">
          <InteractiveCanvas />

          {/* Toggle Code Panel Floating Button */}
          <button
            onClick={() => setShowCodePanel(!showCodePanel)}
            className={"absolute top-3 right-3 z-30 p-2 rounded-lg border shadow-lg backdrop-blur-xs transition cursor-pointer bg-white/95 hover:bg-slate-100 text-slate-700 hover:text-slate-900 border-slate-300"}
            title={showCodePanel ? 'Thu gọn Panel Code' : 'Mở Panel Code CeTZ'}
          >
            {showCodePanel ? <PanelRightClose className="w-4 h-4" /> : <PanelRightOpen className="w-4 h-4" />}
          </button>
        </section>

        {/* Resizable Divider */}
        {showCodePanel && (
          <div
            onPointerDown={handlePointerDownResize}
            className={`w-1 hover:w-1.5 cursor-col-resize transition-colors z-30 ${
              isResizing
                ? 'bg-sky-500 w-1.5'
                : 'bg-slate-300 hover:bg-sky-500'
            }`}
            title="Kéo để điều chỉnh kích thước"
          />
        )}

        {/* Right: Realtime CeTZ 0.5.1 Code Panel */}
        {showCodePanel && (
          <aside
            style={{ width: `${panelWidth}px` }}
            className="h-full relative overflow-hidden shrink-0 shadow-2xl"
            aria-label="CeTZ 0.5.1 Code Output"
          >
            <CodePanel />
          </aside>
        )}
      </main>
    </div>
  );
}

export default App;
