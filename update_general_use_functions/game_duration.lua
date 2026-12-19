function read_game_duration()
    GAME_DURATION_TIME = nil
    local chunk = love.filesystem.load('game_duration_record.lua')
    if chunk then
        chunk()
        if GAME_DURATION_TIME == nil then
            GAME_DURATION_TIME = {0,0,0,0,0,0}
            GAME_DURATION_CTO_COUNT = 0
            write_game_duration_record()
        end
    else
        GAME_DURATION_TIME = {0,0,0,0,0,0}
        GAME_DURATION_CTO_COUNT = 0
        write_game_duration_record()
    end
end
function write_game_duration_record()
    local chunk = "GAME_DURATION_TIME = "..
    "{" ..table.concat(GAME_DURATION_TIME,",").."}" ..
    "\n"..
    "GAME_DURATION_CTO_COUNT = ".. GAME_DURATION_CTO_COUNT.. "" ..
    "\n".. ""
    love.filesystem.write('game_duration_record.lua',chunk)
end
function update_record_game_duration()
    if FRAMES_DRAWN >= 60 then
        FRAMES_DRAWN = 0
        GAME_DURATION_TIME[6] = GAME_DURATION_TIME[6] + 1 -- 秒
    end
    if GAME_DURATION_TIME[6] >= 10 then
        GAME_DURATION_TIME[6] = 0
        GAME_DURATION_TIME[5] = GAME_DURATION_TIME[5] + 1 -- 10秒
    end
    if GAME_DURATION_TIME[5] >= 6 then
        GAME_DURATION_TIME[5] = 0
        GAME_DURATION_TIME[4] = GAME_DURATION_TIME[4] + 1 -- 分
    end
    if GAME_DURATION_TIME[4] >= 10 then
        GAME_DURATION_TIME[4] = 0
        GAME_DURATION_TIME[3] = GAME_DURATION_TIME[3] + 1 -- 10分
    end
    if GAME_DURATION_TIME[3] >= 6 then
        GAME_DURATION_TIME[3] = 0
        GAME_DURATION_TIME[2] = GAME_DURATION_TIME[2] + 1 -- 时
    end
    if GAME_DURATION_TIME[2] >= 10 then
        GAME_DURATION_TIME[2] = 0
        GAME_DURATION_TIME[1] = GAME_DURATION_TIME[1] + 1 -- 10时
    end
    if GAME_DURATION_TIME[1] >= 10 then
        GAME_DURATION_TIME[1] = 0
        GAME_DURATION_TIME[2] = 0
        GAME_DURATION_TIME[3] = 0
        GAME_DURATION_TIME[4] = 0
        GAME_DURATION_TIME[5] = 0
        GAME_DURATION_TIME[6] = 0
        GAME_DURATION_CTO_COUNT = GAME_DURATION_CTO_COUNT + 1
    end
end
function modify_quit_game_reocrd()
    function love.quit()
        write_game_duration_record()
        return false
    end
end