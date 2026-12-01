'use strict';
const fs=require('fs');
for (const f of ['scenes/game_scene/_source/characters/TRM/_anim.lua','scenes/game_scene/_source/_common/_anim.lua']) {
  const s=fs.readFileSync(f,'utf8');
  const re=/^function (load_game_scene_anim_[A-Za-z0-9_]+)/gm;
  let m,list=[];while((m=re.exec(s)))list.push(m[1]);
  console.log('== '+f);
  console.log(list.filter(n=>/air|Air/.test(n)).join('\n'));
}
