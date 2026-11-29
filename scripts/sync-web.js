const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..');
const www = path.join(root, 'www');
const files = ['index.html', 'product-design.html', 'manifest.webmanifest', 'sw.js'];

fs.mkdirSync(www, { recursive: true });
for (const file of files) {
  const src = path.join(root, file);
  if (!fs.existsSync(src)) {
    console.warn(`skip missing: ${file}`);
    continue;
  }
  fs.copyFileSync(src, path.join(www, file));
}
if (fs.existsSync(path.join(root, 'icons'))) {
  fs.cpSync(path.join(root, 'icons'), path.join(www, 'icons'), { recursive: true, force: true });
}
console.log(`Synced web assets to ${www}`);
