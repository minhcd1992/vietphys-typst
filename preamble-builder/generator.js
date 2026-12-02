// Vietphys Preamble Builder — schema các tùy chọn và bộ sinh code Typst.
// Dùng chung cho trang web (window.VPGen) và build_previews.py (Node require).
(function (root) {
  'use strict';

  // ---------- Tiện ích sinh code ----------
  const q = (s) => '"' + String(s).replace(/\\/g, '\\\\').replace(/"/g, '\\"') + '"';
  const clone = (o) => JSON.parse(JSON.stringify(o));
  const PAGE_TOTAL = 'context counter(page).display("1 / 1", both: true)';
  const PAGE_NUM = 'context counter(page).display()';

  // Trường: k = tên tham số Typst, t = kiểu, d = mặc định của hàm (không in khi bằng d).
  // sel: giá trị bắt đầu bằng "=" là mã Typst thô (=none, =auto), còn lại là chuỗi.
  const F = (k, t, d, label, extra = {}) => Object.assign({ k, t, d, label }, extra);

  function fieldCode(f, v, vals) {
    if (f.code) return f.code(vals);
    switch (f.t) {
      case 'str': return v === '' && f.emptyNone ? 'none' : q(v);
      case 'raw': return v;
      case 'bool': return v ? 'true' : 'false';
      case 'color': return v === 'auto' || v === '' ? 'auto' : 'rgb(' + q(v.toUpperCase()) + ')';
      case 'sel': return String(v).startsWith('=') ? String(v).slice(1) : q(v);
      default: return String(v);
    }
  }
  const visible = (f, vals) => !f.show || f.show(vals);

  // Trả về danh sách "k: code" cho các trường khác mặc định.
  function argsOf(fields, vals) {
    const out = [];
    for (const f of fields) {
      if (f.sub || !visible(f, vals)) continue;
      const v = vals[f.k];
      if (v === undefined) continue;
      if (f.t === 'raw' && v === '') continue;
      const isDefault = f.isDefault ? f.isDefault(vals) : String(v) === String(f.d);
      if (!f.always && isDefault) continue;
      out.push(f.k + ': ' + fieldCode(f, v, vals));
    }
    return out;
  }
  const defaultsOf = (fields) => Object.fromEntries(fields.map((f) => [f.k, f.d]));

  // Gọi hàm, tự xuống dòng khi dài.
  function call(fn, args, indent = '', open = '(', close = ')') {
    if (!args.length) return fn + open + close;
    const one = fn + open + args.join(', ') + close;
    if (one.length + indent.length <= 92 && !args.some((a) => a.includes('\n'))) return one;
    const inner = indent + '  ';
    return fn + open + '\n' + args.map((a) => inner + a.replace(/\n/g, '\n' + inner) + ',').join('\n') + '\n' + indent + close;
  }
  const withArgs = (fn, args, indent) => (args.length ? call(fn + '.with', args, indent) : fn);

  // ---------- Lựa chọn dùng chung ----------
  const NUMBERING = [['1.1.1.1', '1. → 1.1 → 1.1.1'], ['1.a.i', '1. → 1.a → 1.a.i'], ['I.1.a', 'I. → I.1 → I.1.a'],
    ['A.1.a', 'A. → A.1 → A.1.a'], ['I.', 'I. (chỉ cấp 1 La Mã)'], ['=none', 'Không đánh số']];
  const ICONS_FA = [['atom', 'atom'], ['book-open', 'book-open'], ['pen-ruler', 'pen-ruler'], ['flask', 'flask'],
    ['bolt', 'bolt'], ['magnet', 'magnet'], ['graduation-cap', 'graduation-cap'], ['lightbulb', 'lightbulb'],
    ['=none', 'Chữ cái đầu (monogram)']];
  const ZONE_MODES = [['empty', 'Để trống'], ['text', 'Chữ'], ['page', 'Số trang'], ['page-total', 'Trang / tổng']];

  // Vùng chữ trái/giữa/phải của vp-header, vp-footer.
  function zone(k, label, mode, text) {
    const m = k + '__mode', tk = k + '__text';
    return [
      F(k, 'sel', mode, label, {
        opts: ZONE_MODES, modeOf: m,
        code: (v) => ({ empty: '""', text: q(v[tk]), page: PAGE_NUM, 'page-total': PAGE_TOTAL })[v[k]],
        isDefault: (v) => v[k] === 'empty',
      }),
      F(tk, 'str', text, label + ' — nội dung', { sub: true, show: (v) => v[k] === 'text' }),
    ];
  }

  // ---------- Đầu trang ----------
  const HEADERS = {
    none: { label: 'Không có', desc: 'Trang không có đầu trang.', fields: [] },
    modern: {
      label: 'Hiện đại', fn: 'vp-header-modern', img: (v) => 'hdr-modern-' + (v.icon === '=none' ? 'mono' : v.style),
      desc: 'Huy hiệu gradient, tiêu đề, tự hiện chương & bài đang đọc. Kiểu line hoặc card.',
      fields: [
        F('title', 'str', 'VẬT LÍ 12', 'Tiêu đề', { always: true }),
        F('subtitle', 'str', '', 'Phụ đề (tự in hoa)', { emptyNone: true }),
        F('style', 'sel', 'line', 'Kiểu', { opts: [['line', 'line — kẻ mảnh'], ['card', 'card — thẻ bo góc']],
          gallery: { line: 'hdr-modern-line', card: 'hdr-modern-card' } }),
        F('icon', 'sel', 'atom', 'Icon (Font Awesome)', { opts: ICONS_FA }),
        F('info', 'sel', '=auto', 'Thông tin bên phải', {
          opts: [['=auto', 'Tự động: CHƯƠNG n + tên bài'], ['=none', 'Để trống'], ['text', 'Chữ tùy ý'],
            ['exam', 'Widget mã đề'], ['date', 'Widget ngày'], ['author', 'Widget tác giả'],
            ['school', 'Widget trường/lớp'], ['target', 'Widget mục tiêu'], ['pill', 'Widget nhãn (pill)']],
          gallery: { '=auto': 'wid-auto', exam: 'wid-exam', date: 'wid-date', author: 'wid-author', school: 'wid-school', target: 'wid-target', pill: 'wid-pill' },
          code: (v) => ({
            '=auto': 'auto', '=none': 'none', text: q(v.infoText),
            exam: call('vp-widget-exam', ['code: ' + q(v.examCode), 'time: ' + q(v.examTime)]),
            date: call('vp-widget-date', ['date: ' + q(v.date)]),
            author: call('vp-widget-author', ['name: ' + q(v.authorName), 'role: ' + q(v.authorRole)]),
            school: call('vp-widget-school', ['school: ' + q(v.school), 'class-name: ' + q(v.className)]),
            target: call('vp-widget-target', ['target: ' + q(v.target), 'slogan: ' + q(v.targetSlogan)]),
            pill: call('vp-widget-pill', [q(v.pillText)].concat(v.pillIcon ? ['icon: ' + q(v.pillIcon)] : [])),
          })[v.info],
        }),
        F('infoText', 'str', 'Chuyên đề 1', 'Chữ', { sub: true, show: (v) => v.info === 'text' }),
        F('examCode', 'str', 'MÃ ĐỀ 101', 'Mã đề', { sub: true, show: (v) => v.info === 'exam' }),
        F('examTime', 'str', '50 phút', 'Thời gian', { sub: true, show: (v) => v.info === 'exam' }),
        F('date', 'str', '24/07/2026', 'Ngày', { sub: true, show: (v) => v.info === 'date' }),
        F('authorName', 'str', 'Thầy Minh', 'Tên', { sub: true, show: (v) => v.info === 'author' }),
        F('authorRole', 'str', 'GV', 'Vai trò', { sub: true, show: (v) => v.info === 'author' }),
        F('school', 'str', 'THPT Chuyên', 'Trường', { sub: true, show: (v) => v.info === 'school' }),
        F('className', 'str', 'Lớp 12', 'Lớp', { sub: true, show: (v) => v.info === 'school' }),
        F('target', 'str', '9+', 'Mục tiêu', { sub: true, show: (v) => v.info === 'target' }),
        F('targetSlogan', 'str', 'Chinh phục điểm 10', 'Khẩu hiệu', { sub: true, show: (v) => v.info === 'target' }),
        F('pillText', 'str', 'Chuyên đề 1', 'Nội dung nhãn', { sub: true, show: (v) => v.info === 'pill' }),
        F('pillIcon', 'str', 'star', 'Icon nhãn (để trống = không)', { sub: true, show: (v) => v.info === 'pill' }),
        F('color', 'color', 'auto', 'Màu'),
        F('font', 'raw', '', 'Font', { ph: 'auto, vd "Arial"' }),
        F('title-size', 'raw', '', 'Cỡ tiêu đề', { ph: '11pt' }),
        F('badge-size', 'raw', '', 'Cỡ huy hiệu', { ph: '24pt' }),
      ],
    },
    simple: {
      label: 'Tối giản 3 vùng', fn: 'vp-header', img: () => 'hdr-simple',
      desc: 'Chữ trái – giữa – phải và một đường kẻ dưới.',
      fields: [...zone('left-text', 'Trái', 'text', 'VẬT LÍ 12'), ...zone('center-text', 'Giữa', 'text', 'Dao động cơ'),
        ...zone('right-text', 'Phải', 'empty', ''),
        F('color', 'color', '#000000', 'Màu'), F('line-width', 'raw', '', 'Độ dày đường kẻ', { ph: '1pt' })],
    },
    fancy: {
      label: 'Cẩm nang (fancy)', fn: 'vp-manual-header-fancy', img: (v) => (v.compact ? 'hdr-fancy-compact' : 'hdr-fancy'),
      desc: 'Logo V hoặc nguyên tử, tiêu đề hai dòng, huy hiệu “CHƯƠNG n” tự động.',
      fields: [
        F('title', 'str', 'VIETPHYS PACKAGE', 'Tiêu đề', { always: true }),
        F('subtitle', 'str', 'CẨM NANG HƯỚNG DẪN SỬ DỤNG', 'Phụ đề', { always: true }),
        F('icon', 'sel', '=auto', 'Icon', { opts: [['=auto', 'Logo V'], ['atom', 'Nguyên tử'], ['=none', 'Không icon']] }),
        F('compact', 'bool', false, 'Gọn (compact)', { gallery: { false: 'hdr-fancy', true: 'hdr-fancy-compact' } }),
        F('chapter-label', 'sel', '=auto', 'Huy hiệu chương', {
          opts: [['=auto', 'Tự động CHƯƠNG n'], ['=none', 'Ẩn'], ['text', 'Chữ tùy ý']],
          code: (v) => (v['chapter-label'] === 'text' ? q(v.chapterText) : v['chapter-label'].slice(1)) }),
        F('chapterText', 'str', 'ÔN THI', 'Chữ huy hiệu', { sub: true, show: (v) => v['chapter-label'] === 'text' }),
        F('color', 'color', '#1D3B7A', 'Màu (mặc định xanh đậm)', { allowAuto: true }),
        F('font', 'raw', '', 'Font', { ph: 'auto' }),
        F('title-size', 'raw', '', 'Cỡ tiêu đề', { ph: '14pt / 12pt', adv: true }),
        F('subtitle-size', 'raw', '', 'Cỡ phụ đề', { ph: '9pt / 8pt', adv: true }),
        F('chapter-size', 'raw', '', 'Cỡ huy hiệu chương', { ph: '12pt / 10pt', adv: true }),
        F('icon-size', 'raw', '', 'Cỡ icon', { ph: '24pt / 18pt', adv: true }),
        F('title-gap', 'raw', '', 'Khoảng tiêu đề–phụ đề', { ph: '4pt', adv: true }),
        F('column-gap', 'raw', '', 'Khoảng icon–chữ', { ph: '10pt / 6pt', adv: true }),
        F('bottom-padding', 'raw', '', 'Đệm dưới', { ph: '8pt / 4pt', adv: true }),
        F('chapter-inset', 'raw', '', 'Đệm huy hiệu', { ph: '(x: 10pt, y: 6pt)', adv: true }),
        F('divider-thickness', 'raw', '', 'Độ dày đường kẻ', { ph: '1.5pt / 0.7pt', adv: true }),
      ],
    },
    logo: {
      label: 'Logo tràn viền', fn: 'vp-manual-header-logo', img: () => 'hdr-logo',
      desc: 'Logo ninja và dải tiêu đề tràn hai mép giấy.',
      fields: [
        F('title', 'str', 'VIETPHYS PACKAGE', 'Tiêu đề', { always: true }),
        F('subtitle', 'str', 'CẨM NANG HƯỚNG DẪN SỬ DỤNG', 'Phụ đề'),
        F('date', 'str', '', 'Ngày (widget bên phải)', { emptyNone: true }),
        F('right-content', 'str', '', 'Nhãn bên phải (pill)', { emptyNone: true }),
        F('color', 'color', 'auto', 'Màu'),
      ],
    },
    standard: { label: 'Vietphys chuẩn', fn: 'vp-manual-header-standard', img: () => 'hdr-standard', noArgs: true,
      desc: 'Header hiện đại dựng sẵn với tiêu đề VIETPHYS PACKAGE.', fields: [] },
    wbdefault: { label: 'Mặc định workbook', img: () => 'hdr-workbook', workbookOnly: true,
      desc: 'Fancy compact, tiêu đề lấy từ title/subtitle của vp-workbook.', fields: [] },
  };

  // ---------- Chân trang ----------
  const FOOT_ICONS = [['kunai', 'Kunai'], ['shuriken', 'Shuriken'], ['logo', 'Logo V'], ['=none', 'Không icon']];
  const FOOT_COMMON = (title) => [
    F('title', 'str', 'Học Kage', 'Tên', { always: true, dflt: title }),
    F('slogan', 'str', 'Level Up Your Knowledge', 'Khẩu hiệu'),
    F('color', 'color', 'auto', 'Màu chính'),
    F('accent-color', 'color', 'auto', 'Màu nhấn'),
    F('icon', 'sel', 'kunai', 'Icon', { opts: FOOT_ICONS,
      gallery: { kunai: 'ficon-kunai', shuriken: 'ficon-shuriken', logo: 'ficon-logo' } }),
    F('divider', 'sel', 'line', 'Đường phân cách', { opts: [['line', 'Kẻ mảnh'], ['brush', 'Nét cọ'], ['none', 'Không']],
      gallery: { line: 'fdiv-line', brush: 'fdiv-brush', none: 'fdiv-none' } }),
    F('page-format', 'sel', '1', 'Số trang', { opts: [['1', '1'], ['1 / total', '1 / tổng']] }),
  ];
  const FOOTERS = {
    none: { label: 'Không có', desc: 'Trang không có chân trang.', fields: [] },
    simple: {
      label: 'Tối giản 3 vùng', fn: 'vp-footer', img: () => 'ftr-simple',
      desc: 'Chữ trái – giữa – phải, đường kẻ trên. Có thể đặt số trang vào bất kì vùng nào.',
      fields: [...zone('left-text', 'Trái', 'text', 'VẬT LÍ 12'), ...zone('center-text', 'Giữa', 'page', ''),
        ...zone('right-text', 'Phải', 'empty', ''),
        F('color', 'color', '#000000', 'Màu'), F('line-width', 'raw', '', 'Độ dày đường kẻ', { ph: '1pt' })],
    },
    shuriken: {
      label: 'Shuriken', fn: 'vp-footer-shuriken', img: (v) => (v.compact ? 'ftr-shuriken-compact' : v.divider === 'brush' ? 'ftr-shuriken-brush' : 'ftr-shuriken'),
      desc: 'Tên, icon, khẩu hiệu; số trang nằm trong phi tiêu shuriken.',
      fields: [...FOOT_COMMON(), F('compact', 'bool', false, 'Gọn (compact)'),
        F('font', 'raw', '', 'Font', { ph: 'auto' }),
        F('title-size', 'raw', '', 'Cỡ tên', { ph: '13pt / 12pt', adv: true }),
        F('slogan-size', 'raw', '', 'Cỡ khẩu hiệu', { ph: '11pt / 10pt', adv: true }),
        F('page-size', 'raw', '', 'Cỡ số trang', { ph: '11pt / 9pt', adv: true }),
        F('badge-size', 'raw', '', 'Cỡ shuriken', { ph: '36pt / 27pt', adv: true }),
        F('page-radius', 'raw', '', 'Bán kính nền số trang', { ph: '7pt / 6pt', adv: true }),
        F('icon-size', 'raw', '', 'Cỡ icon', { ph: 'auto', adv: true }),
        F('column-gap', 'raw', '', 'Khoảng cột', { ph: 'auto', adv: true }),
        F('divider-gap', 'raw', '', 'Khoảng dưới đường kẻ', { ph: 'auto', adv: true })],
    },
    enso: {
      label: 'Kage Enso', fn: 'vp-footer-kage-enso', img: (v) => 'ftr-enso-' + v['enso-style'],
      desc: 'Số trang trong vòng enso nét cọ; 5 kiểu vòng.',
      fields: [...FOOT_COMMON(), F('enso-style', 'sel', 'zen', 'Kiểu vòng enso', {
        opts: [['zen', 'zen'], ['grunge', 'grunge'], ['ring-01', 'ring-01'], ['ring-09', 'ring-09'], ['ring-10', 'ring-10']],
        gallery: { zen: 'ftr-enso-zen', grunge: 'ftr-enso-grunge', 'ring-01': 'ftr-enso-ring-01', 'ring-09': 'ftr-enso-ring-09', 'ring-10': 'ftr-enso-ring-10' } })],
    },
    kage: {
      label: 'Học Kage', fn: 'vp-footer-kage', img: () => 'ftr-kage',
      desc: 'Tên, hình kunai, khẩu hiệu và số trang trong huy hiệu.',
      fields: [F('color', 'color', '#FF3D00', 'Màu'), F('slogan', 'str', 'Level Up Your Knowledge', 'Khẩu hiệu'),
        F('kunai-path', 'sel', 'kunai.svg', 'Hình kunai', { opts: [['kunai.svg', 'Có'], ['=none', 'Bỏ']] })],
    },
    mstandard: { label: 'Vietphys chuẩn', fn: 'vp-manual-footer-standard', img: () => 'ftr-manual-standard', noArgs: true,
      desc: 'Footer Kage màu xanh với khẩu hiệu Vietphys.', fields: [] },
    mfancy: {
      label: 'Vietphys fancy', fn: 'vp-manual-footer-fancy', img: () => 'ftr-manual-fancy',
      desc: 'Học Kage + kunai + khẩu hiệu, số trang trong shuriken lớn.',
      fields: [F('slogan', 'str', 'Vietphys Typst Engine • Sách & Đề Thi Chuẩn Quốc Gia', 'Khẩu hiệu'),
        F('color', 'color', '#1D3B7A', 'Màu', { allowAuto: true })],
    },
    wbdefault: { label: 'Mặc định workbook', img: () => 'ftr-shuriken-compact', workbookOnly: true,
      desc: 'Shuriken compact “Học Kage — Level up your knowledge”.', fields: [] },
  };

  // ---------- Kiểu heading ----------
  const HEADINGS = {
    modern: {
      label: 'Modern', fn: 'vp-heading-theme-modern', img: () => 'ht-modern',
      desc: 'Số mục trong khối màu, tiêu đề font tròn. Mặc định của vp-page-setup.',
      fields: [F('numbering', 'sel', '1.1.1.1', 'Đánh số', { opts: NUMBERING }), F('color', 'color', 'auto', 'Màu'),
        F('font', 'raw', '', 'Font', { ph: '("Rounded Mplus 1c", "Arial")' }),
        F('paragraph-indent', 'raw', '', 'Thụt đầu dòng', { ph: '1.5em' })],
    },
    t01: {
      label: 'Theme 01', fn: 'vp-heading-theme-01', img: () => 'ht-01',
      desc: 'Thanh nền nhạt, số mục nổi bật.',
      fields: [F('numbering', 'sel', '1.1.1.1', 'Đánh số', { opts: NUMBERING }), F('color', 'color', 'auto', 'Màu'),
        F('bg-color', 'color', 'auto', 'Màu nền'), F('paragraph-indent', 'raw', '', 'Thụt đầu dòng', { ph: '1.5em' })],
    },
    native: {
      label: 'Native', fn: 'vp-heading-theme-native', img: () => 'ht-native',
      desc: 'Heading Typst gốc, tối giản — hợp với đề kiểm tra.',
      fields: [F('numbering', 'sel', '1.1.1.1', 'Đánh số', { opts: NUMBERING }),
        F('paragraph-indent', 'raw', '', 'Thụt đầu dòng', { ph: '1.5em' }),
        F('heading-leading', 'raw', '', 'Giãn dòng tiêu đề', { ph: '0.55em' })],
    },
    academic: {
      label: 'Học thuật', fn: 'vp-heading-theme-academic', img: (v) => 'ht-academic-' + v.variant,
      desc: 'Serif, không trang trí — bài báo (paper) hoặc luận văn/SKKN (thesis).',
      fields: [F('variant', 'sel', 'paper', 'Biến thể', { opts: [['paper', 'paper (11pt)'], ['thesis', 'thesis (12pt)']],
        gallery: { paper: 'ht-academic-paper', thesis: 'ht-academic-thesis' } }),
        F('numbering', 'sel', '1.1.1.1', 'Đánh số', { opts: NUMBERING }),
        F('font', 'str', 'Times New Roman', 'Font'), F('color', 'color', '#222222', 'Màu'),
        F('chapter-pagebreak', 'bool', false, 'Sang trang trước mục cấp 1'),
        F('body-size', 'raw', '', 'Cỡ chữ thân', { ph: 'auto (11pt/12pt)' }),
        F('body-leading', 'raw', '', 'Giãn dòng thân', { ph: 'auto' }),
        F('paragraph-indent', 'raw', '', 'Thụt đầu dòng', { ph: '1.5em' }),
        F('heading-leading', 'raw', '', 'Giãn dòng tiêu đề', { ph: '0.55em', adv: true }),
        F('heading-before', 'raw', '', 'Khoảng trước tiêu đề', { ph: 'auto', adv: true }),
        F('heading-after', 'raw', '', 'Khoảng sau tiêu đề', { ph: 'auto', adv: true })],
    },
    wbdefault: { label: 'Mặc định workbook', img: () => 'ht-modern', workbookOnly: true,
      desc: 'Modern, font Arial, không thụt đầu dòng, mục cấp 1 đánh số La Mã.', fields: [] },
  };

  // ---------- Kiểu câu hỏi (vp-set-question-style) ----------
  const QSTYLE = [
    F('num-style', 'sel', '', 'Kiểu số câu', { opts: [['', 'Mặc định (1, 2, 3)'], ['I', 'I, II, III'], ['i', 'i, ii, iii'], ['a', 'a, b, c'], ['A', 'A, B, C']] }),
    F('prefix', 'str', 'Câu', 'Tiền tố nhãn câu', { hint: 'Câu, Bài, Ví dụ… để trống = chỉ số' }),
    F('ans-shape', 'sel', '', 'Hình đánh dấu đáp án', { opts: [['', 'Mặc định (tròn)'], ['circle', 'Tròn'], ['square', 'Vuông'], ['rounded', 'Bo góc']],
      gallery: { '': 'q-shape-circle', circle: 'q-shape-circle', square: 'q-shape-square', rounded: 'q-shape-rounded' } }),
    F('lbl-color', 'color', '', 'Màu chữ nhãn câu'), F('lbl-bg', 'color', '', 'Nền nhãn câu'),
    F('lbl-border', 'raw', '', 'Viền nhãn', { ph: '1pt + rgb("#1890FF")' }), F('lbl-radius', 'raw', '', 'Bo góc nhãn', { ph: '3pt' }),
    F('lbl-padding', 'raw', '', 'Đệm nhãn', { ph: '(x: 6pt, y: 2pt)' }),
    F('icon-before', 'raw', '', 'Icon trước nhãn', { ph: '[★]', adv: true }), F('icon-after', 'raw', '', 'Icon sau nhãn', { ph: '[✎]', adv: true }),
    F('q-bg', 'color', '', 'Nền khung câu'), F('q-border', 'raw', '', 'Viền khung câu', { ph: '0.8pt + rgb("#BAD8FF")' }),
    F('q-radius', 'raw', '', 'Bo góc khung câu', { ph: '5pt' }), F('q-padding', 'raw', '', 'Đệm khung câu', { ph: '12pt' }),
    F('opt-color', 'color', '', 'Màu chữ cái phương án', { adv: true }), F('opt-bg', 'color', '', 'Nền chữ cái phương án', { adv: true }),
    F('opt-border', 'raw', '', 'Viền chữ cái phương án', { ph: '0.6pt + gray', adv: true }), F('opt-radius', 'raw', '', 'Bo góc chữ cái phương án', { ph: '2pt', adv: true }),
    F('ans-mark-border', 'raw', '', 'Viền dấu đáp án', { ph: 'rgb("#333")', adv: true }), F('ans-mark-bg', 'color', '', 'Nền dấu đáp án', { adv: true }),
    F('ans-mark-width', 'raw', '', 'Độ dày viền dấu', { ph: '0.8pt', adv: true }), F('ans-text-color', 'color', '', 'Màu chữ trong dấu', { adv: true }),
    F('lines', 'raw', '', 'Số dòng kẻ mặc định (tự luận)', { ph: '5', adv: true }),
  ];
  // Màu rỗng = không đặt (auto).
  for (const f of QSTYLE) if (f.t === 'color') f.d = '';
  const LABEL_PRESETS = {
    plain: { label: 'Chữ đậm', img: 'q-lbl-plain', set: { 'lbl-bg': '', 'lbl-color': '', 'lbl-border': '', 'lbl-radius': '' } },
    filled: { label: 'Nền màu', img: 'q-lbl-filled', set: { 'lbl-bg': '#1890FF', 'lbl-color': '#FFFFFF', 'lbl-border': '', 'lbl-radius': '3pt' } },
    outline: { label: 'Viền', img: 'q-lbl-outline', set: { 'lbl-bg': '', 'lbl-color': '', 'lbl-border': '1pt + rgb("#1890FF")', 'lbl-radius': '3pt' } },
    pill: { label: 'Viên thuốc', img: 'q-lbl-pill', set: { 'lbl-bg': '#E6F4FF', 'lbl-color': '#0958D9', 'lbl-border': '', 'lbl-radius': '10pt' } },
  };
  const CARD_PRESETS = {
    plain: { label: 'Không khung', img: 'q-student', set: { 'q-bg': '', 'q-border': '', 'q-radius': '' } },
    card: { label: 'Thẻ nền nhạt', img: 'q-card', set: { 'q-bg': '#F5F9FF', 'q-border': '0.8pt + rgb("#BAD8FF")', 'q-radius': '6pt' } },
  };

  // ---------- Nhãn chữ (vp-set-labels) ----------
  const LABELS = [
    F('statement', 'str', 'Phát biểu', 'Cột phát biểu (Đ/S)'), F('tf-true', 'str', 'Đ', 'Cột Đúng'), F('tf-false', 'str', 'S', 'Cột Sai'),
    F('solution', 'str', 'Lời giải:', 'Nhãn lời giải'), F('answer', 'str', '➜ Đáp số:', 'Nhãn đáp số'),
    F('keys-title', 'str', 'BẢNG ĐÁP ÁN NHANH', 'Tiêu đề bảng đáp án'), F('solutions-title', 'str', 'HƯỚNG DẪN GIẢI CHI TIẾT', 'Tiêu đề phần lời giải'),
    F('keys-mcq', 'str', 'PHẦN I. TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN', 'Mục đáp án trắc nghiệm'),
    F('keys-tf', 'str', 'PHẦN II. TRẮC NGHIỆM ĐÚNG/SAI', 'Mục đáp án Đúng/Sai'),
    F('keys-short', 'str', 'PHẦN III. TRẢ LỜI NGẮN & TỰ LUẬN', 'Mục đáp án trả lời ngắn'),
    F('keys-question', 'str', 'Câu', 'Cột “Câu” trong bảng đáp án'),
  ];

  const THEME_PRESETS = {
    ocean: ['#1890FF', 'Đại dương'], konoha: ['#5F9E31', 'Làng Lá'], minato: ['#F59E0B', 'Tia chớp vàng'],
    uchiha: ['#E53E3E', 'Lửa Uchiha'], wind: ['#0EA5E9', 'Phong độn'], shadow: ['#2D3748', 'Ám bộ'],
    violet: ['#8B5CF6', 'Rinnegan'], emerald: ['#10B981', 'Ngọc lục bảo'],
  };

  const CHAPTER_STYLES = { none: 'Không mở chương', chap_modern: 'Modern (sóng + cổng torii)', chap_hexagon: 'Lục giác', default: 'Huy hiệu giữa', workbook: 'Preset workbook' };
  const LESSON_STYLES = { none: 'Không mở bài', less_modern: 'Modern (tab BÀI HỌC)', less_ribbon: 'Ribbon', less_default: 'Mặc định', less_star: 'Ngôi sao', workbook: 'Preset workbook' };

  // ---------- Mặc định theo khung ----------
  const ENGINE = {
    setup: {
      page: { paper: 'a4', marginX: '2cm', marginTop: '2.5cm', marginBottom: '2.5cm', font: 'Times New Roman', fontSize: '13pt',
        leading: '1.2em', headerAscent: '', footerDescent: '', fracSize: 'large' },
      hierarchy: 'auto', theme: 'ocean', heading: 'modern', header: 'none', footer: 'none',
      ex: { showAnswers: false, showSolutions: false, showLevels: true, showSources: true, qSpacing: '', stemSpacing: '12pt',
        lineSpacing: '1.2em', linesAbove: '8pt', keepFirstLine: false, keepTogether: [], instructionGap: '12pt', tfInset: '', optionGap: '' },
    },
    workbook: {
      page: { paper: 'a4', marginX: '2cm', marginTop: '2cm', marginBottom: '1.6cm', font: 'Times New Roman', fontSize: '14pt',
        leading: '0.55em', headerAscent: '23pt', footerDescent: '6pt', fracSize: 'large' },
      hierarchy: 'book', theme: 'ocean', heading: 'wbdefault', header: 'wbdefault', footer: 'wbdefault',
      ex: { showAnswers: false, showSolutions: false, showLevels: false, showSources: false, qSpacing: '6pt', stemSpacing: '7pt',
        lineSpacing: '1.8em', linesAbove: '16pt', keepFirstLine: true, keepTogether: ['short'], instructionGap: '14pt', tfInset: '(x: 5pt, y: 7pt)', optionGap: '' },
    },
  };
  const EX_KEYS = { showAnswers: 'show-answers', showSolutions: 'show-solutions', showLevels: 'show-levels', showSources: 'show-sources',
    qSpacing: 'q-spacing', stemSpacing: 'stem-spacing', lineSpacing: 'line-spacing', linesAbove: 'lines-above',
    keepFirstLine: 'keep-first-line', keepTogether: 'keep-together', instructionGap: 'instruction-gap', tfInset: 'tf-inset', optionGap: 'option-gap' };

  function tplVals(table) {
    const out = {};
    for (const [id, t] of Object.entries(table)) out[id] = defaultsOf(t.fields);
    return out;
  }

  function baseState(engine = 'setup') {
    const E = ENGINE[engine];
    return {
      docType: 'toi-gian', engine,
      importMode: 'local', importPath: '../vietphys.typ',
      docTitle: '', docAuthor: '',
      wbTitle: 'SÁCH BÀI TẬP', wbSubtitle: 'LUYỆN TẬP THEO CHỦ ĐỀ',
      page: { ...clone(E.page), fracSize: 'normal' },
      theme: { mode: 'preset', preset: E.theme, color: '#184C99' },
      hierarchy: E.hierarchy,
      header: { kind: E.header, vals: tplVals(HEADERS) },
      footer: { kind: E.footer, vals: tplVals(FOOTERS) },
      heading: { kind: E.heading, vals: tplVals(HEADINGS) },
      teacher: false, teacherKey: 'gv',
      ex: { ...clone(E.ex), optionGap: 'leading' },
      qs: defaultsOf(QSTYLE),
      labels: defaultsOf(LABELS),
      start: {
        outline: false, outlineSubtitle: 'VẬT LÍ 12',
        chapter: { style: 'none', num: '1', title: 'DAO ĐỘNG CƠ' },
        lesson: { style: 'none', num: '1', title: 'DAO ĐỘNG ĐIỀU HÒA', subtitle: '', tabText: 'BÀI HỌC' },
      },
      end: { solutions: false, keys: false, scope: 'all', mcqColumns: '5', shortColumns: '4' },
    };
  }

  // ---------- Preset loại tài liệu ----------
  const PRESETS = {
    'bai-hoc': {
      label: 'Bài học / lí thuyết', icon: '📘', desc: 'Một bài có banner bài học, header hiện đại, hộp kiến thức và bài tập vận dụng.',
      apply(s) {
        s.page.fontSize = '12pt'; s.page.leading = '0.9em'; s.hierarchy = 'lesson';
        s.header.kind = 'modern'; Object.assign(s.header.vals.modern, { title: 'VẬT LÍ 12', subtitle: 'Dao động cơ' });
        s.footer.kind = 'enso'; Object.assign(s.footer.vals.enso, { title: 'VẬT LÍ 12', slogan: 'Học chắc – hiểu sâu', 'page-format': '1 / total' });
        s.start.lesson = { style: 'less_modern', num: '1', title: 'DAO ĐỘNG ĐIỀU HÒA', subtitle: 'Mô tả dao động và phương trình li độ', tabText: 'BÀI HỌC' };
        s.docTitle = 'Bài 1. Dao động điều hòa';
      },
    },
    'de-kiem-tra': {
      label: 'Đề kiểm tra', icon: '📝', desc: 'Header mã đề + thời gian, heading tối giản, bản HS/GV bằng --input, bảng đáp án cuối đề.',
      apply(s) {
        Object.assign(s.page, { fontSize: '12pt', leading: '0.75em', marginX: '1.8cm', marginTop: '2.4cm', marginBottom: '2cm' });
        s.theme.preset = 'uchiha'; s.hierarchy = 'standalone';
        s.header.kind = 'modern';
        Object.assign(s.header.vals.modern, { title: 'ĐỀ KIỂM TRA GIỮA KÌ I', subtitle: 'Môn Vật lí 12', icon: 'pen-ruler', info: 'exam', examCode: 'MÃ ĐỀ 101', examTime: '50 phút' });
        s.footer.kind = 'simple';
        Object.assign(s.footer.vals.simple, { 'left-text': 'text', 'left-text__text': 'Mã đề 101', 'center-text': 'page-total', 'right-text': 'text', 'right-text__text': 'Vietphys', color: '#52636B', 'line-width': '0.4pt' });
        s.heading.kind = 'native'; s.heading.vals.native.numbering = '=none'; s.heading.vals.native['paragraph-indent'] = '0pt';
        s.teacher = true; s.ex.showLevels = false; s.ex.showSources = false; s.ex.qSpacing = '10pt'; s.ex.stemSpacing = '6pt';
        s.end.keys = true; s.docTitle = 'Đề kiểm tra giữa kì I — Vật lí 12';
      },
    },
    'phieu-bai-tap': {
      label: 'Phiếu bài tập', icon: '🧾', desc: 'Header 3 vùng gọn, dòng kẻ rộng để học sinh viết, mục đánh số La Mã.',
      apply(s) {
        Object.assign(s.page, { fontSize: '12pt', leading: '0.8em', marginTop: '2.2cm', marginBottom: '2cm' });
        s.theme.preset = 'konoha'; s.hierarchy = 'standalone';
        s.header.kind = 'simple';
        Object.assign(s.header.vals.simple, { 'left-text__text': 'VẬT LÍ 10', 'center-text__text': 'PHIẾU BÀI TẬP SỐ 1', 'right-text': 'text', 'right-text__text': 'Họ tên: ................', color: '#2F5D1E', 'line-width': '0.6pt' });
        s.footer.kind = 'simple'; Object.assign(s.footer.vals.simple, { 'left-text': 'empty', color: '#2F5D1E', 'line-width': '0.6pt' });
        s.heading.kind = 'native'; s.heading.vals.native.numbering = 'I.'; s.heading.vals.native['paragraph-indent'] = '0pt';
        s.ex.showLevels = false; s.ex.showSources = false; s.ex.lineSpacing = '1.7em'; s.ex.linesAbove = '12pt';
        s.qs['ans-shape'] = 'square';
      },
    },
    'de-cuong': {
      label: 'Đề cương ôn tập', icon: '📚', desc: 'Lí thuyết + ví dụ + luyện tập; lời giải và đáp án gom cuối tài liệu.',
      apply(s) {
        Object.assign(s.page, { fontSize: '12pt', leading: '0.85em' });
        s.theme.preset = 'wind';
        s.header.kind = 'modern'; Object.assign(s.header.vals.modern, { title: 'ĐỀ CƯƠNG ÔN TẬP', subtitle: 'Vật lí 12 — Học kì I', style: 'card', icon: 'book-open' });
        s.footer.kind = 'shuriken'; Object.assign(s.footer.vals.shuriken, { title: 'VẬT LÍ 12', slogan: 'Ôn tập chủ động', icon: 'shuriken', 'page-format': '1 / total' });
        s.heading.kind = 't01'; s.teacher = true; s.ex.showSources = false;
        s.end.solutions = true; s.end.keys = true;
      },
    },
    'sach-bai-tap': {
      label: 'Sách bài tập', icon: '📗', engine: 'workbook', desc: 'Preset vp-workbook: chương lục giác, bài sang trang mới, 4 dạng câu, giãn dòng viết.',
      apply(s) {
        s.wbTitle = 'BÀI TẬP VẬT LÍ 10'; s.teacher = true;
        s.start.chapter = { style: 'workbook', num: '1', title: 'ĐỘNG HỌC' };
        s.start.lesson = { style: 'workbook', num: '1', title: 'Quãng đường và độ dịch chuyển', subtitle: '', tabText: 'BÀI' };
      },
    },
    'chuyen-de': {
      label: 'Sách / chuyên đề nhiều chương', icon: '📖', desc: 'Mục lục tự động, banner chương & bài, header hiện chương, đánh số theo cây sách.',
      apply(s) {
        Object.assign(s.page, { fontSize: '12pt', leading: '0.85em', marginTop: '2.6cm', marginBottom: '2.4cm' });
        s.theme.preset = 'violet'; s.hierarchy = 'book';
        s.header.kind = 'fancy'; Object.assign(s.header.vals.fancy, { title: 'CHUYÊN ĐỀ VẬT LÍ 12', subtitle: 'BỒI DƯỠNG HỌC SINH GIỎI', icon: 'atom', compact: true, color: 'auto' });
        s.footer.kind = 'enso'; Object.assign(s.footer.vals.enso, { title: 'VẬT LÍ 12', slogan: 'Bồi dưỡng HSG', 'enso-style': 'ring-09', divider: 'brush', 'page-format': '1 / total' });
        s.start.outline = true; s.start.outlineSubtitle = 'CHUYÊN ĐỀ VẬT LÍ 12';
        s.start.chapter = { style: 'chap_modern', num: '1', title: 'DAO ĐỘNG CƠ' };
        s.start.lesson = { style: 'less_modern', num: '1', title: 'DAO ĐỘNG ĐIỀU HÒA', subtitle: '', tabText: 'BÀI HỌC' };
        s.teacher = true; s.end.solutions = true;
      },
    },
    'hoc-thuat': {
      label: 'Bài báo / SKKN', icon: '🎓', desc: 'Heading học thuật serif, header một dòng, phù hợp bài báo, sáng kiến kinh nghiệm.',
      apply(s) {
        Object.assign(s.page, { marginX: '2.5cm', marginTop: '2cm', marginBottom: '2cm', leading: '0.8em' });
        s.theme.preset = 'shadow'; s.hierarchy = 'standalone';
        s.header.kind = 'simple'; Object.assign(s.header.vals.simple, { 'left-text': 'empty', 'center-text__text': 'SÁNG KIẾN KINH NGHIỆM — MÔN VẬT LÍ', 'line-width': '0.4pt' });
        s.footer.kind = 'simple'; Object.assign(s.footer.vals.simple, { 'left-text': 'empty', 'line-width': '0.4pt' });
        s.heading.kind = 'academic'; s.heading.vals.academic.variant = 'thesis';
        s.ex.showLevels = false; s.ex.showSources = false;
        s.docTitle = 'Sáng kiến kinh nghiệm'; s.docAuthor = 'Tác giả';
      },
    },
    'toi-gian': { label: 'Tối giản', icon: '✳️', desc: 'Chỉ import và vp-page-setup với mặc định của gói — tự chỉnh từ đầu.', apply() {} },
  };

  function stateForPreset(id) {
    const p = PRESETS[id];
    const s = baseState(p.engine || 'setup');
    s.docType = id;
    p.apply(s);
    return s;
  }

  // Cấu hình bật gần như mọi tùy chọn — dùng để kiểm tra biên dịch.
  function kitchenSinkState(engine = 'setup') {
    const s = baseState(engine);
    Object.assign(s.page, { paper: 'a4', marginX: '1.8cm', marginTop: '2.4cm', marginBottom: '2.2cm', font: 'Arial', fontSize: '11pt', leading: '0.8em', headerAscent: '20pt', footerDescent: '8pt' });
    s.theme = { mode: 'color', preset: 'ocean', color: '#0F766E' };
    s.hierarchy = 'book'; s.docTitle = 'Kiểm tra'; s.docAuthor = 'Vietphys';
    s.header.kind = 'modern';
    Object.assign(s.header.vals.modern, { subtitle: 'Ôn thi', style: 'card', icon: '=none', info: 'pill', pillText: 'Chuyên đề', color: '#B91C1C', font: '"Arial"', 'title-size': '12pt', 'badge-size': '26pt' });
    s.footer.kind = 'shuriken';
    Object.assign(s.footer.vals.shuriken, { title: 'VẬT LÍ', icon: 'logo', divider: 'brush', 'page-format': '1 / total', compact: true, 'accent-color': '#B08D57', 'title-size': '12pt', 'badge-size': '27pt' });
    s.heading.kind = 'academic'; Object.assign(s.heading.vals.academic, { variant: 'thesis', numbering: 'I.1.a', 'chapter-pagebreak': false, 'body-size': '12pt', 'heading-before': '12pt' });
    s.teacher = true;
    Object.assign(s.ex, { showLevels: false, qSpacing: '9pt', stemSpacing: '6pt', lineSpacing: '1.5em', linesAbove: '10pt', keepFirstLine: true, keepTogether: ['short', 'essay'], instructionGap: '10pt', tfInset: '(x: 5pt, y: 6pt)' });
    Object.assign(s.qs, { 'num-style': 'I', prefix: 'Bài', 'ans-shape': 'rounded', 'lbl-bg': '#E6F4FF', 'lbl-color': '#0958D9', 'lbl-radius': '10pt', 'lbl-padding': '(x: 6pt, y: 2pt)',
      'icon-before': '[★]', 'q-bg': '#F5F9FF', 'q-border': '0.8pt + rgb("#BAD8FF")', 'q-radius': '6pt', 'q-padding': '10pt', 'opt-color': '#0958D9', 'opt-radius': '2pt',
      'ans-mark-width': '1pt', 'ans-text-color': '#333333', lines: '4' });
    Object.assign(s.labels, { solution: 'Hướng dẫn:', 'keys-title': 'ĐÁP ÁN' });
    s.start = { outline: true, outlineSubtitle: 'KIỂM TRA',
      chapter: { style: engine === 'workbook' ? 'workbook' : 'chap_hexagon', num: '2', title: 'SÓNG' },
      lesson: { style: engine === 'workbook' ? 'workbook' : 'less_ribbon', num: '3', title: 'Sóng cơ', subtitle: 'Truyền sóng', tabText: 'BÀI' } };
    s.end = { solutions: true, keys: true, scope: 'all', mcqColumns: '4', shortColumns: '3' };
    if (engine === 'workbook') { s.header.kind = 'wbdefault'; s.heading.kind = 'wbdefault'; s.page.fontSize = '13pt'; }
    return s;
  }

  // ---------- Sinh mã ----------
  function importLine(s) {
    if (s.importMode === 'preview') return '#import "@preview/vietphys:0.1.0": *';
    if (s.importMode === 'path') return '#import ' + q(s.importPath || '../vietphys.typ') + ': *';
    return '#import "@local/vietphys:0.1.0": *';
  }

  function templateCode(table, part, indent) {
    const t = table[part.kind];
    if (!t || !t.fn) return null;
    if (t.noArgs) return t.fn + '()';
    return call(t.fn, argsOf(t.fields, part.vals[part.kind]), indent);
  }

  function headingCode(s, indent) {
    const t = HEADINGS[s.heading.kind];
    if (!t.fn) return null;
    const args = argsOf(t.fields, s.heading.vals[s.heading.kind]);
    if (!args.length && s.heading.kind === ENGINE[s.engine].heading) return null;
    return withArgs(t.fn, args, indent);
  }

  // Lề trái, phải riêng (marginLeft, marginRight) là tùy chọn; không có thì cả hai bằng marginX.
  const marginL = (p) => p.marginLeft || p.marginX;
  const marginR = (p) => p.marginRight || p.marginX;
  function marginCode(p) {
    const l = marginL(p), r = marginR(p);
    if (l !== r) return '(left: ' + l + ', right: ' + r + ', top: ' + p.marginTop + ', bottom: ' + p.marginBottom + ')';
    if (p.marginTop === p.marginBottom) return '(x: ' + l + ', y: ' + p.marginTop + ')';
    return '(x: ' + l + ', top: ' + p.marginTop + ', bottom: ' + p.marginBottom + ')';
  }

  function pageArgs(s, indent) {
    const E = ENGINE[s.engine], p = s.page, d = E.page, a = [];
    if (p.paper !== d.paper) a.push('paper: ' + q(p.paper));
    if (marginL(p) !== d.marginX || marginR(p) !== d.marginX || p.marginTop !== d.marginTop || p.marginBottom !== d.marginBottom) a.push('margin: ' + marginCode(p));
    if (p.font !== d.font) a.push('font: ' + (p.font.trim().startsWith('(') ? p.font : q(p.font)));
    if (p.fontSize !== d.fontSize) a.push('font-size: ' + p.fontSize);
    if (p.leading !== d.leading) a.push('leading: ' + p.leading);
    if (p.fracSize && p.fracSize !== d.fracSize) a.push('frac-size: ' + q(p.fracSize));
    if (p.headerAscent !== d.headerAscent && p.headerAscent !== '') a.push('header-ascent: ' + p.headerAscent);
    if (p.footerDescent !== d.footerDescent && p.footerDescent !== '') a.push('footer-descent: ' + p.footerDescent);
    if (s.theme.mode === 'color') {
      if (s.engine === 'workbook') a.push('theme-preset: none');
      a.push('theme-color: rgb(' + q(s.theme.color.toUpperCase()) + ')');
    } else if (s.theme.preset !== E.theme) a.push('theme-preset: ' + q(s.theme.preset));
    if (s.hierarchy !== E.hierarchy) a.push('hierarchy: ' + (s.hierarchy === 'auto' ? 'auto' : q(s.hierarchy)));
    const h = headingCode(s, '');
    if (h) a.push('heading-theme: ' + h);
    return a;
  }

  function exArgs(s) {
    const d = ENGINE[s.engine].ex, a = [];
    for (const [k, tk] of Object.entries(EX_KEYS)) {
      if (s.teacher && (k === 'showAnswers' || k === 'showSolutions')) { a.push(tk + ': ' + 'la-gv'); continue; }
      const v = s.ex[k];
      if (k === 'keepTogether') {
        if (v.slice().sort().join() !== d[k].slice().sort().join()) a.push(tk + ': (' + v.map(q).join(', ') + (v.length === 1 ? ',' : '') + ')');
        continue;
      }
      if (v === undefined || String(v) === String(d[k]) || v === '') continue;
      a.push(tk + ': ' + (k === 'optionGap' && !/^[\d.]/.test(String(v)) ? q(v) : v));
    }
    return a;
  }

  function startCode(s) {
    const out = [], st = s.start;
    if (st.outline) out.push(call('#vp-book-outline', ['subtitle: ' + q(st.outlineSubtitle)]));
    const c = st.chapter;
    if (c.style !== 'none') {
      const args = [c.num ? 'num: ' + (/^\d+$/.test(c.num) ? c.num : q(c.num)) : null, 'title: ' + q(c.title)].filter(Boolean);
      if (c.style === 'workbook') out.push(call('#vp-workbook-chapter', args));
      else out.push(call('#vp-chapter', args.concat(c.style !== 'chap_modern' ? ['style: ' + q(c.style)] : [])));
    }
    const l = st.lesson;
    if (l.style !== 'none') {
      const args = [l.num ? 'num: ' + (/^\d+$/.test(l.num) ? l.num : q(l.num)) : null, 'title: ' + q(l.title),
        l.subtitle ? 'subtitle: ' + q(l.subtitle) : null].filter(Boolean);
      if (l.style === 'workbook') {
        if (l.tabText !== 'BÀI') args.push('tab-text: ' + q(l.tabText));
        out.push(call('#vp-workbook-lesson', args));
      } else {
        if (l.style !== 'less_modern') args.push('style: ' + q(l.style));
        if (l.tabText !== 'BÀI HỌC') args.push('tab-text: ' + q(l.tabText));
        out.push(call('#vp-lesson', args));
      }
    }
    return out;
  }

  function endCode(s) {
    const e = s.end, out = [];
    const scope = e.scope !== 'all' ? ['scope: ' + q(e.scope)] : [];
    if (e.solutions) out.push(call('#vp-print-solutions', scope));
    if (e.keys) {
      const a = scope.slice();
      if (e.mcqColumns !== '5') a.push('mcq-columns: ' + e.mcqColumns);
      if (e.shortColumns !== '4') a.push('short-columns: ' + e.shortColumns);
      out.push(call('#vp-print-keys', a));
    }
    return out;
  }

  // opts.body: chèn nội dung vào giữa phần mở đầu và phần cuối (dùng khi render ảnh).
  function generate(s, opts = {}) {
    const L = [];
    const docLabel = (PRESETS[s.docType] || {}).label || 'Tùy chỉnh';
    L.push('// ===== Preamble Vietphys — ' + docLabel + ' =====');
    L.push(importLine(s));
    L.push('');
    if (s.teacher) {
      L.push('// Bản giáo viên (hiện đáp án + lời giải): typst compile --input ' + s.teacherKey + '=true tep.typ');
      L.push('#let la-gv = sys.inputs.at(' + q(s.teacherKey) + ', default: "false") == "true"');
      L.push('');
    }
    if (s.engine === 'setup' && (s.docTitle || s.docAuthor)) {
      const a = [];
      if (s.docTitle) a.push('title: ' + q(s.docTitle));
      if (s.docAuthor) a.push('author: ' + q(s.docAuthor));
      L.push(call('#set document', a));
    } else if (s.engine === 'workbook' && s.docAuthor) {
      L.push('#set document(author: ' + q(s.docAuthor) + ')');
    }

    const hdr = templateCode(HEADERS, s.header, '');
    const ftr = templateCode(FOOTERS, s.footer, '');
    const ex = exArgs(s);

    if (s.engine === 'workbook') {
      const a = ['title: ' + q(s.wbTitle), 'subtitle: ' + q(s.wbSubtitle)];
      const pa = pageArgs(s, '');
      if (pa.length) a.push(call('page: ', pa));
      if (ex.length) a.push(call('questions: ', ex));
      if (s.header.kind !== 'wbdefault') a.push('header: ' + (hdr || 'none'));
      if (s.footer.kind !== 'wbdefault') a.push('footer: ' + (ftr || 'none'));
      L.push(call('#show: vp-workbook.with', a));
    } else {
      const a = pageArgs(s, '');
      if (hdr) a.push('header: ' + hdr);
      if (ftr) a.push('footer: ' + ftr);
      L.push(a.length ? call('#show: vp-page-setup.with', a) : '#show: vp-page-setup');
      if (ex.length) L.push(call('#show: vp-exercise-layout.with', ex));
    }

    const qs = argsOf(QSTYLE, s.qs);
    if (qs.length) L.push(call('#vp-set-question-style', qs));
    const lb = argsOf(LABELS, s.labels);
    if (lb.length) L.push(call('#vp-set-labels', lb));

    const start = startCode(s);
    if (start.length) { L.push(''); L.push(...start); }
    L.push('');
    L.push(opts.body != null ? opts.body : '// ----- Soạn nội dung tài liệu ở đây -----');
    const end = endCode(s);
    if (end.length) { L.push(''); L.push('// ----- Phần cuối -----'); L.push(...end); }
    return L.join('\n') + '\n';
  }

  const api = { q, F, HEADERS, FOOTERS, HEADINGS, QSTYLE, LABELS, LABEL_PRESETS, CARD_PRESETS, THEME_PRESETS, CHAPTER_STYLES,
    LESSON_STYLES, ENGINE, PRESETS, NUMBERING, baseState, stateForPreset, kitchenSinkState, generate, argsOf, visible, clone };
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
  else root.VPGen = api;
})(typeof window !== 'undefined' ? window : globalThis);
