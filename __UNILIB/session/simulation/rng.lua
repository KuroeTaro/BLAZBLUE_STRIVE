-- 确定性随机数(整数状态, 可快照)
-- 用 LuaJIT 的 bit 库做 32 位运算, 结果与平台无关
local SIMULATION_GAME_SCENE_RNG_DEFAULT_SEED = 0x1F2E3D4C
local rng_bit = require("bit")
local function rng_next(rng)
    -- xorshift32, 返回 [0,1)
    local x = rng.s
    x = rng_bit.bxor(x,rng_bit.lshift(x,13))
    x = rng_bit.bxor(x,rng_bit.rshift(x,17))
    x = rng_bit.bxor(x,rng_bit.lshift(x,5))
    rng.s = x
    return (x % 4294967296)/4294967296
end
local function rng_random(rng,a,b)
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
local simulation_game_scene_rng_new
local simulation_game_scene_fx_rng_reseed
local simulation_game_scene_install_random
local simulation_game_scene_snapshot_rng
local simulation_game_scene_restore_rng
function simulation_game_scene_rng_new(seed)
    local s = rng_bit.tobit(seed or SIMULATION_GAME_SCENE_RNG_DEFAULT_SEED)
    if s == 0 then
        s = rng_bit.tobit(SIMULATION_GAME_SCENE_RNG_DEFAULT_SEED)
    end
    return {s = s}
end
-- 当前生效的随机流: 判定流 / 表现流
-- 场景初始化(建角色)发生在 network_init 之前, 那时也必须用确定性随机,
-- 否则两端初始状态就不同(整局从第 1 帧起全部分叉)
local BOOT_RNG = simulation_game_scene_rng_new(0x13572468)
local function random_active_rng()
    if NETWORK == nil or SIMULATION.sim_rng == nil or SIMULATION.fx_rng == nil then
        return BOOT_RNG
    end
    -- 默认用表现流: 只有 update_game_scene_core 内部才是判定流.
    if SIMULATION.rng_mode == "sim" then
        return SIMULATION.sim_rng
    end
    return SIMULATION.fx_rng
end
local function simulation_game_scene_random(a,b)
    return rng_random(random_active_rng(),a,b)
end
-- 表现流用帧号派生, 不推进判定流
function simulation_game_scene_fx_rng_reseed(frame,index)
    local seed = rng_bit.bxor(rng_bit.tobit(frame*2654435761 + (index or 0)),0x9E3779B9)
    SIMULATION.fx_rng = simulation_game_scene_rng_new(seed)
end
function simulation_game_scene_install_random()
    if game_mode_is_online() then
        SIMULATION.math_random_installed = true
    end
    math.random = simulation_game_scene_random
end
function simulation_game_scene_snapshot_rng()
    return {
        sim = SIMULATION.sim_rng.s,
        fx = SIMULATION.fx_rng.s
    }
end
function simulation_game_scene_restore_rng(snap)
    if not snap then
        return
    end
    SIMULATION.sim_rng.s = snap.sim
    SIMULATION.fx_rng.s = snap.fx
end
local R = {
    new = simulation_game_scene_rng_new,
    fx_rng_reseed = simulation_game_scene_fx_rng_reseed,
    install_random = simulation_game_scene_install_random,
    snapshot = simulation_game_scene_snapshot_rng,
    restore = simulation_game_scene_restore_rng,
}

return R

