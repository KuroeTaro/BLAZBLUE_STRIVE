-- dev 组件入口: 按文件夹/文件名组织模块
UNI_LIB = UNI_LIB or {}
local dev = {}

dev.options = require("__UNILIB.dev.options")
dev.mode = require("__UNILIB.dev.mode")
dev.diagnostics = require("__UNILIB.dev.diagnostics")
dev.manual_test = {
    debug = require("__UNILIB.dev.manual_test.debug"),
}
dev.test = {
    selftest = require("__UNILIB.dev.test.selftest"),
    udptest = require("__UNILIB.dev.test.udptest"),
    vfxtest = require("__UNILIB.dev.test.vfxtest"),
}

UNI_LIB.dev = dev
return dev
