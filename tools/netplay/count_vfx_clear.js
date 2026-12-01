'use strict';
const fs=require('fs');
const f='scenes/game_scene/_source/_common/_VFX.lua';
const s=fs.readFileSync(f,'utf8');
for(const pat of ['passive_op_side_obj_char["VFX_hit_front_table"] = {}','passive_op_side_obj_char["VFX_hit_back_table"] = {}','active_op_side_obj_char["VFX_hit_front_table"] = {}','active_op_side_obj_char["VFX_hit_back_table"] = {}']){
  console.log(pat, (s.split(pat).length-1));
}
