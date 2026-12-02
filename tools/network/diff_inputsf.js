'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const L=fs.readFileSync(d+'inputsf_L.txt','utf8').trim().split('\n');
const R=fs.readFileSync(d+'inputsf_R.txt','utf8').trim().split('\n');
console.log('lines',L.length,R.length);
let n=0;
for(let i=0;i<Math.min(L.length,R.length);i++){
  if(L[i]!==R[i]){ console.log('DIFF',L[i],'||',R[i]); if(++n>=8) break; }
}
if(n===0) console.log('no diffs in final inputs');
