'use strict';
const {execSync}=require('child_process');
const s=execSync('git show HEAD:scenes/game_scene/netplay/session.lua',{encoding:'latin1'});
const i=s.indexOf('namesdo');
console.log('idx',i);
if(i>=0) console.log(JSON.stringify(s.slice(i-30,i+10)));
const j=s.indexOf('.root_object_names');
console.log('second idx',j);
if(j>=0) console.log(JSON.stringify(s.slice(j,j+40)));
