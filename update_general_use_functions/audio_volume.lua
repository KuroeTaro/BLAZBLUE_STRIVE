function read_volume_config()
    BGM_VOLUME = nil
    SFX_VOLUME = nil
    local chunk = love.filesystem.load('audio_config.lua')
    if chunk then
        chunk()
        if BGM_VOLUME == nil then
            BGM_VOLUME = 5
            SFX_VOLUME = 5
        end
    else
        BGM_VOLUME = 5
        SFX_VOLUME = 5
        write_volume_config()
    end
end
function write_volume_config()
    local chunk =
    [[ BGM_VOLUME = ]]..BGM_VOLUME.."\n"..
    [[ SFX_VOLUME = ]]..SFX_VOLUME..[[ ]]
    love.filesystem.write('audio_config.lua',chunk)
end
-- function update_BGM_VOLUME(src)
--     src:setVolume(BGM_VOLUME/10)
-- end
-- function update_SFX_VOLUME(src)
--     src:setVolume(SFX_VOLUME/10)
-- end
function update_BGM_VOLUME(obj)
    obj["audio"]:setVolume(obj[1]*BGM_VOLUME/10)
end
function update_SFX_VOLUME(obj)
    obj["audio"]:setVolume(obj[1]*SFX_VOLUME/10)
end
function play_obj_audio(obj)
    -- 联机/回滚: 仿真里只登记事件, 到"本端确认帧"再真正播放(不会重复)
    -- 注意: 场景加载阶段 NETWORK 还没创建, 这里必须判空
    if game_mode_is_online() and NETWORK ~= nil and NETWORK.capture_events then
        network_emit_sfx(obj)
        return
    end
    love.audio.stop(obj["audio"])
    love.audio.play(obj["audio"])
end
function stop_obj_audio(obj)
    if game_mode_is_online() and NETWORK ~= nil and NETWORK.capture_events then
        network_events_emit({kind = "sfx_stop",obj = obj})
        return
    end
    love.audio.stop(obj["audio"])
end
