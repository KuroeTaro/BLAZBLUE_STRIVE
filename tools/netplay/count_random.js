'use strict';
const fs=require('fs'), path=require('path');
function walk(d,acc){for(const f of fs.readdirSync(d)){const p=path.join(d,f);const s=fs.statSync(p);if(s.isDirectory())walk(p,acc);else if(f.endsWith('.lua'))acc.push(p);}return acc;}
const files=walk('scenes/game_scene',[]);
for(const f of files){const t=fs.readFileSync(f,'utf8');const n=(t.match(/math\.random/g)||[]).length;if(n)console.log(n, f);}
