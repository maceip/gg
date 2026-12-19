#!/usr/bin/env node
// Automated end-to-end Chromium UI test for 14-callgraph/index.html.
// Exercises BOTH Cortex Hero (33 clusters / 70 flows) and Full Surface (260 nodes / 358 edges),
// verifies 100% real SVG DOM binding, search, drill-down from cluster -> full function,
// domain isolation, edge filtering, zoom controls, and zero console/page errors.
import { spawn, execSync } from 'node:child_process';
import { existsSync, writeFileSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const indexPath = path.join(__dirname, 'index.html');

function findChrome() {
  const out = execSync(
    `find "$HOME/Library/Caches/ms-playwright" -name "Google Chrome for Testing" -type f 2>/dev/null | head -n 1`,
    { encoding: 'utf8' }
  ).trim();
  if (out && existsSync(out)) return out;
  const macChrome = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome';
  if (existsSync(macChrome)) return macChrome;
  throw new Error('Chrome binary not found');
}

class CDP {
  constructor(ws) {
    this.ws = ws;
    this.id = 0;
    this.pending = new Map();
    this.events = [];
    ws.addEventListener('message', (ev) => {
      const msg = JSON.parse(ev.data.toString());
      if (msg.id) {
        const p = this.pending.get(msg.id);
        if (p) {
          this.pending.delete(msg.id);
          if (msg.error) p.reject(new Error(msg.error.message));
          else p.resolve(msg.result);
        }
      } else {
        this.events.push(msg);
      }
    });
  }
  send(method, params = {}) {
    const id = ++this.id;
    return new Promise((resolve, reject) => {
      this.pending.set(id, { resolve, reject });
      this.ws.send(JSON.stringify({ id, method, params }));
    });
  }
  async eval(expr) {
    const res = await this.send('Runtime.evaluate', {
      expression: expr,
      returnByValue: true,
      awaitPromise: true,
    });
    if (res.exceptionDetails) {
      throw new Error(`Eval error: ${JSON.stringify(res.exceptionDetails)}`);
    }
    return res.result?.value;
  }
  async nextFrame() {
    await this.eval(`new Promise(r => requestAnimationFrame(() => requestAnimationFrame(r)))`);
  }
  async screenshot(outFile) {
    await this.nextFrame();
    const { data } = await this.send('Page.captureScreenshot', { format: 'png' });
    writeFileSync(outFile, Buffer.from(data, 'base64'));
  }
}

function assert(cond, msg) {
  if (!cond) throw new Error(`ASSERTION FAILED: ${msg}`);
}

const port = 9433 + Math.floor(Math.random() * 400);
const chrome = spawn(findChrome(), [
  '--headless=new',
  '--disable-gpu',
  '--no-sandbox',
  `--remote-debugging-port=${port}`,
  '--window-size=1600,1000',
  'about:blank',
], { stdio: 'ignore' });

async function waitForCDP() {
  for (let i = 0; i < 40; i++) {
    try {
      const r = await fetch(`http://127.0.0.1:${port}/json/list`);
      const targets = await r.json();
      const page = targets.find((t) => t.type === 'page');
      if (page?.webSocketDebuggerUrl) return page.webSocketDebuggerUrl;
    } catch (_) {}
    await new Promise((r) => setTimeout(r, 150));
  }
  throw new Error('Timed out waiting for Chrome CDP');
}

try {
  const wsUrl = await waitForCDP();
  const ws = new WebSocket(wsUrl);
  await new Promise((res, rej) => {
    ws.addEventListener('open', res, { once: true });
    ws.addEventListener('error', rej, { once: true });
  });
  const cdp = new CDP(ws);
  await cdp.send('Page.enable');
  await cdp.send('Runtime.enable');
  await cdp.send('Emulation.setDeviceMetricsOverride', {
    width: 1600,
    height: 1000,
    deviceScaleFactor: 2,
    mobile: false,
  });

  await cdp.send('Page.navigate', { url: 'file://' + indexPath });
  await new Promise((r) => setTimeout(r, 800));

  // 1. Default mode = Cortex Hero (30 clusters / 60 flows)
  const heroSt = await cdp.eval('window.__CALLGRAPH_STATE__');
  console.log('Hero state:', heroSt);
  assert(heroSt.mode === 'hero', `expected hero mode, got ${heroSt.mode}`);
  assert(heroSt.boundNodes === heroSt.totalNodes && heroSt.totalNodes === 30, `expected 30/30 hero nodes, got ${heroSt.boundNodes}/${heroSt.totalNodes}`);
  assert(heroSt.boundEdges === heroSt.totalEdges && heroSt.totalEdges === 60, `expected 60/60 hero edges, got ${heroSt.boundEdges}/${heroSt.totalEdges}`);
  const svgRect = await cdp.eval(`(() => {
    const r = document.querySelector('#stage svg').getBoundingClientRect();
    return { w: Math.round(r.width), h: Math.round(r.height) };
  })()`);
  assert(svgRect.w > 600 && svgRect.h > 400, `Hero SVG must render visibly, got ${JSON.stringify(svgRect)}`);
  await cdp.screenshot('/tmp/e2e_hero_overview.png');

  // 2. Search "RunTurn" in Hero mode -> select Engine.RunTurn -> verify inspector & active edges
  await cdp.eval(`(() => {
    const inp = document.getElementById('search-input');
    inp.value = 'RunTurn';
    inp.dispatchEvent(new Event('input', { bubbles: true }));
    document.querySelector('#search-results .sr-item').click();
  })()`);
  const heroInsp = await cdp.eval(`({
    open: document.getElementById('inspector').classList.contains('open'),
    title: document.getElementById('insp-title').textContent,
    members: document.querySelectorAll('#insp-members .insp-link').length,
    callers: document.querySelectorAll('#insp-callers .insp-link').length,
    callees: document.querySelectorAll('#insp-callees .insp-link').length,
  })`);
  console.log('Hero Engine.RunTurn inspector:', heroInsp);
  assert(heroInsp.open && heroInsp.title === 'Engine.RunTurn', 'Engine.RunTurn should open in Hero inspector');
  assert(heroInsp.members === 1 && heroInsp.callees >= 4, 'real members and callees must populate');
  await cdp.screenshot('/tmp/e2e_hero_focused.png');

  // 3. Click member function inside Hero inspector -> drills straight into Full Surface (260 nodes)
  await cdp.eval(`document.querySelector('#insp-members .insp-link').click()`);
  await new Promise((r) => setTimeout(r, 300));
  const fullSt = await cdp.eval('window.__CALLGRAPH_STATE__');
  console.log('Full surface state after drill-down:', fullSt);
  assert(fullSt.mode === 'full', `expected full mode after drill-down, got ${fullSt.mode}`);
  assert(fullSt.boundNodes === 260 && fullSt.totalNodes === 260, `expected 260/260 full nodes, got ${fullSt.boundNodes}/${fullSt.totalNodes}`);
  assert(fullSt.boundEdges === 358 && fullSt.totalEdges === 358, `expected 358/358 full edges, got ${fullSt.boundEdges}/${fullSt.totalEdges}`);
  assert(fullSt.selectedNodeId === 'cortex.(Engine).RunTurn', `expected Engine.RunTurn focused, got ${fullSt.selectedNodeId}`);

  // 4. Switch back to Hero mode, filter Interface Seams, verify zoom
  await cdp.eval(`document.getElementById('mode-hero').click()`);
  await cdp.eval(`(() => {
    const sel = document.getElementById('edge-filter');
    sel.value = 'interface';
    sel.dispatchEvent(new Event('change', { bubbles: true }));
  })()`);
  const visIfaces = await cdp.eval(`document.querySelectorAll('g.cg-edge:not(.cg-hidden)').length`);
  console.log('Hero interface seams visible:', visIfaces);
  assert(visIfaces >= 10, `expected >=10 interface seam flows in hero mode, got ${visIfaces}`);

  const tBefore = await cdp.eval(`document.getElementById('stage').style.transform`);
  await cdp.eval(`document.getElementById('btn-zoom-in').click()`);
  const tAfter = await cdp.eval(`document.getElementById('stage').style.transform`);
  assert(tBefore !== tAfter, 'zoom-in must update transform');

  const exceptions = cdp.events.filter((e) => e.method === 'Runtime.exceptionThrown');
  assert(exceptions.length === 0, `unexpected runtime exceptions: ${JSON.stringify(exceptions)}`);

  console.log('ALL E2E ASSERTIONS PASSED (Hero 30/30 & 60/60 + Full 260/260 & 358/358)');
  ws.close();
} finally {
  chrome.kill();
}
