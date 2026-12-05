local function debug_set_pause()
    local switch =
    {
        ["Released"] = function()
            if love.keyboard.isDown("f1") or test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"]) then
                if not DEV_DEBUG_PAUSE then
                    DEV_DEBUG_PAUSE = true
                else
                    DEV_DEBUG_PAUSE = false
                end
                DEV_DEBUG_PAUSE_STATE = "Pressing"
            end
        end,
        ["Releasing"] = function()
            if love.keyboard.isDown("f1") or test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"]) then
                DEV_DEBUG_PAUSE_STATE = "Pressing"
            else
                DEV_DEBUG_PAUSE_STATE = "Released"
            end
        end,
        ["Pressing"] = function()
            if love.keyboard.isDown("f1") or test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"]) then
                DEV_DEBUG_PAUSE_STATE = "Holding"
            else
                DEV_DEBUG_PAUSE_STATE = "Releasing"
            end
        end,
        ["Holding"] = function()
            if (not love.keyboard.isDown("f1")) or
            (not test_input_sys_press(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["back"])) then
                DEV_DEBUG_PAUSE_STATE = "Releasing"
            end
        end
    }
    local this_function = switch[DEV_DEBUG_PAUSE_STATE]
    if this_function then this_function() end
end
local function debug_set_show_info()
    local switch =
    {
        ["Released"] = function()
            if love.keyboard.isDown("f2") then
                DEV_DEBUG_INFO_SHOWS_STATE = "Pressing"
                if not DEV_DEBUG_INFO_SHOWS then
                    DEV_DEBUG_INFO_SHOWS = true
                else
                    DEV_DEBUG_INFO_SHOWS = false
                end
            end
        end,
        ["Releasing"] = function()
            if love.keyboard.isDown("f2") then
                DEV_DEBUG_INFO_SHOWS_STATE = "Pressing"
            else
                DEV_DEBUG_INFO_SHOWS_STATE = "Released"
            end
        end,
        ["Pressing"] = function()
            if love.keyboard.isDown("f2") then
                DEV_DEBUG_INFO_SHOWS_STATE = "Holding"
            else
                DEV_DEBUG_INFO_SHOWS_STATE = "Releasing"
            end
        end,
        ["Holding"] = function()
            if not love.keyboard.isDown("f2") then
                DEV_DEBUG_INFO_SHOWS_STATE = "Releasing"
            end
        end
    }
    local this_function = switch[DEV_DEBUG_INFO_SHOWS_STATE]
    if this_function then this_function() end
end
-- 开发者模式每帧入口(只有 DEV_MODE 时被 main 调用)
function DEV_debug_global_update()
    debug_set_pause()
    debug_set_show_info()
end