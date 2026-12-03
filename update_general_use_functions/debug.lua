-- 开发者模式每帧入口(只有 DEV_MODE 时被 main 调用)
function DEV_debug_global_update()
    debug_set_pause()
    debug_set_show_info()
end
function debug_set_pause()
    local switch =
    {
        ["Released"] = function()
            if love.keyboard.isDown("f1") or test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"]) then
                if not DEBUG_PAUSE then
                    DEBUG_PAUSE = true
                else
                    DEBUG_PAUSE = false
                end
                DEBUG_PAUSE_STATE = "Pressing"
            end
        end,
        ["Releasing"] = function()
            if love.keyboard.isDown("f1") or test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"]) then
                DEBUG_PAUSE_STATE = "Pressing"
            else
                DEBUG_PAUSE_STATE = "Released"
            end
        end,
        ["Pressing"] = function()
            if love.keyboard.isDown("f1") or test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"]) then
                DEBUG_PAUSE_STATE = "Holding"
            else
                DEBUG_PAUSE_STATE = "Releasing"
            end
        end,
        ["Holding"] = function()
            if (not love.keyboard.isDown("f1")) or
            (not test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"])) then
                DEBUG_PAUSE_STATE = "Releasing"
            end
        end
    }
    local this_function = switch[DEBUG_PAUSE_STATE]
    if this_function then this_function() end
end
function debug_set_show_info()
    local switch =
    {
        ["Released"] = function()
            if love.keyboard.isDown("f2") then
                DEBUG_INFO_SHOWS_STATE = "Pressing"
                if not DEBUG_INFO_SHOWS then
                    DEBUG_INFO_SHOWS = true
                else
                    DEBUG_INFO_SHOWS = false
                end
            end
        end,
        ["Releasing"] = function()
            if love.keyboard.isDown("f2") then
                DEBUG_INFO_SHOWS_STATE = "Pressing"
            else
                DEBUG_INFO_SHOWS_STATE = "Released"
            end
        end,
        ["Pressing"] = function()
            if love.keyboard.isDown("f2") then
                DEBUG_INFO_SHOWS_STATE = "Holding"
            else
                DEBUG_INFO_SHOWS_STATE = "Releasing"
            end
        end,
        ["Holding"] = function()
            if not love.keyboard.isDown("f2") then
                DEBUG_INFO_SHOWS_STATE = "Releasing"
            end
        end
    }
    local this_function = switch[DEBUG_INFO_SHOWS_STATE]
    if this_function then this_function() end
end