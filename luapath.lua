-- 设置UTF-8编码输出
io.output():setvbuf("no")
if io.stdout then io.stdout:setvbuf("no") end
if package.config:sub(1,1) == "\\" then -- Windows
    os.execute("chcp 65001 > nul")
end

print("C path:", package.cpath)
print("Lua path:", package.path)

-- 安全执行luarocks命令
local luarocks_ok, luarocks_result = pcall(function()
    return io.popen("luarocks list"):read("*a")
end)
print(luarocks_ok and luarocks_result or "无法获取luarocks列表")

-- 添加Lua模块路径（使用更清晰的格式）
package.path = package.path .. [[
;D:/software/lua5.1/lua/?.lua
;D:/software/lua5.1/lua/rocks/?.lua
;D:/software/lua5.1/lua/?/init.lua
]]

-- 添加C模块路径（包含我们之前安装的clibs目录）
package.cpath = package.cpath .. [[
;D:/software/lua5.1/clibs/?.dll
;D:/software/lua5.1/lua/?.dll
;D:/software/lua5.1/lua/rocks/?.dll
]]

print("\n更新后的C path:", package.cpath)
print("更新后的Lua path:", package.path)

print("\n预加载模块:")
for name, _ in pairs(package.preload) do
    print("- "..name)
end

print("\n全局表中可能的模块:")
for name, _ in pairs(_G) do
    if type(_G[name]) == "table" and not name:find("^_") then
        print("- "..name)
    end
end

local function checkModule(name)
    local ok, err = pcall(require, name)
    print(string.format("%-10s %s", name, ok and "✓ 已加载" or "✗ 加载失败: "..tostring(err)))
end

print("\n模块检查:")
local io = require("io")
local os = require("os")

local socket_ok, socket = pcall(require, "socket")
if socket_ok then
    print("[√] socket模块已加载: "..tostring(socket))
else
    print("[×] socket模块加载失败: "..tostring(socket))
end
checkModule("lfs")    -- 检查LuaFileSystem
--checkModule("cjson")  -- 检查常用模块

