'use strict';
const fs=require('fs');
const conv=fs.readFileSync('scenes/game_scene/_common/_VFX.lua','utf8');
let i=conv.indexOf('VFX_common_back_table');
console.log('--- insert context ---');
console.log(conv.slice(Math.max(0,i-1500), i+400));
// 找该函数里的 draw
const fnStart=conv.lastIndexOf('function insert_', i);
const fnName=conv.slice(fnStart, conv.indexOf('(',fnStart));
console.log('\n--- fn:', fnName);
const drawIdx=conv.indexOf('["draw"]', i);
console.log(conv.slice(drawIdx, drawIdx+1800));
