-- game_scene 诊断开关(只在这里读 env)
GAME_SCENE_DEV_OPTIONS = {
    -- 快照/状态转储
    rootdump = os.getenv("NETPLAY_ROOTDUMP") == "1",
    snapdump_frame = tonumber(os.getenv("NETPLAY_UDP_SNAPDUMP") or ""),
    snapdump_from = tonumber(os.getenv("NETPLAY_SNAPDUMP_FROM") or ""),
    snapdump_to = tonumber(os.getenv("NETPLAY_SNAPDUMP_TO") or ""),
    snapdump_ranges = (function()
        local raw = os.getenv("NETPLAY_SNAPDUMP_RANGES")
        if raw == nil or raw == "" then return nil end
        local res = {}
        for a,b in raw:gmatch("(%d+):(%d+)") do
            res[#res + 1] = {tonumber(a), tonumber(b)}
        end
        return res
    end)(),
    statedump_frame = tonumber(os.getenv("NETPLAY_UDP_STATEDUMP") or ""),
    snap_autodump = os.getenv("NETPLAY_SNAP_AUTODUMP") == "1",

    -- 输入/哈希追踪
    inputlog = os.getenv("NETPLAY_UDP_INPUTLOG") == "1",
    inputlog_from = tonumber(os.getenv("NETPLAY_INPUTLOG_FROM") or "55"),
    inputlog_to = tonumber(os.getenv("NETPLAY_INPUTLOG_TO") or "65"),
    inputdump = os.getenv("NETPLAY_INPUTDUMP") == "1",
    framehash = os.getenv("NETPLAY_FRAMEHASH") == "1",
    pairhash = os.getenv("NETPLAY_PAIRHASH") == "1",
    chardump_frame = tonumber(os.getenv("NETPLAY_CHARDUMP") or ""),

    -- 开发期断言
    assert_roots = os.getenv("NETPLAY_ASSERT_ROOTS") == "1",
    assert_shared = os.getenv("NETPLAY_ASSERT_SHARED") == "1",
}

function game_scene_dev_enabled()
    local o = GAME_SCENE_DEV_OPTIONS
    return o.rootdump or o.inputdump or o.framehash or o.pairhash
        or o.snapdump_frame ~= nil or o.statedump_frame ~= nil
        or o.snapdump_from ~= nil or o.snapdump_ranges ~= nil
        or o.chardump_frame ~= nil or o.inputlog
end
