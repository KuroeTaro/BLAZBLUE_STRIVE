'use strict';
const {execSync}=require('child_process');
const orig=execSync('git show 65e7ce69:scenes/game_scene/_common/_VFX.lua',{maxBuffer:1<<28}).toString();
const lines=orig.split('\n');
const hits=[];
for(let i=0;i<lines.length;i++){ if(/^\s*do\s*$/.test(lines[i])) hits.push((i+1)+': '+lines[i]); }
console.log('do-blocks:', hits.length);
console.log(hits.slice(0,10).join('\n'));
