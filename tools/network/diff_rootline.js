'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const L=fs.readFileSync(d+'rootline_L.txt','utf8').trim().split('\n');
const R=fs.readFileSync(d+'rootline_R.txt','utf8').trim().split('\n');
const head=L[0].split(' ');
const rmap={}; R.slice(1).forEach(l=>{ const p=l.split(' '); rmap[p[0]]=p; });
let first=null, firstDiff=null;
for(let i=1;i<L.length;i++){
  const p=L[i].split(' ');
  const q=rmap[p[0]];
  if(!q) continue;
  if(p.join(' ')!==q.join(' ')){ first=p[0]; firstDiff=[]; for(let j=1;j<Math.max(p.length,q.length);j++){ if(p[j]!==q[j]) firstDiff.push(head[j]+': L='+p[j]+' R='+q[j]); } break; }
}
console.log('frames',L.length-1,'first diff',first);
if(first) firstDiff.slice(0,12).forEach(x=>console.log(x));
