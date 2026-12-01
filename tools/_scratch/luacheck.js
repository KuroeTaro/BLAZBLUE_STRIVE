// Lua syntax check via luaparse
const fs = require('fs');
const path = require('path');
const luaparse = require('./luaparse.js');
function check(file){
  const src = fs.readFileSync(file,'utf8');
  try { luaparse.parse(src, {luaVersion:'5.1', locations:true, scope:false}); return null; }
  catch(e){ return file+': '+e.message; }
}
const files = process.argv.slice(2);
let bad=0;
for (const f of files){ const err = check(f); if(err){ bad++; console.log(err);} }
console.log(bad? ('FAILED '+bad+'/'+files.length) : ('OK '+files.length));
process.exit(bad?1:0);
