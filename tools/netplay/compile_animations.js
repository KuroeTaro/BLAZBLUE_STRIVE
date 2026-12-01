#!/usr/bin/env node
// 动画闭包 -> op 数据(含 upvalue 盒)
'use strict';
const fs = require('fs');
let luaparse;
try { luaparse = require('./vendor/luaparse.js'); } catch (e) { luaparse = require('luaparse'); }
const WRITE = process.argv[2] === '--write';
const files = process.argv.slice(WRITE ? 3 : 2);

const BOX_KEYS = new Set(['hurtbox_table','pushbox','anchor_pos','hitbox_table']);
function boxKeyOf(v){
  if (v.type === 'MemberExpression' && v.identifier && BOX_KEYS.has(v.identifier.name)) {
    return v.identifier.name;
  }
  if (v.type === 'IndexExpression' && v.index && v.index.type === 'StringLiteral' && v.index.raw) {
    const k = JSON.parse(v.index.raw);
    if (BOX_KEYS.has(k)) return k;
  }
  return null;
}
function q(s){
  return '"' + String(s).replace(/\\/g,'\\\\').replace(/"/g,'\\"')
    .replace(/\n/g,'\\n').replace(/\r/g,'\\r') + '"';
}
function makeEdits(src, fn){
  const body = fn.body.body || fn.body;
  const caps = new Set(fn.parameters.map(p=>p.name));
  for (const s of body) if (s.type === 'LocalStatement') for (const v of s.variables) caps.add(v.name);
  (function w(n){
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(w); return; }
    if (n.type === 'ForNumericStatement' && n.variable) caps.add(n.variable.name);
    if (n.type === 'ForGenericStatement') for (const v of n.variables) caps.add(v.name);
    if (n.type === 'FunctionDeclaration' && n.isLocal && n.identifier) caps.add(n.identifier.name);
    for (const k of Object.keys(n)) if (k !== 'type') w(n[k]);
  })(fn.body);

  // 帧赋值节点
  const frames = [];
  (function w(n){
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(w); return; }
    if (n.type === 'AssignmentStatement') {
      const v = n.variables[0];
      const init = n.init && n.init[0];
      if (v && v.type === 'IndexExpression' && v.base && v.base.name === 'res'
        && init && init.type === 'FunctionDeclaration') {
        frames.push({stmt: n, fn: init});
      }
    }
    for (const k of Object.keys(n)) if (k !== 'type') w(n[k]);
  })(fn.body);

  const boxed = new Set();
  for (const f of frames) {
    (function w(n, shadow){
      if (!n || typeof n !== 'object') return;
      if (Array.isArray(n)) { n.forEach(x=>w(x, shadow)); return; }
      if (n.type === 'LocalStatement') for (const v of n.variables) shadow.add(v.name);
      if (n.type === 'AssignmentStatement') {
        for (const v of n.variables) if (v.type === 'Identifier' && caps.has(v.name) && !shadow.has(v.name)) boxed.add(v.name);
      }
      for (const k of Object.keys(n)) if (k !== 'type') w(n[k], shadow);
    })(f.fn.body, new Set());
  }

  function ex(e, sc){
    if (!e) throw new Error('nil expr');
    switch (e.type) {
      case 'NumericLiteral': return '{"n",' + e.raw + '}';
      case 'StringLiteral': return '{"s",' + e.raw + '}';
      case 'BooleanLiteral': return '{"b",' + (e.value ? 'true' : 'false') + '}';
      case 'NilLiteral': return '{"nil"}';
      case 'Identifier':
        if (sc.has(e.name)) return '{"lv",' + q(e.name) + '}';
        if (boxed.has(e.name)) return '{"bx",' + q(e.name) + '}';
        if (caps.has(e.name)) return '{"v",' + e.name + '}';
        return '{"g",' + q(e.name) + '}';
      case 'MemberExpression': return '{"mem",' + ex(e.base, sc) + ',' + q(e.identifier.name) + '}';
      case 'IndexExpression': return '{"idx",' + ex(e.base, sc) + ',' + ex(e.index, sc) + '}';
      case 'CallExpression':
        if (e.base && e.base.type === 'MemberExpression' && e.base.indexer === ':') {
          return '{"mcall",' + ex(e.base.base, sc) + ',' + q(e.base.identifier.name) + ',{' + e.arguments.map(a => ex(a, sc)).join(',') + '}}';
        }
        return '{"call",' + ex(e.base, sc) + ',{' + e.arguments.map(a => ex(a, sc)).join(',') + '}}';
      case 'UnaryExpression': return '{"un",' + q(e.operator) + ',' + ex(e.argument, sc) + '}';
      case 'BinaryExpression': return '{"bin",' + q(e.operator) + ',' + ex(e.left, sc) + ',' + ex(e.right, sc) + '}';
      case 'LogicalExpression': return '{"lg",' + q(e.operator) + ',' + ex(e.left, sc) + ',' + ex(e.right, sc) + '}';
      case 'FunctionDeclaration': return '{"fn",' + block(e.body, sc) + '}';
      case 'TableConstructorExpression':
        return '{"tbl",{' + e.fields.map(f => {
          if (f.type === 'TableValue') return '{"pos",' + ex(f.value, sc) + '}';
          if (f.type === 'TableKey') return '{"kv",' + ex(f.key, sc) + ',' + ex(f.value, sc) + '}';
          if (f.type === 'TableKeyString') return '{"kv",' + q(f.key.name) + ',' + ex(f.value, sc) + '}';
          throw new Error('table field ' + f.type);
        }).join(',') + '}}';
      default: throw new Error('expr ' + e.type + ' @line ' + (e.loc && e.loc.start.line));
    }
  }
  function block(stmts, parentScope){
    const sc = new Set(parentScope);
    const parts = [];
    for (const s of stmts) {
      parts.push(st(s, sc));
      if (s.type === 'LocalStatement') for (const v of s.variables) sc.add(v.name);
    }
    return '{' + parts.join(',') + '}';
  }
  function st(s, sc){
    switch (s.type) {
      case 'AssignmentStatement': {
        let value = s.init && s.init[0] ? ex(s.init[0], sc) : '{"nil"}';
        if (s.variables.length === 1) {
          const v = s.variables[0];
          if (boxKeyOf(v) !== null && value.indexOf('{"tbl"') !== 0) {
            value = '{"call",{"g","netplay_copy_box"},{' + value + '}}';
          }
          if (v.type === 'IndexExpression') return '{"set",' + ex(v.base, sc) + ',' + ex(v.index, sc) + ',' + value + '}';
          if (v.type === 'MemberExpression') return '{"set",' + ex(v.base, sc) + ',' + q(v.identifier.name) + ',' + value + '}';
          if (v.type === 'Identifier') {
            if (sc.has(v.name)) return '{"setlv",' + q(v.name) + ',' + value + '}';
            if (boxed.has(v.name)) return '{"setbx",' + q(v.name) + ',' + value + '}';
            return '{"setid",' + q(v.name) + ',' + value + '}';
          }
          throw new Error('assign ' + v.type);
        }
        const lhs = s.variables.map(v => {
          if (v.type === 'IndexExpression') return '{"idx",' + ex(v.base, sc) + ',' + ex(v.index, sc) + '}';
          if (v.type === 'MemberExpression') return '{"mem",' + ex(v.base, sc) + ',' + q(v.identifier.name) + '}';
          if (sc.has(v.name)) return '{"lv",' + q(v.name) + '}';
          if (boxed.has(v.name)) return '{"bx",' + q(v.name) + '}';
          return '{"id",' + q(v.name) + '}';
        });
        return '{"setm",{' + lhs.join(',') + '},{' + (s.init || []).map(x => ex(x, sc)).join(',') + '}}';
      }
      case 'CallStatement': return ex(s.expression, sc);
      case 'LocalStatement':
        return s.variables.map((v, i) => s.init && s.init[i]
          ? '{"local",' + q(v.name) + ',' + ex(s.init[i], sc) + '}'
          : '{"local",' + q(v.name) + '}').join(',');
      case 'IfStatement': {
        let tail = 'nil';
        for (let i = s.clauses.length - 1; i >= 0; i--) {
          const c = s.clauses[i];
          if (c.type === 'ElseClause') { tail = block(c.body, sc); continue; }
          tail = '{"if",' + ex(c.condition, sc) + ',' + block(c.body, sc) + ',' + tail + '}';
        }
        return tail;
      }
      case 'DoStatement': return block(s.body, sc);
      case 'ReturnStatement': return '{"ret"}';
      default: throw new Error('stmt ' + s.type + ' @line ' + (s.loc && s.loc.start.line));
    }
  }

  const edits = [];
  if (boxed.size > 0 && frames.length > 0) {
    const fields = Array.from(boxed).map(n => n + ' = ' + n).join(',');
    edits.push({start: frames[0].stmt.range[0], end: frames[0].stmt.range[0],
      text: 'local __np_boxes = {' + fields + '}\n    '});
  }
  for (const f of frames) {
    let ops = block(f.fn.body, new Set());
    if (boxed.size > 0) {
      const inner = ops.slice(1, -1);
      ops = (inner.length > 0)
        ? '{' + inner + ',__boxes=__np_boxes}'
        : '{__boxes=__np_boxes}';
    }
    edits.push({start: f.fn.range[0], end: f.fn.range[1], text: ops});
  }
  return { edits, frames: frames.length };
}
function convertFile(file){
  const src = fs.readFileSync(file, 'utf8');
  const ast = luaparse.parse(src, { luaVersion: '5.1', locations: true, ranges: true });
  const edits = [];
  let creators = 0, frames = 0;
  for (const st of ast.body) {
    if (st.type !== 'FunctionDeclaration') continue;
    const name = st.identifier && st.identifier.name;
    if (!name || !name.startsWith('load_game_scene_anim_')) continue;
    const r = makeEdits(src, st);
    creators++; frames += r.frames;
    edits.push(...r.edits);
  }
  const sorted = edits.sort((a, b) => b.start - a.start || b.end - a.end);
  let out = src;
  for (const e of sorted) out = out.slice(0, e.start) + e.text + out.slice(e.end);
  try {
    luaparse.parse(out, { luaVersion: '5.1', locations: true, ranges: true });
  } catch (err) {
    const m = /\[(\d+):(\d+)\]/.exec(err.message);
    if (m) {
      const ln = parseInt(m[1],10), col = parseInt(m[2],10);
      const line = out.split('\n')[ln-1] || '';
      console.error('ERR line '+ln+' col '+col+' near: '+line.slice(Math.max(0,col-200),col+200));
    }
    throw err;
  }
  if (WRITE) fs.writeFileSync(file, out);
  console.log(file + ': creators=' + creators + ' frames=' + frames + ' size ' + src.length + ' -> ' + out.length + (WRITE ? ' (written)' : ''));
}
if (!files.length) { console.error('usage: node compile_animations.js [--write] <file.lua>'); process.exit(1); }
for (const f of files) convertFile(f);