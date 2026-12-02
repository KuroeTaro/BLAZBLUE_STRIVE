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
  } else if (/\.(lua|js)$/.test(p)) {
    out.push(p);
  }
  return out;
}

const files = [];
for (const r of roots) { if (fs.existsSync(r)) walk(r, files); }

const rules = [
  ['scenes.game_scene.network', 'scenes.game_scene.network'],
  ['scenes/game_scene/network', 'scenes/game_scene/network'],
  ['update_game_scene_simulation', 'update_game_scene_simulation'],
  ['network_session', 'network_session'],
  ['network_', 'network_'],
  ['network', 'network'],
];

let changed = 0, total = 0;
for (const f of files) {
  let s = fs.readFileSync(f, 'utf8');
  const before = s;
  for (const [a, b] of rules) s = s.split(a).join(b);
  if (s !== before) { fs.writeFileSync(f, s); changed++; }
  total++;
}
console.log('scanned', total, 'changed', changed);
