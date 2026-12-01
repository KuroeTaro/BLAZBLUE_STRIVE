-- 按帧号索引的输入缓冲: 20 条指令压成 20 bit
-- 输入只允许从 NETPLAY.input[side][frame] 读, 仿真内部不再读键盘
local input_bit = require("bit")

function netplay_input_clear()
    NETPLAY.input = {L = {}, R = {}}
    NETPLAY.input_state = {L = {}, R = {}}
    NETPLAY.input_hold = {L = 0, R = 0}
end
-- 状态机 4 态打包成 2bit/指令, 20 条指令 = 40bit(放进 double 里精确表示)
local STATE_CODE = {Released = 0, Pressing = 1, Holding = 2, Releasing = 3}
local CODE_STATE = {"Released", "Pressing", "Holding", "Releasing"}
function netplay_input_state_pack(st)
    local code = 0
    local mul = 1
    for k = 1,20 do
        local name = INPUT_SYS_COMMAND_TABLE[k]
        local c = STATE_CODE[st[name]] or 0
        code = code + c * mul
        mul = mul * 4
    end
    return code
end
function netplay_input_state_unpack(code, st)
    local mul = 1
    for k = 1,20 do
        local name = INPUT_SYS_COMMAND_TABLE[k]
        local c = math.floor(code / mul) % 4
        st[name] = CODE_STATE[c + 1]
        mul = mul * 4
    end
end
function netplay_input_table_to_bits(command)
    local bits = 0
    for i = 1,20 do
        if command[INPUT_SYS_COMMAND_TABLE[i]] == 1 then
            bits = input_bit.bor(bits,input_bit.lshift(1,i - 1))
        end
    end
    return input_bit.tobit(bits)
end
function netplay_input_bits_to_table(bits,command)
    for i = 1,20 do
        local mask = input_bit.lshift(1,i - 1)
        if input_bit.band(bits,mask) ~= 0 then
            command[INPUT_SYS_COMMAND_TABLE[i]] = 1
        else
            command[INPUT_SYS_COMMAND_TABLE[i]] = 0
        end
    end
end
function netplay_input_set(side,frame,bits)
    NETPLAY.input[side][frame] = input_bit.tobit(bits)
end
function netplay_input_get(side,frame)
    local bits = NETPLAY.input[side][frame]
    if bits == nil then
        -- 没有这一帧的输入: 沿用上一帧(预测)
        bits = NETPLAY.input_hold[side] or 0
    end
    return bits
end
function netplay_input_hold_commit(side,bits)
    NETPLAY.input_hold[side] = bits
    NETPLAY.input[side][NETPLAY.frame] = bits
end
-- 测试用: 本地按帧生成确定性输入(不和键盘交互)
function netplay_bot_bits(side,frame)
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
function netplay_input_sample_local(side,frame)
    if NETPLAY.bot ~= nil then
        local bits = netplay_bot_bits(side,frame)
        NETPLAY.input[side][frame] = bits
        NETPLAY.input_hold[side] = bits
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
    local bits = netplay_input_table_to_bits(command)
    NETPLAY.input[side][frame] = bits
    NETPLAY.input_hold[side] = bits
    return bits
end
-- 把某一帧的输入写进全局 0/1 表, 并推进输入边沿状态机
-- 回滚重算时这一步必须重放, 所以 STATE 也在快照根集里
-- 输入轨迹环形缓冲(最近 300 帧), 用 kp0 落盘排查 hold 抖动
local TRACE_MAX = 300
function netplay_input_trace_push(frame,bits_l,bits_r)
    if NETPLAY.resimulating then
        return
    end
    NETPLAY.input_trace = NETPLAY.input_trace or {}
    local t = NETPLAY.input_trace
    local st = INPUT_SYS_CURRENT_COMMAND_STATE
    t[#t + 1] = string.format("f=%d side=%s local=%s %s %s L_right=%s L_left=%s R_right=%s R_left=%s prevR=%s",
        frame, tostring(os.getenv("NETPLAY_UDP_SIDE") or "?"),
        tostring(NETPLAY.local_side), tostring(bits_l), tostring(bits_r),
        tostring(st["L"]["right"]), tostring(st["L"]["left"]),
        tostring(st["R"]["right"]), tostring(st["R"]["left"]),
        tostring(NETPLAY.input["R"][frame - 1]))
    while #t > TRACE_MAX do
        table.remove(t,1)
    end
end
function netplay_dump_input_trace()
    if NETPLAY == nil or NETPLAY.input_trace == nil then
        return false
    end
    local text = table.concat(NETPLAY.input_trace,"\n")
    love.filesystem.write("input_trace_" ..
        tostring(os.getenv("NETPLAY_UDP_SIDE") or "?") .. ".txt",text)
    print("[netplay] input trace written, lines=" .. tostring(#NETPLAY.input_trace))
    return true
end
function netplay_input_apply(frame)
    -- 输入延迟: 第 frame 帧使用第 frame-delay 帧的输入(两端一致)
    local delay = NETPLAY.input_delay or 0
    local read_frame = frame - delay
    for _,side in ipairs({"L","R"}) do
        -- 延迟窗口之前统一按 0 处理, 两端必须一致(不能回退到本地 hold)
        local bits = 0
        if read_frame >= 0 then
            bits = netplay_input_get(side,read_frame)
        end
        if NETPLAY.input_frozen_side and NETPLAY.input_frozen_side[side] then
            bits = NETPLAY.input_frozen_side[side]
        end
        if NETPLAY.net ~= nil then
            NETPLAY.net:note_used(side,read_frame,bits)
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        netplay_input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    netplay_input_trace_push(frame,trace_l or 0,trace_r or 0)
end