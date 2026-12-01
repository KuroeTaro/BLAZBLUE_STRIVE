'use strict';
const fs=require('fs');
const s=fs.readFileSync('scenes/game_scene/_common/_VFX.lua','utf8');
let i=0;
while((i=s.indexOf('obj_char_game_scene_char_LP',i))>=0){
  console.log('---');
  console.log(s.slice(Math.max(0,i-200), i+200));
  i+=10;
}
