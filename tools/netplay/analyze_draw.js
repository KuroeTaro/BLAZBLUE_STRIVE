'use strict';
const fs = require('fs');
const luaparse = require('./vendor/luaparse.js');
const files = ['../../scenes/game_scene/_common/_VFX.lua','../../scenes/game_scene/characters/TRM/_VFX.lua'];
const stats = {count:0,stmts:{},colon:0,loops:0,breaks:0,returns:0,nested:0,methodCounts:{}};
for (const f of files){
  const src = fs.readFileSync(require('path').join(__dirname,f),'utf8');
  const ast = luaparse.parse(src,{luaVersion:'5.1',locations:true,ranges:true});
  (function walk(n){
    if(!n||typeof n!=='object')return;
    if(Array.isArray(n)){n.forEach(walk);return;}
    if(n.type==='AssignmentStatement'){
      const v=n.variables[0], init=n.init&&n.init[0];
      if(v && v.type==='IndexExpression' && v.index && v.index.raw && init && init.type==='FunctionDeclaration'){
        const key=JSON.parse(v.index.raw);
        if(key==='draw'||key==='draw_sync'){
          stats.count++; stats.methodCounts[key]=(stats.methodCounts[key]||0)+1;
          for(const s of init.body){ stats.stmts[s.type]=(stats.stmts[s.type]||0)+1;
            if(s.type==='ForNumericStatement'||s.type==='ForGenericStatement') stats.loops++;
            if(s.type==='BreakStatement') stats.breaks++;
            if(s.type==='ReturnStatement') stats.returns++; }
          (function deep(x){ if(!x||typeof x!=='object')return; if(Array.isArray(x)){x.forEach(deep);return;}
            if(x.type==='CallExpression' && x.base && x.base.type==='MemberExpression' && x.base.indexer===':') stats.colon++;
            if(x.type==='FunctionDeclaration') stats.nested++;
            for(const k of Object.keys(x)) if(k!=='type') deep(x[k]); })(init.body);
        }
      }
    }
    for(const k of Object.keys(n)) if(k!=='type') walk(n[k]);
  })(ast.body);
}
console.log(JSON.stringify(stats,null,1));