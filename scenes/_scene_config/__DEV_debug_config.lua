-- 调试开关 / 训练模式调试默认值
-- 启动时由 main.lua 的 love.load 调用 require_all_in_folder("scenes/_scene_config") 一次加载
DEV_DEBUG_PAUSE = false
DEV_DEBUG_PAUSE_STATE = "Released"
DEV_DEBUG_JUMPING_BREAKPOINT_STATE = "Stop" -- F5 逐帧(见 _DEV_debug.lua 的 debug_set_jump_breakpoint)
-- order_load
DEV_DEBUG_ORDER_LOAD_TIMING_THRESHOLD = 0.004 -- 秒,超过才打印
DEV_DEBUG_ORDER_LOAD_LAST_STEP = ""           -- 最近执行的一步,例如 "order_load_game_scene_shader[11] 23.40ms"
DEV_DEBUG_ORDER_LOAD_LAST_STEP_FRAME = -1     -- 执行那一步时的 DEV_DEBUG_UPDATE_COUNT
DEV_DEBUG_UPDATE_COUNT = 0
DEV_DEBUG_ORDER_LOAD_TOTAL = {}               -- 每个 order_load 函数的累计耗时(下标和 ORDER_LOAD_TABLE 一致)
DEV_DEBUG_REQUIRE_QUEUE_STEP = false          -- 正在做 require 队列的一项(debug_wrap_require 不重复打印)
DEV_DEBUG_RESOURCE_ORIGIN = setmetatable({},{__mode = "k"})
DEV_DEBUG_SLOW_CALL_THRESHOLD = 0.002 -- 秒
DEV_DEBUG_SLOW_CALL_FUNCTION_TABLE = {
    -- 5H / 4SP_S_H 第一次用时卡顿的那条路径
    "character_function_game_scene_TRM_shot_sys_at_the_ready_shot_init",
    "character_function_game_scene_TRM_shot_sys_at_the_steady_shot_init",
    "load_game_scene_anim_char_TRM_5H",
    "load_game_scene_anim_char_TRM_4SP_S_H",
    "load_game_scene_anim_char_TRM_5H_shot_sys_at_the_ready_shot",
    "load_game_scene_anim_char_TRM_5H_oroboros_at_the_ready_shot",
    "load_game_scene_anim_char_TRM_5H_reticle_at_the_ready_shot",
    "character_function_game_scene_TRM_shot_sys_at_the_ready_aim_r_calculation",
    "character_function_game_scene_TRM_shot_sys_at_the_ready_oroboros_pos_update",
    "insert_projectile_game_scene_char_TRM_4SP_S_H_at_the_steady_shot",
    "insert_VFX_game_scene_char_TRM_oroboros_blast",
    "insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast",
    "init_character_anim_with",
    "init_character_anim_without",
    "play_obj_audio",
    -- 6SP_P 诅咒光环:释放时在 update 里建 VFX 并给 shader 送 uniform(Shader:send),之后每帧发射粒子
    "insert_VFX_game_scene_char_TRM_6SP_P_arua",
    "character_function_game_scene_TRM_6SP_P_arua_reset_particles",
    "character_function_game_scene_TRM_6SP_P_arua_update_particles",
    "character_function_game_scene_TRM_6SP_P_arua_draw"
}
DEV_DEBUG_HITBOX_SHOWS = false
DEV_DEBUG_HITBOX_SHOWS_STATE = "Released"
DEV_DEBUG_BOX_COLOR_YELLOW = {1,1,0,0.5}
DEV_DEBUG_BOX_COLOR_BLUE = {0,180/255,1,0.5}
DEV_DEBUG_BOX_COLOR_RED = {1,0,0,0.5}
DEV_DEBUG_INFO_SHOWS = false
DEV_DEBUG_INFO_SHOWS_STATE = "Released"
DEV_DEBUG_TRAINNING_TOGGLE = true
DEV_DEBUG_TRAINNING_TOGGLE_STATE = "Released"
DEV_DEBUG_TRAINNING_COUNTER = false
DEV_DEBUG_TRAINNING_COUNTER_STATE = "Released"
DEV_DEBUG_TRAINNING_HEIGHT = 5
DEV_DEBUG_TRAINNING_HEIGHT_STATE = "Released"
DEV_DEBUG_TRAINNING_BLOCK = 0
DEV_DEBUG_TRAINNING_BLOCK_STATE = "Released"
DEV_DEBUG_TRAINNING_WALLSTICK_SOFT_RECOVER_POS = 5
DEV_DEBUG_TRAINNING_WALLSTICK_SOFT_RECOVER_POS_STATE = "Released"
DEV_DEBUG_TRAINNING_THROW_CLASH = false
DEV_DEBUG_TRAINNING_THROW_CLASH_STATE = "Released"
DEV_DEBUG_TRAINNING_SPAWN_POS = 1
DEV_DEBUG_TRAINNING_SPAWN_SIDE = 0
DEV_DEBUG_TRAINNING_SPAWN_ARRAY = {}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[0] = {}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[1] = {}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[2] = {}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[0][0] = {-2040,-2040 + 120,1,-1}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[0][1] = {-2040 + 120,-2040,-1,1}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[1][0] = {-320,320,1,-1}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[1][1] = {320,-320,-1,1}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[2][0] = {2040 - 120,2040,1,-1}
DEV_DEBUG_TRAINNING_SPAWN_ARRAY[2][1] = {2040,2040 - 120,-1,1}
DEV_DEBUG_TRAINNING_SPAWN_STATE = "Released"