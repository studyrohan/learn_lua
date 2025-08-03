print("Hello from custom Lua installation")
print(_VERSION)


local socket = require("socket")
print(socket._VERSION)  -- 应该输出LuaSocket版本信息

local function getScriptPath()
    local info = debug.getinfo(1, "S")  -- 参数1表示当前栈层，"S"表示获取source字段
    local path = info.source:sub(2)    -- 去除开头的@符号
    path = path:gsub("\\", "/")        -- 统一路径分隔符为正斜杠
    return path:match("(.*/)")         -- 提取目录部分（去掉文件名）
end

print("当前脚本路径:", getScriptPath())

print("Lua解释器路径:", arg[0])
print("lua:", arg[1])

local path = io.popen("where lua"):read("*l")
print("Lua解释器路径:", path)