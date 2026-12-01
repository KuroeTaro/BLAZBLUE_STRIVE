'use strict';
const fs=require('fs');
const files=['scenes/game_scene/_common/_anim.lua','scenes/game_scene/characters/TRM/_anim.lua','scenes/game_scene/_common/_projectile.lua','scenes/game_scene/characters/TRM/_projectile.lua','scenes/game_scene/_common/_VFX.lua','scenes/game_scene/characters/TRM/_VFX.lua'];
for(const f of files){
  const s=fs.readFileSync(f,'utf8');
  const n1=(s.match(/obj_hurtboxs_data/g)||[]).length;
  const n2=(s.match(/obj_pushboxs_data/g)||[]).length;
  const n3=(s.match(/obj_anchor_data/g)||[]).length;
  if(n1||n2||n3) console.log(f, 'hurtbox',n1,'pushbox',n2,'anchor',n3);
}
