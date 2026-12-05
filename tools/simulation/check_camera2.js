'use strict';
const fs=require('fs');
const f='scenes/game_scene/characters/TRM/_anim.lua';
const s=fs.readFileSync(f,'utf8');
console.log('markers', (s.match(/__camera_/g)||[]).length);
let i=0,n=0;
while((i=s.indexOf('simulation_game_scene_cmd_camera',i))>=0){ n++; console.log('CMD'+n+': '+s.slice(Math.max(0,i-60),i+120)); i+=10; }
console.log('camera_active refs', (s.match(/camera_active_application_table/g)||[]).length);
