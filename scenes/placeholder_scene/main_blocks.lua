-- 占位场景主循环: 场景本身没有仿真
-- 它用来单独开发可以挂在 current_update_block 上的流程(回合结束/对局结算/过场):
--   1. 在 scenes/placeholder_scene/blocks/ 下新建 <名字>.lua, 实现 preset/update/draw
--   2. 把名字加进 block.lua 的 BLOCKS 表
--   3. 占位场景里 kp+ / kp* 切换 block 调, 做完后把 block 移成正式 update_block
-- 正常玩家不会进入这里, 所以所有逻辑只在 UNILIB._global.DEV_MODE 生效
local GAME_MODE_KEY = {
    [0] = "kp0", [1] = "kp1", [2] = "kp2", [3] = "kp3",
    [4] = "kp4", [5] = "kp5",
}

local function placeholder_scene_enter_game_scene(mode)
    UNILIB._global.GAME_MODE = mode
    -- kp2 / kp3 进联机模式: 打开联机总开关(没设 NETWORK_UDP_PEER 会在建会话时报错)
    UNILIB._global.MATCH.NETWORK_OPTIONS.enabled = (mode == UNILIB._global.GAME_MODE_ONLINE_MATCH
        or mode == UNILIB._global.GAME_MODE_ONLINE_TRAINING)
    UNILIB._global.CHAR_SELECT_LR["L"] = 4
    UNILIB._global.CHAR_SELECT_LR["R"] = 4
    load_game_scene_prep()
    load_scene_prep_routine()
end

function update_placeholder_scene_main()
    if not UNILIB._global.DEV_MODE then
        return
    end
    -- kp0..kp5: 以对应 UNILIB._global.GAME_MODE 进 game_scene
    for mode = 0,5 do
        if love.keyboard.isDown(GAME_MODE_KEY[mode]) then
            placeholder_scene_enter_game_scene(mode)
            return
        end
    end
    -- kp+ / kp*: 切换到下一个 / 上一个 block
    if love.keyboard.isDown("kp+") then
        DEV_placeholder_block_next()
    elseif love.keyboard.isDown("kp*") then
        DEV_placeholder_block_prev()
    end
    if love.keyboard.isDown("kp-") then
        love.event.quit()
        return
    end
    DEV_placeholder_block_update()
end
