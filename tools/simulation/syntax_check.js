'use strict';
const fs=require('fs'), path=require('path');
const luaparse=require('./vendor/luaparse.js');
function walk(p,out){const st=fs.statSync(p);if(st.isDirectory()){for(const f of fs.readdirSync(p))walk(path.join(p,f),out);}else if(/\.lua$/.test(p))out.push(p);return out;}
const files=[];for(const r of ['main.lua','scenes','__update_general_use_functions'])if(fs.existsSync(r))walk(r,files);
let bad=0;
for(const f of files){
  try{luaparse.parse(fs.readFileSync(f,'utf8'),{luaVersion:'5.1',ranges:true});}
  catch(e){bad++;console.log('ERR',f,e.message);}
}
console.log('files',files.length,'bad',bad);
