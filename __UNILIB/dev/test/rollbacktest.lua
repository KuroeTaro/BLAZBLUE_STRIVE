-- 本地回滚校验: 单进程跑仿真, 双方都用 fuzz 输入, 每帧回滚 k 帧再用同样输入重算, 比较前后全量状态
-- 不走 UDP, 结果只取决于快照/恢复是否完整
-- 触发: DEV_MODE=1 NETWORK_ROLLBACK_TEST=1
--   可选: NETWORK_VERIFY_ROLLBACK=3(回滚深度) NETWORK_UDP_FUZZ_FRAMES=3000(帧数)
--         NETWORK_UDP_FUZZ_SEED=0
--         NETWORK_WALLBREAK_EVERY=300(每 300 帧强制碎一次墙, 0 = 不碎)
--         NETWORK_REFILL_EVERY=120(每 120 帧把双方热量 / OD 槽加满, 让 fuzz 能打出 UA / OD; 0 = 不加)
-- 退出码: 0 = 全部一致, 1 = 有不一致, 2 = 运行时错误
local boot
local orig_core = nil
local in_step = false
local done = false
local wallbreak_every = tonumber(os.getenv("NETWORK_WALLBREAK_EVERY") or "") or 0
local wallbreak_count = 0
local refill_every = tonumber(os.getenv("NETWORK_REFILL_EVERY") or "") or 0
-- 加满资源: 同样在仿真帧内部按帧号执行, 原始推进和回滚重算结果一致
local function maybe_refill()
    if refill_every <= 0 then
        return
    end
    local frame = UNILIB._global.SIMULATION.frame
    if frame % refill_every ~= 0 then
        return
    end
    for _,char in ipairs({obj_char_game_scene_char_LP,obj_char_game_scene_char_RP}) do
        char["heat_gauge"][1] = char["heat_gauge"][2]
        if char["overdrive_gauge"][3] ~= "on" then
            char["overdrive_gauge"][1] = char["overdrive_gauge"][2]
        end
    end
end
-- 强制碎墙: 在仿真帧内部按帧号触发(原始推进和回滚重算都会走到这里, 结果确定)
-- 奇数次 L 打 R 碎右墙, 偶数次 R 打 L 碎左墙
local function maybe_wallbreak()
    if wallbreak_every <= 0 then
        return
    end
    local frame = UNILIB._global.SIMULATION.frame
    if frame < wallbreak_every or frame % wallbreak_every ~= 0 then
        return
    end
    local stage = obj_stage_game_scene_main
    if stage == nil or stage["state"] == "wallbreak"
    or #stage["wallbreak_active_application_table"] > 0 then
        return
    end
    local k = frame / wallbreak_every
    local L = obj_char_game_scene_char_LP
    local R = obj_char_game_scene_char_RP
    if k % 2 == 1 then
        common_game_scene_apply_wallbreak(L,R,1)
    else
        common_game_scene_apply_wallbreak(R,L,-1)
    end
    if not UNILIB._global.SIMULATION.resimulating then
        wallbreak_count = wallbreak_count + 1
        print(string.format("[rollback test] wallbreak #%d at frame %d (%s)",
            wallbreak_count, frame, (k % 2 == 1) and "L->R right wall" or "R->L left wall"))
    end
end
local function finish(code)
    if done then
        return
    end
    done = true
    local fail = UNI_LIB.match.verify_summary()
    if wallbreak_every > 0 then
        print(string.format("[rollback test] wallbreaks=%d", wallbreak_count))
        if wallbreak_count == 0 and code == nil then
            code = 1
        end
    end
    if code == nil then
        code = (fail > 0) and 1 or 0
    end
    print(string.format("[rollback test] %s exit=%d", (code == 0) and "PASS" or "FAIL", code))
    love.event.quit(code)
end
local function step()
    local opts = UNILIB._global.MATCH.NETWORK_OPTIONS
    local f = UNILIB._global.SIMULATION.frame + 1
    -- 对手同样用 fuzz(本地这一侧由 network_step 自己采样)
    UNI_LIB.match.simulation.input.sample_local("R",f)
    UNI_LIB.match.step()
    if UNILIB._global.SIMULATION.frame % 600 == 0 then
        print(string.format("[rollback test] frame=%d verified=%d fail=%d",
            UNILIB._global.SIMULATION.frame,
            UNILIB._global.NETWORK.verify_count or 0, UNILIB._global.NETWORK.verify_fail or 0))
    end
    if UNILIB._global.SIMULATION.frame >= opts.fuzz_frames then
        finish(nil)
    end
end
function boot()
    local opts = UNILIB._global.MATCH.NETWORK_OPTIONS
    opts.fuzz = true
    if (opts.verify_rollback or 0) <= 0 then
        opts.verify_rollback = 3
    end
    if (opts.fuzz_frames or 0) <= 0 then
        opts.fuzz_frames = 3000
    end
    UNI_LIB.match.enable(false)
    UNILIB._global.NETWORK.online = false
    UNILIB._global.SIMULATION.local_side = "L"
    UNILIB._global.NETWORK.max_snapshot = math.max(UNILIB._global.NETWORK.max_snapshot or 10,opts.verify_rollback + 4)
    DEV_DEBUG_TRAINNING_TOGGLE = false
    if orig_core == nil then
        orig_core = update_game_scene_core
        if type(orig_core) ~= "function" then
            print("[rollback test] update_game_scene_core 未定义")
            love.event.quit(2)
            return
        end
        -- 场景照常调用 update_game_scene_core; 这里把它换成"推进一帧回滚仿真"
        -- network_step / 重算内部再调用时(in_step)直接走原函数
        update_game_scene_core = function()
            if in_step then
                maybe_refill()
                maybe_wallbreak()
                return orig_core()
            end
            if done then
                return
            end
            in_step = true
            local ok,err = xpcall(step,debug.traceback)
            in_step = false
            if not ok then
                print("[rollback test] ERROR " .. tostring(err))
                finish(2)
            end
        end
    end
    print(string.format("[rollback test] boot ok depth=%d frames=%d seed=%d wallbreak_every=%d refill_every=%d",
        opts.verify_rollback, opts.fuzz_frames, opts.fuzz_seed or 0, wallbreak_every, refill_every))
end
return { boot = boot }
