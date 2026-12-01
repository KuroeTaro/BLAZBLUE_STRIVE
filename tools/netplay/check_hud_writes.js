'use strict';
const fs=require('fs');
let s=fs.readFileSync('scenes/game_scene/_common/main_blocks.lua','utf8').split('\n');
// 找 update_game_scene_HUD 相关函数体里的 obj_char 写入
let inHud=false, depth=0, hits=[];
for(let i=0;i<s.length;i++){
  const L=s[i];
  if(/^function update_game_scene_HUD/.test(L)) inHud=true;
  if(inHud){
    if(/obj_char\w*\[[^\]]+\]\s*=/.test(L)) hits.push((i+1)+': '+L.trim());
    if(/^end/.test(L)) inHud=false;
  }
}
console.log(hits.length);
console.log(hits.slice(0,15).join('\n'));
