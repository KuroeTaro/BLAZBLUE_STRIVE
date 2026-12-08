-- network 组件入口: 只暴露传输层(protocol/transport/session)
local N = {}
N.protocol = require("__UNILIB.session.network.protocol")
N.transport = require("__UNILIB.session.network.transport")
N.session = require("__UNILIB.session.network.session")
return N