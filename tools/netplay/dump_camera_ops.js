'use strict';
const fs=require('fs');
const src=fs.readFileSync('scenes/game_scene/_common/_anim.lua','utf8');
let i=0, n=0;
while((i=src.indexOf('camera_active_application_table',i))>=0){
  n++;
  if(n<=2) console.log('--- occurrence '+n+' at '+i+'\n'+src.slice(Math.max(0,i-260), i+420)+'\n');
  i+=10;
  if(n>10) break;
}
console.log('total',n);
