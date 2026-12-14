-- dev 组件入口: 按文件夹/文件名组织模块, 组装后挂到 UNILIB.dev
local diagnostics = require("__UNILIB.dev.diagnostics")
local match_hooks = require("__UNILIB.dev.match_hooks")
local mode = require("__UNILIB.dev.mode")
local options = require("__UNILIB.dev.options")
local rollbacktest = require("__UNILIB.dev.test.rollbacktest")
local udptest = require("__UNILIB.dev.test.udptest")
local vfxtest = require("__UNILIB.dev.test.vfxtest")
local dev = {
    diagnostics = diagnostics,
    match_hooks = match_hooks,
    mode = mode,
    options = options,
    test = {
        rollbacktest = rollbacktest,
        udptest = udptest,
        vfxtest = vfxtest,
    },
}
UNILIB.dev = dev
return dev
