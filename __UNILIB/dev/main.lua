-- dev 组件入口: 按文件夹/文件名组织模块
UNILIB = UNILIB or {}
local dev = {}
dev.options = require("__UNILIB.dev.options")
dev.mode = require("__UNILIB.dev.mode")
dev.diagnostics = require("__UNILIB.dev.diagnostics")
dev.test = {
    selftest = require("__UNILIB.dev.test.selftest"),
    udptest = require("__UNILIB.dev.test.udptest"),
    vfxtest = require("__UNILIB.dev.test.vfxtest"),
    overdrivetest = require("__UNILIB.dev.test.overdrivetest"),
    rollbacktest = require("__UNILIB.dev.test.rollbacktest"),
}
UNILIB.dev = dev