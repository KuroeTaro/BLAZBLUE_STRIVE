-- 回滚会话: 帧推进 / 快照 / 回滚重算 / 哈希
UNI_LIB = UNI_LIB or {}
UNI_LIB.match = UNI_LIB.match or {}
local dev_diag = nil
local session_bit = require("bit")
local R = require("__UNILIB.match.replay.main")
local STATE = require("__UNILIB.match.state.main")
local SIM = require("__UNILIB.match.simulation.main")
local protocol = require("__UNILIB.match.network.protocol")
-- 开发者模块只在 UNILIB._global.DEV_MODE 加载; 发行模式完全不碰 dev 代码
if UNILIB._global.DEV_MODE then
    require("__UNILIB.dev.options")
    dev_diag = require("__UNILIB.dev.diagnostics")
    if NETWORK_SELF_TEST_MODE then
        require("__UNILIB.dev.test.selftest")
    end
    if NETWORK_VFX_TEST_MODE then
        require("__UNILIB.dev.test.vfxtest")
    end
    if NETWORK_OVERDRIVE_TEST_MODE then
        require("__UNILIB.dev.test.overdrivetest")
    end
end
local function DEV_enabled()
    return dev_diag ~= nil and UNI_LIB.dev.options.enabled()
end
-- 联机运行参数: 启动时从环境变量读一次, 功能函数只读这张表
-- ===== 重连后的帧对齐/全量重同步 =====
-- 协议:
--   RESYNC_REQ(frame,hash): 我在 frame, 你这一帧的 hash 是多少
--   收到后若 hash 一致: 帧号大的一方把 used_bits 补发过去(RESYNC_INPUT)
--   落后一方拿到输入后从自己当前帧逐帧重算追平(network_step 复用已知输入)
--   hash 不一致(或快照已滚出窗口): 无法增量对齐, 直接判超时
local RESYNC_INPUT_BATCH = 48
local RESYNC_FULL_BATCH = 48
-- 约定:
--   UNILIB._global.NETWORK.snapshot[f] 是"第 f 帧跑完"之后的纯状态
--   回滚到 f = 恢复 snapshot[f], 然后从 f+1 重算到当前帧
-- 找出所有需要进快照的全局(只在场景初始化时做一次)
-- 快照对象登记表: 按类别 + 固定顺序生成, 顺序在两端一致
-- 以后要缩小边界(比如把 HUD/播报/UI 移出仿真)只需要删对应的 add_prefix
local network_build_roots
local network_is_presentation_name
local network_assert_roots_complete
local network_side_char
local network_snapshot_projectiles
local network_restore_projectiles
local network_snapshot_vfx
local network_restore_vfx
local network_snapshot_side_rng
local network_restore_side_rng
local network_snapshot_world
local network_restore_world
local network_hash_snapshot
local network_hash_world
local network_stamp_vfx
local network_remove_vfx_after
local network_count_vfx
local network_wrap_fx_functions
local network_init
local network_enable
local network_step
local network_link_reset
local network_send_pkt
local network_hash_u32
local network_resync_send_req
local network_resync_on_req
local network_resync_on_input
local network_resync_on_ack
local network_resync_send_reset_req
local network_resync_on_reset_req
local network_resync_on_reset
local network_resync_pump_serve
local network_poll_only
local network_link_is_resyncing
local network_hud_log_is_animating
local network_step_with_catchup
local network_snapshot_gc
local network_restore_frame
local network_resim_frames
local network_rollback_to
local network_hash_roots
local network_scene_preset
local network_audit_world
local network_net_start_from_env
local create_update_block_network
local create_update_block_network_poll
local network_snapshot_is_graph
local network_snapshot_world_graph
local network_wrap_anim_freeze
local network_verify_rollback
local network_verify_summary
local network_sync_vfx_spawn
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
    UNILIB._global.NETWORK.root_object_names = names
    -- dev/options 只在 UNILIB._global.DEV_MODE 加载; 发行模式下这里是 nil
    if UNI_LIB.dev.options ~= nil and UNI_LIB.dev.options.assert_roots then
        network_assert_roots_complete()
    end
end
function network_is_presentation_name(name)
    for i = 1,#UNILIB._global.MATCH.NETWORK_PRESENTATION_PREFIX do
        local p = UNILIB._global.MATCH.NETWORK_PRESENTATION_PREFIX[i]
        if name:sub(1,#p) == p then
            return true
        end
    end
    return false
end
function network_assert_roots_complete()
    local registered = {}
    for k = 1,#UNILIB._global.NETWORK.root_object_names do
        registered[UNILIB._global.NETWORK.root_object_names[k]] = true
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
        #UNILIB._global.NETWORK.root_object_names, scanned_count, missing, extra))
    return missing + extra
end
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
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name]
            local list_snap = {}
            for i = 1,#list do
                local obj = list[i]
                list_snap[i] = {ref = obj,snap = STATE.snapshot_obj(obj)}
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
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name]
            local list_snap = snap[side][table_name]
            for i = #list,1,-1 do
                list[i] = nil
            end
            for i = 1,#list_snap do
                local item = list_snap[i]
                STATE.restore_obj(item.ref,item.snap)
                list[i] = item.ref
            end
        end
    end
end
function network_snapshot_vfx()
    local res = {}
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        local side_snap = {}
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
            local list = char[table_name]
            local list_snap = {}
            for i = 1,#list do
                local obj = list[i]
                list_snap[i] = {ref = obj,snap = STATE.snapshot_obj(obj)}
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
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
            local list = char[table_name]
            local list_snap = snap[side][table_name]
            for i = #list,1,-1 do
                list[i] = nil
            end
            for i = 1,#list_snap do
                local item = list_snap[i]
                STATE.restore_obj(item.ref,item.snap)
                list[i] = item.ref
            end
        end
    end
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
function network_snapshot_world(frame)
    if network_snapshot_is_graph() then
        return network_snapshot_world_graph(frame,false)
    end
    local world = {
        frame = frame,
        objs = {},
        scalars = {},
        proj = network_snapshot_projectiles(),
        vfx = network_snapshot_vfx(),
        rng = SIM.rng.snapshot(),
        side_rng = {}
    }
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local name = UNILIB._global.NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            world.objs[i] = STATE.snapshot_obj(obj)
        end
    end
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        world.scalars[name] = _G[name]
    end
    world.side_rng.L = network_snapshot_side_rng("L")
    world.side_rng.R = network_snapshot_side_rng("R")
    return world
end
function network_restore_world(world)
    if world.mode == "graph" then
        -- 根对象本身也按身份还原(根被整表替换过也能回来)
        local names = UNILIB._global.NETWORK.root_object_names
        for i = 1,#names do
            local ref = world.root_refs[i]
            if ref ~= nil then
                _G[names[i]] = ref
            end
        end
        for name,value in pairs(world.scalars) do
            _G[name] = value
        end
        STATE.graph_restore(world.graph)
        SIM.rng.restore(world.rng)
        network_restore_side_rng("L",world.side_rng.L)
        network_restore_side_rng("R",world.side_rng.R)
        UNILIB._global.SIMULATION.frame = world.frame
        return
    end
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local name = UNILIB._global.NETWORK.root_object_names[i]
        local obj = _G[name]
        local snap = world.objs[i]
        if obj ~= nil and snap ~= nil then
            STATE.restore_obj(obj,snap)
        end
    end
    for name,value in pairs(world.scalars) do
        _G[name] = value
    end
    network_restore_vfx(world.vfx)
    network_restore_projectiles(world.proj)
    SIM.rng.restore(world.rng)
    network_restore_side_rng("L",world.side_rng.L)
    network_restore_side_rng("R",world.side_rng.R)
    UNILIB._global.SIMULATION.frame = world.frame
end
-- 图快照(默认): 根对象 + 所有可达的可变表, 按表身份各存一份浅拷贝(规则见 state/main.lua)
-- 投物/VFX 容器只是普通的可达表, 不再需要单独的 proj/vfx 快照
function network_snapshot_is_graph()
    return UNILIB._global.MATCH.NETWORK_OPTIONS.snapshot_mode ~= "legacy"
end
function network_snapshot_world_graph(frame,hash_only)
    local names = UNILIB._global.NETWORK.root_object_names
    local world = {
        frame = frame,
        mode = "graph",
        objs = {},
        objs_hash = {},
        root_refs = {},
        scalars = {},
        proj = {L = {},R = {}}, -- 只为兼容旧 hash/诊断读到的字段形状
        rng = SIM.rng.snapshot(),
        side_rng = {}
    }
    local roots = {}
    for i = 1,#names do
        local obj = _G[names[i]]
        if type(obj) == "table" then
            world.root_refs[i] = obj
            -- 判定 hash 在抓取当时就算好(只反映那一刻的内容), 规则和旧快照一致
            world.objs_hash[i] = STATE.hash_obj(obj)
            roots[#roots + 1] = obj
        end
    end
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        local value = _G[name]
        world.scalars[name] = value
        if type(value) == "table" then
            roots[#roots + 1] = value
        end
    end
    world.side_rng.L = network_snapshot_side_rng("L")
    world.side_rng.R = network_snapshot_side_rng("R")
    if hash_only then
        return world
    end
    world.graph = STATE.graph_capture(roots)
    -- 诊断/旧代码读 world.objs[i] 时才展开成深拷贝视图(只读; 恢复不走这里)
    setmetatable(world.objs,{__index = function(t,i)
        local ref = world.root_refs[i]
        if ref == nil then
            return nil
        end
        local view = STATE.graph_materialize(world.graph,ref)
        rawset(t,i,view)
        return view
    end})
    return world
end
-- 只对快照内容做 hash(不读活对象), 相同内容必然相同 hash
function network_hash_snapshot(world)
    local h = 2166136261
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local obj_hash = nil
        if world.objs_hash ~= nil then
            obj_hash = world.objs_hash[i]
        else
            local snap = world.objs[i]
            if snap ~= nil then
                obj_hash = STATE.hash_obj(snap)
            end
        end
        if obj_hash ~= nil then
            h = session_bit.tobit(h + obj_hash + i)
        end
    end
    -- 必须按固定顺序混合: pairs 顺序在不同进程可能不同, 两个及以上标量时
    -- 会产生"内容相同、hash 不同"的假分叉
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        local value = world.scalars[name]
        if type(value) == "number" then
            h = STATE.hash_number(h,value)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local list = world.proj[side]
        if list ~= nil then
            for j = 1,#list do
                h = session_bit.tobit(h + STATE.hash_projectile(list[j]) + j*131)
            end
        end
    end
    if world.rng ~= nil and world.rng.sim ~= nil then
        h = STATE.hash_mix(h,world.rng.sim)
    end
    if world.rng ~= nil and world.rng.fx ~= nil then
        h = STATE.hash_mix(h,world.rng.fx)
    end
    if world.side_rng ~= nil then
        for _,side in ipairs({"L","R"}) do
            local rng = world.side_rng[side]
            if rng ~= nil then
                local keys = {}
                for k in pairs(rng) do keys[#keys + 1] = k end
                table.sort(keys)
                for _,k in ipairs(keys) do
                    h = STATE.hash_string(h,tostring(k))
                    h = STATE.hash_number(h,rng[k])
                end
            end
        end
    end
    return h
end
function network_hash_world()
    if network_snapshot_is_graph() then
        return network_hash_snapshot(network_snapshot_world_graph(UNILIB._global.SIMULATION.frame,true))
    end
    return network_hash_snapshot(network_snapshot_world(UNILIB._global.SIMULATION.frame))
end
-- VFX: 记录生成帧, 回滚时删掉预测出来的对象
function network_stamp_vfx(frame)
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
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
-- VFX "首次绘制时锁定位置": 很多 VFX 的 draw_sync 在第一次 draw 时读角色位置, 然后把自己换成空函数.
-- 这让 VFX 的世界坐标取决于"哪一帧被画到", 而不是"哪一帧生成":
--   回滚重算 / 追帧(一次 draw 前推进多帧) 时, 生成帧根本没被画, 等到画的时候角色已经走远,
--   VFX 就锁在了错误的位置(看起来像残留在别处), 快照里也存着"未同步"的半成品状态.
-- 统一处理: 每个仿真帧结束时在仿真里调用一次 draw_sync(只做位置计算, 不画),
-- 锁定发生在生成帧本身; 每帧跟随型 draw_sync 照常在 draw 时再刷新. VFX 不进判定 hash, 不影响同步.
function network_sync_vfx_spawn()
    if UNILIB._global.MATCH.NETWORK_OPTIONS.vfx_sim_sync == false then
        return
    end
    local prev = UNILIB._global.SIMULATION.rng_mode
    UNILIB._global.SIMULATION.rng_mode = "fx"
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
            local list = char[table_name]
            for i = 1,#list do
                local fn = list[i]["draw_sync"]
                if type(fn) == "function" then
                    fn()
                end
            end
        end
    end
    UNILIB._global.SIMULATION.rng_mode = prev
end
function network_remove_vfx_after(frame)
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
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
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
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
                local prev = UNILIB._global.SIMULATION.rng_mode
                UNILIB._global.SIMULATION.rng_mode = "fx"
                local a,b,c,d = fn(...)
                UNILIB._global.SIMULATION.rng_mode = prev
                return a,b,c,d
            end
        end
    end
    for _,name in ipairs({"update_game_scene_char_LP_VFX","update_game_scene_char_RP_VFX"}) do
        local fn = _G[name]
        if type(fn) == "function" then
            _G[name] = function()
                local prev = UNILIB._global.SIMULATION.rng_mode
                UNILIB._global.SIMULATION.rng_mode = "fx"
                fn()
                UNILIB._global.SIMULATION.rng_mode = prev
            end
        end
    end
end
-- 动画表创建后只被 character_animator / stage_animator 读, 播放进度存在对象的 prop_f 上:
-- init 时冻结, 图快照按引用保存(不拷贝 op 树); "槽位里装的是哪一个"由槽位表本身还原
function network_wrap_anim_freeze()
    if NETWORK_ANIM_FREEZE_WRAPPED then
        return
    end
    NETWORK_ANIM_FREEZE_WRAPPED = true
    local names = {
        "init_character_anim_with","init_character_anim_without",
        "init_stage_anim_with","init_stage_anim_without"
    }
    for _,name in ipairs(names) do
        local fn = _G[name]
        if type(fn) == "function" then
            _G[name] = function(obj,anim)
                STATE.freeze(anim)
                return fn(obj,anim)
            end
        end
    end
end
function network_init()
    UNILIB._global.init_network()
    SIM.input.clear()
    SIM.events.reset()
    UNILIB._global.SIMULATION.sim_rng = SIM.rng.new(0x13572468)
    UNILIB._global.SIMULATION.fx_rng = SIM.rng.new(0x24681357)
    network_build_roots()
    if UNI_LIB.dev.options ~= nil and UNI_LIB.dev.options.assert_shared then
        print("[network] shared data aliases: " .. tostring(STATE.assert_no_shared_data()))
    end
    network_wrap_fx_functions()
    network_wrap_anim_freeze()
    -- 框架自身的表永远不进图快照(万一被某个对象引用到, 也不会被"回滚")
    STATE.mark_opaque(_G)
    STATE.mark_opaque(UNILIB)
    STATE.mark_opaque(UNILIB._global)
    STATE.mark_opaque(UNILIB._global.MATCH)
    STATE.mark_opaque(UNILIB._global.SIMULATION)
    STATE.mark_opaque(UNILIB._global.NETWORK)
    STATE.mark_opaque(UNI_LIB)
    STATE.mark_opaque(package.loaded)
    UNILIB._global.NETWORK.ready = true
end
function network_enable(online)
    -- UNILIB._global.NETWORK 已在 network_scene_preset 的 network_init 里建好
    UNILIB._global.NETWORK.enabled = true
    UNILIB._global.NETWORK.online = online and true or false
    UNILIB._global.SIMULATION.frame = 0
    UNILIB._global.NETWORK.confirmed_frame = 0
    UNILIB._global.SIMULATION.events_confirmed = 0
    UNILIB._global.NETWORK.snapshot = {}
    UNILIB._global.NETWORK.hash = {}
    UNILIB._global.NETWORK.snap_hash = {}
    SIM.input.clear()
    SIM.events.reset()
    UNILIB._global.SIMULATION.sim_rng = SIM.rng.new(0x13572468)
    UNILIB._global.SIMULATION.fx_rng = SIM.rng.new(0x24681357)
end
-- 推进一帧(唯一入口)
function network_step()
    -- 全量重同步重算期间: 输入完全来自对方的日志, 不能再被网络层覆盖/触发回滚
    local resync_replaying = UNILIB._global.MATCH.NETWORK_LINK ~= nil
        and UNILIB._global.MATCH.NETWORK_LINK.state == "replaying_full"
    if UNILIB._global.NETWORK.net ~= nil and not resync_replaying then
        local now = love.timer.getTime()
        UNILIB._global.NETWORK.net:set_frame(UNILIB._global.SIMULATION.frame)
        UNILIB._global.NETWORK.net:update(now)
        UNILIB._global.NETWORK.net:apply_to(UNILIB._global.SIMULATION.input, UNILIB._global.NETWORK.net.remote_side)
        if not UNILIB._global.NETWORK.net:started(now) then
            return
        end
        local rb = UNILIB._global.NETWORK.net:take_rollback()
        -- 输入 f 错了, 要恢复"f 之前"的状态再重算 f, 所以目标帧是 f-1
        local rb_target = (rb ~= nil) and (rb - 1) or nil
        if rb_target ~= nil and rb_target < 0 then
            rb_target = 0
        end
        if rb_target ~= nil and rb_target <= UNILIB._global.SIMULATION.frame then
            local dist = UNILIB._global.SIMULATION.frame - rb_target
            if dist > (UNILIB._global.NETWORK.max_rb_dist or 0) then
                UNILIB._global.NETWORK.max_rb_dist = dist
            end
            if rb_target < UNILIB._global.SIMULATION.frame - (UNILIB._global.NETWORK.max_snapshot or 10) - 1 then
                UNILIB._global.NETWORK.rollback_too_far = (UNILIB._global.NETWORK.rollback_too_far or 0) + 1
                if UNILIB._global.NETWORK.rollback_too_far <= 5 then
                    print(string.format("[net] rollback beyond window target=%d cur=%d",
                        rb_target, UNILIB._global.SIMULATION.frame))
                end
            end
            if not network_rollback_to(rb_target) then
                UNILIB._global.NETWORK.rollback_fail = (UNILIB._global.NETWORK.rollback_fail or 0) + 1
                if UNILIB._global.NETWORK.rollback_fail <= 5 then
                    print(string.format("[net] rollback fail target=%d cur=%d", rb, UNILIB._global.SIMULATION.frame))
                end
            end
        end
    end
    if UNILIB._global.SIMULATION.frame == 0 and UNILIB._global.NETWORK.snapshot[0] == nil then
        -- 开局重置判定随机流: 握手/过场期间任何消耗都不影响第 1 帧
        if UNILIB._global.NETWORK.net ~= nil then
            UNILIB._global.SIMULATION.sim_rng = SIM.rng.new(0x13572468)
        end
        UNILIB._global.NETWORK.snapshot[0] = network_snapshot_world(0)
        -- 全量重同步需要回到第 0 帧, 这里单独留一份不被 GC 的初始快照
        UNILIB._global.NETWORK.initial_snapshot = UNILIB._global.NETWORK.snapshot[0]
    end
    local frame = UNILIB._global.SIMULATION.frame + 1
    UNILIB._global.SIMULATION.frame = frame
    if not UNILIB._global.NETWORK.input_frozen then
        local side = UNILIB._global.SIMULATION.local_side or "L"
        local stored = UNILIB._global.SIMULATION.input[side] and UNILIB._global.SIMULATION.input[side][frame]
        if stored ~= nil then
            -- 回滚重算: 必须沿用当时记录的输入, 不能重新采样现在的键盘,
            -- 否则历史输入会被改写, 表现为按住方向键时动作/动画反复切换
        else
            local bits = SIM.input.sample_local(side,frame)
            if UNILIB._global.NETWORK.net ~= nil then
                UNILIB._global.NETWORK.net:send_input(frame,bits)
            end
        end
    end
    SIM.rng.fx_rng_reseed(frame,0)
    SIM.input.apply(frame)
    -- 记录本帧实际参与仿真的输入(含预测值): 重连重同步和回放都用这一份
    UNILIB._global.NETWORK.used_bits[frame] = {
        SIM.input.get("L",frame),
        SIM.input.get("R",frame),
    }
    if R.is_active() then
        R.record(frame, UNILIB._global.NETWORK.used_bits[frame][1], UNILIB._global.NETWORK.used_bits[frame][2])
    end
    SIM.events.begin(frame)
    UNILIB._global.SIMULATION.capture_events = true
    update_game_scene_core()
    UNILIB._global.SIMULATION.capture_events = false
    network_stamp_vfx(frame)
    network_sync_vfx_spawn()
    if DEV_enabled() then
        dev_diag.after_step(frame)
    if UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz and UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz_frames > 0
    and frame >= UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz_frames then
        local side = UNILIB._global.MATCH.NETWORK_OPTIONS.side or "?"
        if UNILIB._global.NETWORK.framehash ~= nil then
            love.filesystem.write("framehash_" .. tostring(side) .. ".txt",
                table.concat(UNILIB._global.NETWORK.framehash,"\n"))
        end
        local cov = UNILIB.match.simulation.input.fuzz_coverage and UNILIB.match.simulation.input.fuzz_coverage[side] or {}
        local cov_n = 0
        for _ in pairs(cov) do cov_n = cov_n + 1 end
        print("[fuzz] coverage=" .. tostring(cov_n))
        local st = UNILIB._global.NETWORK.net and UNILIB._global.NETWORK.net.stats or {}
        print(string.format("[fuzz] side=%s frames=%d sent=%d recv=%d bad=%d rollbacks=%d dropped=%d dup=%d",
            tostring(side), frame, st.sent or 0, st.recv or 0, st.bad or 0,
            st.rollbacks or 0, UNILIB._global.NETWORK.net and UNILIB._global.NETWORK.net.fuzz_dropped or 0,
            UNILIB._global.NETWORK.net and UNILIB._global.NETWORK.net.fuzz_duplicated or 0))
        love.event.quit(0)
    end
    end
    UNILIB._global.NETWORK.last_event_count = SIM.events.count(frame)
    UNILIB._global.NETWORK.hash[frame] = network_hash_world()
    if frame == 1 then
        local function ctrl_name(side)
            local c = INPUT_SYS_CURRENT_CONTROLLER[side]
            return c and tostring(c[1]) or "nil"
        end
        print(string.format("[network] input match=%s local=%s controllerL=%s controllerR=%s",
            tostring(UNILIB._global.SIMULATION.local_side), tostring(UNILIB._global.SIMULATION.local_side),
            ctrl_name("L"), ctrl_name("R")))
    end
    if DEV_enabled() then
        dev_diag.before_snapshot(frame)
    end
    UNILIB._global.NETWORK.snapshot[frame] = network_snapshot_world(frame)
    if frame % 60 == 0 then
        UNILIB._global.NETWORK.snap_hash[frame] = network_hash_snapshot(UNILIB._global.NETWORK.snapshot[frame])
        if DEV_enabled() then
            UNILIB._global.NETWORK.root_hash[frame] = dev_diag.hash_roots_live()
        end
    end
    if UNILIB._global.DEV_MODE then
        if frame == 1 and network_snapshot_is_graph() then
            local tables,fields = STATE.graph_count(UNILIB._global.NETWORK.snapshot[frame].graph)
            print(string.format("[network] graph snapshot: tables=%d fields=%d", tables, fields))
            local rows = STATE.graph_profile(UNILIB._global.NETWORK.root_object_names)
            for i = 1,math.min(#rows,10) do
                print(string.format("    %-64s tables=%d fields=%d", rows[i][1], rows[i][2], rows[i][3]))
            end
        end
        local verify_k = UNILIB._global.MATCH.NETWORK_OPTIONS.verify_rollback or 0
        if verify_k > 0 and frame > verify_k and UNILIB._global.NETWORK.snapshot[frame - verify_k] ~= nil then
            network_verify_rollback(frame,verify_k)
        end
    end
    -- 本端确认帧(纯本地回滚时等于当前帧; 联网时由传输层推进)
    if UNILIB._global.NETWORK.net ~= nil then
        local confirmed = UNILIB._global.NETWORK.net:confirmed_frame()
        if confirmed > frame then
            confirmed = frame
        end
        UNILIB._global.NETWORK.confirmed_frame = confirmed
        SIM.events.confirm(confirmed)
        SIM.events.drop_until(confirmed)
        -- 校验边界要取两端的共同确认帧: 只有双方都确认过的帧才算定稿,
        -- 否则一端已 GC 定稿、另一端还在窗口内被重算, 会拿不同版本比较
        local peer_confirmed = UNILIB._global.NETWORK.net.peer_ack or 0
        local settle = confirmed
        if peer_confirmed > 0 and peer_confirmed < settle then
            settle = peer_confirmed
        end
        -- 只校验"已经稳定"的帧: 距离当前超过 窗口+60 帧, 且向下对齐到 60 的倍数
        local window = UNILIB._global.NETWORK.max_snapshot or 10
        local send_until = settle - window - 120
        local stable = send_until - (send_until % 60)
        if stable >= 60 and stable > (UNILIB._global.NETWORK.last_hash_sent or 0) then
            local h = UNILIB._global.NETWORK.snap_hash[stable]
            if h ~= nil then
                UNILIB._global.NETWORK.last_hash_sent = stable
                UNILIB._global.NETWORK.net:send_hash(stable, math.floor(h) % 4294967296)
            else
                -- 不发就永远不校验, 必须计数暴露出来
                UNILIB._global.NETWORK.hash_skipped = (UNILIB._global.NETWORK.hash_skipped or 0) + 1
                UNILIB._global.NETWORK.last_hash_sent = stable
            end
        end
        -- hash 校验: 帧已经被窗口甩开之后再比(此时 snap_hash 是最终值)
        do
            local confirmed_now = UNILIB._global.NETWORK.net.confirmed or 0
            local compare_until = math.min(confirmed_now, peer_confirmed) - window - 120
            for f, remote in pairs(UNILIB._global.NETWORK.net.pending_hash) do
                if f <= compare_until then
                    local local_hash = UNILIB._global.NETWORK.snap_hash[f]
                    if local_hash ~= nil then
                        local_hash = math.floor(local_hash) % 4294967296
                        if local_hash ~= remote then
                            UNILIB._global.NETWORK.desync_pending = UNILIB._global.NETWORK.desync_pending or {}
                            UNILIB._global.NETWORK.desync_pending[f] = remote
                        end
                    else
                        UNILIB._global.NETWORK.hash_compare_skipped = (UNILIB._global.NETWORK.hash_compare_skipped or 0) + 1
                    end
                    UNILIB._global.NETWORK.net.pending_hash[f] = nil
                end
            end
        end
        -- 复核: 等 600 帧之后再看最终 snap_hash, 仍然不同才算真的 desync
        if UNILIB._global.NETWORK.desync_pending ~= nil then
            for f, remote in pairs(UNILIB._global.NETWORK.desync_pending) do
                if frame >= f + 600 then
                    local final_hash = UNILIB._global.NETWORK.snap_hash[f]
                    if final_hash ~= nil
                    and math.floor(final_hash) % 4294967296 ~= remote then
                        UNILIB._global.NETWORK.desync_count = (UNILIB._global.NETWORK.desync_count or 0) + 1
                        if UNILIB._global.NETWORK.desync_count <= 8
                        and UNILIB._global.MATCH.NETWORK_OPTIONS.hashcheck then
                            print(string.format("[net] DESYNC f=%d local=%08X remote=%08X",
                                f, math.floor(final_hash) % 4294967296, remote))
                        end
                        if DEV_enabled() then
                            dev_diag.on_desync(f)
                        end
                    end
                    UNILIB._global.NETWORK.desync_pending[f] = nil
                end
            end
        end
        -- 只打印已经出了快照窗口的帧, 这种 hash 才是最终值
        local stable_frame = frame - (UNILIB._global.NETWORK.max_snapshot or 120) - 120
        if UNILIB._global.MATCH.NETWORK_OPTIONS.log
        and stable_frame >= 0 and stable_frame % 60 == 0
        and UNILIB._global.NETWORK.last_stable_log ~= stable_frame then
            UNILIB._global.NETWORK.last_stable_log = stable_frame
            print(string.format("[net] conf=%d rb=%d fail=%d desync=%d maxdist=%d hskip=%d cskip=%d",
                confirmed, UNILIB._global.NETWORK.rollback_count,
                UNILIB._global.NETWORK.rollback_fail or 0, UNILIB._global.NETWORK.desync_count or 0,
                UNILIB._global.NETWORK.max_rb_dist or 0,
                UNILIB._global.NETWORK.hash_skipped or 0, UNILIB._global.NETWORK.hash_compare_skipped or 0))
        end
    elseif not UNILIB._global.NETWORK.online then
        UNILIB._global.NETWORK.confirmed_frame = frame
        SIM.events.confirm(frame)
        SIM.events.drop_until(frame)
    end
    network_snapshot_gc()
end
function network_link_reset()
    UNILIB._global.MATCH.NETWORK_LINK.state = "connected"
    UNILIB._global.MATCH.NETWORK_LINK.since = 0
    UNILIB._global.MATCH.NETWORK_LINK.timeout_at = nil
    UNILIB._global.MATCH.NETWORK_LINK.leaving = nil
    UNILIB._global.MATCH.NETWORK_LINK.pending_freeze = nil
    UNILIB._global.MATCH.NETWORK_LINK.pending_resume = nil
end
function network_send_pkt(data)
    if UNILIB._global.NETWORK.net ~= nil then
        UNILIB._global.NETWORK.net:send_raw(data)
    end
end
function network_hash_u32(frame)
    local snap = UNILIB._global.NETWORK.snapshot[frame]
    if snap == nil then
        return nil
    end
    return math.floor(network_hash_snapshot(snap)) % 4294967296
end
function network_resync_send_req()
    local h = network_hash_u32(UNILIB._global.SIMULATION.frame)
    if h == nil then
        return
    end
    network_send_pkt(protocol.pkt_resync_req(UNILIB._global.NETWORK.net:next_seq(), UNILIB._global.SIMULATION.frame, h))
end
-- 对方在对齐帧 frame: 若我这一帧的 hash 一致, 负责把之后的输入补给它
function network_resync_on_req(frame, hash)
    local link = UNILIB._global.MATCH.NETWORK_LINK
    local mine = UNILIB._global.SIMULATION.frame
    local my_hash = network_hash_u32(frame)
    if my_hash == nil or my_hash ~= hash then
        print(string.format("[net] 增量对齐失败: 帧 %d 状态不一致 local=%s remote=%s, 转全量重同步",
            frame, tostring(my_hash), tostring(hash)))
        if mine > frame then
            -- 我领先: 我是权威状态, 把我的输入日志全发给对方, 让对方重算
            network_resync_on_reset_req()
        else
            -- 我落后: 向对方要全量输入日志
            link.state = "requesting_full"
            link.last_req = nil
            network_resync_send_reset_req()
        end
        return
    end
    if mine == frame then
        network_send_pkt(protocol.pkt_resync_ack(UNILIB._global.NETWORK.net:next_seq(), frame))
        link.state = "connected"
        link.since = 0
        link.pending_resume = true
        return
    end
    if mine > frame then
        link.serve = {from = frame, to = mine, next = frame + 1}
        print(string.format("[net] resync: 对齐到帧 %d, 补发输入到 %d", frame, mine))
        return
    end
    -- 我落后: 主动把自己的对齐请求发过去, 让对方断
    if link.last_req == nil or love.timer.getTime() - link.last_req > 0.25 then
        link.last_req = love.timer.getTime()
        network_resync_send_req()
    end
end
-- 收到补发的输入: 写入输入表, 由 update_game_scene_network 逐帧重算追平
function network_resync_on_input(from, hash, entries)
    local link = UNILIB._global.MATCH.NETWORK_LINK
    if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
        print(string.format("[net] resync: 收到输入 %d..%d", from + 1, from + #entries))
    end
    for i,bits in ipairs(entries) do
        local f = from + i
        UNILIB._global.SIMULATION.input["L"][f] = bits[1]
        UNILIB._global.SIMULATION.input["R"][f] = bits[2]
    end
    link.state = "resyncing"
    link.target = from + #entries
    link.last_input_at = love.timer.getTime()
end
function network_resync_on_ack(frame)
    local link = UNILIB._global.MATCH.NETWORK_LINK
    link.serve = nil
    if link.state ~= "connected" then
        link.state = "connected"
        link.since = 0
        link.pending_resume = true
    end
end
function network_resync_send_reset_req()
    network_send_pkt(protocol.pkt_resync_reset_req(UNILIB._global.NETWORK.net:next_seq()))
end
-- 对方要求全量: 冻结并把 1..当前帧 的输入按批发过去(定时重发直到 ACK)
function network_resync_on_reset_req()
    local link = UNILIB._global.MATCH.NETWORK_LINK
    link.state = "serving_full"
    link.full_to = UNILIB._global.SIMULATION.frame
    link.last_full_send = nil
    print(string.format("[net] 全量重同步: 发送 1..%d 的输入", link.full_to))
end
-- 收到全量输入: 回到第 0 帧开始重算, 追平后恢复
function network_resync_on_reset(from, to, entries)
    local link = UNILIB._global.MATCH.NETWORK_LINK
    link.full_log = link.full_log or {}
    for i,bits in ipairs(entries) do
        link.full_log[from + i] = bits
    end
    link.full_to = to
    if link.replay_started ~= true then
        link.replay_started = true
        if UNILIB._global.NETWORK.initial_snapshot == nil then
            print("[net] 全量重同步失败: 没有第 0 帧快照")
            link.state = "timeout"
            link.timeout_at = nil
            return
        end
        network_restore_world(UNILIB._global.NETWORK.initial_snapshot)
        UNILIB._global.SIMULATION.frame = 0
        UNILIB._global.SIMULATION.input["L"] = {}
        UNILIB._global.SIMULATION.input["R"] = {}
        UNILIB._global.NETWORK.used_bits = {}
        UNILIB._global.NETWORK.hash = {}
        UNILIB._global.NETWORK.snap_hash = {}
        UNILIB._global.NETWORK.snapshot = {[0] = network_snapshot_world(0)}
        print(string.format("[net] 全量重同步: 从第 0 帧重算到 %d", to))
    end
    link.state = "replaying_full"
end
-- 把 serve 区间内的输入按批发出去(发两遍降低丢包影响)
function network_resync_pump_serve()
    local link = UNILIB._global.MATCH.NETWORK_LINK
    local s = link.serve
    if s == nil then
        return
    end
    while s.next <= s.to do
        local entries = {}
        local last = math.min(s.to, s.next + RESYNC_INPUT_BATCH - 1)
        for f = s.next,last do
            local b = UNILIB._global.NETWORK.used_bits[f]
            entries[#entries + 1] = b or {0,0}
        end
        local pkt = protocol.pkt_resync_input(UNILIB._global.NETWORK.net:next_seq(),
            s.next - 1, network_hash_u32(s.from) or 0, entries)
        network_send_pkt(pkt)
        network_send_pkt(pkt)
        s.next = last + 1
    end
    link.serve = nil
end
-- 冻结期间只收包/维持握手, 不推进仿真
function network_poll_only()
    if UNILIB._global.NETWORK.net == nil then
        return
    end
    local now = love.timer.getTime()
    UNILIB._global.NETWORK.net:set_frame(UNILIB._global.SIMULATION.frame)
    UNILIB._global.NETWORK.net:update(now)
    UNILIB._global.NETWORK.net:apply_to(UNILIB._global.SIMULATION.input, UNILIB._global.NETWORK.net.remote_side)
end
-- 是否处于断线后的重同步阶段(此时不能把快速重播画给玩家)
function network_link_is_resyncing()
    local link = UNILIB._global.MATCH.NETWORK_LINK
    if link == nil then
        return false
    end
    local state = link.state
    return state == "requesting_full" or state == "serving_full"
        or state == "replaying_full" or state == "resyncing"
end
-- 断线提示 HUD 的动画是否还在播放(update_game_scene_HUD_log 维护)
-- 暂停/恢复仿真要等 ease_in / ease_out 播完
function network_hud_log_is_animating()
    local obj = obj_HUD_game_scene_log
    return obj ~= nil and obj["animating"] == true
end
function network_step_with_catchup()
    network_step()
    if UNILIB._global.MATCH.NETWORK_OPTIONS.no_catchup then
        return
    end
    -- 对方输入领先太多时, 一帧内多跑几步追上去(最多 8 步)
    local caught = 0
    while caught < 8 and (UNILIB._global.NETWORK.net.remote_max or 0) - UNILIB._global.SIMULATION.frame > 2 do
        network_step()
        caught = caught + 1
    end
end
function network_snapshot_gc()
    local oldest = UNILIB._global.SIMULATION.frame - UNILIB._global.NETWORK.max_snapshot
    if oldest <= 0 then
        return
    end
    for f in pairs(UNILIB._global.NETWORK.snapshot) do
        if f < oldest and f < (UNILIB._global.NETWORK.confirmed_frame or 0) - 2 then
            if f % 60 == 0 then
                if DEV_enabled() then
                    dev_diag.gc_per60(f)
                end
                -- 这一帧已经不会被回滚重算了, 现在算的 hash 就是最终值
                -- 必须和创建时用的函数一致, 否则两边/前后会用不同算法比较
                UNILIB._global.NETWORK.snap_hash[f] = network_hash_snapshot(UNILIB._global.NETWORK.snapshot[f])
            end
            if DEV_enabled() then
                dev_diag.gc(f)
            end
            UNILIB._global.NETWORK.snapshot[f] = nil
            UNILIB._global.NETWORK.hash[f] = nil
            if f < UNILIB._global.SIMULATION.frame - 2000 then
                UNILIB._global.NETWORK.snap_hash[f] = nil
            end
        end
    end
end
-- 恢复单帧(不重算)
function network_restore_frame(target)
    local world = UNILIB._global.NETWORK.snapshot[target]
    if not world then
        return false
    end
    SIM.events.discard_after(target)
    network_restore_world(world)
    network_remove_vfx_after(target)
    UNILIB._global.SIMULATION.frame = target
    return true
end
-- 从当前帧往后重算到 to(含)
function network_resim_frames(from,to)
    UNILIB._global.SIMULATION.resimulating = true
    for frame = from + 1,to do
        UNILIB._global.SIMULATION.frame = frame
        SIM.rng.fx_rng_reseed(frame,0)
        SIM.input.apply(frame)
        -- 重算也要刷新 used_bits: 全量重同步/回放依赖"最终状态用的那一组输入"
        UNILIB._global.NETWORK.used_bits[frame] = {
            SIM.input.get("L",frame),
            SIM.input.get("R",frame),
        }
        SIM.events.begin(frame)
        UNILIB._global.SIMULATION.capture_events = true
        update_game_scene_core()
        UNILIB._global.SIMULATION.capture_events = false
        network_stamp_vfx(frame)
        network_sync_vfx_spawn()
        UNILIB._global.NETWORK.last_event_count = SIM.events.count(frame)
        UNILIB._global.NETWORK.hash[frame] = network_hash_world()
        UNILIB._global.NETWORK.snapshot[frame] = network_snapshot_world(frame)
        if frame % 60 == 0 then
            -- 重算后刷新校验用 hash(与创建时同函数)
            UNILIB._global.NETWORK.snap_hash[frame] = network_hash_snapshot(UNILIB._global.NETWORK.snapshot[frame])
        end
        UNILIB._global.NETWORK.resim_frame_count = UNILIB._global.NETWORK.resim_frame_count + 1
    end
    UNILIB._global.SIMULATION.resimulating = false
    SIM.events.drop_until(UNILIB._global.SIMULATION.events_confirmed or 0)
end
-- 回滚到 target 并重算回原来的当前帧
function network_rollback_to(target)
    local last = UNILIB._global.SIMULATION.frame
    if not network_restore_frame(target) then
        return false
    end
    UNILIB._global.NETWORK.rollback_count = UNILIB._global.NETWORK.rollback_count + 1
    network_resim_frames(target,last)
    return true
end
-- 开发者校验: 把刚跑完的帧回滚 k 帧, 用同样的输入重算回来, 比较前后的全量状态图
-- 覆盖所有字段(包括不进判定 hash 的视觉字段), 定位到 根.key.子key
-- 用法: DEV_MODE=1 NETWORK_VERIFY_ROLLBACK=3   (对照旧方式再加 NETWORK_SNAPSHOT_MODE=legacy)
local function network_verify_presync()
    local list = UNILIB._global.MATCH.NETWORK_VERIFY_PRESYNC
    if list == nil then
        return
    end
    for i = 1,#list do
        local fn = _G[list[i]]
        if type(fn) == "function" then
            fn()
        end
    end
end
local function network_verify_trace()
    local keys = UNILIB._global.MATCH.NETWORK_VERIFY_TRACE_KEYS
    if keys == nil then
        return
    end
    local N = UNILIB._global.NETWORK
    N.verify_trace = N.verify_trace or {}
    for _,root in ipairs({"obj_char_game_scene_char_LP","obj_char_game_scene_char_RP"}) do
        local obj = _G[root]
        if type(obj) == "table" then
            for _,k in ipairs(keys) do
                local v = obj[k]
                if v ~= nil then
                    local label = root:sub(-2) .. "." .. k
                    local seen = N.verify_trace[label]
                    if seen == nil then
                        seen = {}
                        N.verify_trace[label] = seen
                    end
                    seen[tostring(v)] = (seen[tostring(v)] or 0) + 1
                end
            end
        end
    end
end
function network_verify_rollback(frame,k)
    local N = UNILIB._global.NETWORK
    local names = N.root_object_names
    local ignore = UNILIB._global.MATCH.NETWORK_VERIFY_IGNORE
    network_verify_trace()
    network_verify_presync()
    local before = STATE.graph_digest_roots(names,ignore)
    local rollback_count = N.rollback_count
    local resim_count = N.resim_frame_count
    if not network_rollback_to(frame - k) then
        N.verify_skip = (N.verify_skip or 0) + 1
        return
    end
    -- 校验产生的回滚不计入统计
    N.rollback_count = rollback_count
    N.resim_frame_count = resim_count
    network_verify_presync()
    local after = STATE.graph_digest_roots(names,ignore)
    local diff = STATE.graph_digest_diff(before,after)
    N.verify_count = (N.verify_count or 0) + 1
    if #diff == 0 then
        return
    end
    N.verify_fail = (N.verify_fail or 0) + 1
    N.verify_diff_keys = N.verify_diff_keys or {}
    for i = 1,#diff do
        local first = N.verify_diff_keys[diff[i]]
        if first == nil then
            N.verify_diff_keys[diff[i]] = {frame = frame,count = 1}
        else
            first.count = first.count + 1
        end
    end
    if N.verify_fail <= 20 then
        print(string.format("[verify] f=%d 回滚 %d 帧重算后不一致 %d 处 (snapshot_mode=%s):",
            frame, k, #diff, tostring(UNILIB._global.MATCH.NETWORK_OPTIONS.snapshot_mode)))
        for i = 1,math.min(#diff,12) do
            print("    " .. diff[i])
        end
    elseif N.verify_fail == 21 then
        print("[verify] 后续不一致不再逐条打印(结束时有汇总)")
    end
end
-- 校验汇总: 返回失败帧数
function network_verify_summary()
    local N = UNILIB._global.NETWORK
    print(string.format("[verify] 汇总 snapshot_mode=%s frames=%d verified=%d fail=%d skip=%d",
        tostring(UNILIB._global.MATCH.NETWORK_OPTIONS.snapshot_mode),
        UNILIB._global.SIMULATION.frame, N.verify_count or 0, N.verify_fail or 0, N.verify_skip or 0))
    if N.verify_diff_keys ~= nil then
        local rows = {}
        for key,info in pairs(N.verify_diff_keys) do
            rows[#rows + 1] = {key,info.count,info.frame}
        end
        table.sort(rows,function(a,b) return a[2] > b[2] end)
        print("[verify] 不一致字段(次数 首次帧):")
        for i = 1,math.min(#rows,40) do
            print(string.format("    %-72s %6d  f=%d", rows[i][1], rows[i][2], rows[i][3]))
        end
    end
    if N.verify_trace ~= nil then
        local labels = {}
        for label in pairs(N.verify_trace) do labels[#labels + 1] = label end
        table.sort(labels)
        print("[verify] 覆盖到的状态:")
        for _,label in ipairs(labels) do
            local vals = {}
            for v,c in pairs(N.verify_trace[label]) do vals[#vals + 1] = v .. "=" .. c end
            table.sort(vals)
            print("    " .. label .. ": " .. table.concat(vals,", "))
        end
    end
    return N.verify_fail or 0
end
-- 每个根对象单独哈希(调试/定位 desync 用)
function network_hash_roots()
    local res = {}
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local name = UNILIB._global.NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = STATE.hash_obj(obj)
        end
    end
    return res
end
-- 场景 preset 时调用: 重建根集/随机流
-- 回放入口(场景 unload 时调用)

function network_scene_preset()
    network_init()
    network_link_reset()
    if UNILIB._global.DEV_MODE then
        if NETWORK_SELF_TEST_MODE then
            UNI_LIB.dev.test.selftest.boot()
        end
        if NETWORK_VFX_TEST_MODE then
            UNI_LIB.dev.test.vfxtest.boot()
        end
        if NETWORK_OVERDRIVE_TEST_MODE then
            UNI_LIB.dev.test.overdrivetest.boot()
        end
        if NETWORK_ROLLBACK_TEST_MODE then
            UNI_LIB.dev.test.rollbacktest.boot()
        end
    end   
    if UNILIB._global.MATCH.NETWORK_OPTIONS.peer ~= nil then
        network_enable(true)
        network_net_start_from_env()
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
                if STATE.key_is_container(k) then
                    for i = 1,#v do
                        visit_object(v[i])
                    end
                elseif type(k) == "string" and k:find("animation",1,true) then
                    stats.animation_refs = stats.animation_refs + 1
                elseif not STATE.table_is_pure(v) then
                    stats.object_refs = stats.object_refs + 1
                end
            end
        end
    end
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local obj = _G[UNILIB._global.NETWORK.root_object_names[i]]
        if obj ~= nil then
            stats.objects = stats.objects + 1
            visit_object(obj)
        end
    end
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,tn in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
            stats.vfx_objects = stats.vfx_objects + #char[tn]
        end
        for _,tn in ipairs(UNILIB._global.MATCH.NETWORK_PROJECTILE_TABLES) do
            stats.projectile_objects = stats.projectile_objects + #char[tn]
        end
    end
    return stats
end
-- 联机: 从环境变量读配置并开会话
--   NETWORK_UDP_PEER=ip:port   NETWORK_UDP_BIND=ip:port   NETWORK_UDP_SIDE=L|R   NETWORK_UDP_DELAY=2
function network_net_start_from_env()
    local peer = UNILIB._global.MATCH.NETWORK_OPTIONS.peer
    if peer == nil then
        return false
    end
    local peer_ip, peer_port = peer:match("^([^:]+):(%d+)$")
    local bind = UNILIB._global.MATCH.NETWORK_OPTIONS.bind
    local bind_ip, bind_port = bind:match("^([^:]+):(%d+)$")
    local side = UNILIB._global.MATCH.NETWORK_OPTIONS.side
    if peer_ip == nil or bind_ip == nil then
        print("[network] bad NETWORK_UDP_PEER/BIND")
        return false
    end
    local transport = require("__UNILIB.match.network.transport")
    local session = require("__UNILIB.match.network.session")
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
    local session_id = UNILIB._global.MATCH.NETWORK_OPTIONS.session_id
    if session_id == 0 then
        session_id = 0x40000000 + (os.time() % 0x3FFFFFFF)
    end
    local net = session.new(sock, {
        remote_ip = peer_ip,
        remote_port = tonumber(peer_port),
        local_side = side,

        session = session_id,
        char_l = 4,
        char_r = 4,
        name = side
    })
    net.on_hash = function(frame, remote_hash)
        local h = UNILIB._global.NETWORK.hash[frame]
        if h == nil then
            return
        end
        if frame > UNILIB._global.SIMULATION.frame - (UNILIB._global.NETWORK.max_snapshot or 120) - 1 then
            return
        end
        local local_hash = math.floor(h) % 4294967296
        if local_hash ~= remote_hash then
            UNILIB._global.NETWORK.desync_count = (UNILIB._global.NETWORK.desync_count or 0) + 1
            if UNILIB._global.NETWORK.desync_count <= 8 then
                print(string.format("[net] DESYNC frame=%d local=%08X remote=%08X",
                    frame, local_hash, remote_hash))
            end
        end
    end
    net:set_latency(UNILIB._global.MATCH.NETWORK_OPTIONS.latency_ms)
    UNILIB._global.NETWORK.net = net
    -- 断线重连: 帧对齐/全量重同步回调
    net.on_resync_req = network_resync_on_req
    net.on_resync_input = network_resync_on_input
    net.on_resync_ack = network_resync_on_ack
    net.on_resync_reset_req = network_resync_on_reset_req
    net.on_resync_reset = network_resync_on_reset
    UNILIB._global.NETWORK.online = true
    -- 关键: 游戏自己的控制器分配用的是 UNILIB._global.SIMULATION.local_side(默认写死 "L"),
    -- 非 L 侧会把键盘分配给对面, 本地这边拿到的是 {"network"} 控制器,
    -- 采样出来就是 0/残值, 表现为 hold 指令一帧按下一帧松开
    UNILIB._global.SIMULATION.local_side = side
    UNILIB._global.SIMULATION.remote_side = (side == "L") and "R" or "L"
    if INPUT_SYS_CURRENT_CONTROLLER[side] == nil then
        INPUT_SYS_CURRENT_CONTROLLER[side] = {"keyboard"}
    end
    net:start_handshake()
    -- 回放: 联机开始就录制双方输入, 定期落盘
    R.start({
        mode = UNILIB._global.GAME_MODE,
        build = protocol.BUILD,
        side = side,
        char_l = UNILIB._global.CHAR_SELECT_LR["L"],
        char_r = UNILIB._global.CHAR_SELECT_LR["R"],
        stage = tostring(rawget(_G,"STAGE_NAME") or "alpha"),
    })
    print(string.format("[network] udp bind=%s:%s peer=%s:%s side=%s session=%08X",
        bind_ip, bind_port, peer_ip, peer_port, side, session_id))
    return true
end
-- 接口
-- 之后需要改写成new_update_block_network/poll
function new_update_block_network()
    local res = function()
        if UNILIB._global.NETWORK.net == nil or UNILIB._global.NETWORK.net.state ~= "ready" then
            network_step()
            return
        end
        -- 断线状态机只对真实联机生效(自检/回放没有真实对端)
        if not UNILIB._global.NETWORK.online then
            network_step_with_catchup()
            return
        end
        local now = love.timer.getTime()
        local link = UNILIB._global.MATCH.NETWORK_LINK
        -- HUD ease_in 播完再冻结仿真; ease_out 播完再恢复推进
        if link.pending_freeze then
            if UNILIB._global.NETWORK.net:silent_time(now) <= UNILIB._global.MATCH.NETWORK_LINK_RECONNECT_AFTER then
                -- 动画还没播完对方就回来了: 取消冻结, 走恢复流程
                link.pending_freeze = false
                link.state = "connected"
                link.since = 0
                link.pending_resume = true
                return
            end
            if (now - link.since) > UNILIB._global.MATCH.NETWORK_LINK_TIMEOUT_AFTER then
                link.pending_freeze = false
                link.state = "timeout"
                link.timeout_at = nil
                return
            end
            network_step_with_catchup()
            if not network_hud_log_is_animating() then
                link.pending_freeze = false
                if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                    print("[net] HUD ease_in 完成, 冻结仿真")
                end
            end
            return
        end
        if link.pending_resume then
            network_poll_only()
            if not network_hud_log_is_animating() then
                link.pending_resume = false
                if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                    print("[net] HUD ease_out 完成, 恢复仿真")
                end
            end
            return
        end
        -- 重同步期间对方彻底没声了就不能一直黑屏等: 按超时断连处理
        if network_link_is_resyncing()
        and UNILIB._global.NETWORK.net:silent_time(now) > UNILIB._global.MATCH.NETWORK_LINK_TIMEOUT_AFTER then
            link.state = "timeout"
            link.timeout_at = nil
            if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                print("[net] 重同步超时: 对方无响应")
            end
            return
        end
        -- 全量重同步: 不停地向对方要输入日志
        if link.state == "requesting_full" then
            network_poll_only()
            if link.last_req == nil or (now - link.last_req) > 0.3 then
                link.last_req = now
                network_resync_send_reset_req()
            end
            return
        end
        -- 全量重同步: 我方作为发送方, 冻结并把输入日志发过去
        if link.state == "serving_full" then
            network_poll_only()
            if link.last_full_send == nil or (now - link.last_full_send) > 0.4 then
                link.last_full_send = now
                local to = link.full_to or 0
                local f = 1
                while f <= to do
                    local last = math.min(to, f + RESYNC_FULL_BATCH - 1)
                    local entries = {}
                    for k = f,last do
                        entries[#entries + 1] = UNILIB._global.NETWORK.used_bits[k] or {0,0}
                    end
                    local pkt = protocol.pkt_resync_reset(UNILIB._global.NETWORK.net:next_seq(), f - 1, to, entries)
                    network_send_pkt(pkt)
                    network_send_pkt(pkt)
                    f = last + 1
                end
            end
            return
        end
        -- 全量重同步: 从第 0 帧用对方输入重算
        if link.state == "replaying_full" then
            network_poll_only()
            local target = link.full_to or UNILIB._global.SIMULATION.frame
            local n = 0
            while UNILIB._global.SIMULATION.frame < target do
                local nf = UNILIB._global.SIMULATION.frame + 1
                local b = link.full_log and link.full_log[nf]
                if b == nil then
                    break
                end
                UNILIB._global.SIMULATION.input["L"][nf] = b[1]
                UNILIB._global.SIMULATION.input["R"][nf] = b[2]
                network_step()
                n = n + 1
            end
            if UNILIB._global.SIMULATION.frame >= target then
                link.state = "connected"
                link.since = 0
                link.pending_resume = true
                link.full_log = nil
                link.replay_started = nil
                -- 对齐后清掉网络层遗留的帧号/回滚请求, 避免立刻又触发回滚
                UNILIB._global.NETWORK.net:set_frame(UNILIB._global.SIMULATION.frame)
                UNILIB._global.NETWORK.net.remote_max = UNILIB._global.SIMULATION.frame
                UNILIB._global.NETWORK.net.rollback_frame = nil
                network_send_pkt(protocol.pkt_resync_ack(UNILIB._global.NETWORK.net:next_seq(), UNILIB._global.SIMULATION.frame))
                print(string.format("[net] 全量重同步完成: 帧 %d", UNILIB._global.SIMULATION.frame))
            end
            return
        end
        -- 重同步中: 用收到的输入逐帧重算, 追平后恢复
        if link.state == "resyncing" then
            network_poll_only()
            local target = link.target or UNILIB._global.SIMULATION.frame
            local n = 0
            while UNILIB._global.SIMULATION.frame < target do
                network_step()
                n = n + 1
            end
            if UNILIB._global.SIMULATION.frame >= target then
                link.state = "connected"
                link.since = 0
                link.pending_resume = true
                link.serve = nil
                network_send_pkt(protocol.pkt_resync_ack(UNILIB._global.NETWORK.net:next_seq(), UNILIB._global.SIMULATION.frame))
                print(string.format("[net] resync 完成: 追到帧 %d", UNILIB._global.SIMULATION.frame))
            end
            return
        end
        if link.state == "connected" then
            if UNILIB._global.NETWORK.net:silent_time(now) > UNILIB._global.MATCH.NETWORK_LINK_RECONNECT_AFTER then
                link.state = "reconnecting"
                link.since = now
                link.last_req = nil
                link.pending_freeze = true
                if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                    print("[net] 1s 无包: 显示 RECONNECTING, 等 ease_in 播完再冻结")
                end
                return
            end
            -- 预测超过 9 帧就停住等真实包(收到后走回滚), 不再继续预测
            if UNILIB._global.SIMULATION.frame - (UNILIB._global.NETWORK.net.remote_max or 0) > 9 then
                return
            end
            network_step_with_catchup()
            return
        end
        -- 断线中: 冻结仿真, 只收包
        network_poll_only()
        if link.state == "timeout" then
            -- 断连提示显示完再开始计时(之后由 main_online 决定何时离开场景)
            if link.timeout_at == nil and not network_hud_log_is_animating() then
                link.timeout_at = now
            end
            return
        end
        -- 对方回来了: 立刻发对齐请求(同帧会直接 ACK 回到 connected)
        if link.last_req == nil or (now - link.last_req) > 0.25 then
            link.last_req = now
            network_resync_send_req()
        end
        network_resync_pump_serve()
        if (now - link.since) > UNILIB._global.MATCH.NETWORK_LINK_TIMEOUT_AFTER then
            link.state = "timeout"
            link.timeout_at = nil
            if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                print(string.format("[net] link timeout: 已 %.1f 秒没有收到对方数据", now - link.since))
            end
        end
    end
    return res
end
function new_update_block_network_poll()
    local res = function()
        -- 只收包/推进握手, 不推进仿真(黑屏/暂停阶段用)
        if UNILIB._global.NETWORK.net == nil then
            return
        end
        local now = love.timer.getTime()
        UNILIB._global.NETWORK.net:update(now)
        UNILIB._global.NETWORK.net:apply_to(UNILIB._global.SIMULATION.input, UNILIB._global.NETWORK.net.remote_side)
    end
    return res
end
-- 装配: session 是编排层, 允许单向依赖 simulation/replay/state
local M = {
    scene_preset = network_scene_preset,
    update = network_update,
    poll = network_poll,
    enable = network_enable,
    restore_frame = network_restore_frame,
    resim_frames = network_resim_frames,
    hash_world = network_hash_world,
    hash_snapshot = network_hash_snapshot,
    hash_roots = network_hash_roots,
    count_vfx = network_count_vfx,
    audit_world = network_audit_world,
    side_char = network_side_char,
    new_update_block_network = new_update_block_network,
    new_update_block_network_poll = new_update_block_network_poll,
    step = network_step,
    verify_summary = network_verify_summary
}
return M