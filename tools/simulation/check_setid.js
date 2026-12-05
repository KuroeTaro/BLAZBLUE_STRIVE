'use strict';
const fs=require('fs');
const files=['scenes/game_scene/_common/_anim.lua','scenes/game_scene/characters/TRM/_anim.lua'];
for(const f of files){
  const s=fs.readFileSync(f,'utf8');
  const names={};
  const re=/\{"setid","([^"]+)"/g;
  let m; while((m=re.exec(s))) names[m[1]]=(names[m[1]]||0)+1;
  console.log(f, JSON.stringify(names));
}
