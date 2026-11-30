#!/usr/bin/env node
// 把 VFX 对象上的 update 闭包编译成 op 数据(行为外置, 第一批只做 update)
// 用 fs 读写; 生成 netplay_behavior_fn(ops, self)
'use strict';
const fs = require('fs');
let luaparse;
try { luaparse = require('./vendor/luaparse.js'); } catch (e) { luaparse = require('luaparse'); }
const WRITE = process.argv[2] === '--write';
const files = process.argv.slice(WRITE ? 3 : 2);
const TARGET_METHODS = new Set(['update','enemy_interact_function','friction_update_function','gravity_update_function','projectile_clashed_function','projectile_counter_ver_function','draw','draw_sync']);
function q(s){
  return '"' + String(s).replace(/\\/g,'\\\\').replace(/"/g,'\\"')
    .replace(/\n/g,'\\n').replace(/\r/g,'\\r') + '"';
}
function compileFunction(fn, selfName, outerCaps){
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
      parts.push(st(s, sc));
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
          if(v.type==='Identifier') return sc.has(v.name) ? '{"setlv",'+q(v.name)+','+value+'}' : '{"setid",'+q(v.name)+','+value+'}';
          throw new Error('assign '+v.type);
        }
        const lhs = s.variables.map(v=>{
          if(v.type==='IndexExpression') return '{"idx",'+ex(v.base,sc)+','+ex(v.index,sc)+'}';
          if(v.type==='MemberExpression') return '{"mem",'+ex(v.base,sc)+','+q(v.identifier.name)+'}';
          return sc.has(v.name) ? '{"lv",'+q(v.name)+'}' : '{"id",'+q(v.name)+'}';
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
function convertFile(file){
  const src = fs.readFileSync(file,'utf8');
  const ast = luaparse.parse(src,{luaVersion:'5.1', locations:true, ranges:true});
  const edits=[]; let ok=0, skipped=0;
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
              const ops = compileFunction(init, v.base.name, caps);
              edits.push({start:init.range[0],end:init.range[1],
                text:'netplay_behavior_fn('+ops+','+v.base.name+')'});
              ok++;
              return; // 不再进入方法体: 避免嵌套方法产生重叠编辑
            }catch(err){
              skipped++;
              console.error('  skip '+file+' line '+(v.loc&&v.loc.start.line)+' '+key+': '+err.message);
            }
          }
        }
      }
      for(const k of Object.keys(n)) if(k!=='type') w(n[k]);
    })(fn.body);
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
  console.log(file+': compiled='+ok+' skipped='+skipped+' size '+src.length+' -> '+out.length+(WRITE?' (written)':''));
}
for(const f of files) convertFile(f);