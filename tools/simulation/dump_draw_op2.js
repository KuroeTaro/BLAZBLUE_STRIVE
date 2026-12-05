'use strict';
const fs=require('fs');
const s=fs.readFileSync('scenes/game_scene/_common/_VFX.lua','utf8');
console.log('behavior_fn count', (s.match(/simulation_game_scene_behavior_fn/g)||[]).length);
console.log('"draw" count', (s.match(/"draw"/g)||[]).length);
let i=s.indexOf('"draw"');
console.log(s.slice(Math.max(0,i-300), i+600));
