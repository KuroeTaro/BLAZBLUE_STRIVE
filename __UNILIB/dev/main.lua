-- dev 组件入口: 按文件夹/文件名组织模块, 组装后挂到 UNILIB.dev
local diagnostics = require("__UNILIB.dev.diagnostics")
local mode = require("__UNILIB.dev.mode")
local options = require("__UNILIB.dev.options")
local overdrivetest = require("__UNILIB.dev.test.overdrivetest")
local rollbacktest = require("__UNILIB.dev.test.rollbacktest")
local selftest = require("__UNILIB.dev.test.selftest")
local udptest = require("__UNILIB.dev.test.udptest")
local vfxtest = require("__UNILIB.dev.test.vfxtest")
local dev = {
    diagnostics = diagnostics,
    mode = mode,
    options = options,
    test = {
        overdrivetest = overdrivetest,
        rollbacktest = rollbacktest,
        selftest = selftest,
        udptest = udptest,
        vfxtest = vfxtest,
    },
}
UNILIB.dev = dev
return dev
