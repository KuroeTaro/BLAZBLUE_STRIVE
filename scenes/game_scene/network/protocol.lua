-- UDP 报文编解码
-- 头: "NP" | ver(1) | type(1) | seq(u32 LE)   共 8 字节
local M = {}
M.VERSION = 1
-- 构建号: 只要改动了会影响仿真的东西就 +1, 握手时对不上会直接报错
M.BUILD = 16
M.MAGIC_1 = 78 -- N
M.MAGIC_2 = 80 -- P
M.TYPE = {
    HELLO = 1,
    HELLO_ACK = 2,
    INPUT = 3,
    PING = 4,
    PONG = 5,
    BYE = 6,
    HASH = 7,
    ACK = 8,
    -- 断线重连: 帧对齐/全量重同步
    RESYNC_REQ = 9,     -- frame(u32) hash(u32): 我在这一帧, 你的这一帧 hash 是多少
    RESYNC_INPUT = 10,  -- from(u32) hash(u32) count(u16) then count*(bitsL u32,bitsR u32)
    RESYNC_ACK = 11,    -- frame(u32): 已对齐到这一帧
    SNAP_CHUNK = 12,    -- frame(u32) hash(u32) total(u16) index(u16) data
    RESYNC_RESET_REQ = 13,  -- 无 payload: 增量对齐失败, 请把 1..你当前帧 的输入全发过来
    RESYNC_RESET = 14,      -- from(u32) to(u32) count(u16) then count*(bitsL u32,bitsR u32)
}
local function u8(n) return string.char(n % 256) end
local function u16(n)
    n = n % 65536
    return string.char(n % 256, math.floor(n / 256) % 256)
end
local function r16(s, off)
    local a,b = s:byte(off, off + 1)
    if not a then return nil end
    return a + b * 256
end
local function u32(n)
    n = n % 4294967296
    return string.char(n % 256, math.floor(n / 256) % 256,
        math.floor(n / 65536) % 256, math.floor(n / 16777216) % 256)
end
local function r32(s, off)
    local a,b,c,d = s:byte(off, off + 3)
    if not a then return nil end
    return a + b * 256 + c * 65536 + d * 16777216
end
M.u32 = u32
M.r32 = r32
function M.encode(ptype, seq, payload)
    payload = payload or ""
    return string.char(M.MAGIC_1, M.MAGIC_2, M.VERSION, ptype) .. u32(seq) .. payload
end
function M.decode(data)
    if type(data) ~= "string" or #data < 8 then
        return nil, "short"
    end
    local a,b,ver,ptype = data:byte(1,4)
    if a ~= M.MAGIC_1 or b ~= M.MAGIC_2 then
        return nil, "magic"
    end
    if ver ~= M.VERSION then
        return nil, "version"
    end
    local seq = r32(data, 5)
    return {type = ptype, seq = seq, payload = data:sub(9)}
end
-- HELLO / HELLO_ACK: session(u32) char_l(u8) char_r(u8) name_len(u8) name
function M.pkt_hello(ptype, seq, session, char_l, char_r, name)
    name = tostring(name or "")
    if #name > 32 then name = name:sub(1,32) end
    return M.encode(ptype, seq, u32(session) .. u8(char_l) .. u8(char_r)
        .. u8(#name) .. name)
end
function M.read_hello(pkt)
    local p = pkt.payload
    local session = r32(p, 1)
    local cl, cr, nl = p:byte(5, 7)
    if session == nil or cl == nil then return nil end
    return {session = session, char_l = cl, char_r = cr, name = p:sub(8, 7 + (nl or 0))}
end
-- INPUT: frame(u32) mask(u32)
-- INPUT: frame(u32) bits(u32) state_lo(u32) state_hi(u8)
function M.pkt_input(seq, frame, mask, state)
    state = state or 0
    return M.encode(M.TYPE.INPUT, seq, u32(frame) .. u32(mask) ..
        u32(state % 4294967296) .. u8(math.floor(state / 4294967296) % 256))
end
function M.read_input(pkt)
    local payload = pkt.payload
    local frame = r32(payload, 1)
    local mask = r32(payload, 5)
    if frame == nil or mask == nil then return nil end
    local lo = r32(payload, 9)
    local hi = payload:byte(13)
    local state = 0
    if lo ~= nil and hi ~= nil then
        state = lo + hi * 4294967296
    end
    return {frame = frame, mask = mask, state = state}
end
-- PING/PONG: t(u32)
function M.pkt_ping(ptype, seq, t)
    return M.encode(ptype, seq, u32(t))
end
function M.read_t(pkt)
    return r32(pkt.payload, 1)
end
-- ACK: ack(u32)  -- 我已经连续收到的对方帧号
function M.pkt_ack(seq, ack)
    return M.encode(M.TYPE.ACK, seq, u32(ack) .. u32(M.BUILD))
end
-- 返回 ack, build
function M.read_ack(pkt)
    return r32(pkt.payload, 1), r32(pkt.payload, 5)
end
-- RESYNC_REQ: frame(u32) hash(u32)
function M.pkt_resync_req(seq, frame, hash)
    return M.encode(M.TYPE.RESYNC_REQ, seq, u32(frame) .. u32(hash))
end
function M.read_resync_req(pkt)
    local frame = r32(pkt.payload, 1)
    local hash = r32(pkt.payload, 5)
    if frame == nil or hash == nil then return nil end
    return {frame = frame, hash = hash}
end
-- RESYNC_INPUT: from(u32) hash(u32) count(u16) then count*(bitsL u32, bitsR u32)
-- from = 数据的第一个帧号(不含), 实际覆盖 from+1 .. from+count
function M.pkt_resync_input(seq, from, hash, entries)
    local parts = {u32(from), u32(hash), u16(#entries)}
    for i = 1,#entries do
        parts[#parts + 1] = u32(entries[i][1])
        parts[#parts + 1] = u32(entries[i][2])
    end
    return M.encode(M.TYPE.RESYNC_INPUT, seq, table.concat(parts))
end
function M.read_resync_input(pkt)
    local p = pkt.payload
    local from = r32(p, 1)
    local hash = r32(p, 5)
    local count = r16(p, 9)
    if from == nil or hash == nil or count == nil then return nil end
    local entries = {}
    local off = 11
    for i = 1,count do
        local l = r32(p, off)
        local r = r32(p, off + 4)
        if l == nil or r == nil then return nil end
        entries[i] = {l, r}
        off = off + 8
    end
    return {from = from, hash = hash, entries = entries}
end
-- RESYNC_RESET_REQ: 无 payload
function M.pkt_resync_reset_req(seq)
    return M.encode(M.TYPE.RESYNC_RESET_REQ, seq, "")
end
-- RESYNC_RESET: from(u32) to(u32) count(u16) then count*(bitsL u32, bitsR u32)
-- 覆盖 from+1 .. from+count, to 是这一轮全量重同步的目标帧
function M.pkt_resync_reset(seq, from, to, entries)
    local parts = {u32(from), u32(to), u16(#entries)}
    for i = 1,#entries do
        parts[#parts + 1] = u32(entries[i][1])
        parts[#parts + 1] = u32(entries[i][2])
    end
    return M.encode(M.TYPE.RESYNC_RESET, seq, table.concat(parts))
end
function M.read_resync_reset(pkt)
    local p = pkt.payload
    local from = r32(p, 1)
    local to = r32(p, 5)
    local count = r16(p, 9)
    if from == nil or to == nil or count == nil then return nil end
    local entries = {}
    local off = 11
    for i = 1,count do
        local l = r32(p, off)
        local r = r32(p, off + 4)
        if l == nil or r == nil then return nil end
        entries[i] = {l, r}
        off = off + 8
    end
    return {from = from, to = to, entries = entries}
end
-- RESYNC_ACK: frame(u32)
function M.pkt_resync_ack(seq, frame)
    return M.encode(M.TYPE.RESYNC_ACK, seq, u32(frame))
end
function M.read_resync_ack(pkt)
    return r32(pkt.payload, 1)
end
-- SNAP_CHUNK: frame(u32) hash(u32) total(u16) index(u16) data
function M.pkt_snap_chunk(seq, frame, hash, total, index, data)
    return M.encode(M.TYPE.SNAP_CHUNK, seq,
        u32(frame) .. u32(hash) .. u16(total) .. u16(index) .. data)
end
function M.read_snap_chunk(pkt)
    local p = pkt.payload
    local frame = r32(p, 1)
    local hash = r32(p, 5)
    local total = r16(p, 9)
    local index = r16(p, 11)
    if frame == nil or hash == nil or total == nil or index == nil then return nil end
    return {frame = frame, hash = hash, total = total, index = index, data = p:sub(13)}
end
-- HASH: frame(u32) hash(u32)
function M.pkt_hash(seq, frame, hash)
    return M.encode(M.TYPE.HASH, seq, u32(frame) .. u32(hash))
end
function M.read_hash(pkt)
    local frame = r32(pkt.payload, 1)
    local hash = r32(pkt.payload, 5)
    if frame == nil then return nil end
    return {frame = frame, hash = hash}
end
return M