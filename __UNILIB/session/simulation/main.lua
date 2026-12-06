-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
local RNG = require("__UNILIB.session.simulation.rng")
local INPUT = require("__UNILIB.session.simulation.input")
local EVENTS = require("__UNILIB.session.simulation.events")
local COMMANDS = require("__UNILIB.session.simulation.commands")
local ANIM = require("__UNILIB.session.simulation.anim")

local M = {
    rng = RNG,
    input = INPUT,
    events = EVENTS,
    commands = COMMANDS,
    anim = ANIM,
}

M.rng = RNG
M.input = INPUT
M.events = EVENTS
M.commands = COMMANDS
M.anim = ANIM
UNI_LIB = UNI_LIB or {}
UNI_LIB.session = UNI_LIB.session or {}
UNI_LIB.session.simulation = M

return M
