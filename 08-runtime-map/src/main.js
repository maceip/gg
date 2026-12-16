/* main.js — camera, labels, HUD, animation loop */

(function () {
  const canvas = document.getElementById('c');
  const labelLayer = document.getElementById('labels');
  const svg = document.getElementById('leaders');

  const renderer = new THREE.WebGLRenderer({
    canvas, antialias: true, alpha: false, powerPreference: 'high-performance',
  });
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
  renderer.setSize(window.innerWidth, window.innerHeight);
  renderer.shadowMap.enabled = true;
  renderer.shadowMap.type = THREE.PCFSoftShadowMap;
  renderer.toneMapping = THREE.NoToneMapping;
  renderer.outputColorSpace = THREE.LinearSRGBColorSpace;

  const scene = new THREE.Scene();

  const TARGET = new THREE.Vector3(3.3, 0.7, -0.7);
  const DIST0 = 26, AZ = 15 * Math.PI / 180, EL = 29 * Math.PI / 180;

  const camera = new THREE.PerspectiveCamera(
    34, window.innerWidth / window.innerHeight, 0.5, 220
  );
  const dir = new THREE.Vector3(
    Math.cos(EL) * Math.sin(AZ),
    Math.sin(EL),
    Math.cos(EL) * Math.cos(AZ)
  );
  const basePos = TARGET.clone().addScaledVector(dir, DIST0);
  camera.position.copy(basePos);
  camera.lookAt(TARGET);

  /* ---------- build ---------- */
  const tex = RT.buildTextures();
  const envMap = RT.buildEnvironment(renderer);
  const built = RT.buildScene(scene, tex, envMap);
  const post = RT.Post(renderer, scene, camera);

  /* ---------- auto-fit framing ---------- */
  const FIT_PAD = 1.16;
  const _v = new THREE.Vector3();

  function fitCamera() {
    camera.position.copy(basePos);
    camera.lookAt(TARGET);
    camera.updateMatrixWorld(true);

    for (let iter = 0; iter < 6; iter++) {
      const inv = camera.matrixWorldInverse;
      let mx = 0, my = 0;
      RT.nodes.forEach(n => {
        _v.set(n.pos[0], n.pos[1], n.pos[2]).applyMatrix4(inv);
        const d = -_v.z;
        if (d > 0.5) {
          mx = Math.max(mx, Math.abs(_v.x) / d);
          my = Math.max(my, Math.abs(_v.y) / d);
        }
      });
      const tanV = Math.tan((camera.fov * Math.PI / 180) / 2);
      const tanH = tanV * camera.aspect;
      const need = Math.max((mx * FIT_PAD) / tanH, (my * FIT_PAD) / tanV);
      if (Math.abs(need - 1) < 0.015) break;
      basePos.sub(TARGET).multiplyScalar(need).add(TARGET);
      camera.position.copy(basePos);
      camera.lookAt(TARGET);
      camera.updateMatrixWorld(true);
    }
  }
  fitCamera();

  /* ---------- labels ---------- */
  const labelled = RT.nodes.filter(n => n.label);
  const els = [];

  labelled.forEach(n => {
    const d = document.createElement('div');
    d.className = 'lbl g-' + n.group + (n.kind === 'dead' ? ' dead' : '');
    const t = document.createElement('span');
    t.className = 't';
    t.textContent = n.label;
    d.appendChild(t);
    if (n.sub && n.r >= 0.44) {
      const s = document.createElement('span');
      s.className = 's';
      s.textContent = n.sub;
      d.appendChild(s);
    }
    labelLayer.appendChild(d);

    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line');
    line.setAttribute('class', 'lead g-' + n.group);
    svg.appendChild(line);

    const dot = document.createElementNS('http://www.w3.org/2000/svg', 'circle');
    dot.setAttribute('r', '1.5');
    dot.setAttribute('class', 'dot g-' + n.group);
    svg.appendChild(dot);

    els.push({ n, d, line, dot, w: 0, h: 0, ax: 0, ay: 0, align: 'left' });
  });

  const tmp = new THREE.Vector3();
  const anchor = new THREE.Vector3();

  function project(v) {
    tmp.copy(v).project(camera);
    return {
      x: (tmp.x * 0.5 + 0.5) * window.innerWidth,
      y: (-tmp.y * 0.5 + 0.5) * window.innerHeight,
      z: tmp.z,
    };
  }

  function anchorFor(n) {
    const out = n.out || [0, 1, 0];
    const len = Math.hypot(out[0], out[1], out[2]) || 1;
    const k = n.r * 1.8 + 0.42;
    return new THREE.Vector3(
      n.pos[0] + (out[0] / len) * k,
      n.pos[1] + (out[1] / len) * k,
      n.pos[2] + (out[2] / len) * k
    );
  }

  function hudBoxes(W, H) {
    return [
      { x: 18, y: 18, w: 420, h: 268 },
      { x: 18, y: H - 190, w: 460, h: 176 },
      { x: W - 340, y: H - 96, w: 324, h: 82 },
    ];
  }

  function layoutLabels() {
    const W = window.innerWidth, H = window.innerHeight;
    const cx = W * 0.52, cy = H * 0.47;
    const boxes = hudBoxes(W, H).slice();

    const items = els.map(e => {
      const n = e.n;
      anchor.set(n.pos[0], n.pos[1], n.pos[2]);
      const p = project(anchor);
      const q = project(anchorFor(n));
      e.align = q.x < cx ? 'right' : 'left';
      e.w = e.d.offsetWidth || 90;
      e.h = e.d.offsetHeight || 14;
      return { e, p, q };
    });

    items.sort((a, b) => {
      const da = (a.q.x - cx) ** 2 + (a.q.y - cy) ** 2;
      const db = (b.q.x - cx) ** 2 + (b.q.y - cy) ** 2;
      return db - da;
    });

    for (const { e, q } of items) {
      let dx = q.x - cx, dy = q.y - cy;
      const len = Math.hypot(dx, dy) || 1;
      dx /= len; dy /= len;

      let x = q.x, y = q.y, step = 0;
      const left = () => (e.align === 'right' ? x - e.w : x);

      for (let guard = 0; guard < 48; guard++) {
        const bx = left(), by = y - e.h * 0.5;
        let hit = null;
        for (const b of boxes) {
          if (bx < b.x + b.w + 4 && bx + e.w + 4 > b.x && by < b.y + b.h + 2 && by + e.h + 2 > b.y) {
            hit = b; break;
          }
        }
        if (!hit) break;
        if (guard > 20) { y = hit.y + hit.h + 3; }
        else { step += 10; x = q.x + dx * step; y = q.y + dy * step; }
      }

      x = Math.min(Math.max(x, e.w + 18), W - 18);
      boxes.push({ x: left(), y: y - e.h * 0.5, w: e.w, h: e.h });
      e.ax = x; e.ay = y;
    }
  }

  function updateLabels() {
    const W = window.innerWidth;
    for (const e of els) {
      const n = e.n;
      anchor.set(n.pos[0], n.pos[1], n.pos[2]);
      const p = project(anchor);
      const vis = p.z < 1 && p.x > -60 && p.x < W + 60;

      const x = e.ax, y = e.ay;
      const shift = e.align === 'right' ? ' translateX(-100%)' : '';
      e.d.style.transform = `translate3d(${x.toFixed(1)}px, ${(y - e.h / 2).toFixed(1)}px, 0)${shift}`;

      const lx = e.align === 'right' ? x - e.w - 3 : x + 3;
      e.line.setAttribute('x1', p.x.toFixed(1));
      e.line.setAttribute('y1', p.y.toFixed(1));
      e.line.setAttribute('x2', lx.toFixed(1));
      e.line.setAttribute('y2', y.toFixed(1));
      e.dot.setAttribute('cx', p.x.toFixed(1));
      e.dot.setAttribute('cy', p.y.toFixed(1));

      e.d.style.opacity = vis ? '1' : '0';
      e.line.style.opacity = vis ? '1' : '0';
      e.dot.style.opacity = vis ? '1' : '0';
    }
  }

  /* ---------- HUD ---------- */
  const counts = {};
  RT.nodes.forEach(n => { counts[n.group] = (counts[n.group] || 0) + 1; });
  document.getElementById('legend').innerHTML = ['cascade', 'cortex', 'battle', 'tools', 'admin']
    .map(g => `<div class="lg"><i style="background:${RT.groups[g].color}"></i>
      <b>${RT.groups[g].name}</b><span>${counts[g] || 0}</span>
      <em>${RT.groups[g].desc}</em></div>`).join('');

  /* ---------- loop ---------- */
  const clock = new THREE.Clock();
  let frames = 0;
  const FOCUS = basePos.distanceTo(TARGET);

  function tick() {
    const t = clock.getElapsedTime();

    built.nodeMeshes.forEach((m) => {
      const ph = m.userData.phase;
      const r = m.userData.rate;
      const b = 1 + Math.sin(t * r + ph) * 0.014;
      m.scale.set(b, (1 / b) * (1 + Math.sin(t * r * 0.7 + ph) * 0.008), b);
    });

    built.flowUniforms.forEach(u => { u.uTime.value = t; });

    camera.position.set(
      basePos.x + Math.sin(t * 0.075) * 0.46,
      basePos.y + Math.sin(t * 0.052 + 1.1) * 0.22,
      basePos.z + Math.cos(t * 0.061) * 0.28
    );
    camera.lookAt(TARGET);

    post.render(t, FOCUS);

    if (frames === 2) { layoutLabels(); document.body.classList.add('ready'); }
    if (frames >= 2) updateLabels();
    frames++;

    requestAnimationFrame(tick);
  }

  window.addEventListener('resize', () => {
    camera.aspect = window.innerWidth / window.innerHeight;
    camera.updateProjectionMatrix();
    renderer.setSize(window.innerWidth, window.innerHeight);
    post.setSize();
    fitCamera();
    layoutLabels();
  });

  tick();
})();
