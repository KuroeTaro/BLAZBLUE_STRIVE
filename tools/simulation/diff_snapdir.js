'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const files=fs.readdirSync(d).filter(f=>/^snap_\d+_L\.txt$/.test(f)).sort((a,b)=>parseInt(a.split('_')[1])-parseInt(b.split('_')[1]));
let first=null, firstDiffs=null, count=0;
for(const f of files){
  const num=f.split('_')[1];
  const b=d+'snap_'+num+'_R.txt';
  if(!fs.existsSync(b)) continue;
  const L=fs.readFileSync(d+f,'utf8').split('\n'), R=fs.readFileSync(b,'utf8').split('\n');
  const set=new Set(R); const diffs=L.filter(x=>!set.has(x));
  if(diffs.length){ count++; if(first===null){ first=num; firstDiffs=diffs; } }
}
console.log('compared',files.length,'frames with diffs:',count,'first:',first);
if(first!==null) firstDiffs.slice(0,15).forEach(x=>console.log(x));
