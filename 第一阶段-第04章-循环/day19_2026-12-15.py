# 2026-12-15 18:21 for循环的基础语法

name = "itheima"

for x in name:
    print(x)

#小案例：数数有几个a

name = "itheima is a brand of itcast"
a = 0
for x in name:
    if x == "a":
        a += 1
print(f"{name}中a的数量是：{a}")