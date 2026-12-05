'use strict';
// 把已编译成 op 的动画帧里残留的 table.insert(camera_queue, {"fn",...})
// 改成 simulation_game_scene_cmd_camera(source, with_enclose)
const fs = require('fs');
let luaparse;
try { luaparse = require('./vendor/luaparse.js'); } catch (e) { luaparse = require('luaparse'); }
function findCallEnd(src, start){
  let depth=0, inStr=false, esc=false;
  for(let i=start;i<src.length;i++){
    const ch=src[i];
    if(inStr){ if(esc) esc=false; else if(ch==='\\') esc=true; else if(ch==='"') inStr=false; continue; }
    if(ch==='"'){ inStr=true; continue; }
    if(ch==='{') depth++;
    else if(ch==='}'){ depth--; if(depth===0) return i; }
  }
  return -1;
}
function convert(file){
  let src = fs.readFileSync(file,'utf8');
  const needle = '"camera_active_application_table"';
  let n=0, guard=0;
  while(true){
    if(++guard > 100) break;
    const idx = src.indexOf(needle);
    if(idx < 0) break;
    const callStart = src.lastIndexOf('{"call",', idx);
    if(callStart < 0) break;
    const callEnd = findCallEnd(src, callStart);
    if(callEnd < 0) break;
    const slice = src.slice(callStart, callEnd+1);
    if(slice.indexOf('{"fn",') < 0){
      // 已经是命令调用: 把这个位置标记掉, 继续找下一个
      src = src.slice(0,idx) + '"__camera_done__"' + src.slice(idx+needle.length);
      continue;
    }
    const m = /\{"idx",\{"v",([A-Za-z_][A-Za-z0-9_]*)\},\{"s","camera_x_shake_anim"\}\}/.exec(slice);
    if(!m){
      // 没有可提取的 source(例如动画帧内部自己算的抖动): 保留成 thunk, 执行器会直接调用
      src = src.slice(0,idx) + '"__camera_skip__"' + src.slice(idx+needle.length);
      continue;
    }
    const withEnclose = slice.indexOf('camera_enclosing_anim') >= 0;
    const replacement = '{"call",{"g","simulation_game_scene_cmd_camera"},{{"v",'+m[1]+'},{"b",'+(withEnclose?'true':'false')+'}}}';
    src = src.slice(0,callStart) + replacement + src.slice(callEnd+1);
    n++;
  }
  // 还原标记
  src = src.split('"__camera_done__"').join(needle);
  src = src.split('"__camera_skip__"').join(needle);
  luaparse.parse(src,{luaVersion:'5.1',locations:true,ranges:true});
  fs.writeFileSync(file, src);
  console.log(file+': converted='+n);
}
for(const f of process.argv.slice(2)) convert(f);