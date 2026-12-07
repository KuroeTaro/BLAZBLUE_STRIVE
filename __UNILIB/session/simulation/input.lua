-- 开发者选项: 只有 DEV_MODE 才加载(见 __UNILIB/dev/options.lua)
if DEV_MODE then
    require("__UNILIB.dev.options")
end
-- 按帧号索引的输入缓冲: 20 条指令压成 20 bit
-- 输入只允许从 SIMULATION.input[side][frame] 读, 仿真内部不再读键盘
local input_bit = require("bit")
local function input_table_to_bits(command)
    local bits = 0
    for i = 1,20 do
        if command[INPUT_SYS_COMMAND_TABLE[i]] == 1 then
            bits = input_bit.bor(bits,input_bit.lshift(1,i - 1))
        end
    end
    return input_bit.tobit(bits)
end
local function input_bits_to_table(bits,command)
    for i = 1,20 do
        local mask = input_bit.lshift(1,i - 1)
        if input_bit.band(bits,mask) ~= 0 then
            command[INPUT_SYS_COMMAND_TABLE[i]] = 1
        else
            command[INPUT_SYS_COMMAND_TABLE[i]] = 0
        end
    end
end
local simulation_game_scene_input_clear
local simulation_game_scene_input_set
local simulation_game_scene_input_get
local simulation_game_scene_input_current_bits
local simulation_game_scene_input_sample_local
local simulation_game_scene_dump_input_trace
local simulation_game_scene_input_apply
function simulation_game_scene_input_clear()
    SIMULATION.input = {L = {}, R = {}}
end
function simulation_game_scene_input_set(side,frame,bits)
    SIMULATION.input[side][frame] = input_bit.tobit(bits)
end
function simulation_game_scene_input_get(side,frame)
    local bits = SIMULATION.input[side][frame]
    if bits ~= nil then
        return bits
    end
    -- 预测必须稳定: 用"f 之前最近一个已确认输入", 而不是随时间变化的全局 hold.
    -- 否则回滚重算旧帧时会用现在的 hold, 和当初跑该帧时的预测不同, 直接分叉.
    local lo = frame - 64
    if lo < 0 then lo = 0 end
    for g = frame - 1,lo,-1 do
        local b = SIMULATION.input[side][g]
        if b ~= nil then
            return b
        end
    end
    -- 64 帧内都没有输入: 正常不会发生(断线 1s 就会冻结仿真), 按松开处理
    return 0
end
-- 测试用: 本地按帧生成确定性输入(不和键盘交互)
local function input_bot_bits(side,frame)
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
-- 采样本地真实输入(键盘/手柄) -> bit
-- 当前输入表 -> bits(离线录制用)
function simulation_game_scene_input_current_bits(side)
    return input_table_to_bits(INPUT_SYS_CURRENT_COMMAND[side])
end
function simulation_game_scene_input_sample_local(side,frame)
    if SIMULATION.bot ~= nil then
        local bits = input_bot_bits(side,frame)
        SIMULATION.input[side][frame] = bits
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
    SIMULATION.input[side][frame] = bits
    return bits
end
-- 把某一帧的输入写进全局 0/1 表, 并推进输入边沿状态机
-- 回滚重算时这一步必须重放, 所以 STATE 也在快照根集里
-- 输入轨迹环形缓冲(最近 300 帧), 用 kp0 落盘排查 hold 抖动
local TRACE_MAX = 300
local function input_trace_push(frame,bits_l,bits_r)
    if SIMULATION.resimulating then
        return
    end
    SIMULATION.input_trace = SIMULATION.input_trace or {}
    local t = SIMULATION.input_trace
    local st = INPUT_SYS_CURRENT_COMMAND_STATE
    t[#t + 1] = string.format("f=%d side=%s local=%s %s %s L_right=%s L_left=%s R_right=%s R_left=%s prevR=%s",
        frame, tostring((NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?")),
        tostring(SIMULATION.local_side), tostring(bits_l), tostring(bits_r),
        tostring(st["L"]["right"]), tostring(st["L"]["left"]),
        tostring(st["R"]["right"]), tostring(st["R"]["left"]),
        tostring(SIMULATION.input["R"][frame - 1]))
    while #t > TRACE_MAX do
        table.remove(t,1)
    end
end
function simulation_game_scene_dump_input_trace()
    if SIMULATION.input_trace == nil then
        return false
    end
    local text = table.concat(SIMULATION.input_trace,"\n")
    love.filesystem.write("input_trace_" ..
        tostring((NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?")) .. ".txt",text)
    print("[network] input trace written, lines=" .. tostring(#SIMULATION.input_trace))
    return true
end
local function simulation_game_scene_input_apply_offline(frame)
    for _,side in ipairs({"L","R"}) do
        -- 第 0 帧之前统一按 0 处理
        local bits = 0
        if frame >= 0 then
            bits = simulation_game_scene_input_get(side,frame)
        end
        if SIMULATION.input_frozen_side and SIMULATION.input_frozen_side[side] then
            bits = SIMULATION.input_frozen_side[side]
        end
        if DEV_MODE then
            local dev_o = UNI_LIB.dev.options
            if dev_o ~= nil and dev_o.inputlog
            and frame >= dev_o.inputlog_from
            and frame <= dev_o.inputlog_to then
                print(string.format("[use] side=%s f=%d bits=%s stored=%s",
                    side, frame, tostring(bits),
                    tostring(SIMULATION.input[side][frame])))
            end
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    input_trace_push(frame,trace_l or 0,trace_r or 0)
    if DEV_MODE then
        if UNI_LIB.dev.options ~= nil and UNI_LIB.dev.options.inputdump then
            SIMULATION.input_use = SIMULATION.input_use or {}
            SIMULATION.input_use[#SIMULATION.input_use + 1] =
                string.format("%d %s %s", frame, tostring(trace_l or 0), tostring(trace_r or 0))
            if frame % 600 == 0 then
                love.filesystem.write("inputs_" ..
                    tostring(NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?") .. ".txt",
                    table.concat(SIMULATION.input_use,"\n"))
            end
        end
    end
end
local function simulation_game_scene_input_apply_online(frame)
    for _,side in ipairs({"L","R"}) do
        -- 第 0 帧之前统一按 0 处理
        local bits = 0
        if frame >= 0 then
            bits = simulation_game_scene_input_get(side,frame)
        end
        if SIMULATION.input_frozen_side and SIMULATION.input_frozen_side[side] then
            bits = SIMULATION.input_frozen_side[side]
        end
        NETWORK.net:note_used(side,frame,bits)
        if DEV_MODE then
            local dev_o = UNI_LIB.dev.options
            if dev_o ~= nil and dev_o.inputlog
            and frame >= dev_o.inputlog_from
            and frame <= dev_o.inputlog_to then
                print(string.format("[use] side=%s f=%d bits=%s stored=%s",
                    side, frame, tostring(bits),
                    tostring(SIMULATION.input[side][frame])))
            end
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    input_trace_push(frame,trace_l or 0,trace_r or 0)
    if DEV_MODE then
        if UNI_LIB.dev.options ~= nil and UNI_LIB.dev.options.inputdump then
            SIMULATION.input_use = SIMULATION.input_use or {}
            SIMULATION.input_use[#SIMULATION.input_use + 1] =
                string.format("%d %s %s", frame, tostring(trace_l or 0), tostring(trace_r or 0))
            if frame % 600 == 0 then
                love.filesystem.write("inputs_" ..
                    tostring(NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?") .. ".txt",
                    table.concat(SIMULATION.input_use,"\n"))
            end
        end
    end
end
function simulation_game_scene_input_apply(frame)
    if not game_mode_is_online() then
        simulation_game_scene_input_apply_offline(frame)
    else
        simulation_game_scene_input_apply_online(frame)
    end
end

local I = {
    clear = simulation_game_scene_input_clear,
    set = simulation_game_scene_input_set,
    get = simulation_game_scene_input_get,
    current_bits = simulation_game_scene_input_current_bits,
    sample_local = simulation_game_scene_input_sample_local,
    apply = simulation_game_scene_input_apply,
}

return I

