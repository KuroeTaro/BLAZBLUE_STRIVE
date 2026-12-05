-- game_scene 诊断开关(只在这里读 env)
GAME_SCENE_DEV_OPTIONS = {
    -- 快照/状态转储
    rootdump = os.getenv("NETWORK_ROOTDUMP") == "1",
    snapdump_frame = tonumber(os.getenv("NETWORK_UDP_SNAPDUMP") or ""),
    snapdump_from = tonumber(os.getenv("NETWORK_SNAPDUMP_FROM") or ""),
    snapdump_to = tonumber(os.getenv("NETWORK_SNAPDUMP_TO") or ""),
    snapdump_ranges = (function()
        local raw = os.getenv("NETWORK_SNAPDUMP_RANGES")
        if raw == nil or raw == "" then return nil end
        local res = {}
        for a,b in raw:gmatch("(%d+):(%d+)") do
            res[#res + 1] = {tonumber(a), tonumber(b)}
        end
        return res
    end)(),
    statedump_frame = tonumber(os.getenv("NETWORK_UDP_STATEDUMP") or ""),
    snap_autodump = os.getenv("NETWORK_SNAP_AUTODUMP") == "1",

    -- 输入/哈希追踪
    inputlog = os.getenv("NETWORK_UDP_INPUTLOG") == "1",
    inputlog_from = tonumber(os.getenv("NETWORK_INPUTLOG_FROM") or "55"),
    inputlog_to = tonumber(os.getenv("NETWORK_INPUTLOG_TO") or "65"),
    inputdump = os.getenv("NETWORK_INPUTDUMP") == "1",
    framehash = os.getenv("NETWORK_FRAMEHASH") == "1",
    pairhash = os.getenv("NETWORK_PAIRHASH") == "1",
    chardump_frame = tonumber(os.getenv("NETWORK_CHARDUMP") or ""),

    -- 开发期断言
    assert_roots = os.getenv("NETWORK_ASSERT_ROOTS") == "1",
    assert_shared = os.getenv("NETWORK_ASSERT_SHARED") == "1",
}
function DEV_game_scene_enabled()
    local o = GAME_SCENE_DEV_OPTIONS
    return o.rootdump or o.inputdump or o.framehash or o.pairhash
        or o.snapdump_frame ~= nil or o.statedump_frame ~= nil
        or o.snapdump_from ~= nil or o.snapdump_ranges ~= nil
        or o.chardump_frame ~= nil or o.inputlog
end
