-- network 组件入口: 只暴露传输层(protocol/transport/network_session)
local protocol = require("__UNILIB.network.protocol")
local transport = require("__UNILIB.network.transport")
local network_session = require("__UNILIB.network.network_session")

return {
    protocol = protocol,
    transport = transport,
    network_session = network_session,
}
