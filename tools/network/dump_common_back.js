'use strict';
const fs=require('fs');
const conv=fs.readFileSync('scenes/game_scene/_common/_VFX.lua','utf8');
let i=conv.indexOf('"common_back"');
console.log('--- converted context ---');
console.log(conv.slice(Math.max(0,i-1200), i+1500));
