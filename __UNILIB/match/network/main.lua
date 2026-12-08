-- network 组件入口: 只暴露传输层(protocol/transport/network_session)
local N = {}
N.protocol = require("__UNILIB.match.network.protocol")
N.transport = require("__UNILIB.match.network.transport")
N.network_session = require("__UNILIB.match.network.network_session")
return N