'use strict';
const fs=require('fs');
const files=['scenes/game_scene/_common/_anim.lua','scenes/game_scene/characters/TRM/_anim.lua','scenes/game_scene/_common/_projectile.lua','scenes/game_scene/characters/TRM/_projectile.lua'];
const queues=['camera_active_application_table','wallstick_stage_obj_active_application_table','wallstick_char_obj_active_application_table','wallbreak_active_application_table'];
for(const f of files){
  const src=fs.readFileSync(f,'utf8');
  const row=[f];
  for(const q of queues){ let n=0,i=0; while((i=src.indexOf('"'+q+'"',i))>=0){n++;i+=q.length;} row.push(q+'='+n); }
  console.log(row.join('  '));
}
