-- Lua Socket TCP服务端示例(修正版)
package.cpath = package.cpath .. ";D:/software/lua5.1/clibs/?.dll"

-- 尝试加载socket核心
local socket, err = package.loadlib("socket/core", "luaopen_socket")
if not socket then
    print("Failed to load socket core: "..(err or "unknown error"))
    print("Solution:")
    print("1. Download Windows version from https://github.com/lunarmodules/luasocket/releases")
    print("2. Extract core.dll to D:/software/lua5.1/clibs/socket/")
    print("3. Put other .lua files in D:/software/lua5.1/lua/socket/")
    return
end

-- 正式加载socket模块
socket = require("socket")

-- 创建TCP服务端
local server = assert(socket.bind("*", 8080))  -- 监听8080端口
io.write("Server started, listening on port 8080...\n")

-- 设置客户端超时时间
server:settimeout(30)  -- 30秒无活动则超时

while true do
    -- 接受客户端连接
    local client = server:accept()
    if client then
        client:settimeout(10)  -- 设置客户端超时
        
        -- 获取客户端信息
        local ip, port = client:getpeername()
io.write(string.format("Connection from %s:%d established\n", ip, port))
        
        -- 接收客户端数据
        local data, err = client:receive("*l")  -- 读取一行
        if data then
            io.write("Received data: "..data.."\n")
            
            -- 发送响应
            local response = "Server received: "..data.."\n"
            client:send(response)
        else
            io.write("Receive error: "..(err or "client disconnected").."\n")
        end
        
        -- 关闭客户端连接
        client:close()
    else
        -- 处理accept超时
        local err = server:gettimeout()
        io.write("Connection timeout: "..err.."\n")
    end
end