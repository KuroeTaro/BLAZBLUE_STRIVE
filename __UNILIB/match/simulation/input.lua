-- 按帧号索引的输入缓冲: 20 条指令压成 20 bit
-- 输入只允许从 UNILIB._global.SIMULATION.input[side][frame] 读, 仿真内部不再读键盘
local input_bit = require("bit")
local FUZZ_BAG
local FUZZ_BTN
local FUZZ_COVERAGE
local FUZZ_DIR
local FUZZ_PATTERNS
local FUZZ_PLAN
local FUZZ_RNG
local TRACE_MAX
local dump_input_trace
local fuzz_dir_bits
local fuzz_next_plan
local fuzz_rand
local input_apply
local input_bits_to_table
local input_bot_bits
local input_clear
local input_current_bits
local input_fuzz_bits
local input_fuzz_pattern_bits
local input_get
local input_sample_local
local input_set
local input_table_to_bits
local input_trace_push
function dump_input_trace()
    if UNILIB._global.SIMULATION.input_trace == nil then
        return false
    end
    local text = table.concat(UNILIB._global.SIMULATION.input_trace,"\n")
    love.filesystem.write("input_trace_" ..
        tostring((UNILIB._global.MATCH.NETWORK_OPTIONS and UNILIB._global.MATCH.NETWORK_OPTIONS.side or "?")) .. ".txt",text)
    print("[network] input trace written, lines=" .. tostring(#UNILIB._global.SIMULATION.input_trace))
    return true
end
FUZZ_BAG = {L = {}, R = {}}
FUZZ_BTN = {P = 16, S = 32, H = 64, K = 128, SP = 256, Launcher = 512,
    back = 1024, RC = 4096, dash = 8192, burst = 16384, UA = 32768}
FUZZ_COVERAGE = {L = {}, R = {}}
FUZZ_DIR = {u = 1, d = 2, l = 4, r = 8}
function fuzz_dir_bits(side,dir)
    if dir == "f" then return (side == "L") and 8 or 4 end
    if dir == "b" then return (side == "L") and 4 or 8 end
    local bits = 0
    for c in dir:gmatch(".") do
        if c == "f" then bits = bits + ((side == "L") and 8 or 4)
        elseif c == "b" then bits = bits + ((side == "L") and 4 or 8)
        else bits = bits + (FUZZ_DIR[c] or 0) end
    end
    return bits
end
function fuzz_next_plan(side)
    if #FUZZ_BAG[side] == 0 then
        for i = 1,#FUZZ_PATTERNS do FUZZ_BAG[side][i] = i end
        for i = #FUZZ_BAG[side],2,-1 do
            local j = 1 + math.floor(fuzz_rand(side) * i)
            FUZZ_BAG[side][i],FUZZ_BAG[side][j] = FUZZ_BAG[side][j],FUZZ_BAG[side][i]
        end
    end
    local idx = table.remove(FUZZ_BAG[side])
    local pat = FUZZ_PATTERNS[idx]
    FUZZ_COVERAGE[side][pat[1]] = true
    return {steps = pat[2], step = 1, left = pat[2][1][1]}
end
FUZZ_PATTERNS = {
    {"idle", {{8,"n"}}}, {"walk_f", {{12,"f"}}}, {"walk_b", {{12,"b"}}},
    {"crouch", {{8,"d"}}}, {"jump", {{12,"u"}}},
    {"P", {{5,"n",{"P"}}}}, {"S", {{5,"n",{"S"}}}}, {"H", {{6,"n",{"H"}}}},
    {"K", {{6,"n",{"K"}}}}, {"SP", {{8,"n",{"SP"}}}},
    {"Launcher", {{7,"n",{"Launcher"}}}}, {"throw", {{6,"b",{"P"}}}},
    {"dash", {{8,"f",{"dash"}}}}, {"RC", {{6,"n",{"RC"}}}},
    {"burst", {{6,"n",{"burst"}}}}, {"UA", {{6,"n",{"UA"}}}},
    -- 必杀技: 本作不是搓招, 而是 按住 SP + 方向(4/1 或 6) + 按下 P/S/K
    -- 先单按 SP 两帧再加攻击键, 保证攻击键是"按下"沿(test_input_sys_press)
    {"4SP_P", {{2,"b",{"SP"}},{4,"b",{"SP","P"}}}},
    {"4SP_S", {{2,"b",{"SP"}},{4,"b",{"SP","S"}}}},
    {"4SP_K", {{2,"b",{"SP"}},{4,"b",{"SP","K"}}}},
    {"6SP_P", {{2,"f",{"SP"}},{4,"f",{"SP","P"}}}},
    {"6SP_S", {{2,"f",{"SP"}},{4,"f",{"SP","S"}}}},
    {"6SP_K", {{2,"f",{"SP"}},{4,"f",{"SP","K"}}}},
    -- 4SP_S 派生: 出招后再按 4S / 按住 H 后松开(时机靠多次随机覆盖, 不保证每次都派生成功)
    {"4SP_S_4S", {{2,"b",{"SP"}},{4,"b",{"SP","S"}},{10,"n"},{4,"b",{"S"}}}},
    {"4SP_S_H", {{2,"b",{"SP"}},{4,"b",{"SP","S"}},{6,"n",{"H"}},{3,"n"}}},
    -- 必杀技之间互相取消(4SP_X -> 6SP_X)
    {"4SP_P_6SP_K", {{2,"b",{"SP"}},{4,"b",{"SP","P"}},{8,"f",{"SP"}},{4,"f",{"SP","K"}}}},
    {"jump_P", {{8,"u"},{4,"n",{"P"}}}},
    {"air_dash", {{8,"u"},{4,"f",{"dash"}}}},
}
FUZZ_PLAN = {}
function fuzz_rand(side)
    local v = FUZZ_RNG[side]
    if v == nil then
        -- NETWORK_UDP_FUZZ_SEED 决定招式序列: 不同种子 -> 不同的出招顺序
        local cfg = UNILIB._global.MATCH.NETWORK_OPTIONS
        local seed = math.floor((cfg and cfg.fuzz_seed) or 0)
        v = (((side == "L") and 0x13572468 or 0x24681357) + seed*7919) % 2147483648
    end
    v = (v * 1103515245 + 12345) % 2147483648
    FUZZ_RNG[side] = v
    return v / 2147483648
end
FUZZ_RNG = {}
function input_apply(frame)
    local trace_l, trace_r
    for _,side in ipairs({"L","R"}) do
        -- 第 0 帧之前统一按 0 处理
        local bits = 0
        if frame >= 0 then
            bits = input_get(side,frame)
        end
        if UNILIB._global.game_mode_is_online() then
            UNILIB._global.NETWORK.net:note_used(side,frame,bits)
        end
        if UNILIB._global.DEV_MODE then
            local dev_o = UNILIB.dev.options
            if dev_o ~= nil and dev_o.inputlog
            and frame >= dev_o.inputlog_from
            and frame <= dev_o.inputlog_to then
                print(string.format("[use] side=%s f=%d bits=%s stored=%s",
                    side, frame, tostring(bits),
                    tostring(UNILIB._global.SIMULATION.input[side][frame])))
            end
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    input_trace_push(frame,trace_l or 0,trace_r or 0)
    if UNILIB._global.DEV_MODE then
        if UNILIB.dev.options ~= nil and UNILIB.dev.options.inputdump then
            UNILIB._global.SIMULATION.input_use = UNILIB._global.SIMULATION.input_use or {}
            UNILIB._global.SIMULATION.input_use[#UNILIB._global.SIMULATION.input_use + 1] =
                string.format("%d %s %s", frame, tostring(trace_l or 0), tostring(trace_r or 0))
            if frame % 600 == 0 then
                love.filesystem.write("inputs_" ..
                    tostring(UNILIB._global.MATCH.NETWORK_OPTIONS and UNILIB._global.MATCH.NETWORK_OPTIONS.side or "?") .. ".txt",
                    table.concat(UNILIB._global.SIMULATION.input_use,"\n"))
            end
        end
    end
end
function input_bits_to_table(bits,command)
    for i = 1,20 do
        local mask = input_bit.lshift(1,i - 1)
        if input_bit.band(bits,mask) ~= 0 then
            command[INPUT_SYS_COMMAND_TABLE[i]] = 1
        else
            command[INPUT_SYS_COMMAND_TABLE[i]] = 0
        end
    end
end
function input_bot_bits(side,frame)
    -- 测试用: 本地按帧生成确定性输入(不和键盘交互)
    local period = 40
    local phase = frame % period
    local slot = math.floor(frame / period) % 6
    local buttons = {16,32,64,128,256,16}
    if phase < 4 then
        return buttons[slot + 1]
    end
    if phase >= 10 and phase < 22 then
        return (side == "L") and 8 or 4
    end
    if phase >= 26 and phase < 30 then
        return 1
    end
    return 0
end
function input_clear()
    UNILIB._global.SIMULATION.input = {L = {}, R = {}}
end
function input_current_bits(side)
    -- 采样本地真实输入(键盘/手柄) -> bit
    -- 当前输入表 -> bits(离线录制用)
    return input_table_to_bits(INPUT_SYS_CURRENT_COMMAND[side])
end
function input_fuzz_bits(side,frame)
    local cfg = UNILIB._global.MATCH.NETWORK_OPTIONS
    local seed = (cfg and cfg.fuzz_seed or 0) + ((side == "L") and 0x13572468 or 0x24681357)
    local h = (frame * 1103515245 + seed) % 2147483648
    if h < 0 then h = -h end
    local r = h / 2147483648
    if r < 0.55 then return 0 end
    if r < 0.68 then return (side == "L") and 8 or 4 end
    if r < 0.76 then return (side == "L") and 4 or 8 end
    if r < 0.90 then return ({16,32,64,128,256})[(h % 5) + 1] end
    return ((side == "L") and 8 or 4) + ({16,32,64,128,256})[(h % 5) + 1]
end
function input_fuzz_pattern_bits(side,frame)
    local plan = FUZZ_PLAN[side]
    if plan == nil or plan.step > #plan.steps then
        plan = fuzz_next_plan(side)
        FUZZ_PLAN[side] = plan
    end
    local st = plan.steps[plan.step]
    local bits = fuzz_dir_bits(side,st[2])
    if st[3] then for _,b in ipairs(st[3]) do bits = bits + (FUZZ_BTN[b] or 0) end end
    plan.left = plan.left - 1
    if plan.left <= 0 then
        plan.step = plan.step + 1
        if plan.step <= #plan.steps then plan.left = plan.steps[plan.step][1] end
    end
    return bits
end
function input_get(side,frame)
    local bits = UNILIB._global.SIMULATION.input[side][frame]
    if bits ~= nil then
        return bits
    end
    -- 预测必须稳定: 用"f 之前最近一个已确认输入", 而不是随时间变化的全局 hold.
    -- 否则回滚重算旧帧时会用现在的 hold, 和当初跑该帧时的预测不同, 直接分叉.
    local lo = frame - 64
    if lo < 0 then lo = 0 end
    for g = frame - 1,lo,-1 do
        local b = UNILIB._global.SIMULATION.input[side][g]
        if b ~= nil then
            return b
        end
    end
    -- 64 帧内都没有输入: 正常不会发生(断线 1s 就会冻结仿真), 按松开处理
    return 0
end
function input_sample_local(side,frame)
    if UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz then
        local bits = input_fuzz_pattern_bits(side,frame)
        UNILIB._global.SIMULATION.input[side][frame] = bits
        return bits
    end
    -- bot 是布尔值(NETWORK_UDP_BOT=1 才为 true); 以前写成 ~= nil, false 也会进来, 联机时键盘/手柄输入永远不生效
    if UNILIB._global.MATCH.NETWORK_OPTIONS.bot then
        local bits = input_bot_bits(side,frame)
        UNILIB._global.SIMULATION.input[side][frame] = bits
        return bits
    end
    local command = {}
    for i = 1,20 do
        command[INPUT_SYS_COMMAND_TABLE[i]] = 0
    end
    local controller = INPUT_SYS_CURRENT_CONTROLLER[side]
    if controller and controller[1] ~= "network" then
        get_input_sys_current_command(command,controller)
    end
    local bits = input_table_to_bits(command)
    UNILIB._global.SIMULATION.input[side][frame] = bits
    return bits
end
function input_set(side,frame,bits)
    UNILIB._global.SIMULATION.input[side][frame] = input_bit.tobit(bits)
end
function input_table_to_bits(command)
    local bits = 0
    for i = 1,20 do
        if command[INPUT_SYS_COMMAND_TABLE[i]] == 1 then
            bits = input_bit.bor(bits,input_bit.lshift(1,i - 1))
        end
    end
    return input_bit.tobit(bits)
end
function input_trace_push(frame,bits_l,bits_r)
    -- 把某一帧的输入写进全局 0/1 表, 并推进输入边沿状态机
    -- 回滚重算时这一步必须重放, 所以 STATE 也在快照根集里
    -- 输入轨迹环形缓冲(最近 300 帧), dev_case 模式按小键盘 - 落盘(dump_input_trace), 排查 hold 抖动
    if UNILIB._global.SIMULATION.resimulating then
        return
    end
    UNILIB._global.SIMULATION.input_trace = UNILIB._global.SIMULATION.input_trace or {}
    local t = UNILIB._global.SIMULATION.input_trace
    local st = INPUT_SYS_CURRENT_COMMAND_STATE
    t[#t + 1] = string.format("f=%d side=%s local=%s %s %s L_right=%s L_left=%s R_right=%s R_left=%s prevR=%s",
        frame, tostring((UNILIB._global.MATCH.NETWORK_OPTIONS and UNILIB._global.MATCH.NETWORK_OPTIONS.side or "?")),
        tostring(UNILIB._global.SIMULATION.local_side), tostring(bits_l), tostring(bits_r),
        tostring(st["L"]["right"]), tostring(st["L"]["left"]),
        tostring(st["R"]["right"]), tostring(st["R"]["left"]),
        tostring(UNILIB._global.SIMULATION.input["R"][frame - 1]))
    while #t > TRACE_MAX do
        table.remove(t,1)
    end
end
TRACE_MAX = 300
local I = {
    apply = input_apply,
    clear = input_clear,
    current_bits = input_current_bits,
    dump_input_trace = dump_input_trace,
    fuzz_coverage = FUZZ_COVERAGE,
    get = input_get,
    sample_local = input_sample_local,
    set = input_set,
}
return I