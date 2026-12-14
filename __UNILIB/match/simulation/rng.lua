-- 确定性随机数(整数状态, 可快照)
-- 用 LuaJIT 的 bit 库做 32 位运算, 结果与平台无关
local rng_bit = require("bit")
local BOOT_RNG
local RNG_DEFAULT_SEED
local SEED_FX
local SEED_SIM
local _random
local fx_rng_reseed
local random_active_rng
local restore_rng
local rng_new
local rng_next
local rng_random
local snapshot_rng
function _random(a,b)
    return rng_random(random_active_rng(),a,b)
end
function fx_rng_reseed(frame,index)
    -- 表现流用帧号派生, 不推进判定流
    local seed = rng_bit.bxor(rng_bit.tobit(frame*2654435761 + (index or 0)),0x9E3779B9)
    UNILIB._global.SIMULATION.fx_rng = rng_new(seed)
end
function random_active_rng()
    -- network_init 之前(场景初始化建角色时)还没有判定流 / 表现流, 用开机随机流
    if UNILIB._global.SIMULATION.sim_rng == nil or UNILIB._global.SIMULATION.fx_rng == nil then
        return BOOT_RNG
    end
    -- 默认用表现流: 只有 update_game_scene_core 内部才是判定流.
    if UNILIB._global.SIMULATION.rng_mode == "sim" then
        return UNILIB._global.SIMULATION.sim_rng
    end
    return UNILIB._global.SIMULATION.fx_rng
end
function restore_rng(snap)
    if not snap then
        return
    end
    UNILIB._global.SIMULATION.sim_rng.s = snap.sim
    UNILIB._global.SIMULATION.fx_rng.s = snap.fx
end
RNG_DEFAULT_SEED = 0x1F2E3D4C
-- 判定流 / 表现流的开局种子(开机随机流也用判定流种子), 所有建流的地方都用这两个
SEED_SIM = 0x13572468
SEED_FX = 0x24681357
function rng_new(seed)
    local s = rng_bit.tobit(seed or RNG_DEFAULT_SEED)
    if s == 0 then
        s = rng_bit.tobit(RNG_DEFAULT_SEED)
    end
    return {s = s}
end
function rng_next(rng)
    -- xorshift32, 返回 [0,1)
    local x = rng.s
    x = rng_bit.bxor(x,rng_bit.lshift(x,13))
    x = rng_bit.bxor(x,rng_bit.rshift(x,17))
    x = rng_bit.bxor(x,rng_bit.lshift(x,5))
    rng.s = x
    return (x % 4294967296)/4294967296
end
function rng_random(rng,a,b)
    -- 与 math.random 参数兼容: () / (n) / (a,b)
    local r = rng_next(rng)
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
function snapshot_rng()
    return {
        sim = UNILIB._global.SIMULATION.sim_rng.s,
        fx = UNILIB._global.SIMULATION.fx_rng.s
    }
end
-- 当前生效的随机流: 判定流 / 表现流
-- 场景初始化(建角色)发生在 network_init 之前, 那时也必须用确定性随机,
-- 否则两端初始状态就不同(整局从第 1 帧起全部分叉)
BOOT_RNG = rng_new(SEED_SIM)
-- 将数学设置默认为这套固定种子随机数
math.random = _random
local R = {
    fx_rng_reseed = fx_rng_reseed,
    new = rng_new,
    -- 推进一步, 返回 [0,1)(测试用的确定性随机也用这个, 不要再各写一套 LCG)
    next = rng_next,
    SEED_FX = SEED_FX,
    SEED_SIM = SEED_SIM,
    restore = restore_rng,
    snapshot = snapshot_rng,
}
return R