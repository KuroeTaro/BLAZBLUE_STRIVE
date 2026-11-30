'use strict';
const {execSync}=require('child_process');
const src=execSync('git show 7eed37f4:scenes/game_scene/_common/_VFX.lua',{maxBuffer:1<<28}).toString();
const i=src.indexOf('VFX_game_scene_burst_back');
console.log('idx',i);
const j=src.indexOf('["draw"]', i);
console.log(src.slice(j, j+1500));
