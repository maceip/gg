/* post.js — hand-rolled pipeline: HDR scene -> separable DOF -> grade -> sRGB */

window.RT = window.RT || {};

(function () {
  const VERT = `
    varying vec2 vUv;
    void main() { vUv = uv; gl_Position = vec4(position.xy, 0.0, 1.0); }
  `;

  const BLUR = `
    varying vec2 vUv;
    uniform sampler2D tDiffuse;
    uniform vec2 uDir;
    void main() {
      vec4 sum = vec4(0.0);
      float w[5];
      w[0] = 0.227027; w[1] = 0.1945946; w[2] = 0.1216216; w[3] = 0.054054; w[4] = 0.016216;
      sum += texture2D(tDiffuse, vUv) * w[0];
      for (int i = 1; i < 5; i++) {
        vec2 o = uDir * float(i) * 1.35;
        sum += texture2D(tDiffuse, vUv + o) * w[i];
        sum += texture2D(tDiffuse, vUv - o) * w[i];
      }
      gl_FragColor = sum;
    }
  `;

  const FINAL = `
    varying vec2 vUv;
    uniform sampler2D tColor;
    uniform sampler2D tBlur;
    uniform sampler2D tDepth;
    uniform float uNear, uFar, uFocus, uRange, uExposure, uTime, uDof;
    uniform vec2 uRes;

    float linearZ(float d) {
      float z = d * 2.0 - 1.0;
      return (2.0 * uNear * uFar) / (uFar + uNear - z * (uFar - uNear));
    }
    vec3 aces(vec3 x) {
      return clamp((x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14), 0.0, 1.0);
    }
    float hash(vec2 p) {
      return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
    }
    vec3 toSRGB(vec3 c) {
      return mix(c * 12.92, 1.055 * pow(max(c, vec3(0.0)), vec3(1.0 / 2.4)) - 0.055, step(0.0031308, c));
    }

    void main() {
      vec2 uv = vUv;
      vec2 d = uv - 0.5;
      float r2 = dot(d, d);

      // very light lateral chromatic aberration toward the corners
      float ca = 0.0016 * r2;
      vec3 col;
      col.r = texture2D(tColor, uv + d * ca).r;
      col.g = texture2D(tColor, uv).g;
      col.b = texture2D(tColor, uv - d * ca).b;

      vec3 blur = texture2D(tBlur, uv).rgb;
      float z = linearZ(texture2D(tDepth, uv).x);
      float coc = clamp(abs(z - uFocus) / uRange, 0.0, 1.0);
      coc = pow(coc, 1.35) * uDof;

      col = mix(col, blur, coc);

      col *= uExposure;
      col = aces(col);
      col = toSRGB(col);

      // vignette
      col *= 1.0 - 0.30 * pow(r2 * 2.1, 1.25);

      // grain
      float g = hash(uv * uRes + fract(uTime) * 91.7);
      col += (g - 0.5) * 0.016;

      gl_FragColor = vec4(col, 1.0);
    }
  `;

  function quad(mat) {
    const s = new THREE.Scene();
    const cam = new THREE.OrthographicCamera(-1, 1, 1, -1, 0, 1);
    const m = new THREE.Mesh(new THREE.PlaneGeometry(2, 2), mat);
    m.frustumCulled = false;
    s.add(m);
    return { scene: s, cam, mat };
  }

  RT.Post = function (renderer, scene, camera) {
    const size = new THREE.Vector2();
    renderer.getSize(size);
    const pr = renderer.getPixelRatio();

    const rtOpts = {
      type: THREE.HalfFloatType,
      minFilter: THREE.LinearFilter,
      magFilter: THREE.LinearFilter,
      depthBuffer: true,
    };

    let rtScene = new THREE.WebGLRenderTarget(size.x * pr, size.y * pr, Object.assign({
      depthTexture: new THREE.DepthTexture(size.x * pr, size.y * pr, THREE.UnsignedIntType),
    }, rtOpts));

    const hw = Math.max(2, Math.floor(size.x * pr * 0.5));
    const hh = Math.max(2, Math.floor(size.y * pr * 0.5));
    const rtH = new THREE.WebGLRenderTarget(hw, hh, rtOpts);
    const rtV = new THREE.WebGLRenderTarget(hw, hh, rtOpts);

    const blurMat = new THREE.ShaderMaterial({
      vertexShader: VERT, fragmentShader: BLUR,
      uniforms: { tDiffuse: { value: null }, uDir: { value: new THREE.Vector2() } },
      depthTest: false, depthWrite: false,
    });
    const blurPass = quad(blurMat);

    const finalMat = new THREE.ShaderMaterial({
      vertexShader: VERT, fragmentShader: FINAL,
      uniforms: {
        tColor: { value: rtScene.texture },
        tBlur: { value: rtV.texture },
        tDepth: { value: rtScene.depthTexture },
        uNear: { value: camera.near },
        uFar: { value: camera.far },
        uFocus: { value: 23.4 },
        uRange: { value: 26 },
        uExposure: { value: 1.04 },
        uTime: { value: 0 },
        uDof: { value: 0.30 },
        uRes: { value: new THREE.Vector2(size.x * pr, size.y * pr) },
      },
      depthTest: false, depthWrite: false,
    });
    const finalPass = quad(finalMat);

    function setSize(w, h) {
      renderer.getSize(size);
      const p = renderer.getPixelRatio();
      rtScene.setSize(size.x * p, size.y * p);
      const w2 = Math.max(2, Math.floor(size.x * p * 0.5));
      const h2 = Math.max(2, Math.floor(size.y * p * 0.5));
      rtH.setSize(w2, h2); rtV.setSize(w2, h2);
      finalMat.uniforms.uRes.value.set(size.x * p, size.y * p);
    }

    function render(t, focus) {
      finalMat.uniforms.uTime.value = t;
      if (focus != null) finalMat.uniforms.uFocus.value = focus;
      finalMat.uniforms.uNear.value = camera.near;
      finalMat.uniforms.uFar.value = camera.far;

      renderer.setRenderTarget(rtScene);
      renderer.clear();
      renderer.render(scene, camera);

      blurMat.uniforms.tDiffuse.value = rtScene.texture;
      blurMat.uniforms.uDir.value.set(1.0 / rtH.width, 0);
      renderer.setRenderTarget(rtH);
      renderer.clear();
      renderer.render(blurPass.scene, blurPass.cam);

      blurMat.uniforms.tDiffuse.value = rtH.texture;
      blurMat.uniforms.uDir.value.set(0, 1.0 / rtV.height);
      renderer.setRenderTarget(rtV);
      renderer.clear();
      renderer.render(blurPass.scene, blurPass.cam);

      renderer.setRenderTarget(null);
      renderer.render(finalPass.scene, finalPass.cam);
    }

    return { render, setSize, uniforms: finalMat.uniforms };
  };
})();
