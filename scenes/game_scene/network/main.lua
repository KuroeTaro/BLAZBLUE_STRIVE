-- network 组件入口: 只暴露传输层(protocol/transport/network_session)
local protocol = require("scenes.game_scene.network.protocol")
local transport = require("scenes.game_scene.network.transport")
local network_session = require("scenes.game_scene.network.network_session")

return {
    protocol = protocol,
    transport = transport,
    network_session = network_session,
}
