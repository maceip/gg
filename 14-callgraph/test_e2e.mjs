#!/usr/bin/env node
// Automated end-to-end Chromium UI test for 14-callgraph/index.html.
// Exercises real browser rendering, SVG node/edge DOM binding, search,
// node selection & caller/callee tracing, domain isolation, edge filtering,
// zoom controls, and asserts zero console/page errors.
import { spawn } from 'node:child_process';
import { existsSync, writeFileSync } from 'node:fs';
import { execSync } from 'node:child_process';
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
  async screenshot(outFile) {
    const { data } = await this.send('Page.captureScreenshot', { format: 'png' });
    writeFileSync(outFile, Buffer.from(data, 'base64'));
  }
}

function assert(cond, msg) {
  if (!cond) throw new Error(`ASSERTION FAILED: ${msg}`);
}

const port = 9333 + Math.floor(Math.random() * 400);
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
  await new Promise((r) => setTimeout(r, 900));

  // 1. Assert 100% real SVG binding coverage for nodes and edges
  const st0 = await cdp.eval('window.__CALLGRAPH_STATE__');
  console.log('Initial state:', st0);
  assert(st0.totalNodes === 260, `expected 260 nodes, got ${st0.totalNodes}`);
  assert(st0.boundNodes === st0.totalNodes, `all 260 nodes must bind in SVG, got ${st0.boundNodes}`);
  assert(st0.totalEdges === 358, `expected 358 edges, got ${st0.totalEdges}`);
  assert(st0.boundEdges === st0.totalEdges, `all 358 edges must bind in SVG, got ${st0.boundEdges}`);
  const svgRect = await cdp.eval(`(() => {
    const r = document.querySelector('#stage svg').getBoundingClientRect();
    return { w: Math.round(r.width), h: Math.round(r.height) };
  })()`);
  console.log('Rendered SVG rect:', svgRect);
  assert(svgRect.w > 500 && svgRect.h > 500, `SVG must render visibly, got ${JSON.stringify(svgRect)}`);
  await cdp.screenshot('/tmp/e2e_01_overview.png');

  // 2. Search for "RunTurn", select first result, verify inspector & neighbor highlights
  await cdp.eval(`(() => {
    const inp = document.getElementById('search-input');
    inp.value = 'RunTurn';
    inp.dispatchEvent(new Event('input', { bubbles: true }));
    return document.querySelectorAll('#search-results .sr-item').length;
  })()`);
  const srCount = await cdp.eval(`document.querySelectorAll('#search-results .sr-item').length`);
  assert(srCount >= 1, `expected search results for RunTurn, got ${srCount}`);
  await cdp.eval(`document.querySelector('#search-results .sr-item').click()`);
  await new Promise((r) => setTimeout(r, 250));

  const insp = await cdp.eval(`({
    open: document.getElementById('inspector').classList.contains('open'),
    title: document.getElementById('insp-title').textContent,
    loc: document.getElementById('insp-loc').textContent,
    callers: document.querySelectorAll('#insp-callers .insp-link').length,
    callees: document.querySelectorAll('#insp-callees .insp-link').length,
    activeEdges: document.querySelectorAll('g.cg-edge.cg-active').length,
    selected: window.__CALLGRAPH_STATE__.selectedNodeId,
  })`);
  console.log('Selected RunTurn:', insp);
  assert(insp.open === true, 'inspector should open');
  assert(insp.title === 'Engine.RunTurn', `expected Engine.RunTurn, got ${insp.title}`);
  assert(insp.loc.startsWith('cortex/engine.go:'), `expected cortex/engine.go, got ${insp.loc}`);
  assert(insp.callers >= 1 && insp.callees >= 5, `expected real callers/callees, got ${insp.callers}/${insp.callees}`);
  assert(insp.activeEdges === insp.callers + insp.callees, 'active SVG edges must equal callers + callees');
  const focusRect = await cdp.eval(`(() => {
    const r = document.querySelector('g.cg-node.cg-active').getBoundingClientRect();
    return { left: Math.round(r.left), top: Math.round(r.top), w: Math.round(r.width), h: Math.round(r.height) };
  })()`);
  console.log('Focused node screen rect:', focusRect);
  assert(focusRect.left > 100 && focusRect.left < 1400 && focusRect.top > 50 && focusRect.top < 950,
    `focused node must be centered visibly in viewport, got ${JSON.stringify(focusRect)}`);
  await cdp.eval(`new Promise(r => requestAnimationFrame(() => requestAnimationFrame(r)))`);
  await cdp.screenshot('/tmp/e2e_02_focused_runturn.png');

  // 3. Click a callee inside the inspector to traverse the call graph
  const jumpedTitle = await cdp.eval(`(() => {
    document.querySelector('#insp-callees .insp-link').click();
    return document.getElementById('insp-title').textContent;
  })()`);
  console.log('Traversed to callee:', jumpedTitle);
  assert(jumpedTitle && jumpedTitle !== 'Engine.RunTurn', 'clicking callee must navigate');

  // 4. Close inspector & test domain isolation via legend click
  await cdp.eval(`document.getElementById('insp-close').click()`);
  assert(!(await cdp.eval(`document.getElementById('inspector').classList.contains('open')`)), 'inspector should close');
  await cdp.eval(`document.querySelector('.legend-row[data-domain="policy_safety"]').click()`);
  const domState = await cdp.eval(`({
    activeDomain: window.__CALLGRAPH_STATE__.activeDomain,
    activeNodes: document.querySelectorAll('g.cg-node.cg-active').length,
  })`);
  console.log('Domain isolation (policy_safety):', domState);
  assert(domState.activeDomain === 'policy_safety', 'domain should be policy_safety');
  assert(domState.activeNodes === 31, `expected 31 policy_safety nodes (9+6+12+4), got ${domState.activeNodes}`);

  // 5. Reset focus, test edge filter -> interface seams
  await cdp.eval(`document.querySelector('.legend-row[data-domain="policy_safety"]').click()`);
  await cdp.eval(`document.getElementById('btn-fit').click()`);
  await cdp.eval(`(() => {
    const sel = document.getElementById('edge-filter');
    sel.value = 'interface';
    sel.dispatchEvent(new Event('change', { bubbles: true }));
  })()`);
  await new Promise((r) => setTimeout(r, 200));
  const visInterfaceEdges = await cdp.eval(`document.querySelectorAll('g.cg-edge:not(.cg-hidden)').length`);
  console.log('Visible interface-seam edges:', visInterfaceEdges);
  assert(visInterfaceEdges === 36, `expected 36 interface edges, got ${visInterfaceEdges}`);
  await cdp.eval(`new Promise(r => requestAnimationFrame(() => requestAnimationFrame(r)))`);
  await cdp.screenshot('/tmp/e2e_03_interface_seams.png');

  // 6. Test zoom buttons change transform scale
  const tBefore = await cdp.eval(`document.getElementById('stage').style.transform`);
  await cdp.eval(`document.getElementById('btn-zoom-in').click()`);
  const tAfter = await cdp.eval(`document.getElementById('stage').style.transform`);
  assert(tBefore !== tAfter, 'zoom-in button must update transform');

  // 7. Assert zero uncaught runtime exceptions
  const exceptions = cdp.events.filter((e) => e.method === 'Runtime.exceptionThrown');
  assert(exceptions.length === 0, `unexpected runtime exceptions: ${JSON.stringify(exceptions)}`);

  console.log('ALL E2E ASSERTIONS PASSED (260/260 nodes, 358/358 edges bound & interactive)');
  ws.close();
} finally {
  chrome.kill();
}
