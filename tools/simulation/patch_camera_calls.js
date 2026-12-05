#!/usr/bin/env node
// 把 table.insert(<queue>["camera_active_application_table"], function() ... end)
// 换成 simulation_game_scene_cmd_camera(source, with_enclose)
// 用 fs 直接读写: 转换后的动画文件行极长, 编辑器的 read/write 会截断
'use strict';
const fs = require('fs');
let luaparse;
try { luaparse = require('./vendor/luaparse.js'); } catch (e) { luaparse = require('luaparse'); }
function convert(file){
  const src = fs.readFileSync(file,'utf8');
  const ast = luaparse.parse(src,{luaVersion:'5.1', locations:true, ranges:true});
  const edits=[];
  (function walk(n){
    if(!n||typeof n!=='object')return;
    if(Array.isArray(n)){n.forEach(walk);return;}
    if(n.type==='CallExpression' && n.base && n.base.type==='MemberExpression'
       && n.base.base && n.base.base.name==='table' && n.base.identifier.name==='insert'
       && n.arguments.length===2){
      const q=n.arguments[0], fn=n.arguments[1];
      const isQueue = q && q.type==='IndexExpression' && q.index
        && q.index.type==='StringLiteral' && q.index.raw==='"camera_active_application_table"';
      if(isQueue && fn && fn.type==='FunctionDeclaration'){
        let source=null;
        (function find(x){
          if(!x||typeof x!=='object')return;
          if(Array.isArray(x)){x.forEach(find);return;}
          if(x.type==='AssignmentStatement' && x.variables[0]
             && x.variables[0].type==='Identifier'
             && x.variables[0].name==='anim_stage_point_linear_game_scene_camera_shake_x'
             && x.init && x.init[0] && x.init[0].type==='IndexExpression'
             && x.init[0].base && x.init[0].base.type==='Identifier'){
            source=x.init[0].base.name; return;
          }
          for(const k of Object.keys(x)) if(k!=='type') find(x[k]);
        })(fn.body);
        if(source){
          const text=src.slice(fn.range[0],fn.range[1]);
          const withEnclose=text.indexOf('camera_enclosing_anim')>=0;
          edits.push({start:n.range[0],end:n.range[1],
            text:'simulation_game_scene_cmd_camera('+source+','+(withEnclose?'true':'false')+')'});
        }
      }
    }
    for(const k of Object.keys(n)) if(k!=='type') walk(n[k]);
  })(ast.body);
  edits.sort((a,b)=>b.start-a.start);
  let out=src;
  for(const e of edits) out=out.slice(0,e.start)+e.text+out.slice(e.end);
  luaparse.parse(out,{luaVersion:'5.1', locations:true, ranges:true});
  fs.writeFileSync(file,out);
  console.log(file+': camera calls replaced='+edits.length);
}
for(const f of process.argv.slice(2)) convert(f);
