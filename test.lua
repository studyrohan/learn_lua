print('hello world')
-- test.lua 文件脚本
a = 5               -- 全局变量
local b = 5         -- 局部变量

function joke()
    c = 5           -- 全局变量
    local d = 6     -- 局部变量
end

joke()
print(c,d)          --> 5 nil

do 
    local a = 6     -- 局部变量
    b = 6           -- 对局部变量重新赋值
    print(a,b);     --> 6 6
end

print(a,b)      --> 5 6


a, b, c = 0, 1
print(a,b,c)             --> 0   1   nil
 
a, b = a+1, b+1, b+2     -- value of b+2 is ignored
print(a,b)               --> 1   2
 
a, b, c = 0
print(a,b,c)             --> 0   nil   nil

a, b, c = 0, 1, 2
print(a,b,c)             --> 0   1   2
print(999999)
print(nil)  -- nil is a special value in Lua
print(type(nil))  -- type of nil is "nil"
print(type(a))  -- type of a is "number"
print(type(b))  -- type of b is "number"

site = {}
site["key"] = "www.runoob.com"
print(site["key"])

print(site.key)
