// Giao diện Vietphys Preamble Builder. Toàn bộ logic sinh code nằm trong generator.js.
(() => {
  'use strict';
  const G = window.VPGen;
  const STORE = 'vp-preamble-builder-v1';
  const IMG = (id) => 'img/' + id + '.png';
  const $ = (s, r = document) => r.querySelector(s);

  // ---------- DOM ----------
  function h(tag, attrs, ...kids) {
    const el = document.createElement(tag);
    for (const [k, v] of Object.entries(attrs || {})) {
      if (v == null || v === false) continue;
      if (k === 'class') el.className = v;
      else if (k === 'text') el.textContent = v;
      else if (k === 'html') el.innerHTML = v;
      else if (k.startsWith('on')) el.addEventListener(k.slice(2), v);
      else if (k === 'style') el.style.cssText = v;
      else if (k in el && typeof v !== 'string') el[k] = v;
      else el.setAttribute(k, v === true ? '' : v);
    }
    for (const kid of kids.flat(Infinity)) {
      if (kid == null || kid === false) continue;
      el.append(kid instanceof Node ? kid : document.createTextNode(String(kid)));
    }
    return el;
  }
  const img = (id, cls) => h('img', { src: IMG(id), alt: id, loading: 'lazy', class: cls });
  const code = (s) => h('code', {}, s);

  // ---------- Trạng thái ----------
  function deepMerge(base, saved) {
    if (Array.isArray(base) || typeof base !== 'object' || base === null) return saved === undefined ? base : saved;
    const out = { ...base };
    for (const k of Object.keys(saved || {})) out[k] = k in base ? deepMerge(base[k], saved[k]) : saved[k];
    return out;
  }
  function load() {
    try {
      const raw = localStorage.getItem(STORE);
      if (!raw) return null;
      const saved = JSON.parse(raw);
      return deepMerge(G.baseState(saved.engine === 'workbook' ? 'workbook' : 'setup'), saved);
    } catch (e) { return null; }
  }
  function save() { try { localStorage.setItem(STORE, JSON.stringify(S)); } catch (e) { /* bỏ qua */ } }
  let S = load() || G.stateForPreset('bai-hoc');

  function commit(structural) {
    save();
    if (structural) renderForm();
    updateOut();
  }

  // ---------- Trường nhập dùng chung ----------
  const themeHex = () => (S.theme.mode === 'color' ? S.theme.color : G.THEME_PRESETS[S.theme.preset][0]);
  const isChanged = (f, v) => !f.sub && String(v) !== String(f.d);

  function textInput(value, onInput, { mono, ph, list } = {}) {
    return h('input', { type: 'text', value, class: mono ? 'mono' : null, placeholder: ph || '', list,
      spellcheck: 'false', oninput: (e) => onInput(e.target.value) });
  }
  function toggle(checked, onChange, label, disabled) {
    return h('label', { class: 'toggle' },
      h('input', { type: 'checkbox', checked, disabled, onchange: (e) => onChange(e.target.checked) }),
      h('span', { class: 'tk' }), label ? h('span', {}, label) : null);
  }
  function seg(opts, cur, onPick) {
    return h('div', { class: 'seg' }, opts.map(([v, label]) =>
      h('button', { type: 'button', class: String(v) === String(cur) ? 'on' : null, onclick: () => onPick(v) }, label)));
  }
  function gallery(opts, cur, imgOf, onPick, big) {
    return h('div', { class: 'gallery' + (big ? ' big' : '') }, opts.map(([v, label]) => {
      const id = imgOf(v);
      const on = String(v) === String(cur);
      return id
        ? h('button', { type: 'button', class: 'gtile' + (on ? ' on' : ''), onclick: () => onPick(v) }, h('div', { class: 'pic' }, img(id)), h('span', {}, label))
        : h('button', { type: 'button', class: 'gtile txt' + (on ? ' on' : ''), onclick: () => onPick(v) }, h('span', {}, label));
    }));
  }

  function colorControl(f, vals, wrap) {
    const allowAuto = f.d === 'auto' || f.d === '' || f.allowAuto;
    const autoVal = f.d === '' ? '' : 'auto';
    const v = vals[f.k];
    const isAuto = v === 'auto' || v === '';
    const picker = h('input', { type: 'color', value: isAuto ? themeHex() : v });
    const hex = textInput(isAuto ? '' : v, (t) => {
      const m = t.trim().match(/^#?([0-9a-fA-F]{6})$/);
      if (m) { vals[f.k] = '#' + m[1].toUpperCase(); picker.value = vals[f.k]; mark(); commit(false); }
    }, { mono: true, ph: isAuto ? 'theo theme (auto)' : '#RRGGBB' });
    hex.classList.add('hex');
    const mark = () => wrap.classList.toggle('changed', isChanged(f, vals[f.k]));
    picker.addEventListener('input', () => { vals[f.k] = picker.value.toUpperCase(); hex.value = vals[f.k]; mark(); commit(false); });
    picker.addEventListener('change', () => commit(true));
    return h('div', { class: 'color-row' }, picker, hex,
      allowAuto ? h('button', { type: 'button', class: 'btn small', title: 'Dùng màu theme (auto)',
        onclick: () => { vals[f.k] = autoVal; commit(true); } }, isAuto ? '✓ auto' : 'auto') : null);
  }

  function fieldEl(f, vals, opts = {}) {
    const v = vals[f.k];
    const wrap = h('div', { class: 'field' + (isChanged(f, v) ? ' changed' : '') + (f.gallery || opts.full ? ' full' : '') });
    const mark = () => wrap.classList.toggle('changed', isChanged(f, vals[f.k]));
    wrap.append(h('label', {}, h('span', {}, f.label), f.sub ? null : code(f.k)));
    let ctl;
    if (f.t === 'str') ctl = textInput(v, (t) => { vals[f.k] = t; mark(); commit(false); });
    else if (f.t === 'raw') ctl = textInput(v, (t) => { vals[f.k] = t.trim(); mark(); commit(false); }, { mono: true, ph: f.ph ? 'auto — ' + f.ph : 'auto' });
    else if (f.t === 'color') ctl = colorControl(f, vals, wrap);
    else if (f.t === 'bool') {
      ctl = f.gallery
        ? gallery([[false, 'Không'], [true, 'Có']], v, (x) => f.gallery[x], (x) => { vals[f.k] = x; commit(true); }, true)
        : toggle(v, (x) => { vals[f.k] = x; commit(true); }, v ? 'Bật' : 'Tắt');
    } else if (f.t === 'sel') {
      ctl = f.gallery
        ? gallery(f.opts, v, (x) => f.gallery[x], (x) => { vals[f.k] = x; commit(true); }, Object.keys(f.gallery).length <= 3 || opts.big)
        : h('select', { onchange: (e) => { vals[f.k] = e.target.value; commit(true); } },
          f.opts.map(([ov, ol]) => h('option', { value: ov, selected: String(ov) === String(v) }, ol)));
    }
    wrap.append(ctl);
    if (f.hint) wrap.append(h('div', { class: 'hint' }, f.hint));
    return wrap;
  }

  function fieldGrid(fields, vals, opts) {
    const shown = fields.filter((f) => G.visible(f, vals));
    const main = shown.filter((f) => !f.adv), adv = shown.filter((f) => f.adv);
    return [
      h('div', { class: 'fields' }, main.map((f) => fieldEl(f, vals, opts))),
      adv.length ? h('details', { class: 'adv' }, h('summary', {}, 'Tùy chỉnh nâng cao (' + adv.length + ')'),
        h('div', { class: 'fields' }, adv.map((f) => fieldEl(f, vals, opts)))) : null,
    ];
  }

  // Lưới thẻ chọn mẫu (header, footer, heading).
  function templatePicker(table, part, opts = {}) {
    const entries = Object.entries(table).filter(([, t]) => !t.workbookOnly || S.engine === 'workbook');
    const cards = h('div', { class: 'cards' + (opts.wide ? ' wide' : '') }, entries.map(([id, t]) => {
      const pic = t.img ? h('div', { class: 'pic' }, img(t.img(part.vals[id] || {}))) : h('div', { class: 'pic empty' }, 'Không dùng');
      return h('button', { type: 'button', class: 'card' + (part.kind === id ? ' on' : ''), onclick: () => { part.kind = id; commit(true); } },
        pic, h('div', { class: 'cap' }, h('b', {}, t.label), h('span', {}, t.desc), t.fn ? h('span', { class: 'fn' }, t.fn) : null));
    }));
    const t = table[part.kind];
    let params = null;
    if (t && t.fields.length) {
      const vals = part.vals[part.kind];
      params = h('div', { class: 'params' },
        h('h3', {}, 'Tham số của ', code(t.fn)),
        t.img ? h('div', { class: 'pic', style: 'background:#fff;border:1px solid var(--line);border-radius:7px;overflow:hidden;margin-bottom:12px' },
          zoomImg(t.img(vals))) : null,
        fieldGrid(t.fields, vals));
    } else if (t && t.fn) {
      params = h('p', { class: 'note' }, code(t.fn + '()'), ' không có tham số.');
    }
    return [cards, params];
  }
  const zoomImg = (id) => { const i = img(id, 'zoomable'); i.addEventListener('click', () => openLightbox(IMG(id))); return i; };

  // ---------- Các mục ----------
  const SECTIONS = [
    { id: 'loai', title: 'Loại tài liệu', desc: 'Chọn điểm xuất phát. Ảnh là trang đầu biên dịch thật từ đúng preamble của preset. Sau đó chỉnh tiếp ở các mục dưới.', render: secDocType },
    { id: 'khung', title: 'Khung & nguồn gói', desc: 'Cách nạp gói, hàm khung (vp-page-setup hay vp-workbook) và thông tin tài liệu.', render: secEngine },
    { id: 'trang', title: 'Trang giấy & chữ', desc: 'Khổ giấy, lề, font, cỡ chữ, giãn dòng.', render: secPage },
    { id: 'mau', title: 'Màu chủ đạo', desc: 'Màu theme áp cho header, footer, heading, hộp kiến thức (các mẫu có color: auto).', render: secTheme },
    { id: 'dau', title: 'Đầu trang (header)', desc: 'Header tự ẩn ở trang có banner chương.', render: () => templatePicker(G.HEADERS, S.header, { wide: true }) },
    { id: 'chan', title: 'Chân trang (footer)', desc: 'Mọi mẫu đều có số trang.', render: () => templatePicker(G.FOOTERS, S.footer, { wide: true }) },
    { id: 'heading', title: 'Tiêu đề mục (= == ===)', desc: 'Tham số heading-theme của vp-page-setup.', render: () => templatePicker(G.HEADINGS, S.heading, { wide: true }) },
    { id: 'phancap', title: 'Phân cấp & đánh số', desc: 'Tham số hierarchy: quyết định số mục, mục lục và tham chiếu.', render: secHierarchy },
    { id: 'cauhoi', title: 'Hiển thị câu hỏi & đáp án', desc: 'vp-exercise-layout: ẩn/hiện đáp án, lời giải, mức độ, nguồn và khoảng cách.', render: secExercise },
    { id: 'kieucau', title: 'Kiểu câu hỏi', desc: 'vp-set-question-style: nhãn câu, đánh dấu đáp án, khung câu.', render: secQStyle },
    { id: 'nhan', title: 'Nhãn chữ', desc: 'vp-set-labels: đổi mọi chữ hiển thị (vd. dịch sang tiếng Anh).', render: secLabels },
    { id: 'modau', title: 'Mở đầu nội dung', desc: 'Mục lục, banner chương và bài đặt ngay sau preamble.', render: secStart },
    { id: 'cuoi', title: 'Phần cuối', desc: 'Lời giải chi tiết và bảng đáp án gom cuối tài liệu.', render: secEnd },
  ];

  function secDocType() {
    return h('div', { class: 'cards docs' }, Object.entries(G.PRESETS).map(([id, p]) =>
      h('button', { type: 'button', class: 'card' + (S.docType === id ? ' on' : ''), onclick: () => applyPreset(id) },
        h('div', { class: 'pic' }, img('doc-' + id)),
        h('div', { class: 'cap' }, h('b', {}, h('span', { class: 'doc-emoji' }, p.icon), p.label), h('span', {}, p.desc)))));
  }
  function applyPreset(id) {
    const keep = { importMode: S.importMode, importPath: S.importPath };
    S = Object.assign(G.stateForPreset(id), keep);
    commit(true);
    toast('Đã áp dụng preset: ' + G.PRESETS[id].label);
  }

  function setEngine(engine) {
    if (engine === S.engine) return;
    const b = G.baseState(engine), E = G.ENGINE[engine];
    S.engine = engine;
    S.page = b.page; S.ex = b.ex; S.hierarchy = b.hierarchy;
    S.theme = { ...S.theme, mode: 'preset', preset: E.theme };
    S.header.kind = E.header; S.footer.kind = E.footer; S.heading.kind = E.heading;
    if (engine === 'setup') {
      if (S.start.chapter.style === 'workbook') S.start.chapter.style = 'chap_hexagon';
      if (S.start.lesson.style === 'workbook') { S.start.lesson.style = 'less_modern'; S.start.lesson.tabText = 'BÀI HỌC'; }
    } else {
      if (S.start.chapter.style !== 'none') S.start.chapter.style = 'workbook';
      if (S.start.lesson.style !== 'none') { S.start.lesson.style = 'workbook'; S.start.lesson.tabText = 'BÀI'; }
    }
    commit(true);
    toast('Đã chuyển sang ' + (engine === 'workbook' ? 'vp-workbook' : 'vp-page-setup') + ' — trang & câu hỏi về mặc định của khung');
  }

  function secEngine() {
    const imp = h('div', { class: 'field full' }, h('label', {}, 'Cách nạp gói'),
      seg([['local', '@local/vietphys:0.1.0'], ['preview', '@preview/vietphys:0.1.0'], ['path', 'Đường dẫn tương đối']], S.importMode,
        (v) => { S.importMode = v; commit(true); }),
      S.importMode === 'path' ? textInput(S.importPath, (t) => { S.importPath = t; commit(false); }, { mono: true, ph: '../vietphys.typ' }) : null,
      h('div', { class: 'hint' }, S.importMode === 'local' ? 'Gói đã cài vào thư mục package local (xem README).'
        : S.importMode === 'preview' ? 'Dùng sau khi gói được đăng trên Typst Universe.' : 'Tệp nằm trong repo, vd. bài trong thư mục con: ../vietphys.typ'));
    const engine = h('div', { class: 'field full' }, h('label', {}, 'Hàm khung'),
      seg([['setup', 'vp-page-setup — mọi loại tài liệu'], ['workbook', 'vp-workbook — sách bài tập']], S.engine, setEngine),
      h('div', { class: 'hint' }, S.engine === 'workbook'
        ? 'vp-workbook có sẵn header fancy, footer shuriken, chữ 14pt, hierarchy book, ẩn đáp án; chỉ ghi phần bạn đổi vào page: (…) và questions: (…).'
        : 'vp-page-setup + vp-exercise-layout: linh hoạt cho bài học, đề, phiếu, bài báo.'));
    const meta = h('div', { class: 'fields', style: 'margin-top:12px' },
      S.engine === 'workbook' ? [
        h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Tên sách'), code('title')), textInput(S.wbTitle, (t) => { S.wbTitle = t; commit(false); })),
        h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Phụ đề'), code('subtitle')), textInput(S.wbSubtitle, (t) => { S.wbSubtitle = t; commit(false); })),
      ] : h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Tiêu đề PDF'), code('document.title')), textInput(S.docTitle, (t) => { S.docTitle = t; commit(false); }, { ph: 'để trống = không đặt' })),
      h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Tác giả PDF'), code('document.author')), textInput(S.docAuthor, (t) => { S.docAuthor = t; commit(false); }, { ph: 'để trống = không đặt' })));
    return [h('div', { class: 'fields' }, imp, engine), meta];
  }

  const PAPERS = { a4: [210, 297], a5: [148, 210], b5: [176, 250], a3: [297, 420], 'us-letter': [215.9, 279.4] };
  function toMm(s, ref) {
    const m = String(s).trim().match(/^([\d.]+)\s*(cm|mm|pt|in|%)?$/);
    if (!m) return null;
    const n = parseFloat(m[1]);
    return { cm: n * 10, mm: n, pt: n * 0.3528, in: n * 25.4, '%': (n / 100) * ref }[m[2] || 'mm'];
  }
  function secPage() {
    const p = S.page, d = G.ENGINE[S.engine].page;
    const fld = (k, label, tk, ph, list) => h('div', { class: 'field' + (p[k] !== d[k] ? ' changed' : '') },
      h('label', {}, h('span', {}, label), code(tk)),
      textInput(p[k], (t) => { p[k] = t.trim(); drawPaper(); commit(false); }, { mono: true, ph, list }));
    const paperBox = h('div', {});
    function drawPaper() {
      const [W, H] = PAPERS[p.paper] || PAPERS.a4;
      const mx = toMm(p.marginX, W), mt = toMm(p.marginTop, H), mb = toMm(p.marginBottom, H);
      const pw = 150, ph = (pw * H) / W, k = pw / W;
      paperBox.innerHTML = '';
      const paper = h('div', { class: 'paper', style: `height:${ph}px` });
      if (mx != null && mt != null && mb != null) {
        paper.append(h('div', { class: 'content', style: `left:${mx * k}px;right:${mx * k}px;top:${mt * k}px;bottom:${mb * k}px` }));
        if (S.header.kind !== 'none') paper.append(h('div', { class: 'hd', style: `top:${mt * k * 0.55}px;left:${mx * k}px;right:${mx * k}px` }));
        if (S.footer.kind !== 'none') paper.append(h('div', { class: 'ft', style: `bottom:${mb * k * 0.5}px;left:${mx * k}px;right:${mx * k}px` }));
      }
      paperBox.append(paper, h('div', { class: 'paper-cap' }, `${p.paper.toUpperCase()} · ${W}×${H} mm`,
        mx != null ? h('br') : null, mx != null ? `vùng chữ ${(W - 2 * mx).toFixed(0)}×${(H - mt - mb).toFixed(0)} mm` : ''));
    }
    drawPaper();
    const fonts = h('datalist', { id: 'fonts' }, ['Times New Roman', 'Arial', 'New Computer Modern', 'Rounded Mplus 1c', 'Cambria', 'Segoe UI', 'Noto Serif', 'Noto Sans', '("Times New Roman", "Noto Serif")']
      .map((f) => h('option', { value: f })));
    return h('div', { class: 'page-grid' }, paperBox, h('div', {},
      h('div', { class: 'fields' },
        h('div', { class: 'field' + (p.paper !== d.paper ? ' changed' : '') }, h('label', {}, h('span', {}, 'Khổ giấy'), code('paper')),
          h('select', { onchange: (e) => { p.paper = e.target.value; commit(true); } },
            Object.keys(PAPERS).map((x) => h('option', { value: x, selected: x === p.paper }, x)))),
        fld('marginX', 'Lề trái/phải', 'margin.x', '2cm'), fld('marginTop', 'Lề trên', 'margin.top', '2.5cm'), fld('marginBottom', 'Lề dưới', 'margin.bottom', '2.5cm'),
        h('div', { class: 'field' + (p.font !== d.font ? ' changed' : '') }, h('label', {}, h('span', {}, 'Font nội dung'), code('font')),
          textInput(p.font, (t) => { p.font = t; commit(false); }, { list: 'fonts' }), fonts),
        fld('fontSize', 'Cỡ chữ', 'font-size', '13pt'), fld('leading', 'Giãn dòng', 'leading', '1.2em'),
        fld('headerAscent', 'Khoảng header → nội dung', 'header-ascent', 'auto (30%)'),
        fld('footerDescent', 'Khoảng nội dung → footer', 'footer-descent', 'auto (30%)')),
      h('p', { class: 'note' }, 'Giá trị độ dài viết theo Typst: 2cm, 18mm, 12pt, 0.8em. Lề trên = lề dưới sẽ được gộp thành ', code('y'), '.')));
  }

  function secTheme() {
    const cards = Object.entries(G.THEME_PRESETS).map(([id, [hex, name]]) => {
      const on = S.theme.mode === 'preset' && S.theme.preset === id;
      return h('button', { type: 'button', class: 'card' + (on ? ' on' : ''), onclick: () => { S.theme.mode = 'preset'; S.theme.preset = id; commit(true); } },
        h('div', { class: 'pic' }, img('theme-' + id)),
        h('div', { class: 'cap' }, h('b', {}, h('span', { class: 'swatch', style: 'background:' + hex }), name), h('span', { class: 'fn' }, 'theme-preset: "' + id + '"')));
    });
    const on = S.theme.mode === 'color';
    const picker = h('input', { type: 'color', value: S.theme.color, onclick: (e) => e.stopPropagation(),
      oninput: (e) => { S.theme.mode = 'color'; S.theme.color = e.target.value.toUpperCase(); commit(false); },
      onchange: () => commit(true) });
    cards.push(h('div', { class: 'card' + (on ? ' on' : ''), role: 'button', tabindex: '0', onclick: () => { S.theme.mode = 'color'; commit(true); } },
      h('div', { class: 'pic', style: `min-height:118px;background:linear-gradient(135deg, ${S.theme.color}, ${S.theme.color}55)` },
        h('div', { class: 'color-row' }, picker)),
      h('div', { class: 'cap' }, h('b', {}, 'Màu tùy chọn'), h('span', { class: 'fn' }, 'theme-color: rgb("' + S.theme.color + '")'))));
    return h('div', { class: 'cards' }, cards);
  }

  const TREES = {
    auto: ['Tự nhận diện', 'có vp-chapter  → book\ncó vp-lesson   → lesson\ncòn lại        → standalone'],
    book: ['Sách nhiều chương', 'Chương 1\n└ Bài 1\n  └ 1. Mục\n    └ 1.1 Mục con'],
    lesson: ['Một bài', 'Bài 1\n└ 1. Mục\n  └ 1.1 Mục con\n    └ 1.1.1 …'],
    standalone: ['Độc lập (đề, phiếu)', '1. Mục\n└ 1.1 Mục con\n  └ 1.1.1 …'],
  };
  function secHierarchy() {
    return h('div', { class: 'cards' }, Object.entries(TREES).map(([id, [label, tree]]) =>
      h('button', { type: 'button', class: 'card' + (S.hierarchy === id ? ' on' : ''), onclick: () => { S.hierarchy = id; commit(true); } },
        h('div', { class: 'tree' }, tree), h('div', { class: 'cap' }, h('b', {}, label), h('span', { class: 'fn' }, 'hierarchy: ' + (id === 'auto' ? 'auto' : '"' + id + '"'))))));
  }

  function secExercise() {
    const ex = S.ex, d = G.ENGINE[S.engine].ex;
    const teacher = h('div', { class: 'params', style: 'margin-top:0' },
      h('div', { class: 'row' },
        toggle(S.teacher, (v) => { S.teacher = v; commit(true); }, h('b', {}, 'Tách bản học sinh / giáo viên')),
        S.teacher ? h('span', { class: 'row', style: 'gap:6px' }, 'khóa', textInput(S.teacherKey, (t) => { S.teacherKey = t.trim() || 'gv'; commit(false); }, { mono: true })) : null),
      h('p', { class: 'note' }, S.teacher
        ? ['Đáp án và lời giải gắn với biến ', code('la-gv'), '. Bản HS: ', code('typst compile tep.typ'), ' — bản GV: ', code('typst compile --input ' + S.teacherKey + '=true tep.typ tep-gv.pdf')]
        : 'Bật để một tệp nguồn xuất được cả đề (ẩn đáp án) và bản có lời giải chỉ bằng tham số dòng lệnh.'));
    const vis = (k, title, sub, imgOn, imgOff) => {
      const locked = S.teacher && (k === 'showAnswers' || k === 'showSolutions');
      const v = ex[k];
      return h('div', { class: 'vis' + (!locked && !v ? ' dim' : '') },
        h('div', { class: 'pic' }, zoomImg(v || locked ? imgOn : imgOff || imgOn)),
        h('div', { class: 'bar' }, h('div', {}, h('b', {}, title), h('small', {}, locked ? 'theo la-gv (bản GV)' : sub)),
          locked ? h('span', { class: 'fn mono', style: 'color:var(--accent)' }, 'la-gv') : toggle(v, (x) => { ex[k] = x; commit(true); })));
    };
    const fld = (k, label, tk, ph) => h('div', { class: 'field' + (String(ex[k]) !== String(d[k]) ? ' changed' : '') },
      h('label', {}, h('span', {}, label), code(tk)), textInput(ex[k], (t) => { ex[k] = t.trim(); commit(false); }, { mono: true, ph: 'auto — ' + ph }));
    const kinds = [['mcq', 'Trắc nghiệm'], ['tf', 'Đúng/Sai'], ['short', 'Trả lời ngắn'], ['essay', 'Tự luận']];
    return [teacher,
      h('div', { class: 'vis-grid', style: 'margin-top:14px' },
        vis('showAnswers', 'Hiện đáp án', 'show-answers: khoanh đáp án đúng', 'q-teacher', 'q-student'),
        vis('showSolutions', 'Lời giải ngay dưới câu', 'show-solutions (tắt = gom cuối)', 'q-solutions', 'q-student'),
        vis('showLevels', 'Hiện mức độ', 'show-levels: [Thông hiểu]', 'q-levels', 'q-student'),
        vis('showSources', 'Hiện nguồn', 'show-sources: [SGK KNTT]', 'q-levels', 'q-student')),
      h('div', { class: 'fields', style: 'margin-top:14px' },
        fld('qSpacing', 'Khoảng giữa các câu', 'q-spacing', d.qSpacing || '12pt'),
        fld('stemSpacing', 'Đề → phương án', 'stem-spacing', d.stemSpacing),
        fld('lineSpacing', 'Giãn dòng kẻ viết', 'line-spacing', d.lineSpacing),
        fld('linesAbove', 'Khoảng trên dòng kẻ', 'lines-above', d.linesAbove),
        fld('instructionGap', 'Sau lời dẫn', 'instruction-gap', d.instructionGap),
        fld('tfInset', 'Đệm ô bảng Đúng/Sai', 'tf-inset', d.tfInset || '(x: 5pt, y: 5pt)'),
        h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Giữ dòng đầu với đề'), code('keep-first-line')),
          toggle(ex.keepFirstLine, (x) => { ex.keepFirstLine = x; commit(true); }, ex.keepFirstLine ? 'Bật' : 'Tắt')),
        h('div', { class: 'field full' }, h('label', {}, h('span', {}, 'Không ngắt trang giữa câu thuộc loại'), code('keep-together')),
          h('div', { class: 'checks' }, kinds.map(([k, l]) => h('label', {},
            h('input', { type: 'checkbox', checked: ex.keepTogether.includes(k),
              onchange: (e) => { ex.keepTogether = e.target.checked ? [...ex.keepTogether, k] : ex.keepTogether.filter((x) => x !== k); commit(true); } }), l))))),
      h('div', { class: 'vis-grid', style: 'margin-top:14px' },
        ['q-tf-table', 'q-short', 'q-essay'].map((id, i) => h('div', { class: 'vis' }, h('div', { class: 'pic' }, zoomImg(id)),
          h('div', { class: 'bar' }, h('small', {}, ['Câu Đúng/Sai (type: "tf")', 'Trả lời ngắn (type: "short")', 'Tự luận có dòng kẻ (type: "essay")'][i]))))),
    ];
  }

  function secQStyle() {
    const byK = Object.fromEntries(G.QSTYLE.map((f) => [f.k, f]));
    const qs = S.qs;
    const curLbl = Object.entries(G.LABEL_PRESETS).find(([, p]) => Object.entries(p.set).every(([k, v]) => qs[k] === v));
    const curCard = Object.entries(G.CARD_PRESETS).find(([, p]) => Object.entries(p.set).every(([k, v]) => qs[k] === v));
    const preset = (title, table, cur) => h('div', { class: 'field full' }, h('label', {}, h('span', {}, title)),
      gallery(Object.entries(table).map(([id, p]) => [id, p.label]), cur ? cur[0] : '', (id) => table[id].img,
        (id) => { Object.assign(qs, table[id].set); commit(true); }));
    const advKeys = G.QSTYLE.filter((f) => !['num-style', 'prefix', 'ans-shape'].includes(f.k));
    return [
      h('div', { class: 'fields' }, fieldEl(byK['num-style'], qs), fieldEl(byK.prefix, qs)),
      h('div', { class: 'fields', style: 'margin-top:12px' },
        preset('Kiểu nhãn “Câu 1.”', G.LABEL_PRESETS, curLbl),
        fieldEl(byK['ans-shape'], qs, { big: true }),
        preset('Khung bao câu hỏi', G.CARD_PRESETS, curCard)),
      h('details', { class: 'adv' }, h('summary', {}, 'Mọi tham số vp-set-question-style (' + advKeys.length + ')'),
        h('div', { class: 'fields' }, advKeys.map((f) => fieldEl(Object.assign({}, f, { adv: false }), qs)))),
      h('p', { class: 'note' }, 'Để trống = giữ mặc định (auto). Có thể giới hạn phạm vi bằng ', code('#show: vp-question-style.with(...)'), ' cho từng phần.'),
    ];
  }

  function secLabels() {
    return [h('div', { class: 'fields' }, G.LABELS.map((f) => fieldEl(f, S.labels))),
      h('div', { class: 'row', style: 'margin-top:10px' },
        h('button', { type: 'button', class: 'btn small', onclick: () => {
          Object.assign(S.labels, { statement: 'Statement', 'tf-true': 'T', 'tf-false': 'F', solution: 'Solution:', answer: '➜ Answer:',
            'keys-title': 'ANSWER KEY', 'solutions-title': 'DETAILED SOLUTIONS', 'keys-mcq': 'PART I. MULTIPLE CHOICE',
            'keys-tf': 'PART II. TRUE/FALSE', 'keys-short': 'PART III. SHORT ANSWER', 'keys-question': 'Q' });
          S.qs.prefix = 'Question'; commit(true); } }, 'Bộ nhãn tiếng Anh'),
        h('button', { type: 'button', class: 'btn small', onclick: () => { S.labels = Object.fromEntries(G.LABELS.map((f) => [f.k, f.d])); commit(true); } }, 'Về mặc định'))];
  }

  function secStart() {
    const st = S.start, wb = S.engine === 'workbook';
    const chapOpts = Object.entries(G.CHAPTER_STYLES).filter(([k]) => wb ? ['none', 'workbook'].includes(k) : k !== 'workbook');
    const lessOpts = Object.entries(G.LESSON_STYLES).filter(([k]) => wb ? ['none', 'workbook'].includes(k) : k !== 'workbook');
    const chapImg = (k) => (k === 'none' ? null : k === 'workbook' ? 'chap-chap_hexagon' : 'chap-' + k);
    const lessImg = (k) => (k === 'none' ? null : k === 'workbook' ? 'less-less_modern' : 'less-' + k);
    const inp = (obj, k, label, tk) => h('div', { class: 'field' }, h('label', {}, h('span', {}, label), code(tk)), textInput(obj[k], (t) => { obj[k] = t; commit(false); }));
    return [
      h('div', { class: 'vis-grid' }, h('div', { class: 'vis' + (st.outline ? '' : ' dim') }, h('div', { class: 'pic' }, zoomImg('outline-book')),
        h('div', { class: 'bar' }, h('div', {}, h('b', {}, 'Mục lục sách'), h('small', {}, 'vp-book-outline — hợp với hierarchy book')),
          toggle(st.outline, (v) => { st.outline = v; commit(true); }))),
        st.outline ? h('div', { class: 'field', style: 'align-self:end' }, h('label', {}, h('span', {}, 'Dòng trên tiêu đề'), code('subtitle')),
          textInput(st.outlineSubtitle, (t) => { st.outlineSubtitle = t; commit(false); })) : null),
      h('div', { class: 'params' }, h('h3', {}, 'Banner chương ', code(wb ? 'vp-workbook-chapter' : 'vp-chapter')),
        gallery(chapOpts, st.chapter.style, chapImg, (v) => { st.chapter.style = v; commit(true); }, true),
        st.chapter.style !== 'none' ? h('div', { class: 'fields', style: 'margin-top:10px' }, inp(st.chapter, 'num', 'Số chương (trống = tự đếm)', 'num'), inp(st.chapter, 'title', 'Tên chương', 'title')) : null),
      h('div', { class: 'params' }, h('h3', {}, 'Banner bài ', code(wb ? 'vp-workbook-lesson' : 'vp-lesson')),
        gallery(lessOpts, st.lesson.style, lessImg, (v) => { st.lesson.style = v; commit(true); }, true),
        st.lesson.style !== 'none' ? h('div', { class: 'fields', style: 'margin-top:10px' },
          inp(st.lesson, 'num', 'Số bài (trống = tự đếm)', 'num'), inp(st.lesson, 'title', 'Tên bài', 'title'),
          inp(st.lesson, 'subtitle', 'Phụ đề', 'subtitle'), inp(st.lesson, 'tabText', 'Chữ trên tab', 'tab-text')) : null),
    ];
  }

  function secEnd() {
    const e = S.end;
    return [
      h('div', { class: 'vis-grid' },
        h('div', { class: 'vis' + (e.solutions ? '' : ' dim') }, h('div', { class: 'pic' }, zoomImg('q-solutions')),
          h('div', { class: 'bar' }, h('div', {}, h('b', {}, 'Lời giải chi tiết'), h('small', {}, 'vp-print-solutions — các câu chưa hiện lời giải tại chỗ')),
            toggle(e.solutions, (v) => { e.solutions = v; commit(true); }))),
        h('div', { class: 'vis' + (e.keys ? '' : ' dim') }, h('div', { class: 'pic' }, zoomImg('q-keys')),
          h('div', { class: 'bar' }, h('div', {}, h('b', {}, 'Bảng đáp án nhanh'), h('small', {}, 'vp-print-keys — tự sang trang mới')),
            toggle(e.keys, (v) => { e.keys = v; commit(true); })))),
      (e.keys || e.solutions) ? h('div', { class: 'fields', style: 'margin-top:12px' },
        h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Phạm vi'), code('scope')),
          h('select', { onchange: (ev) => { e.scope = ev.target.value; commit(true); } },
            [['all', 'Toàn tài liệu'], ['batch', 'Từ lần in trước (theo đợt)']].map(([v, l]) => h('option', { value: v, selected: e.scope === v }, l)))),
        e.keys ? [h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Số cột trắc nghiệm'), code('mcq-columns')), textInput(e.mcqColumns, (t) => { e.mcqColumns = t.trim() || '5'; commit(false); }, { mono: true })),
          h('div', { class: 'field' }, h('label', {}, h('span', {}, 'Số cột trả lời ngắn'), code('short-columns')), textInput(e.shortColumns, (t) => { e.shortColumns = t.trim() || '4'; commit(false); }, { mono: true }))] : null) : null,
    ];
  }

  // ---------- Dựng form ----------
  const form = $('#form');
  function renderForm() {
    const y = window.scrollY;
    form.innerHTML = '';
    SECTIONS.forEach((s, i) => {
      form.append(h('section', { class: 'sec', id: 'sec-' + s.id },
        h('header', {}, h('span', { class: 'num' }, i + 1), h('div', {}, h('h2', {}, s.title), h('p', {}, s.desc))),
        h('div', { class: 'body' }, s.render())));
    });
    window.scrollTo(0, y);
  }
  const nav = $('#nav');
  SECTIONS.forEach((s, i) => nav.append(h('a', { href: '#sec-' + s.id, 'data-id': s.id }, (i + 1) + '. ' + s.title)));

  // ---------- Kết quả ----------
  function highlight(src) {
    const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
    const re = /(\/\/[^\n]*)|("(?:\\.|[^"\\])*")|(#(?:show|set|let|import|context)\b)|(#?[a-z][\w-]*(?=\())|(\b(?:none|auto|true|false|context)\b)|(\b\d+(?:\.\d+)?(?:pt|em|cm|mm|in|%)?\b)|([a-z][\w-]*(?=:\s))/g;
    let out = '', last = 0, m;
    while ((m = re.exec(src))) {
      out += esc(src.slice(last, m.index));
      const cls = m[1] ? 'c' : m[2] ? 's' : m[3] ? 'h' : m[4] ? 'f' : m[5] ? 'k' : m[6] ? 'n' : 'p';
      out += '<span class="' + cls + '">' + esc(m[0]) + '</span>';
      last = re.lastIndex;
    }
    return out + esc(src.slice(last));
  }
  let current = '';
  function updateOut() {
    current = G.generate(S);
    $('#code').innerHTML = highlight(current);
    const lines = current.trimEnd().split('\n').length;
    $('#stats').replaceChildren(h('span', {}, (G.PRESETS[S.docType] || {}).label || 'Tùy chỉnh', ' · ', S.engine === 'workbook' ? 'vp-workbook' : 'vp-page-setup'),
      h('span', {}, lines + ' dòng'));
    renderSketch();
    renderHowto();
  }

  function renderSketch() {
    const pane = $('#pane-sketch');
    const hT = G.HEADERS[S.header.kind], fT = G.FOOTERS[S.footer.kind], htT = G.HEADINGS[S.heading.kind];
    const hdr = hT && hT.img ? hT.img(S.header.vals[S.header.kind]) : null;
    const ftr = fT && fT.img ? fT.img(S.footer.vals[S.footer.kind]) : null;
    const st = S.start;
    const chap = st.chapter.style === 'none' ? null : st.chapter.style === 'workbook' ? 'chap-chap_hexagon' : 'chap-' + st.chapter.style;
    const less = st.lesson.style === 'none' ? null : st.lesson.style === 'workbook' ? 'less-less_modern' : 'less-' + st.lesson.style;
    const qs = S.qs, ans = S.ex.showAnswers;
    const lbl = Object.entries(G.LABEL_PRESETS).find(([id, p]) => id !== 'plain' && Object.entries(p.set).every(([k, v]) => qs[k] === v));
    const card = qs['q-bg'] !== '' || qs['q-border'] !== '';
    const q = lbl ? lbl[1].img : card ? 'q-card' : S.ex.showSolutions ? 'q-solutions' : ans && qs['ans-shape'] ? 'q-shape-' + qs['ans-shape'] : ans ? 'q-teacher' : 'q-student';
    const top = hdr ? 10.6 : 8.4, bottom = ftr ? 10.6 : 8.4;
    const body = h('div', { class: 's-body', style: `top:${chap ? 0 : top}%;bottom:${bottom}%` },
      chap ? img(chap) : null, less ? img(less) : null,
      h('div', { class: 's-in' }, img(htT.img ? htT.img(S.heading.vals[S.heading.kind]) : 'ht-modern')),
      h('div', { class: 's-in q' }, img(q)));
    const sheet = h('div', { class: 'sheet' }, body,
      hdr && !chap ? h('div', { class: 's-head' }, img(hdr)) : null,
      ftr ? h('div', { class: 's-foot' }, img(ftr)) : null);
    const chips = [hT.label + ' header', fT.label + ' footer', 'heading ' + htT.label, chap ? 'banner chương' : null, less ? 'banner bài' : null,
      S.teacher ? 'tách HS/GV' : ans ? 'hiện đáp án' : 'ẩn đáp án'].filter(Boolean);
    pane.replaceChildren(h('div', { class: 'sketch-wrap' },
      h('div', { class: 'sketch-legend' }, chips.map((c) => h('span', {}, c))), sheet,
      h('p', { class: 'sketch-note' }, 'Trang phác ghép từ các ảnh mẫu render sẵn bằng vietphys (màu mặc định của từng mẫu). Màu theme, font, lề và nội dung thật sẽ theo preamble khi biên dịch.',
        chap ? ' Trang có banner chương thì header tự ẩn.' : '')));
  }

  function renderHowto() {
    const file = (S.docType || 'tai-lieu') + '.typ';
    const pdf = file.replace(/\.typ$/, '');
    const cmd = [];
    if (S.importMode === 'local') cmd.push('# Một lần: cài gói local từ repo vietphys', 'python scripts/build_release.py',
      'python -m zipfile -e dist/vietphys-0.1.0.zip <thư-mục-package>/local/vietphys/0.1.0', '');
    const root = S.importMode === 'path' ? ' --root ..' : '';
    cmd.push(S.teacher ? '# Bản học sinh' : '# Biên dịch', `typst compile${root} ${file} ${pdf}.pdf`);
    if (S.teacher) cmd.push('', '# Bản giáo viên (hiện đáp án, lời giải)', `typst compile${root} --input ${S.teacherKey}=true ${file} ${pdf}-gv.pdf`);
    cmd.push('', '# Tự biên dịch lại khi lưu', `typst watch${root} ${file}`);
    const sample = '#vp-question([Đề bài trắc nghiệm…],\n  options: ([A], [B], [C], [D]), ans: "B",\n  sol: [Lời giải…], level: "Thông hiểu")\n\n' +
      '#vp-question([Đề Đúng/Sai…], type: "tf",\n  statements: ([ý a], [ý b], [ý c], [ý d]),\n  ans-tf: ("Đ", "S", "Đ", "S"))\n\n' +
      '#vp-question([Trả lời ngắn…], type: "short", ans: "2,5")\n#vp-question([Tự luận…], type: "essay", lines: 5)';
    $('#pane-howto').replaceChildren(h('div', { class: 'howto' },
      h('h4', {}, '1. Lưu preamble'), h('p', {}, 'Nhấn ', h('b', {}, '⤓ .typ'), ' hoặc dán vào đầu tệp, rồi soạn nội dung tại dòng “Soạn nội dung tài liệu ở đây”.'),
      h('h4', {}, '2. Biên dịch'), h('pre', { class: 'mono' }, cmd.join('\n')),
      h('h4', {}, '3. Bốn dạng câu hỏi'), h('pre', { class: 'mono' }, sample),
      h('h4', {}, 'Lời dẫn và đánh số lại từ 1'), h('pre', { class: 'mono' }, '= Phần I. Trắc nghiệm\n#vp-instructions(reset: true)[Chọn một phương án đúng.]')));
  }

  // ---------- Nút & tiện ích ----------
  function toast(msg) {
    const t = $('#toast'); t.textContent = msg; t.classList.add('on');
    clearTimeout(toast.t); toast.t = setTimeout(() => t.classList.remove('on'), 1800);
  }
  async function copy() {
    try { await navigator.clipboard.writeText(current); }
    catch (e) {
      const ta = h('textarea', { style: 'position:fixed;opacity:0' }); ta.value = current; document.body.append(ta); ta.select();
      try { document.execCommand('copy'); } catch (e2) { /* bỏ qua */ } ta.remove();
    }
    toast('Đã sao chép preamble (' + current.trimEnd().split('\n').length + ' dòng)');
  }
  $('#btn-copy').addEventListener('click', copy);
  $('#btn-copy-top').addEventListener('click', copy);
  $('#btn-download').addEventListener('click', () => {
    const a = h('a', { href: URL.createObjectURL(new Blob([current], { type: 'text/plain;charset=utf-8' })), download: (S.docType || 'tai-lieu') + '.typ' });
    document.body.append(a); a.click(); a.remove();
  });
  $('#btn-reset').addEventListener('click', () => applyPreset(S.docType in G.PRESETS ? S.docType : 'toi-gian'));
  document.querySelectorAll('.tab').forEach((b) => b.addEventListener('click', () => {
    document.querySelectorAll('.tab').forEach((x) => x.classList.toggle('on', x === b));
    document.querySelectorAll('.pane').forEach((p) => p.classList.toggle('on', p.id === 'pane-' + b.dataset.pane));
  }));
  const THEME_KEY = 'vp-preamble-builder-theme';
  try { const t = localStorage.getItem(THEME_KEY); if (t) document.documentElement.dataset.theme = t; } catch (e) { /* bỏ qua */ }
  $('#btn-theme').addEventListener('click', () => {
    const dark = document.documentElement.dataset.theme
      ? document.documentElement.dataset.theme === 'dark' : matchMedia('(prefers-color-scheme: dark)').matches;
    document.documentElement.dataset.theme = dark ? 'light' : 'dark';
    try { localStorage.setItem(THEME_KEY, document.documentElement.dataset.theme); } catch (e) { /* bỏ qua */ }
  });
  function openLightbox(src) { const lb = $('#lightbox'); lb.querySelector('img').src = src; lb.classList.add('on'); }
  $('#lightbox').addEventListener('click', () => $('#lightbox').classList.remove('on'));
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') $('#lightbox').classList.remove('on'); });

  // Đánh dấu mục đang xem trên thanh điều hướng.
  const io = new IntersectionObserver((ents) => {
    for (const en of ents) if (en.isIntersecting) {
      const id = en.target.id.slice(4);
      nav.querySelectorAll('a').forEach((a) => a.classList.toggle('on', a.dataset.id === id));
    }
  }, { rootMargin: '-120px 0px -60% 0px' });

  renderForm();
  updateOut();
  document.querySelectorAll('.sec').forEach((s) => io.observe(s));
  if (location.hash) { const t = document.querySelector(location.hash); if (t) t.scrollIntoView(); }
  const tab = new URLSearchParams(location.search).get('tab');
  if (tab) { const b = document.querySelector('.tab[data-pane="' + tab + '"]'); if (b) b.click(); }
  // renderForm thay section mới: quan sát lại sau mỗi lần dựng.
  const _render = renderForm;
  renderForm = function () { _render(); io.disconnect(); document.querySelectorAll('.sec').forEach((s) => io.observe(s)); };
})();
