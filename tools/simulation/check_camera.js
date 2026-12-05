'use strict';
const fs=require('fs');
for(const f of ['scenes/game_scene/_common/_anim.lua','scenes/game_scene/characters/TRM/_anim.lua']){
  const s=fs.readFileSync(f,'utf8');
  const q=(s.match(/"camera_active_application_table"/g)||[]).length;
  const cmd=(s.match(/simulation_game_scene_cmd_camera/g)||[]).length;
  console.log(f, 'queue='+q, 'cmd='+cmd);
}
