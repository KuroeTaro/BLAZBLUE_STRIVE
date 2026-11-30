'use strict';
const lp=require('./vendor/luaparse.js');
for(const code of ['a.b(1)','a:b(1)','love.graphics.draw(1)']){
  const ast=lp.parse(code,{luaVersion:'5.1',ranges:true});
  const st=ast.body[0].expression;
  console.log(code,'->', st.base.type, JSON.stringify(st.base.indexer));
}
