-- UNILIB 基础功能库: main.lua 最早期全局导入的唯一接口
UNILIB = UNILIB or {}
require("__UNILIB._global")
if DEV_MODE then
    require("__UNILIB.dev.main")
end
local session = require("__UNILIB.session.main")
for k,v in pairs(UNI_LIB.session or {}) do
    if session[k] == nil then session[k] = v end
end
UNI_LIB.session = session
return UNILIB