-- 占位场景的 block 管理器
-- block = 一个可以独立挂在 current_update_block 上的流程(回合结束动画/对局结算/其它过场)
-- 开发时先把实现写进 scenes/placeholder_scene/blocks/<名字>.lua,
-- 做完后把文件改名/移动成正式场景或 game_scene 的 update_block, 这里只留占位。
--
-- block 模块约定(返回一个 table):
--   { name = "...", preset = function() end, update = function() end, draw = function() end }
local BLOCKS = {"empty", "round_end", "match_result"}
local current_index = 1
local current_block = nil

local function placeholder_load(index)
    local count = #BLOCKS
    current_index = ((index - 1) % count) + 1
    local name = BLOCKS[current_index]
    local ok, mod = pcall(require, "scenes/placeholder_scene/blocks/" .. name)
    if not ok or type(mod) ~= "table" then
        print("[placeholder] 加载 block 失败, 回退 empty: " .. tostring(mod))
        mod = require("scenes/placeholder_scene/blocks/empty")
    end
    current_block = mod
    if mod.preset then
        mod.preset()
    end
    print("[placeholder] block=" .. tostring(mod.name or name))
end

-- 下面这些只在占位场景里使用(占位场景本身只有 UNILIB._global.DEV_MODE 能进)
function DEV_placeholder_block_load(index)
    placeholder_load(index or 1)
end
function DEV_placeholder_block_load_name(name)
    for i,item in ipairs(BLOCKS) do
        if item == name then
            placeholder_load(i)
            return true
        end
    end
    print("[placeholder] 未知 block: " .. tostring(name) .. ", 回退 empty")
    placeholder_load(1)
    return false
end
function DEV_placeholder_block_next()
    placeholder_load(current_index + 1)
end
function DEV_placeholder_block_prev()
    placeholder_load(current_index - 1)
end
function DEV_placeholder_block_update()
    if current_block ~= nil and current_block.update ~= nil then
        current_block.update()
    end
end
function DEV_placeholder_block_draw()
    if current_block ~= nil and current_block.draw ~= nil then
        current_block.draw()
    end
end
function DEV_placeholder_block_name()
    return (current_block ~= nil and current_block.name) or "?"
end
