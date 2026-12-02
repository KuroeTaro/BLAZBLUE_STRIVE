'use strict';
const fs=require('fs');
const d='C:/Users/Kuroe Taro/AppData/Roaming/LOVE/BLAZBLUE_STRIVE/';
const files=fs.readdirSync(d).filter(f=>/^snap_\d+_L\.txt$/.test(f)).sort((a,b)=>parseInt(a.split('_')[1])-parseInt(b.split('_')[1]));
let first=null;
for(const f of files){
  const n=f.split('_')[1];
  const b=d+'snap_'+n+'_R.txt';
  if(!fs.existsSync(b)) continue;
  const get=(p)=>{for(const line of fs.readFileSync(p,'utf8').split('\n')) if(line.startsWith('HASHWORLD')) return line; return '';};
  if(get(d+f)!==get(b)){ first=n; break; }
}
console.log('first HASHWORLD diff frame:',first);
if(first){
  const n=first;
  const L=fs.readFileSync(d+'snap_'+n+'_L.txt','utf8').split('\n');
  const R=fs.readFileSync(d+'snap_'+n+'_R.txt','utf8').split('\n');
  const set=new Set(R);
  const diffs=L.filter(x=>!set.has(x) && !x.startsWith('PAIR.') && !x.includes('.k1=') && !x.includes('basic_prop_cache'));
  console.log('field diffs:',diffs.length);
  diffs.slice(0,20).forEach(x=>console.log(x));
  const hs=L.filter(x=>x.startsWith('HASHROOT')&&!set.has(x));
  console.log('hashroot diffs:',hs.join(' | '));
}
