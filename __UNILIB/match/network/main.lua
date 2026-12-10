-- network 组件入口: 只暴露传输层(protocol/transport/session)
local protocol = require("__UNILIB.match.network.protocol")
local session = require("__UNILIB.match.network.session")
local transport = require("__UNILIB.match.network.transport")
return {
    protocol = protocol,
    session = session,
    transport = transport,
}
