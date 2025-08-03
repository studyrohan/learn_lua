-- 网页访问和资源下载示例1

-- 设置UTF-8编码输出
io.output():setvbuf("no")
if io.stdout then io.stdout:setvbuf("no") end
if package.config:sub(1,1) == "\\" then -- Windows
    os.execute("chcp 65001 > nul")
end
-- 设置模块搜索路径
package.path = package.path .. ";D:/software/lua5.1/lua/?.lua;D:/software/lua5.1/lua/socket/?.lua"
-- package.cpath = package.cpath .. ";D:/software/lua5.1/clibs/?.dll"
-- package.path = package.path .. ';D:/software/lua5.1/lua/socket/?.lua'
-- 加载标准模块
local socket = require("socket")
local mime = require("mime")


local ltn12 = require("ltn12")
local http = require("http")

-- 设置要访问的URL
local url = "http://example.com"
local filename = "downloaded_page_1.html"

-- 创建接收数据的表
local response_body = {}

-- 发起HTTP请求
local result, status_code, headers = http.request{
    url = url,
    sink = ltn12.sink.table(response_body)
}

-- 检查请求是否成功
if status_code == 200 then
    print("成功获取网页内容，正在保存到 "..filename)
    
    -- 将内容写入文件
    local file = io.open(filename, "w")
    if file then
        file:write(table.concat(response_body))
        file:close()
        print("网页内容已保存到 "..filename)
    else
        print("无法创建文件 "..filename)
    end
else
    print("请求失败，状态码: "..tostring(status_code))
end