'use strict';
const fs=require('fs');
const s=fs.readFileSync('scenes/game_scene/_common/_VFX.lua','utf8');
function count(re){ return (s.match(re)||[]).length; }
console.log('mcall total', count(/\{"mcall"/g));
console.log('call total', count(/\{"call"/g));
console.log('mcall love.graphics', count(/\{"mcall",\{"mem",\{"mem",\{"g","love"\},"graphics"\}/g));
console.log('call love.graphics', count(/\{"call",\{"mem",\{"mem",\{"g","love"\},"graphics"\}/g));
console.log('mcall sprite_batch clear', count(/"clear"/g));
