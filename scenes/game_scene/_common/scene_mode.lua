-- game_scene 的模式枚举与调度骨架
-- 阶段2: 只建立"当前模式 + 模式钩子"这一层, 不改动 update 流程
-- 其它场景的 GAME_MODE 仍然保留, 这里只是在 game_scene 内做一次映射

GAME_SCENE_MODE = {
    LOCAL_TRAINING  = "local_training",
    LOCAL_MATCH     = "local_match",
    ONLINE_TRAINING = "online_training",
    ONLINE_MATCH    = "online_match",
    REPLAY          = "replay",
    DEV_MANUAL      = "dev_manual",
    DEV_CASE        = "dev_case",
}

GAME_SCENE_CURRENT_MODE = nil
GAME_SCENE_MODE_TABLE = {}

local MODE_DIR = "scenes.game_scene.modes."

-- 启动时决定当前模式(env 优先, 然后 GAME_MODE)
function game_scene_mode_resolve()
    if os.getenv("NETPLAY_SELFTEST") == "1"
    or os.getenv("NETPLAY_VFX_TEST") == "1"
    or os.getenv("NETPLAY_UDP_TEST") == "1" then
        return GAME_SCENE_MODE.DEV_CASE
    end
    if os.getenv("NETPLAY_LOCAL_TEST") == "1" then
        return GAME_SCENE_MODE.LOCAL_TRAINING
    end
    if os.getenv("NETPLAY_ONLINE_TEST") == "1" then
        return GAME_SCENE_MODE.ONLINE_TRAINING
    end
    if GAME_MODE == 1 then
        return GAME_SCENE_MODE.LOCAL_MATCH
    end
    if GAME_MODE == 2 then
        return GAME_SCENE_MODE.ONLINE_MATCH
    end
    return GAME_SCENE_MODE.LOCAL_TRAINING
end

function set_game_scene_mode(mode)
    local valid = false
    for _,v in pairs(GAME_SCENE_MODE) do
        if v == mode then valid = true end
    end
    if not valid then
        error("[scene_mode] invalid mode: " .. tostring(mode))
    end
    local ok, mod = pcall(require, MODE_DIR .. mode .. ".init")
    if not ok or type(mod) ~= "table" then
        mod = {}
    end
    GAME_SCENE_MODE_TABLE = mod
    GAME_SCENE_CURRENT_MODE = mode
    if mod.enter ~= nil then
        mod.enter()
    end
    print("[scene] mode=" .. mode)
    return mode
end

function game_scene_mode_is(...)
    local n = select("#", ...)
    for i = 1,n do
        if select(i, ...) == GAME_SCENE_CURRENT_MODE then
            return true
        end
    end
    return false
end

-- 取当前模式的钩子; 没有就返回 nil(调用方决定回退)
function game_scene_mode_hook(name)
    return GAME_SCENE_MODE_TABLE[name]
end

-- 当前模式是否启用某个功能(默认 false)
function game_scene_mode_feature(name)
    local f = GAME_SCENE_MODE_TABLE["features"]
    return f ~= nil and f[name] == true
end
