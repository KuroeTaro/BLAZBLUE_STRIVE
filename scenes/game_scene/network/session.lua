-- 回滚会话: 帧推进 / 快照 / 回滚重算 / 哈希
local session_bit = require("bit")
-- 联机运行参数: 启动时从环境变量读一次, 功能函数只读这张表
NETWORK_OPTIONS = {
    side = os.getenv("NETPLAY_UDP_SIDE") or "L",
    bind = os.getenv("NETPLAY_UDP_BIND") or "0.0.0.0:28961",
    peer = os.getenv("NETPLAY_UDP_PEER"),
    log = os.getenv("NETPLAY_UDP_LOG") == "1",
    latency_ms = tonumber(os.getenv("NETPLAY_UDP_LATENCY_MS") or "0") or 0,
    bot = os.getenv("NETPLAY_UDP_BOT") == "1",
    session_id = tonumber(os.getenv("NETPLAY_UDP_SESSION") or "0") or 0,
    delay = tonumber(os.getenv("NETPLAY_UDP_DELAY") or "2") or 2,
    snap_window = tonumber(os.getenv("NETPLAY_SNAP_WINDOW") or "") or 10,
    hashcheck = os.getenv("NETPLAY_UDP_HASHCHECK") == "1",
    no_catchup = os.getenv("NETPLAY_NO_CATCHUP") == "1",
    input_delay = tonumber(os.getenv("NETPLAY_INPUT_DELAY") or "0") or 0,
}
-- 约定:
--   NETWORK.snapshot[f] 是"第 f 帧跑完"之后的纯状态
--   回滚到 f = 恢复 snapshot[f], 然后从 f+1 重算到当前帧
function network_new()
    NETWORK = {
        enabled = false,
        online = false,
        frame = 0,
        confirmed_frame = 0,
        -- 只留最近 10 帧快照(实测回滚距离 4~8 帧); 输入历史不受此限制, 用于回放
    max_snapshot = NETWORK_OPTIONS.snap_window,
        max_rollback = 30,
        snapshot = {},
        hash = {},
        root_hash = {},
        input = {L = {},R = {}},
        input_hold = {L = 0,R = 0},
        sfx_play_count = 0,
        rollback_count = 0,
        resim_frame_count = 0,
        root_object_names = {},
        root_scalar_names = {"SCENE_TIMER"},
        ready = false,
        local_side = "L"
    }
    network_input_clear()
    network_events_reset()
    NETWORK.sim_rng = network_rng_new(0x13572468)
    NETWORK.fx_rng = network_rng_new(0x24681357)
end
-- 找出所有需要进快照的全局(只在场景初始化时做一次)
-- 快照对象登记表: 按类别 + 固定顺序生成, 顺序在两端一致
-- 以后要缩小边界(比如把 HUD/播报/UI 移出仿真)只需要删对应的 add_prefix
function network_build_roots()
    local names = {}
    local function add(name)
        if type(_G[name]) == "table" then
            names[#names + 1] = name
        end
    end
    local function add_prefix(prefix)
        local list = {}
        for name,value in pairs(_G) do
            if type(name) == "string"
            and name:sub(1,#prefix) == prefix
            and type(value) == "table" then
                list[#list + 1] = name
            end
        end
        table.sort(list)
        for k = 1,#list do
            names[#names + 1] = list[k]
        end
    end
    add("obj_char_game_scene_char_LP")
    add("obj_char_game_scene_char_RP")
    add_prefix("obj_stage_game_scene_")
    -- HUD / 播报 / UI 已经移出仿真: 不进快照, 也不进 hash
    add("ROUND_TIMER")
    add("WIN_MARK")
    add("MATCH_POINT")
    add("INPUT_SYS_CURRENT_COMMAND")
    add("INPUT_SYS_CURRENT_COMMAND_STATE")
    NETWORK.root_object_names = names
    if os.getenv("NETPLAY_ASSERT_ROOTS") == "1" then
        network_assert_roots_complete()
    end
end
-- 开发期断言: 登记表要和"扫 _G"得到的集合一致, 防止漏登记
-- 展示层对象: 不参与回滚/哈希(它们只读仿真状态, 不回写)
NETWORK_PRESENTATION_PREFIX = {
    "obj_HUD_game_scene_",
    "obj_annoucer_game_scene_",
    "obj_UI_game_scene_"
}
local function network_is_presentation_name(name)
    for i = 1,#NETWORK_PRESENTATION_PREFIX do
        local p = NETWORK_PRESENTATION_PREFIX[i]
        if name:sub(1,#p) == p then
            return true
        end
    end
    return false
end
function network_assert_roots_complete()
    local registered = {}
    for k = 1,#NETWORK.root_object_names do
        registered[NETWORK.root_object_names[k]] = true
    end
    local scanned = {}
    local scanned_count = 0
    for name,value in pairs(_G) do
        if type(name) == "string" and type(value) == "table"
        and name:sub(1,4) == "obj_"
        and name:find("game_scene",1,true)
        and not name:find("_data_",1,true) then
            scanned[name] = true
            scanned_count = scanned_count + 1
        end
    end
    local missing, extra = 0, 0
    for name in pairs(scanned) do
        if not registered[name] and not network_is_presentation_name(name) then
            missing = missing + 1
            print("[network] root missing: " .. name)
        end
    end
    for name in pairs(registered) do
        if not scanned[name] and name:sub(1,4) == "obj_" then
            extra = extra + 1
            print("[network] root extra: " .. name)
        end
    end
    print(string.format("[network] roots=%d scanned=%d missing=%d extra=%d (presentation excluded)",
        #NETWORK.root_object_names, scanned_count, missing, extra))
    return missing + extra
end
function network_root_pairs()
    return NETWORK.root_object_names
end
-- 投物: 3 张表 x 2 侧, 每个对象存"引用 + 字段快照"
NETWORK_PROJECTILE_TABLES = {
    "projectile_front_table",
    "projectile_back_table",
    "projectile_burst_RC_table"
}
function network_side_char(side)
    if side == "L" then
        return obj_char_game_scene_char_LP
    end
    return obj_char_game_scene_char_RP
end
function network_snapshot_projectiles()
    local res = {}
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        local side_snap = {}
        for _,table_name in ipairs(NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name]
            local list_snap = {}
            for i = 1,#list do
                local obj = list[i]
                list_snap[i] = {ref = obj,snap = network_snapshot_obj(obj)}
            end
            side_snap[table_name] = list_snap
        end
        res[side] = side_snap
    end
    return res
end
function network_restore_projectiles(snap)
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name]
            local list_snap = snap[side][table_name]
            for i = #list,1,-1 do
                list[i] = nil
            end
            for i = 1,#list_snap do
                local item = list_snap[i]
                network_restore_obj(item.ref,item.snap)
                list[i] = item.ref
            end
        end
    end
end
-- VFX: 和投物一样按"引用 + 字段快照"存, 回滚动时连生命周期一起恢复
function network_snapshot_vfx()
    local res = {}
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        local side_snap = {}
        for _,table_name in ipairs(NETWORK_VFX_TABLES) do
            local list = char[table_name]
            local list_snap = {}
            for i = 1,#list do
                local obj = list[i]
                list_snap[i] = {ref = obj,snap = network_snapshot_obj(obj)}
            end
            side_snap[table_name] = list_snap
        end
        res[side] = side_snap
    end
    return res
end
function network_restore_vfx(snap)
    if not snap then
        return
    end
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_VFX_TABLES) do
            local list = char[table_name]
            local list_snap = snap[side][table_name]
            for i = #list,1,-1 do
                list[i] = nil
            end
            for i = 1,#list_snap do
                local item = list_snap[i]
                network_restore_obj(item.ref,item.snap)
                list[i] = item.ref
            end
        end
    end
end
function network_snapshot_world(frame)
    local world = {
        frame = frame,
        objs = {},
        scalars = {},
        proj = network_snapshot_projectiles(),
        vfx = network_snapshot_vfx(),
        rng = network_snapshot_rng(),
        side_rng = {}
    }
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            world.objs[i] = network_snapshot_obj(obj)
        end
    end
    for i = 1,#NETWORK.root_scalar_names do
        local name = NETWORK.root_scalar_names[i]
        world.scalars[name] = _G[name]
    end
    world.side_rng.L = network_snapshot_side_rng("L")
    world.side_rng.R = network_snapshot_side_rng("R")
    return world
end
function network_snapshot_side_rng(side)
    local config = config_game_scene_LP
    if side == "R" then
        config = config_game_scene_RP
    end
    if not config then
        return nil
    end
    local res = {}
    for _,key in ipairs({"6SP_P_arua_RNG","5UA_100_heat_follow_arua_RNG"}) do
        local rng = config[key]
        if rng then
            res[key] = rng.s
        end
    end
    return res
end
function network_restore_side_rng(side,snap)
    local config = config_game_scene_LP
    if side == "R" then
        config = config_game_scene_RP
    end
    if not config or not snap then
        return
    end
    for key,state in pairs(snap) do
        local rng = config[key]
        if rng then
            rng.s = state
        end
    end
end
function network_restore_world(world)
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        local snap = world.objs[i]
        if obj ~= nil and snap ~= nil then
            network_restore_obj(obj,snap)
        end
    end
    for name,value in pairs(world.scalars) do
        _G[name] = value
    end
    network_restore_vfx(world.vfx)
    network_restore_projectiles(world.proj)
    network_restore_rng(world.rng)
    network_restore_side_rng("L",world.side_rng.L)
    network_restore_side_rng("R",world.side_rng.R)
    NETWORK.frame = world.frame
end
-- 只对快照内容做 hash(不读活对象), 相同内容必然相同 hash
function network_hash_snapshot(world)
    local h = 2166136261
    for i = 1,#NETWORK.root_object_names do
        local snap = world.objs[i]
        if snap ~= nil then
            h = session_bit.tobit(h + network_hash_obj(snap) + i)
        end
    end
    for name,value in pairs(world.scalars) do
        if type(value) == "number" then
            h = network_hash_number(h,value)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local list = world.proj[side]
        if list ~= nil then
            for j = 1,#list do
                h = session_bit.tobit(h + network_hash_projectile(list[j]) + j*131)
            end
        end
    end
    if world.rng ~= nil and world.rng.sim ~= nil then
        h = network_hash_mix(h,world.rng.sim)
    end
    return h
end
function network_hash_world()
    local h = 2166136261
    for i = 1,#NETWORK.root_object_names do
        local obj = _G[NETWORK.root_object_names[i]]
        if obj ~= nil then
            h = session_bit.tobit(h + network_hash_obj(obj) + i)
        end
    end
    for i = 1,#NETWORK.root_scalar_names do
        local value = _G[NETWORK.root_scalar_names[i]]
        if type(value) == "number" then
            h = network_hash_number(h,value)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name]
            for j = 1,#list do
                h = session_bit.tobit(h + network_hash_projectile(list[j]) + j*131)
            end
        end
    end
    h = network_hash_mix(h,NETWORK.sim_rng.s)
    return h
end
-- 按 root 的 hash(排查 desync 用): 返回 {名称=hash}
function network_hash_roots_live()
    local res = {}
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = network_hash_obj(obj)
        end
    end
    for i = 1,#NETWORK.root_scalar_names do
        local name = NETWORK.root_scalar_names[i]
        local v = _G[name]
        if type(v) == "number" then
            res[name] = v
        end
    end
    if NETWORK.sim_rng ~= nil then
        res["sim_rng"] = NETWORK.sim_rng.s
    end
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name] or {}
            for j = 1,#list do
                res[side .. "." .. table_name .. "[" .. j .. "]"] =
                    network_hash_projectile(list[j])
            end
        end
    end
    return res
end
-- VFX: 记录生成帧, 回滚时删掉预测出来的对象
NETWORK_VFX_TABLES = {
    "VFX_HUD_table",
    "VFX_hit_front_table",
    "VFX_hit_back_table",
    "VFX_status_front_table",
    "VFX_status_back_table",
    "VFX_common_front_table",
    "VFX_common_back_table",
    "VFX_black_overlay_table"
}
function network_stamp_vfx(frame)
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_VFX_TABLES) do
            local list = char[table_name]
            for i = 1,#list do
                local obj = list[i]
                if rawget(obj,"__frame") == nil then
                    obj["__frame"] = frame
                end
            end
        end
    end
end
function network_remove_vfx_after(frame)
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_VFX_TABLES) do
            local list = char[table_name]
            for i = #list,1,-1 do
                local obj = list[i]
                if obj["__frame"] and obj["__frame"] > frame then
                    table.remove(list,i)
                end
            end
        end
    end
end
function network_count_vfx()
    local n = 0
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_VFX_TABLES) do
            n = n + #char[table_name]
        end
    end
    return n
end
-- 初始化(场景 preset 时调用)
-- 表现层随机流: insert_VFX_* / VFX update 里的 math.random 不消耗判定流
-- (否则 VFX 数量一有差异, 判定随机数序列就会错位)
function network_wrap_fx_functions()
    if NETWORK_FX_WRAPPED then
        return
    end
    NETWORK_FX_WRAPPED = true
    for name,fn in pairs(_G) do
        if type(name) == "string" and type(fn) == "function"
        and name:sub(1,10) == "insert_VFX"
        then
            _G[name] = function(...)
                local prev = NETWORK.rng_mode
                NETWORK.rng_mode = "fx"
                local a,b,c,d = fn(...)
                NETWORK.rng_mode = prev
                return a,b,c,d
            end
        end
    end
    for _,name in ipairs({"update_game_scene_char_LP_VFX","update_game_scene_char_RP_VFX"}) do
        local fn = _G[name]
        if type(fn) == "function" then
            _G[name] = function()
                local prev = NETWORK.rng_mode
                NETWORK.rng_mode = "fx"
                fn()
                NETWORK.rng_mode = prev
            end
        end
    end
end
function network_init()
    if not NETWORK then
        network_new()
    end
    network_build_roots()
    if os.getenv("NETPLAY_ASSERT_SHARED") == "1" then
        print("[network] shared data aliases: " .. tostring(network_assert_no_shared_data()))
    end
    network_install_random()
    network_wrap_fx_functions()
    NETWORK.ready = true
end
function network_enable(online)
    network_init()
    NETWORK.enabled = true
    NETWORK.online = online and true or false
    -- 输入延迟默认 0: 实测延迟+回滚索引换算会引入不一致, 先关掉
    NETWORK.input_delay = NETWORK_OPTIONS.input_delay
    NETWORK.frame = 0
    NETWORK.confirmed_frame = 0
    NETWORK.events_confirmed = 0
    NETWORK.snapshot = {}
    NETWORK.hash = {}
    NETWORK.snap_hash = {}
    network_input_clear()
    network_events_reset()
    NETWORK.sim_rng = network_rng_new(0x13572468)
    NETWORK.fx_rng = network_rng_new(0x24681357)
end
-- 推进一帧(唯一入口)
function network_advance_step()
    if NETWORK.net ~= nil then
        local now = love.timer.getTime()
        NETWORK.net:set_frame(NETWORK.frame)
        NETWORK.net:update(now)
        NETWORK.net:apply_to(NETWORK.input, NETWORK.net.remote_side)
        if not NETWORK.net:started(now) then
            return
        end
        local rb = NETWORK.net:take_rollback()
        -- 输入 f 错了, 要恢复"f 之前"的状态再重算 f, 所以目标帧是 f-1
        -- rb 是"输入帧", 带延迟时对应仿真帧 rb+delay
        local delay = NETWORK.input_delay or 0
        local rb_target = (rb ~= nil) and (rb + delay - 1) or nil
        if rb_target ~= nil and rb_target < 0 then
            rb_target = 0
        end
        if rb_target ~= nil and rb_target <= NETWORK.frame then
            local dist = NETWORK.frame - rb_target
            if dist > (NETWORK.max_rb_dist or 0) then
                NETWORK.max_rb_dist = dist
            end
            if rb_target < NETWORK.frame - (NETWORK.max_snapshot or 10) - 1 then
                NETWORK.rollback_too_far = (NETWORK.rollback_too_far or 0) + 1
                if NETWORK.rollback_too_far <= 5 then
                    print(string.format("[net] rollback beyond window target=%d cur=%d",
                        rb_target, NETWORK.frame))
                end
            end
            if os.getenv("NETPLAY_RBLOG") == "1" then
                print(string.format("[rb] req cur=%d input=%s target=%s",
                    NETWORK.frame, tostring(rb), tostring(rb_target)))
            end
            if not network_rollback_to(rb_target) then
                NETWORK.rollback_fail = (NETWORK.rollback_fail or 0) + 1
                if NETWORK.rollback_fail <= 5 then
                    print(string.format("[net] rollback fail target=%d cur=%d", rb, NETWORK.frame))
                end
            end
        end
    end
    if NETWORK.frame == 0 and NETWORK.snapshot[0] == nil then
        -- 开局重置判定随机流: 握手/过场期间任何消耗都不影响第 1 帧
        if NETWORK.net ~= nil then
            NETWORK.sim_rng = network_rng_new(0x13572468)
        end
        NETWORK.snapshot[0] = network_snapshot_world(0)
    end
    local frame = NETWORK.frame + 1
    NETWORK.frame = frame
    if not NETWORK.input_frozen then
        local side = NETWORK.local_side or "L"
        local stored = NETWORK.input[side] and NETWORK.input[side][frame]
        if stored ~= nil then
            -- 回滚重算: 必须沿用当时记录的输入, 不能重新采样现在的键盘,
            -- 否则历史输入会被改写, 表现为按住方向键时动作/动画反复切换
            NETWORK.input_hold[side] = stored
        else
            local bits = network_input_sample_local(side,frame)
            if NETWORK.net ~= nil then
                NETWORK.net:send_input(frame,bits)
            end
        end
    end
    network_fx_rng_reseed(frame,0)
    network_input_apply(frame)
    network_events_begin(frame)
    NETWORK.capture_events = true
    update_game_scene_simulation()
    NETWORK.capture_events = false
    network_stamp_vfx(frame)
    if os.getenv("NETPLAY_RBLOG") == "1" then
        local lp = network_side_char("L")
        print(string.format("[rb] normal f=%d x=%.2f y=%.2f ystr=%.2f sf=%s gs=%s run=%s",
            frame, lp[1], lp[2], lp["y"], tostring(lp["game_speed_subframe"]),
            tostring(common_game_scene_get_character_effective_game_speed(lp)),
            tostring(common_game_scene_character_run_at_this_frame(lp))))
    end
    -- y/落地追踪: NETPLAY_YTRACE=1, 写到 ytrace_<side>.txt
    if os.getenv("NETPLAY_YTRACE") == "1" and not NETWORK.resimulating
    and frame >= 1 and frame <= 1400 then
        NETWORK.ytrace = NETWORK.ytrace or {}
        local lp = network_side_char("L")
        local rp = network_side_char("R")
        local function yline(c, side)
            local prev = NETWORK.ytrace_prev_y and NETWORK.ytrace_prev_y[side]
            local marker = ""
            if c[2] == 0 and prev ~= nil and prev ~= 0 then
                marker = "|LAND"
            end
            local anim = c["character_animation"]
            local lct = c["LCT"]
            local lcd = c["LCD"]
            return string.format("%s|%s|%s|%s|%s|FCT=%s|LCT=%s,%s,%s,%s|LCD=%s,%s,%s,%s|len=%s|spr=%s%s",
                tostring(c[2]), tostring(c["state"]), tostring(c[8]),
                tostring(c["velocity"] and c["velocity"][2]),
                tostring(c["collision_ground_height_offset"]),
                tostring(c["FCT"] and c["FCT"][8]),
                tostring(lct and lct[1]), tostring(lct and lct[2]),
                tostring(lct and lct[3]), tostring(lct and lct[4]),
                tostring(lcd and lcd[1]), tostring(lcd and lcd[2]),
                tostring(lcd and lcd[3]), tostring(lcd and lcd[4]),
                tostring(anim and anim["anim_length"]),
                tostring(c["sprite_sheet"]),
                marker)
        end
        NETWORK.ytrace_prev_y = NETWORK.ytrace_prev_y or {}
        local line = string.format("%d L=%s R=%s",
            frame, yline(lp, "L"), yline(rp, "R"))
        -- 写入点检查点: A=角色更新后 G=重力后 E=帧末
        local marks = GAME_SCENE_YTRACE_MARKS or {}
        local function m(name)
            local t = marks[name]
            if t == nil then
                return "-"
            end
            return string.format("%s,%s", tostring(t[1]), tostring(t[2]))
        end
        line = line .. string.format(" A=%s G=%s E=%s", m("char"), m("grav"), m("end"))
        NETWORK.ytrace_prev_y["L"] = lp[2]
        NETWORK.ytrace_prev_y["R"] = rp[2]
        NETWORK.ytrace[#NETWORK.ytrace + 1] = line
        if frame == 1400 then
            love.filesystem.write("ytrace_" .. (NETWORK_OPTIONS.side or "?") .. ".txt",
                table.concat(NETWORK.ytrace, "\n"))
        end
    end
    local inputlog_from = tonumber(os.getenv("NETPLAY_INPUTLOG_FROM") or "55")
    local inputlog_to = tonumber(os.getenv("NETPLAY_INPUTLOG_TO") or "65")
    if os.getenv("NETPLAY_UDP_INPUTLOG") == "1"
    and frame >= inputlog_from and frame <= inputlog_to then
        print(string.format("[in] f=%d L=%s R=%s confirmed=%s cmdR_right=%s cmdR_left=%s",
            frame, tostring(NETWORK.input["L"][frame]),
            tostring(NETWORK.input["R"][frame]),
            tostring(NETWORK.net and NETWORK.net.confirmed),
            tostring(INPUT_SYS_CURRENT_COMMAND_STATE["R"]["right"]),
            tostring(INPUT_SYS_CURRENT_COMMAND_STATE["R"]["left"])))
    end
    NETWORK.last_event_count = network_events_count(frame)
    NETWORK.hash[frame] = network_hash_world()
    local root_frame = tonumber(os.getenv("NETPLAY_UDP_ROOTFRAME") or "")
    local snap_frame = tonumber(os.getenv("NETPLAY_UDP_SNAPDUMP") or "")
    -- 在快照被 GC 前一帧导出(整帧定稿后再 dump)
    if snap_frame ~= nil
    and frame == snap_frame + (NETWORK.max_snapshot or 10) - 1
    and NETWORK.snap_dumped ~= true then
        NETWORK.snap_dumped = network_dump_snapshot(snap_frame,NETWORK_OPTIONS.side)
    end
    local dump_frame = tonumber(os.getenv("NETPLAY_UDP_STATEDUMP") or "")
    if dump_frame ~= nil and frame == dump_frame
    and (NETWORK.net == nil or (NETWORK.net.confirmed or 0) >= frame) then
        network_state_dump(frame,NETWORK_OPTIONS.side)
    end
    if root_frame ~= nil and frame == root_frame then
        NETWORK.root_at = network_hash_roots()
        NETWORK.dbg_at = {rng = tonumber(NETWORK.sim_rng.s), proj = {}, scalar = {}}
        for _,side in ipairs({"L","R"}) do
            local char = network_side_char(side)
            for _,tn in ipairs(NETWORK_PROJECTILE_TABLES) do
                for pi = 1,#char[tn] do
                    NETWORK.dbg_at.proj[#NETWORK.dbg_at.proj + 1] =
                        string.format("%s.%s.%d=%08X", side, tn, pi,
                            network_hash_projectile(char[tn][pi]) % 4294967296)
                end
            end
        end
        for si = 1,#NETWORK.root_scalar_names do
            local nm = NETWORK.root_scalar_names[si]
            NETWORK.dbg_at.scalar[nm] = _G[nm]
        end
    end
    if frame == 1 then
        local function ctrl_name(side)
            local c = INPUT_SYS_CURRENT_CONTROLLER[side]
            return c and tostring(c[1]) or "nil"
        end
        print(string.format("[network] input match=%s local=%s controllerL=%s controllerR=%s",
            tostring(NETWORK_MATCH_SIDE), tostring(NETWORK.local_side),
            ctrl_name("L"), ctrl_name("R")))
    end
    if os.getenv("NETPLAY_STDBG") == "1"
    and (frame == 300 or frame == 600 or frame == 900) then
        print(string.format("[stdbg] f=%d L=%s R=%s", frame,
            tostring(network_input_state_pack(INPUT_SYS_CURRENT_COMMAND_STATE["L"])),
            tostring(network_input_state_pack(INPUT_SYS_CURRENT_COMMAND_STATE["R"]))))
    end
    -- 诊断: 走/冲刺时动画帧号 [8] 卡在 0
    if os.getenv("NETPLAY_ANIMDBG") == "1" then
        NETWORK.anim_stuck = NETWORK.anim_stuck or {}
        for _,side in ipairs({"L","R"}) do
            local c = network_side_char(side)
            if c ~= nil then
                local state = tostring(c["state"])
                local anim0 = c["character_animation"]
                -- 只统计真正用帧动画的状态(有 anim[1]), 点线性动画/滑步不算
                local is_frame_anim = anim0 ~= nil and anim0[1] ~= nil
                local is_move = (state:find("walk") ~= nil) or (state:find("dash") ~= nil)
                if is_move and is_frame_anim and c[8] == 0 then
                    NETWORK.anim_stuck[side] = (NETWORK.anim_stuck[side] or 0) + 1
                    -- 走路动画本身很慢(帧时长数 tick), 阈值提高到 20 帧才算异常
                    if NETWORK.anim_stuck[side] == 20 then
                        local anim = c["character_animation"]
                        print(string.format(
                            "[animdbg] side=%s state=%s f=%d stuck=%d [8]=%s FCT8=%s len=%s anim=%s resim=%s LCT1=%s",
                            side, state, frame, NETWORK.anim_stuck[side], tostring(c[8]),
                            tostring(c["FCT"] and c["FCT"][8]),
                            tostring(anim and anim["anim_length"]),
                            tostring(anim), tostring(NETWORK.resimulating),
                            tostring(type(c["LCT"]) == "table" and
                                (c["LCT"][1] .. "," .. c["LCT"][2] .. "," .. c["LCT"][3] .. "," .. c["LCT"][4]))))
                        print(string.format(
                            "[animdbg2] side=%s LCD=%s,%s,%s,%s gs=%s sub=%s lock=%s stop=%s",
                            side,
                            tostring(type(c["LCD"]) == "table" and c["LCD"][1]),
                            tostring(type(c["LCD"]) == "table" and c["LCD"][2]),
                            tostring(type(c["LCD"]) == "table" and c["LCD"][3]),
                            tostring(type(c["LCD"]) == "table" and c["LCD"][4]),
                            tostring(c["game_speed"]),
                            tostring(c["game_speed_subframe"]),
                            tostring(c["physics_lock"]),
                            tostring(c["hit_hurt_blockstop_countdown"])))
                    end
                else
                    NETWORK.anim_stuck[side] = 0
                end
            end
        end
    end
    -- 整角色字段快照(排查角色分叉用): NETPLAY_CHARDUMP=<frame>
    -- 从快照里读(等这一帧彻底定稿后再写), 避免读到预测中的瞬时状态
    local chardump_frame = tonumber(os.getenv("NETPLAY_CHARDUMP") or "")
    if chardump_frame ~= nil
    and frame == chardump_frame + (NETWORK.max_snapshot or 10) then
        local world = NETWORK.snapshot[chardump_frame]
        if world ~= nil then
            local out = {}
            local index = {}
            for i,name in ipairs(NETWORK.root_object_names) do
                index[name] = i
            end
            for _,side in ipairs({"L","R"}) do
                local root_name = (side == "L") and "obj_char_game_scene_char_LP"
                    or "obj_char_game_scene_char_RP"
                local snap = world.objs[index[root_name] or 0]
                if snap ~= nil then
                    for k,v in pairs(snap) do
                        local t = type(v)
                        if t == "number" or t == "string" or t == "boolean" then
                            out[#out + 1] = string.format("%s.%s=%s",
                                side, tostring(k), tostring(v))
                        elseif t == "table" and network_table_is_pure(v) then
                            -- 纯表也展开一层, 否则 velocity/LCT 这类分叉看不到
                            for k2,v2 in pairs(v) do
                                local t2 = type(v2)
                                if t2 == "number" or t2 == "string" or t2 == "boolean" then
                                    out[#out + 1] = string.format("%s.%s.%s=%s",
                                        side, tostring(k), tostring(k2), tostring(v2))
                                end
                            end
                        end
                    end
                end
            end
            table.sort(out)
            love.filesystem.write("chardump_" .. chardump_frame .. "_" ..
                (NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(out,"\n"))
        end
    end
    NETWORK.snapshot[frame] = network_snapshot_world(frame)
    if frame % 60 == 0 then
        NETWORK.snap_hash[frame] = network_hash_snapshot(NETWORK.snapshot[frame])
        NETWORK.root_hash[frame] = network_hash_roots_live()
    end
    -- 本端确认帧(纯本地回滚时等于当前帧; 联网时由传输层推进)
    if NETWORK.net ~= nil then
        local confirmed = NETWORK.net:confirmed_frame()
        if confirmed > frame then
            confirmed = frame
        end
        NETWORK.confirmed_frame = confirmed
        network_events_confirm(confirmed)
        network_events_drop_until(confirmed)
        -- 校验边界要取两端的共同确认帧: 只有双方都确认过的帧才算定稿,
        -- 否则一端已 GC 定稿、另一端还在窗口内被重算, 会拿不同版本比较
        local peer_confirmed = NETWORK.net.peer_ack or 0
        local settle = confirmed
        if peer_confirmed > 0 and peer_confirmed < settle then
            settle = peer_confirmed
        end
        -- 只校验"已经稳定"的帧: 距离当前超过 窗口+60 帧, 且向下对齐到 60 的倍数
        local window = NETWORK.max_snapshot or 10
        local send_until = settle - window - 60
        local stable = send_until - (send_until % 60)
        if stable >= 60 and stable > (NETWORK.last_hash_sent or 0) then
            local h = NETWORK.snap_hash[stable]
            if h ~= nil then
                NETWORK.last_hash_sent = stable
                NETWORK.net:send_hash(stable, math.floor(h) % 4294967296)
            else
                -- 不发就永远不校验, 必须计数暴露出来
                NETWORK.hash_skipped = (NETWORK.hash_skipped or 0) + 1
                NETWORK.last_hash_sent = stable
            end
        end
        -- hash 校验: 帧已经被窗口甩开之后再比(此时 snap_hash 是最终值)
        do
            local confirmed_now = NETWORK.net.confirmed or 0
            local compare_until = math.min(confirmed_now, peer_confirmed) - window - 60
            for f, remote in pairs(NETWORK.net.pending_hash) do
                if f <= compare_until then
                    local local_hash = NETWORK.snap_hash[f]
                    if local_hash ~= nil then
                        local_hash = math.floor(local_hash) % 4294967296
                        if local_hash ~= remote then
                            NETWORK.desync_pending = NETWORK.desync_pending or {}
                            NETWORK.desync_pending[f] = remote
                        end
                    else
                        NETWORK.hash_compare_skipped = (NETWORK.hash_compare_skipped or 0) + 1
                    end
                    NETWORK.net.pending_hash[f] = nil
                end
            end
        end
        -- 复核: 等 600 帧之后再看最终 snap_hash, 仍然不同才算真的 desync
        if NETWORK.desync_pending ~= nil then
            for f, remote in pairs(NETWORK.desync_pending) do
                if frame >= f + 600 then
                    local final_hash = NETWORK.snap_hash[f]
                    if final_hash ~= nil
                    and math.floor(final_hash) % 4294967296 ~= remote then
                        NETWORK.desync_count = (NETWORK.desync_count or 0) + 1
                        if NETWORK.desync_count <= 8
                        and NETWORK_OPTIONS.hashcheck then
                            print(string.format("[net] DESYNC f=%d local=%08X remote=%08X",
                                f, math.floor(final_hash) % 4294967296, remote))
                        end
                        -- 该帧的输入信息落盘, 供两边 diff
                        do
                            local lines = {
                                string.format("f=%d", f),
                                "inpL=" .. tostring(NETWORK.input["L"][f]),
                                "inpR=" .. tostring(NETWORK.input["R"][f]),
                                "usedR=" .. tostring(NETWORK.net.used and NETWORK.net.used[f]),
                                "remR=" .. tostring(NETWORK.net.remote_inputs and NETWORK.net.remote_inputs[f]),
                                "remStateR=" .. tostring(NETWORK.net.remote_states and NETWORK.net.remote_states[f]),
                                "confirmed=" .. tostring(NETWORK.confirmed_frame),
                                "toofar=" .. tostring(NETWORK.rollback_too_far or 0),
                                "rbfail=" .. tostring(NETWORK.rollback_fail or 0),
                            }
                            love.filesystem.write("desyncinput_" .. f .. "_" ..
                                tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
                                table.concat(lines,"\n"))
                        end
                        -- 按 root 落盘, 供两边 diff
                        local rh = NETWORK.root_hash[f]
                        if rh ~= nil then
                            local lines = {}
                            for k,v in pairs(rh) do
                                lines[#lines + 1] = tostring(k) .. "=" .. tostring(v)
                            end
                            table.sort(lines)
                            love.filesystem.write("roothash_" .. f .. "_" ..
                                tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
                                table.concat(lines,"\n"))
                        end
                    end
                    NETWORK.desync_pending[f] = nil
                end
            end
        end
        if NETWORK.root_at ~= nil and NETWORK.root_at_printed ~= true
        and frame >= (tonumber(os.getenv("NETPLAY_UDP_ROOTFRAME") or "0") + (NETWORK.max_snapshot or 120) + 1) then
            NETWORK.root_at_printed = true
            for name, h in pairs(NETWORK.root_at) do
                print(string.format("[root] %s %08X", name, h % 4294967296))
            end
            local dbg = NETWORK.dbg_at
            if dbg ~= nil then
                print(string.format("[dbg] rng=%s", tostring(dbg.rng)))
                for _,line in ipairs(dbg.proj) do
                    print("[dbg] proj " .. line)
                end
                for nm,val in pairs(dbg.scalar) do
                    print("[dbg] scalar " .. nm .. " " .. tostring(val))
                end
            end
        end
        -- 只打印已经出了快照窗口的帧, 这种 hash 才是最终值
        local stable_frame = frame - (NETWORK.max_snapshot or 120) - 120
        if NETWORK_OPTIONS.log
        and stable_frame >= 0 and stable_frame % 60 == 0
        and NETWORK.last_stable_log ~= stable_frame then
            NETWORK.last_stable_log = stable_frame
            print(string.format("[net] conf=%d rb=%d fail=%d desync=%d maxdist=%d hskip=%d cskip=%d",
                confirmed, NETWORK.rollback_count,
                NETWORK.rollback_fail or 0, NETWORK.desync_count or 0,
                NETWORK.max_rb_dist or 0,
                NETWORK.hash_skipped or 0, NETWORK.hash_compare_skipped or 0))
        end
    elseif not NETWORK.online then
        NETWORK.confirmed_frame = frame
        network_events_confirm(frame)
        network_events_drop_until(frame)
    end
    network_snapshot_gc()
end
-- 对方输入领先太多时, 一帧内多跑几步追上去(最多 8 步)
function network_advance()
    network_advance_step()
    if NETWORK.net == nil or NETWORK.net.state ~= "ready" then
        return
    end
    if NETWORK_OPTIONS.no_catchup then
        return
    end
    local caught = 0
    while caught < 8 and (NETWORK.net.remote_max or 0) - NETWORK.frame > 2 do
        network_advance_step()
        caught = caught + 1
    end
end
function network_snapshot_gc()
    local oldest = NETWORK.frame - NETWORK.max_snapshot
    if oldest <= 0 then
        return
    end
    for f in pairs(NETWORK.snapshot) do
        if f < oldest and f < (NETWORK.confirmed_frame or 0) - 2 then
            if f % 60 == 0 then
                if os.getenv("NETPLAY_ROOTDUMP") == "1" and NETWORK.snapshot[f] ~= nil then
                    local world = NETWORK.snapshot[f]
                    local out = {}
                    for i,name in ipairs(NETWORK.root_object_names) do
                        out[#out + 1] = string.format("%s=%08X", name,
                            network_hash_obj(world.objs[i] or {}) % 4294967296)
                    end
                    for i,item in ipairs(world.proj.L or {}) do
                        out[#out + 1] = string.format("proj.L.%d=%08X", i,
                            network_hash_projectile(item) % 4294967296)
                    end
                    for i,item in ipairs(world.proj.R or {}) do
                        out[#out + 1] = string.format("proj.R.%d=%08X", i,
                            network_hash_projectile(item) % 4294967296)
                    end
                    for name,value in pairs(world.scalars) do
                        if type(value) == "number" then
                            out[#out + 1] = string.format("%s=%.0f", name, value)
                        end
                    end
                    out[#out + 1] = "rng.sim=" .. tostring(world.rng.sim)
                    table.sort(out)
                    love.filesystem.write("roots_" .. f .. "_" ..
                        (NETWORK_OPTIONS.side) .. ".txt",
                        table.concat(out,"\n"))
                end
                if os.getenv("NETPLAY_SNAP_AUTODUMP") == "1" and NETWORK.snapshot[f] ~= nil then
                    local lines = network_snapshot_lines(NETWORK.snapshot[f])
                    love.filesystem.write("snapf_" .. f .. "_" ..
                        (NETWORK_OPTIONS.side) .. ".txt",
                        table.concat(lines,"\n"))
                end
                -- 这一帧已经不会被回滚重算了, 现在算的 hash 就是最终值
                -- 必须和创建时用的函数一致, 否则两边/前后会用不同算法比较
                NETWORK.snap_hash[f] = network_hash_snapshot(NETWORK.snapshot[f])
                local sd_from = tonumber(os.getenv("NETPLAY_SNAPDUMP_FROM") or "")
                local sd_to = tonumber(os.getenv("NETPLAY_SNAPDUMP_TO") or "")
                if sd_from ~= nil and sd_to ~= nil and f >= sd_from and f <= sd_to then
                    network_dump_snapshot(f, NETWORK_OPTIONS.side)
                end
                if os.getenv("NETPLAY_INPUTDUMP") == "1" then
                    -- 记录"最终结算"的输入(已经过纠正), 用于两边 diff
                    NETWORK.input_final = NETWORK.input_final or {}
                    NETWORK.input_final[#NETWORK.input_final + 1] = string.format(
                        "%d %s %s", f,
                        tostring(NETWORK.input["L"][f]),
                        tostring(NETWORK.input["R"][f]))
                    if true then
                        love.filesystem.write("inputsf_" ..
                            tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
                            table.concat(NETWORK.input_final,"\n"))
                    end
                end
            end
            if os.getenv("NETPLAY_FRAMEHASH") == "1" and NETWORK.snapshot[f] ~= nil then
                NETWORK.framehash = NETWORK.framehash or {}
                NETWORK.framehash[#NETWORK.framehash + 1] = string.format("%d %d", f,
                    math.floor(network_hash_snapshot(NETWORK.snapshot[f])) % 4294967296)
                if #NETWORK.framehash % 200 == 0 then
                    love.filesystem.write("framehash_" ..
                        tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
                        table.concat(NETWORK.framehash,"\n"))
                end
            end
            local sd_from2 = tonumber(os.getenv("NETPLAY_SNAPDUMP_FROM") or "")
            local sd_to2 = tonumber(os.getenv("NETPLAY_SNAPDUMP_TO") or "")
            if sd_from2 ~= nil and sd_to2 ~= nil and f >= sd_from2 and f <= sd_to2 then
                network_dump_snapshot(f, NETWORK_OPTIONS.side)
            end
            NETWORK.snapshot[f] = nil
            NETWORK.hash[f] = nil
            if f < NETWORK.frame - 2000 then
                NETWORK.snap_hash[f] = nil
            end
        end
    end
end
-- 恢复单帧(不重算)
function network_restore_frame(target)
    local world = NETWORK.snapshot[target]
    if not world then
        return false
    end
    network_events_discard_after(target)
    network_restore_world(world)
    network_remove_vfx_after(target)
    NETWORK.frame = target
    if os.getenv("NETPLAY_RBLOG") == "1" then
        local lp = network_side_char("L")
        local rp = network_side_char("R")
        print(string.format("[rb] restore target=%d yL=%.2f yR=%.2f",
            target, lp[2], rp[2]))
    end
    return true
end
-- 从当前帧往后重算到 to(含)
function network_resim_frames(from,to)
    NETWORK.resimulating = true
    if os.getenv("NETPLAY_RBLOG") == "1" then
        print(string.format("[rb] resim from=%d to=%d", from, to))
    end
    for frame = from + 1,to do
        NETWORK.frame = frame
        network_fx_rng_reseed(frame,0)
        network_input_apply(frame)
        network_events_begin(frame)
        NETWORK.capture_events = true
        local rblog = os.getenv("NETPLAY_RBLOG") == "1"
        local bl, br, blx
        if rblog then
            local lp = network_side_char("L")
            local rp = network_side_char("R")
            bl, br, blx = lp[2], rp[2], lp[1]
        end
        update_game_scene_simulation()
        NETWORK.capture_events = false
        if rblog then
            local lp = network_side_char("L")
            local rp = network_side_char("R")
            print(string.format("[rb] step f=%d yL %.2f->%.2f yR %.2f->%.2f ystr=%.2f sf=%s/%s gs=%s/%s run=%s/%s",
                frame, bl, lp[2], br, rp[2], lp["y"],
                tostring(lp["game_speed_subframe"]), tostring(rp["game_speed_subframe"]),
                tostring(common_game_scene_get_character_effective_game_speed(lp)),
                tostring(common_game_scene_get_character_effective_game_speed(rp)),
                tostring(common_game_scene_character_run_at_this_frame(lp)),
                tostring(common_game_scene_character_run_at_this_frame(rp))))
        end
        network_stamp_vfx(frame)
        NETWORK.last_event_count = network_events_count(frame)
        NETWORK.hash[frame] = network_hash_world()
        NETWORK.snapshot[frame] = network_snapshot_world(frame)
        if frame % 60 == 0 then
            -- 重算后刷新校验用 hash(与创建时同函数)
            NETWORK.snap_hash[frame] = network_hash_snapshot(NETWORK.snapshot[frame])
        end
        NETWORK.resim_frame_count = NETWORK.resim_frame_count + 1
    end
    NETWORK.resimulating = false
    network_events_drop_until(NETWORK.events_confirmed or 0)
end
-- 回滚到 target 并重算回原来的当前帧
function network_rollback_to(target)
    local last = NETWORK.frame
    if not network_restore_frame(target) then
        return false
    end
    NETWORK.rollback_count = NETWORK.rollback_count + 1
    network_resim_frames(target,last)
    return true
end
-- 每个根对象单独哈希(调试/定位 desync 用)
function network_hash_roots()
    local res = {}
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = network_hash_obj(obj)
        end
    end
    return res
end
-- 回滚后本端重新预测: 从 target 往后跑到 target+count
function network_rollback_and_repredict(target,count)
    local ok = network_rollback_to(target)
    if not ok then
        return false
    end
    for _ = 1,count do
        network_advance()
    end
    return true
end

function network_is_sim_active()
    return NETWORK ~= nil and NETWORK.enabled == true
end
-- 只收包/推进握手, 不推进仿真(黑屏/暂停阶段用)
function network_poll()
    if NETWORK == nil or NETWORK.net == nil then
        return
    end
    local now = love.timer.getTime()
    NETWORK.net:update(now)
    NETWORK.net:apply_to(NETWORK.input, NETWORK.net.remote_side)
end
-- 场景 preset 时调用: 重建根集/随机流
function network_scene_preset()
    network_new()
    network_init()
    if NETWORK_SELFTEST_MODE then
        network_selftest_boot()
    end
    if NETWORK_VFX_TEST_MODE then
        network_vfxtest_boot()
    end
    if NETWORK_LOCAL_TEST_MODE then
        -- 本地训练: 强制离线
    elseif NETWORK_OPTIONS.peer ~= nil then
        network_enable(true)
        network_net_start_from_env()
    elseif game_mode_is_online() and NETWORK_ONLINE_ENABLED then
        network_enable(true)
    end
end
-- 统计当前世界快照里还剩多少"行为引用"(用于判断离可序列化还差多少)
function network_audit_world()
    local stats = {
        objects = 0,
        function_refs = 0,
        userdata_refs = 0,
        object_refs = 0,
        animation_refs = 0,
        vfx_objects = 0,
        projectile_objects = 0
    }
    local function visit_object(obj)
        for k,v in pairs(obj) do
            local t = type(v)
            if t == "function" then
                stats.function_refs = stats.function_refs + 1
            elseif t == "userdata" then
                stats.userdata_refs = stats.userdata_refs + 1
            elseif t == "table" then
                if network_key_is_container(k) then
                    for i = 1,#v do
                        visit_object(v[i])
                    end
                elseif type(k) == "string" and k:find("animation",1,true) then
                    stats.animation_refs = stats.animation_refs + 1
                elseif not network_table_is_pure(v) then
                    stats.object_refs = stats.object_refs + 1
                end
            end
        end
    end
    for i = 1,#NETWORK.root_object_names do
        local obj = _G[NETWORK.root_object_names[i]]
        if obj ~= nil then
            stats.objects = stats.objects + 1
            visit_object(obj)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,tn in ipairs(NETWORK_VFX_TABLES) do
            stats.vfx_objects = stats.vfx_objects + #char[tn]
        end
        for _,tn in ipairs(NETWORK_PROJECTILE_TABLES) do
            stats.projectile_objects = stats.projectile_objects + #char[tn]
        end
    end
    return stats
end
-- 联机: 从环境变量读配置并开会话
--   NETWORK_UDP_PEER=ip:port   NETWORK_UDP_BIND=ip:port   NETWORK_UDP_SIDE=L|R   NETWORK_UDP_DELAY=2
function network_net_start_from_env()
    local peer = NETWORK_OPTIONS.peer
    if peer == nil then
        return false
    end
    local peer_ip, peer_port = peer:match("^([^:]+):(%d+)$")
    local bind = NETWORK_OPTIONS.bind
    local bind_ip, bind_port = bind:match("^([^:]+):(%d+)$")
    local side = NETWORK_OPTIONS.side
    local delay = NETWORK_OPTIONS.delay
    if peer_ip == nil or bind_ip == nil then
        print("[network] bad NETWORK_UDP_PEER/BIND")
        return false
    end
    local transport = require("scenes.game_scene.network.transport")
    local network_session = require("scenes.game_scene.network.network_session")
    local sock, err = transport.new()
    if sock == nil then
        print("[network] transport unavailable: " .. tostring(err))
        return false
    end
    local ok, oerr = sock:open(bind_ip, tonumber(bind_port))
    if not ok then
        print("[network] bind failed: " .. tostring(oerr))
        return false
    end
    local session_id = NETWORK_OPTIONS.session_id
    if session_id == 0 then
        session_id = 0x40000000 + (os.time() % 0x3FFFFFFF)
    end
    local net = network_session.new(sock, {
        remote_ip = peer_ip,
        remote_port = tonumber(peer_port),
        local_side = side,
        input_delay = delay,
        session = session_id,
        char_l = 4,
        char_r = 4,
        name = side
    })
    net.on_hash = function(frame, remote_hash)
        local h = NETWORK.hash[frame]
        if h == nil then
            return
        end
        if frame > NETWORK.frame - (NETWORK.max_snapshot or 120) - 1 then
            return
        end
        local local_hash = math.floor(h) % 4294967296
        if local_hash ~= remote_hash then
            NETWORK.desync_count = (NETWORK.desync_count or 0) + 1
            if NETWORK.desync_count <= 8 then
                print(string.format("[net] DESYNC frame=%d local=%08X remote=%08X",
                    frame, local_hash, remote_hash))
            end
        end
    end
    net:set_latency(NETWORK_OPTIONS.latency_ms)
    if NETWORK_OPTIONS.bot then
        NETWORK.bot = true
    end
    NETWORK.net = net
    NETWORK.online = true
    NETWORK.local_side = side
    -- 关键: 游戏自己的控制器分配用的是 NETWORK_MATCH_SIDE(默认写死 "L"),
    -- 非 L 侧会把键盘分配给对面, 本地这边拿到的是 {"network"} 控制器,
    -- 采样出来就是 0/残值, 表现为 hold 指令一帧按下一帧松开
    NETWORK_MATCH_SIDE = side
    NETWORK_OTHER_SIDE = (side == "L") and "R" or "L"
    if INPUT_SYS_CURRENT_CONTROLLER[side] == nil then
        INPUT_SYS_CURRENT_CONTROLLER[side] = {"keyboard"}
    end
    net:start_handshake()
    print(string.format("[network] udp bind=%s:%s peer=%s:%s side=%s session=%08X",
        bind_ip, bind_port, peer_ip, peer_port, side, session_id))
    return true
end
-- 调试: 把某个帧的完整仿真状态写成文本, 两边 diff 用
local function network_dump_value(lines,prefix,v,depth)
    local t = type(v)
    if t == "number" then
        -- %.17g: 暴露 double 的精确值, 避免 tostring 四舍五入掩盖低位差异
        lines[#lines + 1] = prefix .. "=(n)" .. string.format("%.17g", v)
    elseif t == "string" then
        -- 带类型标记: 数字 5 和字符串 "5" 的 tostring 一样, 但 hash 不同
        lines[#lines + 1] = prefix .. "=(s)" .. tostring(v)
    elseif t == "boolean" then
        lines[#lines + 1] = prefix .. "=(b)" .. tostring(v)
    elseif t == "table" and depth <= 8 and network_table_is_pure(v) then
        for k,x in pairs(v) do
            -- key 也带类型标记: 数字键 1 和字符串键 "1" 的 hash 不同
            local kt = (type(k) == "number") and "k" or "s"
            network_dump_value(lines,prefix .. "." .. kt .. tostring(k),x,depth + 1)
        end
    end
end
function network_state_dump(frame,side)
    local lines = {}
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            network_dump_value(lines,name,obj,0)
        end
    end
    for i = 1,#NETWORK.root_scalar_names do
        local nm = NETWORK.root_scalar_names[i]
        lines[#lines + 1] = nm .. "=" .. tostring(_G[nm])
    end
    for _,sd in ipairs({"L","R"}) do
        local char = network_side_char(sd)
        for _,tn in ipairs(NETWORK_PROJECTILE_TABLES) do
            for pi = 1,#char[tn] do
                network_dump_value(lines,sd .. "." .. tn .. "." .. pi,char[tn][pi],0)
            end
        end
    end
    for f = frame - 6,frame + 6 do
        lines[#lines + 1] = string.format("input.L.%d=%s",f,tostring(NETWORK.input["L"][f]))
        lines[#lines + 1] = string.format("input.R.%d=%s",f,tostring(NETWORK.input["R"][f]))
        if NETWORK.net ~= nil then
            lines[#lines + 1] = string.format("used.%d=%s",f,tostring(NETWORK.net.used[f]))
            lines[#lines + 1] = string.format("remote.%d=%s",f,tostring(NETWORK.net.remote_inputs[f]))
        end
    end
    lines[#lines + 1] = "hold.L=" .. tostring(NETWORK.input_hold["L"])
    lines[#lines + 1] = "hold.R=" .. tostring(NETWORK.input_hold["R"])
    lines[#lines + 1] = "rng=" .. tostring(NETWORK.sim_rng.s)
    table.sort(lines)
    love.filesystem.write("state_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] state dump frame=%d side=%s lines=%d",frame,side,#lines))
end
-- 调试: 把某一帧的快照内容写成文本(不受回滚时机影响, 双方可比)
-- 快照 -> 排序后的文本行(和 dump 同一套规则)
function network_snapshot_lines(world)
    local lines = {}
    for i,name in ipairs(NETWORK.root_object_names) do
        network_dump_value(lines,name,world.objs[i] or {},0)
    end
    for name,value in pairs(world.scalars) do
        lines[#lines + 1] = name .. "=" .. tostring(value)
    end
    for i,item in ipairs(world.proj.L or {}) do
        network_dump_value(lines,"proj.L." .. i,item,0)
    end
    for i,item in ipairs(world.proj.R or {}) do
        network_dump_value(lines,"proj.R." .. i,item,0)
    end
    lines[#lines + 1] = "rng.sim=" .. tostring(world.rng.sim)
    lines[#lines + 1] = "rng.fx=" .. tostring(world.rng.fx)
    lines[#lines + 1] = "side_rng.L=" .. tostring(world.side_rng.L and world.side_rng.L.s)
    lines[#lines + 1] = "side_rng.R=" .. tostring(world.side_rng.R and world.side_rng.R.s)
    table.sort(lines)
    return lines
end
function network_snapshot_text_hash(world)
    local lines = network_snapshot_lines(world)
    local h = 2166136261
    for i = 1,#lines do
        h = network_hash_string(h,lines[i])
        h = network_hash_mix(h,i)
    end
    return h
end
function network_dump_snapshot(frame,side)
    local world = NETWORK.snapshot[frame]
    if world == nil then
        return false
    end
    local lines = {}
    for i,name in ipairs(NETWORK.root_object_names) do
        network_dump_value(lines,name,world.objs[i] or {},0)
        lines[#lines + 1] = string.format("HASHROOT.%s=%d", name,
            network_hash_obj(world.objs[i] or {}))
        if os.getenv("NETPLAY_PAIRHASH") == "1" then
            for k,v in pairs(world.objs[i] or {}) do
                local ph = network_hash_pair(k,v)
                if ph ~= nil then
                    lines[#lines + 1] = string.format("PAIR.%s.%s=%d", name,
                        tostring(k), ph)
                end
            end
        end
    end
    lines[#lines + 1] = "HASHWORLD=" .. tostring(network_hash_snapshot(world))
    for name,value in pairs(world.scalars) do
        lines[#lines + 1] = name .. "=" .. tostring(value)
    end
    for i,item in ipairs(world.proj.L or {}) do
        network_dump_value(lines,"proj.L." .. i,item,0)
    end
    for i,item in ipairs(world.proj.R or {}) do
        network_dump_value(lines,"proj.R." .. i,item,0)
    end
    lines[#lines + 1] = "rng.sim=" .. tostring(world.rng.sim)
    lines[#lines + 1] = "rng.fx=" .. tostring(world.rng.fx)
    lines[#lines + 1] = "side_rng.L=" .. tostring(world.side_rng.L and world.side_rng.L.s)
    lines[#lines + 1] = "side_rng.R=" .. tostring(world.side_rng.R and world.side_rng.R.s)
    table.sort(lines)
    love.filesystem.write("snap_" .. frame .. "_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] snapshot dump frame=%d side=%s lines=%d",frame,side,#lines))
    return true
end