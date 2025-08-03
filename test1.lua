-- Lua函数和控制结构练习

-- 1. 函数定义和调用
function factorial(n)
    if n == 0 then
        return 1
    else
        return n * factorial(n - 1)
    end
end

print("5的阶乘是:", factorial(5))

-- 2. 表操作练习
local person = {
    name = "张三",
    age = 25,
    hobbies = {"编程", "阅读", "音乐"}
}

print("姓名:", person.name)
print("年龄:", person.age)
print("第一个爱好:", person.hobbies[1])

-- 3. 控制结构练习
print("\n1到10的偶数:")
for i = 1, 10 do
    if i % 2 == 0 then
        print(i)
    end
end

-- 4. 字符串操作
local str1 = "Hello"
local str2 = "Lua"
print("\n字符串连接:", str1 .. " " .. str2)