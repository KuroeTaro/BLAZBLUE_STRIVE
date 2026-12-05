-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
require("scenes.game_scene.simulation.rng")
require("scenes.game_scene.simulation.input")
require("scenes.game_scene.simulation.events")
require("scenes.game_scene.simulation.commands")
require("scenes.game_scene.simulation.anim")

local M = {
    -- input
    input_clear = simulation_game_scene_input_clear,
    input_set = simulation_game_scene_input_set,
    input_get = simulation_game_scene_input_get,
    input_apply = simulation_game_scene_input_apply,
    input_sample_local = simulation_game_scene_input_sample_local,
    input_current_bits = simulation_game_scene_input_current_bits,
    input_dump_trace = simulation_game_scene_input_dump_trace,
    -- events
    events_reset = simulation_game_scene_events_reset,
    events_begin = simulation_game_scene_events_begin,
    events_emit = simulation_game_scene_events_emit,
    events_confirm = simulation_game_scene_events_confirm,
    events_discard_after = simulation_game_scene_events_discard_after,
    events_drop_until = simulation_game_scene_events_drop_until,
    events_count = simulation_game_scene_events_count,
    emit_sfx = simulation_game_scene_emit_sfx,
    -- rng
    rng_new = simulation_game_scene_rng_new,
    install_random = simulation_game_scene_install_random,
    fx_rng_reseed = simulation_game_scene_fx_rng_reseed,
    snapshot_rng = simulation_game_scene_snapshot_rng,
    restore_rng = simulation_game_scene_restore_rng,
    -- behavior / anim
    behavior_fn = simulation_game_scene_behavior_fn,
    boxes_of = simulation_game_scene_boxes_of,
    anim_run = simulation_game_scene_anim_run,
    command_execute = simulation_game_scene_command_execute,
}

return M
