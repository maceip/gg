const { chromium } = require('playwright-core');
const path = require('path');

const exe = process.env.HOME + '/Library/Caches/ms-playwright/chromium-1248/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing';

(async () => {
  const browser = await chromium.launch({
    executablePath: exe,
    args: ['--allow-file-access-from-files', '--use-gl=angle', '--use-angle=metal',
           '--enable-gpu-rasterization', '--ignore-gpu-blocklist', '--force-device-scale-factor=1'],
  });
  const page = await browser.newPage({ viewport: { width: 1600, height: 900 }, deviceScaleFactor: 2 });
  const errs = [];
  page.on('console', m => { if (m.type() === 'error' || m.type() === 'warning') errs.push(m.type() + ': ' + m.text()); });
  page.on('pageerror', e => errs.push('PAGEERROR: ' + e.message));

  await page.goto('file://' + path.join(__dirname, 'index.html'));
  await page.waitForTimeout(4500);
  await page.screenshot({ path: path.join(__dirname, 'shot.png') });
  console.log(errs.slice(0, 20).join('\n') || 'no console errors');
  await browser.close();
})();
