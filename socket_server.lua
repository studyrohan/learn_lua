-- Lua Socket TCP服务端示例

-- 设置UTF-8编码输出
io.output():setvbuf("no")
if io.stdout then io.stdout:setvbuf("no") end
if package.config:sub(1,1) == "\\" then -- Windows
    os.execute("chcp 65001 > nul")
end
package.cpath = package.cpath .. ";D:/software/lua5.1/socket/?.dll"

print("加载Lua Socket模块...")
package.path = package.path .. ";D:/software/lua5.1/lua/?.lua"
print(package.path)
local socket = require("socket")

-- 创建TCP服务端
local server = assert(socket.bind("*", 8080))  -- 监听8080端口
print("服务器启动，监听端口 8080...")

-- 设置客户端超时时间
server:settimeout(30)  -- 30秒无活动则超时

while true do
    -- 接受客户端连接
    local client = server:accept()
    if client then
        client:settimeout(10)  -- 设置客户端超时
        
        -- 获取客户端信息
        local ip, port = client:getpeername()
        print(string.format("收到来自 %s:%d 的连接", ip, port))
        
        -- 接收客户端数据
        local data, err = client:receive("*l")  -- 读取一行
        if data then
            print("收到数据: "..data)
            
            -- 发送响应
            local response = "服务器已收到: "..data.."\n"
            client:send(response)
        else
            print("接收错误: "..(err or "客户端断开"))
        end
        
        -- 关闭客户端连接
        client:close()
    else
        -- 处理accept超时
        local err = server:gettimeout()
        print("等待连接超时: "..err)
    end
end