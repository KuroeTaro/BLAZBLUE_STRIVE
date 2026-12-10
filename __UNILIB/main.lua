-- UNILIB 基础功能库: main.lua 最早期全局导入的唯一接口
-- 组件挂到 UNILIB 上只在三处: 这里(_global), dev/main.lua(UNILIB.dev), match/main.lua(UNILIB.match)
-- 其他文件只 return 自己的组件表, 由所在文件夹的 main 组装
UNILIB = UNILIB or {}
UNILIB._global = require("__UNILIB._global")
if UNILIB._global.DEV_MODE then
    require("__UNILIB.dev.main")
end
require("__UNILIB.match.main")
return UNILIB