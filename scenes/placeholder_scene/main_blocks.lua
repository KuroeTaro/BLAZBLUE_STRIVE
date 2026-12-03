-- 占位场景主循环: 没有仿真/没有状态机
-- 开发者模式下: 小键盘 0..6 直接以对应 GAME_MODE 进 game_scene; 小键盘 - 退出
local GAME_MODE_KEY = {
    [0] = "kp0", [1] = "kp1", [2] = "kp2", [3] = "kp3",
    [4] = "kp4", [5] = "kp5", [6] = "kp6",
}

local function placeholder_scene_enter_game_scene(mode)
    GAME_MODE = mode
    CHAR_SELECT_LR["L"] = 4
    CHAR_SELECT_LR["R"] = 4
    load_game_scene_prep()
    load_scene_prep_routine()
end

function update_placeholder_scene_main()
    if not DEV_MODE then
        return
    end
    for mode = 0,6 do
        if love.keyboard.isDown(GAME_MODE_KEY[mode]) then
            placeholder_scene_enter_game_scene(mode)
            return
        end
    end
    if love.keyboard.isDown("kp-") then
        love.event.quit()
    end
end
