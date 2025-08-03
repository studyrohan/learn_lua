-- 简单的Lua socket客户端示例
local socket = require("socket")

-- 创建TCP客户端连接
local client = socket.tcp()
client:settimeout(10) -- 设置10秒超时

-- 连接服务器
local host, port = "example.com", 80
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