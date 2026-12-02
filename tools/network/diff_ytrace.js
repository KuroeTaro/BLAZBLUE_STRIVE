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
console.log('first diff at idx',first);
if(first>=0){
  const a=L[first], b=R[first];
  console.log('L:',a);
  console.log('R:',b);
  const pa=a.split(/\|/), pb=b.split(/\|/);
  console.log('--- field diff');
  const n=Math.max(pa.length,pb.length);
  for(let i2=0;i2<n;i2++){
    if(pa[i2]!==pb[i2]) console.log(i2+': L='+pa[i2]+'  R='+pb[i2]);
  }
}
