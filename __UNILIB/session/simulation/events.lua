-- 仿真 -> 表现的事件队列
-- 规则:
--   音频: 只在本端"确认帧"播放一次, 回滚丢弃未确认帧的事件 -> 不会重复播放
--   VFX : 在仿真帧当场生成(位置正确), 回滚时按 "__frame" 删掉预测出来的对象
local SIMULATION_EVENT_LIST = {}
local events_reset
local events_begin
local events_emit
local simulation_game_scene_emit_sfx
local simulation_game_scene_events_confirm
local simulation_game_scene_events_discard_after
local simulation_game_scene_events_drop_until
local simulation_game_scene_events_count
function events_reset()
    SIMULATION_EVENT_LIST = {}
end
function events_begin(frame)
    SIMULATION_EVENT_LIST[frame] = {}
end
function events_emit(event)
    if not SIMULATION.capture_events then
        return
    end
    local list = SIMULATION_EVENT_LIST[SIMULATION.frame]
    if not list then
        list = {}
        SIMULATION_EVENT_LIST[SIMULATION.frame] = list
    end
    list[#list + 1] = event
end
function simulation_game_scene_emit_sfx(sfx_obj)
    events_emit({kind = "sfx",obj = sfx_obj})
end
local function events_play_sfx(sfx_obj)
    if not sfx_obj or not sfx_obj["audio"] then
        return
    end
    SIMULATION.sfx_play_count = (SIMULATION.sfx_play_count or 0) + 1
    love.audio.stop(sfx_obj["audio"])
    love.audio.play(sfx_obj["audio"])
end
-- 确认到 frame: 播放 <= frame 的事件, 然后释放
function simulation_game_scene_events_confirm(frame)
    if not frame or frame <= (SIMULATION.events_confirmed or 0) then
        return
    end
    for f = (SIMULATION.events_confirmed or 0) + 1,frame do
        local list = SIMULATION_EVENT_LIST[f]
        if list then
            for i = 1,#list do
                local event = list[i]
                if event.kind == "sfx" then
                    events_play_sfx(event.obj)
                elseif event.kind == "sfx_stop" then
                    if event.obj and event.obj["audio"] then
                        love.audio.stop(event.obj["audio"])
                    end
                end
            end
            SIMULATION_EVENT_LIST[f] = nil
        end
    end
    SIMULATION.events_confirmed = frame
end
function simulation_game_scene_events_discard_after(frame)
    for f in pairs(SIMULATION_EVENT_LIST) do
        if f > frame then
            SIMULATION_EVENT_LIST[f] = nil
        end
    end
    -- 注意: 不回收 events_confirmed —— 已经播出去的音效不能因为回滚再播一次
end
function simulation_game_scene_events_drop_until(frame)
    for f in pairs(SIMULATION_EVENT_LIST) do
        if type(f) == "number" and f <= frame then
            SIMULATION_EVENT_LIST[f] = nil
        end
    end
end
function simulation_game_scene_events_count(frame)
    local list = SIMULATION_EVENT_LIST[frame]
    if not list then
        return 0
    end
    return #list
end
local E = {
    reset = events_reset,
    begin = events_begin,
    emit = events_emit,
    emit_sfx = simulation_game_scene_emit_sfx,
    confirm = simulation_game_scene_events_confirm,
    discard_after = simulation_game_scene_events_discard_after,
    drop_until = simulation_game_scene_events_drop_until,
    count = simulation_game_scene_events_count,
}
return E