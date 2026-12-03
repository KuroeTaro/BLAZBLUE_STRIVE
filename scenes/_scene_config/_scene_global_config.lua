DEV_MODE = (os.getenv("DEV_MODE") == "1")
GAME_MODE = -1
-- global
-- ===== 模式变量(启动时定好, 运行期只读) =====
-- DEV_MODE
--   true  : 开发者模式. main.lua 会 require scenes/game_scene/dev 下的模块,
--           并且只调用以 DEV_ 开头的入口函数(调用点全部在 DEV_MODE 判定内)
--   false : 发行模式. dev 模块不会被 require, 所有开发者逻辑都不存在
-- 由 main.lua 在加载本配置之前读环境变量 DEV_MODE 决定, 这里只是兜底默认值
if DEV_MODE == nil then
    error("DEV_MODE 未定义: 必须在加载 scenes/_scene_config 之前设置(main.lua 顶部)")
end
-- GAME_MODE: game_scene 的唯一模式变量(由 start_scene 或开发者启动流程设置)
--  -1 not_game_scene   不处于GAME_SCENE
--   0 local_training   本地训练(单人/练习)
--   1 local_match      本地对战(同机双人)
--   2 online_match     线上对战
--   3 online_training  线上训练
--   4 replay           回放
--   5 dev_manual       开发者手动测试(训练模式 + 大量调试功能)
--   6 dev_case         开发者用例测试(自检/VFX/UDP)
-- GAME_MODE 取值常量(代码里尽量用这些名字)
GAME_MODE_NOT_GAME_SCENE = -1
GAME_MODE_LOCAL_TRAINING = 0
GAME_MODE_LOCAL_MATCH = 1
GAME_MODE_ONLINE_MATCH = 2
GAME_MODE_ONLINE_TRAINING = 3
GAME_MODE_REPLAY = 4
GAME_MODE_DEV_MANUAL = 5
GAME_MODE_DEV_CASE = 6
if GAME_MODE == nil then
    error("GAME_MODE 未定义: 入口必须先设置 GAME_MODE(GAME_MODE_NOT_GAME_SCENE / 0..6)")
end
CHAR_SELECT_LR = {}
CHAR_SELECT_LR["L"] = 4
CHAR_SELECT_LR["R"] = 5
CONTROL_METHOD = {}
CONTROL_METHOD["L"] = 1
CONTROL_METHOD["R"] = 1
-- 模式判定: 代码里只认这几个, 不要再自己写 GAME_MODE == x
function game_mode_is_training()
    return GAME_MODE == GAME_MODE_LOCAL_TRAINING or GAME_MODE == GAME_MODE_ONLINE_TRAINING
end
function game_mode_is_match()
    return GAME_MODE == GAME_MODE_LOCAL_MATCH or GAME_MODE == GAME_MODE_ONLINE_MATCH
end
function game_mode_is_online()
    return GAME_MODE == GAME_MODE_ONLINE_MATCH or GAME_MODE == GAME_MODE_ONLINE_TRAINING
end
function game_mode_is_dev()
    return GAME_MODE == GAME_MODE_DEV_MANUAL or GAME_MODE == GAME_MODE_DEV_CASE
end
function game_mode_is_dev_manual() return GAME_MODE == GAME_MODE_DEV_MANUAL end
-- 开发者训练用的假人/挂机控制是否生效: 只在开发者手动测试模式下有效
function game_mode_dev_training_active()
    return DEV_MODE and GAME_MODE == 5
end
