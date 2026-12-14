-- UDP 回环自检: 同一进程开两个 socket, 走完整握手 + 输入冗余 + 丢包恢复
-- 触发: NETWORK_UDP_TEST=1
local protocol = require("__UNILIB.match.network.protocol")
local transport = require("__UNILIB.match.network.transport")
local log
local test_network_udptest_run
local test_network_udptest_session
function log(fmt, ...)
    print(string.format("[udp test] " .. fmt, ...))
end
function test_network_udptest_run()
    print("[udp test] start")
    local port_a, port_b = 28961, 28960
    local a = transport.new()
    local b = transport.new()
    if not a or not b then
        log("transport unavailable")
        return false
    end
    local ok, err = a:open("127.0.0.1", port_a)
    if not ok then log("open A failed: %s", tostring(err)) return false end
    ok, err = b:open("127.0.0.1", port_b)
    if not ok then log("open B failed: %s", tostring(err)) return false end
    log("sockets: A=%d B=%d", port_a, port_b)

    local pass, fail = 0, 0
    local function check(name, cond, detail)
        if cond then
            pass = pass + 1
            log("PASS %s %s", name, detail or "")
        else
            fail = fail + 1
            log("FAIL %s %s", name, detail or "")
        end
    end

    -- 1) 握手: A -> HELLO, B -> HELLO_ACK, A 收到
    local session = 0xC0FFEE
    local hello = protocol.pkt_hello(protocol.TYPE.HELLO, 1, session, 4, 4, "LP")
    a:send_to("127.0.0.1", port_b, hello)
    local got = nil
    for _ = 1, 200 do
        for _, p in ipairs(b:poll()) do
            local pkt = protocol.decode(p.data)
            if pkt and pkt.type == protocol.TYPE.HELLO then
                got = protocol.read_hello(pkt)
            end
        end
        if got then break end
        love.timer.sleep(0.002)
    end
    check("hello", got ~= nil and got.session == session,
        got and string.format("session=%X charL=%d", got.session, got.char_l) or "timeout")
    local ack = protocol.pkt_hello(protocol.TYPE.HELLO_ACK, 2, session, 4, 4, "RP")
    b:send_to("127.0.0.1", port_a, ack)
    local ack_got = nil
    for _ = 1, 200 do
        for _, p in ipairs(a:poll()) do
            local pkt = protocol.decode(p.data)
            if pkt and pkt.type == protocol.TYPE.HELLO_ACK then
                ack_got = protocol.read_hello(pkt)
            end
        end
        if ack_got then break end
        love.timer.sleep(0.002)
    end
    check("hello_ack", ack_got ~= nil and ack_got.session == session, "ack")

    -- 2) 输入冗余: A 每帧发最近 3 帧, 人为丢 20% 的包, B 应该能补到全部帧
    local sent = 0
    local dropped = 0
    -- 确定性丢包: 每 11 个包里丢 1 个, 单帧有 3 份冗余, 应能全部补回
    local function should_drop(frame, back)
        return ((frame * 3 + back) % 11) == 0
    end
    local received = {}
    local frames = 120
    local last_masks = {}
    for frame = 1, frames do
        last_masks[frame] = frame * 3
        for back = 0, 2 do
            local f = frame - back
            if f >= 1 then
                local pkt = protocol.pkt_input(frame * 10 + back, f, last_masks[f])
                if should_drop(frame, back) then
                    dropped = dropped + 1
                else
                    a:send_to("127.0.0.1", port_b, pkt)
                    sent = sent + 1
                end
            end
        end
        for _, p in ipairs(b:poll()) do
            local pkt = protocol.decode(p.data)
            if pkt and pkt.type == protocol.TYPE.INPUT then
                local inp = protocol.read_input(pkt)
                if inp then
                    received[inp.frame] = inp.mask
                end
            end
        end
    end
    -- 收尾再抽一次(网络里可能还有)
    for _ = 1, 50 do
        local any = false
        for _, p in ipairs(b:poll()) do
            any = true
            local pkt = protocol.decode(p.data)
            if pkt and pkt.type == protocol.TYPE.INPUT then
                local inp = protocol.read_input(pkt)
                if inp then received[inp.frame] = inp.mask end
            end
        end
        if not any then break end
        love.timer.sleep(0.002)
    end
    local missing = 0
    for frame = 1, frames do
        if received[frame] ~= last_masks[frame] then
            missing = missing + 1
        end
    end
    check("input redundancy", missing == 0,
        string.format("frames=%d sent=%d dropped=%d missing=%d", frames, sent, dropped, missing))

    -- 3) ping/pong 往返
    local t0 = 1234
    a:send_to("127.0.0.1", port_b, protocol.pkt_ping(protocol.TYPE.PING, 900, t0))
    local pong = nil
    for _ = 1, 200 do
        for _, p in ipairs(b:poll()) do
            local pkt = protocol.decode(p.data)
            if pkt and pkt.type == protocol.TYPE.PING then
                b:send_to("127.0.0.1", port_a, protocol.pkt_ping(protocol.TYPE.PONG, 901, protocol.read_t(pkt)))
            end
        end
        for _, p in ipairs(a:poll()) do
            local pkt = protocol.decode(p.data)
            if pkt and pkt.type == protocol.TYPE.PONG then
                pong = protocol.read_t(pkt)
            end
        end
        if pong then break end
        love.timer.sleep(0.002)
    end
    check("ping/pong", pong == t0, tostring(pong))

    -- 4) 坏包/短包不应崩溃
    a:send_to("127.0.0.1", port_b, "XX")
    a:send_to("127.0.0.1", port_b, "NP\1\3\0\0")
    local bad_ok = true
    for _, p in ipairs(b:poll()) do
        local pkt, e = protocol.decode(p.data)
        if pkt == nil and e == nil then bad_ok = false end
    end
    check("bad packet", bad_ok, "no crash")

    a:close()
    b:close()
    log("RESULT pass=%d fail=%d", pass, fail)
    return fail == 0
end
-- 会话层测试: 握手 + 输入交换 + 迟到输入触发回滚
function test_network_udptest_session()
    local NS = require("__UNILIB.match.network.session")
    local a = transport.new()
    local b = transport.new()
    local port_a, port_b = 28971, 28970
    if not a:open("127.0.0.1", port_a) or not b:open("127.0.0.1", port_b) then
        log("session sockets failed")
        return false
    end
    local A = NS.new(a, {remote_ip = "127.0.0.1", remote_port = port_b,
        local_side = "L", session = 0x1111, name = "L", char_l = 4, char_r = 4, dev = UNILIB._global.MATCH.NETWORK_OPTIONS.net_dev})
    local B = NS.new(b, {remote_ip = "127.0.0.1", remote_port = port_a,
        local_side = "R", session = 0x2222, name = "R", char_l = 4, char_r = 4, dev = UNILIB._global.MATCH.NETWORK_OPTIONS.net_dev})
    local now = 0
    local function pump()
        now = now + 0.002
        A:update(now)
        B:update(now)
    end
    A:start_handshake()
    local hs = false
    for _ = 1, 500 do
        pump()
        if A:ready() and B:ready() then hs = true break end
        love.timer.sleep(0.002)
    end
    log("%s session handshake %s", hs and "PASS" or "FAIL",
        string.format("A=%s B=%s", A.state, B.state))
    if not hs then
        a:close() b:close()
        return false
    end

    local ok = true
    local function check(name, cond, detail)
        log("%s %s %s", cond and "PASS" or "FAIL", name, detail or "")
        if not cond then ok = false end
    end

    -- 正常帧: 双方都准时发, A 应能拿到 B 的真实输入
    local delay_frames = {}
    for f = 10, 14 do delay_frames[f] = true end
    local held = {}
    local used_match = 0
    for frame = 1, 60 do
        A.frame = frame
        B.frame = frame
        local mask_a = frame * 7
        local mask_b = frame * 11
        A:send_input(frame, mask_a)
        if delay_frames[frame] then
            held[#held + 1] = frame
        else
            B:send_input(frame, mask_b)
        end
        pump()
        if frame == 15 then
            for _, f in ipairs(held) do
                B:send_input(f, f * 11)
            end
            pump()
        end
        local bits = A:remote_bits(frame)
        if bits == nil then
            bits = A:remote_bits(frame - 1) or 0
        end
        A:note_used("R", frame, bits)
        if A:remote_bits(frame) == frame * 11 then
            used_match = used_match + 1
        end
    end
    local rb = A:take_rollback()
    check("late input rollback", rb == 10, "rollback_frame=" .. tostring(rb))
    check("inputs delivered", used_match >= 55, "matched=" .. used_match .. "/60")
    -- 握手后 B 也应收到 A 的输入
    local b_has = 0
    for f = 1, 60 do
        if B:remote_bits(f) ~= nil then b_has = b_has + 1 end
    end
    check("bidirectional", b_has >= 55, "B got " .. b_has .. "/60")
    log("session stats A: sent=%d recv=%d bad=%d predicted=%d rollbacks=%d",
        A.stats.sent, A.stats.recv, A.stats.bad, A.stats.predicted, A.stats.rollbacks)
    a:close()
    b:close()
    return ok
end
return {
    run = test_network_udptest_run,
    session = test_network_udptest_session,
}