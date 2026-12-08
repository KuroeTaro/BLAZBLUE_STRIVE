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
    if not UNILIB._global.game_mode_is_online() then
        play_obj_audio_offline(obj)
    else
        play_obj_audio_online(obj)
    end
end
function play_obj_audio_offline(obj)
    love.audio.stop(obj["audio"])
    love.audio.play(obj["audio"])
end
function play_obj_audio_online(obj)
    -- 回滚联机: 仿真里只登记事件, 到"本端确认帧"再真正播放(不会重复)
    if UNILIB._global.NETWORK ~= nil and UNILIB._global.SIMULATION.capture_events then
        UNI_LIB.session.simulation.events.emit({kind = "sfx",obj = obj})
        return
    end
    love.audio.stop(obj["audio"])
    love.audio.play(obj["audio"])
end
function stop_obj_audio(obj)
    if not UNILIB._global.game_mode_is_online() then
        stop_obj_audio_offline(obj)
    else
        stop_obj_audio_online(obj)
    end
end
function stop_obj_audio_offline(obj)
    love.audio.stop(obj["audio"])
end
function stop_obj_audio_online(obj)
    if UNILIB._global.NETWORK ~= nil and UNILIB._global.SIMULATION.capture_events then
        UNI_LIB.session.simulation.events.emit({kind = "sfx_stop",obj = obj})
        return
    end
    love.audio.stop(obj["audio"])
end
