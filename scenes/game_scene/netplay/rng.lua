-- 确定性随机数(整数状态, 可快照)
-- 用 LuaJIT 的 bit 库做 32 位运算, 结果与平台无关
local rng_bit = require("bit")

NETPLAY_RNG_DEFAULT_SEED = 0x1F2E3D4C

function netplay_rng_new(seed)
    local s = rng_bit.tobit(seed or NETPLAY_RNG_DEFAULT_SEED)
    if s == 0 then
        s = rng_bit.tobit(NETPLAY_RNG_DEFAULT_SEED)
    end
    return {s = s}
end
-- xorshift32, 返回 [0,1)
function netplay_rng_next(rng)
    local x = rng.s
    x = rng_bit.bxor(x,rng_bit.lshift(x,13))
    x = rng_bit.bxor(x,rng_bit.rshift(x,17))
    x = rng_bit.bxor(x,rng_bit.lshift(x,5))
    rng.s = x
    return (x % 4294967296)/4294967296
end
-- 与 math.random 参数兼容: () / (n) / (a,b)
function netplay_rng_random(rng,a,b)
    local r = netplay_rng_next(rng)
    if a == nil then
        return r
    end
    if b == nil then
        local n = math.floor(a)
        if n < 1 then n = 1 end
        return math.floor(r*n) + 1
    end
    local lo = math.floor(a)
    local hi = math.floor(b)
    if hi < lo then lo,hi = hi,lo end
    return math.floor(r*(hi - lo + 1)) + lo
end
-- 当前生效的随机流: 判定流 / 表现流
function netplay_random_active_rng()
    if NETPLAY and NETPLAY.rng_mode == "fx" then
        return NETPLAY.fx_rng
    end
    return NETPLAY.sim_rng
end
function netplay_random(a,b)
    return netplay_rng_random(netplay_random_active_rng(),a,b)
end
-- 表现流用帧号派生, 不推进判定流
function netplay_fx_rng_reseed(frame,index)
    local seed = rng_bit.bxor(rng_bit.tobit(frame*2654435761 + (index or 0)),0x9E3779B9)
    NETPLAY.fx_rng = netplay_rng_new(seed)
end
function netplay_install_random()
    NETPLAY.math_random_installed = true
    math.random = netplay_random
end
function netplay_snapshot_rng()
    return {
        sim = NETPLAY.sim_rng.s,
        fx = NETPLAY.fx_rng.s
    }
end
function netplay_restore_rng(snap)
    if not snap then
        return
    end
    NETPLAY.sim_rng.s = snap.sim
    NETPLAY.fx_rng.s = snap.fx
end
