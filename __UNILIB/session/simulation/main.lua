-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
local RNG = require("__UNILIB.session.simulation.rng")
local INPUT = require("__UNILIB.session.simulation.input")
local EVENTS = require("__UNILIB.session.simulation.events")
local COMMANDS = require("__UNILIB.session.simulation.commands")
local ANIM = require("__UNILIB.session.simulation.anim")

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
    events_reset = EVENTS.reset,
    events_begin = EVENTS.begin,
    events_emit = EVENTS.emit,
    events_confirm = EVENTS.confirm,
    events_discard_after = EVENTS.discard_after,
    events_drop_until = EVENTS.drop_until,
    events_count = EVENTS.count,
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
    cmd_execute = simulation_game_scene_cmd_execute,
}

M.rng = RNG
M.input = INPUT
M.events = EVENTS
M.commands = COMMANDS
M.anim = ANIM
UNI_LIB = UNI_LIB or {}
UNI_LIB.session = UNI_LIB.session or {}
UNI_LIB.session.simulation = M

return M
