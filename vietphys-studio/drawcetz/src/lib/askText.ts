// Hộp nhập một dòng chữ (thay window.prompt — không dùng được trong Electron). Trả về null khi bấm Hủy/Esc.
export function askText(title: string, initial = '', placeholder = ''): Promise<string | null> {
  return new Promise((resolve) => {
    const back = document.createElement('div');
    back.setAttribute('role', 'dialog');
    back.style.cssText = 'position:fixed;inset:0;z-index:9999;background:rgba(15,23,42,.35);display:grid;place-items:center;font:13px system-ui,sans-serif';
    back.innerHTML = `<form style="background:#fff;border-radius:10px;box-shadow:0 12px 40px rgba(0,0,0,.25);padding:16px 18px;min-width:340px;color:#0f172a">
      <div style="font-weight:600;margin-bottom:10px"></div>
      <input style="width:100%;box-sizing:border-box;border:1px solid #cbd5e1;border-radius:6px;padding:7px 9px;font:inherit" />
      <div style="display:flex;justify-content:flex-end;gap:8px;margin-top:12px">
        <button type="button" data-k="no" style="border:1px solid #cbd5e1;background:#fff;border-radius:6px;padding:5px 14px;cursor:pointer">Hủy</button>
        <button type="submit" style="border:0;background:#0369a1;color:#fff;border-radius:6px;padding:5px 14px;cursor:pointer">Đồng ý</button>
      </div></form>`;
    const form = back.querySelector('form')!, input = back.querySelector('input')!;
    back.querySelector('div')!.textContent = title;
    input.value = initial; input.placeholder = placeholder;
    const done = (v: string | null) => { back.remove(); resolve(v); };
    form.addEventListener('submit', (e) => { e.preventDefault(); done(input.value); });
    back.querySelector('[data-k="no"]')!.addEventListener('click', () => done(null));
    back.addEventListener('keydown', (e) => { e.stopPropagation(); if (e.key === 'Escape') done(null); });
    back.addEventListener('pointerdown', (e) => { if (e.target === back) done(null); });
    document.body.appendChild(back);
    setTimeout(() => { input.focus(); input.select(); }, 0);
  });
}
