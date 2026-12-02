'use strict';
const fs=require('fs');
const f='scenes/game_scene/_source/characters/TRM/_anim.lua';
const s=fs.readFileSync(f,'utf8');
for(const name of ['pushbox_data','hurtbox_data','anchor_data','hitbox_data']){
  const re=new RegExp('\\[\"([a-z_]+)\"\\] = [a-z_]*'+name+'\\[','g');
  const n=(s.match(re)||[]).length;
  console.log(name, n);
}
let i=s.indexOf('pushbox_data[');
console.log(s.slice(Math.max(0,i-160), i+120));
