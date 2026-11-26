import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import tailwindcss from '@tailwindcss/vite';

// generator.js của preamble-builder là nguồn duy nhất cho template và tùy chọn vietphys.
const umdGenerator = {
  name: 'vietphys-generator',
  enforce: 'pre',
  transform(code, id) {
    if (id.split('?')[0].endsWith('generator.js') && id.includes('preamble-builder')) {
      return { code: 'const module = { exports: {} };\n' + code + '\nexport default module.exports;\n', map: null };
    }
  },
};

// Bảng vẽ dùng thẳng mã nguồn DrawCetz (chỉ đọc). Đổi chỗ bằng biến môi trường DRAWCETZ_DIR.
const drawDir = process.env.DRAWCETZ_DIR || path.join(os.homedir(), 'Documents', 'DrawCetz');
const drawSrc = path.join(drawDir, 'src').split(path.sep).join('/');
if (!fs.existsSync(path.join(drawSrc, 'store/useStore.ts'))) {
  throw new Error('Không thấy DrawCetz tại ' + drawDir + '. Đặt biến môi trường DRAWCETZ_DIR trỏ tới thư mục DrawCetz.');
}
const drawcetzCss = {
  name: 'drawcetz-css',
  enforce: 'pre',
  transform(code, id) {
    if (id.split('?')[0].endsWith('/src/index.css') && id.includes('DrawCetz')) {
      return { code: code.replace('@import "tailwindcss";', '@import "tailwindcss" source("' + drawSrc + '");'), map: null };
    }
  },
};

export default defineConfig({
  base: './',
  plugins: [umdGenerator, drawcetzCss, tailwindcss(), react()],
  resolve: { alias: { '@drawcetz': drawSrc }, dedupe: ['react', 'react-dom'] },
  build: {
    outDir: 'out', emptyOutDir: true, chunkSizeWarningLimit: 4000, target: 'chrome130',
    rollupOptions: { input: { index: 'index.html', draw: 'draw.html' } },
  },
});
