-- 开发者模式: 所有"只有开发者模式才需要"的启动/每帧逻辑都集中在这里
-- 约定:
--   1. 本文件只在 UNILIB._global.DEV_MODE 为 true 时被 main.lua require
--   2. 对外入口一律 DEV_ 前缀; main.lua 只在 UNILIB._global.DEV_MODE 判定内调用
--   3. 具体某个模式要不要跑什么, 由 MODE_UPDATE / TEST_ENV 表决定, main 里不再写 if 链
local TEST_DEFAULT
local TEST_ENV
local TEST_TRACE
local TEST_TRACE_MAX
local MODE_UPDATE
local active_tests
local boot_select
local boot_tests
local test_char_id
local test_stage_name
local install_test_errorhandler
local test_reticle_line
local test_owns_exit
local test_owns_input
local test_takeover
local test_trace_push
local udp_case_run
local update
-- 返回 true 表示这是"测试/自检"启动, 需要跳过片头直接进 game_scene
function boot_select()
    local selected = nil
    for _,item in ipairs(TEST_ENV) do
        local on = os.getenv(item.env) == "1"
        if item.flag ~= nil then
            UNILIB._global.DEV_TEST[item.flag] = on
        end
        if on and selected == nil then
            selected = item
        end
    end
    if selected == nil then
        return false
    end
    UNILIB._global.GAME_MODE = selected.mode
    UNILIB._global.MATCH.NETWORK_OPTIONS.enabled = (selected.net == true)
    -- 自动测试(开着任何测试模块, 或者 fuzz)崩溃时直接退出, 不要停在 LOVE 的错误画面上等人关窗口
    if #active_tests() > 0 or UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz then
        install_test_errorhandler()
    end
    -- 测试用角色 / 关卡: NETWORK_TEST_LP / NETWORK_TEST_RP(角色编号) / NETWORK_TEST_STAGE(关卡名), 不设就用 TEST_DEFAULT
    UNILIB._global.CHAR_SELECT_LR["L"] = test_char_id("NETWORK_TEST_LP")
    UNILIB._global.CHAR_SELECT_LR["R"] = test_char_id("NETWORK_TEST_RP")
    UNILIB._global.STAGE_SELECT = test_stage_name()
    print(string.format("[test] LP=%d(%s) RP=%d(%s) stage=%s",
        UNILIB._global.CHAR_SELECT_LR["L"], UNILIB._global.CHAR_ID_TO_NAME[UNILIB._global.CHAR_SELECT_LR["L"]],
        UNILIB._global.CHAR_SELECT_LR["R"], UNILIB._global.CHAR_ID_TO_NAME[UNILIB._global.CHAR_SELECT_LR["R"]],
        UNILIB._global.STAGE_SELECT))
    DEV_DEBUG_TRAINNING_TOGGLE = false
    return true
end
-- 测试启动时没有设置角色 / 关卡环境变量时用的值
TEST_DEFAULT = {char_id = 4, stage = "alpha"}
-- 读测试用角色编号: 不是 1..#CHAR_ID_TO_NAME 的数字, 或者这个角色还没有实现(没有 left.lua), 直接报错
function test_char_id(env)
    local raw = os.getenv(env)
    if raw == nil or raw == "" then
        return TEST_DEFAULT.char_id
    end
    local id = tonumber(raw)
    local name = id and UNILIB._global.CHAR_ID_TO_NAME[id]
    if name == nil then
        error(string.format("[test] %s=%s 不是有效的角色编号(1-%d)", env, raw, #UNILIB._global.CHAR_ID_TO_NAME))
    end
    if love.filesystem.getInfo("scenes/game_scene/characters/" .. name .. "/left.lua") == nil then
        error(string.format("[test] %s=%s(%s) 这个角色还没有实现", env, raw, name))
    end
    return id
end
-- 读测试用关卡名: 关卡文件不存在直接报错
function test_stage_name()
    local name = os.getenv("NETWORK_TEST_STAGE")
    if name == nil or name == "" then
        return TEST_DEFAULT.stage
    end
    if love.filesystem.getInfo("scenes/game_scene/stage/" .. name .. ".lua") == nil then
        error(string.format("[test] NETWORK_TEST_STAGE=%s 这个关卡不存在(scenes/game_scene/stage/%s.lua)", name, name))
    end
    return name
end
function install_test_errorhandler()
    love.errorhandler = function(msg)
        -- 自定义 errorhandler 之后 LOVE 不会再打印报错, 这里自己打印报错和调用栈
        print("[diag] Error: " .. tostring(msg))
        print("[diag] " .. debug.traceback("", 2))
        print("[diag] frame=" .. tostring(UNILIB._global.SIMULATION and UNILIB._global.SIMULATION.frame)
            .. " resimulating=" .. tostring(UNILIB._global.SIMULATION and UNILIB._global.SIMULATION.resimulating))
        print("[diag] " .. test_reticle_line("LP",obj_char_game_scene_char_LP))
        print("[diag] " .. test_reticle_line("RP",obj_char_game_scene_char_RP))
        for i = 1,#TEST_TRACE do
            print("[diag-trace] " .. TEST_TRACE[i])
        end
        io.stdout:flush()
        os.exit(3)
    end
end
-- 每帧: 按 UNILIB._global.GAME_MODE 跑对应模式的开发者逻辑
MODE_UPDATE = {
    -- 本地训练 + UNILIB._global.DEV_MODE = 开发者手动测试: 挂训练模式的全套调试功能(DEV_debug_game_scene_set_update)
    [UNILIB._global.GAME_MODE_OFFLINE_TRAINING] = function()
        DEV_debug_game_scene_set_update()
    end,
    -- 开发者用例测试: 小键盘 - 手动退出(区分人为关闭/异常退出)
    [UNILIB._global.GAME_MODE_DEV_CASE] = function()
        if love.keyboard.isDown("kp-") then
            UNILIB.match.simulation.input.dump_input_trace()
            love.event.quit()
        end
    end,
}
-- 启动时: 测试类环境变量 -> UNILIB._global.GAME_MODE(一次性决定, 之后只读)
TEST_ENV = {
    -- flag: 写到 UNILIB._global.DEV_TEST 的 key(没有 flag 的只决定 GAME_MODE)
    -- net: true = 打开联机总开关 NETWORK_OPTIONS.enabled(要同时设置 NETWORK_UDP_PEER / BIND / SIDE)
    { env = "NETWORK_VFX_TEST",    mode = 5, flag = "vfxtest" },
    { env = "NETWORK_ROLLBACK_TEST", mode = 5, flag = "rollbacktest" },
    { env = "NETWORK_ONLINE_TEST", mode = 3, net = true },
    { env = "NETWORK_OFFLINE_TEST",  mode = 0 },
}
-- 自动测试(本地回滚测试 / 联机 fuzz)的崩溃处理:
--   默认的 LOVE 错误画面会一直等人关窗口, 批量测试里表现成"卡住 900s 被强制结束".
--   这里打印准星 / 角色状态和最近几十帧的轨迹, 然后直接退出(退出码 3).
function test_reticle_line(tag,obj)
    if type(obj) ~= "table" then
        return tag .. " nil"
    end
    local slots = {}
    local tbl = obj["shot_sys_reticle_animation_table"] or {}
    for i = 1,2 do
        local a = tbl[i]
        if type(a) == "table" then
            slots[#slots + 1] = string.format("[%d]=%s/len%s",i,tostring(a["prop_f"]),tostring(a["anim_length"]))
        else
            slots[#slots + 1] = string.format("[%d]=nil",i)
        end
    end
    local r = obj["shot_sys_reticle"] or {}
    return string.format("%s state=%s shot=%s reticle=%s sheet=%s [8]=%s f=%s f_4=%s f_8=%s %s",
        tag,tostring(obj["state"]),tostring(obj["shot_sys_state"]),tostring(obj["shot_sys_reticle_state"]),
        tostring(obj["shot_sys_reticle_sprite_sheet"]),tostring(r[8]),tostring(obj["shot_sys_reticle_f"]),
        tostring(obj["shot_sys_reticle_f_4"]),tostring(obj["shot_sys_reticle_f_8"]),table.concat(slots," "))
end
TEST_TRACE = {}
TEST_TRACE_MAX = 40
-- 每个仿真帧调用一次(只记原始推进, 重算不记)
function test_trace_push()
    if UNILIB._global.SIMULATION.resimulating then
        return
    end
    local f = UNILIB._global.SIMULATION.frame
    TEST_TRACE[#TEST_TRACE + 1] = string.format("f=%d | %s | %s",f,
        test_reticle_line("LP",obj_char_game_scene_char_LP),test_reticle_line("RP",obj_char_game_scene_char_RP))
    while #TEST_TRACE > TEST_TRACE_MAX do
        table.remove(TEST_TRACE,1)
    end
end
-- 测试分发: 开着的测试 = TEST_ENV 里有 flag 且 DEV_TEST[flag] 为 true 的项, 模块是 UNILIB.dev.test[flag]
-- 测试模块的接口约定:
--   boot()            进 game_scene 时(match/main.lua 的 network_scene_preset)调用, 必须有
--   should_takeover() 返回 true 时本帧由 update() 推进, 不走 current_update_block(可选)
--   update()          接管时每帧调用(有 should_takeover 就必须有)
--   owns_exit         true = 测试自己决定什么时候退出和退出码, fuzz 跑满帧数时不替它退出(可选)
--   owns_input        true = 输入全部来自 fuzz, 仿真外不读键盘 / 不推进输入状态机(回滚重算时不会重放那一步)(可选)
function active_tests()
    local res = {}
    for _,item in ipairs(TEST_ENV) do
        if item.flag ~= nil and UNILIB._global.DEV_TEST[item.flag] then
            local test = UNILIB.dev.test[item.flag]
            if test == nil then
                error("[test] DEV_TEST." .. item.flag .. " 打开了, 但 UNILIB.dev.test 里没有这个模块")
            end
            res[#res + 1] = test
        end
    end
    return res
end
function boot_tests()
    for _,test in ipairs(active_tests()) do
        test.boot()
    end
end
-- 本帧要接管 update 的测试(没有就返回 nil)
function test_takeover()
    for _,test in ipairs(active_tests()) do
        if test.should_takeover ~= nil and test.should_takeover() then
            return test
        end
    end
    return nil
end
-- 本帧仿真外要不要跳过键盘输入: 有测试接管, 或者开着的测试自己负责输入
function test_owns_input(takeover)
    if takeover ~= nil then
        return true
    end
    for _,test in ipairs(active_tests()) do
        if test.owns_input then
            return true
        end
    end
    return false
end
-- fuzz 跑满帧数时要不要让开着的测试自己退出(见 match_hooks.lua 的 after_core)
function test_owns_exit()
    for _,test in ipairs(active_tests()) do
        if test.owns_exit then
            return true
        end
    end
    return false
end
function udp_case_run()
    -- 用例测试: NETWORK_UDP_TEST=1 时跑 UDP 传输/会话自检, 跑完直接退出
    if os.getenv("NETWORK_UDP_TEST") ~= "1" then
        return false
    end
    local udptest = require("__UNILIB.dev.test.udptest")
    local ok = udptest.run()
    local ok2 = udptest.session()
    print((ok and ok2) and "[udp test] ALL PASS" or "[udp test] FAILED")
    love.event.quit((ok and ok2) and 0 or 1)
    return true
end
function update()
    local fn = MODE_UPDATE[UNILIB._global.GAME_MODE]
    if fn ~= nil then
        fn()
    end
end
return {
    boot_select = boot_select,
    boot_tests = boot_tests,
    test_owns_exit = test_owns_exit,
    test_owns_input = test_owns_input,
    test_takeover = test_takeover,
    test_trace_push = test_trace_push,
    udp_case_run = udp_case_run,
    update = update,
}