'use strict';
const fs=require('fs'), path=require('path');
function walk(d,out){ for(const n of fs.readdirSync(d)){ const f=path.join(d,n); const s=fs.statSync(f); if(s.isDirectory()) walk(f,out); else if(n.endsWith('.lua')) out.push(f);} return out; }
const files=walk('scenes/game_scene',[]);
let hits=[];
for(const f of files){
  if(f.includes('_source')) continue;
  const lines=fs.readFileSync(f,'utf8').split('\n');
  for(let i=0;i<lines.length;i++){
    if(/hurtbox_table"\] = /.test(lines[i]) && /data_|config_/.test(lines[i])){
      hits.push(f+':'+(i+1)+': '+lines[i].trim().slice(0,160));
    }
  }
}
console.log(hits.length);
console.log(hits.slice(0,10).join('\n'));
