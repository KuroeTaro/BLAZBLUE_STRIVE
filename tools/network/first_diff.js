'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
try{
const L=fs.readFileSync(d+'framehash_L.txt','utf8').trim().split('\n');
const R=fs.readFileSync(d+'framehash_R.txt','utf8').trim().split('\n');
const map={}; for(const l of R){const p=l.split(' ');map[p[0]]=p[1];}
for(const l of L){const p=l.split(' '); if(map[p[0]]!==undefined && map[p[0]]!==p[1]){ console.log(p[0]); process.exit(0);} }
console.log('0');
}catch(e){ console.log('0'); }
