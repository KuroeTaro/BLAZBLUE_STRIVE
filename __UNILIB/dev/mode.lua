-- 开发者模式: 所有"只有开发者模式才需要"的启动/每帧逻辑都集中在这里
-- 约定:
--   1. 本文件只在 DEV_MODE 为 true 时被 main.lua require
--   2. 对外入口一律 DEV_ 前缀; main.lua 只在 DEV_MODE 判定内调用
--   3. 具体某个模式要不要跑什么, 由 MODE_UPDATE / MODE 表决定, main 里不再写 if 链
-- 每帧: 按 GAME_MODE 跑对应模式的开发者逻辑
-- 启动时: 测试类环境变量 -> GAME_MODE(一次性决定, 之后只读)
local TEST_ENV = {
    { env = "NETWORK_SELFTEST",    mode = 5, flag = "NETWORK_SELF_TEST_MODE" },
    { env = "NETWORK_VFX_TEST",    mode = 5, flag = "NETWORK_VFX_TEST_MODE" },
    { env = "NETWORK_ONLINE_TEST", mode = 3, flag = "NETWORK_ONLINE_TEST_MODE" },
    { env = "NETWORK_OFFLINE_TEST",  mode = 0, flag = "NETWORK_LOCAL_TEST_MODE" },
    { env = "NETWORK_OFFLINE_MATCH_TEST", mode = 1, flag = "NETWORK_OFFLINE_MATCH_TEST_MODE" },
}
function DEV_udp_test_case_run()
    if os.getenv("NETWORK_UDP_TEST") ~= "1" then
        return false
    end
    local udptest = require("__UNILIB.dev.case_test.udptest")
    local ok = udptest.run()
    local ok2 = udptest.session()
    print((ok and ok2) and "[udp test] ALL PASS" or "[udp test] FAILED")
    love.event.quit((ok and ok2) and 0 or 1)
    return true
end
-- 用例测试: NETWORK_UDP_TEST=1 时跑 UDP 传输/会话自检, 跑完直接退出
local MODE_UPDATE = {
    -- 本地训练 + DEV_MODE = 开发者手动测试: 挂 manual_test 的全套调试功能
    [GAME_MODE_OFFLINE_TRAINING] = function()
        DEV_debug_game_scene_set_update()
    end,
    -- 开发者用例测试: 小键盘 - 手动退出(区分人为关闭/异常退出)
    [GAME_MODE_DEV_CASE] = function()
        if love.keyboard.isDown("kp-") then
            if type(UNI_LIB.simulation.dump_input_trace) == "function" then
                UNI_LIB.simulation.dump_input_trace()
            end
            love.event.quit()
        end
    end,
}
-- 返回 true 表示这是"测试/自检"启动, 需要跳过片头直接进 game_scene
function DEV_mode_boot_select()
    local selected = nil
    for _,item in ipairs(TEST_ENV) do
        local on = os.getenv(item.env) == "1"
        _G[item.flag] = on
        if on and selected == nil then
            selected = item
        end
    end
    if selected == nil then
        return false
    end
    GAME_MODE = selected.mode
    CHAR_SELECT_LR["L"] = 4
    CHAR_SELECT_LR["R"] = 4
    DEV_DEBUG_TRAINNING_TOGGLE = false
    if selected.flag == "NETWORK_ONLINE_TEST_MODE" then
        io.stdout:setvbuf("no")
    end
    return true
end
function DEV_mode_update()
    local fn = MODE_UPDATE[GAME_MODE]
    if fn ~= nil then
        fn()
    end
end