-- network 组件入口: 只组合本文件夹实现, 返回对外 API
require("scenes.game_scene.network.state")
require("scenes.game_scene.network.protocol")
require("scenes.game_scene.network.transport")
require("scenes.game_scene.network.network_session")
require("scenes.game_scene.network.session")

local M = {
    scene_preset = network_scene_preset,
    update = network_update,
    poll = network_poll,
    enable = network_enable,
    replay_finish = network_replay_finish,
    restore_frame = network_restore_frame,
    resim_frames = network_resim_frames,
    hash_world = network_hash_world,
    hash_roots = network_hash_roots,
    count_vfx = network_count_vfx,
    audit_world = network_audit_world,
    side_char = network_side_char,
    link_is_resyncing = network_link_is_resyncing,
}

return M
