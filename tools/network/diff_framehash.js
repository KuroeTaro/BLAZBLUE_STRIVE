'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const L=fs.readFileSync(d+'framehash_L.txt','utf8').trim().split('\n');
const R=fs.readFileSync(d+'framehash_R.txt','utf8').trim().split('\n');
const map={};
for(const line of R){ const [f,h]=line.split(' '); map[f]=h; }
let diffs=0, first=null;
for(const line of L){ const [f,h]=line.split(' '); if(map[f]!==undefined && map[f]!==h){ diffs++; if(first===null) first=f; } }
console.log('frames',L.length,'diff frames',diffs,'first',first);
let shown=0;
for(const line of L){ const [f,h]=line.split(' '); if(map[f]!==undefined && map[f]!==h && shown<6){ console.log('f='+f,'L='+h,'R='+map[f]); shown++; } }
