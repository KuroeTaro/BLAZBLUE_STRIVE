-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
-- rng 最先加载: 它在加载时把 math.random 换成固定种子的实现
local rng = require("__UNILIB.match.simulation.rng")
local commands = require("__UNILIB.match.simulation.commands")
local events = require("__UNILIB.match.simulation.events")
local input = require("__UNILIB.match.simulation.input")
return {
    commands = commands,
    events = events,
    input = input,
    rng = rng,
}
