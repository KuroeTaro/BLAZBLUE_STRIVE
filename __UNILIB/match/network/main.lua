-- network 组件入口: 只暴露传输层(protocol/transport/session)
local N = {}
N.protocol = require("__UNILIB.match.network.protocol")
N.transport = require("__UNILIB.match.network.transport")
N.session = require("__UNILIB.match.network.session")
return N