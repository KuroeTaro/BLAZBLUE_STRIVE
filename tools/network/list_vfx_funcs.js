'use strict';
const fs=require('fs');
const s=fs.readFileSync('scenes/game_scene/_common/_VFX.lua','utf8');
const re=/^function (insert_VFX_[A-Za-z0-9_]+)/gm;
let m, list=[];
while((m=re.exec(s))) list.push(m[1]);
console.log(list.length);
console.log(list.slice(0,12).join('\n'));
