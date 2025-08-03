-- 设置UTF-8编码输出
io.output():setvbuf("no")
if io.stdout then io.stdout:setvbuf("no") end
if package.config:sub(1,1) == "\\" then -- Windows
    os.execute("chcp 65001 > nul")
end

package.cpath = package.cpath .. ";D:/software/lua5.1/clibs/?.dll"

-- 加载标准模块
local io = require("io")
local os = require("os")
local socket = require("socket.core")
local socket = require("socket")
local mime = require("mime")


local socket = require("socket")
local http = require("socket.http")
local ltn12 = require("ltn12")
