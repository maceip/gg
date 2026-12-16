const fs = require('fs');
const path = require('path');

const root = __dirname;
const three = fs.readFileSync(path.join(root, 'node_modules/three/build/three.min.js'), 'utf8')
  .replace(/^console\.warn\([^\n]*?\),/, '0, /* build notice stripped */');

const files = ['data.js', 'surface.js', 'scene.js', 'post.js', 'main.js'];
const app = files.map(f => {
  const src = fs.readFileSync(path.join(root, 'src', f), 'utf8');
  return `\n/* ===== ${f} ===== */\n` + src;
}).join('\n');

let html = fs.readFileSync(path.join(root, 'template.html'), 'utf8');
html = html.replace('/*__THREE__*/', () => three);
html = html.replace('/*__APP__*/', () => app);

fs.writeFileSync(path.join(root, 'index.html'), html);
console.log('built index.html', (html.length / 1024).toFixed(0) + ' KB');
