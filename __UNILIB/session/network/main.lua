-- network 组件入口: 只暴露传输层(protocol/transport/network_session)
local N = {}
N.protocol = require("__UNILIB.session.network.protocol")
N.transport = require("__UNILIB.session.network.transport")
N.network_session = require("__UNILIB.session.network.network_session")
return N