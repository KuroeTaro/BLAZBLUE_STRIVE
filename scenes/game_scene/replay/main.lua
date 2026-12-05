-- 回放录制: 每帧记录双方"实际参与仿真的输入", 定期落盘
-- 格式(纯文本, 便于 diff / 手改):
--   # BBSTRIVE replay v1
--   # mode=.. build=.. side=.. chars=L,R stage=..
--   frame bitsL bitsR
local M = {}

local VERSION = 1

local MAX_REPLAYS = 100

-- 只保留最近 MAX_REPLAYS 场: 文件名按时间排序, 超出删最旧的
local function prune_old_replays()
    local names = {}
    for _,name in ipairs(love.filesystem.getDirectoryItems("replay")) do
        if name:match("^%d%d%d%d%d%d%d%d_%d%d%d%d%d%d%.txt$") then
            names[#names + 1] = name
        end
    end
    table.sort(names)
    local overflow = #names - (MAX_REPLAYS - 1)
    for i = 1,overflow do
        love.filesystem.remove("replay/" .. names[i])
    end
end

function M.start(meta)
    M.active = false
    -- 只在 match 模式录制(离线对战/联机对战), 训练/回放/开发者模式不录
    if not game_mode_is_match() then
        return
    end
    M.meta = meta or {}
    M.lines = {}
    M.frame = -1
    M.path = string.format("replay/%s.txt", os.date("%Y%m%d_%H%M%S"))
    love.filesystem.createDirectory("replay")
    prune_old_replays()
    M.active = true
end

-- 离线/本地对战: 自主从当前输入表抓取本帧输入并记录
function M.record_current()
    if not M.active then
        return
    end
    M.frame = M.frame + 1
    local l = simulation_game_scene_input_current_bits("L")
    local r = simulation_game_scene_input_current_bits("R")
    M.lines[#M.lines + 1] = string.format("%d %d %d", M.frame, l or 0, r or 0)
    if M.frame % 120 == 0 then
        M.flush()
    end
end

function M.is_active()
    return M.active == true
end

function M.record(frame, bits_l, bits_r)
    if not M.active then
        return
    end
    M.lines[#M.lines + 1] = string.format("%d %d %d", frame, bits_l or 0, bits_r or 0)
    M.frame = frame
    if frame % 120 == 0 then
        M.flush()
    end
end

function M.flush()
    if not M.active then
        return
    end
    local out = {
        "# BBSTRIVE replay v" .. VERSION,
        string.format("# mode=%s build=%s side=%s chars=%s,%s stage=%s",
            tostring(M.meta.mode), tostring(M.meta.build), tostring(M.meta.side),
            tostring(M.meta.char_l), tostring(M.meta.char_r), tostring(M.meta.stage)),
    }
    for i = 1,#M.lines do
        out[#out + 1] = M.lines[i]
    end
    love.filesystem.write(M.path, table.concat(out,"\n") .. "\n")
end

function M.finish()
    if not M.active then
        return
    end
    M.flush()
    print(string.format("[replay] 已保存 %s (%d 帧)", M.path, (M.frame or 0) + 1))
    M.active = false
end

-- 本地对战主循环调用: match 模式才录, 首次自动开始
function update_game_scene_match_replay()
    if not game_mode_is_match() then
        return
    end
    if not M.active then
        M.start({
            mode = GAME_MODE,
            build = nil,
            side = SIMULATION.local_side,
            char_l = CHAR_SELECT_LR["L"],
            char_r = CHAR_SELECT_LR["R"],
            stage = tostring(rawget(_G,"STAGE_NAME") or "alpha"),
        })
        if not M.active then
            return
        end
    end
    M.record_current()
end

-- 组件注册: 其它模块通过这个全局使用 replay, 不再 require 本文件
GAME_SCENE_REPLAY = M

return M