-- game_scene 诊断/测试开关集中表
-- 功能代码不再直接读 os.getenv; 只有这里读一次
-- 这些开关只在 dev_case / dev_manual 或排障时使用, 不影响正常对局
GAME_SCENE_DEV_OPTIONS = {
    -- 快照/状态转储
    rootdump = os.getenv("NETPLAY_ROOTDUMP") == "1",
    snapdump_frame = tonumber(os.getenv("NETPLAY_UDP_SNAPDUMP") or ""),
    snapdump_from = tonumber(os.getenv("NETPLAY_SNAPDUMP_FROM") or ""),
    snapdump_to = tonumber(os.getenv("NETPLAY_SNAPDUMP_TO") or ""),
    -- 多区间: "880:920,2080:2120"
    snapdump_ranges = (function()
        local raw = os.getenv("NETPLAY_SNAPDUMP_RANGES")
        if raw == nil or raw == "" then
            return nil
        end
        local res = {}
        for a,b in raw:gmatch("(%d+):(%d+)") do
            res[#res + 1] = {tonumber(a), tonumber(b)}
        end
        return res
    end)(),
    statedump_frame = tonumber(os.getenv("NETPLAY_UDP_STATEDUMP") or ""),
    rootframe = tonumber(os.getenv("NETPLAY_UDP_ROOTFRAME") or ""),
    snap_autodump = os.getenv("NETPLAY_SNAP_AUTODUMP") == "1",

    -- 输入/帧/hash 追踪
    inputlog = os.getenv("NETPLAY_UDP_INPUTLOG") == "1",
    inputlog_from = tonumber(os.getenv("NETPLAY_INPUTLOG_FROM") or "55"),
    inputlog_to = tonumber(os.getenv("NETPLAY_INPUTLOG_TO") or "65"),
    inputdump = os.getenv("NETPLAY_INPUTDUMP") == "1",
    framehash = os.getenv("NETPLAY_FRAMEHASH") == "1",
    rootline = os.getenv("NETPLAY_ROOTHLINE") == "1",
    -- 快照自洽自检: restore snapshot[f-1] 重算 f, 和 snapshot[f] 比 hash
    snapcheck_from = tonumber(os.getenv("NETPLAY_SNAPCHECK_FROM") or ""),
    snapcheck_to = tonumber(os.getenv("NETPLAY_SNAPCHECK_TO") or ""),
    -- A/B 重算对比: resim 路径 vs 正常路径, 同一恢复状态同一输入
    abcheck_ranges = (function()
        local raw = os.getenv("NETPLAY_ABCHECK_RANGES")
        if raw == nil or raw == "" then return nil end
        local res = {}
        for a,b in raw:gmatch("(%d+):(%d+)") do
            res[#res + 1] = {tonumber(a), tonumber(b)}
        end
        return res
    end)(),
    pairhash = os.getenv("NETPLAY_PAIRHASH") == "1",
    chardump_frame = tonumber(os.getenv("NETPLAY_CHARDUMP") or ""),
    ytrace = os.getenv("NETPLAY_YTRACE") == "1",
    rblog = os.getenv("NETPLAY_RBLOG") == "1",
    -- 只记录回滚请求(轻量, 不逐帧打印)
    rbreq = os.getenv("NETPLAY_RBREQ") == "1",
    -- 记录应用表命令执行(定位一次性位移)
    cmdlog = os.getenv("NETPLAY_CMDLOG") == "1",

    -- 角色状态调试
    stdbg = os.getenv("NETPLAY_STDBG") == "1",
    animdbg = os.getenv("NETPLAY_ANIMDBG") == "1",

    -- 开发期断言
    assert_roots = os.getenv("NETPLAY_ASSERT_ROOTS") == "1",
    assert_shared = os.getenv("NETPLAY_ASSERT_SHARED") == "1",
}
-- 是否需要走诊断路径(性能敏感代码用这个做一层总开关)
function game_scene_dev_enabled()
    local o = GAME_SCENE_DEV_OPTIONS
    return o.rootdump or o.inputdump or o.framehash or o.pairhash
        or o.ytrace or o.rblog or o.rbreq or o.stdbg or o.animdbg
        or o.cmdlog
        or o.snapdump_frame ~= nil or o.statedump_frame ~= nil
        or o.rootframe ~= nil or o.snapdump_from ~= nil
        or o.snapdump_ranges ~= nil or o.chardump_frame ~= nil
        or o.snapcheck_from ~= nil or o.abcheck_ranges ~= nil
end
