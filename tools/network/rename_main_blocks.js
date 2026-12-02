'use strict';
const fs=require('fs'), path=require('path');
function walk(p,out){const st=fs.statSync(p);if(st.isDirectory()){if(path.basename(p)==='_scratch')return out;for(const f of fs.readdirSync(p))walk(path.join(p,f),out);}else if(/\.lua$/.test(p))out.push(p);return out;}
const files=[];for(const r of ['main.lua','scenes','update_general_use_functions','tools/network'])if(fs.existsSync(r))walk(r,files);
const rules=[
 ['update_game_scene_training_before_ease_in','update_game_scene_match_black_solid_pause'],
 ['update_game_scene_training_black_solid_ease_in','update_game_scene_round_black_solid_ease_in'],
 ['update_game_scene_training_annoucer_ease_in','update_game_scene_round_annoucer_ease_in'],
 ['update_game_scene_training_main','update_game_scene_main'],
];
let changed=0;
for(const f of files){
  let s=fs.readFileSync(f,'utf8'); const b=s;
  for(const [a,c] of rules) s=s.split(a).join(c);
  if(s!==b){fs.writeFileSync(f,s);changed++;}
}
console.log('files',files.length,'changed',changed);
