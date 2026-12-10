-- UDP 传输层(Windows / LuaJIT FFI, 无第三方依赖)
-- 用法:
--   local transport = require("__UNILIB.match.network.transport")
--   local s = transport.new()
--   s:open("0.0.0.0", 28961)
--   s:send_to("100.107.251.49", 28960, data)
--   local list = s:poll()
local ffi = require("ffi")
local available
local ensure_started
local FIONBIO
local make_addr
local new
local Socket = {}
local started
local ws2
local WSAEWOULDBLOCK
function available()
    return ensure_started()
end
function ensure_started()
    if started then
        return true
    end
    local wsa = ffi.new("WSAData")
    local r = ws2.WSAStartup(0x0202, wsa)
    if r ~= 0 then
        return false, "WSAStartup " .. tostring(r)
    end
    started = true
    return true
end
FIONBIO = 0x8004667E
function make_addr(ip, port)
    local addr = ffi.new("sockaddr_in")
    addr.sin_family = 2
    addr.sin_port = ws2.htons(port)
    addr.sin_addr.s_addr = ws2.inet_addr(ip)
    if addr.sin_addr.s_addr == 0xFFFFFFFF then
        return nil, "bad ip " .. tostring(ip)
    end
    return addr
end
function new()
    local ok, err = ensure_started()
    if not ok then
        return nil, err
    end
    local self = setmetatable({}, Socket)
    self.buf = ffi.new("char[2048]")
    self.from = ffi.new("sockaddr_in")
    self.from_len = ffi.new("int[1]")
    self.set = ffi.new("fd_set")
    self.tv = ffi.new("timeval", 0, 0)
    self.recv_error = nil
    return self
end
function Socket:_readable()
    self.set.fd_count = 1
    self.set.fd_array[0] = self.sock
    return ws2.select(0, self.set, nil, nil, self.tv) > 0
end
function Socket:close()
    if self.sock ~= nil then
        ws2.closesocket(self.sock)
        self.sock = nil
        self.addr = nil
    end
end
function Socket:is_open()
    return self.sock ~= nil
end
function Socket:open(bind_ip, bind_port)
    local addr, err = make_addr(bind_ip, bind_port)
    if not addr then
        return false, err
    end
    self:close()
    local s = ws2.socket(2, 2, 0)
    if s == 0 or s == 0xFFFFFFFFFFFFFFFFULL then
        return false, "socket " .. tostring(ws2.WSAGetLastError())
    end
    local br = ws2.bind(s, ffi.cast("struct sockaddr*", addr), ffi.sizeof("sockaddr_in"))
    if br ~= 0 then
        local e = ws2.WSAGetLastError()
        ws2.closesocket(s)
        return false, "bind " .. tostring(e)
    end
    self.sock = s
    self.addr = addr
    self.port = bind_port
    return true
end
function Socket:poll(max_packets)
    local out = {}
    if self.sock == nil then
        return out
    end
    max_packets = max_packets or 128
    for _ = 1,max_packets do
        if not self:_readable() then
            break
        end
        self.from_len[0] = ffi.sizeof("sockaddr_in")
        local n = ws2.recvfrom(self.sock, self.buf, 2048, 0,
            ffi.cast("struct sockaddr*", self.from), self.from_len)
        if n <= 0 then
            local e = ws2.WSAGetLastError()
            if e ~= WSAEWOULDBLOCK then
                self.recv_error = e
            end
            break
        end
        out[#out + 1] = {
            data = ffi.string(self.buf, n),
            ip = ffi.string(ws2.inet_ntoa(self.from.sin_addr)),
            port = tonumber(ws2.ntohs(self.from.sin_port))
        }
    end
    return out
end
function Socket:send_to(ip, port, data)
    if self.sock == nil then
        return false, "not open"
    end
    local addr, err = make_addr(ip, port)
    if not addr then
        return false, err
    end
    local n = ws2.sendto(self.sock, data, #data, 0,
        ffi.cast("struct sockaddr*", addr), ffi.sizeof("sockaddr_in"))
    if n < 0 then
        return false, "sendto " .. tostring(ws2.WSAGetLastError())
    end
    return true
end
started = false
ws2 = ffi.load("ws2_32")
WSAEWOULDBLOCK = 10035
pcall(ffi.cdef, [[
typedef unsigned short u_short;
typedef unsigned int u_int;
typedef unsigned int u_long;
typedef struct in_addr { u_long s_addr; } in_addr;
typedef struct sockaddr_in {
    short sin_family;
    u_short sin_port;
    in_addr sin_addr;
    char sin_zero[8];
} sockaddr_in;
typedef struct sockaddr { u_short sa_family; char sa_data[14]; } sockaddr;
typedef struct fd_set { u_int fd_count; uint64_t fd_array[64]; } fd_set;
typedef struct timeval { long tv_sec; long tv_usec; } timeval;
typedef struct WSAData {
    u_short wVersion;
    u_short wHighVersion;
    char szDescription[257];
    char szSystemStatus[129];
    u_short iMaxSockets;
    u_short iMaxUdpDg;
    char* lpVendorInfo;
} WSAData;

unsigned long __stdcall WSAStartup(unsigned short wVersionRequested, WSAData* lpWSAData);
int __stdcall WSAGetLastError(void);
u_long __stdcall inet_addr(const char* cp);
char* __stdcall inet_ntoa(struct in_addr in);
u_short __stdcall htons(u_short hostshort);
u_short __stdcall ntohs(u_short netshort);
uint64_t __stdcall socket(int af, int type, int protocol);
int __stdcall bind(uint64_t s, const struct sockaddr* name, int namelen);
int __stdcall sendto(uint64_t s, const char* buf, int len, int flags, const struct sockaddr* to, int tolen);
int __stdcall recvfrom(uint64_t s, char* buf, int len, int flags, struct sockaddr* from, int* fromlen);
int __stdcall select(int nfds, fd_set* readfds, fd_set* writefds, fd_set* exceptfds, const struct timeval* timeout);
int __stdcall ioctlsocket(uint64_t s, long cmd, u_long* argp);
int __stdcall closesocket(uint64_t s);
]])
Socket.__index = Socket
return {
    available = available,
    new = new,
}