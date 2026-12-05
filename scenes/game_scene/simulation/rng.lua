-- 确定性随机数(整数状态, 可快照)
-- 用 LuaJIT 的 bit 库做 32 位运算, 结果与平台无关
GAME_SCENE_SIMULATION_RNG_DEFAULT_SEED = 0x1F2E3D4C
local rng_bit = require("bit")
local function game_scene_simulation_rng_next(rng)
    -- xorshift32, 返回 [0,1)
    local x = rng.s
    x = rng_bit.bxor(x,rng_bit.lshift(x,13))
    x = rng_bit.bxor(x,rng_bit.rshift(x,17))
    x = rng_bit.bxor(x,rng_bit.lshift(x,5))
    rng.s = x
    return (x % 4294967296)/4294967296
end
local function game_scene_simulation_rng_random(rng,a,b)
    -- 与 math.random 参数兼容: () / (n) / (a,b)
    local r = game_scene_simulation_rng_next(rng)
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
function game_scene_simulation_rng_new(seed)
    local s = rng_bit.tobit(seed or GAME_SCENE_SIMULATION_RNG_DEFAULT_SEED)
    if s == 0 then
        s = rng_bit.tobit(GAME_SCENE_SIMULATION_RNG_DEFAULT_SEED)
    end
    return {s = s}
end
-- 当前生效的随机流: 判定流 / 表现流
-- 场景初始化(建角色)发生在 network_init 之前, 那时也必须用确定性随机,
-- 否则两端初始状态就不同(整局从第 1 帧起全部分叉)
local BOOT_RNG = game_scene_simulation_rng_new(0x13572468)
local function game_scene_simulation_random_active_rng()
    if NETWORK == nil or NETWORK.sim_rng == nil or NETWORK.fx_rng == nil then
        return BOOT_RNG
    end
    -- 默认用表现流: 只有 update_game_scene_core 内部才是判定流.
    if NETWORK.rng_mode == "sim" then
        return NETWORK.sim_rng
    end
    return NETWORK.fx_rng
end
local function game_scene_simulation_random(a,b)
    return game_scene_simulation_rng_random(game_scene_simulation_random_active_rng(),a,b)
end
-- 表现流用帧号派生, 不推进判定流
function game_scene_simulation_fx_rng_reseed(frame,index)
    local seed = rng_bit.bxor(rng_bit.tobit(frame*2654435761 + (index or 0)),0x9E3779B9)
    NETWORK.fx_rng = game_scene_simulation_rng_new(seed)
end
function game_scene_simulation_install_random()
    if game_mode_is_online() then
        NETWORK.math_random_installed = true
    end
    math.random = game_scene_simulation_random
end
function game_scene_simulation_snapshot_rng()
    return {
        sim = NETWORK.sim_rng.s,
        fx = NETWORK.fx_rng.s
    }
end
function game_scene_simulation_restore_rng(snap)
    if not snap then
        return
    end
    NETWORK.sim_rng.s = snap.sim
    NETWORK.fx_rng.s = snap.fx
end
