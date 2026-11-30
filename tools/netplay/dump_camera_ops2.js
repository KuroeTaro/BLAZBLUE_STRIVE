'use strict';
const fs=require('fs');
const src=fs.readFileSync('scenes/game_scene/characters/TRM/_anim.lua','utf8');
let i=0,n=0;
while((i=src.indexOf('"camera_active_application_table"',i))>=0){
  n++;
  console.log('--- '+n+': '+src.slice(Math.max(0,i-200), i+300).replace(/\n/g,' '));
  i+=10; if(n>5) break;
}
