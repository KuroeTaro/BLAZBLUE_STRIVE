'use strict';
const fs=require('fs');
for(const f of ['scenes/game_scene/_common/_VFX.lua','scenes/game_scene/characters/TRM/_VFX.lua']){
  const s=fs.readFileSync(f,'utf8');
  const lp=(s.match(/obj_char_game_scene_char_LP/g)||[]).length;
  const rp=(s.match(/obj_char_game_scene_char_RP/g)||[]).length;
  if(lp||rp) console.log(f, 'LP',lp,'RP',rp);
}
