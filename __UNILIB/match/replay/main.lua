-- 回放录制: 每帧记录双方"实际参与仿真的输入", 定期落盘
-- 格式(纯文本, 便于 diff / 手改):
--   # BBSTRIVE replay v1
--   # mode=.. build=.. side=.. chars=L,R stage=..
--   frame bitsL bitsR
local input = require("__UNILIB.match.simulation.input")
local finish
local flush
local is_active
local MAX_REPLAYS
local prune_old_replays
local rec
local record
local record_current
local record_frame
local start
local update_game_scene_match_replay
local VERSION
function finish()
    if not rec.active then
        return
    end
    flush()
    print(string.format("[replay] 已保存 %s (%d 帧)", rec.path, (rec.frame or 0) + 1))
    rec.active = false
end
function flush()
    if not rec.active then
        return
    end
    local out = {
        "# BBSTRIVE replay v" .. VERSION,
        string.format("# mode=%s build=%s side=%s chars=%s,%s stage=%s",
            tostring(rec.meta.mode), tostring(rec.meta.build), tostring(rec.meta.side),
            tostring(rec.meta.char_l), tostring(rec.meta.char_r), tostring(rec.meta.stage)),
    }
    for i = 1,#rec.lines do
        out[#out + 1] = rec.lines[i]
    end
    love.filesystem.write(rec.path, table.concat(out,"\n") .. "\n")
end
function is_active()
    return rec.active == true
end
MAX_REPLAYS = 100
-- 只保留最近 MAX_REPLAYS 场: 文件名按时间排序, 超出删最旧的
function prune_old_replays()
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
rec = {}
function record(frame, bits_l, bits_r)
    if not rec.active then
        return
    end
    rec.lines[#rec.lines + 1] = string.format("%d %d %d", frame, bits_l or 0, bits_r or 0)
    rec.frame = frame
    if frame % 120 == 0 then
        flush()
    end
end
-- 离线对战: 把当前帧的输入表(INPUT_SYS_CURRENT_COMMAND, update_input 刚写好)记一帧, 帧号由 replay 自己数
function record_current()
    record_frame(input.current_bits("L"),input.current_bits("R"))
end
-- 记录一帧(由调用方提供最终输入; replay 不关心来源)
function record_frame(bits_l, bits_r)
    if not rec.active then
        return
    end
    rec.frame = rec.frame + 1
    rec.lines[#rec.lines + 1] = string.format("%d %d %d", rec.frame, bits_l or 0, bits_r or 0)
    if rec.frame % 120 == 0 then
        flush()
    end
end
function start(meta)
    -- 上一场还没收尾(没走到 finish)就开新的一场: 先把上一场落盘
    if rec.active then
        finish()
    end
    rec.active = false
    -- 只在 match 模式录制(离线对战/联机对战), 训练/回放/开发者模式不录
    if not UNILIB._global.game_mode_is_match() then
        return
    end
    rec.meta = meta or {}
    rec.lines = {}
    rec.frame = -1
    rec.path = string.format("replay/%s.txt", os.date("%Y%m%d_%H%M%S"))
    love.filesystem.createDirectory("replay")
    prune_old_replays()
    rec.active = true
end
-- 本地对战主循环调用: match 模式才录, 首次自动开始
function update_game_scene_match_replay()
    if not UNILIB._global.game_mode_is_match() then
        return
    end
    if not rec.active then
        start({
            mode = UNILIB._global.GAME_MODE,
            build = nil,
            side = UNILIB._global.SIMULATION.local_side,
            char_l = UNILIB._global.CHAR_SELECT_LR["L"],
            char_r = UNILIB._global.CHAR_SELECT_LR["R"],
            stage = tostring(rawget(_G,"STAGE_NAME") or "alpha"),
        })
        if not rec.active then
            return
        end
    end
    record_current()
end
VERSION = 1
return {
    finish = finish,
    flush = flush,
    is_active = is_active,
    record = record,
    record_frame = record_frame,
    start = start,
    update_game_scene_match_replay = update_game_scene_match_replay,
}