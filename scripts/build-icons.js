const fs = require('fs');
const path = require('path');
const sharp = require('sharp');

const root = path.resolve(__dirname, '..');
const src = path.join(__dirname, 'icon.svg');
const out = path.join(root, 'icons');
const sizes = [48, 72, 96, 120, 128, 144, 152, 167, 180, 192, 256, 384, 512, 1024];

(async () => {
  fs.mkdirSync(out, { recursive: true });
  const svg = fs.readFileSync(src);
  for (const size of sizes) {
    await sharp(svg).resize(size, size).png().toFile(path.join(out, `icon-${size}.png`));
  }
  console.log(`Generated ${sizes.length} icons in ${out}`);
})().catch(err => {
  console.error(err);
  process.exit(1);
});
