function read_audio_volume_config()
    AUDIO_BGM_VOLUME = nil
    AUDIO_SFX_VOLUME = nil
    local chunk = love.filesystem.load('audio_config.lua')
    if chunk then
        chunk()
        if AUDIO_BGM_VOLUME == nil then
            AUDIO_BGM_VOLUME = 5
            AUDIO_SFX_VOLUME = 5
        end
    else
        AUDIO_BGM_VOLUME = 5
        AUDIO_SFX_VOLUME = 5
        write_audio_volume_config()
    end
end
function write_audio_volume_config()
    local chunk =
    [[ AUDIO_BGM_VOLUME = ]]..AUDIO_BGM_VOLUME.."\n"..
    [[ AUDIO_SFX_VOLUME = ]]..AUDIO_SFX_VOLUME..[[ ]]
    love.filesystem.write('audio_config.lua',chunk)
end
-- function update_audio_bgm_volume(src)
--     src:setVolume(AUDIO_BGM_VOLUME/10)
-- end
-- function update_audio_sfx_volume(src)
--     src:setVolume(AUDIO_SFX_VOLUME/10)
-- end
function update_audio_bgm_volume(obj)
    obj["audio"]:setVolume(obj[1]*AUDIO_BGM_VOLUME/10)
end
function update_audio_sfx_volume(obj)
    obj["audio"]:setVolume(obj[1]*AUDIO_SFX_VOLUME/10)
end
function play_audio_obj(obj)
    love.audio.stop(obj["audio"])
    love.audio.play(obj["audio"])
end
function stop_audio_obj(obj)
    love.audio.stop(obj["audio"])
end