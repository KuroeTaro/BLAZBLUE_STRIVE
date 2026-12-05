'use strict';
const fs=require('fs'), path=require('path');
function walk(d,out){ for(const n of fs.readdirSync(d)){ const f=path.join(d,n); const s=fs.statSync(f); if(s.isDirectory()) walk(f,out); else if(n.endsWith('.lua')) out.push(f);} return out; }
const files=walk('scenes/game_scene',[]).concat(walk('__update_general_use_functions',[]));
let hits=[];
for(const f of files){
  if(f.includes('_source')) continue;
  const lines=fs.readFileSync(f,'utf8').split('\n');
  for(let i=0;i<lines.length;i++){
    const L=lines[i];
    if(/\["(pushbox|anchor_pos|hurtbox_table)"\] = [^{]/.test(L)){
      hits.push(f.split(path.sep).slice(-2).join('/')+':'+(i+1)+': '+L.trim().slice(0,140));
    }
  }
}
console.log(hits.length);
console.log(hits.slice(0,20).join('\n'));
