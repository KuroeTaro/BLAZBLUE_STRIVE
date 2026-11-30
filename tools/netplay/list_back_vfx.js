'use strict';
const {execSync}=require('child_process');
const orig=execSync('git show 65e7ce69:scenes/game_scene/_common/_VFX.lua',{maxBuffer:1<<28}).toString();
const re=/function (insert_VFX_[A-Za-z0-9_]+)\(([^)]*)\)([\s\S]*?)\n\t*end\n/g;
let m, list=[];
while((m=re.exec(orig))){
  const body=m[3];
  if(body.indexOf('VFX_common_back_table')>=0){
    const life=(body.match(/\["life"\] = (\d+)/)||[])[1];
    list.push(m[1]+' life='+life);
  }
}
console.log(list.join('\n'));
