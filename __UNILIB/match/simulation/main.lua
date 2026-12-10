-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
local RNG = require("__UNILIB.match.simulation.rng")
local INPUT = require("__UNILIB.match.simulation.input")
local EVENTS = require("__UNILIB.match.simulation.events")
local COMMANDS = require("__UNILIB.match.simulation.commands")
local M = {
    rng = RNG,
    input = INPUT,
    events = EVENTS,
    commands = COMMANDS,
}
UNILIB = UNILIB or {}
UNILIB.match = UNILIB.match or {}
UNILIB.match.simulation = M
return M