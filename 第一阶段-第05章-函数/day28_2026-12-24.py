# 2026-12-24 15:54 函数初体验

name = "itheima"
length = len(name)
print(length)

str1 = "itheima"
str2 = "itcast"
str3 = "python"

#定义一个计数的变量
count = 0
for i in str1:
    count += 1
print(f"字符串{str1}的长度是：{count}")

count = 0
for i in str2:
    count += 1
print(f"字符串{str2}的长度是：{count}")

count = 0
for i in str3:
    count += 1
print(f"字符串{str3}的长度是：{count}")

def my_len(data):
    count = 0
    for i in data:
        count += 1
    print(f"字符串{data}的长度是{count}")
my_len(str1)
my_len(str2)
my_len(str3)

# 已组织好的，可重复使用，针对特定功能

