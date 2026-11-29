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
-- 回滚重新模拟期间会把同一帧的命中/状态逻辑再跑一次,但这不是"真的又发生了一次",
-- 玩家只应该听到一次声音;真正第一次(非重算)跑到这一帧时ROLLBACK_RESIMULATING是false,
-- 声音已经在那次播放过了,重新模拟时直接跳过即可。
function play_obj_audio(obj)
    if ROLLBACK_RESIMULATING then
        return
    end
    love.audio.stop(obj["audio"])
    love.audio.play(obj["audio"])
end
function stop_obj_audio(obj)
    love.audio.stop(obj["audio"])
end