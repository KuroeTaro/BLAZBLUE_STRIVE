-- 本地回滚校验: 单进程跑仿真, 双方都用 fuzz 输入, 每帧回滚 k 帧再用同样输入重算, 比较前后全量状态
-- 不走 UDP, 结果只取决于快照/恢复是否完整
-- 触发: DEV_MODE=1 NETWORK_ROLLBACK_TEST=1
--   可选: NETWORK_VERIFY_ROLLBACK=3(回滚深度) NETWORK_UDP_FUZZ_FRAMES=3000(帧数)
--         NETWORK_UDP_FUZZ_SEED=0 NETWORK_SNAPSHOT_MODE=legacy|graph
-- 退出码: 0 = 全部一致, 1 = 有不一致, 2 = 运行时错误
local boot
local orig_core = nil
local in_step = false
local done = false
local function finish(code)
    if done then
        return
    end
    done = true
    local fail = UNI_LIB.match.verify_summary()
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
    print(string.format("[rollback test] boot ok mode=%s depth=%d frames=%d seed=%d",
        tostring(opts.snapshot_mode), opts.verify_rollback, opts.fuzz_frames, opts.fuzz_seed or 0))
end
return { boot = boot }
