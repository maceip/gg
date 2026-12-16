/* surface.js — procedural micro-surface + studio environment.
   The realism budget is spent here: soft-touch silicone is 90% micro-normal
   map, 10% material parameters. */

window.RT = window.RT || {};

(function () {
  function mulberry32(a) {
    return function () {
      a |= 0; a = (a + 0x6D2B79F5) | 0;
      let t = Math.imul(a ^ (a >>> 15), 1 | a);
      t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  }

  function tileNoise(size, freq, seed) {
    const rnd = mulberry32(seed);
    const g = new Float32Array(freq * freq);
    for (let i = 0; i < g.length; i++) g[i] = rnd();
    const out = new Float32Array(size * size);
    for (let y = 0; y < size; y++) {
      for (let x = 0; x < size; x++) {
        const fx = (x / size) * freq, fy = (y / size) * freq;
        const x0 = Math.floor(fx), y0 = Math.floor(fy);
        const tx = fx - x0, ty = fy - y0;
        const sx = tx * tx * (3 - 2 * tx), sy = ty * ty * (3 - 2 * ty);
        const xa = ((x0 % freq) + freq) % freq, xb = ((x0 + 1) % freq + freq) % freq;
        const ya = ((y0 % freq) + freq) % freq, yb = ((y0 + 1) % freq + freq) % freq;
        const v00 = g[ya * freq + xa], v10 = g[ya * freq + xb];
        const v01 = g[yb * freq + xa], v11 = g[yb * freq + xb];
        out[y * size + x] =
          (v00 * (1 - sx) + v10 * sx) * (1 - sy) + (v01 * (1 - sx) + v11 * sx) * sy;
      }
    }
    return out;
  }

  function fbm(size, seed, octaves, baseFreq) {
    const out = new Float32Array(size * size);
    let amp = 1, freq = baseFreq, norm = 0;
    for (let o = 0; o < octaves; o++) {
      const layer = tileNoise(size, freq, seed + o * 977);
      for (let i = 0; i < out.length; i++) out[i] += layer[i] * amp;
      norm += amp;
      amp *= 0.5;
      freq *= 2;
    }
    for (let i = 0; i < out.length; i++) out[i] /= norm;
    return out;
  }

  function dataTexture(data, size, channels) {
    const t = new THREE.DataTexture(data, size, size,
      channels === 4 ? THREE.RGBAFormat : THREE.RedFormat,
      THREE.UnsignedByteType);
    t.wrapS = t.wrapT = THREE.RepeatWrapping;
    t.minFilter = THREE.LinearMipmapLinearFilter;
    t.magFilter = THREE.LinearFilter;
    t.generateMipmaps = true;
    t.anisotropy = 8;
    t.colorSpace = THREE.NoColorSpace;
    t.needsUpdate = true;
    return t;
  }

  /* --- orange-peel normal map: the single biggest realism lever --- */
  function makeNormalMap(size, seed, strength, freq, octaves) {
    const h = fbm(size, seed, octaves, freq);
    const data = new Uint8Array(size * size * 4);
    for (let y = 0; y < size; y++) {
      for (let x = 0; x < size; x++) {
        const xl = (x - 1 + size) % size, xr = (x + 1) % size;
        const yu = (y - 1 + size) % size, yd = (y + 1) % size;
        const dx = (h[y * size + xr] - h[y * size + xl]) * strength;
        const dy = (h[yd * size + x] - h[yu * size + x]) * strength;
        const len = Math.sqrt(dx * dx + dy * dy + 1);
        const i = (y * size + x) * 4;
        data[i] = ((-dx / len) * 0.5 + 0.5) * 255;
        data[i + 1] = ((dy / len) * 0.5 + 0.5) * 255;
        data[i + 2] = ((1 / len) * 0.5 + 0.5) * 255;
        data[i + 3] = 255;
      }
    }
    return dataTexture(data, size, 4);
  }

  function makeRoughMap(size, seed, lo, hi, freq) {
    const h = fbm(size, seed, 4, freq);
    const data = new Uint8Array(size * size * 4);
    for (let i = 0; i < size * size; i++) {
      const v = (lo + (hi - lo) * h[i]) * 255;
      data[i * 4] = v; data[i * 4 + 1] = v; data[i * 4 + 2] = v; data[i * 4 + 3] = 255;
    }
    return dataTexture(data, size, 4);
  }

  RT.buildTextures = function () {
    const peel = makeNormalMap(512, 11, 2.4, 26, 4);
    const peelCoarse = makeNormalMap(512, 29, 1.1, 9, 3);
    const rough = makeRoughMap(256, 47, 0.0, 1.0, 12);
    // one sphere UV covers the whole pod: repeat to reach micro-detail scale
    peel.repeat.set(5, 5);
    peelCoarse.repeat.set(2, 2);
    rough.repeat.set(3, 3);
    return { peel, peelCoarse, rough };
  };

  /* --- studio environment: dome + four softboxes, PMREM'd --- */
  RT.buildEnvironment = function (renderer) {
    const scene = new THREE.Scene();

    // grey studio surround — only the softboxes are bright, so the coat
    // reflection resolves into distinct highlights instead of a white wash
    const c = document.createElement('canvas');
    c.width = 8; c.height = 256;
    const g = c.getContext('2d');
    const grd = g.createLinearGradient(0, 0, 0, 256);
    grd.addColorStop(0.0, '#8e8880');
    grd.addColorStop(0.34, '#787168');
    grd.addColorStop(0.60, '#4c4740');
    grd.addColorStop(1.0, '#1c1a17');
    g.fillStyle = grd; g.fillRect(0, 0, 8, 256);
    const domeTex = new THREE.CanvasTexture(c);
    domeTex.colorSpace = THREE.SRGBColorSpace;
    const dome = new THREE.Mesh(
      new THREE.SphereGeometry(120, 32, 24),
      new THREE.MeshBasicMaterial({ map: domeTex, side: THREE.BackSide })
    );
    scene.add(dome);

    const box = (w, h, x, y, z, intensity, tint) => {
      const m = new THREE.Mesh(
        new THREE.PlaneGeometry(w, h),
        new THREE.MeshBasicMaterial({ side: THREE.DoubleSide })
      );
      m.material.color.setRGB(intensity, intensity, intensity).multiply(
        new THREE.Color(tint || '#ffffff')
      );
      m.position.set(x, y, z);
      m.lookAt(0, 0, 0);
      scene.add(m);
    };

    // several small, distant panels: discrete highlights are what read as
    // photographic rather than rendered
    box(13, 20, -34, 46, 40, 26.0, '#fff2e0');   // key, upper-left
    box(9, 26, 44, 26, 34, 9.0, '#eaf1ff');      // fill, right
    box(30, 7, -4, 34, -58, 16.0, '#ffffff');    // rim strip, behind
    box(18, 5, 10, 66, -6, 11.0, '#ffffff');     // top strip
    box(7, 22, 26, 44, -30, 8.0, '#ffffff');     // kicker, upper-back-right
    box(6, 14, -50, 10, -18, 5.0, '#ffe9d2');    // low-left bounce
    box(60, 16, 0, -46, 6, 1.6, '#e8e0d2');      // floor bounce

    const pmrem = new THREE.PMREMGenerator(renderer);
    pmrem.compileEquirectangularShader();
    const rt = pmrem.fromScene(scene, 0.04, 1, 300);
    pmrem.dispose();
    dome.geometry.dispose();
    return rt.texture;
  };

  /* --- soft-touch silicone --- */
  RT.silicone = function (tex, opts) {
    opts = opts || {};
    const m = new THREE.MeshPhysicalMaterial({
      color: new THREE.Color(opts.color || '#ffffff'),
      roughness: opts.roughness != null ? opts.roughness : 0.58,
      metalness: 0.0,
      clearcoat: opts.clearcoat != null ? opts.clearcoat : 0.3,
      clearcoatRoughness: opts.clearcoatRoughness != null ? opts.clearcoatRoughness : 0.34,
      sheen: opts.sheen != null ? opts.sheen : 0.45,
      sheenRoughness: 0.62,
      sheenColor: new THREE.Color(opts.sheenColor || '#ffffff'),
      normalMap: opts.normalMap || tex.peel,
      normalScale: new THREE.Vector2(opts.bump || 0.5, opts.bump || 0.5),
      roughnessMap: opts.roughnessMap === false ? null : tex.rough,
      envMapIntensity: opts.env != null ? opts.env : 0.9,
      flatShading: false,
    });
    if (m.roughnessMap) m.roughness = opts.roughness != null ? opts.roughness : 0.62;
    return m;
  };
})();
