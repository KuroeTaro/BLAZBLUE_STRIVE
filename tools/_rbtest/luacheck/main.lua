-- __UNILIB 重构校验(只读, 不改任何文件; 报告写到 tools/_rbtest/luacheck_report.txt)
-- 1. 新旧两版每个文件都编译一遍(语法 / upvalue 上限)
-- 2. 比较字节码里的全局读写(GGET / GSET): 新版多出来的全局读 = 有名字没解析到 local
-- 3. 分别加载旧版(_refactor_backup)和新版 __UNILIB(发行 / 开发者两种), 检查项目里用到的 UNILIB.match / UNILIB.dev 路径都存在, 并列出加载时新建的全局
local ROOT = "H:\\_love\\BLAZBLUE_STRIVE"
local BK = ROOT .. "\\tools\\_rbtest\\_refactor_backup"
local REPORT = ROOT .. "\\tools\\_rbtest\\luacheck_report.txt"
local FILES = {
    "__UNILIB\\_global.lua",
    "__UNILIB\\dev\\diagnostics.lua",
    "__UNILIB\\dev\\main.lua",
    "__UNILIB\\dev\\mode.lua",
    "__UNILIB\\dev\\options.lua",
    "__UNILIB\\dev\\test\\overdrivetest.lua",
    "__UNILIB\\dev\\test\\rollbacktest.lua",
    "__UNILIB\\dev\\test\\selftest.lua",
    "__UNILIB\\dev\\test\\udptest.lua",
    "__UNILIB\\dev\\test\\vfxtest.lua",
    "__UNILIB\\main.lua",
    "__UNILIB\\match\\main.lua",
    "__UNILIB\\match\\network\\main.lua",
    "__UNILIB\\match\\network\\protocol.lua",
    "__UNILIB\\match\\network\\session.lua",
    "__UNILIB\\match\\network\\transport.lua",
    "__UNILIB\\match\\replay\\main.lua",
    "__UNILIB\\match\\simulation\\commands.lua",
    "__UNILIB\\match\\simulation\\events.lua",
    "__UNILIB\\match\\simulation\\input.lua",
    "__UNILIB\\match\\simulation\\main.lua",
    "__UNILIB\\match\\simulation\\rng.lua",
    "__UNILIB\\match\\state\\main.lua",
    "scenes\\game_scene\\_common\\main_blocks.lua"
}
local PATHS = {
    "dev",
    "dev.diagnostics",
    "dev.mode",
    "dev.mode.boot_select",
    "dev.mode.test_trace_push",
    "dev.mode.udp_case_run",
    "dev.mode.update",
    "dev.options",
    "dev.options.assert_roots",
    "dev.options.enabled",
    "dev.options.inputdump",
    "dev.test.overdrivetest.boot",
    "dev.test.overdrivetest.should_takeover",
    "dev.test.overdrivetest.update",
    "dev.test.rollbacktest.boot",
    "dev.test.selftest.boot",
    "dev.test.selftest.should_takeover",
    "dev.test.selftest.update",
    "dev.test.vfxtest.boot",
    "dev.test.vfxtest.should_takeover",
    "dev.test.vfxtest.update",
    "match",
    "match.count_vfx",
    "match.enable",
    "match.hash_roots",
    "match.hash_snapshot",
    "match.hash_world",
    "match.new_update_block_network",
    "match.new_update_block_network_poll",
    "match.replay.update_game_scene_match_replay",
    "match.resim_frames",
    "match.restore_frame",
    "match.scene_preset",
    "match.side_char",
    "match.simulation.commands.cmd_camera",
    "match.simulation.commands.cmd_execute",
    "match.simulation.commands.cmd_wallbreak",
    "match.simulation.commands.cmd_wallstick_camera",
    "match.simulation.commands.cmd_wallstick_enter",
    "match.simulation.commands.cmd_wallstick_visual",
    "match.simulation.events.emit",
    "match.simulation.input.dump_input_trace",
    "match.simulation.input.sample_local",
    "match.simulation.input.set",
    "match.state.graph_capture",
    "match.state.graph_restore",
    "match.state.hash_obj",
    "match.state.hash_pair",
    "match.state.hash_projectile",
    "match.state.table_is_pure",
    "match.step",
    "match.verify_summary"
}
local jutil = require("jit.util")
local bit = require("bit")
local out = {}
local function say(s)
    out[#out + 1] = s
    print(s)
end
local OP_GGET, OP_GSET
do
    local probe = assert(loadstring("local a = PROBE_GGET; PROBE_GSET = a"))
    for pc = 1,32 do
        local ins = jutil.funcbc(probe,pc)
        if not ins then break end
        local k = jutil.funck(probe,-bit.rshift(ins,16) - 1)
        if k == "PROBE_GGET" then OP_GGET = bit.band(ins,0xff) end
        if k == "PROBE_GSET" then OP_GSET = bit.band(ins,0xff) end
    end
    assert(OP_GGET and OP_GSET,"opcode probe failed")
end
local function collect(fn,gets,sets)
    for pc = 1,10000000 do
        local ins = jutil.funcbc(fn,pc)
        if not ins then break end
        local op = bit.band(ins,0xff)
        if op == OP_GGET or op == OP_GSET then
            local name = jutil.funck(fn,-bit.rshift(ins,16) - 1)
            local t = (op == OP_GGET) and gets or sets
            t[name] = true
        end
    end
    for i = -1,-10000000,-1 do
        local k = jutil.funck(fn,i)
        if k == nil then break end
        if type(k) == "proto" then collect(k,gets,sets) end
    end
end
local function globals_of(path)
    local fn,err = loadfile(path)
    if not fn then return nil,err end
    local gets,sets = {},{}
    collect(fn,gets,sets)
    return gets,sets
end
local function diff(a,b)
    local res = {}
    for k in pairs(a) do if not b[k] then res[#res + 1] = k end end
    table.sort(res)
    return table.concat(res,", ")
end
local function check_files()
    local bad = 0
    for _,rel in ipairs(FILES) do
        local ng,ns = globals_of(ROOT .. "\\" .. rel)
        local og,os_ = globals_of(BK .. "\\" .. rel)
        if not ng then
            bad = bad + 1
            say("[compile] FAIL " .. rel .. ": " .. tostring(ns))
        else
            local line = {}
            local a = diff(ng,og or {})
            local b = diff(og or {},ng)
            local c = diff(ns,os_ or {})
            local d = diff(os_ or {},ns)
            if a ~= "" then line[#line + 1] = "  +GGET " .. a end
            if b ~= "" then line[#line + 1] = "  -GGET " .. b end
            if c ~= "" then line[#line + 1] = "  +GSET " .. c end
            if d ~= "" then line[#line + 1] = "  -GSET " .. d end
            say("[compile] ok   " .. rel .. (og and "" or "  (旧版编译失败或不存在)"))
            for _,l in ipairs(line) do say(l) end
        end
    end
    return bad
end
local function resolve(path)
    local cur = UNILIB
    for part in path:gmatch("[^%.]+") do
        if type(cur) ~= "table" then return false end
        cur = cur[part]
        if cur == nil then return false end
    end
    return true
end
local real_getenv = os.getenv
local function load_lib(base,dev)
    for k in pairs(package.loaded) do
        if type(k) == "string" and k:match("^__UNILIB") then package.loaded[k] = nil end
    end
    UNILIB = nil
    update_game_scene_match_replay = nil
    os.getenv = function(k)
        if k == "DEV_MODE" then return dev and "1" or nil end
        return real_getenv(k)
    end
    local saved = package.path
    package.path = base .. "\\?.lua;" .. saved
    local before = {}
    for k in pairs(_G) do before[k] = true end
    local ok,err = xpcall(function() return require("__UNILIB.main") end,debug.traceback)
    package.path = saved
    os.getenv = real_getenv
    local newg = {}
    for k in pairs(_G) do if not before[k] then newg[#newg + 1] = tostring(k) end end
    table.sort(newg)
    local missing = {}
    if ok then
        for _,p in ipairs(PATHS) do
            if (dev or not p:match("^dev")) and not resolve(p) then missing[#missing + 1] = p end
        end
    end
    return ok,err,table.concat(newg,", "),missing
end
function love.load()
    say("== 编译 + 全局读写对比(新版相对旧版)")
    local bad = check_files()
    for _,dev in ipairs({false,true}) do
        local tag = dev and "DEV_MODE=1" or "发行"
        for _,which in ipairs({{"旧版",BK},{"新版",ROOT}}) do
            local ok,err,newg,missing = load_lib(which[2],dev)
            say(string.format("== 加载 %s (%s): %s",which[1],tag,ok and "ok" or "FAIL"))
            if not ok then say(err) bad = bad + 1 end
            say("   加载时新建的全局: " .. newg)
            if #missing > 0 then say("   找不到的路径: " .. table.concat(missing,", ")) end
            if ok and which[1] == "新版" then
                say("   UNILIB.match 子组件: state=" .. type(UNILIB.match.state) .. " simulation=" .. type(UNILIB.match.simulation)
                    .. " network=" .. type(UNILIB.match.network) .. " replay=" .. type(UNILIB.match.replay)
                    .. " protocol.BUILD=" .. tostring(UNILIB.match.network.protocol.BUILD))
            end
        end
    end
    say(bad == 0 and "[luacheck] DONE" or ("[luacheck] FAILED " .. bad))
    local f = io.open(REPORT,"w")
    if f then f:write(table.concat(out,"\n"),"\n") f:close() end
    love.event.quit(bad == 0 and 0 or 1)
end
