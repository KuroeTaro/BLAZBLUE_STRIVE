'use strict';
const fs=require('fs');
const files=['scenes/game_scene/_common/_anim.lua','scenes/game_scene/characters/TRM/_anim.lua','scenes/game_scene/_common/_projectile.lua','scenes/game_scene/characters/TRM/_projectile.lua'];
for(const f of files){
  const s=fs.readFileSync(f,'utf8');
  let i=0,n=0;
  while((i=s.indexOf('{"setm",{{"lv"',i))>=0){ n++; if(n<=5) console.log(f.split('/').pop()+': '+s.slice(i,i+160)); i+=8; }
  if(n) console.log(f.split('/').pop()+' setm-lv count='+n);
}
