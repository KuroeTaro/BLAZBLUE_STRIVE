-- 按帧号索引的输入缓冲: 20 条指令压成 20 bit
-- 输入只允许从 NETWORK.input[side][frame] 读, 仿真内部不再读键盘
local input_bit = require("bit")
require("scenes.game_scene.dev.options")

function network_input_clear()
    NETWORK.input = {L = {}, R = {}}
    NETWORK.input_state = {L = {}, R = {}}
    NETWORK.input_hold = {L = 0, R = 0}
end
-- 状态机 4 态打包成 2bit/指令, 20 条指令 = 40bit(放进 double 里精确表示)
local STATE_CODE = {Released = 0, Pressing = 1, Holding = 2, Releasing = 3}
local CODE_STATE = {"Released", "Pressing", "Holding", "Releasing"}
function network_input_state_pack(st)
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
function network_input_state_unpack(code, st)
    local mul = 1
    for k = 1,20 do
        local name = INPUT_SYS_COMMAND_TABLE[k]
        local c = math.floor(code / mul) % 4
        st[name] = CODE_STATE[c + 1]
        mul = mul * 4
    end
end
function network_input_table_to_bits(command)
    local bits = 0
    for i = 1,20 do
        if command[INPUT_SYS_COMMAND_TABLE[i]] == 1 then
            bits = input_bit.bor(bits,input_bit.lshift(1,i - 1))
        end
    end
    return input_bit.tobit(bits)
end
function network_input_bits_to_table(bits,command)
    for i = 1,20 do
        local mask = input_bit.lshift(1,i - 1)
        if input_bit.band(bits,mask) ~= 0 then
            command[INPUT_SYS_COMMAND_TABLE[i]] = 1
        else
            command[INPUT_SYS_COMMAND_TABLE[i]] = 0
        end
    end
end
function network_input_set(side,frame,bits)
    NETWORK.input[side][frame] = input_bit.tobit(bits)
end
function network_input_get(side,frame)
    local bits = NETWORK.input[side][frame]
    if bits ~= nil then
        return bits
    end
    -- 预测必须稳定: 用"f 之前最近一个已确认输入", 而不是随时间变化的全局 hold.
    -- 否则回滚重算旧帧时会用现在的 hold, 和当初跑该帧时的预测不同, 直接分叉.
    local lo = frame - 64
    if lo < 0 then lo = 0 end
    for g = frame - 1,lo,-1 do
        local b = NETWORK.input[side][g]
        if b ~= nil then
            return b
        end
    end
    return NETWORK.input_hold[side] or 0
end
function network_input_hold_commit(side,bits)
    NETWORK.input_hold[side] = bits
    NETWORK.input[side][NETWORK.frame] = bits
end
-- 测试用: 本地按帧生成确定性输入(不和键盘交互)
function network_bot_bits(side,frame)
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
function network_input_sample_local(side,frame)
    if NETWORK.bot ~= nil then
        local bits = network_bot_bits(side,frame)
        NETWORK.input[side][frame] = bits
        NETWORK.input_hold[side] = bits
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
    local bits = network_input_table_to_bits(command)
    NETWORK.input[side][frame] = bits
    NETWORK.input_hold[side] = bits
    return bits
end
-- 把某一帧的输入写进全局 0/1 表, 并推进输入边沿状态机
-- 回滚重算时这一步必须重放, 所以 STATE 也在快照根集里
-- 输入轨迹环形缓冲(最近 300 帧), 用 kp0 落盘排查 hold 抖动
local TRACE_MAX = 300
function network_input_trace_push(frame,bits_l,bits_r)
    if NETWORK.resimulating then
        return
    end
    NETWORK.input_trace = NETWORK.input_trace or {}
    local t = NETWORK.input_trace
    local st = INPUT_SYS_CURRENT_COMMAND_STATE
    t[#t + 1] = string.format("f=%d side=%s local=%s %s %s L_right=%s L_left=%s R_right=%s R_left=%s prevR=%s",
        frame, tostring((NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?")),
        tostring(NETWORK.local_side), tostring(bits_l), tostring(bits_r),
        tostring(st["L"]["right"]), tostring(st["L"]["left"]),
        tostring(st["R"]["right"]), tostring(st["R"]["left"]),
        tostring(NETWORK.input["R"][frame - 1]))
    while #t > TRACE_MAX do
        table.remove(t,1)
    end
end
function network_dump_input_trace()
    if NETWORK == nil or NETWORK.input_trace == nil then
        return false
    end
    local text = table.concat(NETWORK.input_trace,"\n")
    love.filesystem.write("input_trace_" ..
        tostring((NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?")) .. ".txt",text)
    print("[network] input trace written, lines=" .. tostring(#NETWORK.input_trace))
    return true
end
function network_input_apply(frame)
    for _,side in ipairs({"L","R"}) do
        -- 第 0 帧之前统一按 0 处理
        local bits = 0
        if frame >= 0 then
            bits = network_input_get(side,frame)
        end
        if NETWORK.input_frozen_side and NETWORK.input_frozen_side[side] then
            bits = NETWORK.input_frozen_side[side]
        end
        if NETWORK.net ~= nil then
            NETWORK.net:note_used(side,frame,bits)
        end
        if os.getenv("NETPLAY_USEDLOG") == "1" then
            NETWORK.used_log = NETWORK.used_log or {}
            local key = side .. ":" .. frame
            local rec = NETWORK.used_log[key]
            if rec == nil then
                NETWORK.used_log[key] = {f = frame, side = side, first = bits, last = bits}
            else
                rec.last = bits
            end
        end
        if GAME_SCENE_DEV_OPTIONS.inputlog
        and frame >= GAME_SCENE_DEV_OPTIONS.inputlog_from
        and frame <= GAME_SCENE_DEV_OPTIONS.inputlog_to then
            print(string.format("[use] side=%s f=%d bits=%s stored=%s",
                side, frame, tostring(bits),
                tostring(NETWORK.input[side][frame])))
        end
        local command = INPUT_SYS_CURRENT_COMMAND[side]
        network_input_bits_to_table(bits,command)
        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE[side],command)
        if side == "L" then trace_l = bits else trace_r = bits end
    end
    network_input_trace_push(frame,trace_l or 0,trace_r or 0)
    if GAME_SCENE_DEV_OPTIONS ~= nil and GAME_SCENE_DEV_OPTIONS.inputdump then
        NETWORK.input_use = NETWORK.input_use or {}
        NETWORK.input_use[#NETWORK.input_use + 1] =
            string.format("%d %s %s", frame, tostring(trace_l or 0), tostring(trace_r or 0))
        if frame % 600 == 0 then
            love.filesystem.write("inputs_" ..
                tostring(NETWORK_OPTIONS and NETWORK_OPTIONS.side or "?") .. ".txt",
                table.concat(NETWORK.input_use,"\n"))
        end
    end
end