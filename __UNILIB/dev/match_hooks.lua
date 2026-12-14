-- match/main.lua 留给开发者的钩子(只在 UNILIB._global.DEV_MODE 下由 match/main.lua 调用, 发行模式不加载)
-- 测试专用的逻辑都放在这里, match/main.lua 只保留联机 / 回滚本身:
--   before_core(frame)    仿真帧开始前: desync 注入(原始推进和回滚重算都会调用)
--   after_core(frame)     仿真帧结束后: 测试轨迹 / 第 1 帧打印控制器 / fuzz 跑满帧数退出
--   after_snapshot(frame) 快照生成后: 第 1 帧打印快照体量 / 回滚校验
--   handshake_wait(now)   握手还没完成时: fuzz 握手超时退出
--   verify_summary()      回滚校验汇总(rollbacktest 结束时调用), 返回失败帧数
local HANDSHAKE_TIMEOUT
local after_core
local after_snapshot
local before_core
local fuzz_finish
local handshake_wait
local verify_presync
local verify_rollback
local verify_summary
local verify_trace
function after_core(frame)
    local opts = UNILIB._global.MATCH.NETWORK_OPTIONS
    if opts.fuzz then
        UNILIB.dev.mode.test_trace_push()
    end
    if frame == 1 then
        local function ctrl_name(side)
            local c = INPUT_SYS_CURRENT_CONTROLLER[side]
            return c and tostring(c[1]) or "nil"
        end
        -- analyze_batch.ps1 用 "[network] input match=" 这一行判断对局已经开始, 改格式要同步改那边
        print(string.format("[network] input match=%s local=%s controllerL=%s controllerR=%s",
            tostring(UNILIB._global.SIMULATION.local_side), tostring(UNILIB._global.SIMULATION.local_side),
            ctrl_name("L"), ctrl_name("R")))
    end
    -- fuzz 测试跑满帧数就退出(不依赖诊断开关; 以前嵌在诊断开关判断里, 没开 FRAMEHASH 等开关就永远不退出)
    -- 本地回滚测试由 rollbacktest 自己决定退出码(这里先 quit(0) 会盖掉它的 FAIL)
    if opts.fuzz and opts.fuzz_frames > 0
    and not UNILIB._global.DEV_TEST.rollbacktest
    and frame >= opts.fuzz_frames then
        fuzz_finish(frame)
    end
end
function after_snapshot(frame)
    local N = UNILIB._global.NETWORK
    if frame == 1 then
        local STATE = UNILIB.match.state
        local tables,fields = STATE.graph_count(N.snapshot[frame].graph)
        print(string.format("[network] graph snapshot: tables=%d fields=%d anim_globals=%d", tables, fields,
            #N.root_scalar_names - 2))
        local rows = STATE.graph_profile(N.root_object_names)
        for i = 1,math.min(#rows,10) do
            print(string.format("    %-64s tables=%d fields=%d", rows[i][1], rows[i][2], rows[i][3]))
        end
    end
    local verify_k = UNILIB._global.MATCH.NETWORK_OPTIONS.verify_rollback
    if verify_k > 0 and frame > verify_k and N.snapshot[frame - verify_k] ~= nil then
        verify_rollback(frame,verify_k)
    end
end
-- 开发者 desync 注入: NETWORK_DESYNC_INJECT=帧号 时, 只在 L 侧这一帧扣 1 点血(原始推进和重算都会执行, 结果确定)
function before_core(frame)
    local f = UNILIB._global.MATCH.NETWORK_OPTIONS.desync_inject
    if f == nil or frame ~= f then
        return
    end
    if UNILIB._global.SIMULATION.local_side ~= "L" then
        return
    end
    local char = obj_char_game_scene_char_LP
    char["health_gauge"][1] = char["health_gauge"][1] - 1
    if not UNILIB._global.SIMULATION.resimulating then
        print(string.format("[net] 开发者 desync 注入: 帧 %d", frame))
    end
end
-- fuzz 跑满帧数: 写 framehash / 打印覆盖率和联机统计, 有回滚失败或 desync 就退出码 1
function fuzz_finish(frame)
    local N = UNILIB._global.NETWORK
    local side = UNILIB._global.MATCH.NETWORK_OPTIONS.side
    if N.framehash ~= nil then
        love.filesystem.write("framehash_" .. tostring(side) .. ".txt",table.concat(N.framehash,"\n"))
    end
    local cov_n = 0
    for _ in pairs(UNILIB.match.simulation.input.fuzz_coverage[side]) do cov_n = cov_n + 1 end
    print("[fuzz] coverage=" .. tostring(cov_n))
    local net = N.net
    local st = net and net.stats or {}
    print(string.format("[fuzz] side=%s frames=%d sent=%d recv=%d bad=%d rollbacks=%d dropped=%d dup=%d",
        tostring(side), frame, st.sent or 0, st.recv or 0, st.bad or 0,
        st.rollbacks or 0, net and net.fuzz_dropped or 0, net and net.fuzz_duplicated or 0))
    print(string.format("[fuzz] rollbacks=%d fail=%d desync=%d maxdist=%d",
        N.rollback_count or 0, N.rollback_fail or 0, N.desync_count or 0, N.max_rb_dist or 0))
    local bad = (N.rollback_fail or 0) + (N.desync_count or 0)
    love.event.quit(bad > 0 and 1 or 0)
end
-- 自动联机测试(fuzz)专用: 握手 HANDSHAKE_TIMEOUT 秒还没完成就打印并退出(退出码 4), 不要干等到批量脚本的 900s 超时
HANDSHAKE_TIMEOUT = 20
function handshake_wait(now)
    if not UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz then
        return
    end
    local N = UNILIB._global.NETWORK
    N.handshake_t0 = N.handshake_t0 or now
    if now - N.handshake_t0 < HANDSHAKE_TIMEOUT then
        return
    end
    local net = N.net
    print(string.format("[net] handshake timeout %ds state=%s sent=%d recv=%d dropped=%d",
        HANDSHAKE_TIMEOUT, tostring(net.state), net.stats.sent or 0, net.stats.recv or 0,
        net.fuzz_dropped or 0))
    love.event.quit(4)
end
-- 回滚校验: 把刚跑完的帧回滚 k 帧, 用同样的输入重算回来, 比较前后的全量状态图
-- 覆盖所有字段(包括不进判定 hash 的视觉字段), 定位到 根.key.子key
-- 用法: DEV_MODE=1 NETWORK_VERIFY_ROLLBACK=3
function verify_presync()
    local list = UNILIB._global.MATCH.NETWORK_VERIFY_PRESYNC
    if list == nil then
        return
    end
    for i = 1,#list do
        local fn = _G[list[i]]
        if type(fn) == "function" then
            fn()
        end
    end
end
function verify_rollback(frame,k)
    local N = UNILIB._global.NETWORK
    local names = N.root_object_names
    local ignore = UNILIB._global.MATCH.NETWORK_VERIFY_IGNORE
    verify_trace()
    verify_presync()
    local before = UNILIB.match.state.graph_digest_roots(names,ignore)
    local rollback_count = N.rollback_count
    local resim_count = N.resim_frame_count
    if not UNILIB.match.rollback_to(frame - k) then
        N.verify_skip = (N.verify_skip or 0) + 1
        return
    end
    -- 校验产生的回滚不计入统计
    N.rollback_count = rollback_count
    N.resim_frame_count = resim_count
    verify_presync()
    local after = UNILIB.match.state.graph_digest_roots(names,ignore)
    local diff = UNILIB.match.state.graph_digest_diff(before,after)
    N.verify_count = (N.verify_count or 0) + 1
    if #diff == 0 then
        return
    end
    N.verify_fail = (N.verify_fail or 0) + 1
    N.verify_diff_keys = N.verify_diff_keys or {}
    for i = 1,#diff do
        local first = N.verify_diff_keys[diff[i]]
        if first == nil then
            N.verify_diff_keys[diff[i]] = {frame = frame,count = 1}
        else
            first.count = first.count + 1
        end
    end
    if N.verify_fail <= 20 then
        print(string.format("[verify] f=%d 回滚 %d 帧重算后不一致 %d 处:",frame,k,#diff))
        for i = 1,math.min(#diff,12) do
            print("    " .. diff[i])
        end
    elseif N.verify_fail == 21 then
        print("[verify] 后续不一致不再逐条打印(结束时有汇总)")
    end
end
-- 校验汇总: 返回失败帧数
function verify_summary()
    local N = UNILIB._global.NETWORK
    print(string.format("[verify] 汇总 frames=%d verified=%d fail=%d skip=%d",
        UNILIB._global.SIMULATION.frame, N.verify_count or 0, N.verify_fail or 0, N.verify_skip or 0))
    if N.verify_diff_keys ~= nil then
        local rows = {}
        for key,info in pairs(N.verify_diff_keys) do
            rows[#rows + 1] = {key,info.count,info.frame}
        end
        table.sort(rows,function(a,b) return a[2] > b[2] end)
        print("[verify] 不一致字段(次数 首次帧):")
        for i = 1,math.min(#rows,40) do
            print(string.format("    %-72s %6d  f=%d", rows[i][1], rows[i][2], rows[i][3]))
        end
    end
    if N.verify_trace ~= nil then
        local labels = {}
        for label in pairs(N.verify_trace) do labels[#labels + 1] = label end
        table.sort(labels)
        print("[verify] 覆盖到的状态:")
        for _,label in ipairs(labels) do
            local vals = {}
            for v,c in pairs(N.verify_trace[label]) do vals[#vals + 1] = v .. "=" .. c end
            table.sort(vals)
            print("    " .. label .. ": " .. table.concat(vals,", "))
        end
    end
    return N.verify_fail or 0
end
function verify_trace()
    local keys = UNILIB._global.MATCH.NETWORK_VERIFY_TRACE_KEYS
    if keys == nil then
        return
    end
    local N = UNILIB._global.NETWORK
    N.verify_trace = N.verify_trace or {}
    for _,root in ipairs({"obj_char_game_scene_char_LP","obj_char_game_scene_char_RP"}) do
        local obj = _G[root]
        if type(obj) == "table" then
            for _,k in ipairs(keys) do
                local v = obj[k]
                if v ~= nil then
                    local label = root:sub(-2) .. "." .. k
                    local seen = N.verify_trace[label]
                    if seen == nil then
                        seen = {}
                        N.verify_trace[label] = seen
                    end
                    seen[tostring(v)] = (seen[tostring(v)] or 0) + 1
                end
            end
        end
    end
end
return {
    after_core = after_core,
    after_snapshot = after_snapshot,
    before_core = before_core,
    handshake_wait = handshake_wait,
    verify_summary = verify_summary,
}
