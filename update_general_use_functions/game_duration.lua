function read_game_duration()
    GAME_DURATION = nil
    local chunk = love.filesystem.load('game_duration_record.lua')
    if chunk then
        chunk()
        if GAME_DURATION == nil then
            GAME_DURATION = {0,0,0,0,0,0}
            CTO_COUNT = 0
            write_game_duration_record()
        end
    else
        GAME_DURATION = {0,0,0,0,0,0}
        CTO_COUNT = 0
        write_game_duration_record()
    end
end
function write_game_duration_record()
    local chunk = "GAME_DURATION = "..
    "{" ..table.concat(GAME_DURATION,",").."}" ..
    "\n"..
    "CTO_COUNT = ".. CTO_COUNT.. "" ..
    "\n".. ""
    love.filesystem.write('game_duration_record.lua',chunk)
end
function update_record_game_duration()
    if FRAMES_DRAWN >= 60 then
        FRAMES_DRAWN = 0
        GAME_DURATION[6] = GAME_DURATION[6] + 1 -- 秒
    end
    if GAME_DURATION[6] >= 10 then
        GAME_DURATION[6] = 0
        GAME_DURATION[5] = GAME_DURATION[5] + 1 -- 10秒
    end
    if GAME_DURATION[5] >= 6 then
        GAME_DURATION[5] = 0
        GAME_DURATION[4] = GAME_DURATION[4] + 1 -- 分
    end
    if GAME_DURATION[4] >= 10 then
        GAME_DURATION[4] = 0
        GAME_DURATION[3] = GAME_DURATION[3] + 1 -- 10分
    end
    if GAME_DURATION[3] >= 6 then
        GAME_DURATION[3] = 0
        GAME_DURATION[2] = GAME_DURATION[2] + 1 -- 时
    end
    if GAME_DURATION[2] >= 10 then
        GAME_DURATION[2] = 0
        GAME_DURATION[1] = GAME_DURATION[1] + 1 -- 10时
    end
    if GAME_DURATION[1] >= 10 then
        GAME_DURATION[1] = 0
        GAME_DURATION[2] = 0
        GAME_DURATION[3] = 0
        GAME_DURATION[4] = 0
        GAME_DURATION[5] = 0
        GAME_DURATION[6] = 0
        CTO_COUNT = CTO_COUNT + 1
    end
end
function modify_quit_game_reocrd()
    function love.quit()
        write_game_duration_record()
        -- 联机同步调试日志(见rollback_debug_log.lua):把还没越过回滚阈值、一直留在
        -- 内存里的最后几帧也落盘,不然关窗口的瞬间这些数据会直接丢失
        if rollback_debug_log_flush_all then
            rollback_debug_log_flush_all()
        end
        -- 网络层诊断日志(见rollback_netlog.lua):同样把缓冲区里剩下的行落盘,
        -- 否则关窗口瞬间内存里攒着没写的那部分诊断记录会直接丢失
        if rollback_netlog_flush_all then
            rollback_netlog_flush_all()
        end
        return false
    end
end
