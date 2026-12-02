'use strict';
const fs=require('fs');
const s=fs.readFileSync('scenes/game_scene/characters/TRM/_projectile.lua','utf8');
const i=s.indexOf('camera_active_application_table');
console.log(s.slice(Math.max(0,i-300), i+400));
