-- 简单的Lua socket客户端示例
-- 设置UTF-8编码输出
io.output():setvbuf("no")
if io.stdout then io.stdout:setvbuf("no") end
if package.config:sub(1,1) == "\\" then -- Windows
    os.execute("chcp 65001 > nul")
end

package.path = package.path .. ";D:/software/lua5.1/lua/?.lua"
local socket = require("socket")

-- 创建TCP客户端连接
local client = socket.tcp()
client:settimeout(10) -- 设置10秒超时

-- 连接服务器
local host, port = "127.0.0.1", 8080
local ok, err = client:connect(host, port)
if not ok then
    print("连接失败: "..err)
    return
end

-- 发送HTTP请求
client:send("GET / HTTP/1.1\r\nHost: "..host.."\r\n\r\n")

-- 接收响应
local response, err = client:receive("*a")
if response then
    print("收到响应:\n"..response)
else
    print("接收错误: "..err)
end

-- 关闭连接
client:close()