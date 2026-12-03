-- global
-- GAME_MODE: game_scene 的唯一模式变量
--  -1 not_game_scene   不处于GAME_SCENE
--   0 local_training   本地训练(单人/练习)
--   1 local_match      本地对战(同机双人)
--   2 online_match     线上对战
--   3 online_training  线上训练
--   4 replay           回放
--   5 dev_manual       开发者手动测试
--   6 dev_case         开发者用例测试(自检/VFX/UDP)

DEV_MODE = true
GAME_MODE = -1
CHAR_SELECT_LR = {}
CHAR_SELECT_LR["L"] = 4
CHAR_SELECT_LR["R"] = 5
CONTROL_METHOD = {}
CONTROL_METHOD["L"] = 1
CONTROL_METHOD["R"] = 1

function test_game_scene_game_mode_is_training() return GAME_MODE == 0 or GAME_MODE == 3 end
function test_game_scene_game_mode_is_match() return GAME_MODE == 1 or GAME_MODE == 2 end
function test_game_scene_game_mode_is_online() return GAME_MODE == 2 or GAME_MODE == 3 end
function test_game_scene_game_mode_is_dev() return GAME_MODE == 5 or GAME_MODE == 6 end