'use strict';
const fs=require('fs'), path=require('path');
function walk(d,out){ for(const n of fs.readdirSync(d).sort()){ const f=path.join(d,n); const s=fs.statSync(f); if(s.isDirectory()) walk(f,out); else if(n.endsWith('.lua')) out.push(f);} return out; }
const files=walk('scenes/game_scene',[]);
const rows=[];
for(const f of files){
  if(f.includes('/_source/')) continue;
  const line=fs.readFileSync(f,'utf8').split('\n').reduce((a,b)=>Math.max(a,b.length),0);
  if(line>800) rows.push([f,line]);
}
rows.sort((a,b)=>b[1]-a[1]);
console.log(rows.map(r=>r[1]+'  '+r[0]).join('\n'));
