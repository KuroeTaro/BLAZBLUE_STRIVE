'use strict';
const fs = require('fs');
const path = require('path');
const roots = ['main.lua', 'scenes', 'update_general_use_functions', 'tools/network'];
const skipDirs = new Set(['node_modules', '.git', '_scratch', 'vendor']);
function walk(p, out) {
  const st = fs.statSync(p);
  if (st.isDirectory()) {
    if (skipDirs.has(path.basename(p))) return out;
    for (const f of fs.readdirSync(p)) walk(path.join(p, f), out);
  } else if (/\.(lua|js)$/.test(p)) out.push(p);
  return out;
}
const files = [];
for (const r of roots) if (fs.existsSync(r)) walk(r, files);
const PH = '\u0001ENV\u0001';
let changed = 0;
for (const f of files) {
  let s = fs.readFileSync(f, 'utf8');
  const before = s;
  // 保护 os.getenv 里的 NETWORK_ 环境变量名
  s = s.split('"NETPLAY_').join('"' + PH);
  s = s.split("'NETPLAY_").join("'" + PH);
  s = s.split('NETWORK').join('NETWORK');
  s = s.split(PH).join('NETPLAY_');
  if (s !== before) { fs.writeFileSync(f, s); changed++; }
}
console.log('scanned', files.length, 'changed', changed);
