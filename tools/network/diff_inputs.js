'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const L=fs.readFileSync(d+'inputs_L.txt','utf8').split('\n');
const R=fs.readFileSync(d+'inputs_R.txt','utf8').split('\n');
console.log('lines',L.length,R.length);
let found=0;
for(let i=0;i<Math.min(L.length,R.length);i++){
  if(L[i]!==R[i]){
    console.log('first diff line',i);
    for(let j=Math.max(0,i-3);j<Math.min(i+4,L.length);j++){
      console.log('L['+j+']='+L[j]+'   R['+j+']='+R[j]);
    }
    found=1;break;
  }
}
if(!found) console.log('no diff in common prefix');
