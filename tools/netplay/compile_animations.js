#!/usr/bin/env node
// 动画闭包 -> 纯数据 op 的编译器(一次性/后续新增动画用)
//
// 用法:
//   node tools/netplay/compile_animations.js <file.lua> [...]          # 只统计
//   node tools/netplay/compile_animations.js --write <file.lua> [...]  # 原地改写
//
// 约定:
//   - 只处理顶层 function load_game_scene_anim_* 里 "res[..] = function() ... end"
//   - 帧体支持: 赋值 / 调用 / local / if / do (其余会报错并跳过该文件)
//   - 参数与 creator 内的 local: 生成时按值捕获 {"v", name}
//   - 帧体内 local: {"lv", name}
//   - 其他标识符: 运行时全局 {"g", name}
//   - 内联函数参数: {"fn", ops}
// 生成的 op 由 scenes/game_scene/netplay/anim.lua 解释执行。
'use strict';
const fs = require('fs');
let luaparse;
try {
  luaparse = require('./vendor/luaparse.js');
} catch (e) {
  luaparse = require('luaparse');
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
  function ex(e, sc){
    if (!e) throw new Error('nil expr');
    switch (e.type) {
      case 'NumericLiteral': return '{"n",' + e.raw + '}';
      case 'StringLiteral': return '{"s",' + e.raw + '}';
      case 'BooleanLiteral': return '{"b",' + (e.value ? 'true' : 'false') + '}';
      case 'NilLiteral': return '{"nil"}';
      case 'Identifier':
        if (sc.has(e.name)) return '{"lv",' + q(e.name) + '}';
        if (caps.has(e.name)) return '{"v",' + e.name + '}';
        return '{"g",' + q(e.name) + '}';
      case 'MemberExpression': return '{"mem",' + ex(e.base, sc) + ',' + q(e.identifier.name) + '}';
      case 'IndexExpression': return '{"idx",' + ex(e.base, sc) + ',' + ex(e.index, sc) + '}';
      case 'CallExpression': return '{"call",' + ex(e.base, sc) + ',{' + e.arguments.map(a => ex(a, sc)).join(',') + '}}';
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
        const value = s.init && s.init[0] ? ex(s.init[0], sc) : '{"nil"}';
        if (s.variables.length === 1) {
          const v = s.variables[0];
          if (v.type === 'IndexExpression') return '{"set",' + ex(v.base, sc) + ',' + ex(v.index, sc) + ',' + value + '}';
          if (v.type === 'MemberExpression') return '{"set",' + ex(v.base, sc) + ',' + q(v.identifier.name) + ',' + value + '}';
          if (v.type === 'Identifier') return sc.has(v.name)
            ? '{"setlv",' + q(v.name) + ',' + value + '}'
            : '{"setid",' + q(v.name) + ',' + value + '}';
          throw new Error('assign ' + v.type);
        }
        const lhs = s.variables.map(v => {
          if (v.type === 'IndexExpression') return '{"idx",' + ex(v.base, sc) + ',' + ex(v.index, sc) + '}';
          if (v.type === 'MemberExpression') return '{"mem",' + ex(v.base, sc) + ',' + q(v.identifier.name) + '}';
          return '{"lv",' + q(v.name) + '}';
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
      default: throw new Error('stmt ' + s.type + ' @line ' + (s.loc && s.loc.start.line));
    }
  }
  const edits = [];
  let frames = 0;
  (function w(n){
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(w); return; }
    if (n.type === 'AssignmentStatement') {
      const v = n.variables[0];
      const init = n.init && n.init[0];
      if (v && v.type === 'IndexExpression' && v.base && v.base.name === 'res'
        && init && init.type === 'FunctionDeclaration') {
        frames++;
        edits.push({ start: init.range[0], end: init.range[1], text: block(init.body, new Set()) });
      }
    }
    for (const k of Object.keys(n)) if (k !== 'type') w(n[k]);
  })(fn.body);
  return { edits, frames };
}
function convertFile(file, write){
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
  const sorted = edits.sort((a, b) => b.start - a.start);
  let out = src;
  for (const e of sorted) out = out.slice(0, e.start) + e.text + out.slice(e.end);
  luaparse.parse(out, { luaVersion: '5.1', locations: true, ranges: true });
  if (write) fs.writeFileSync(file, out);
  console.log(file + ': creators=' + creators + ' frames=' + frames + ' size ' + src.length + ' -> ' + out.length + (write ? ' (written)' : ''));
}
const args = process.argv.slice(2);
const write = args[0] === '--write';
const files = write ? args.slice(1) : args;
if (!files.length) {
  console.error('usage: node compile_animations.js [--write] <file.lua> [...]');
  process.exit(1);
}
for (const f of files) convertFile(f, write);
