'use strict';
const fs=require('fs'), path=require('path');
function walk(p,out){const st=fs.statSync(p);if(st.isDirectory()){if(path.basename(p)==='_scratch')return out;for(const f of fs.readdirSync(p))walk(path.join(p,f),out);}else if(/\.lua$/.test(p))out.push(p);return out;}
const files=[];for(const r of ['main.lua','scenes','update_general_use_functions','tools/network'])if(fs.existsSync(r))walk(r,files);
let changed=0;
for(const f of files){
  let s=fs.readFileSync(f,'utf8'); const b=s;
  s=s.split('root_object_namesdo').join('root_object_names do');
  s=s.split('root_obj_names').join('root_object_names');
  s=s.split('root_object_names=').join('root_object_names =');
  if(s!==b){fs.writeFileSync(f,s);changed++;}
}
console.log('files',files.length,'changed',changed);
