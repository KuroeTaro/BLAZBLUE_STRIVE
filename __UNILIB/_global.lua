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
G.GAME_MODE = -1
-- GAME_MODE: game_scene 的唯一模式变量(由 start_scene 或开发者启动流程设置)
--  -1 not_game_scene   不处于GAME_SCENE
--   0 local_training   本地训练(单人/练习)
--   1 local_match      本地对战(同机双人)
--   2 online_match     线上对战
--   3 online_training  线上训练
--   4 replay           回放
--   5 dev_case         开发者用例测试(自检/VFX/UDP)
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
G.CONTROL_METHOD = {}
G.CONTROL_METHOD["L"] = 1
G.CONTROL_METHOD["R"] = 1
-- 模式判定: 代码里只认这几个, 不要再自己写 GAME_MODE == x
G.game_mode_is_training = function()
    return G.GAME_MODE == G.GAME_MODE_OFFLINE_TRAINING or G.GAME_MODE == G.GAME_MODE_ONLINE_TRAINING
end
G.game_mode_is_match = function()
    return G.GAME_MODE == G.GAME_MODE_OFFLINE_MATCH or G.GAME_MODE == G.GAME_MODE_ONLINE_MATCH
end
G.game_mode_is_online = function()
    return G.GAME_MODE == G.GAME_MODE_ONLINE_MATCH or G.GAME_MODE == G.GAME_MODE_ONLINE_TRAINING
end
G.game_mode_is_dev = function()
    return G.GAME_MODE == G.GAME_MODE_DEV_CASE
end
-- 开发者训练用的假人/挂机控制是否生效:
-- "开发者手动测试"不是独立模式, 而是 本地训练 + DEV_MODE
G.game_mode_dev_training_active()
    return G.DEV_MODE and G.GAME_MODE == G.GAME_MODE_OFFLINE_TRAINING
end
-- 模拟和网络
G.SIMULATION = {}
G.NETWORK = {}
G.init_simulation = function()
	G.SIMULATION.frame = 0
	G.SIMULATION.input = {L = {}, R = {}}
	G.SIMULATION.input_trace = {}
	G.SIMULATION.input_use = {}
	G.SIMULATION.input_frozen_side = nil
	G.SIMULATION.bot = nil
	G.SIMULATION.resimulating = false
	G.SIMULATION.capture_events = false
	G.SIMULATION.sfx_play_count = 0
	G.SIMULATION.events_confirmed = 0
	G.SIMULATION.local_side = "L"
	G.SIMULATION.remote_side = "R"
	G.SIMULATION.rng_mode = "fx"
	G.SIMULATION.sim_rng = nil
	G.SIMULATION.fx_rng = nil
	G.SIMULATION.math_random_installed = false
end
G.init_network = function()
	G.NETWORK.enabled = false
	G.NETWORK.online = false
	G.NETWORK.confirmed_frame = 0
	G.NETWORK.max_snapshot = NETWORK_OPTIONS.snap_window
	G.NETWORK.max_rollback = 30
	G.NETWORK.snapshot = {}
	G.NETWORK.hash = {}
	G.NETWORK.root_hash = {}
	G.NETWORK.used_bits = {}
	G.NETWORK.initial_snapshot = nil
	G.NETWORK.rollback_count = 0
	G.NETWORK.resim_frame_count = 0
	G.NETWORK.root_object_names = {}
	G.NETWORK.root_scalar_names = {"SCENE_TIMER","obj_stage_game_scene_mid_collision_anchor"}
	G.NETWORK.ready = false
end
UNILIB._global = G