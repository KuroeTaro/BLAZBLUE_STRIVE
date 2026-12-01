-- UDP 报文编解码
-- 头: "NP" | ver(1) | type(1) | seq(u32 LE)   共 8 字节
local M = {}
M.VERSION = 1
-- 构建号: 只要改动了会影响仿真的东西就 +1, 握手时对不上会直接报错
M.BUILD = 13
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
    ACK = 8
}
local function u8(n) return string.char(n % 256) end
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