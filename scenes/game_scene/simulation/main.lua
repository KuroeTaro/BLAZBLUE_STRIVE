-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
require("scenes.game_scene.simulation.rng")
require("scenes.game_scene.simulation.input")
require("scenes.game_scene.simulation.events")
require("scenes.game_scene.simulation.commands")
require("scenes.game_scene.simulation.anim")

local M = {
    -- input
    input_clear = SIMULATION.input_clear,
    input_set = SIMULATION.input_set,
    input_get = SIMULATION.input_get,
    input_apply = SIMULATION.input_apply,
    input_sample_local = SIMULATION.input_sample_local,
    input_current_bits = SIMULATION.input_current_bits,
    input_dump_trace = simulation_game_scene_input_dump_trace,
    -- events
    events_reset = SIMULATION.events_reset,
    events_begin = SIMULATION.events_begin,
    events_emit = SIMULATION.events_emit,
    events_confirm = SIMULATION.events_confirm,
    events_discard_after = SIMULATION.events_discard_after,
    events_drop_until = SIMULATION.events_drop_until,
    events_count = SIMULATION.events_count,
    emit_sfx = SIMULATION.emit_sfx,
    -- rng
    rng_new = SIMULATION.rng_new,
    install_random = SIMULATION.install_random,
    fx_rng_reseed = SIMULATION.fx_rng_reseed,
    snapshot_rng = SIMULATION.snapshot_rng,
    restore_rng = SIMULATION.restore_rng,
    -- behavior / anim
    behavior_fn = SIMULATION.behavior_fn,
    boxes_of = SIMULATION.boxes_of,
    anim_run = SIMULATION.anim_run,
    command_execute = SIMULATION.command_execute,
}

return M
