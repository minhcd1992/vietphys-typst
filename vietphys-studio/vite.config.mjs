import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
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

// Bảng vẽ: mã nguồn DrawCetz đóng gói sẵn trong thư mục drawcetz/ của app (xem drawcetz/README.md).
// Muốn thử một bản DrawCetz khác (repo riêng) thì đặt biến môi trường DRAWCETZ_DIR trỏ tới thư mục đó.
const here = path.dirname(fileURLToPath(import.meta.url));
const drawDir = process.env.DRAWCETZ_DIR || path.join(here, 'drawcetz');
const drawSrc = path.resolve(drawDir, 'src').split(path.sep).join('/');
if (!fs.existsSync(path.join(drawSrc, 'store/useStore.ts'))) {
  throw new Error('Không thấy mã bảng vẽ DrawCetz tại ' + drawDir + ' (thiếu thư mục drawcetz/src?).');
}
const drawcetzCss = {
  name: 'drawcetz-css',
  enforce: 'pre',
  transform(code, id) {
    if (id.split('?')[0].toLowerCase() === (drawSrc + '/index.css').toLowerCase()) {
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
