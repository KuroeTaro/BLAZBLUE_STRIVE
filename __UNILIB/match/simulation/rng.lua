-- 确定性随机数(整数状态)
-- 用 LuaJIT 的 bit 库做 32 位运算, 结果与平台无关
-- 只有一条随机流 UNILIB._global.SIMULATION.rng: 每个仿真帧开始时按帧号重新播种(reseed),
--   回滚重算同一帧得到同样的序列; draw / HUD 在帧末消耗的随机数会被下一帧的 reseed 盖掉, 影响不到仿真.
--   所以随机流不用快照 / 还原, 也不进判定 hash.
--   (以前分判定流 / 表现流两条, 但从来没有地方切到判定流, 12-16 合并)
local rng_bit = require("bit")
local BOOT_RNG
local BOOT_SEED
local RNG_DEFAULT_SEED
local START_SEED
local _random
local active_rng
local reseed
local rng_new
local rng_next
local rng_random
local start
function _random(a,b)
    return rng_random(active_rng(),a,b)
end
function active_rng()
    -- network_init 之前(场景初始化建角色时)还没有随机流, 用开机随机流
    local rng = UNILIB._global.SIMULATION.rng
    if rng == nil then
        return BOOT_RNG
    end
    return rng
end
-- 开机随机流种子: 场景初始化(建角色)发生在 network_init 之前, 那时也必须用确定性随机,
-- 否则两端初始状态就不同(整局从第 1 帧起全部分叉)
BOOT_SEED = 0x13572468
function reseed(frame)
    -- 每个仿真帧开始时调用(network_step / network_resim_frames): 种子只由帧号决定
    local seed = rng_bit.bxor(rng_bit.tobit(frame*2654435761),0x9E3779B9)
    UNILIB._global.SIMULATION.rng = rng_new(seed)
end
RNG_DEFAULT_SEED = 0x1F2E3D4C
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
-- network_init 时建流(离线模式不走 network_step, 不会按帧重新播种, 整局一直用这条)
function start()
    UNILIB._global.SIMULATION.rng = rng_new(START_SEED)
end
START_SEED = 0x24681357
BOOT_RNG = rng_new(BOOT_SEED)
-- 将数学设置默认为这套固定种子随机数
math.random = _random
local R = {
    new = rng_new,
    -- 推进一步, 返回 [0,1)(测试用的确定性随机也用这个, 不要再各写一套 LCG)
    next = rng_next,
    reseed = reseed,
    start = start,
}
return R
