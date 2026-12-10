-- 仿真 -> 表现的事件队列
-- 规则:
--   音频: 只在本端"确认帧"播放一次, 回滚丢弃未确认帧的事件 -> 不会重复播放
--   VFX : 在仿真帧当场生成, 属于回滚状态的一部分(恢复快照时预测出来的对象自然消失)
local events_begin
local events_confirm
local events_count
local events_discard_after
local events_drop_until
local events_emit
local events_play_sfx
local events_reset
local SIMULATION_EVENT_LIST
function events_begin(frame)
    SIMULATION_EVENT_LIST[frame] = {}
end
-- 确认到 frame: 播放 <= frame 的事件, 然后释放
function events_confirm(frame)
    if not frame or frame <= (UNILIB._global.SIMULATION.events_confirmed or 0) then
        return
    end
    for f = (UNILIB._global.SIMULATION.events_confirmed or 0) + 1,frame do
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
    UNILIB._global.SIMULATION.events_confirmed = frame
end
function events_count(frame)
    local list = SIMULATION_EVENT_LIST[frame]
    if not list then
        return 0
    end
    return #list
end
function events_discard_after(frame)
    for f in pairs(SIMULATION_EVENT_LIST) do
        if f > frame then
            SIMULATION_EVENT_LIST[f] = nil
        end
    end
    -- 注意: 不回收 events_confirmed —— 已经播出去的音效不能因为回滚再播一次
end
function events_drop_until(frame)
    for f in pairs(SIMULATION_EVENT_LIST) do
        if type(f) == "number" and f <= frame then
            SIMULATION_EVENT_LIST[f] = nil
        end
    end
end
function events_emit(event)
    if not UNILIB._global.SIMULATION.capture_events then
        return
    end
    local list = SIMULATION_EVENT_LIST[UNILIB._global.SIMULATION.frame]
    if not list then
        list = {}
        SIMULATION_EVENT_LIST[UNILIB._global.SIMULATION.frame] = list
    end
    list[#list + 1] = event
end
function events_play_sfx(sfx_obj)
    if not sfx_obj or not sfx_obj["audio"] then
        return
    end
    UNILIB._global.SIMULATION.sfx_play_count = (UNILIB._global.SIMULATION.sfx_play_count or 0) + 1
    love.audio.stop(sfx_obj["audio"])
    love.audio.play(sfx_obj["audio"])
end
function events_reset()
    SIMULATION_EVENT_LIST = {}
end
SIMULATION_EVENT_LIST = {}
local E = {
    begin = events_begin,
    confirm = events_confirm,
    count = events_count,
    discard_after = events_discard_after,
    drop_until = events_drop_until,
    emit = events_emit,
    reset = events_reset,
}
return E