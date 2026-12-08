-- global
-- ===== 模式变量(启动时定好, 运行期只读) =====
DEV_MODE = (os.getenv("DEV_MODE") == "1")
-- 开发者模式: stdout 不缓冲, 进程被终止/崩溃前的日志不会丢
if DEV_MODE then
    io.stdout:setvbuf("no")
end
-- DEV_MODE
--   true  : 开发者模式. main.lua 会 require __UNILIB/dev 下的模块,
--           并且只调用以 DEV_ 开头的入口函数(调用点全部在 DEV_MODE 判定内)
--   false : 发行模式. dev 模块不会被 require, 所有开发者逻辑都不存在
-- 由 main.lua 在加载本配置之前读环境变量 DEV_MODE 决定, 这里只是兜底默认值
GAME_MODE = -1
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
GAME_MODE_NOT_GAME_SCENE = -1
GAME_MODE_OFFLINE_TRAINING = 0
GAME_MODE_OFFLINE_MATCH = 1
GAME_MODE_ONLINE_MATCH = 2
GAME_MODE_ONLINE_TRAINING = 3
GAME_MODE_REPLAY = 4
GAME_MODE_DEV_CASE = 5
CHAR_SELECT_LR = {}
CHAR_SELECT_LR["L"] = 4
CHAR_SELECT_LR["R"] = 5
CONTROL_METHOD = {}
CONTROL_METHOD["L"] = 1
CONTROL_METHOD["R"] = 1
-- 模式判定: 代码里只认这几个, 不要再自己写 GAME_MODE == x
function game_mode_is_training()
    return GAME_MODE == GAME_MODE_OFFLINE_TRAINING or GAME_MODE == GAME_MODE_ONLINE_TRAINING
end
function game_mode_is_match()
    return GAME_MODE == GAME_MODE_OFFLINE_MATCH or GAME_MODE == GAME_MODE_ONLINE_MATCH
end
function game_mode_is_online()
    return GAME_MODE == GAME_MODE_ONLINE_MATCH or GAME_MODE == GAME_MODE_ONLINE_TRAINING
end
function game_mode_is_dev()
    return GAME_MODE == GAME_MODE_DEV_CASE
end
-- 开发者训练用的假人/挂机控制是否生效:
-- "开发者手动测试"不是独立模式, 而是 本地训练 + DEV_MODE
function game_mode_dev_training_active()
    return DEV_MODE and GAME_MODE == GAME_MODE_OFFLINE_TRAINING
end
-- 模拟和网络
SIMULATION = {}
NETWORK = {}
function init_simulation()
	SIMULATION.frame = 0
	SIMULATION.input = {L = {}, R = {}}
	SIMULATION.input_trace = {}
	SIMULATION.input_use = {}
	SIMULATION.input_frozen_side = nil
	SIMULATION.bot = nil
	SIMULATION.resimulating = false
	SIMULATION.capture_events = false
	SIMULATION.sfx_play_count = 0
	SIMULATION.events_confirmed = 0
	SIMULATION.local_side = "L"
	SIMULATION.remote_side = "R"
	SIMULATION.rng_mode = "fx"
	SIMULATION.sim_rng = nil
	SIMULATION.fx_rng = nil
	SIMULATION.math_random_installed = false
end
function init_network()
	NETWORK.enabled = false
	NETWORK.online = false
	NETWORK.confirmed_frame = 0
	NETWORK.max_snapshot = NETWORK_OPTIONS.snap_window
	NETWORK.max_rollback = 30
	NETWORK.snapshot = {}
	NETWORK.hash = {}
	NETWORK.root_hash = {}
	NETWORK.used_bits = {}
	NETWORK.initial_snapshot = nil
	NETWORK.rollback_count = 0
	NETWORK.resim_frame_count = 0
	NETWORK.root_object_names = {}
	NETWORK.root_scalar_names = {"SCENE_TIMER","obj_stage_game_scene_mid_collision_anchor"}
	NETWORK.ready = false
end