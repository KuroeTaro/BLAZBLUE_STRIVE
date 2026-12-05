#!/usr/bin/env node
// 行为闭包 -> op 数据(带 upvalue 盒: 方法内被赋值的 creator local 变成共享 cell)
'use strict';
const fs = require('fs');
let luaparse;
try { luaparse = require('./vendor/luaparse.js'); } catch (e) { luaparse = require('luaparse'); }
const WRITE = process.argv[2] === '--write';
const files = process.argv.slice(WRITE ? 3 : 2);
const TARGET_METHODS = new Set(['update','update_sub_frame','enemy_interact_function','friendly_interact_function',
  'friction_update_function','gravity_update_function','projectile_clashed_function','projectile_counter_ver_function',
  'draw','draw_sync']);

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
function compileFunction(fn, selfName, outerCaps, boxed){
  const body = fn.body;
  const caps = new Set(outerCaps);
  caps.delete(selfName);
  function ex(e, sc){
    if(!e) throw new Error('nil expr');
    switch(e.type){
      case 'NumericLiteral': return '{"n",'+e.raw+'}';
      case 'StringLiteral': return '{"s",'+e.raw+'}';
      case 'BooleanLiteral': return '{"b",'+(e.value?'true':'false')+'}';
      case 'NilLiteral': return '{"nil"}';
      case 'Identifier':
        if(sc.has(e.name)) return '{"lv",'+q(e.name)+'}';
        if(e.name === selfName) return '{"self"}';
        if(boxed.has(e.name)) return '{"bx",'+q(e.name)+'}';
        if(caps.has(e.name)) return '{"v",'+e.name+'}';
        return '{"g",'+q(e.name)+'}';
      case 'MemberExpression': return '{"mem",'+ex(e.base,sc)+','+q(e.identifier.name)+'}';
      case 'IndexExpression': return '{"idx",'+ex(e.base,sc)+','+ex(e.index,sc)+'}';
      case 'CallExpression':
        if (e.base && e.base.type === 'MemberExpression' && e.base.indexer === ':') {
          return '{"mcall",'+ex(e.base.base,sc)+','+q(e.base.identifier.name)+',{'+e.arguments.map(a=>ex(a,sc)).join(',')+'}}';
        }
        return '{"call",'+ex(e.base,sc)+',{'+e.arguments.map(a=>ex(a,sc)).join(',')+'}}';
      case 'UnaryExpression': return '{"un",'+q(e.operator)+','+ex(e.argument,sc)+'}';
      case 'BinaryExpression': return '{"bin",'+q(e.operator)+','+ex(e.left,sc)+','+ex(e.right,sc)+'}';
      case 'LogicalExpression': return '{"lg",'+q(e.operator)+','+ex(e.left,sc)+','+ex(e.right,sc)+'}';
      case 'FunctionDeclaration': return '{"fn",'+block(e.body,sc)+'}';
      case 'TableConstructorExpression':
        return '{"tbl",{'+e.fields.map(f=>{
          if(f.type==='TableValue') return '{"pos",'+ex(f.value,sc)+'}';
          if(f.type==='TableKey') return '{"kv",'+ex(f.key,sc)+','+ex(f.value,sc)+'}';
          if(f.type==='TableKeyString') return '{"kv",'+q(f.key.name)+','+ex(f.value,sc)+'}';
          throw new Error('table field '+f.type);
        }).join(',')+'}}';
      default: throw new Error('expr '+e.type+' @line '+(e.loc&&e.loc.start.line));
    }
  }
  function block(stmts, parentScope){
    const sc = new Set(parentScope);
    const parts = [];
    for(const s of stmts){
      const __txt = st(s, sc);
      if (__txt === 'nil' || __txt === '{}') {
        console.error('SUSPECT stmt ' + s.type + ' @line ' + (s.loc && s.loc.start.line) + ' text=' + __txt);
      }
      parts.push(__txt);
      if(s.type==='LocalStatement') for(const v of s.variables) sc.add(v.name);
    }
    return '{'+parts.join(',')+'}';
  }
  function st(s, sc){
    switch(s.type){
      case 'AssignmentStatement': {
        const value = s.init && s.init[0] ? ex(s.init[0], sc) : '{"nil"}';
        if(s.variables.length === 1){
          const v = s.variables[0];
          if(v.type==='IndexExpression') return '{"set",'+ex(v.base,sc)+','+ex(v.index,sc)+','+value+'}';
          if(v.type==='MemberExpression') return '{"set",'+ex(v.base,sc)+','+q(v.identifier.name)+','+value+'}';
          if(v.type==='Identifier'){
            if(sc.has(v.name)) return '{"setlv",'+q(v.name)+','+value+'}';
            if(boxed.has(v.name)) return '{"setbx",'+q(v.name)+','+value+'}';
            return '{"setid",'+q(v.name)+','+value+'}';
          }
          throw new Error('assign '+v.type);
        }
        const lhs = s.variables.map(v=>{
          if(v.type==='IndexExpression') return '{"idx",'+ex(v.base,sc)+','+ex(v.index,sc)+'}';
          if(v.type==='MemberExpression') return '{"mem",'+ex(v.base,sc)+','+q(v.identifier.name)+'}';
          if(sc.has(v.name)) return '{"lv",'+q(v.name)+'}';
          if(boxed.has(v.name)) return '{"bx",'+q(v.name)+'}';
          return '{"id",'+q(v.name)+'}';
        });
        return '{"setm",{'+lhs.join(',')+'},{'+(s.init||[]).map(x=>ex(x,sc)).join(',')+'}}';
      }
      case 'CallStatement': return ex(s.expression, sc);
      case 'LocalStatement':
        return s.variables.map((v,i)=> s.init&&s.init[i]
          ? '{"local",'+q(v.name)+','+ex(s.init[i],sc)+'}'
          : '{"local",'+q(v.name)+'}').join(',');
      case 'IfStatement': {
        let tail='nil';
        for(let i=s.clauses.length-1;i>=0;i--){
          const c=s.clauses[i];
          if(c.type==='ElseClause'){ tail=block(c.body,sc); continue; }
          tail='{"if",'+ex(c.condition,sc)+','+block(c.body,sc)+','+tail+'}';
        }
        return tail;
      }
      case 'DoStatement': return block(s.body, sc);
      case 'ReturnStatement': return '{"ret"}';
      default: throw new Error('stmt '+s.type+' @line '+(s.loc&&s.loc.start.line));
    }
  }
  return block(body, new Set());
}
function collectAssignments(fnBody, caps, selfName){
  const boxed = new Set();
  (function w(n, shadow){
    if(!n||typeof n!=='object')return;
    if(Array.isArray(n)){ n.forEach(x=>w(x, shadow)); return; }
    if(n.type==='LocalStatement'){
      for(const v of n.variables) shadow.add(v.name);
    }
    if(n.type==='AssignmentStatement'){
      for(const v of n.variables){
        if(v.type==='Identifier' && caps.has(v.name) && !shadow.has(v.name) && v.name!==selfName){
          boxed.add(v.name);
        }
      }
    }
    for(const k of Object.keys(n)) if(k!=='type') w(n[k], shadow);
  })(fnBody, new Set());
  return boxed;
}
function convertFile(file){
  const src = fs.readFileSync(file,'utf8');
  const ast = luaparse.parse(src,{luaVersion:'5.1', locations:true, ranges:true});
  const edits=[]; let ok=0, skipped=0, boxedTotal=0;
  for(const fn of ast.body){
    if(fn.type!=='FunctionDeclaration') continue;
    const caps = new Set(fn.parameters.map(p=>p.name));
    const body = fn.body.body || fn.body;
    for(const s of body) if(s.type==='LocalStatement') for(const v of s.variables) caps.add(v.name);
    (function w(n){
      if(!n||typeof n!=='object')return;
      if(Array.isArray(n)){n.forEach(w);return;}
      if(n.type==='FunctionDeclaration' && n.isLocal && n.identifier) caps.add(n.identifier.name);
      if(n.type==='ForNumericStatement' && n.variable) caps.add(n.variable.name);
      if(n.type==='ForGenericStatement') for(const v of n.variables) caps.add(v.name);
      for(const k of Object.keys(n)) if(k!=='type') w(n[k]);
    })(fn.body);
    const boxed = collectAssignments(body, caps, null);
    const boxedHere = new Set();
    (function w(n){
      if(!n||typeof n!=='object')return;
      if(Array.isArray(n)){n.forEach(w);return;}
      if(n.type==='AssignmentStatement'){
        const v=n.variables[0], init=n.init&&n.init[0];
        if(v && v.type==='IndexExpression' && v.base && v.base.type==='Identifier'
           && v.index && v.index.type==='StringLiteral' && v.index.raw
           && init && init.type==='FunctionDeclaration'){
          const key = JSON.parse(v.index.raw);
          if(TARGET_METHODS.has(key)){
            try{
              const self = v.base.name;
              const methodBoxed = collectAssignments(init.body, caps, self);
              for(const b of methodBoxed) boxedHere.add(b);
              const ops = compileFunction(init, self, caps, methodBoxed);
              let args = ops + ',' + self;
              if(methodBoxed.size > 0){
                const fields = Array.from(methodBoxed).map(nm=> nm + '=' + nm).join(',');
                args += ',simulation_game_scene_boxes_of(' + self + ',{' + fields + '})';
              }
              edits.push({start:init.range[0],end:init.range[1],
                text:'simulation_game_scene_behavior_fn('+args+')'});
              ok++;
              return;
            }catch(err){
              skipped++;
              console.error('  skip '+file+' line '+(v.loc&&v.loc.start.line)+' '+key+': '+err.message);
            }
          }
        }
      }
      for(const k of Object.keys(n)) if(k!=='type') w(n[k]);
    })(fn.body);
    boxedTotal += boxedHere.size;
  }
  edits.sort((a,b)=>b.start-a.start);
  let out=src;
  for(const e of edits) out=out.slice(0,e.start)+e.text+out.slice(e.end);
  try {
    luaparse.parse(out,{luaVersion:'5.1', locations:true, ranges:true});
  } catch(err) {
    const m = /\[(\d+):(\d+)\]/.exec(err.message);
    if (m) {
      const ln = parseInt(m[1],10), col = parseInt(m[2],10);
      const line = out.split('\n')[ln-1] || '';
      console.error('ERR line '+ln+' col '+col+' near: '+line.slice(Math.max(0,col-160),col+160));
    }
    throw err;
  }
  if(WRITE) fs.writeFileSync(file,out);
  console.log(file+': compiled='+ok+' skipped='+skipped+' boxed='+boxedTotal+(WRITE?' (written)':''));
}
for(const f of files) convertFile(f);