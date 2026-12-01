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
        -- 只留最近 10 帧快照(实测回滚距离 4~8 帧); 输入历史不受此限制, 用于回放
    max_snapshot = tonumber(os.getenv("NETPLAY_SNAP_WINDOW") or "") or 10,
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
-- 快照对象登记表: 按类别 + 固定顺序生成, 顺序在两端一致
-- 以后要缩小边界(比如把 HUD/播报/UI 移出仿真)只需要删对应的 add_prefix
function netplay_build_roots()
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
    NETPLAY.root_obj_names = names
    NETPLAY.object_ids = {}
    for k = 1,#names do
        NETPLAY.object_ids[names[k]] = k
    end
    if os.getenv("NETPLAY_ASSERT_ROOTS") == "1" then
        netplay_assert_roots_complete()
    end
end
-- 开发期断言: 登记表要和"扫 _G"得到的集合一致, 防止漏登记
-- 展示层对象: 不参与回滚/哈希(它们只读仿真状态, 不回写)
NETPLAY_PRESENTATION_PREFIX = {
    "obj_HUD_game_scene_",
    "obj_annoucer_game_scene_",
    "obj_UI_game_scene_"
}
local function netplay_is_presentation_name(name)
    for i = 1,#NETPLAY_PRESENTATION_PREFIX do
        local p = NETPLAY_PRESENTATION_PREFIX[i]
        if name:sub(1,#p) == p then
            return true
        end
    end
    return false
end
function netplay_assert_roots_complete()
    local registered = {}
    for k = 1,#NETPLAY.root_obj_names do
        registered[NETPLAY.root_obj_names[k]] = true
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
        if not registered[name] and not netplay_is_presentation_name(name) then
            missing = missing + 1
            print("[netplay] root missing: " .. name)
        end
    end
    for name in pairs(registered) do
        if not scanned[name] and name:sub(1,4) == "obj_" then
            extra = extra + 1
            print("[netplay] root extra: " .. name)
        end
    end
    print(string.format("[netplay] roots=%d scanned=%d missing=%d extra=%d (presentation excluded)",
        #NETPLAY.root_obj_names, scanned_count, missing, extra))
    return missing + extra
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
-- 只对快照内容做 hash(不读活对象), 相同内容必然相同 hash
function netplay_hash_snapshot(world)
    local h = 2166136261
    for i = 1,#NETPLAY.root_obj_names do
        local snap = world.objs[i]
        if snap ~= nil then
            h = session_bit.tobit(h + netplay_hash_obj(snap) + i)
        end
    end
    for name,value in pairs(world.scalars) do
        if type(value) == "number" then
            h = netplay_hash_number(h,value)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local list = world.proj[side]
        if list ~= nil then
            for j = 1,#list do
                h = session_bit.tobit(h + netplay_hash_projectile(list[j]) + j*131)
            end
        end
    end
    if world.rng ~= nil and world.rng.sim ~= nil then
        h = netplay_hash_mix(h,world.rng.sim)
    end
    return h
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
    if os.getenv("NETPLAY_ASSERT_SHARED") == "1" then
        print("[netplay] shared data aliases: " .. tostring(netplay_assert_no_shared_data()))
    end
    netplay_install_random()
    netplay_wrap_fx_functions()
    NETPLAY.ready = true
end
function netplay_enable(online)
    netplay_init()
    NETPLAY.enabled = true
    NETPLAY.online = online and true or false
    -- 输入延迟默认 0: 实测延迟+回滚索引换算会引入不一致, 先关掉
    NETPLAY.input_delay = tonumber(os.getenv("NETPLAY_INPUT_DELAY") or "0")
    NETPLAY.frame = 0
    NETPLAY.confirmed_frame = 0
    NETPLAY.events_confirmed = 0
    NETPLAY.snapshot = {}
    NETPLAY.hash = {}
    NETPLAY.snap_hash = {}
    netplay_input_clear()
    netplay_events_reset()
    NETPLAY.sim_rng = netplay_rng_new(0x13572468)
    NETPLAY.fx_rng = netplay_rng_new(0x24681357)
end
-- 推进一帧(唯一入口)
function netplay_advance_step()
    if NETPLAY.net ~= nil then
        local now = love.timer.getTime()
        NETPLAY.net:set_frame(NETPLAY.frame)
        NETPLAY.net:update(now)
        NETPLAY.net:apply_to(NETPLAY.input, NETPLAY.net.remote_side)
        if not NETPLAY.net:started(now) then
            return
        end
        local rb = NETPLAY.net:take_rollback()
        -- 输入 f 错了, 要恢复"f 之前"的状态再重算 f, 所以目标帧是 f-1
        -- rb 是"输入帧", 带延迟时对应仿真帧 rb+delay
        local delay = NETPLAY.input_delay or 0
        local rb_target = (rb ~= nil) and (rb + delay - 1) or nil
        if rb_target ~= nil and rb_target < 0 then
            rb_target = 0
        end
        if rb_target ~= nil and rb_target <= NETPLAY.frame then
            local dist = NETPLAY.frame - rb_target
            if dist > (NETPLAY.max_rb_dist or 0) then
                NETPLAY.max_rb_dist = dist
            end
            if rb_target < NETPLAY.frame - (NETPLAY.max_snapshot or 10) - 1 then
                NETPLAY.rollback_too_far = (NETPLAY.rollback_too_far or 0) + 1
                if NETPLAY.rollback_too_far <= 5 then
                    print(string.format("[net] rollback beyond window target=%d cur=%d",
                        rb_target, NETPLAY.frame))
                end
            end
            if not netplay_rollback_to(rb_target) then
                NETPLAY.rollback_fail = (NETPLAY.rollback_fail or 0) + 1
                if NETPLAY.rollback_fail <= 5 then
                    print(string.format("[net] rollback fail target=%d cur=%d", rb, NETPLAY.frame))
                end
            end
        end
    end
    if NETPLAY.frame == 0 and NETPLAY.snapshot[0] == nil then
        -- 开局重置判定随机流: 握手/过场期间任何消耗都不影响第 1 帧
        if NETPLAY.net ~= nil then
            NETPLAY.sim_rng = netplay_rng_new(0x13572468)
        end
        NETPLAY.snapshot[0] = netplay_snapshot_world(0)
    end
    local frame = NETPLAY.frame + 1
    NETPLAY.frame = frame
    if not NETPLAY.input_frozen then
        local side = NETPLAY.local_side or "L"
        local stored = NETPLAY.input[side] and NETPLAY.input[side][frame]
        if stored ~= nil then
            -- 回滚重算: 必须沿用当时记录的输入, 不能重新采样现在的键盘,
            -- 否则历史输入会被改写, 表现为按住方向键时动作/动画反复切换
            NETPLAY.input_hold[side] = stored
        else
            local bits = netplay_input_sample_local(side,frame)
            if NETPLAY.net ~= nil then
                NETPLAY.net:send_input(frame,bits)
            end
        end
    end
    netplay_fx_rng_reseed(frame,0)
    netplay_input_apply(frame)
    netplay_events_begin(frame)
    NETPLAY.capture_events = true
    update_game_scene_sim_core()
    NETPLAY.capture_events = false
    netplay_stamp_vfx(frame)
    if os.getenv("NETPLAY_UDP_INPUTLOG") == "1" and frame >= 55 and frame <= 65 then
        print(string.format("[in] f=%d L=%s R=%s usedR=%s",
            frame, tostring(NETPLAY.input["L"][frame]),
            tostring(NETPLAY.input["R"][frame]),
            tostring(NETPLAY.net and NETPLAY.net.used[frame])))
    end
    NETPLAY.last_event_count = netplay_events_count(frame)
    NETPLAY.hash[frame] = netplay_hash_world()
    local root_frame = tonumber(os.getenv("NETPLAY_UDP_ROOTFRAME") or "")
    local snap_frame = tonumber(os.getenv("NETPLAY_UDP_SNAPDUMP") or "")
    if snap_frame ~= nil and frame >= snap_frame + 30
    and NETPLAY.snap_dumped ~= true then
        NETPLAY.snap_dumped = netplay_dump_snapshot(snap_frame,os.getenv("NETPLAY_UDP_SIDE") or "?")
    end
    local dump_frame = tonumber(os.getenv("NETPLAY_UDP_STATEDUMP") or "")
    if dump_frame ~= nil and frame == dump_frame
    and (NETPLAY.net == nil or (NETPLAY.net.confirmed or 0) >= frame) then
        netplay_state_dump(frame,os.getenv("NETPLAY_UDP_SIDE") or "?")
    end
    if root_frame ~= nil and frame == root_frame then
        NETPLAY.root_at = netplay_hash_roots()
        NETPLAY.dbg_at = {rng = tonumber(NETPLAY.sim_rng.s), proj = {}, scalar = {}}
        for _,side in ipairs({"L","R"}) do
            local char = netplay_side_char(side)
            for _,tn in ipairs(NETPLAY_PROJECTILE_TABLES) do
                for pi = 1,#char[tn] do
                    NETPLAY.dbg_at.proj[#NETPLAY.dbg_at.proj + 1] =
                        string.format("%s.%s.%d=%08X", side, tn, pi,
                            netplay_hash_projectile(char[tn][pi]) % 4294967296)
                end
            end
        end
        for si = 1,#NETPLAY.root_scalar_names do
            local nm = NETPLAY.root_scalar_names[si]
            NETPLAY.dbg_at.scalar[nm] = _G[nm]
        end
    end
    if frame == 1 then
        local function ctrl_name(side)
            local c = INPUT_SYS_CURRENT_CONTROLLER[side]
            return c and tostring(c[1]) or "nil"
        end
        print(string.format("[netplay] input match=%s local=%s controllerL=%s controllerR=%s",
            tostring(NETWORK_MATCH_SIDE), tostring(NETPLAY.local_side),
            ctrl_name("L"), ctrl_name("R")))
    end
    if os.getenv("NETPLAY_STDBG") == "1"
    and (frame == 300 or frame == 600 or frame == 900) then
        print(string.format("[stdbg] f=%d L=%s R=%s", frame,
            tostring(netplay_input_state_pack(INPUT_SYS_CURRENT_COMMAND_STATE["L"])),
            tostring(netplay_input_state_pack(INPUT_SYS_CURRENT_COMMAND_STATE["R"]))))
    end
    -- 诊断: 走/冲刺时动画帧号 [8] 卡在 0
    if os.getenv("NETPLAY_ANIMDBG") == "1" then
        NETPLAY.anim_stuck = NETPLAY.anim_stuck or {}
        for _,side in ipairs({"L","R"}) do
            local c = netplay_side_char(side)
            if c ~= nil then
                local state = tostring(c["state"])
                local anim0 = c["character_animation"]
                -- 只统计真正用帧动画的状态(有 anim[1]), 点线性动画/滑步不算
                local is_frame_anim = anim0 ~= nil and anim0[1] ~= nil
                local is_move = (state:find("walk") ~= nil) or (state:find("dash") ~= nil)
                if is_move and is_frame_anim and c[8] == 0 then
                    NETPLAY.anim_stuck[side] = (NETPLAY.anim_stuck[side] or 0) + 1
                    -- 走路动画本身很慢(帧时长数 tick), 阈值提高到 20 帧才算异常
                    if NETPLAY.anim_stuck[side] == 20 then
                        local anim = c["character_animation"]
                        print(string.format(
                            "[animdbg] side=%s state=%s f=%d stuck=%d [8]=%s FCT8=%s len=%s anim=%s resim=%s LCT1=%s",
                            side, state, frame, NETPLAY.anim_stuck[side], tostring(c[8]),
                            tostring(c["FCT"] and c["FCT"][8]),
                            tostring(anim and anim["anim_length"]),
                            tostring(anim), tostring(NETPLAY.resimulating),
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
                    NETPLAY.anim_stuck[side] = 0
                end
            end
        end
    end
    NETPLAY.snapshot[frame] = netplay_snapshot_world(frame)
    if frame % 60 == 0 then
        NETPLAY.snap_hash[frame] = netplay_hash_snapshot(NETPLAY.snapshot[frame])
    end
    -- 本端确认帧(纯本地回滚时等于当前帧; 联网时由传输层推进)
    if NETPLAY.net ~= nil then
        local confirmed = NETPLAY.net:confirmed_frame()
        if confirmed > frame then
            confirmed = frame
        end
        NETPLAY.confirmed_frame = confirmed
        netplay_events_confirm(confirmed)
        netplay_events_drop_until(confirmed)
        -- 只校验"已经稳定"的帧: 回滚窗口内(比如 10 帧)的 hash 还可能被重算
        -- 只校验"早就出了回滚窗口"的帧, 用不受 GC 影响的 snap_hash
        local stable = confirmed - (NETPLAY.max_snapshot or 120) - 60
        if stable >= 60 and stable % 60 == 0
        and NETPLAY.snap_hash[stable] ~= nil
        and NETPLAY.last_hash_sent ~= stable then
            NETPLAY.last_hash_sent = stable
            NETPLAY.net:send_hash(stable, math.floor(NETPLAY.snap_hash[stable]) % 4294967296)
        end
        -- hash 校验: 等这一帧出了快照窗口再比, 避免拿还会被重算的 hash 误判
        do
            local confirmed_now = NETPLAY.net.confirmed or 0
            for f, remote in pairs(NETPLAY.net.pending_hash) do
                if f <= confirmed_now - (NETPLAY.max_snapshot or 120) - 60 then
                    local local_hash = NETPLAY.snap_hash[f]
                    if local_hash ~= nil then
                        local_hash = math.floor(local_hash) % 4294967296
                        if local_hash ~= remote then
                            -- 这一帧之后还可能被回滚重算, 先记下来, 过一段时间再复核
                            NETPLAY.desync_pending = NETPLAY.desync_pending or {}
                            NETPLAY.desync_pending[f] = remote
                        end
                    end
                    NETPLAY.net.pending_hash[f] = nil
                end
            end
        end
        -- 复核: 等 600 帧之后再看最终 snap_hash, 仍然不同才算真的 desync
        if NETPLAY.desync_pending ~= nil then
            for f, remote in pairs(NETPLAY.desync_pending) do
                if frame >= f + 600 then
                    local final_hash = NETPLAY.snap_hash[f]
                    if final_hash ~= nil
                    and math.floor(final_hash) % 4294967296 ~= remote then
                        NETPLAY.desync_count = (NETPLAY.desync_count or 0) + 1
                        if NETPLAY.desync_count <= 8
                        and os.getenv("NETPLAY_UDP_HASHCHECK") == "1" then
                            print(string.format("[net] DESYNC f=%d local=%08X remote=%08X",
                                f, math.floor(final_hash) % 4294967296, remote))
                        end
                    end
                    NETPLAY.desync_pending[f] = nil
                end
            end
        end
        if NETPLAY.root_at ~= nil and NETPLAY.root_at_printed ~= true
        and frame >= (tonumber(os.getenv("NETPLAY_UDP_ROOTFRAME") or "0") + (NETPLAY.max_snapshot or 120) + 1) then
            NETPLAY.root_at_printed = true
            for name, h in pairs(NETPLAY.root_at) do
                print(string.format("[root] %s %08X", name, h % 4294967296))
            end
            local dbg = NETPLAY.dbg_at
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
        local stable_frame = frame - (NETPLAY.max_snapshot or 120) - 120
        if os.getenv("NETPLAY_UDP_LOG") == "1"
        and stable_frame >= 0 and stable_frame % 60 == 0
        and NETPLAY.last_stable_log ~= stable_frame then
            NETPLAY.last_stable_log = stable_frame
            print(string.format("[net] conf=%d rb=%d fail=%d desync=%d maxdist=%d",
                confirmed, NETPLAY.rollback_count,
                NETPLAY.rollback_fail or 0, NETPLAY.desync_count or 0,
                NETPLAY.max_rb_dist or 0))
        end
    elseif not NETPLAY.online then
        NETPLAY.confirmed_frame = frame
        netplay_events_confirm(frame)
        netplay_events_drop_until(frame)
    end
    netplay_snapshot_gc()
end
-- 对方输入领先太多时, 一帧内多跑几步追上去(最多 8 步)
function netplay_advance()
    netplay_advance_step()
    if NETPLAY.net == nil or NETPLAY.net.state ~= "ready" then
        return
    end
    if os.getenv("NETPLAY_NO_CATCHUP") == "1" then
        return
    end
    local caught = 0
    while caught < 8 and (NETPLAY.net.remote_max or 0) - NETPLAY.frame > 2 do
        netplay_advance_step()
        caught = caught + 1
    end
end
function netplay_snapshot_gc()
    local oldest = NETPLAY.frame - NETPLAY.max_snapshot
    if oldest <= 0 then
        return
    end
    for f in pairs(NETPLAY.snapshot) do
        if f < oldest and f < (NETPLAY.confirmed_frame or 0) - 2 then
            if f % 60 == 0 then
                if os.getenv("NETPLAY_ROOTDUMP") == "1" and NETPLAY.snapshot[f] ~= nil then
                    local world = NETPLAY.snapshot[f]
                    local out = {}
                    for i,name in ipairs(NETPLAY.root_obj_names) do
                        out[#out + 1] = string.format("%s=%08X", name,
                            netplay_hash_obj(world.objs[i] or {}) % 4294967296)
                    end
                    for i,item in ipairs(world.proj.L or {}) do
                        out[#out + 1] = string.format("proj.L.%d=%08X", i,
                            netplay_hash_projectile(item) % 4294967296)
                    end
                    for i,item in ipairs(world.proj.R or {}) do
                        out[#out + 1] = string.format("proj.R.%d=%08X", i,
                            netplay_hash_projectile(item) % 4294967296)
                    end
                    for name,value in pairs(world.scalars) do
                        if type(value) == "number" then
                            out[#out + 1] = string.format("%s=%.0f", name, value)
                        end
                    end
                    out[#out + 1] = "rng.sim=" .. tostring(world.rng.sim)
                    table.sort(out)
                    love.filesystem.write("roots_" .. f .. "_" ..
                        (os.getenv("NETPLAY_UDP_SIDE") or "?") .. ".txt",
                        table.concat(out,"\n"))
                end
                if os.getenv("NETPLAY_SNAP_AUTODUMP") == "1" and NETPLAY.snapshot[f] ~= nil then
                    local lines = netplay_snapshot_lines(NETPLAY.snapshot[f])
                    love.filesystem.write("snapf_" .. f .. "_" ..
                        (os.getenv("NETPLAY_UDP_SIDE") or "?") .. ".txt",
                        table.concat(lines,"\n"))
                end
                -- 这一帧已经不会被回滚重算了, 现在算的 hash 就是最终值
                NETPLAY.snap_hash[f] = netplay_snapshot_text_hash(NETPLAY.snapshot[f])
            end
            NETPLAY.snapshot[f] = nil
            NETPLAY.hash[f] = nil
            if f < NETPLAY.frame - 2000 then
                NETPLAY.snap_hash[f] = nil
            end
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
    NETPLAY.resimulating = true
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
    NETPLAY.resimulating = false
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
    if NETPLAY_LOCAL_TEST_MODE then
        -- 本地训练: 强制离线
    elseif os.getenv("NETPLAY_UDP_PEER") ~= nil then
        netplay_enable(true)
        netplay_net_start_from_env()
    elseif GAME_MODE == 2 and NETPLAY_ONLINE_ENABLED then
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
-- 联机: 从环境变量读配置并开会话
--   NETPLAY_UDP_PEER=ip:port   NETPLAY_UDP_BIND=ip:port   NETPLAY_UDP_SIDE=L|R   NETPLAY_UDP_DELAY=2
function netplay_net_start_from_env()
    local peer = os.getenv("NETPLAY_UDP_PEER")
    if peer == nil then
        return false
    end
    local peer_ip, peer_port = peer:match("^([^:]+):(%d+)$")
    local bind = os.getenv("NETPLAY_UDP_BIND") or "0.0.0.0:28961"
    local bind_ip, bind_port = bind:match("^([^:]+):(%d+)$")
    local side = os.getenv("NETPLAY_UDP_SIDE") or "L"
    local delay = tonumber(os.getenv("NETPLAY_UDP_DELAY") or "2")
    if peer_ip == nil or bind_ip == nil then
        print("[netplay] bad NETPLAY_UDP_PEER/BIND")
        return false
    end
    local transport = require("scenes.game_scene.netplay.transport")
    local net_session = require("scenes.game_scene.netplay.net_session")
    local sock, err = transport.new()
    if sock == nil then
        print("[netplay] transport unavailable: " .. tostring(err))
        return false
    end
    local ok, oerr = sock:open(bind_ip, tonumber(bind_port))
    if not ok then
        print("[netplay] bind failed: " .. tostring(oerr))
        return false
    end
    local session_id = tonumber(os.getenv("NETPLAY_UDP_SESSION") or "0") or 0
    if session_id == 0 then
        session_id = 0x40000000 + (os.time() % 0x3FFFFFFF)
    end
    local net = net_session.new(sock, {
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
        local h = NETPLAY.hash[frame]
        if h == nil then
            return
        end
        if frame > NETPLAY.frame - (NETPLAY.max_snapshot or 120) - 1 then
            return
        end
        local local_hash = math.floor(h) % 4294967296
        if local_hash ~= remote_hash then
            NETPLAY.desync_count = (NETPLAY.desync_count or 0) + 1
            if NETPLAY.desync_count <= 8 then
                print(string.format("[net] DESYNC frame=%d local=%08X remote=%08X",
                    frame, local_hash, remote_hash))
            end
        end
    end
    net:set_latency(tonumber(os.getenv("NETPLAY_UDP_LATENCY_MS") or "0"))
    if os.getenv("NETPLAY_UDP_BOT") == "1" then
        NETPLAY.bot = true
    end
    NETPLAY.net = net
    NETPLAY.online = true
    NETPLAY.local_side = side
    -- 关键: 游戏自己的控制器分配用的是 NETWORK_MATCH_SIDE(默认写死 "L"),
    -- 非 L 侧会把键盘分配给对面, 本地这边拿到的是 {"network"} 控制器,
    -- 采样出来就是 0/残值, 表现为 hold 指令一帧按下一帧松开
    NETWORK_MATCH_SIDE = side
    NETWORK_OTHER_SIDE = (side == "L") and "R" or "L"
    if INPUT_SYS_CURRENT_CONTROLLER[side] == nil then
        INPUT_SYS_CURRENT_CONTROLLER[side] = {"keyboard"}
    end
    net:start_handshake()
    print(string.format("[netplay] udp bind=%s:%s peer=%s:%s side=%s session=%08X",
        bind_ip, bind_port, peer_ip, peer_port, side, session_id))
    return true
end
-- 调试: 把某个帧的完整仿真状态写成文本, 两边 diff 用
local function netplay_dump_value(lines,prefix,v,depth)
    local t = type(v)
    if t == "number" or t == "string" or t == "boolean" then
        lines[#lines + 1] = prefix .. "=" .. tostring(v)
    elseif t == "table" and depth <= 4 and netplay_table_is_pure(v) then
        for k,x in pairs(v) do
            netplay_dump_value(lines,prefix .. "." .. tostring(k),x,depth + 1)
        end
    end
end
function netplay_state_dump(frame,side)
    local lines = {}
    for i = 1,#NETPLAY.root_obj_names do
        local name = NETPLAY.root_obj_names[i]
        local obj = _G[name]
        if obj ~= nil then
            netplay_dump_value(lines,name,obj,0)
        end
    end
    for i = 1,#NETPLAY.root_scalar_names do
        local nm = NETPLAY.root_scalar_names[i]
        lines[#lines + 1] = nm .. "=" .. tostring(_G[nm])
    end
    for _,sd in ipairs({"L","R"}) do
        local char = netplay_side_char(sd)
        for _,tn in ipairs(NETPLAY_PROJECTILE_TABLES) do
            for pi = 1,#char[tn] do
                netplay_dump_value(lines,sd .. "." .. tn .. "." .. pi,char[tn][pi],0)
            end
        end
    end
    for f = frame - 6,frame + 6 do
        lines[#lines + 1] = string.format("input.L.%d=%s",f,tostring(NETPLAY.input["L"][f]))
        lines[#lines + 1] = string.format("input.R.%d=%s",f,tostring(NETPLAY.input["R"][f]))
        if NETPLAY.net ~= nil then
            lines[#lines + 1] = string.format("used.%d=%s",f,tostring(NETPLAY.net.used[f]))
            lines[#lines + 1] = string.format("remote.%d=%s",f,tostring(NETPLAY.net.remote_inputs[f]))
        end
    end
    lines[#lines + 1] = "hold.L=" .. tostring(NETPLAY.input_hold["L"])
    lines[#lines + 1] = "hold.R=" .. tostring(NETPLAY.input_hold["R"])
    lines[#lines + 1] = "rng=" .. tostring(NETPLAY.sim_rng.s)
    table.sort(lines)
    love.filesystem.write("state_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] state dump frame=%d side=%s lines=%d",frame,side,#lines))
end
-- 调试: 把某一帧的快照内容写成文本(不受回滚时机影响, 双方可比)
-- 快照 -> 排序后的文本行(和 dump 同一套规则)
function netplay_snapshot_lines(world)
    local lines = {}
    for i,name in ipairs(NETPLAY.root_obj_names) do
        netplay_dump_value(lines,name,world.objs[i] or {},0)
    end
    for name,value in pairs(world.scalars) do
        lines[#lines + 1] = name .. "=" .. tostring(value)
    end
    for i,item in ipairs(world.proj.L or {}) do
        netplay_dump_value(lines,"proj.L." .. i,item,0)
    end
    for i,item in ipairs(world.proj.R or {}) do
        netplay_dump_value(lines,"proj.R." .. i,item,0)
    end
    lines[#lines + 1] = "rng.sim=" .. tostring(world.rng.sim)
    lines[#lines + 1] = "rng.fx=" .. tostring(world.rng.fx)
    lines[#lines + 1] = "side_rng.L=" .. tostring(world.side_rng.L and world.side_rng.L.s)
    lines[#lines + 1] = "side_rng.R=" .. tostring(world.side_rng.R and world.side_rng.R.s)
    table.sort(lines)
    return lines
end
function netplay_snapshot_text_hash(world)
    local lines = netplay_snapshot_lines(world)
    local h = 2166136261
    for i = 1,#lines do
        h = netplay_hash_string(h,lines[i])
        h = netplay_hash_mix(h,i)
    end
    return h
end
function netplay_dump_snapshot(frame,side)
    local world = NETPLAY.snapshot[frame]
    if world == nil then
        return false
    end
    local lines = {}
    for i,name in ipairs(NETPLAY.root_obj_names) do
        netplay_dump_value(lines,name,world.objs[i] or {},0)
    end
    for name,value in pairs(world.scalars) do
        lines[#lines + 1] = name .. "=" .. tostring(value)
    end
    for i,item in ipairs(world.proj.L or {}) do
        netplay_dump_value(lines,"proj.L." .. i,item,0)
    end
    for i,item in ipairs(world.proj.R or {}) do
        netplay_dump_value(lines,"proj.R." .. i,item,0)
    end
    lines[#lines + 1] = "rng.sim=" .. tostring(world.rng.sim)
    lines[#lines + 1] = "rng.fx=" .. tostring(world.rng.fx)
    lines[#lines + 1] = "side_rng.L=" .. tostring(world.side_rng.L and world.side_rng.L.s)
    lines[#lines + 1] = "side_rng.R=" .. tostring(world.side_rng.R and world.side_rng.R.s)
    table.sort(lines)
    love.filesystem.write("snap_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] snapshot dump frame=%d side=%s lines=%d",frame,side,#lines))
    return true
end