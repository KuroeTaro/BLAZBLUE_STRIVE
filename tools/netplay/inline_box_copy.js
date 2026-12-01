#!/usr/bin/env node
// 把 _source 里 box 字段的赋值显式包上 common_game_scene_copy_box(...)
// 这样可读源本身就表达了"应用端复制", 不依赖编译器规则
'use strict';
const fs = require('fs');
let luaparse;
try { luaparse = require('./vendor/luaparse.js'); } catch (e) { luaparse = require('luaparse'); }
const BOX_KEYS = new Set(['hurtbox_table','pushbox','anchor_pos','hitbox_table']);
const DRY = process.argv.includes('--dry');
const files = process.argv.slice(2).filter(a => a !== '--dry');
function keyOf(v){
  if (v.type === 'MemberExpression' && v.identifier && BOX_KEYS.has(v.identifier.name)) return v.identifier.name;
  if (v.type === 'IndexExpression' && v.index && v.index.type === 'StringLiteral' && v.index.raw) {
    const k = JSON.parse(v.index.raw);
    if (BOX_KEYS.has(k)) return k;
  }
  return null;
}
for (const file of files) {
  const src = fs.readFileSync(file, 'utf8');
  const ast = luaparse.parse(src, { luaVersion: '5.1', locations: true, ranges: true });
  const edits = [];
  (function walk(n){
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(walk); return; }
    if (n.type === 'AssignmentStatement' && n.variables.length === 1) {
      const init = n.init && n.init[0];
      if (init && keyOf(n.variables[0]) && init.type !== 'TableConstructorExpression') {
        const text = src.slice(init.range[0], init.range[1]);
        if (text.indexOf('common_game_scene_copy_box') < 0) {
          edits.push({ start: init.range[0], end: init.range[1],
            text: 'common_game_scene_copy_box(' + text + ')' });
        }
      }
    }
    for (const k of Object.keys(n)) if (k !== 'type') walk(n[k]);
  })(ast.body);
  edits.sort((a,b) => b.start - a.start);
  let out = src;
  for (const e of edits) out = out.slice(0, e.start) + e.text + out.slice(e.end);
  luaparse.parse(out, { luaVersion: '5.1', ranges: true });
  if (!DRY) fs.writeFileSync(file, out);
  console.log(file + ': wrapped=' + edits.length + (DRY ? ' (dry)' : ''));
}
