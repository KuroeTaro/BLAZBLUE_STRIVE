'use strict';
const fs=require('fs');
const {execSync}=require('child_process');
const orig=execSync('git show 65e7ce69:scenes/game_scene/_common/_VFX.lua',{maxBuffer:1<<28}).toString();
const i=orig.indexOf('function insert_VFX_game_scene_char_burst_back');
const j=orig.indexOf('function insert_VFX_game_scene_char_overdrive_badge_partical', i);
console.log('=== ORIGINAL ===');
console.log(orig.slice(i,j));
