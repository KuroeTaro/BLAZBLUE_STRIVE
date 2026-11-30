-- 回滚会话: 帧推进 / 快照 / 回滚重算 / 哈希
local session_bit = require("bit")
-- 约定:
--   NETPLAY.snapshot[f] 是"第 f 帧跑完"之后的纯状态
--   回滚到 f = 恢复 snapshot[f], 然后从 f+1 重算到当前帧
function netplay_new()
    NETPLAY = {
        enabled = false,
        online = false,
        frame = 0,
        confirmed_frame = 0,
        max_snapshot = 120,
        max_rollback = 30,
        snapshot = {},
        hash = {},
        input = {L = {},R = {}},
        input_hold = {L = 0,R = 0},
        sfx_play_count = 0,
        rollback_count = 0,
        resim_frame_count = 0,
        root_obj_names = {},
        root_scalar_names = {"SCENE_TIMER"},
        ready = false,
        local_side = "L"
    }
    netplay_input_clear()
    netplay_events_reset()
    NETPLAY.sim_rng = netplay_rng_new(0x13572468)
    NETPLAY.fx_rng = netplay_rng_new(0x24681357)
end
-- 找出所有需要进快照的全局(只在场景初始化时做一次)
function netplay_build_roots()
    local names = {}
    for name,value in pairs(_G) do
        if type(name) == "string"
        and type(value) == "table"
        and name:sub(1,4) == "obj_"
        and name:find("game_scene",1,true)
        and not name:find("_data_",1,true)
        then
            names[#names + 1] = name
        end
    end
    local extra = {
        "ROUND_TIMER",
        "WIN_MARK",
        "MATCH_POINT",
        "INPUT_SYS_CURRENT_COMMAND",
        "INPUT_SYS_CURRENT_COMMAND_STATE"
    }
    for i = 1,#extra do
        if type(_G[extra[i]]) == "table" then
            names[#names + 1] = extra[i]
        end
    end
    table.sort(names)
    NETPLAY.root_obj_names = names
end
function netplay_root_pairs()
    return NETPLAY.root_obj_names
end
-- 投物: 3 张表 x 2 侧, 每个对象存"引用 + 字段快照"
NETPLAY_PROJECTILE_TABLES = {
    "projectile_front_table",
    "projectile_back_table",
    "projectile_burst_RC_table"
}
function netplay_side_char(side)
    if side == "L" then
        return obj_char_game_scene_char_LP
    end
    return obj_char_game_scene_char_RP
end
function netplay_snapshot_projectiles()
    local res = {}
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        local side_snap = {}
        for _,table_name in ipairs(NETPLAY_PROJECTILE_TABLES) do
            local list = char[table_name]
            local list_snap = {}
            for i = 1,#list do
                local obj = list[i]
                list_snap[i] = {ref = obj,snap = netplay_snapshot_obj(obj)}
            end
            side_snap[table_name] = list_snap
        end
        res[side] = side_snap
    end
    return res
end
function netplay_restore_projectiles(snap)
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,table_name in ipairs(NETPLAY_PROJECTILE_TABLES) do
            local list = char[table_name]
            local list_snap = snap[side][table_name]
            for i = #list,1,-1 do
                list[i] = nil
            end
            for i = 1,#list_snap do
                local item = list_snap[i]
                netplay_restore_obj(item.ref,item.snap)
                list[i] = item.ref
            end
        end
    end
end
-- VFX: 和投物一样按"引用 + 字段快照"存, 回滚动时连生命周期一起恢复
function netplay_snapshot_vfx()
    local res = {}
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        local side_snap = {}
        for _,table_name in ipairs(NETPLAY_VFX_TABLES) do
            local list = char[table_name]
            local list_snap = {}
            for i = 1,#list do
                local obj = list[i]
                list_snap[i] = {ref = obj,snap = netplay_snapshot_obj(obj)}
            end
            side_snap[table_name] = list_snap
        end
        res[side] = side_snap
    end
    return res
end
function netplay_restore_vfx(snap)
    if not snap then
        return
    end
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,table_name in ipairs(NETPLAY_VFX_TABLES) do
            local list = char[table_name]
            local list_snap = snap[side][table_name]
            for i = #list,1,-1 do
                list[i] = nil
            end
            for i = 1,#list_snap do
                local item = list_snap[i]
                netplay_restore_obj(item.ref,item.snap)
                list[i] = item.ref
            end
        end
    end
end
function netplay_snapshot_world(frame)
    local world = {
        frame = frame,
        objs = {},
        scalars = {},
        proj = netplay_snapshot_projectiles(),
        vfx = netplay_snapshot_vfx(),
        rng = netplay_snapshot_rng(),
        side_rng = {}
    }
    for i = 1,#NETPLAY.root_obj_names do
        local name = NETPLAY.root_obj_names[i]
        local obj = _G[name]
        if obj ~= nil then
            world.objs[i] = netplay_snapshot_obj(obj)
        end
    end
    for i = 1,#NETPLAY.root_scalar_names do
        local name = NETPLAY.root_scalar_names[i]
        world.scalars[name] = _G[name]
    end
    world.side_rng.L = netplay_snapshot_side_rng("L")
    world.side_rng.R = netplay_snapshot_side_rng("R")
    return world
end
function netplay_snapshot_side_rng(side)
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
function netplay_restore_side_rng(side,snap)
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
function netplay_restore_world(world)
    for i = 1,#NETPLAY.root_obj_names do
        local name = NETPLAY.root_obj_names[i]
        local obj = _G[name]
        local snap = world.objs[i]
        if obj ~= nil and snap ~= nil then
            netplay_restore_obj(obj,snap)
        end
    end
    for name,value in pairs(world.scalars) do
        _G[name] = value
    end
    netplay_restore_vfx(world.vfx)
    netplay_restore_projectiles(world.proj)
    netplay_restore_rng(world.rng)
    netplay_restore_side_rng("L",world.side_rng.L)
    netplay_restore_side_rng("R",world.side_rng.R)
    NETPLAY.frame = world.frame
end
function netplay_hash_world()
    local h = 2166136261
    for i = 1,#NETPLAY.root_obj_names do
        local obj = _G[NETPLAY.root_obj_names[i]]
        if obj ~= nil then
            h = session_bit.tobit(h + netplay_hash_obj(obj) + i)
        end
    end
    for i = 1,#NETPLAY.root_scalar_names do
        local value = _G[NETPLAY.root_scalar_names[i]]
        if type(value) == "number" then
            h = netplay_hash_number(h,value)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,table_name in ipairs(NETPLAY_PROJECTILE_TABLES) do
            local list = char[table_name]
            for j = 1,#list do
                h = session_bit.tobit(h + netplay_hash_projectile(list[j]) + j*131)
            end
        end
    end
    h = netplay_hash_mix(h,NETPLAY.sim_rng.s)
    return h
end
-- VFX: 记录生成帧, 回滚时删掉预测出来的对象
NETPLAY_VFX_TABLES = {
    "VFX_HUD_table",
    "VFX_hit_front_table",
    "VFX_hit_back_table",
    "VFX_status_front_table",
    "VFX_status_back_table",
    "VFX_common_front_table",
    "VFX_common_back_table",
    "VFX_black_overlay_table"
}
function netplay_stamp_vfx(frame)
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,table_name in ipairs(NETPLAY_VFX_TABLES) do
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
function netplay_remove_vfx_after(frame)
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,table_name in ipairs(NETPLAY_VFX_TABLES) do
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
function netplay_count_vfx()
    local n = 0
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,table_name in ipairs(NETPLAY_VFX_TABLES) do
            n = n + #char[table_name]
        end
    end
    return n
end
-- 初始化(场景 preset 时调用)
-- 表现层随机流: insert_VFX_* / VFX update 里的 math.random 不消耗判定流
-- (否则 VFX 数量一有差异, 判定随机数序列就会错位)
function netplay_wrap_fx_functions()
    if NETPLAY_FX_WRAPPED then
        return
    end
    NETPLAY_FX_WRAPPED = true
    for name,fn in pairs(_G) do
        if type(name) == "string" and type(fn) == "function"
        and name:sub(1,10) == "insert_VFX"
        then
            _G[name] = function(...)
                local prev = NETPLAY.rng_mode
                NETPLAY.rng_mode = "fx"
                local a,b,c,d = fn(...)
                NETPLAY.rng_mode = prev
                return a,b,c,d
            end
        end
    end
    for _,name in ipairs({"update_game_scene_char_LP_VFX","update_game_scene_char_RP_VFX"}) do
        local fn = _G[name]
        if type(fn) == "function" then
            _G[name] = function()
                local prev = NETPLAY.rng_mode
                NETPLAY.rng_mode = "fx"
                fn()
                NETPLAY.rng_mode = prev
            end
        end
    end
end
function netplay_init()
    if not NETPLAY then
        netplay_new()
    end
    netplay_build_roots()
    netplay_mark_readonly_tables()
    netplay_install_random()
    netplay_wrap_fx_functions()
    NETPLAY.ready = true
end
function netplay_enable(online)
    netplay_init()
    NETPLAY.enabled = true
    NETPLAY.online = online and true or false
    NETPLAY.frame = 0
    NETPLAY.confirmed_frame = 0
    NETPLAY.events_confirmed = 0
    NETPLAY.snapshot = {}
    NETPLAY.hash = {}
    netplay_input_clear()
    netplay_events_reset()
    NETPLAY.sim_rng = netplay_rng_new(0x13572468)
    NETPLAY.fx_rng = netplay_rng_new(0x24681357)
end
-- 推进一帧(唯一入口)
function netplay_advance()
    local frame = NETPLAY.frame + 1
    NETPLAY.frame = frame
    if not NETPLAY.input_frozen then
        netplay_input_sample_local(NETPLAY.local_side or "L",frame)
    end
    netplay_fx_rng_reseed(frame,0)
    netplay_input_apply(frame)
    netplay_events_begin(frame)
    NETPLAY.capture_events = true
    update_game_scene_sim_core()
    NETPLAY.capture_events = false
    netplay_stamp_vfx(frame)
    NETPLAY.last_event_count = netplay_events_count(frame)
    NETPLAY.hash[frame] = netplay_hash_world()
    NETPLAY.snapshot[frame] = netplay_snapshot_world(frame)
    -- 本端确认帧(纯本地回滚时等于当前帧; 联网时由传输层推进)
    if not NETPLAY.online then
        NETPLAY.confirmed_frame = frame
        netplay_events_confirm(frame)
        netplay_events_drop_until(frame)
    end
    netplay_snapshot_gc()
end
function netplay_snapshot_gc()
    local oldest = NETPLAY.frame - NETPLAY.max_snapshot
    if oldest <= 0 then
        return
    end
    for f in pairs(NETPLAY.snapshot) do
        if f < oldest and f < (NETPLAY.confirmed_frame or 0) - 2 then
            NETPLAY.snapshot[f] = nil
            NETPLAY.hash[f] = nil
        end
    end
end
-- 恢复单帧(不重算)
function netplay_restore_frame(target)
    local world = NETPLAY.snapshot[target]
    if not world then
        return false
    end
    netplay_events_discard_after(target)
    netplay_restore_world(world)
    netplay_remove_vfx_after(target)
    NETPLAY.frame = target
    return true
end
-- 从当前帧往后重算到 to(含)
function netplay_resim_frames(from,to)
    for frame = from + 1,to do
        NETPLAY.frame = frame
        netplay_fx_rng_reseed(frame,0)
        netplay_input_apply(frame)
        netplay_events_begin(frame)
        NETPLAY.capture_events = true
        update_game_scene_sim_core()
        NETPLAY.capture_events = false
        netplay_stamp_vfx(frame)
        NETPLAY.last_event_count = netplay_events_count(frame)
        NETPLAY.hash[frame] = netplay_hash_world()
        NETPLAY.snapshot[frame] = netplay_snapshot_world(frame)
        NETPLAY.resim_frame_count = NETPLAY.resim_frame_count + 1
    end
    netplay_events_drop_until(NETPLAY.events_confirmed or 0)
end
-- 回滚到 target 并重算回原来的当前帧
function netplay_rollback_to(target)
    local last = NETPLAY.frame
    if not netplay_restore_frame(target) then
        return false
    end
    NETPLAY.rollback_count = NETPLAY.rollback_count + 1
    netplay_resim_frames(target,last)
    return true
end
-- 每个根对象单独哈希(调试/定位 desync 用)
function netplay_hash_roots()
    local res = {}
    for i = 1,#NETPLAY.root_obj_names do
        local name = NETPLAY.root_obj_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = netplay_hash_obj(obj)
        end
    end
    return res
end
-- 回滚后本端重新预测: 从 target 往后跑到 target+count
function netplay_rollback_and_repredict(target,count)
    local ok = netplay_rollback_to(target)
    if not ok then
        return false
    end
    for _ = 1,count do
        netplay_advance()
    end
    return true
end

function netplay_is_sim_active()
    return NETPLAY ~= nil and NETPLAY.enabled == true
end
-- 场景 preset 时调用: 重建根集/随机流
function netplay_scene_preset()
    netplay_new()
    netplay_init()
    if NETPLAY_SELFTEST_MODE then
        netplay_selftest_boot()
    end
    if NETPLAY_VFX_TEST_MODE then
        netplay_vfxtest_boot()
    end
    if GAME_MODE == 2 and NETPLAY_ONLINE_ENABLED then
        netplay_enable(true)
    end
end
-- 统计当前世界快照里还剩多少"行为引用"(用于判断离可序列化还差多少)
function netplay_audit_world()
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
                if netplay_key_is_container(k) then
                    for i = 1,#v do
                        visit_object(v[i])
                    end
                elseif type(k) == "string" and k:find("animation",1,true) then
                    stats.animation_refs = stats.animation_refs + 1
                elseif not netplay_table_is_pure(v) then
                    stats.object_refs = stats.object_refs + 1
                end
            end
        end
    end
    for i = 1,#NETPLAY.root_obj_names do
        local obj = _G[NETPLAY.root_obj_names[i]]
        if obj ~= nil then
            stats.objects = stats.objects + 1
            visit_object(obj)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local char = netplay_side_char(side)
        for _,tn in ipairs(NETPLAY_VFX_TABLES) do
            stats.vfx_objects = stats.vfx_objects + #char[tn]
        end
        for _,tn in ipairs(NETPLAY_PROJECTILE_TABLES) do
            stats.projectile_objects = stats.projectile_objects + #char[tn]
        end
    end
    return stats
end