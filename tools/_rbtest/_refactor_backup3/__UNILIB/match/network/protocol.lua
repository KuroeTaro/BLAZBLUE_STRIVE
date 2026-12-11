-- UDP 报文编解码
-- 头: "NP" | ver(1) | type(1) | seq(u32 LE)   共 8 字节
local BUILD
local MAGIC_1
local MAGIC_2
local TYPE
local VERSION
local decode
local encode
local pkt_ack
local pkt_desync
local pkt_hash
local pkt_hello
local pkt_input
local pkt_ping
local r32
local read_ack
local read_desync
local read_hash
local read_hello
local read_input
local read_t
local u32
local u8
-- 构建号: 只要改动了会影响仿真的东西就 +1, 握手时对不上会直接报错
BUILD = 21
function decode(data)
    if type(data) ~= "string" or #data < 8 then
        return nil, "short"
    end
    local a,b,ver,ptype = data:byte(1,4)
    if a ~= MAGIC_1 or b ~= MAGIC_2 then
        return nil, "magic"
    end
    if ver ~= VERSION then
        return nil, "version"
    end
    local seq = r32(data, 5)
    return {type = ptype, seq = seq, payload = data:sub(9)}
end
function encode(ptype, seq, payload)
    payload = payload or ""
    return string.char(MAGIC_1, MAGIC_2, VERSION, ptype) .. u32(seq) .. payload
end
MAGIC_1 = 78 -- N
MAGIC_2 = 80 -- P
-- ACK: ack(u32)  -- 我已经连续收到的对方帧号
function pkt_ack(seq, ack)
    return encode(TYPE.ACK, seq, u32(ack) .. u32(BUILD))
end
-- DESYNC: frame(u32)
function pkt_desync(seq, frame)
    return encode(TYPE.DESYNC, seq, u32(frame))
end
-- HASH: frame(u32) hash(u32)
function pkt_hash(seq, frame, hash)
    return encode(TYPE.HASH, seq, u32(frame) .. u32(hash))
end
-- HELLO / HELLO_ACK: session(u32) char_l(u8) char_r(u8) name_len(u8) name
function pkt_hello(ptype, seq, session, char_l, char_r, name)
    name = tostring(name or "")
    if #name > 32 then name = name:sub(1,32) end
    return encode(ptype, seq, u32(session) .. u8(char_l) .. u8(char_r)
        .. u8(#name) .. name)
end
-- INPUT: frame(u32) bits(u32)
function pkt_input(seq, frame, mask)
    return encode(TYPE.INPUT, seq, u32(frame) .. u32(mask))
end
-- PING/PONG: t(u32)
function pkt_ping(ptype, seq, t)
    return encode(ptype, seq, u32(t))
end
function r32(s, off)
    local a,b,c,d = s:byte(off, off + 3)
    if not a then return nil end
    return a + b * 256 + c * 65536 + d * 16777216
end
-- 返回 ack, build
function read_ack(pkt)
    return r32(pkt.payload, 1), r32(pkt.payload, 5)
end
function read_desync(pkt)
    return r32(pkt.payload, 1)
end
function read_hash(pkt)
    local frame = r32(pkt.payload, 1)
    local hash = r32(pkt.payload, 5)
    if frame == nil then return nil end
    return {frame = frame, hash = hash}
end
function read_hello(pkt)
    local p = pkt.payload
    local session = r32(p, 1)
    local cl, cr, nl = p:byte(5, 7)
    if session == nil or cl == nil then return nil end
    return {session = session, char_l = cl, char_r = cr, name = p:sub(8, 7 + (nl or 0))}
end
function read_input(pkt)
    local payload = pkt.payload
    local frame = r32(payload, 1)
    local mask = r32(payload, 5)
    if frame == nil or mask == nil then return nil end
    return {frame = frame, mask = mask}
end
function read_t(pkt)
    return r32(pkt.payload, 1)
end
TYPE = {
    HELLO = 1,
    HELLO_ACK = 2,
    INPUT = 3,
    PING = 4,
    PONG = 5,
    BYE = 6,
    HASH = 7,
    ACK = 8,
    -- 9..14 曾用于重连帧对齐/全量重同步(已删除), 新类型从 15 开始编号
    DESYNC = 15,        -- frame(u32): 我确认了这一帧 desync, 对局停止
}
function u32(n)
    n = n % 4294967296
    return string.char(n % 256, math.floor(n / 256) % 256,
        math.floor(n / 65536) % 256, math.floor(n / 16777216) % 256)
end
function u8(n) return string.char(n % 256) end
VERSION = 1
return {
    BUILD = BUILD,
    decode = decode,
    encode = encode,
    MAGIC_1 = MAGIC_1,
    MAGIC_2 = MAGIC_2,
    pkt_ack = pkt_ack,
    pkt_desync = pkt_desync,
    pkt_hash = pkt_hash,
    pkt_hello = pkt_hello,
    pkt_input = pkt_input,
    pkt_ping = pkt_ping,
    r32 = r32,
    read_ack = read_ack,
    read_desync = read_desync,
    read_hash = read_hash,
    read_hello = read_hello,
    read_input = read_input,
    read_t = read_t,
    TYPE = TYPE,
    u32 = u32,
    VERSION = VERSION,
}