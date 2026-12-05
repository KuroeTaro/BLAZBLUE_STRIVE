-- 开发者选项: 只有 DEV_MODE 才加载(见 scenes/game_scene/dev/options.lua)
if DEV_MODE then
    require("scenes.game_scene.dev.options")
end
-- 按帧号索引的输入缓冲: 20 条指令压成 20 bit
-- 输入只允许从 UNI_LIB.simulation.input[side][frame] 读, 仿真内部不再读键盘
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
function UNI_LIB.simulation.input_clear()
    UNI_LIB.simulation.input = {L = {}, R = {}}
end
function UNI_LIB.simulation.input_set(side,frame,bits)
    UNI_LIB.simulation.input[side][frame] = input_bit.tobit(bits)
end
function UNI_LIB.simulation.input_get(side,frame)
    local bits = UNI_LIB.simulation.input[side][frame]
    if bits ~= nil then
        return bits
    end
    -- 预测必须稳定: 用"f 之前最近一个已确认输入", 而不是随时间变化的全局 hold.
    -- 否则回滚重算旧帧时会用现在的 hold, 和当初跑该帧时的预测不同, 直接分叉.
    local lo = frame - 64
    if lo < 0 then lo = 0 end
    for g = frame - 1,lo,-1 do
        local b = UNI_LIB.simulation.input[side][g]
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
function UNI_LIB.simulation.input_current_bits(side)
    return input_table_to_bits(INPUT_SYS_CURRENT_COMMAND[side])
end
function UNI_LIB.simulation.input_sample_local(side,frame)
    if UNI_LIB.simulation.bot ~= nil then
        local bits = input_bot_bits(side,frame)
        UNI_LIB.simulation.input[side][frame] = bits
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
    UNI_LIB.simulation.input[side][frame] = bits
    return bits
end
-- 把某一帧的输入写进全局 0/1 表, 并推进输入边沿状态机
-- 回滚重算时这一步必须重放, 所以 STATE 也在快照根集里
-- 输入轨迹环形缓冲(最近 300 帧), 用 kp0 落盘排查 hold 抖动
local TRACE_MAX = 300
local function input_trace_push(frame,bits_l,bits_r)
    if UNI_LIB.simulation.resimulating then
        return
    end
    UNI_LIB.simulation.input_trace = UNI_LIB.simulation.input_trace or {}
    local t = UNI_LIB.simulation.input_trace
    local st = INPUT_SYS_CURRENT_COMMAND_STATE
    t[#t + 1] = string.format("f=%d side=%s local=%s %s %s L_right=%s L_left=%s R_right=%s R_left=%s prevR=%s",
        frame, tostring((NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?")),
        tostring(UNI_LIB.simulation.local_side), tostring(bits_l), tostring(bits_r),
        tostring(st["L"]["right"]), tostring(st["L"]["left"]),
        tostring(st["R"]["right"]), tostring(st["R"]["left"]),
        tostring(UNI_LIB.simulation.input["R"][frame - 1]))
    while #t > TRACE_MAX do
        table.remove(t,1)
    end
end
function UNI_LIB.simulation.dump_input_trace()
    if UNI_LIB.simulation.input_trace == nil then
        return false
    end
    local text = table.concat(UNI_LIB.simulation.input_trace,"\n")
    love.filesystem.write("input_trace_" ..
        tostring((NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?")) .. ".txt",text)
    print("[network] input trace written, lines=" .. tostring(#UNI_LIB.simulation.input_trace))
    return true
end
local function simulation_game_scene_input_apply_offline(frame)
    for _,side in ipairs({"L","R"}) do
        -- 第 0 帧之前统一按 0 处理
        local bits = 0
        if frame >= 0 then
            bits = UNI_LIB.simulation.input_get(side,frame)
        end
        if UNI_LIB.simulation.input_frozen_side and UNI_LIB.simulation.input_frozen_side[side] then
            bits = UNI_LIB.simulation.input_frozen_side[side]
        end
        if DEV_MODE then
            local dev_o = GAME_SCENE_DEV_OPTIONS
            if dev_o ~= nil and dev_o.inputlog
            and frame >= dev_o.inputlog_from
            and frame <= dev_o.inputlog_to then
                print(string.format("[use] side=%s f=%d bits=%s stored=%s",
                    side, frame, tostring(bits),
                    tostring(UNI_LIB.simulation.input[side][frame])))
            end
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    input_trace_push(frame,trace_l or 0,trace_r or 0)
    if DEV_MODE then
        if GAME_SCENE_DEV_OPTIONS ~= nil and GAME_SCENE_DEV_OPTIONS.inputdump then
            UNI_LIB.simulation.input_use = UNI_LIB.simulation.input_use or {}
            UNI_LIB.simulation.input_use[#UNI_LIB.simulation.input_use + 1] =
                string.format("%d %s %s", frame, tostring(trace_l or 0), tostring(trace_r or 0))
            if frame % 600 == 0 then
                love.filesystem.write("inputs_" ..
                    tostring(NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?") .. ".txt",
                    table.concat(UNI_LIB.simulation.input_use,"\n"))
            end
        end
    end
end
local function simulation_game_scene_input_apply_online(frame)
    for _,side in ipairs({"L","R"}) do
        -- 第 0 帧之前统一按 0 处理
        local bits = 0
        if frame >= 0 then
            bits = UNI_LIB.simulation.input_get(side,frame)
        end
        if UNI_LIB.simulation.input_frozen_side and UNI_LIB.simulation.input_frozen_side[side] then
            bits = UNI_LIB.simulation.input_frozen_side[side]
        end
        UNI_LIB.network.net:note_used(side,frame,bits)
        if DEV_MODE then
            local dev_o = GAME_SCENE_DEV_OPTIONS
            if dev_o ~= nil and dev_o.inputlog
            and frame >= dev_o.inputlog_from
            and frame <= dev_o.inputlog_to then
                print(string.format("[use] side=%s f=%d bits=%s stored=%s",
                    side, frame, tostring(bits),
                    tostring(UNI_LIB.simulation.input[side][frame])))
            end
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    input_trace_push(frame,trace_l or 0,trace_r or 0)
    if DEV_MODE then
        if GAME_SCENE_DEV_OPTIONS ~= nil and GAME_SCENE_DEV_OPTIONS.inputdump then
            UNI_LIB.simulation.input_use = UNI_LIB.simulation.input_use or {}
            UNI_LIB.simulation.input_use[#UNI_LIB.simulation.input_use + 1] =
                string.format("%d %s %s", frame, tostring(trace_l or 0), tostring(trace_r or 0))
            if frame % 600 == 0 then
                love.filesystem.write("inputs_" ..
                    tostring(NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?") .. ".txt",
                    table.concat(UNI_LIB.simulation.input_use,"\n"))
            end
        end
    end
end
function UNI_LIB.simulation.input_apply(frame)
    if not game_mode_is_online() then
        simulation_game_scene_input_apply_offline(frame)
    else
        simulation_game_scene_input_apply_online(frame)
    end
end