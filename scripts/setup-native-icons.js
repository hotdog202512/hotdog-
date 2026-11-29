const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..');
const icons = path.join(root, 'icons');

const androidMap = {
  'mipmap-mdpi': { launcher: 48, round: 48, foreground: 96 },
  'mipmap-hdpi': { launcher: 72, round: 72, foreground: 144 },
  'mipmap-xhdpi': { launcher: 96, round: 96, foreground: 192 },
  'mipmap-xxhdpi': { launcher: 144, round: 144, foreground: 256 },
  'mipmap-xxxhdpi': { launcher: 192, round: 192, foreground: 384 }
};

for (const [dir, sizes] of Object.entries(androidMap)) {
  const target = path.join(root, 'android', 'app', 'src', 'main', 'res', dir);
  if (!fs.existsSync(target)) continue;
  for (const [name, size] of Object.entries(sizes)) {
    const src = path.join(icons, `icon-${size}.png`);
    if (fs.existsSync(src)) fs.copyFileSync(src, path.join(target, `ic_launcher_${name}.png`));
  }
}

const valuesDir = path.join(root, 'android', 'app', 'src', 'main', 'res', 'values');
if (fs.existsSync(valuesDir)) {
  fs.writeFileSync(path.join(valuesDir, 'colors.xml'),
    '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n' +
    '  <color name="colorPrimary">#6B8E7B</color>\n' +
    '  <color name="colorPrimaryDark">#3D6B5C</color>\n' +
    '  <color name="colorAccent">#8BAF7C</color>\n' +
    '</resources>\n');
}

const iosIcon = path.join(root, 'ios', 'App', 'App', 'Assets.xcassets', 'AppIcon.appiconset', 'AppIcon-512@2x.png');
const src1024 = path.join(icons, 'icon-1024.png');
if (fs.existsSync(path.dirname(iosIcon)) && fs.existsSync(src1024)) {
  fs.copyFileSync(src1024, iosIcon);
}

console.log('Native icons and brand colors configured.');
