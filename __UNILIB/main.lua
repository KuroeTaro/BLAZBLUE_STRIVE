-- UNILIB 基础功能库: main.lua 最早期全局导入的唯一接口
UNILIB = UNILIB or {}
require("__UNILIB._global")
if UNILIB._global.DEV_MODE then
    require("__UNILIB.dev.main")
end
local match = require("__UNILIB.match.main")
for k,v in pairs(UNILIB.match or {}) do
    if match[k] == nil then match[k] = v end
end
UNI_LIB.match = match
UNILIB.match = match
return UNILIB