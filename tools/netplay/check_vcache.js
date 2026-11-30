'use strict';
const {execSync}=require('child_process');
const src=execSync('git show 46177426:scenes/game_scene/characters/TRM/_anim.lua',{maxBuffer:1<<29}).toString();
const lines=src.split('\n');
for(let i=0;i<lines.length;i++){
  if(lines[i].indexOf('hit_side_velocity_cache')>=0) console.log((i+1)+': '+lines[i].trim());
}
