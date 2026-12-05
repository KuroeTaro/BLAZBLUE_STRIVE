-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
require("scenes.__fundamental_module.simulation.rng")
require("scenes.__fundamental_module.simulation.input")
require("scenes.__fundamental_module.simulation.events")
require("scenes.__fundamental_module.simulation.commands")
require("scenes.__fundamental_module.simulation.anim")

local M = {
    -- input
    input_clear = UNI_LIB.simulation.input_clear,
    input_set = UNI_LIB.simulation.input_set,
    input_get = UNI_LIB.simulation.input_get,
    input_apply = UNI_LIB.simulation.input_apply,
    input_sample_local = UNI_LIB.simulation.input_sample_local,
    input_current_bits = UNI_LIB.simulation.input_current_bits,
    input_dump_trace = simulation_game_scene_input_dump_trace,
    -- events
    events_reset = UNI_LIB.simulation.events_reset,
    events_begin = UNI_LIB.simulation.events_begin,
    events_emit = UNI_LIB.simulation.events_emit,
    events_confirm = UNI_LIB.simulation.events_confirm,
    events_discard_after = UNI_LIB.simulation.events_discard_after,
    events_drop_until = UNI_LIB.simulation.events_drop_until,
    events_count = UNI_LIB.simulation.events_count,
    emit_sfx = UNI_LIB.simulation.emit_sfx,
    -- rng
    rng_new = UNI_LIB.simulation.rng_new,
    install_random = UNI_LIB.simulation.install_random,
    fx_rng_reseed = UNI_LIB.simulation.fx_rng_reseed,
    snapshot_rng = UNI_LIB.simulation.snapshot_rng,
    restore_rng = UNI_LIB.simulation.restore_rng,
    -- behavior / anim
    behavior_fn = UNI_LIB.simulation.behavior_fn,
    boxes_of = UNI_LIB.simulation.boxes_of,
    anim_run = UNI_LIB.simulation.anim_run,
    command_execute = UNI_LIB.simulation.command_execute,
}

function UNI_LIB.simulation.init()
	UNI_LIB.simulation.frame = 0
	UNI_LIB.simulation.input = {L = {}, R = {}}
	UNI_LIB.simulation.input_trace = {}
	UNI_LIB.simulation.input_use = {}
	UNI_LIB.simulation.input_frozen_side = nil
	UNI_LIB.simulation.bot = nil
	UNI_LIB.simulation.resimulating = false
	UNI_LIB.simulation.capture_events = false
	UNI_LIB.simulation.sfx_play_count = 0
	UNI_LIB.simulation.events_confirmed = 0
	UNI_LIB.simulation.local_side = "L"
	UNI_LIB.simulation.remote_side = "R"
	UNI_LIB.simulation.rng_mode = "fx"
	UNI_LIB.simulation.sim_rng = nil
	UNI_LIB.simulation.fx_rng = nil
	UNI_LIB.simulation.math_random_installed = false
end

return M
