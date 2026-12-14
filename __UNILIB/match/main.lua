-- 回滚会话: 帧推进 / 快照 / 回滚重算 / 哈希
-- 联机运行参数: 启动时从环境变量读一次, 功能函数只读这张表
-- ===== 断线重连 =====
--   1s 收不到包 -> 冻结仿真(两边都最多领先对方 PREDICT_MAX 帧, 那几帧的快照都在)
--   重新收到包 -> 直接恢复推进: 冗余发送/重传补齐缺的输入, network_step 照常回滚修正
--   7s 仍没恢复 -> 超时断连
-- 约定:
--   UNILIB._global.NETWORK.snapshot[f] 是"第 f 帧跑完"之后的纯状态
--   回滚到 f = 恢复 snapshot[f], 然后从 f+1 重算到当前帧
local session_bit = require("bit")
local NETWORK = require("__UNILIB.match.network.main")
local SIM = require("__UNILIB.match.simulation.main")
local STATE = require("__UNILIB.match.state.main")
local REPLAY = require("__UNILIB.match.replay.main")
local protocol = require("__UNILIB.match.network.protocol")
local NETWORK_ANIM_FREEZE_WRAPPED
local NETWORK_FX_WRAPPED
local PREDICT_MAX
local network_assert_roots_complete
local network_build_roots
local network_count_vfx
local network_desync_abort
local network_hash_projectiles
local network_hash_snapshot
local network_init
local network_is_presentation_name
local network_link_reset
local network_net_start_from_env
local network_poll_only
local network_pump
local network_record_hash_detail
local network_resim_frames
local network_restore_frame
local network_restore_side_rng
local network_restore_world
local network_rollback_to
local network_scene_preset
local network_send_pkt
local network_side_char
local network_snapshot_gc
local network_snapshot_side_rng
local network_snapshot_world
local network_step
local network_step_capped
local network_step_with_catchup
local network_sync_vfx_spawn
local network_wrap_anim_freeze
local network_wrap_fx_functions
local network_write_desync_report
local new_update_block_network
local new_update_block_network_poll
local dev_diag = nil
local dev_hooks = nil
NETWORK_ANIM_FREEZE_WRAPPED = false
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
    UNILIB._global.NETWORK.root_object_names = names
    -- 动画指针全局: 舞台/相机/角色的 point_linear / frame 动画由全局变量指向"当前在播哪一个"
    -- (例如相机抖动 anim_stage_point_linear_game_scene_camera_shake_x 会直接写 camera["3d_pos_x"]).
    -- 这些全局必须跟着回滚, 否则恢复后对象的进度(LCT/FCT)属于旧动画, 全局却指着新动画.
    -- 只回滚"指向哪一张表"; 动画表本身创建后不再修改, 按引用保存(和角色动画同一约定)
    local scalars = {"SCENE_TIMER","obj_stage_game_scene_mid_collision_anchor"}
    local ref_scalars = {}
    local anim_names = {}
    for name,value in pairs(_G) do
        if type(name) == "string" and type(value) == "table"
        and (name:sub(1,11) == "anim_stage_" or name:sub(1,11) == "anim_state_" or name:sub(1,10) == "anim_char_") then
            anim_names[#anim_names + 1] = name
        end
    end
    table.sort(anim_names)
    for k = 1,#anim_names do
        scalars[#scalars + 1] = anim_names[k]
        ref_scalars[anim_names[k]] = true
    end
    UNILIB._global.NETWORK.root_scalar_names = scalars
    UNILIB._global.NETWORK.root_ref_scalars = ref_scalars
    -- UNILIB.dev 只在 UNILIB._global.DEV_MODE 加载(发行模式下 UNILIB.dev 本身是 nil, 必须先判 DEV_MODE)
    if UNILIB._global.DEV_MODE and UNILIB.dev.options.assert_roots then
        network_assert_roots_complete()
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
-- 确认 desync(本地复核确认, 或对方通知): 停止对局, 写报告, 通知对方, 走断连提示 -> 离开场景
function network_desync_abort(f,local_hash,remote_hash,source)
    local link = UNILIB._global.MATCH.NETWORK_LINK
    if link == nil or link.reason == "desync" then
        return
    end
    print(string.format("[net] DESYNC 确认: 帧 %d (%s), 停止对局", f, source))
    network_write_desync_report(f,local_hash,remote_hash,source)
    link.state = "timeout"
    link.reason = "desync"
    link.desync_frame = f
    link.timeout_at = nil
    link.last_desync_send = nil
end
NETWORK_FX_WRAPPED = false
-- 投物判定 hash: 投物列表在角色身上, hash_obj 把容器 key 排除了, 这里单独按固定顺序算
-- 顺序: L/R -> NETWORK_PROJECTILE_TABLES 的顺序 -> 列表下标; 每个投物用 hash_obj(同样只看纯数据字段,
-- 数字键只看 [5][6][8], [1][2] 是绘制坐标不进 hash). 列表长度也混进去, 多一个/少一个投物都能发现
function network_hash_projectiles()
    local h = 0
    local tables = UNILIB._global.MATCH.NETWORK_PROJECTILE_TABLES
    for s_idx,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        if char ~= nil then
            for t_idx = 1,#tables do
                local list = char[tables[t_idx]]
                if type(list) == "table" then
                    local salt = s_idx*1009 + t_idx*131
                    h = session_bit.tobit(h + STATE.hash_mix(salt,#list))
                    for j = 1,#list do
                        h = session_bit.tobit(h + STATE.hash_mix(salt + j*7,STATE.hash_obj(list[j])))
                    end
                end
            end
        end
    end
    return h
end
-- 每个根对象单独哈希(调试/定位 desync 用)
-- 只对快照内容做 hash(不读活对象), 相同内容必然相同 hash
function network_hash_snapshot(world)
    local h = 2166136261
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local obj_hash = world.objs_hash[i]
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
    if world.proj_hash ~= nil then
        h = STATE.hash_mix(h,world.proj_hash)
    end
    if world.rng ~= nil and world.rng.sim ~= nil then
        h = STATE.hash_mix(h,world.rng.sim)
    end
    if world.rng ~= nil and world.rng.fx ~= nil then
        h = STATE.hash_mix(h,world.rng.fx)
    end
    -- side_rng(角色配置里的表现用随机数)只影响 VFX, 不进判定 hash
    return h
end
-- 初始化分工(preset_game_scene_online 里按这个顺序调用):
--   UNILIB._global.init_simulation(): 仿真状态(帧号 / 输入缓冲 / 事件确认帧 / 随机流清空)
--   network_init(): 联机 / 回滚状态(快照 / hash / 根集 / 事件队列 / 判定流和表现流)
--   NETWORK.online: 在 network_scene_preset 里按联机总开关设置(只在那一处)
function network_init()
    UNILIB._global.init_network()
    SIM.events.reset()
    UNILIB._global.SIMULATION.sim_rng = SIM.rng.new(SIM.rng.SEED_SIM)
    UNILIB._global.SIMULATION.fx_rng = SIM.rng.new(SIM.rng.SEED_FX)
    network_build_roots()
    network_wrap_fx_functions()
    network_wrap_anim_freeze()
    -- 框架自身的表永远不进图快照(万一被某个对象引用到, 也不会被"回滚")
    STATE.mark_opaque(_G)
    STATE.mark_opaque(UNILIB)
    STATE.mark_opaque(UNILIB._global)
    STATE.mark_opaque(UNILIB._global.MATCH)
    STATE.mark_opaque(UNILIB._global.SIMULATION)
    STATE.mark_opaque(UNILIB._global.NETWORK)
    STATE.mark_opaque(package.loaded)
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
function network_link_reset()
    UNILIB._global.MATCH.NETWORK_LINK.state = "connected"
    UNILIB._global.MATCH.NETWORK_LINK.since = 0
    UNILIB._global.MATCH.NETWORK_LINK.timeout_at = nil
    UNILIB._global.MATCH.NETWORK_LINK.leaving = nil
    UNILIB._global.MATCH.NETWORK_LINK.reason = nil
    UNILIB._global.MATCH.NETWORK_LINK.desync_frame = nil
    UNILIB._global.MATCH.NETWORK_LINK.last_desync_send = nil
end
-- 联机: 从环境变量读配置并开会话
--   NETWORK_UDP_PEER=ip:port   NETWORK_UDP_BIND=ip:port   NETWORK_UDP_SIDE=L|R   NETWORK_UDP_DELAY=2
-- 只在 NETWORK_OPTIONS.enabled = true 时调用(network_scene_preset).
-- 打开了联机却缺配置 / 会话起不来就直接报错, 不能静默跳过:
-- 跳过后 GAME_MODE 是联机但 NETWORK.net == nil, 后面会崩在 net:started / net:note_used 上
function network_net_start_from_env()
    local peer = UNILIB._global.MATCH.NETWORK_OPTIONS.peer
    if peer == nil then
        error("[network] NETWORK_OPTIONS.enabled = true 但没有设置 NETWORK_UDP_PEER")
    end
    local peer_ip, peer_port = peer:match("^([^:]+):(%d+)$")
    local bind = UNILIB._global.MATCH.NETWORK_OPTIONS.bind
    local bind_ip, bind_port = bind:match("^([^:]+):(%d+)$")
    local side = UNILIB._global.MATCH.NETWORK_OPTIONS.side
    if peer_ip == nil or bind_ip == nil then
        error(string.format("[network] NETWORK_UDP_PEER / BIND 格式不对(要 ip:port): peer=%s bind=%s",
            tostring(peer), tostring(bind)))
    end
    local transport = require("__UNILIB.match.network.transport")
    local session = require("__UNILIB.match.network.session")
    local sock, err = transport.new()
    if sock == nil then
        error("[network] transport unavailable: " .. tostring(err))
    end
    local ok, oerr = sock:open(bind_ip, tonumber(bind_port))
    if not ok then
        error("[network] bind failed: " .. tostring(oerr))
    end
    local session_id = UNILIB._global.MATCH.NETWORK_OPTIONS.session_id
    if session_id == 0 then
        session_id = 0x40000000 + (os.time() % 0x3FFFFFFF)
    end
    -- 输入修正日志([fix])的开关和其他诊断开关一样只在 dev/options.lua 读环境变量, 建会话时交给 session
    local net_dev = UNILIB._global.MATCH.NETWORK_OPTIONS.net_dev
    if UNILIB._global.DEV_MODE then
        net_dev.inputlog = UNILIB.dev.options.inputlog
        net_dev.inputlog_from = UNILIB.dev.options.inputlog_from
        net_dev.inputlog_to = UNILIB.dev.options.inputlog_to
    end
    local net = session.new(sock, {
        remote_ip = peer_ip,
        remote_port = tonumber(peer_port),
        local_side = side,
        session = session_id,
        char_l = UNILIB._global.CHAR_SELECT_LR["L"],
        char_r = UNILIB._global.CHAR_SELECT_LR["R"],
        name = side,
        dev = net_dev
    })
    -- 对方确认了 desync: 我方也停下(两边都留诊断文件)
    net.on_desync = function(frame)
        network_desync_abort(frame,nil,nil,"peer")
    end
    net:set_latency(UNILIB._global.MATCH.NETWORK_OPTIONS.latency_ms)
    UNILIB._global.NETWORK.net = net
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
    REPLAY.start({
        mode = UNILIB._global.GAME_MODE,
        build = protocol.BUILD,
        side = side,
        char_l = UNILIB._global.CHAR_SELECT_LR["L"],
        char_r = UNILIB._global.CHAR_SELECT_LR["R"],
        stage = UNILIB._global.STAGE_SELECT,
    })
    print(string.format("[network] udp bind=%s:%s peer=%s:%s side=%s session=%08X",
        bind_ip, bind_port, peer_ip, peer_port, side, session_id))
    return true
end
-- 冻结期间只收包/维持握手, 不推进仿真
function network_poll_only()
    if UNILIB._global.NETWORK.net == nil then
        return
    end
    network_pump(love.timer.getTime())
end
-- 收发一次包: 同步当前帧号 -> 收包 / 发出排队的包 / ACK / 重传 / PING -> 把收到的远端输入写进输入缓冲
-- (所有收包的地方都走这里, 调用方保证 NETWORK.net 存在)
function network_pump(now)
    local net = UNILIB._global.NETWORK.net
    net:set_frame(UNILIB._global.SIMULATION.frame)
    net:update(now)
    net:apply_to(UNILIB._global.SIMULATION.input, net.remote_side)
end
-- 每 60 帧记一份 hash 明细(每个根 / 投物 / 随机流 / 数字标量), desync 时写进报告, 两边对比就能看出哪个根先分叉
function network_record_hash_detail(frame,world)
    if world == nil then
        return
    end
    UNILIB._global.NETWORK.hash_detail = UNILIB._global.NETWORK.hash_detail or {}
    local scalars = {}
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        if type(world.scalars[name]) == "number" then
            scalars[name] = world.scalars[name]
        end
    end
    UNILIB._global.NETWORK.hash_detail[frame] = {
        objs = world.objs_hash,
        proj = world.proj_hash,
        rng = world.rng,
        side_rng = world.side_rng,
        scalars = scalars
    }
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
        if UNILIB._global.DEV_MODE then
            dev_hooks.before_core(frame)
        end
        update_game_scene_core()
        UNILIB._global.SIMULATION.capture_events = false
        network_sync_vfx_spawn()
        UNILIB._global.NETWORK.last_event_count = SIM.events.count(frame)
        UNILIB._global.NETWORK.snapshot[frame] = network_snapshot_world(frame)
        UNILIB._global.NETWORK.hash[frame] = network_hash_snapshot(UNILIB._global.NETWORK.snapshot[frame])
        if frame % 60 == 0 then
            UNILIB._global.NETWORK.snap_hash[frame] = UNILIB._global.NETWORK.hash[frame]
            network_record_hash_detail(frame,UNILIB._global.NETWORK.snapshot[frame])
        end
        UNILIB._global.NETWORK.resim_frame_count = UNILIB._global.NETWORK.resim_frame_count + 1
    end
    UNILIB._global.SIMULATION.resimulating = false
    SIM.events.drop_until(UNILIB._global.SIMULATION.events_confirmed or 0)
end
-- 恢复单帧(不重算)
function network_restore_frame(target)
    local world = UNILIB._global.NETWORK.snapshot[target]
    if not world then
        return false
    end
    SIM.events.discard_after(target)
    network_restore_world(world)
    UNILIB._global.SIMULATION.frame = target
    return true
end
function network_restore_side_rng(side,snap)
    local config = nil
    if side == "L" then
        config = config_game_scene_LP
    elseif side == "R" then
        config = config_game_scene_RP
    end
    for key,state in pairs(snap) do
        local rng = config[key]
        if type(rng) == "userdata" and rng.setState ~= nil then
            rng:setState(state)
        elseif type(rng) == "table" then
            rng.s = state
        end
    end
end
function network_restore_world(world)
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
-- 场景 preset 时调用: 重建根集/随机流
function network_scene_preset()
    network_init()
    network_link_reset()
    -- 开发者测试的 boot(见 dev/mode.lua 的 boot_tests)
    if UNILIB._global.DEV_MODE then
        UNILIB.dev.mode.boot_tests()
    end
    -- 联机: 总开关是 NETWORK_OPTIONS.enabled(和 GAME_MODE 的一致性在 preset_game_scene 里检查)
    -- NETWORK.online(有没有真实对端)只在这里设置
    UNILIB._global.NETWORK.online = UNILIB._global.MATCH.NETWORK_OPTIONS.enabled
    if UNILIB._global.NETWORK.online then
        network_net_start_from_env()
    end
end
function network_send_pkt(data)
    if UNILIB._global.NETWORK.net ~= nil then
        UNILIB._global.NETWORK.net:send_raw(data)
    end
end
function network_side_char(side)
    if side == "L" then
        return obj_char_game_scene_char_LP
    end
    return obj_char_game_scene_char_RP
end
function network_snapshot_gc()
    local oldest = UNILIB._global.SIMULATION.frame - UNILIB._global.NETWORK.max_snapshot
    if oldest <= 0 then
        return
    end
    for f in pairs(UNILIB._global.NETWORK.snapshot) do
        if f < oldest and f < (UNILIB._global.NETWORK.confirmed_frame or 0) - 2 then
            if f % 60 == 0 then
                if UNILIB._global.DEV_MODE then
                    dev_diag.gc_per60(f)
                end
                -- 这一帧已经不会被回滚重算了, 现在算的 hash 就是最终值
                -- 必须和创建时用的函数一致, 否则两边/前后会用不同算法比较
                UNILIB._global.NETWORK.snap_hash[f] = network_hash_snapshot(UNILIB._global.NETWORK.snapshot[f])
            end
            if UNILIB._global.DEV_MODE then
                dev_diag.gc(f)
            end
            UNILIB._global.NETWORK.snapshot[f] = nil
            UNILIB._global.NETWORK.hash[f] = nil
            if f < UNILIB._global.SIMULATION.frame - 2000 then
                UNILIB._global.NETWORK.snap_hash[f] = nil
                if UNILIB._global.NETWORK.hash_detail ~= nil then
                    UNILIB._global.NETWORK.hash_detail[f] = nil
                end
                UNILIB._global.NETWORK.root_hash[f] = nil
            end
        end
    end
end
function network_snapshot_side_rng(side)
    local config = nil
    if side == "L" then
        config = config_game_scene_LP
    elseif side == "R" then
        config = config_game_scene_RP
    end
    -- 角色配置里的表现用随机数发生器(6SP_P 诅咒光环粒子等)
    -- 要存哪些 RNG 由各角色自己的 config["RNG_name_table"] 登记, 没有这张表的角色就不存
    -- love.math.newRandomGenerator 是 userdata: 状态只能用 getState()/setState() 读写
    -- (以前读的是 rng.s, 对 userdata 永远是 nil, 等于从来没回滚过)
    local res = {}
    local name_table = config["RNG_name_table"]
    if not name_table then
        return res
    end
    for _,key in ipairs(name_table) do
        local rng = config[key]
        if type(rng) == "userdata" and rng.getState ~= nil then
            res[key] = rng:getState()
        elseif type(rng) == "table" then
            res[key] = rng.s
        end
    end
    return res
end
-- 世界快照: 根对象 + 所有可达的可变表, 按表身份各存一份浅拷贝(规则见 state/main.lua)
-- 投物/VFX 容器只是普通的可达表; 恢复后预测帧里生成的 VFX/投物自然消失
-- hash_only: 只算判定 hash, 不抓图(给 network_hash_world 用)
function network_snapshot_world(frame,hash_only)
    local names = UNILIB._global.NETWORK.root_object_names
    local world = {
        frame = frame,
        objs = {},
        objs_hash = {},
        root_refs = {},
        scalars = {},
        rng = SIM.rng.snapshot(),
        side_rng = {}
    }
    local roots = {}
    for i = 1,#names do
        local obj = _G[names[i]]
        if type(obj) == "table" then
            world.root_refs[i] = obj
            -- 判定 hash 在抓取当时就算好(只反映那一刻的内容)
            world.objs_hash[i] = STATE.hash_obj(obj)
            roots[#roots + 1] = obj
        end
    end
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        local value = _G[name]
        world.scalars[name] = value
        if type(value) == "table" then
            if UNILIB._global.NETWORK.root_ref_scalars[name] then
                STATE.freeze(value)
            else
                roots[#roots + 1] = value
            end
        end
    end
    world.side_rng.L = network_snapshot_side_rng("L")
    world.side_rng.R = network_snapshot_side_rng("R")
    world.proj_hash = network_hash_projectiles()
    if hash_only then
        return world
    end
    world.graph = STATE.graph_capture(roots)
    -- 诊断读 world.objs[i] 时才展开成深拷贝视图(只读; 恢复不走这里)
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
-- 推进一帧(唯一入口)
function network_step()
    if UNILIB._global.NETWORK.net ~= nil then
        local now = love.timer.getTime()
        network_pump(now)
        if not UNILIB._global.NETWORK.net:started(now) then
            if UNILIB._global.DEV_MODE then
                dev_hooks.handshake_wait(now)
            end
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
            -- 联机状态 HUD 用: 最近 1s 内的最大回滚帧数
            if UNILIB._global.NETWORK.rb_peak_at == nil
            or (now - UNILIB._global.NETWORK.rb_peak_at) > 1.0
            or dist >= (UNILIB._global.NETWORK.rb_peak or 0) then
                UNILIB._global.NETWORK.rb_peak = dist
                UNILIB._global.NETWORK.rb_peak_at = now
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
            UNILIB._global.SIMULATION.sim_rng = SIM.rng.new(SIM.rng.SEED_SIM)
        end
        UNILIB._global.NETWORK.snapshot[0] = network_snapshot_world(0)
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
    -- 记录本帧实际参与仿真的输入(含预测值; 回滚重算时 network_resim_frames 会刷新)
    UNILIB._global.NETWORK.used_bits[frame] = {
        SIM.input.get("L",frame),
        SIM.input.get("R",frame),
    }
    SIM.events.begin(frame)
    UNILIB._global.SIMULATION.capture_events = true
    if UNILIB._global.DEV_MODE then
        dev_hooks.before_core(frame)
    end
    update_game_scene_core()
    UNILIB._global.SIMULATION.capture_events = false
    network_sync_vfx_spawn()
    -- 开发者: 测试轨迹 / 第 1 帧打印控制器 / fuzz 跑满帧数退出(见 dev/match_hooks.lua)
    if UNILIB._global.DEV_MODE then
        dev_hooks.after_core(frame)
    end
    UNILIB._global.NETWORK.last_event_count = SIM.events.count(frame)
    if UNILIB._global.DEV_MODE then
        dev_diag.before_snapshot(frame)
    end
    UNILIB._global.NETWORK.snapshot[frame] = network_snapshot_world(frame)
    UNILIB._global.NETWORK.hash[frame] = network_hash_snapshot(UNILIB._global.NETWORK.snapshot[frame])
    if frame % 60 == 0 then
        UNILIB._global.NETWORK.snap_hash[frame] = UNILIB._global.NETWORK.hash[frame]
        network_record_hash_detail(frame,UNILIB._global.NETWORK.snapshot[frame])
        -- desync 报告的 root hash 明细用: 只要 DEV_MODE 就记, 不需要另开 dump 开关
        if UNILIB._global.DEV_MODE then
            UNILIB._global.NETWORK.root_hash[frame] = dev_diag.hash_roots_live()
        end
    end
    -- 开发者: 第 1 帧打印快照体量 / 回滚校验(见 dev/match_hooks.lua)
    if UNILIB._global.DEV_MODE then
        dev_hooks.after_snapshot(frame)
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
                        network_desync_abort(f,math.floor(final_hash) % 4294967296,remote,"local")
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
    -- 回放只记确认帧: 预测帧之后可能被回滚重算, used_bits 会改写, 提前记下来的是预测值
    if REPLAY.is_active() then
        local last = UNILIB._global.NETWORK.confirmed_frame or 0
        for f = UNILIB._global.NETWORK.replay_recorded + 1,last do
            local used = UNILIB._global.NETWORK.used_bits[f]
            if used ~= nil then
                REPLAY.record(f,used[1],used[2])
            end
        end
        if last > UNILIB._global.NETWORK.replay_recorded then
            UNILIB._global.NETWORK.replay_recorded = last
        end
    end
    network_snapshot_gc()
end
function network_step_capped()
    local confirmed = UNILIB._global.NETWORK.net:confirmed_frame()
    if UNILIB._global.SIMULATION.frame - confirmed > PREDICT_MAX then
        -- 等对方输入: 照常收包/发出排队的包/ACK/重传/PING, 只是不推进仿真.
        -- 以前这里直接 return, 整帧不调 net:update(), 两边都领先 10 帧时互相不收不发,
        -- 1s 后被误判成断线(断线注入后每 20 帧一次 RECONNECTING)
        network_poll_only()
        return
    end
    network_step_with_catchup()
end
function network_step_with_catchup()
    network_step()
    if UNILIB._global.MATCH.NETWORK_OPTIONS.no_catchup then
        return
    end
    -- 对方输入领先太多时, 一帧内多跑几步追上去(最多 8 步; 追帧同样不能超过预测上限)
    local caught = 0
    while caught < 8 and (UNILIB._global.NETWORK.net.remote_max or 0) - UNILIB._global.SIMULATION.frame > 2
    and UNILIB._global.SIMULATION.frame - UNILIB._global.NETWORK.net:confirmed_frame() <= PREDICT_MAX do
        network_step()
        caught = caught + 1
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
-- desync 报告: 写到存档目录 desync_<帧>_<L|R>.txt, 两边的文件逐行 diff
function network_write_desync_report(f,local_hash,remote_hash,source)
    local side = UNILIB._global.MATCH.NETWORK_OPTIONS.side
    local lines = {
        string.format("desync frame=%d side=%s source=%s build=%s",f,side,source,tostring(protocol.BUILD)),
        string.format("local_hash=%s remote_hash=%s",
            local_hash and string.format("%08X",local_hash) or "-",
            remote_hash and string.format("%08X",remote_hash) or "-"),
        string.format("current_frame=%d confirmed=%d rollbacks=%d rollback_fail=%d too_far=%d",
            UNILIB._global.SIMULATION.frame,UNILIB._global.NETWORK.confirmed_frame or 0,
            UNILIB._global.NETWORK.rollback_count or 0,UNILIB._global.NETWORK.rollback_fail or 0,
            UNILIB._global.NETWORK.rollback_too_far or 0),
    }
    -- 分叉之前最近几次明细(第一行不同的那个根就是最先分叉的)
    local detail = UNILIB._global.NETWORK.hash_detail or {}
    local frames = {}
    for g in pairs(detail) do
        if g <= f and g >= f - 600 then
            frames[#frames + 1] = g
        end
    end
    table.sort(frames)
    for _,g in ipairs(frames) do
        local d = detail[g]
        lines[#lines + 1] = string.format("== frame %d hash=%08X",g,
            math.floor(UNILIB._global.NETWORK.snap_hash[g] or 0) % 4294967296)
        for i = 1,#UNILIB._global.NETWORK.root_object_names do
            local h = d.objs[i]
            if h ~= nil then
                lines[#lines + 1] = string.format("root %s=%08X",
                    UNILIB._global.NETWORK.root_object_names[i],h % 4294967296)
            end
        end
        lines[#lines + 1] = string.format("proj=%08X",(d.proj or 0) % 4294967296)
        lines[#lines + 1] = "rng.sim=" .. tostring(d.rng and d.rng.sim) .. " rng.fx=" .. tostring(d.rng and d.rng.fx)
        local names = {}
        for name in pairs(d.scalars) do names[#names + 1] = name end
        table.sort(names)
        for _,name in ipairs(names) do
            lines[#lines + 1] = string.format("scalar %s=%.17g",name,d.scalars[name])
        end
    end
    -- 开发者: 分叉帧的输入明细 / 每个根(含投物和标量)的实时 hash
    if UNILIB._global.DEV_MODE then
        dev_diag.desync_lines(f,lines)
    end
    -- 双方已确认的输入日志(用于离线复现): 帧 L R
    lines[#lines + 1] = "== inputs"
    for g = 1,f do
        local b = UNILIB._global.NETWORK.used_bits[g]
        if b ~= nil then
            lines[#lines + 1] = string.format("%d %d %d",g,b[1] or 0,b[2] or 0)
        end
    end
    -- 文件名带 session: 批量多开时多组联机测试同时跑, 不会互相覆盖
    local name = string.format("desync_%d_%s_s%d.txt",f,side,
        math.floor(UNILIB._global.MATCH.NETWORK_OPTIONS.session_id or 0))
    love.filesystem.write(name,table.concat(lines,"\n"))
    print(string.format("[net] desync 报告: %s/%s",love.filesystem.getSaveDirectory(),name))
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
        -- 联机状态 HUD 是常驻文字, 断线/恢复只换文字不播动画: 断线下一帧就冻结, 恢复下一帧就继续推进
        if link.state == "connected" then
            if UNILIB._global.NETWORK.net:silent_time(now) > UNILIB._global.MATCH.NETWORK_LINK_RECONNECT_AFTER then
                link.state = "reconnecting"
                link.since = now
                link.last_req = nil
                if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                    print("[net] 1s 无包: 显示 RECONNECTING, 冻结仿真")
                end
                return
            end
            network_step_capped()
            return
        end
        -- 断线中: 冻结仿真, 只收包
        network_poll_only()
        if link.state == "timeout" then
            if link.reason == "desync" then
                -- 持续通知对方(对方可能丢包), 直到离开场景
                if link.last_desync_send == nil or (now - link.last_desync_send) > 0.25 then
                    link.last_desync_send = now
                    network_send_pkt(protocol.pkt_desync(UNILIB._global.NETWORK.net:next_seq(),link.desync_frame or 0))
                end
            end
            if UNILIB._global.MATCH.NETWORK_OPTIONS.fuzz then
                -- 自动测试: 对方已经退出或断太久 / desync, 不要一直挂着
                print(string.format("[fuzz] link %s at frame %d, exit",
                    tostring(link.reason or "timeout"), UNILIB._global.SIMULATION.frame))
                love.event.quit(link.reason == "desync" and 1 or 2)
                return
            end
            -- 进入 timeout 后开始计时(之后由 main_online 决定何时离开场景)
            if link.timeout_at == nil then
                link.timeout_at = now
            end
            return
        end
        -- 对方回来了: 不需要状态对齐. 冻结期间两边最多只领先对方 PREDICT_MAX 帧,
        -- 那几帧的快照都还在; 收包会补齐缺的输入(重传), 恢复推进后 network_step 照常回滚修正.
        -- (以前在这里比较"当前帧"的 hash, 但当前帧含有对对方输入的预测, 两边必然不同,
        --  于是每次断线都误判成状态不一致, 掉进全量重同步)
        if UNILIB._global.NETWORK.net:silent_time(now) <= UNILIB._global.MATCH.NETWORK_LINK_RECONNECT_AFTER then
            link.state = "connected"
            link.since = 0
            if UNILIB._global.MATCH.NETWORK_OPTIONS.log then
                print(string.format("[net] 对方恢复: 帧 %d, 对方最远输入 %d, 下一帧恢复推进并回滚修正",
                    UNILIB._global.SIMULATION.frame, UNILIB._global.NETWORK.net.remote_max or 0))
            end
            return
        end
        if (now - link.since) > UNILIB._global.MATCH.NETWORK_LINK_TIMEOUT_AFTER then
            link.state = "timeout"
            link.reason = "timeout"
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
        network_poll_only()
    end
    return res
end
-- 联机推进: 领先"对方连续确认到的帧"超过 PREDICT_MAX 帧就停住等包(冻结前的 HUD 过渡期间也一样),
-- 保证任何迟到输入要回滚到的帧, 快照窗口里都还在.
-- 必须用连续确认帧(confirmed_frame), 不能用收到过的最远帧(remote_max):
-- 中间丢了一帧的包、后面几帧先到时, remote_max 已经往前跳了, 按它算会继续预测,
-- 等丢的那帧补到时回滚距离就超过窗口(批量测试 net 种子 1799381946 抓到过 12 帧)
PREDICT_MAX = 9
-- 开发者模块只在 UNILIB._global.DEV_MODE 加载; 发行模式完全不碰 dev 代码
if UNILIB._global.DEV_MODE then
    dev_diag = UNILIB.dev.diagnostics
    dev_hooks = UNILIB.dev.match_hooks
end
-- 装配: session 是编排层, 允许单向依赖 simulation/replay/state; 子组件在这里挂上, 整个 match 组件挂到 UNILIB.match
local M = {
    count_vfx = network_count_vfx,
    hash_snapshot = network_hash_snapshot,
    network = NETWORK,
    new_update_block_network = new_update_block_network,
    new_update_block_network_poll = new_update_block_network_poll,
    replay = REPLAY,
    rollback_to = network_rollback_to,
    scene_preset = network_scene_preset,
    side_char = network_side_char,
    simulation = SIM,
    state = STATE,
    step = network_step,
}
UNILIB.match = M
return M