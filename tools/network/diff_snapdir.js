'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
let first=null, firstDiffs=null, count=0;
for(let f=300;f<=600;f++){
  const a=d+'snap_'+f+'_L.txt', b=d+'snap_'+f+'_R.txt';
  if(!fs.existsSync(a)||!fs.existsSync(b)) continue;
  const L=fs.readFileSync(a,'utf8').split('\n'), R=fs.readFileSync(b,'utf8').split('\n');
  const set=new Set(R); const diffs=L.filter(x=>!set.has(x));
  if(diffs.length){ count++; if(first===null){ first=f; firstDiffs=diffs; } }
}
console.log('frames with diffs:',count,'first:',first);
if(first!==null) for(const x of firstDiffs.slice(0,15)) console.log(x);
