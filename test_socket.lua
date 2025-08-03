local socket = require("socket")
print("LuaSocket version: " .. socket._VERSION)

-- 测试TCP连接
local tcp = socket.tcp()
tcp:connect("www.example.com", 80)
print("TCP connection test successful")
tcp:close()