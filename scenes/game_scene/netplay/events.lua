-- 仿真 -> 表现的事件队列
-- 规则:
--   音频: 只在本端"确认帧"播放一次, 回滚丢弃未确认帧的事件 -> 不会重复播放
--   VFX : 在仿真帧当场生成(位置正确), 回滚时按 "__frame" 删掉预测出来的对象
NETPLAY_EVENT_LIST = NETPLAY_EVENT_LIST or {}
function netplay_events_reset()
    NETPLAY_EVENT_LIST = {}
end
function netplay_events_begin(frame)
    NETPLAY_EVENT_LIST[frame] = {}
end
function netplay_events_emit(event)
    if not NETPLAY.capture_events then
        return
    end
    local list = NETPLAY_EVENT_LIST[NETPLAY.frame]
    if not list then
        list = {}
        NETPLAY_EVENT_LIST[NETPLAY.frame] = list
    end
    list[#list + 1] = event
end
function netplay_emit_sfx(sfx_obj)
    netplay_events_emit({kind = "sfx",obj = sfx_obj})
end
function netplay_emit_vfx(name)
    netplay_events_emit({kind = "vfx",name = name})
end
function netplay_events_play_sfx(sfx_obj)
    if not sfx_obj or not sfx_obj["audio"] then
        return
    end
    NETPLAY.sfx_play_count = (NETPLAY.sfx_play_count or 0) + 1
    love.audio.stop(sfx_obj["audio"])
    love.audio.play(sfx_obj["audio"])
end
-- 确认到 frame: 播放 <= frame 的事件, 然后释放
function netplay_events_confirm(frame)
    if not frame or frame <= (NETPLAY.events_confirmed or 0) then
        return
    end
    for f = (NETPLAY.events_confirmed or 0) + 1,frame do
        local list = NETPLAY_EVENT_LIST[f]
        if list then
            for i = 1,#list do
                local event = list[i]
                if event.kind == "sfx" then
                    netplay_events_play_sfx(event.obj)
                elseif event.kind == "sfx_stop" then
                    if event.obj and event.obj["audio"] then
                        love.audio.stop(event.obj["audio"])
                    end
                end
            end
            NETPLAY_EVENT_LIST[f] = nil
        end
    end
    NETPLAY.events_confirmed = frame
end
function netplay_events_discard_after(frame)
    for f in pairs(NETPLAY_EVENT_LIST) do
        if f > frame then
            NETPLAY_EVENT_LIST[f] = nil
        end
    end
    -- 注意: 不回收 events_confirmed —— 已经播出去的音效不能因为回滚再播一次
end
function netplay_events_drop_until(frame)
    for f in pairs(NETPLAY_EVENT_LIST) do
        if type(f) == "number" and f <= frame then
            NETPLAY_EVENT_LIST[f] = nil
        end
    end
end
function netplay_events_count(frame)
    local list = NETPLAY_EVENT_LIST[frame]
    if not list then
        return 0
    end
    return #list
end