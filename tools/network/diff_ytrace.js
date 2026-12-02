'use strict';
const fs=require('fs');
const dir='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const L=fs.readFileSync(dir+'ytrace_L.txt','utf8').split('\n');
const R=fs.readFileSync(dir+'ytrace_R.txt','utf8').split('\n');
console.log('lines',L.length,R.length);
let first=-1;
for(let i=0;i<Math.min(L.length,R.length);i++){
  if(L[i]===R[i]) continue;
  const f=parseInt(L[i].split(' ')[0],10);
  if(!(f>=300)) continue;
  first=i;break;
}
console.log('first persistent-ish diff at idx',first);
if(first>=0){
  for(let i=Math.max(0,first-3);i<Math.min(first+6,L.length);i++){
    console.log('L'+i+': '+L[i]);
    console.log('R'+i+': '+R[i]);
  }
}
