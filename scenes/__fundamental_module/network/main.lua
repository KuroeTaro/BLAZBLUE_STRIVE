-- network 组件入口: 只暴露传输层(protocol/transport/network_session)
local protocol = require("scenes.__fundamental_module.network.protocol")
local transport = require("scenes.__fundamental_module.network.transport")
local network_session = require("scenes.__fundamental_module.network.network_session")

function UNI_LIB.network.init()
	UNI_LIB.network.enabled = false
	UNI_LIB.network.online = false
	UNI_LIB.network.confirmed_frame = 0
	UNI_LIB.network.max_snapshot = NETWORK_OPTIONS.snap_window
	UNI_LIB.network.max_rollback = 30
	UNI_LIB.network.snapshot = {}
	UNI_LIB.network.hash = {}
	UNI_LIB.network.root_hash = {}
	UNI_LIB.network.used_bits = {}
	UNI_LIB.network.initial_snapshot = nil
	UNI_LIB.network.rollback_count = 0
	UNI_LIB.network.resim_frame_count = 0
	UNI_LIB.network.root_object_names = {}
	UNI_LIB.network.root_scalar_names = {"SCENE_TIMER","obj_stage_game_scene_mid_collision_anchor"}
	UNI_LIB.network.ready = false
end

return { 
    protocol = protocol,
    transport = transport,
    network_session = network_session,
}
