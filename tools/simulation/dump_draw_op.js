'use strict';
const fs=require('fs');
const f='scenes/game_scene/_common/_VFX.lua';
const s=fs.readFileSync(f,'utf8');
let i=s.indexOf('{"s","draw"}');
console.log('first draw op at',i);
console.log(s.slice(i-400,i+2200));
