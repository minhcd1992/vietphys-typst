import React, { useState, useMemo } from 'react';
import { Copy, Check, Download, FileCode, Database } from 'lucide-react';
import { useStore } from '../store/useStore';
import { transpileToCeTZ } from '../lib/transpiler';

interface Token {
  text: string;
  type: 'keyword' | 'func' | 'prop' | 'string' | 'comment' | 'number' | 'plain';
}

// Tokenize a line into syntax-highlighted segments cleanly without HTML string replaces
function tokenizeLine(line: string): Token[] {
  if (line.trim().startsWith('//')) {
    return [{ text: line, type: 'comment' }];
  }

  const tokens: Token[] = [];
  // Token matching regex in precedence order
  const regex =
    /("(?:[^"\\]|\\.)*"|\$[^$]*\$|\/\/.*)|(#import|#set|#cetz\.canvas|import cetz\.draw: \*|let|range|calc\.[a-z0-9_-]+|on-layer|merge-path|\bfor\b|\bin\b)|(cetz\.decorations\.[a-z0-9_-]+|cetz\.angle\.[a-z0-9_-]+|\b(?:line|circle|arc|rect|bezier|catmull|content|group|set-origin|rotate|scale)\b)|([a-zA-Z_-]+:)|(-?\b\d+(?:\.\d+)?(?:pt|deg|cm|%)?\b)|(\s+|[^\s\w"'$]+|[a-zA-Z0-9_-]+)/g;

  let match: RegExpExecArray | null;
  while ((match = regex.exec(line)) !== null) {
    const [full, str, kw, fn, prop, num, rest] = match;
    if (str) {
      if (str.startsWith('//')) tokens.push({ text: str, type: 'comment' });
      else tokens.push({ text: str, type: 'string' });
    } else if (kw) {
      tokens.push({ text: kw, type: 'keyword' });
    } else if (fn) {
      tokens.push({ text: fn, type: 'func' });
    } else if (prop) {
      tokens.push({ text: prop, type: 'prop' });
    } else if (num) {
      tokens.push({ text: num, type: 'number' });
    } else {
      tokens.push({ text: rest || full, type: 'plain' });
    }
  }

  return tokens.length > 0 ? tokens : [{ text: line, type: 'plain' }];
}

export const CodePanel: React.FC = () => {
  const { shapes, canvasConfig, importAST } = useStore();
  const [copied, setCopied] = useState(false);
  const [showJsonModal, setShowJsonModal] = useState(false);
  const [jsonInput, setJsonInput] = useState('');


  // Realtime generated Typst CeTZ 0.5.1 code (0ms delay)
  const typstCode = useMemo(
    () => transpileToCeTZ(shapes, canvasConfig),
    [shapes, canvasConfig]
  );

  const lines = useMemo(() => typstCode.split('\n'), [typstCode]);

  const handleCopy = () => {
    navigator.clipboard.writeText(typstCode);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };

  const handleDownload = () => {
    const blob = new Blob([typstCode], { type: 'text/plain;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'cetz_diagram.typ';
    a.click();
    URL.revokeObjectURL(url);
  };

  const handleOpenJsonModal = () => {
    setJsonInput(JSON.stringify(shapes, null, 2));
    setShowJsonModal(true);
  };

  const handleApplyJson = () => {
    try {
      const parsed = JSON.parse(jsonInput);
      if (Array.isArray(parsed)) {
        importAST(parsed);
        setShowJsonModal(false);
      } else {
        alert('Dữ liệu JSON AST phải là một mảng Shape[]');
      }
    } catch (e) {
      alert(`Lỗi cú pháp JSON: ${e instanceof Error ? e.message : String(e)}`);
    }
  };

  return (
    <div
      className={"flex flex-col h-full border-l text-xs transition-colors duration-150 bg-white border-slate-200 text-slate-800"}
    >
      {/* Code Header */}
      <div
        className={"flex items-center justify-between px-3 py-2 border-b shrink-0 transition-colors bg-slate-50 border-slate-200"}
      >
        <div className="flex items-center gap-2">
          <FileCode className={"w-4 h-4 text-sky-600"} />
          <span className={"font-semibold text-slate-800"}>
            Typst CeTZ 0.5.1 Code
          </span>
          <span
            title="Mã được sinh từ hình vẽ. Chỉnh đối tượng bằng thanh thuộc tính hoặc JSON AST; chưa hỗ trợ sửa CeTZ đồng bộ ngược về Canvas."
            className={"text-[10px] px-1.5 py-0.2 rounded font-mono border text-emerald-700 bg-emerald-100 border-emerald-300"}
          >
            Mã tự sinh
          </span>
        </div>

        <div className="flex items-center gap-1.5">
          <button
            onClick={handleCopy}
            className={`flex items-center gap-1 px-2.5 py-1 rounded transition text-xs font-medium cursor-pointer ${
              copied
                ? 'bg-emerald-600 text-white'
                : 'bg-white hover:bg-slate-100 text-slate-700 border border-slate-300 shadow-2xs'
            }`}
            title="Copy mã Typst sang Clipboard"
          >
            {copied ? <Check className="w-3.5 h-3.5" /> : <Copy className="w-3.5 h-3.5" />}
            <span>{copied ? 'Đã chép!' : 'Copy'}</span>
          </button>

          <button
            onClick={handleDownload}
            className={"flex items-center gap-1 px-2 py-1 rounded transition text-xs cursor-pointer bg-white hover:bg-slate-100 text-slate-700 border border-slate-300 shadow-2xs"}
            title="Tải về file .typ"
          >
            <Download className="w-3.5 h-3.5" />
            <span>.typ</span>
          </button>

          <button
            onClick={handleOpenJsonModal}
            className={"p-1 rounded transition cursor-pointer text-slate-500 hover:text-slate-800 hover:bg-slate-200"}
            title="Xem / Nhập JSON AST"
          >
            <Database className="w-3.5 h-3.5" />
          </button>
        </div>
      </div>

      {/* Code Container */}
      <div
        className={"flex-1 overflow-auto p-3 font-mono text-[12px] leading-relaxed select-text transition-colors bg-[#fafafa]"}
      >
        {lines.map((line, idx) => {
          const tokens = tokenizeLine(line);
          return (
            <div
              key={idx}
              className={"px-1 rounded transition flex items-start hover:bg-slate-200/50"}
            >
              <span
                className={"inline-block w-8 select-none text-right pr-3 font-mono text-[11px] shrink-0 text-slate-400"}
              >
                {idx + 1}
              </span>
              <span className="whitespace-pre flex-1">
                {tokens.map((tok, tIdx) => {
                  let cls = 'text-slate-800';
                  if (tok.type === 'comment') {
                    cls = 'text-slate-400 italic';
                  } else if (tok.type === 'keyword') {
                    cls = 'text-indigo-600 font-semibold';
                  } else if (tok.type === 'func') {
                    cls = 'text-sky-600 font-semibold';
                  } else if (tok.type === 'prop') {
                    cls = 'text-amber-700 font-medium';
                  } else if (tok.type === 'string') {
                    cls = 'text-emerald-600';
                  } else if (tok.type === 'number') {
                    cls = 'text-teal-600';
                  }

                  return (
                    <span key={tIdx} className={cls}>
                      {tok.text}
                    </span>
                  );
                })}
              </span>
            </div>
          );
        })}
      </div>

      {/* Footer Info */}
      <div
        className={"px-3 py-1.5 border-t flex items-center justify-between text-[11px] shrink-0 transition-colors bg-slate-50 border-slate-200 text-slate-500"}
      >
        <span>Đối tượng AST: {shapes.length}</span>
        <span>Hệ tọa độ: cm (Y hướng lên)</span>
      </div>

      {/* JSON AST Modal */}
      {showJsonModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs flex items-center justify-center p-4 z-50">
          <div
            className={"border rounded-lg w-full max-w-2xl max-h-[80vh] flex flex-col shadow-2xl bg-white border-slate-200"}
          >
            <div
              className={"flex items-center justify-between px-4 py-2.5 border-b border-slate-200"}
            >
              <span className={"font-semibold text-sm text-slate-800"}>
                JSON AST (Scene Graph)
              </span>
              <button
                onClick={() => setShowJsonModal(false)}
                className={"cursor-pointer text-slate-500 hover:text-black"}
              >
                ✕
              </button>
            </div>
            <div className="flex-1 p-3 overflow-hidden">
              <textarea
                value={jsonInput}
                onChange={(e) => setJsonInput(e.target.value)}
                className={"w-full h-80 border rounded p-2 text-xs font-mono focus:outline-hidden bg-slate-50 border-slate-200 text-slate-800"}
              />
            </div>
            <div
              className={"flex items-center justify-end gap-2 px-4 py-2 border-t border-slate-200"}
            >
              <button
                onClick={() => setShowJsonModal(false)}
                className={"px-3 py-1 rounded cursor-pointer bg-slate-100 hover:bg-slate-200 text-slate-700 border border-slate-300"}
              >
                Hủy
              </button>
              <button
                onClick={handleApplyJson}
                className="px-3 py-1 rounded bg-sky-600 hover:bg-sky-500 text-white font-medium cursor-pointer"
              >
                Áp dụng AST
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
