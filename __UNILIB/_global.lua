local G = {}
-- global
-- ===== 模式变量(启动时定好, 运行期只读) =====
G.DEV_MODE = (os.getenv("DEV_MODE") == "1")
-- 开发者模式: stdout 不缓冲, 进程被终止/崩溃前的日志不会丢
if G.DEV_MODE then
    io.stdout:setvbuf("no")
end
-- DEV_MODE
--   true  : 开发者模式. main.lua 会 require __UNILIB/dev 下的模块,
--           并且只调用以 DEV_ 开头的入口函数(调用点全部在 DEV_MODE 判定内)
--   false : 发行模式. dev 模块不会被 require, 所有开发者逻辑都不存在
-- 由 main.lua 在加载本配置之前读环境变量 DEV_MODE 决定, 这里只是兜底默认值
-- DEV_TEST: 开发者测试开关. 有哪些测试只由 dev/mode.lua 的 TEST_ENV 决定(flag = UNILIB.dev.test 下的模块名),
--   DEV_MODE 下 boot_select 按环境变量把每个 flag 写成 true / false; 发行模式保持空表(读到的都是 nil = 关)
G.DEV_TEST = {}
G.GAME_MODE = -1
-- GAME_MODE: game_scene 的唯一模式变量(由 start_scene 或开发者启动流程设置)
--  -1 not_game_scene   不处于GAME_SCENE
--   0 local_training   本地训练(单人/练习)
--   1 local_match      本地对战(同机双人)
--   2 online_match     线上对战
--   3 online_training  线上训练
--   4 replay           回放
--   5 dev_case         开发者用例测试(回滚测试 / VFX 测试; UDP 测试不进 game_scene, 不用这个模式)
-- 注: 开发者手动测试不单独占编号, 等于 DEV_MODE + GAME_MODE_OFFLINE_TRAINING
-- GAME_MODE 取值常量(代码里尽量用这些名字)
G.GAME_MODE_NOT_GAME_SCENE = -1
G.GAME_MODE_OFFLINE_TRAINING = 0
G.GAME_MODE_OFFLINE_MATCH = 1
G.GAME_MODE_ONLINE_MATCH = 2
G.GAME_MODE_ONLINE_TRAINING = 3
G.GAME_MODE_REPLAY = 4
G.GAME_MODE_DEV_CASE = 5
G.CHAR_SELECT_LR = {}
G.CHAR_SELECT_LR["L"] = 4
G.CHAR_SELECT_LR["R"] = 5
-- 角色编号 -> 角色文件夹名(scenes/game_scene/characters/<名字>/)
G.CHAR_ID_TO_NAME = {"PLT","AZR","SSN","TRM","RGN","SRK","KGR","TGR"}
-- 关卡名(scenes/game_scene/stage/<名字>.lua)
G.STAGE_SELECT = "alpha"
G.CONTROL_METHOD = {}
G.CONTROL_METHOD["L"] = 1
G.CONTROL_METHOD["R"] = 1
-- 模拟和网络
G.MATCH = {}
G.SIMULATION = {}
G.NETWORK = {}
-- 模式判定: 代码里只认这几个, 不要再自己写 GAME_MODE == x
-- 开发者训练用的假人/挂机控制是否生效:
-- "开发者手动测试"不是独立模式, 而是 本地训练 + DEV_MODE
G.game_mode_dev_training_active = function()
    return G.DEV_MODE and G.GAME_MODE == G.GAME_MODE_OFFLINE_TRAINING
end
G.game_mode_is_dev = function()
    return G.GAME_MODE == G.GAME_MODE_DEV_CASE
end
G.game_mode_is_match = function()
    return G.GAME_MODE == G.GAME_MODE_OFFLINE_MATCH or G.GAME_MODE == G.GAME_MODE_ONLINE_MATCH
end
G.game_mode_is_online = function()
    return G.GAME_MODE == G.GAME_MODE_ONLINE_MATCH or G.GAME_MODE == G.GAME_MODE_ONLINE_TRAINING
end
G.game_mode_is_training = function()
    return G.GAME_MODE == G.GAME_MODE_OFFLINE_TRAINING or G.GAME_MODE == G.GAME_MODE_ONLINE_TRAINING
end
G.init_match = function()
	G.MATCH.NETWORK_OPTIONS = {
		-- 联机总开关: 这一局要不要建立 UDP 会话
		--   由设置 GAME_MODE 的地方一起设置(start_scene / dev/mode.lua 的 boot_select / 占位场景),
		--   preset_game_scene 会检查它和 game_mode_is_online() 一致, 不一致直接报错
		enabled = false,
		-- 联机参数: 只在 enabled = true 时使用(network_net_start_from_env), 缺 peer 直接报错
		side = os.getenv("NETWORK_UDP_SIDE") or "L",
		bind = os.getenv("NETWORK_UDP_BIND") or "0.0.0.0:28961",
		peer = os.getenv("NETWORK_UDP_PEER"),
		session_id = tonumber(os.getenv("NETWORK_UDP_SESSION") or "0") or 0,
		-- 以下是开发者测试开关: 正式版固定为这里的值, 只有 DEV_MODE 才从环境变量读(见下面的 if G.DEV_MODE)
		log = false,
		latency_ms = 0,
		bot = false,
		snap_window = 10,
		hashcheck = false,
		fuzz = false,
		fuzz_seed = 0,
		fuzz_frames = 0,
		no_catchup = false,
		-- 开发者校验: >0 时每帧回滚这么多帧再用同样输入重算, 比较前后的全量状态
		verify_rollback = 0,
		-- VFX 的 draw_sync 在仿真帧末尾执行一次(锁定生成位置, 见 match/main.lua network_sync_vfx_spawn)
		vfx_sim_sync = true,
		-- 开发者 desync 注入: L 侧在这一帧扣 1 点血, 用来测试 desync 处理(nil = 不注入)
		desync_inject = nil,
		-- 传输层注入(交给 session.new 的 opts.dev): 丢包 / 重复 / 抖动 / 乱序 / 断线 / 输入修正日志
		net_dev = {
			loss = 0,
			dup = 0,
			jitter_ms = 0,
			reorder = 0,
			drop_after = nil,     -- 联机 N 秒后断线(nil = 不断)
			drop_ms = 3000,       -- 断多久(毫秒)
			seed = nil,           -- 注入用随机种子(nil = 按 L/R 用默认种子)
			-- 输入修正日志: 正式版关闭; DEV_MODE 下由 match/main.lua 建会话时从 dev/options.lua 填入
			inputlog = false,
			inputlog_from = 55,
			inputlog_to = 65
		}
	}
	if G.DEV_MODE then
		local o = G.MATCH.NETWORK_OPTIONS
		o.log = os.getenv("NETWORK_UDP_LOG") == "1"
		o.latency_ms = tonumber(os.getenv("NETWORK_UDP_LATENCY_MS") or "0") or 0
		o.bot = os.getenv("NETWORK_UDP_BOT") == "1"
		o.snap_window = tonumber(os.getenv("NETWORK_SNAP_WINDOW") or "") or 10
		o.hashcheck = os.getenv("NETWORK_UDP_HASHCHECK") == "1"
		o.fuzz = os.getenv("NETWORK_UDP_FUZZ") == "1"
		o.fuzz_seed = tonumber(os.getenv("NETWORK_UDP_FUZZ_SEED") or "") or 0
		o.fuzz_frames = tonumber(os.getenv("NETWORK_UDP_FUZZ_FRAMES") or "") or 0
		o.no_catchup = os.getenv("NETWORK_NO_CATCHUP") == "1"
		o.verify_rollback = tonumber(os.getenv("NETWORK_VERIFY_ROLLBACK") or "") or 0
		o.vfx_sim_sync = os.getenv("NETWORK_VFX_SIM_SYNC") ~= "0"
		o.desync_inject = tonumber(os.getenv("NETWORK_DESYNC_INJECT") or "")
		local d = o.net_dev
		d.loss = tonumber(os.getenv("NETWORK_UDP_LOSS") or "") or 0
		d.dup = tonumber(os.getenv("NETWORK_UDP_DUP") or "") or 0
		d.jitter_ms = tonumber(os.getenv("NETWORK_UDP_JITTER_MS") or "") or 0
		d.reorder = tonumber(os.getenv("NETWORK_UDP_REORDER") or "") or 0
		d.drop_after = tonumber(os.getenv("NETWORK_UDP_DROP_AFTER") or "")
		d.drop_ms = tonumber(os.getenv("NETWORK_UDP_DROP_MS") or "") or 3000
		d.seed = tonumber(os.getenv("NETWORK_UDP_FUZZ_SEED") or "")
	end
	G.MATCH.NETWORK_PRESENTATION_PREFIX = {
		"obj_HUD_game_scene_",
		"obj_annoucer_game_scene_",
		"obj_UI_game_scene_"
	}
	G.MATCH.NETWORK_PROJECTILE_TABLES = {
		"projectile_front_table",
		"projectile_back_table",
		"projectile_burst_RC_table"
	}
	G.MATCH.NETWORK_VFX_TABLES =  {
		"VFX_HUD_table",
		"VFX_hit_front_table",
		"VFX_hit_back_table",
		"VFX_status_front_table",
		"VFX_status_back_table",
		"VFX_common_front_table",
		"VFX_common_back_table",
		"VFX_black_overlay_table"
	}
	-- 投物/VFX 容器 key: 不进判定 hash(由上面两张表生成)
	G.MATCH.NETWORK_CONTAINER_KEYS = {}
	for _,name in ipairs(G.MATCH.NETWORK_PROJECTILE_TABLES) do G.MATCH.NETWORK_CONTAINER_KEYS[name] = true end
	for _,name in ipairs(G.MATCH.NETWORK_VFX_TABLES) do G.MATCH.NETWORK_CONTAINER_KEYS[name] = true end
	-- 图快照不进入的 key: 只按引用保存, 不还原内容
	-- 默认已经排除 behavior key / 冻结表(动画) / 有元表的表;
	-- 体量很大且运行期不变的资源表可以登记在这里提速(DEV_MODE 第 1 帧会打印各子树体量)
	G.MATCH.NETWORK_GRAPH_OPAQUE_KEYS = {
	}
	-- 回滚校验(NETWORK_VERIFY_ROLLBACK)忽略的 key
	-- 只放"确实不由仿真决定"的字段, 否则会把真问题藏起来
	G.MATCH.NETWORK_VERIFY_IGNORE = {
		-- 仿真里每帧拷贝 obj[1..8], 其中 [1][2] 来自绘制阶段的 logic_graphic_pos_sync,
		-- 重算期间不跑绘制, 所以这里必然和原始运行不同(纯视觉, 也在 HASH_IGNORE 里)
		basic_prop_cache = true,
	}
	-- 回滚校验比较投物/VFX 列表里的对象时忽略的字段
	-- [1][2] 是 draw 函数在绘制时写的屏幕坐标, 重算期间不跑绘制; 也不进判定 hash
	G.MATCH.NETWORK_VERIFY_CONTAINER_IGNORE = {
		[1] = true,
		[2] = true,
		-- 6SP_P 诅咒光环 draw 里复用的投影 / shader 参数表(只在绘制时写)
		corner_point = true,
		area_origin = true,
		area_size = true,
	}
	-- 回滚校验比较前先调用的"逻辑 -> 绘制坐标"同步函数(只从仿真状态计算绘制字段, 不改仿真)
	-- 绘制阶段写的 obj[1][2][3][7] 等字段由它们统一重新计算, 比较时就不会因为"上一次绘制"不同而误报
	G.MATCH.NETWORK_VERIFY_PRESYNC = {
		"draw_game_scene_char_LP_logic_graphic_pos_sync",
		"draw_game_scene_char_RP_logic_graphic_pos_sync",
	}
	-- 回滚校验期间统计这些状态字段出现过的值(确认测试真的覆盖到了要测的状态)
	G.MATCH.NETWORK_VERIFY_TRACE_KEYS = {
		"state",
		"shot_sys_state",
		"shot_sys_reticle_state",
		"shot_sys_oroboros_state",
	}
	G.MATCH.NETWORK_HASH_IGNORE = {
		-- 目前只是测试阶段之后要改 要从根据双方角色从文件获取 获取哪个字段不用参与修正
		-- 纯视觉字段: 只影响绘制, 不参与判定, 不进 hash(否则两边绘制参数不同会误报 desync)
		shot_sys_oroboros_aim_r = true, -- oroboros 旋转角度
		shot_sys_reticle = true,        -- 准星随机初始位置
		basic_prop_cache = true,        -- 绘制用的插值坐标缓存(非判定状态)
		-- oroboros 链条锚点: 由准星(随机初始位置)算出的绘制坐标
		shot_sys_oroboros_front = true,
		shot_sys_oroboros_mid = true,
		shot_sys_oroboros_back = true,
		-- 动画槽位表(视觉)
		shot_sys_oroboros_animation_table = true,
		shot_sys_reticle_animation_table = true,
		-- VFX 生成位置(视觉), 由 VFX 随机/位置推导, 不参与判定
		hit_VFX_dynamic_spawn_pos = true,
	}
	G.MATCH.NETWORK_LINK_RECONNECT_AFTER = 1.0   -- 秒: 超过这么久没收到包 -> 判定对方掉线
	G.MATCH.NETWORK_LINK_TIMEOUT_AFTER = 7.0     -- 秒: 尝试重连 7s 仍没恢复 -> 判定超时断连
	G.MATCH.NETWORK_LINK_TIMEOUT_HOLD = 2.0      -- 秒: 超时提示(已断连)显示 2s -> 自动离开场景
	G.MATCH.NETWORK_LINK = {state = "connected", since = 0, timeout_at = nil}
end
G.init_network = function()
	G.NETWORK.online = false
	G.NETWORK.confirmed_frame = 0
	G.NETWORK.max_snapshot = G.MATCH.NETWORK_OPTIONS.snap_window
	G.NETWORK.snapshot = {}
	G.NETWORK.hash = {}
	G.NETWORK.snap_hash = {}
	G.NETWORK.root_hash = {}
	G.NETWORK.used_bits = {}
	G.NETWORK.replay_recorded = -1 -- 回放已经记到的确认帧
	G.NETWORK.rollback_count = 0
	G.NETWORK.rollback_fail = 0      -- 回滚目标帧的快照不在了(恢复失败)
	G.NETWORK.rollback_too_far = 0   -- 回滚距离超出快照窗口
	G.NETWORK.max_rb_dist = 0        -- 最大回滚帧数
	G.NETWORK.desync_count = 0
	G.NETWORK.desync_pending = {}    -- 帧 -> 对方 hash(hash 不同, 等 600 帧后复核)
	G.NETWORK.hash_detail = {}       -- 帧 -> 每 60 帧的 hash 明细(desync 报告用)
	G.NETWORK.last_hash_sent = 0     -- 最近发给对方校验的稳定帧
	G.NETWORK.hash_skipped = 0       -- 该发 hash 但本地已经没有 snap_hash
	G.NETWORK.hash_compare_skipped = 0
	-- 开发者回滚校验(dev/match_hooks.lua 的 verify_*)
	G.NETWORK.verify_count = 0
	G.NETWORK.verify_fail = 0
	G.NETWORK.verify_skip = 0
	G.NETWORK.verify_diff_keys = {}
	G.NETWORK.verify_trace = {}
	G.NETWORK.resim_frame_count = 0
	G.NETWORK.rb_peak = 0          -- 联机状态 HUD: 最近 1s 内的最大回滚帧数
	G.NETWORK.rb_peak_at = nil
	G.NETWORK.root_object_names = {}
	G.NETWORK.root_scalar_names = {"SCENE_TIMER","obj_stage_game_scene_mid_collision_anchor"}
	G.NETWORK.root_ref_scalars = {}
	-- true = network_step 不采样本地输入(只用预先写进输入缓冲的值, vfxtest 用)
	G.NETWORK.input_frozen = false
end
G.init_simulation = function()
	G.SIMULATION.frame = 0
	G.SIMULATION.input = {L = {}, R = {}}
	G.SIMULATION.input_trace = {}
	G.SIMULATION.input_use = {}
	G.SIMULATION.resimulating = false
	G.SIMULATION.capture_events = false
	G.SIMULATION.sfx_play_count = 0
	G.SIMULATION.events_confirmed = 0
	G.SIMULATION.local_side = "L"
	G.SIMULATION.remote_side = "R"
	G.SIMULATION.rng_mode = "fx"
	G.SIMULATION.sim_rng = nil
	G.SIMULATION.fx_rng = nil
end
G.init_match()
G.init_simulation()
G.init_network()
return G