'use strict';
const {execSync}=require('child_process');
const s=execSync('git show HEAD:scenes/game_scene/netplay/session.lua',{encoding:'latin1'});
const i=s.indexOf('root_object_names');
console.log(JSON.stringify(s.slice(i-10,i+40)));
console.log([...s.slice(i+17,i+30)].map(c=>c.charCodeAt(0)));
