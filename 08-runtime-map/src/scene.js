/* scene.js — geometry, lighting, and the physical track */

window.RT = window.RT || {};

(function () {
  const V3 = THREE.Vector3;

  function hash3(x, y, z) {
    const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453;
    return s - Math.floor(s);
  }

  function vnoise3(x, y, z) {
    const xi = Math.floor(x), yi = Math.floor(y), zi = Math.floor(z);
    const xf = x - xi, yf = y - yi, zf = z - zi;
    const u = xf * xf * (3 - 2 * xf), v = yf * yf * (3 - 2 * yf), w = zf * zf * (3 - 2 * zf);
    const c = (a, b, d) => hash3(xi + a, yi + b, zi + d);
    const x00 = c(0, 0, 0) * (1 - u) + c(1, 0, 0) * u;
    const x10 = c(0, 1, 0) * (1 - u) + c(1, 1, 0) * u;
    const x01 = c(0, 0, 1) * (1 - u) + c(1, 0, 1) * u;
    const x11 = c(0, 1, 1) * (1 - u) + c(1, 1, 1) * u;
    const y0 = x00 * (1 - v) + x10 * v;
    const y1 = x01 * (1 - v) + x11 * v;
    return y0 * (1 - w) + y1 * w;
  }

  /* a soft, slightly irregular rubber pod */
  function blobGeometry(r, seed, squash) {
    const g = new THREE.SphereGeometry(r, 34, 24);
    const pos = g.attributes.position;
    const v = new V3();
    for (let i = 0; i < pos.count; i++) {
      v.fromBufferAttribute(pos, i);
      const nx = v.x / r, ny = v.y / r, nz = v.z / r;
      const n = vnoise3(nx * 1.9 + seed, ny * 1.9 + seed * 0.7, nz * 1.9 + seed * 1.3);
      const n2 = vnoise3(nx * 4.1 + seed * 2.1, ny * 4.1, nz * 4.1);
      const k = 1 + (n - 0.5) * 0.11 + (n2 - 0.5) * 0.035;
      v.multiplyScalar(k);
      // squash vertically, and flatten the underside so it sits like a soft body
      v.y *= squash;
      if (v.y < -r * squash * 0.55) {
        v.y = -r * squash * 0.55 - (v.y + r * squash * 0.55) * 0.45;
      }
      pos.setXYZ(i, v.x, v.y, v.z);
    }
    g.computeVertexNormals();
    return g;
  }

  RT.buildScene = function (scene, tex, envMap) {
    scene.environment = envMap;

    /* ---------- backdrop ---------- */
    const bgCanvas = document.createElement('canvas');
    bgCanvas.width = 8; bgCanvas.height = 256;
    const bg = bgCanvas.getContext('2d');
    const grd = bg.createLinearGradient(0, 0, 0, 256);
    grd.addColorStop(0.0, '#f4f2ed');
    grd.addColorStop(0.55, '#e9e6e0');
    grd.addColorStop(1.0, '#ddd9d1');
    bg.fillStyle = grd; bg.fillRect(0, 0, 8, 256);
    const bgTex = new THREE.CanvasTexture(bgCanvas);
    bgTex.colorSpace = THREE.SRGBColorSpace;
    const backdrop = new THREE.Mesh(
      new THREE.PlaneGeometry(400, 260),
      new THREE.MeshBasicMaterial({ map: bgTex, fog: false })
    );
    backdrop.position.set(0, 20, -78);
    scene.add(backdrop);

    scene.fog = new THREE.Fog(0xe6e3dd, 46, 104);

    /* ---------- ground ---------- */
    const groundMat = new THREE.MeshStandardMaterial({
      color: 0xd3cec4, roughness: 0.98, metalness: 0.0, envMapIntensity: 0.5,
    });
    const ground = new THREE.Mesh(new THREE.PlaneGeometry(400, 400), groundMat);
    ground.rotation.x = -Math.PI / 2;
    ground.position.y = -7.7;
    ground.receiveShadow = true;
    scene.add(ground);

    /* ---------- lights ---------- */
    const hemi = new THREE.HemisphereLight(0xf4f1ea, 0x9c9486, 0.52);
    scene.add(hemi);

    const key = new THREE.DirectionalLight(0xfff2e2, 3.1);
    key.position.set(-13, 32, 15);
    key.castShadow = true;
    key.shadow.mapSize.set(4096, 4096);
    const sc = key.shadow.camera;
    sc.left = -21; sc.right = 21; sc.top = 17; sc.bottom = -17; sc.near = 1; sc.far = 85;
    key.shadow.bias = -0.00035;
    key.shadow.normalBias = 0.022;
    key.shadow.blurSamples = 16;
    scene.add(key);

    const fill = new THREE.DirectionalLight(0xd2e3f7, 0.85);
    fill.position.set(26, 9, -12);
    scene.add(fill);

    const rim = new THREE.DirectionalLight(0xffffff, 0.55);
    rim.position.set(2, 10, -30);
    scene.add(rim);

    /* ---------- node meshes ---------- */
    const nodeMeshes = [];
    const matCache = {};

    RT.nodes.forEach((n, idx) => {
      const g = RT.groups[n.group];
      let geo, mat, mesh;

      if (n.kind === 'torus') {
        geo = new THREE.TorusGeometry(n.r, n.r * 0.42, 20, 44);
        geo.rotateX(Math.PI / 2);
        geo.rotateZ(0.28);
      } else {
        const squash = n.kind === 'hub' ? 0.72 : 0.80 + ((idx * 7) % 5) * 0.028;
        geo = blobGeometry(n.r, idx * 3.77 + 1.3, squash);
      }

      const jitter = (idx % 7) / 7 - 0.5;
      const base = new THREE.Color(g.color);
      if (n.kind === 'dead') base.lerp(new THREE.Color('#9c9891'), 0.62);
      else base.offsetHSL(jitter * 0.012, jitter * 0.03, jitter * 0.035);

      mat = RT.silicone(tex, {
        color: base.getStyle(),
        roughness: n.kind === 'dead' ? 0.88 : 0.50,
        clearcoat: n.kind === 'dead' ? 0.1 : 0.46,
        clearcoatRoughness: n.kind === 'dead' ? 0.75 : 0.26,
        sheen: n.kind === 'dead' ? 0.2 : 0.40,
        sheenColor: new THREE.Color(g.light).getStyle(),
        bump: n.kind === 'dead' ? 0.6 : 0.55,
        env: n.kind === 'dead' ? 0.5 : 1.05,
      });

      mesh = new THREE.Mesh(geo, mat);
      mesh.position.set(n.pos[0], n.pos[1], n.pos[2]);
      mesh.castShadow = true;
      mesh.receiveShadow = true;
      mesh.userData.node = n;
      mesh.userData.baseY = n.pos[1];
      mesh.userData.phase = idx * 1.71;
      mesh.userData.rate = 0.55 + (idx % 5) * 0.07;
      scene.add(mesh);
      nodeMeshes.push(mesh);
      n.mesh = mesh;
    });

    /* ---------- edge tubes ---------- */
    const TUBE = {
      loop: 0.088, spine: 0.118, flow: 0.072, deny: 0.052,
      win: 0.105, return: 0.058, admin: 0.062,
    };

    const edgeMeshes = [];
    const flowUniforms = [];

    RT.edges.forEach((e, i) => {
      const A = RT.byId[e.a], B = RT.byId[e.b];
      if (!A || !B) { console.warn('missing edge', e.a, e.b); return; }
      const pa = new V3(...A.pos), pb = new V3(...B.pos);
      const mid = pa.clone().add(pb).multiplyScalar(0.5);
      const dir = pb.clone().sub(pa);
      const dist = dir.length();
      const up = new V3(0, 1, 0);
      const perp = new V3().crossVectors(dir, up);
      if (perp.lengthSq() < 1e-4) perp.set(1, 0, 0);
      perp.normalize();
      const outward = new V3(mid.x, 0, mid.z);
      if (perp.dot(outward) < 0) perp.negate();
      mid.addScaledVector(perp, dist * e.bend);
      mid.y += (e.kind === 'return' ? -1.4 : 0.0) * e.bend * 3;

      const curve = new THREE.CatmullRomCurve3([pa, mid, pb], false, 'catmullrom', 0.5);
      const radius = TUBE[e.kind] || TUBE.flow;
      const geo = new THREE.TubeGeometry(curve, Math.max(24, Math.round(dist * 9)), radius, 9, false);

      const grp = RT.groups[A.group] || RT.groups.cortex;
      let col = new THREE.Color(grp.color);
      let rough = 0.34, cc = 0.95;
      if (e.kind === 'deny') { col = new THREE.Color('#8a857d'); rough = 0.62; cc = 0.3; }
      if (e.kind === 'admin') { col = new THREE.Color('#4c4c52'); rough = 0.3; }
      if (e.kind === 'return') { col = new THREE.Color('#b9b2a6'); rough = 0.4; }
      if (e.kind === 'win') { col = new THREE.Color('#8A4A5E'); rough = 0.28; }

      const mat = new THREE.MeshPhysicalMaterial({
        color: col, roughness: rough, metalness: 0.0,
        clearcoat: cc, clearcoatRoughness: 0.24,
        envMapIntensity: 1.1,
      });

      const u = { uTime: { value: 0 }, uSpeed: { value: 0.10 + (i % 5) * 0.012 } };
      u.uFlow = { value: new THREE.Color(e.kind === 'deny' ? '#6f6a62' : '#ffffff') };
      u.uAmp = { value: e.kind === 'deny' ? 0.16 : (e.kind === 'return' ? 0.22 : 0.42) };
      flowUniforms.push(u);

      mat.onBeforeCompile = (sh) => {
        sh.uniforms.uTime = u.uTime;
        sh.uniforms.uSpeed = u.uSpeed;
        sh.uniforms.uFlow = u.uFlow;
        sh.uniforms.uAmp = u.uAmp;
        sh.vertexShader = sh.vertexShader
          .replace('#include <common>', '#include <common>\nvarying vec2 vTUv;')
          .replace('#include <begin_vertex>', '#include <begin_vertex>\nvTUv = uv;');
        sh.fragmentShader = sh.fragmentShader
          .replace('#include <common>', `#include <common>
            varying vec2 vTUv;
            uniform float uTime; uniform float uSpeed;
            uniform vec3 uFlow; uniform float uAmp;`)
          .replace('#include <dithering_fragment>', `#include <dithering_fragment>
            float f = fract(vTUv.x * 2.0 - uTime * uSpeed);
            float pulse = smoothstep(0.0, 0.10, f) * (1.0 - smoothstep(0.10, 0.34, f));
            gl_FragColor.rgb = mix(gl_FragColor.rgb, uFlow, pulse * uAmp);
          `);
      };

      const mesh = new THREE.Mesh(geo, mat);
      mesh.castShadow = false;
      mesh.receiveShadow = true;
      scene.add(mesh);
      edgeMeshes.push(mesh);
    });

    return { nodeMeshes, edgeMeshes, flowUniforms, key, ground };
  };
})();
