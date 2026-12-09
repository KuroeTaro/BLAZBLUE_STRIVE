-- 联机会话逻辑(与游戏解耦, 只用 transport + protocol)
-- 负责: 握手 / 每帧输入冗余发送 / 远端输入缓冲 / 迟到的远端输入 -> 回滚点
local protocol = require("__UNILIB.match.network.protocol")

local S = {}
S.__index = S

local function fuzz_rand(self)
    self.fuzz_state = (self.fuzz_state * 1664525 + 1013904223) % 4294967296
    return self.fuzz_state / 4294967296
end

local function fuzz_rand(self)
    self.fuzz_state = (self.fuzz_state * 1664525 + 1013904223) % 4294967296
    return self.fuzz_state / 4294967296
end

function S.new(sock, opts)
    opts = opts or {}
    local self = setmetatable({}, S)
    self.sock = sock
    self.remote_ip = opts.remote_ip
    self.remote_port = opts.remote_port
    self.local_side = opts.local_side or "L"
    self.remote_side = (self.local_side == "L") and "R" or "L"
    self.session = opts.session or 0x5EED0001
    self.char_l = opts.char_l or 4
    self.char_r = opts.char_r or 4
    self.name = opts.name or "player"
    self.state = "idle"          -- idle -> handshaking -> ready
    self.seq = 0
    self.frame = 0               -- 外部每帧同步进来
    self.last_hello = -10
    self.need_ack = false
    self.acked_session = nil
    self.remote_session = nil
    self.local_inputs = {}       -- frame -> bits
    self.remote_inputs = {}      -- frame -> bits
    self.used = {}               -- frame -> 远端输入实际用过的 bits
    self.rollback_frame = nil
    self.pending_hash = {}
    self.dirty_inputs = {}
    self.max_sent = 0
    self.remote_max = 0
    self.peer_ack = 0
    self.last_ack_sent = -1
    self.rtt = nil
    self.ping_sent = nil
    self.last_recv = -10        -- 最近一次收到有效包的时间(秒), 用于断线判定
    -- 开发者断线注入: 联机 N 秒后丢掉 M 毫秒的收包(只影响本进程)
    self.drop_after = tonumber(os.getenv("NETWORK_UDP_DROP_AFTER") or "")
    self.drop_ms = tonumber(os.getenv("NETWORK_UDP_DROP_MS") or "")
    self.fuzz_loss = tonumber(os.getenv("NETWORK_UDP_LOSS") or "") or 0
    self.fuzz_dup = tonumber(os.getenv("NETWORK_UDP_DUP") or "") or 0
    self.fuzz_jitter = (tonumber(os.getenv("NETWORK_UDP_JITTER_MS") or "") or 0) / 1000
    self.fuzz_reorder = tonumber(os.getenv("NETWORK_UDP_REORDER") or "") or 0
    local default_seed = (self.local_side == "L") and 0x13572468 or 0x24681357
    self.fuzz_state = math.floor(tonumber(os.getenv("NETWORK_UDP_FUZZ_SEED") or "") or default_seed) % 4294967296
    if self.fuzz_state == 0 then self.fuzz_state = 1 end
    self.fuzz_dropped = 0
    self.fuzz_duplicated = 0
    self.out_queue = self.out_queue or {}
    self.fuzz_loss = tonumber(os.getenv("NETWORK_UDP_LOSS") or "") or 0
    self.fuzz_dup = tonumber(os.getenv("NETWORK_UDP_DUP") or "") or 0
    self.fuzz_jitter = (tonumber(os.getenv("NETWORK_UDP_JITTER_MS") or "") or 0) / 1000
    self.fuzz_reorder = tonumber(os.getenv("NETWORK_UDP_REORDER") or "") or 0
    local default_seed = (self.local_side == "L") and 0x13572468 or 0x24681357
    self.fuzz_state = math.floor(tonumber(os.getenv("NETWORK_UDP_FUZZ_SEED") or "") or default_seed) % 4294967296
    if self.fuzz_state == 0 then self.fuzz_state = 1 end
    self.fuzz_dropped = 0
    self.fuzz_duplicated = 0
    self.out_queue = self.out_queue or {}
    self.stats = {sent = 0, recv = 0, bad = 0, rollbacks = 0, predicted = 0}
    return self
end
function S:next_seq()
    self.seq = self.seq + 1
    return self.seq
end
function S:send_hello(ptype)
    local pkt = protocol.pkt_hello(ptype, self:next_seq(), self.session,
        self.char_l, self.char_r, self.name)
    self:send_raw(pkt)
    self.stats.sent = self.stats.sent + 1
end
function S:send_ack(session)
    local pkt = protocol.pkt_hello(protocol.TYPE.HELLO_ACK, self:next_seq(), session,
        self.char_l, self.char_r, self.name)
    self:send_raw(pkt)
    self.stats.sent = self.stats.sent + 1
end
function S:start_handshake()
    self.state = "handshaking"
    self.last_hello = -10
    self:send_hello(protocol.TYPE.HELLO)
end
-- 每帧调用: 收包 + 握手重发
function S:set_latency(ms)
    self.latency = (ms or 0) / 1000
    self.out_queue = self.out_queue or {}
end
function S:send_raw(data)
    if self.fuzz_loss > 0 and fuzz_rand(self) < self.fuzz_loss then
        self.fuzz_dropped = self.fuzz_dropped + 1
        return
    end
    local delay = self.latency or 0
    if self.fuzz_jitter > 0 then delay = delay + fuzz_rand(self) * self.fuzz_jitter end
    if self.fuzz_reorder > 0 and fuzz_rand(self) < self.fuzz_reorder then
        delay = delay + 0.005 + fuzz_rand(self) * 0.03
    end
    local copies = 1
    if self.fuzz_dup > 0 and fuzz_rand(self) < self.fuzz_dup then
        copies = 2
        self.fuzz_duplicated = self.fuzz_duplicated + 1
    end
    for i = 1,copies do
        local at = (self.now or 0) + delay + (i - 1) * 0.001
        if delay > 0 then
            self.out_queue[#self.out_queue + 1] = {at = at, data = data}
        else
            self.sock:send_to(self.remote_ip, self.remote_port, data)
        end
    end
end
function S:flush_out()
    if self.out_queue == nil then
        return
    end
    local now = self.now or 0
    local i = 1
    while i <= #self.out_queue do
        local item = self.out_queue[i]
        if item.at <= now then
            self.sock:send_to(self.remote_ip, self.remote_port, item.data)
            table.remove(self.out_queue, i)
        else
            i = i + 1
        end
    end
end
-- 距离最近一次收到对方包过了多久(秒)
function S:silent_time(now)
    return (now or self.now or 0) - (self.last_recv or -10)
end
function S:update(time_now)
    self.now = time_now
    self:flush_out()
    if self.drop_after ~= nil and self.started_at == nil and self.state == "ready" then
        self.started_at = time_now
    end
    if self.started_at ~= nil and self.drop_after ~= nil and not self.drop_done
    and time_now - self.started_at >= self.drop_after then
        self.drop_done = true
        self.drop_until = time_now + (self.drop_ms or 3000) / 1000
        print(string.format("[net] 开发者断线注入: %.2fs", (self.drop_ms or 3000) / 1000))
    end
    local dropping = self.drop_until ~= nil and time_now < self.drop_until
    local packets = dropping and {} or self.sock:poll()
    for _, p in ipairs(packets) do
        local pkt = protocol.decode(p.data)
        if pkt == nil then
            self.stats.bad = self.stats.bad + 1
        else
            self.stats.recv = self.stats.recv + 1
            self.last_recv = time_now
            self:handle(pkt)
        end
    end
    if self.state == "ready" then
        self:retransmit()
        local ack = self:confirmed_frame()
        self.ack_tick = (self.ack_tick or 0) + 1
        if ack ~= self.last_ack_sent or self.ack_tick >= 10 then
            self.last_ack_sent = ack
            self.ack_tick = 0
            self:send_raw(protocol.pkt_ack(self:next_seq(), ack))
        end
    end
    if self.state == "handshaking" and (time_now - self.last_hello) > 0.25 then
        self.last_hello = time_now
        self:send_hello(protocol.TYPE.HELLO)
    end
end
function S:handle(pkt)
    local T = protocol.TYPE
    if pkt.type == T.HELLO or pkt.type == T.HELLO_ACK then
        local info = protocol.read_hello(pkt)
        if info then
            if pkt.type == T.HELLO then
                -- 被连接方: 回一个带对方 session 的 ACK
                self.remote_session = info.session
                if self.acked_session ~= info.session then
                    self.acked_session = info.session
                    self:send_ack(info.session)
                end
                if self.state ~= "ready" then
                    self.state = "ready"
                end
            elseif info.session == self.session then
                -- 发起方: 看到自己的 session 被确认
                self.state = "ready"
            end
        end
    elseif pkt.type == T.INPUT then
        local inp = protocol.read_input(pkt)
        if inp then
            local prev = self.remote_inputs[inp.frame]
            self.remote_inputs[inp.frame] = inp.mask
            self.dirty_inputs[inp.frame] = true
            if inp.frame > (self.remote_max or 0) then
                self.remote_max = inp.frame
            end
            if prev ~= inp.mask and self.used[inp.frame] ~= nil
            and self.used[inp.frame] ~= inp.mask and inp.frame <= self.frame then
                -- 这一帧已经用预测值算过了, 要回滚
                if self.rollback_frame == nil or inp.frame < self.rollback_frame then
                    self.rollback_frame = inp.frame
                end
            end
        end
    elseif pkt.type == T.RESYNC_REQ then
        local req = protocol.read_resync_req(pkt)
        if req ~= nil and self.on_resync_req ~= nil then
            self.on_resync_req(req.frame, req.hash)
        end
    elseif pkt.type == T.RESYNC_INPUT then
        local data = protocol.read_resync_input(pkt)
        if data ~= nil and self.on_resync_input ~= nil then
            self.on_resync_input(data.from, data.hash, data.entries)
        end
    elseif pkt.type == T.RESYNC_RESET_REQ then
        if self.on_resync_reset_req ~= nil then
            self.on_resync_reset_req()
        end
    elseif pkt.type == T.RESYNC_RESET then
        local data = protocol.read_resync_reset(pkt)
        if data ~= nil and self.on_resync_reset ~= nil then
            self.on_resync_reset(data.from, data.to, data.entries)
        end
    elseif pkt.type == T.RESYNC_ACK then
        local frame = protocol.read_resync_ack(pkt)
        if frame ~= nil and self.on_resync_ack ~= nil then
            self.on_resync_ack(frame)
        end
    elseif pkt.type == T.ACK then
        local ack, build = protocol.read_ack(pkt)
        if #pkt.payload < 8 and self.build_warned ~= true then
            self.build_warned = true
            print("[net] BUILD MISMATCH: peer is running an older build (no build field)")
        end
        if build ~= nil and build ~= protocol.BUILD and self.build_warned ~= true then
            self.build_warned = true
            print(string.format("[net] BUILD MISMATCH local=%d remote=%d",
                protocol.BUILD, build))
        end
        if ack ~= nil and ack > self.peer_ack then
            self.peer_ack = ack
        end
    elseif pkt.type == T.HASH then
        local info = protocol.read_hash(pkt)
        if info then
            self.pending_hash[info.frame] = info.hash
        end
    elseif pkt.type == T.PING then
        local t = protocol.read_t(pkt)
        if t then
            local pong = protocol.pkt_ping(T.PONG, self:next_seq(), t)
            self:send_raw(pong)
        end
    elseif pkt.type == T.PONG then
        local t = protocol.read_t(pkt)
        if t and self.ping_sent and self.ping_sent.t == t then
            self.rtt = love.timer.getTime() - self.ping_sent.time
        end
    end
end
function S:ready()
    return self.state == "ready"
end
function S:set_frame(frame)
    self.frame = frame
end
-- 握手完成后等一小段再一起起跑(两边各自计时, 误差毫秒级)
function S:started(now)
    if self.state ~= "ready" then
        return false
    end
    if self.start_at == nil then
        self.start_at = now + 0.5
    end
    return now >= self.start_at
end
-- 连续收到的最远帧(用于确认帧/回收快照)
function S:confirmed_frame()
    local f = self.confirmed or 0
    while self.remote_inputs[f + 1] ~= nil do
        f = f + 1
    end
    self.confirmed = f
    return f
end
-- 发送本地输入: 冗余最近 8 帧(丢包/迟到时靠重发补齐)
function S:send_input(frame, bits)
    self.local_inputs[frame] = bits
    if frame > self.max_sent then
        self.max_sent = frame
    end
    self.stats.sent = self.stats.sent + 1
    -- 冗余: 每个包带最近 8 帧输入, 丢一两个包也能补齐(不依赖 ACK 往返)
    for back = 0, 7 do
        local f = frame - back
        if f >= 1 and self.local_inputs[f] ~= nil then
            local pkt = protocol.pkt_input(self:next_seq(), f, self.local_inputs[f])
            self:send_raw(pkt)
        end
    end
end
-- 把收到的远端输入写进仿真的输入表(只补缺, 不覆盖已有)
function S:send_hash(frame, hash)
    local pkt = protocol.pkt_hash(self:next_seq(), frame, hash)
    self:send_raw(pkt)
end
function S:apply_to(input, side)
    local table_side = input[side]
    -- 只同步有变化的帧(最新的包是权威值, 迟到的修正要覆盖旧预测)
    local log_from = tonumber(os.getenv("NETWORK_INPUTLOG_FROM") or "55")
    local log_to = tonumber(os.getenv("NETWORK_INPUTLOG_TO") or "65")
    for f in pairs(self.dirty_inputs) do
        local bits = self.remote_inputs[f]
        -- 迟到的权威输入必须覆盖旧预测(两边都以收到的包为准)
        if bits ~= nil and table_side[f] ~= bits then
            if os.getenv("NETWORK_UDP_INPUTLOG") == "1"
            and f >= log_from and f <= log_to then
                print(string.format("[fix] side=%s f=%d old=%s new=%s",
                    tostring(side), f, tostring(table_side[f]), tostring(bits)))
            end
            table_side[f] = bits
        end
    end
    self.dirty_inputs = {}
end
-- 重传对方还没确认的输入(补 UDP 丢包)
function S:retransmit()
    if self.max_sent <= self.peer_ack then
        return
    end
    -- 对方落后太多说明是"我方领先", 不是丢包, 不要灌旧帧
    if self.max_sent - self.peer_ack > 32 then
        return
    end
    local from = self.peer_ack + 1
    local to = math.min(self.max_sent, from + 7)
    for f = from,to do
        if self.local_inputs[f] ~= nil then
            local pkt = protocol.pkt_input(self:next_seq(), f, self.local_inputs[f])
            self:send_raw(pkt)
        end
    end
end
function S:remote_bits(frame)
    return self.remote_inputs[frame]
end
-- 记录"这一帧实际用了哪个输入", 用于判断迟到输入是否要回滚
function S:note_used(side, frame, bits)
    if side ~= self.remote_side then
        return
    end
    if self.remote_inputs[frame] == nil then
        self.stats.predicted = self.stats.predicted + 1
    end
    self.used[frame] = bits
end
function S:take_rollback()
    local f = self.rollback_frame
    self.rollback_frame = nil
    if f ~= nil then
        self.stats.rollbacks = self.stats.rollbacks + 1
    end
    return f
end
return S